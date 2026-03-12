"""LLM Orchestrator Agent — central controller for the MAF pipeline.

Routes incoming questions to downstream agents (Data Retrieval, Causal
Analytics, Narrative Generation) using Agent Framework orchestration
builders: MagenticBuilder, HandoffBuilder, or SequentialBuilder.
"""

from __future__ import annotations

import logging
import os
from pathlib import Path
from typing import Literal

import yaml
from agent_framework import Workflow
from agent_framework.azure import AzureOpenAIResponsesClient
from agent_framework.orchestrations import HandoffBuilder, MagenticBuilder, SequentialBuilder
from azure.identity import ClientSecretCredential, DefaultAzureCredential, get_bearer_token_provider

from maf.agents.causal_analytics import create_causal_analytics_agent
from maf.agents.data_retrieval import create_data_retrieval_agent
from maf.agents.narrative import create_narrative_agent

logger = logging.getLogger(__name__)

_INSTRUCTIONS_DIR = Path(__file__).resolve().parent.parent / "instructions"


def _load_instructions(name: str) -> str:
    """Load agent instructions from a YAML file in the instructions folder."""
    path = _INSTRUCTIONS_DIR / f"{name}.yaml"
    with open(path, encoding="utf-8") as fh:
        return yaml.safe_load(fh)["instructions"]


def _build_token_provider():
    """Build a callable token provider for Azure AD / cognitive services.

    Each call to the returned function fetches a fresh token, so the client
    automatically handles token expiry.

    Requires AZURE_TENANT_ID, AZURE_CLIENT_ID, and AZURE_CLIENT_SECRET
    environment variables.
    """
    az_cred = ClientSecretCredential(
        tenant_id=os.environ["AZURE_TENANT_ID"],
        client_id=os.environ["AZURE_CLIENT_ID"],
        client_secret=os.environ["AZURE_CLIENT_SECRET"],
    )
    return get_bearer_token_provider(
        az_cred,
        "https://cognitiveservices.azure.com/.default",
    )


def create_client(
    *,
    endpoint: str | None = None,
    deployment_name: str | None = None,
    api_key: str | None = None,
    use_optum_env: bool = False,
) -> AzureOpenAIResponsesClient:
    """Create an Azure OpenAI Responses client.

    When called without arguments, settings are resolved from environment
    variables (AZURE_OPENAI_ENDPOINT, AZURE_OPENAI_RESPONSES_DEPLOYMENT_NAME).

    Args:
        endpoint: Azure OpenAI endpoint URL.
        deployment_name: Model deployment name.
        api_key: Explicit API key.
        use_optum_env: When True, authenticate via ClientSecretCredential
            using AZURE_TENANT_ID, AZURE_CLIENT_ID, and AZURE_CLIENT_SECRET
            env vars to obtain a bearer token for cognitive services.
    """
    kwargs: dict = {}
    if endpoint:
        kwargs["endpoint"] = endpoint
    if deployment_name:
        kwargs["deployment_name"] = deployment_name
    if api_key:
        kwargs["api_key"] = api_key
    elif use_optum_env:
        kwargs["credential"] = _build_token_provider()
    else:
        kwargs["credential"] = DefaultAzureCredential()
    logger.info("Creating AzureOpenAIResponsesClient (endpoint=%s)", kwargs.get("endpoint", "env"))
    return AzureOpenAIResponsesClient(**kwargs)


OrchestrationMode = Literal["magentic", "handoff", "sequential"]


def _create_agents(
    client: AzureOpenAIResponsesClient,
) -> tuple:
    """Create all downstream agents and the orchestrator manager.

    Returns:
        Tuple of (manager, data_retrieval, causal_analytics, narrative).
    """
    logger.info("Creating orchestrator manager agent")
    manager = client.as_agent(
        name="orchestrator",
        instructions=_load_instructions("orchestrator"),
        description="Routes user questions to the appropriate specialist agent.",
    )
    logger.info("Creating downstream agents")
    data_retrieval = create_data_retrieval_agent(client)
    causal_analytics = create_causal_analytics_agent(client)
    narrative = create_narrative_agent(client)
    return manager, data_retrieval, causal_analytics, narrative


