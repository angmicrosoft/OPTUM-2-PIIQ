"""Tests for the DevUI application module."""

from __future__ import annotations

from unittest.mock import MagicMock, patch

import pytest

_PATCH_PREFIX = "maf.app"


def _mock_build_app_deps() -> dict[str, MagicMock]:
    """Return a dict of mocks used by build_app (for patching)."""
    mock_client = MagicMock()
    mock_workflow = MagicMock()
    mock_workflow.as_agent.return_value = MagicMock(name="mock_entity")
    mock_server = MagicMock()
    mock_server.get_app.return_value = MagicMock()
    mock_server_cls = MagicMock(return_value=mock_server)
    return {
        "client": mock_client,
        "workflow": mock_workflow,
        "server": mock_server,
        "server_cls": mock_server_cls,
    }


class TestBuildApp:
    """build_app wires DevServer with all three orchestrator entities."""

    @patch(f"{_PATCH_PREFIX}.create_sequential_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_handoff_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_client")
    @patch(f"{_PATCH_PREFIX}.DevServer")
    def test_build_app_registers_three_entities(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_magentic: MagicMock,
        mock_handoff: MagicMock,
        mock_sequential: MagicMock,
    ) -> None:
        from maf.app import build_app

        mock_client = MagicMock()
        mock_create_client.return_value = mock_client

        # Each factory returns a distinct workflow mock
        for factory in (mock_magentic, mock_handoff, mock_sequential):
            wf = MagicMock()
            wf.as_agent.return_value = MagicMock()
            factory.return_value = wf

        mock_server = MagicMock()
        mock_server.get_app.return_value = MagicMock()
        mock_server_cls.return_value = mock_server

        result = build_app()

        mock_create_client.assert_called_once()
        mock_magentic.assert_called_once_with(client=mock_client)
        mock_handoff.assert_called_once_with(client=mock_client)
        mock_sequential.assert_called_once_with(client=mock_client)
        # 3 entities registered
        mock_server.register_entities.assert_called_once()
        entities = mock_server.register_entities.call_args[0][0]
        assert len(entities) == 3
        assert result is mock_server

    @patch(f"{_PATCH_PREFIX}.create_sequential_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_handoff_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_client")
    @patch(f"{_PATCH_PREFIX}.DevServer")
    def test_build_app_names_entities(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_magentic: MagicMock,
        mock_handoff: MagicMock,
        mock_sequential: MagicMock,
    ) -> None:
        from maf.app import build_app

        for factory in (mock_magentic, mock_handoff, mock_sequential):
            wf = MagicMock()
            factory.return_value = wf

        mock_server = MagicMock()
        mock_server.get_app.return_value = MagicMock()
        mock_server_cls.return_value = mock_server

        build_app()

        # Verify as_agent called with distinct names
        names = set()
        for factory in (mock_magentic, mock_handoff, mock_sequential):
            name_arg = factory.return_value.as_agent.call_args
            names.add(name_arg.kwargs.get("name") or name_arg.args[0])
        assert len(names) == 3

    @patch(f"{_PATCH_PREFIX}.create_sequential_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_handoff_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_client")
    @patch(f"{_PATCH_PREFIX}.DevServer")
    def test_build_app_creates_server_with_port(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_magentic: MagicMock,
        mock_handoff: MagicMock,
        mock_sequential: MagicMock,
    ) -> None:
        from maf.app import build_app

        for factory in (mock_magentic, mock_handoff, mock_sequential):
            wf = MagicMock()
            wf.as_agent.return_value = MagicMock()
            factory.return_value = wf

        mock_server = MagicMock()
        mock_server.get_app.return_value = MagicMock()
        mock_server_cls.return_value = mock_server

        build_app()

        call_kwargs = mock_server_cls.call_args.kwargs
        assert "port" in call_kwargs
        assert "host" in call_kwargs


def _build_app_with_real_fastapi(
    mock_server_cls: MagicMock,
    mock_magentic: MagicMock,
    mock_handoff: MagicMock,
    mock_sequential: MagicMock,
    mode: str = "magentic",
) -> MagicMock:
    """Helper: call build_app with a real FastAPI so routes are testable."""
    from fastapi import FastAPI

    from maf.app import build_app

    real_app = FastAPI()
    for factory in (mock_magentic, mock_handoff, mock_sequential):
        wf = MagicMock()
        wf.as_agent.return_value = MagicMock()
        factory.return_value = wf

    mock_server = MagicMock()
    mock_server.get_app.return_value = real_app
    mock_server_cls.return_value = mock_server

    build_app(mode=mode)
    return real_app


