"""Causal Analytics Agent — trend explanation and influencing factor analysis.

Performs correlation-based influencing-factor analysis, supports trend
change explanation, identifies under-indexing states/prescribers, and
produces structured insight objects.
"""

from __future__ import annotations

import logging
from pathlib import Path

import yaml
from agent_framework import Agent
from agent_framework.azure import AzureOpenAIResponsesClient

logger = logging.getLogger(__name__)

_INSTRUCTIONS_DIR = Path(__file__).resolve().parent.parent / "instructions"


def _load_instructions(name: str) -> str:
    """Load agent instructions from a YAML file in the instructions folder."""
    path = _INSTRUCTIONS_DIR / f"{name}.yaml"
    with open(path, encoding="utf-8") as fh:
        return yaml.safe_load(fh)["instructions"]


def create_causal_analytics_agent(client: AzureOpenAIResponsesClient) -> Agent:
    """Create the Causal Analytics Agent.

    Args:
        client: Azure OpenAI Responses client for LLM calls.

    Returns:
        A configured Agent instance for analytics.
    """
    logger.info("Creating causal_analytics agent")
    return client.as_agent(
        name="causal_analytics",
        instructions=_load_instructions("causal_analytics"),
    )
