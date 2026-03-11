"""Data Retrieval Agent — queries PIIQ star schema via Databricks.

Connects to Databricks, queries the PIIQ star schema or denormalized
source views, uses the data dictionary for semantic accuracy, and
filters data by manufacturer scope.
"""

from __future__ import annotations

import logging
from pathlib import Path

import yaml
from agent_framework import Agent, tool
from agent_framework.azure import AzureOpenAIResponsesClient

from maf.tools.databricks import execute_readonly_query

logger = logging.getLogger(__name__)

_INSTRUCTIONS_DIR = Path(__file__).resolve().parent.parent / "instructions"


def _load_instructions(name: str) -> str:
    """Load agent instructions from a YAML file in the instructions folder."""
    path = _INSTRUCTIONS_DIR / f"{name}.yaml"
    with open(path, encoding="utf-8") as fh:
        return yaml.safe_load(fh)["instructions"]


@tool(
    name="execute_piiq_query",
    description="Execute a read-only SQL query against the PIIQ Databricks warehouse.",
    approval_mode="never_require",
)
def execute_piiq_query(sql: str) -> str:
    """Execute a read-only SQL query against the PIIQ Databricks warehouse."""
    logger.info("Tool execute_piiq_query called with SQL: %.200s", sql)
    result = execute_readonly_query(sql)
    logger.info("Query returned %d chars", len(result))
    return result


def create_data_retrieval_agent(client: AzureOpenAIResponsesClient) -> Agent:
    """Create the Data Retrieval Agent.

    Args:
        client: Azure OpenAI Responses client for LLM calls.

    Returns:
        A configured Agent instance with the execute_piiq_query tool.
    """
    logger.info("Creating data_retrieval agent")
    return client.as_agent(
        name="data_retrieval",
        instructions=_load_instructions("data_retrieval"),
        tools=[execute_piiq_query],
    )