class TestCustomRoutes:
    """Custom API routes are mounted on the DevUI FastAPI app."""

    @patch(f"{_PATCH_PREFIX}.create_sequential_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_handoff_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_client")
    @patch(f"{_PATCH_PREFIX}.DevServer")
    def test_routes_registered(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_magentic: MagicMock,
        mock_handoff: MagicMock,
        mock_sequential: MagicMock,
    ) -> None:
        app = _build_app_with_real_fastapi(
            mock_server_cls, mock_magentic, mock_handoff, mock_sequential
        )
        route_paths = [r.path for r in app.routes]
        assert "/api/settings" in route_paths
        assert "/api/orchestration/modes" in route_paths
        assert "/api/orchestration/current" in route_paths

    @pytest.mark.asyncio()
    @patch(f"{_PATCH_PREFIX}.create_sequential_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_handoff_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_client")
    @patch(f"{_PATCH_PREFIX}.DevServer")
    async def test_settings_endpoint_response(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_magentic: MagicMock,
        mock_handoff: MagicMock,
        mock_sequential: MagicMock,
    ) -> None:
        from httpx import ASGITransport, AsyncClient

        app = _build_app_with_real_fastapi(
            mock_server_cls, mock_magentic, mock_handoff, mock_sequential
        )
        async with AsyncClient(
            transport=ASGITransport(app=app), base_url="http://test"
        ) as client:
            resp = await client.get("/api/settings")
            assert resp.status_code == 200
            data = resp.json()
            assert data["endpoint"] == "https://test.openai.azure.com/"
            assert data["deployment"] == "gpt-4o"

    @pytest.mark.asyncio()
    @patch(f"{_PATCH_PREFIX}.create_sequential_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_handoff_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_client")
    @patch(f"{_PATCH_PREFIX}.DevServer")
    async def test_modes_endpoint_response(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_magentic: MagicMock,
        mock_handoff: MagicMock,
        mock_sequential: MagicMock,
    ) -> None:
        from httpx import ASGITransport, AsyncClient

        app = _build_app_with_real_fastapi(
            mock_server_cls, mock_magentic, mock_handoff, mock_sequential
        )
        async with AsyncClient(
            transport=ASGITransport(app=app), base_url="http://test"
        ) as client:
            resp = await client.get("/api/orchestration/modes")
            assert resp.status_code == 200
            assert resp.json() == {"modes": ["magentic", "handoff", "sequential"]}

    @pytest.mark.asyncio()
    @patch(f"{_PATCH_PREFIX}.create_sequential_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_handoff_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_client")
    @patch(f"{_PATCH_PREFIX}.DevServer")
    async def test_current_mode_defaults_to_magentic(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_magentic: MagicMock,
        mock_handoff: MagicMock,
        mock_sequential: MagicMock,
    ) -> None:
        from httpx import ASGITransport, AsyncClient

        app = _build_app_with_real_fastapi(
            mock_server_cls, mock_magentic, mock_handoff, mock_sequential
        )
        async with AsyncClient(
            transport=ASGITransport(app=app), base_url="http://test"
        ) as client:
            resp = await client.get("/api/orchestration/current")
            assert resp.status_code == 200
            assert resp.json() == {"mode": "magentic"}

    @pytest.mark.asyncio()
    @patch(f"{_PATCH_PREFIX}.create_sequential_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_handoff_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_client")
    @patch(f"{_PATCH_PREFIX}.DevServer")
    async def test_current_mode_reflects_handoff(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_magentic: MagicMock,
        mock_handoff: MagicMock,
        mock_sequential: MagicMock,
    ) -> None:
        from httpx import ASGITransport, AsyncClient

        app = _build_app_with_real_fastapi(
            mock_server_cls, mock_magentic, mock_handoff, mock_sequential, mode="handoff"
        )
        async with AsyncClient(
            transport=ASGITransport(app=app), base_url="http://test"
        ) as client:
            resp = await client.get("/api/orchestration/current")
            assert resp.status_code == 200
            assert resp.json() == {"mode": "handoff"}

    @pytest.mark.asyncio()
    @patch(f"{_PATCH_PREFIX}.create_sequential_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_handoff_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_orchestrator")
    @patch(f"{_PATCH_PREFIX}.create_client")
    @patch(f"{_PATCH_PREFIX}.DevServer")
    async def test_current_mode_reflects_sequential(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_magentic: MagicMock,
        mock_handoff: MagicMock,
        mock_sequential: MagicMock,
    ) -> None:
        from httpx import ASGITransport, AsyncClient

        app = _build_app_with_real_fastapi(
            mock_server_cls, mock_magentic, mock_handoff, mock_sequential, mode="sequential"
        )
        async with AsyncClient(
            transport=ASGITransport(app=app), base_url="http://test"
        ) as client:
            resp = await client.get("/api/orchestration/current")
            assert resp.status_code == 200
            assert resp.json() == {"mode": "sequential"}
