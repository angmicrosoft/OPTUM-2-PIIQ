---
title: "[US-409] Create Data Retrieval Agent"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
parent-story: "US-402"
depends-on: "US-407"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-experiment-1-maf", "scope-nl2sql"]
---

## User Story

**As an** ISE Engineer,
**I want** a Data Retrieval Agent that translates the Orchestrator's retrieval requests into parameterized SQL, executes them against the PIIQ star schema in Databricks / Fabric DEV, and returns structured grounding data,
**so that** every downstream agent operates on verified, source-traceable data and no response is generated without a corresponding data record.

## Background / Context

The Data Retrieval Agent is the interface between the natural language pipeline and the PIIQ data store. When the LLM Orchestrator classifies a question and determines data is needed, it routes the enriched context to this agent.

Per Architecture Option 1, the Data Retrieval Agent is responsible for:

* **Entity-to-schema mapping** — resolving drug names, prescriber IDs, geographies, and time periods to the correct PIIQ star schema tables and columns using the AI-assisted data dictionary (US-501/US-502)
* **SQL generation** — producing parameterized SQL with correct dimensional joins, temporal filters, and aggregate functions
* **Safe query execution** — running queries against Databricks / Fabric DEV in read-only mode; write operations are explicitly blocked
* **Result packaging** — returning structured result sets with row counts, column metadata, and a source-trace reference (table, query hash, execution timestamp) for grounding validation

The agent must correctly serve all 6 priority questions (PQ-001–PQ-006), from simple time-series retrieval (PQ-001) to multi-dimensional competitive comparisons (PQ-002, PQ-007).

## Scope

* Data Retrieval Agent class implementing the base agent contract from US-407
* Entity resolution: maps question entities (drug, prescriber, geography, time period) to PIIQ star schema using dictionary context injected by the Orchestrator
* SQL generation: produces parameterized SQL for all 6 PQ query patterns — time-series, market-share, geographic, prescriber-level, competitor-uptake
* Dimensional join logic: correctly joins fact tables to relevant dimension tables (dim_drug, dim_prescriber, dim_geography, dim_time)
* Temporal filter logic: resolves relative periods ("last 6 months", "Q3 2024") to concrete date ranges from dim_time
* Read-only enforcement: uses the Databricks / Fabric DEV connection factory from US-407 with write-block enabled
* Result packaging: returns a `RetrievalResult` object with `rows`, `columns`, `row_count`, `query`, `executed_at`, `source_table_refs`
* Error handling: returns structured error objects (schema mismatch, no rows, query timeout) without raising unhandled exceptions

## Acceptance Criteria

- [ ] Data Retrieval Agent registered in the agent registry and resolves successfully
- [ ] Entity resolution correctly maps drug name, prescriber ID, geography, and time period to PIIQ schema fields — verified against data dictionary (US-501/US-502)
- [ ] Valid parameterized SQL generated for each of the 6 priority question patterns (PQ-001–PQ-006) — SQL passes syntax validation before execution
- [ ] Dimensional joins include at minimum: fact-to-dim_drug, fact-to-dim_prescriber, fact-to-dim_geography, fact-to-dim_time
- [ ] Relative time expressions ("last 6 months") resolve to correct concrete date ranges using dim_time
- [ ] All queries execute in read-only mode; a test write attempt raises `ReadOnlyViolationError`
- [ ] `RetrievalResult` returned with `rows`, `columns`, `row_count`, `query`, `executed_at`, and `source_table_refs` populated
- [ ] Structured error returned (not exception raised) when no rows match, schema entity is unresolved, or query times out
- [ ] Results pass grounding check: every row in `RetrievalResult` is traceable to a named source table

## Definition of Done

- [ ] All acceptance criteria checked
- [ ] Unit tests cover entity resolution, SQL generation for all 6 PQ patterns, and read-only enforcement
- [ ] Integration test: agent executes a live query against Databricks / Fabric DEV and returns a non-empty `RetrievalResult` for at least one PQ
- [ ] Code reviewed; no hardcoded table names, column names, or connection strings
- [ ] Retrieval log emits `trace_id`, `query_hash`, `row_count`, and `duration_ms` for each invocation

## Linked Stories

| Story  | Relationship  | Title                                                      |
|--------|---------------|------------------------------------------------------------|
| US-402 | Parent        | Experiment 1 — Custom Multi-Agent NL2SQL                   |
| US-407 | Depends on    | Create base structure for the MAF agent framework          |
| US-408 | Called by     | Create LLM Orchestrator Agent                              |
| US-501 | Depends on    | Data Dictionary Construction                               |
| US-502 | Depends on    | Source View Field Extraction                               |

## Architecture Reference

See [Architecture.md](../../References/Architecture.md) — Option 1, **Data Retrieval Agent** section: "Connects to Databricks / Fabric DEV, maps entities to PIIQ star schema using the AI-assisted data dictionary, generates parameterized SQL with dimensional joins and temporal filters, executes queries (read-only), and returns grounding data."
