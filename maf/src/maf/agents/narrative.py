"""Narrative Generation Agent — converts analytics into prescriber-ready summaries.

Converts analytics output into prescriber-ready and executive-ready
summaries, ensures professional tone, includes disclaimers, and
references relevant data dimensions.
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


def create_narrative_agent(client: AzureOpenAIResponsesClient) -> Agent:
    """Create the Narrative Generation Agent.

    Args:
        client: Azure OpenAI Responses client for LLM calls.

    Returns:
        A configured Agent instance for narrative generation.
    """
    logger.info("Creating narrative_generation agent")
    return client.as_agent(
        name="narrative_generation",
        instructions=_load_instructions("narrative"),
    )
