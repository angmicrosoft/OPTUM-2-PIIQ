# MAF — Microsoft Agent Framework

Multi-agent NL2SQL pipeline for the PIIQ AI Data Product, built on the
[Microsoft Agent Framework](https://github.com/microsoft/agent-framework).
Uses `HandoffBuilder` orchestration to route user questions through four
specialised agents:

| Agent | Story | Responsibility |
|-------|-------|----------------|
| LLM Orchestrator | US-408 | Intent classification, routing, multi-turn context |
| Data Retrieval | US-409 | NL2SQL, Databricks query execution |
| Causal Analytics | US-410 | Trend analysis, under-indexing detection |
| Narrative Generation | US-411 | Grounded summary generation |

## Prerequisites

- Python ≥ 3.11
- [`uv`](https://docs.astral.sh/uv/) installed (`pip install uv` or see uv docs)
- Azure OpenAI resource with a Responses-capable deployment

## Setup

```bash
cd maf
uv sync                # install all dependencies into .venv
cp .env.example .env   # then fill in real values
```

## Running Tests

```bash
uv run pytest              # run all tests
uv run pytest -v           # verbose output
uv run pytest --cov=maf    # with coverage
```

## Running the Linter

```bash
uv run ruff check src/ tests/       # lint
uv run ruff format src/ tests/      # auto-format
```

## Project Structure

```
maf/
├── pyproject.toml            # project config, deps, ruff/pytest settings
├── .env.example              # environment variable template
├── .gitignore
├── README.md
├── src/maf/
│   ├── __init__.py           # top-level convenience exports
│   ├── __main__.py           # python -m maf entry point
│   ├── app.py                # DevUI + custom API server
│   ├── config.py             # frozen dataclass Settings from env vars
│   ├── exceptions.py         # MAFError exception hierarchy
│   ├── agents/
│   │   ├── __init__.py
│   │   ├── orchestrator.py   # MagenticBuilder orchestration pipeline
│   │   ├── data_retrieval.py # NL2SQL + Databricks query agent
│   │   ├── causal_analytics.py # Trend & influencing factor analysis
│   │   └── narrative.py      # Prescriber-ready summary generation
│   └── tools/
│       ├── __init__.py
│       └── databricks.py     # Read-only Databricks query tool
└── tests/
    ├── conftest.py            # shared fixtures
    ├── test_smoke.py          # smoke tests (US-407 AC)
    └── test_app.py            # DevUI app tests
```

## Quick Start

```python
import asyncio
from maf import create_orchestrator

async def main():
    pipeline = create_orchestrator()
    response = await pipeline.run("How has DrugA TRx trended over the last 6 months?")
    print(response)

asyncio.run(main())
```

## Adding a New Agent

1. Create the agent file in `src/maf/agents/`:

```python
from agent_framework import Agent
from agent_framework.azure import AzureOpenAIResponsesClient

def create_my_agent(client: AzureOpenAIResponsesClient) -> Agent:
    return client.as_agent(
        name="my_agent",
        instructions="Agent instructions here.",
        description="What this agent does.",
    )
```

2. Register it in `orchestrator.py` as a participant in the `MagenticBuilder`.

3. Run tests to verify:

```bash
uv run pytest tests/test_my_agent.py -v
```

## Environment Variables

See [.env.example](.env.example) for the full list. Key variables:

| Variable | Required | Description |
|----------|----------|-------------|
| `AZURE_OPENAI_ENDPOINT` | Yes | Azure OpenAI resource URL |
| `AZURE_OPENAI_RESPONSES_DEPLOYMENT_NAME` | No (default: `gpt-4o`) | Deployment name |
| `AZURE_OPENAI_API_VERSION` | No (default: `2024-02-01`) | API version |
| `DATABRICKS_HOST` | Yes | Databricks workspace URL |
| `DATABRICKS_HTTP_PATH` | Yes | SQL warehouse HTTP path |
| `DATABRICKS_TOKEN` | Yes | Personal access token |
| `LOG_LEVEL` | No (default: `INFO`) | Minimum log level |
| `MAF_PORT` | No (default: `8090`) | DevUI server port |
| `MAF_HOST` | No (default: `127.0.0.1`) | DevUI server host |

## Running the DevUI

Start the Agent Framework DevUI with the PIIQ orchestrator:

```bash
uv run python -m maf.app
# or
uv run python -m maf
```

The DevUI opens at `http://127.0.0.1:8090` with:

- **Chat UI** — interactive conversation with the PIIQ orchestrator
- **OpenAI-compatible API** — `/threads`, `/runs` endpoints for programmatic access
- **`GET /health`** — liveness check
- **`GET /api/settings`** — current deployment configuration

To change the port or host:

```bash
MAF_PORT=9000 uv run python -m maf.app
```
| `DEFAULT_TOKEN_BUDGET` | No (default: `8000`) | Per-session token ceiling |