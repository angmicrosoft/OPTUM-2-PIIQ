"""Databricks read-only query tool for PIIQ star schema access.

Provides a thin wrapper around databricks-sql-connector that enforces
read-only access by rejecting write-oriented SQL statements.
"""

from __future__ import annotations

import logging
import os
import re

from maf.exceptions import ReadOnlyViolationError

logger = logging.getLogger(__name__)

_WRITE_PATTERN = re.compile(
    r"\b(INSERT|UPDATE|DELETE|DROP|ALTER|CREATE|TRUNCATE|MERGE|REPLACE|GRANT|REVOKE)\b",
    re.IGNORECASE,
)


def _assert_readonly(sql: str) -> None:
    """Raise ReadOnlyViolationError if *sql* contains write operations."""
    match = _WRITE_PATTERN.search(sql)
    if match:
        raise ReadOnlyViolationError(
            f"Write operation '{match.group()}' is not allowed. "
            "Only read-only (SELECT) queries are permitted."
        )


def execute_readonly_query(sql: str) -> str:
    """Execute a read-only SQL query against Databricks and return results as text.

    Validates *sql* is a read-only statement before execution. Results are
    returned as a tab-separated string with a header row.

    Args:
        sql: SQL SELECT statement to execute.

    Returns:
        Tab-separated result string (header + rows).

    Raises:
        ReadOnlyViolationError: When *sql* contains write operations.
        RuntimeError: When Databricks connection env vars are missing.
    """
    _assert_readonly(sql)

    host = os.environ.get("DATABRICKS_HOST")
    http_path = os.environ.get("DATABRICKS_HTTP_PATH")
    token = os.environ.get("DATABRICKS_TOKEN")

    if not all([host, http_path, token]):
        raise RuntimeError(
            "Databricks connection requires DATABRICKS_HOST, "
            "DATABRICKS_HTTP_PATH, and DATABRICKS_TOKEN environment variables."
        )

    try:
        from databricks import sql as dbsql  # noqa: I001
    except ImportError as exc:
        raise RuntimeError(
            "databricks-sql-connector is required. Install with: "
            "pip install databricks-sql-connector"
        ) from exc

    logger.info("Executing read-only query against Databricks")

    with dbsql.connect(
        server_hostname=host,
        http_path=http_path,
        access_token=token,
    ) as conn:
        with conn.cursor() as cursor:
            cursor.execute(sql)
            columns = [desc[0] for desc in cursor.description]
            rows = cursor.fetchall()

    header = "\t".join(columns)
    body = "\n".join("\t".join(str(val) for val in row) for row in rows)
    return f"{header}\n{body}" if body else header
