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

from agent_framework._sessions import InMemoryHistoryProvider  # noqa: E402
from agent_framework._workflows._agent import WorkflowAgent  # noqa: E402
from agent_framework_devui import DevServer  # noqa: E402

from maf.agents.orchestrator import (  # noqa: E402
    OrchestrationMode,
    create_client,
    create_handoff_orchestrator,
    create_orchestrator,
    create_orchestrator_by_mode,
    create_sequential_orchestrator,
)
from maf.config import get_settings  # noqa: E402

PORT = int(os.environ.get("MAF_PORT", "8090"))
HOST = os.environ.get("MAF_HOST", "127.0.0.1")


def _workflow_to_entity(workflow, name: str) -> WorkflowAgent:
    """Wrap a Workflow as a WorkflowAgent without persisting internal outputs.

    The default ``as_agent()`` adds an ``InMemoryHistoryProvider`` that
    stores all outputs — including internal orchestration tool-call IDs.
    On the next turn those IDs are replayed to Azure OpenAI which rejects
    them as duplicates.  Disabling ``store_outputs`` prevents this.
    """
    provider = InMemoryHistoryProvider(store_outputs=False)
    return WorkflowAgent(workflow=workflow, name=name, context_providers=[provider])


def build_app(mode: OrchestrationMode = "magentic") -> DevServer:
    """Build the DevServer with PIIQ agents and custom routes.

    All three orchestration modes (magentic, handoff, sequential) are
    registered as selectable entities in the DevUI.  The *mode* argument
    only controls which one is reported as 'current' by the API.

    Args:
        mode: Default orchestration mode for the ``/api/orchestration/current`` endpoint.
    """
    server = DevServer(port=PORT, host=HOST)

    # --- Build all three workflow variants and register as DevUI entities ---
    client = create_client()

    magentic_wf = create_orchestrator(client=client)
    handoff_wf = create_handoff_orchestrator(client=client)
    sequential_wf = create_sequential_orchestrator(client=client)

    server.register_entities([
        _workflow_to_entity(magentic_wf, "PIIQ-Magentic"),
        _workflow_to_entity(handoff_wf, "PIIQ-Handoff"),
        _workflow_to_entity(sequential_wf, "PIIQ-Sequential"),
    ])

    # --- Custom API routes ---
    app = server.get_app()

    # The DevServer mounts a static-file catch-all at "/" which shadows
    # routes added after get_app().  Move the UI mount to the end so our
    # API routes are matched first.
    ui_mount = None
    for i, route in enumerate(app.routes):
        if getattr(route, "name", None) == "ui":
            ui_mount = app.routes.pop(i)
            break

    @app.get("/api/settings")
    async def api_settings() -> dict[str, str]:
        settings = get_settings()
        return {
            "endpoint": settings.azure_openai_endpoint,
            "deployment": settings.azure_openai_deployment,
        }

    @app.get("/api/orchestration/modes")
    async def list_modes() -> dict[str, list[str]]:
        """Return all supported orchestration modes."""
        return {"modes": ["magentic", "handoff", "sequential"]}

    @app.get("/api/orchestration/current")
    async def current_mode() -> dict[str, str]:
        """Return the active orchestration mode."""
        return {"mode": mode}

    # Re-append the UI mount so it stays last
    if ui_mount is not None:
        app.routes.append(ui_mount)

    return server


def main() -> None:
    """Entry point — build and run the DevUI server."""
    import uvicorn

    server = build_app()
    uvicorn.run(server.get_app(), host=HOST, port=PORT)


if __name__ == "__main__":
    main()
