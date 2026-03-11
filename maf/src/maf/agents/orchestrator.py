"""LLM Orchestrator Agent — central controller for the MAF pipeline.

Routes incoming questions to downstream agents (Data Retrieval, Causal
Analytics, Narrative Generation) using Agent Framework's MagenticBuilder.
"""

from __future__ import annotations

import logging
from pathlib import Path

import yaml
from agent_framework import Workflow
from agent_framework.azure import AzureOpenAIResponsesClient
from agent_framework.orchestrations import MagenticBuilder
from azure.identity import DefaultAzureCredential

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


def create_client(
    *,
    endpoint: str | None = None,
    deployment_name: str | None = None,
    api_key: str | None = None,
) -> AzureOpenAIResponsesClient:
    """Create an Azure OpenAI Responses client.

    When called without arguments, settings are resolved from environment
    variables (AZURE_OPENAI_ENDPOINT, AZURE_OPENAI_RESPONSES_DEPLOYMENT_NAME).
    """
    kwargs: dict = {}
    if endpoint:
        kwargs["endpoint"] = endpoint
    if deployment_name:
        kwargs["deployment_name"] = deployment_name
    if api_key:
        kwargs["api_key"] = api_key
    else:
        kwargs["credential"] = DefaultAzureCredential()
    logger.info("Creating AzureOpenAIResponsesClient (endpoint=%s)", kwargs.get("endpoint", "env"))
    return AzureOpenAIResponsesClient(**kwargs)


def create_orchestrator(
    client: AzureOpenAIResponsesClient | None = None,
) -> Workflow:
    """Build the multi-agent orchestration pipeline.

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

    logger.info("Creating orchestrator manager agent")
    manager = client.as_agent(
        name="orchestrator",
        instructions=_load_instructions("orchestrator"),
    )
    logger.info("Creating downstream agents")
    data_retrieval = create_data_retrieval_agent(client)
    causal_analytics = create_causal_analytics_agent(client)
    narrative = create_narrative_agent(client)

    logger.info("Building MagenticBuilder workflow with 3 participants")
    builder = MagenticBuilder(
        participants=[data_retrieval, causal_analytics, narrative],
        manager_agent=manager,
    )
    workflow = builder.build()
    logger.info("Workflow built successfully")
    return workflow
