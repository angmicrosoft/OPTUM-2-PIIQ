"""Shared fixtures for MAF test suite."""

from __future__ import annotations

from unittest.mock import MagicMock

import pytest


@pytest.fixture(autouse=True)
def _env_defaults(monkeypatch: pytest.MonkeyPatch) -> None:
    """Set required environment variables for tests."""
    defaults = {
        "AZURE_OPENAI_ENDPOINT": "https://test.openai.azure.com/",
        "AZURE_OPENAI_RESPONSES_DEPLOYMENT_NAME": "gpt-4o",
        "AZURE_OPENAI_API_VERSION": "2024-02-01",
        "DATABRICKS_HOST": "https://test.azuredatabricks.net",
        "DATABRICKS_HTTP_PATH": "/sql/1.0/warehouses/test",
        "DATABRICKS_TOKEN": "test-token",
    }
    for key, val in defaults.items():
        monkeypatch.setenv(key, val)


@pytest.fixture()
def mock_azure_client() -> MagicMock:
    """Return a mock AzureOpenAIResponsesClient."""
    client = MagicMock()
    # as_agent returns a new MagicMock each time
    client.as_agent.return_value = MagicMock(name="mock_agent")
    return client
