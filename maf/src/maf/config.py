"""Environment-driven configuration for the MAF framework."""

from __future__ import annotations

import os
from dataclasses import dataclass, field
from functools import lru_cache

from dotenv import load_dotenv


@dataclass(frozen=True)
class Settings:
    """MAF framework settings loaded from environment variables.

    All fields map to entries in .env.example.
    """

    # Azure OpenAI
    azure_openai_endpoint: str
    azure_openai_deployment: str
    azure_openai_api_version: str

    # Databricks / Fabric DEV
    databricks_host: str
    databricks_http_path: str
    databricks_token: str

    # Application
    log_level: str = field(default="INFO")
    default_token_budget: int = field(default=8000)


@lru_cache(maxsize=1)
def get_settings() -> Settings:
    """Load settings from environment variables (and .env file if present).

    Returns:
        A frozen Settings dataclass instance.

    Raises:
        KeyError: If a required environment variable is missing.
    """
    load_dotenv()
    return Settings(
        azure_openai_endpoint=os.environ["AZURE_OPENAI_ENDPOINT"],
        azure_openai_deployment=os.environ.get("AZURE_OPENAI_RESPONSES_DEPLOYMENT_NAME", "gpt-4o"),
        azure_openai_api_version=os.environ.get("AZURE_OPENAI_API_VERSION", "preview"),
        databricks_host=os.environ["DATABRICKS_HOST"],
        databricks_http_path=os.environ["DATABRICKS_HTTP_PATH"],
        databricks_token=os.environ["DATABRICKS_TOKEN"],
        log_level=os.environ.get("LOG_LEVEL", "INFO"),
        default_token_budget=int(os.environ.get("DEFAULT_TOKEN_BUDGET", "8000")),
    )
