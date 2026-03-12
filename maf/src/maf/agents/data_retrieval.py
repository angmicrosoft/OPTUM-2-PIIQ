"""Data Retrieval Agent — queries PIIQ star schema via Databricks.

Connects to Databricks, queries the PIIQ star schema or denormalized
source views, uses the data dictionary for semantic accuracy, and
filters data by manufacturer scope.
"""

from __future__ import annotations

import logging
import re
from pathlib import Path

import yaml
from agent_framework import Agent, tool
from agent_framework.azure import AzureOpenAIResponsesClient

from maf.tools.databricks import execute_readonly_query

logger = logging.getLogger(__name__)

_INSTRUCTIONS_DIR = Path(__file__).resolve().parent.parent / "instructions"

_SAFE_IDENTIFIER = re.compile(r"^[A-Za-z_][A-Za-z0-9_.]*$")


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
    try:
        result = execute_readonly_query(sql)
        logger.info("Query returned %d chars", len(result))
        return result
    except Exception as exc:
        error_msg = f"Query failed: {exc}"
        logger.warning(error_msg)
        return error_msg


@tool(
    name="list_piiq_tables",
    description="List all available tables in the PIIQ schema. Use this to discover table names when unsure.",
    approval_mode="never_require",
)
def list_piiq_tables() -> str:
    """List all tables in the piiq schema."""
    logger.info("Tool list_piiq_tables called")
    try:
        return execute_readonly_query("SHOW TABLES IN piiq")
    except Exception as exc:
        return f"Failed to list tables: {exc}"


@tool(
    name="describe_piiq_table",
    description="Describe the columns of a specific PIIQ table. Use this to verify column names before querying.",
    approval_mode="never_require",
)
def describe_piiq_table(table_name: str) -> str:
    """Describe columns of a table in the piiq schema."""
    if not _SAFE_IDENTIFIER.match(table_name):
        return f"Invalid table name: {table_name}"
    logger.info("Tool describe_piiq_table called for: %s", table_name)
    try:
        return execute_readonly_query(f"DESCRIBE piiq.{table_name}")
    except Exception as exc:
        return f"Failed to describe table: {exc}"


def create_data_retrieval_agent(client: AzureOpenAIResponsesClient) -> Agent:
    """Create the Data Retrieval Agent.

    Args:
        client: Azure OpenAI Responses client for LLM calls.

    Returns:
        A configured Agent instance with query and schema discovery tools.
    """
    logger.info("Creating data_retrieval agent")
    return client.as_agent(
        name="data_retrieval",
        instructions=_load_instructions("data_retrieval"),
        tools=[execute_piiq_query, list_piiq_tables, describe_piiq_table],
    )
