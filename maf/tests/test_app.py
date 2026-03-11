"""Tests for the DevUI application module."""

from __future__ import annotations

from unittest.mock import MagicMock, patch

import pytest


class TestBuildApp:
    """build_app wires DevServer with orchestrator and custom routes."""

    @patch("maf.app.create_orchestrator")
    @patch("maf.app.create_client")
    @patch("maf.app.DevServer")
    def test_build_app_registers_entities(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_create_orchestrator: MagicMock,
    ) -> None:
        from maf.app import build_app

        mock_client = MagicMock()
        mock_create_client.return_value = mock_client

        mock_workflow = MagicMock()
        mock_agent = MagicMock(name="orchestrator_agent")
        mock_workflow.as_agent.return_value = mock_agent
        mock_create_orchestrator.return_value = mock_workflow

        mock_server = MagicMock()
        mock_server.get_app.return_value = MagicMock()
        mock_server_cls.return_value = mock_server

        result = build_app()

        mock_create_client.assert_called_once()
        mock_create_orchestrator.assert_called_once_with(client=mock_client)
        mock_workflow.as_agent.assert_called_once()
        mock_server.register_entities.assert_called_once_with([mock_agent])
        assert result is mock_server

    @patch("maf.app.create_orchestrator")
    @patch("maf.app.create_client")
    @patch("maf.app.DevServer")
    def test_build_app_creates_server_with_port(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_create_orchestrator: MagicMock,
    ) -> None:
        from maf.app import build_app

        mock_workflow = MagicMock()
        mock_workflow.as_agent.return_value = MagicMock()
        mock_create_orchestrator.return_value = mock_workflow

        mock_server = MagicMock()
        mock_server.get_app.return_value = MagicMock()
        mock_server_cls.return_value = mock_server

        build_app()

        call_kwargs = mock_server_cls.call_args.kwargs
        assert "port" in call_kwargs
        assert "host" in call_kwargs


class TestCustomRoutes:
    """Custom API routes are mounted on the DevUI FastAPI app."""

    @patch("maf.app.create_orchestrator")
    @patch("maf.app.create_client")
    @patch("maf.app.DevServer")
    def test_health_route_registered(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_create_orchestrator: MagicMock,
    ) -> None:
        from fastapi import FastAPI

        from maf.app import build_app

        real_app = FastAPI()
        mock_workflow = MagicMock()
        mock_workflow.as_agent.return_value = MagicMock()
        mock_create_orchestrator.return_value = mock_workflow

        mock_server = MagicMock()
        mock_server.get_app.return_value = real_app
        mock_server_cls.return_value = mock_server

        build_app()

        route_paths = [r.path for r in real_app.routes]
        assert "/health" in route_paths
        assert "/api/settings" in route_paths

    @pytest.mark.asyncio()
    @patch("maf.app.create_orchestrator")
    @patch("maf.app.create_client")
    @patch("maf.app.DevServer")
    async def test_health_endpoint_response(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_create_orchestrator: MagicMock,
    ) -> None:
        from fastapi import FastAPI
        from httpx import ASGITransport, AsyncClient

        from maf.app import build_app

        real_app = FastAPI()
        mock_workflow = MagicMock()
        mock_workflow.as_agent.return_value = MagicMock()
        mock_create_orchestrator.return_value = mock_workflow

        mock_server = MagicMock()
        mock_server.get_app.return_value = real_app
        mock_server_cls.return_value = mock_server

        build_app()

        async with AsyncClient(
            transport=ASGITransport(app=real_app), base_url="http://test"
        ) as client:
            resp = await client.get("/health")
            assert resp.status_code == 200
            assert resp.json() == {"status": "ok"}

    @pytest.mark.asyncio()
    @patch("maf.app.create_orchestrator")
    @patch("maf.app.create_client")
    @patch("maf.app.DevServer")
    async def test_settings_endpoint_response(
        self,
        mock_server_cls: MagicMock,
        mock_create_client: MagicMock,
        mock_create_orchestrator: MagicMock,
    ) -> None:
        from fastapi import FastAPI
        from httpx import ASGITransport, AsyncClient

        from maf.app import build_app

        real_app = FastAPI()
        mock_workflow = MagicMock()
        mock_workflow.as_agent.return_value = MagicMock()
        mock_create_orchestrator.return_value = mock_workflow

        mock_server = MagicMock()
        mock_server.get_app.return_value = real_app
        mock_server_cls.return_value = mock_server

        build_app()

        async with AsyncClient(
            transport=ASGITransport(app=real_app), base_url="http://test"
        ) as client:
            resp = await client.get("/api/settings")
            assert resp.status_code == 200
            data = resp.json()
            assert data["endpoint"] == "https://test.openai.azure.com/"
            assert data["deployment"] == "gpt-4o"
