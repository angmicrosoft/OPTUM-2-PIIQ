"""Execute the PIIQ POC database setup SQL against Databricks.

Usage:
    uv run python databricks/run_setup.py
"""

import os
import sys

from databricks import sql as databricks_sql
from dotenv import load_dotenv

load_dotenv()

REQUIRED_ENV = ["DATABRICKS_HOST", "DATABRICKS_HTTP_PATH", "DATABRICKS_TOKEN"]
SETUP_SQL_PATH = os.path.join(os.path.dirname(__file__), "setup_piiq_database.sql")


def _strip_inline_comment(line: str) -> str:
    """Remove trailing -- comments that are not inside string literals."""
    in_single = False
    in_double = False
    i = 0
    while i < len(line):
        ch = line[i]
        if ch == "'" and not in_double:
            in_single = not in_single
        elif ch == '"' and not in_single:
            in_double = not in_double
        elif ch == "-" and not in_single and not in_double:
            if i + 1 < len(line) and line[i + 1] == "-":
                return line[:i].rstrip()
        i += 1
    return line


def _split_statements(sql_text: str) -> list[str]:
    """Split a SQL file into individual statements, skipping comments-only blocks."""
    statements: list[str] = []
    current: list[str] = []
    for line in sql_text.splitlines():
        stripped = line.strip()
        # Skip pure comment lines and blank lines for statement detection
        if stripped.startswith("--") or stripped == "":
            continue
        current.append(line)
        # Strip inline comments before checking for semicolon terminator
        code_only = _strip_inline_comment(stripped)
        if code_only.endswith(";"):
            stmt = "\n".join(current).strip().rstrip(";").strip()
            if stmt:
                statements.append(stmt)
            current = []
    # Capture any trailing statement without semicolon
    if current:
        stmt = "\n".join(current).strip().rstrip(";").strip()
        if stmt:
            statements.append(stmt)
    return statements


def main() -> None:
    missing = [v for v in REQUIRED_ENV if not os.getenv(v)]
    if missing:
        print(f"ERROR: Missing environment variables: {', '.join(missing)}")
        print("Copy .env.example to .env and fill in your Databricks values.")
        sys.exit(1)

    host = os.environ["DATABRICKS_HOST"]
    http_path = os.environ["DATABRICKS_HTTP_PATH"]
    token = os.environ["DATABRICKS_TOKEN"]

    print(f"Connecting to {host} ...")
    with databricks_sql.connect(
        server_hostname=host.replace("https://", "").rstrip("/"),
        http_path=http_path,
        access_token=token,
    ) as conn:
        with conn.cursor() as cursor:
            with open(SETUP_SQL_PATH, encoding="utf-8") as f:
                sql_text = f.read()

            statements = _split_statements(sql_text)
            total = len(statements)
            print(f"Parsed {total} SQL statements.\n")

            for i, stmt in enumerate(statements, 1):
                # Show first 80 chars of each statement
                preview = stmt.replace("\n", " ")[:80]
                print(f"[{i}/{total}] {preview} ...")
                try:
                    cursor.execute(stmt)
                    # Print results for SELECT statements
                    if stmt.strip().upper().startswith("SELECT"):
                        rows = cursor.fetchall()
                        cols = [desc[0] for desc in cursor.description]
                        print(f"         → {len(rows)} rows returned")
                        # Print header
                        print("         " + " | ".join(f"{c:<30}" for c in cols))
                        print("         " + "-" * (32 * len(cols)))
                        for row in rows[:20]:  # Cap at 20 rows for display
                            print("         " + " | ".join(f"{str(v):<30}" for v in row))
                        if len(rows) > 20:
                            print(f"         ... ({len(rows) - 20} more rows)")
                    else:
                        print("         → OK")
                except Exception as exc:
                    print(f"         → FAILED: {exc}")
                    # Continue to next statement
            print("\nSetup complete.")


if __name__ == "__main__":
    main()
