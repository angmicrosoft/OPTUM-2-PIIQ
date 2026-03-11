"""Smoke tests for the MAF Agent Framework scaffold."""

from __future__ import annotations

from unittest.mock import MagicMock, patch

import pytest

from maf.config import Settings, get_settings
from maf.exceptions import (
    AgentContractError,
    MAFError,
    OutOfScopeQueryError,
    ReadOnlyViolationError,
    TokenBudgetExceededError,
)
from maf.tools.databricks import _assert_readonly, execute_readonly_query

# --- Exception hierarchy ---


class TestExceptionHierarchy:
    """All custom exceptions inherit from MAFError."""

    def test_maf_error_is_base(self) -> None:
        assert issubclass(MAFError, Exception)

    @pytest.mark.parametrize(
        "exc_cls",
        [
            ReadOnlyViolationError,
            AgentContractError,
            TokenBudgetExceededError,
            OutOfScopeQueryError,
        ],
    )
    def test_subclass_of_maf_error(self, exc_cls: type) -> None:
        assert issubclass(exc_cls, MAFError)

    def test_exception_message(self) -> None:
        err = ReadOnlyViolationError("no writes")
        assert str(err) == "no writes"


# --- Configuration ---


class TestSettings:
    """Settings loads from environment variables."""

    def test_get_settings_returns_frozen_dataclass(self) -> None:
        get_settings.cache_clear()
        s = get_settings()
        assert isinstance(s, Settings)
        assert s.azure_openai_endpoint == "https://test.openai.azure.com/"
        assert s.azure_openai_deployment == "gpt-4o"

    def test_settings_is_frozen(self) -> None:
        get_settings.cache_clear()
        s = get_settings()
        with pytest.raises(AttributeError):
            s.azure_openai_endpoint = "other"  # type: ignore[misc]


# --- Read-only enforcement ---


class TestReadOnlyEnforcement:
    """Write operations are rejected before reaching Databricks."""

    @pytest.mark.parametrize(
        "sql",
        [
            "INSERT INTO t VALUES (1)",
            "UPDATE t SET x=1",
            "DELETE FROM t",
            "DROP TABLE t",
            "ALTER TABLE t ADD COLUMN x INT",
            "CREATE TABLE t (id INT)",
            "TRUNCATE TABLE t",
            "MERGE INTO t USING s ON t.id=s.id WHEN MATCHED THEN UPDATE SET t.x=s.x",
        ],
    )
    def test_write_sql_rejected(self, sql: str) -> None:
        with pytest.raises(ReadOnlyViolationError):
            _assert_readonly(sql)

    def test_select_allowed(self) -> None:
        _assert_readonly("SELECT * FROM piiq.fact_trx WHERE drug='DrugA'")

    def test_missing_env_raises(self, monkeypatch: pytest.MonkeyPatch) -> None:
        monkeypatch.delenv("DATABRICKS_HOST", raising=False)
        with pytest.raises(RuntimeError, match="DATABRICKS_HOST"):
            execute_readonly_query("SELECT 1")


# --- Agent creation ---


class TestAgentCreation:
    """Agents are created via AzureOpenAIResponsesClient.as_agent."""

    def test_data_retrieval_agent(self, mock_azure_client: MagicMock) -> None:
        from maf.agents.data_retrieval import create_data_retrieval_agent

        create_data_retrieval_agent(mock_azure_client)
        mock_azure_client.as_agent.assert_called_once()
        call_kwargs = mock_azure_client.as_agent.call_args
        assert call_kwargs.kwargs["name"] == "data_retrieval"

    def test_causal_analytics_agent(self, mock_azure_client: MagicMock) -> None:
        from maf.agents.causal_analytics import create_causal_analytics_agent

        create_causal_analytics_agent(mock_azure_client)
        mock_azure_client.as_agent.assert_called_once()
        assert mock_azure_client.as_agent.call_args.kwargs["name"] == "causal_analytics"

    def test_narrative_agent(self, mock_azure_client: MagicMock) -> None:
        from maf.agents.narrative import create_narrative_agent

        create_narrative_agent(mock_azure_client)
        mock_azure_client.as_agent.assert_called_once()
        assert mock_azure_client.as_agent.call_args.kwargs["name"] == "narrative_generation"


class TestOrchestrator:
    """Orchestrator wires all agents via MagenticBuilder."""

    @patch("maf.agents.orchestrator.AzureOpenAIResponsesClient")
    @patch("maf.agents.orchestrator.DefaultAzureCredential")
    @patch("maf.agents.orchestrator.MagenticBuilder")
    def test_create_orchestrator(
        self,
        mock_builder_cls: MagicMock,
        mock_cred: MagicMock,
        mock_client_cls: MagicMock,
    ) -> None:
        from maf.agents.orchestrator import create_orchestrator

        mock_client = MagicMock()
        mock_client.as_agent.return_value = MagicMock(name="mock_agent")
        mock_client_cls.return_value = mock_client

        # MagenticBuilder.build returns a mock Workflow
        mock_builder = MagicMock()
        mock_workflow = MagicMock(name="mock_workflow")
        mock_builder.build.return_value = mock_workflow
        mock_builder_cls.return_value = mock_builder

        result = create_orchestrator()

        # Client created with default credential
        mock_client_cls.assert_called_once()
        # 4 agents created: manager + 3 downstream
        assert mock_client.as_agent.call_count == 4
        # MagenticBuilder constructed with participants and manager_agent
        mock_builder_cls.assert_called_once()
        call_kwargs = mock_builder_cls.call_args.kwargs
        assert "participants" in call_kwargs
        assert "manager_agent" in call_kwargs
        # build() called to produce Workflow
        mock_builder.build.assert_called_once()
        assert result is mock_workflow


# --- Package exports ---


class TestPackageExports:
    """Top-level package exports are accessible."""

    def test_top_level_imports(self) -> None:
        import maf

        assert callable(maf.create_orchestrator)
        assert callable(maf.get_settings)
        assert issubclass(maf.MAFError, Exception)
        assert issubclass(maf.OutOfScopeQueryError, maf.MAFError)
        assert issubclass(maf.ReadOnlyViolationError, maf.MAFError)
        assert issubclass(MAFError, Exception)
