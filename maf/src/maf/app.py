"""PIIQ DevUI application — serves the orchestrator via Agent Framework DevUI.

Launches the Agent Framework DevUI with the PIIQ orchestrator workflow
registered as an entity.  Custom API routes (/health, /api/settings) are
mounted on the same FastAPI app.

Run with::

    uv run python -m maf.app
"""

from __future__ import annotations

import os

from dotenv import load_dotenv

load_dotenv()

from agent_framework_devui import DevServer  # noqa: E402

from maf.agents.orchestrator import create_client, create_orchestrator  # noqa: E402
from maf.config import get_settings  # noqa: E402

PORT = int(os.environ.get("MAF_PORT", "8090"))
HOST = os.environ.get("MAF_HOST", "127.0.0.1")


def build_app() -> DevServer:
    """Build the DevServer with PIIQ agents and custom routes."""
    server = DevServer(port=PORT, host=HOST)

    # --- Register PIIQ orchestrator workflow as a DevUI entity ---
    client = create_client()
    workflow = create_orchestrator(client=client)
    orchestrator_agent = workflow.as_agent()
    server.register_entities([orchestrator_agent])

    # --- Custom API routes ---
    app = server.get_app()

    @app.get("/health")
    async def health() -> dict[str, str]:
        return {"status": "ok"}

    @app.get("/api/settings")
    async def api_settings() -> dict[str, str]:
        settings = get_settings()
        return {
            "endpoint": settings.azure_openai_endpoint,
            "deployment": settings.azure_openai_deployment,
        }

    return server


def main() -> None:
    """Entry point — build and run the DevUI server."""
    import uvicorn

    server = build_app()
    uvicorn.run(server.get_app(), host=HOST, port=PORT)


if __name__ == "__main__":
    main()