def create_orchestrator(
    client: AzureOpenAIResponsesClient | None = None,
) -> Workflow:
    """Build the multi-agent orchestration pipeline (MagenticBuilder).

    Creates agents and wires them via MagenticBuilder so the
    orchestrator manager can route to any downstream agent.

    Args:
        client: Optional pre-configured Azure OpenAI client.
            When omitted, a client is created from environment variables.

    Returns:
        A configured Workflow ready to run.
    """
    if client is None:
        client = create_client()

    manager, data_retrieval, causal_analytics, narrative = _create_agents(client)

    logger.info("Building MagenticBuilder workflow with 3 participants")
    builder = MagenticBuilder(
        participants=[data_retrieval, causal_analytics, narrative],
        manager_agent=manager,
    )
    workflow = builder.build()
    logger.info("Workflow built successfully (magentic)")
    return workflow


def create_handoff_orchestrator(
    client: AzureOpenAIResponsesClient | None = None,
) -> Workflow:
    """Build the multi-agent orchestration pipeline using HandoffBuilder.

    Agents can route control to each other via handoff. The orchestrator
    agent is the starting point and can hand off to any downstream agent.
    Downstream agents can hand back to the orchestrator.

    Args:
        client: Optional pre-configured Azure OpenAI client.
            When omitted, a client is created from environment variables.

    Returns:
        A configured Workflow ready to run.
    """
    if client is None:
        client = create_client()

    manager, data_retrieval, causal_analytics, narrative = _create_agents(client)

    logger.info("Building HandoffBuilder workflow with 4 participants")
    builder = (
        HandoffBuilder(
            participants=[manager, data_retrieval, causal_analytics, narrative],
        )
        .add_handoff(manager, [data_retrieval, causal_analytics, narrative])
        .add_handoff(data_retrieval, [manager])
        .add_handoff(causal_analytics, [manager])
        .add_handoff(narrative, [manager])
        .with_start_agent(manager)
        .with_autonomous_mode()
    )
    workflow = builder.build()
    logger.info("Workflow built successfully (handoff)")
    return workflow


def create_sequential_orchestrator(
    client: AzureOpenAIResponsesClient | None = None,
) -> Workflow:
    """Build the multi-agent orchestration pipeline using SequentialBuilder.

    Agents run in a fixed order:
      data_retrieval -> causal_analytics -> narrative

    Each agent receives the accumulated conversation context from the
    previous agents.

    Args:
        client: Optional pre-configured Azure OpenAI client.
            When omitted, a client is created from environment variables.

    Returns:
        A configured Workflow ready to run.
    """
    if client is None:
        client = create_client()

    _, data_retrieval, causal_analytics, narrative = _create_agents(client)

    logger.info("Building SequentialBuilder workflow with 3 participants")
    builder = SequentialBuilder(
        participants=[data_retrieval, causal_analytics, narrative],
    )
    workflow = builder.build()
    logger.info("Workflow built successfully (sequential)")
    return workflow


def create_orchestrator_by_mode(
    mode: OrchestrationMode = "magentic",
    client: AzureOpenAIResponsesClient | None = None,
) -> Workflow:
    """Build an orchestration pipeline for the requested mode.

    Args:
        mode: One of 'magentic', 'handoff', or 'sequential'.
        client: Optional pre-configured Azure OpenAI client.

    Returns:
        A configured Workflow ready to run.
    """
    factories = {
        "magentic": create_orchestrator,
        "handoff": create_handoff_orchestrator,
        "sequential": create_sequential_orchestrator,
    }
    factory = factories.get(mode)
    if factory is None:
        raise ValueError(f"Unknown orchestration mode '{mode}'. Choose from: {list(factories)}")
    return factory(client=client)
