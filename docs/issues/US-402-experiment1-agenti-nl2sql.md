---
title: "[US-402] Experiment 1 — Agenti Multi-Agent NL2SQL Pipeline"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-experiment-1-agenti", "scope-nl2sql"]
---

## User Story

**As an** ISE Engineer,
**I want** Experiment 1 to implement an Agenti multi-agent pipeline that orchestrates specialised agents for NL2SQL query generation and reasoning,
**so that** we can evaluate whether multi-agent decomposition (Intent → Schema → SQL → Retrieval → Narrative → Validation) improves NL2SQL accuracy and response quality over a single-step approach.

## Background / Context

Experiment 1 uses the **Agenti framework** to build a custom multi-agent orchestration pipeline for NL2SQL. Six specialised agents work in sequence, each responsible for a distinct step in translating a natural language question into a grounded, narrative answer against the PIIQ star schema.

**Agent Composition:**
1. **Intent Agent** — classifies question type (descriptive / comparative / explanatory / recommendatory) and extracts entities (drug names, prescriber IDs, geographies, time periods)
2. **Schema Agent** — maps extracted entities to PIIQ star schema using the AI-assisted data dictionary; resolves ambiguous references
3. **SQL Agent** — generates parameterized SQL with dimensional joins, aggregations, and temporal filters
4. **Retrieval Agent** — executes generated SQL against the DEV data store; collects grounding data
5. **Narrative Agent** — synthesises retrieved data into grounded narrative using the configured LLM (Claude Sonnet 4.6 preferred for token efficiency)
6. **Validation Agent** — verifies response grounding against source data; enforces drug scope; flags insufficient data

Experiment 1 is evaluated against the same ground truth question-answer pairs as Experiment 2 (H-Star) to enable direct comparison.

## Scope

- Agenti framework implementation
- All 6 agents implemented and orchestrated
- Run against 6-month PIIQ data subset (Fabric DEV / Databricks delta tables — read-only)
- Evaluated against ground truth for all 6 priority questions (PQ-001–PQ-006)
- Token budget: prefer Claude Sonnet 4.6 (1x multiplier); Opus 4.5 at 3x — monitor usage (NFR-013)

## Acceptance Criteria

- [ ] Six specialised agents implemented: Intent, Schema, SQL, Retrieval, Narrative, Validation
- [ ] Pipeline generates syntactically valid and semantically correct SQL for all 6 priority questions (PQ-001–PQ-006)
- [ ] SQL queries return correct results against the 6-month PIIQ data subset
- [ ] Validation Agent correctly flags responses where data is insufficient or outside drug scope
- [ ] Experiment 1 results can be compared directly against Experiment 2 on same questions and ground truth
- [ ] Token usage monitored per user/session; stays within budget (NFR-013)

## Definition of Done

- [ ] All 6 agents implemented and orchestrated end-to-end
- [ ] All 6 PQs tested against ground truth; accuracy score documented
- [ ] Agent orchestration logs traceable (intent → schema → SQL → retrieval → narrative → validation)
- [ ] Token budget monitored; Claude Sonnet 4.6 used by default
- [ ] Code reviewed; no hardcoded credentials

## Linked PRD Requirements

| Type       | ID       | Description                                                        |
|------------|----------|--------------------------------------------------------------------|
| Goal       | G-002    | Demonstrate NL2SQL accuracy across two experiments                 |
| Goal       | G-004    | Demonstrate replicable custom agent architecture patterns          |
| Functional | FR-510   | Experiment 1 — Agenti multi-agent NL2SQL implementation            |
| Functional | FR-702   | Data-grounded responses; no hallucination                          |
| NFR        | NFR-001  | 100% of priority-question responses traceable to source data       |
| NFR        | NFR-013  | Token budget: 800 req/user/month; prefer Sonnet 4.6 (1x)          |

## Architecture Reference

See PRD Section 9.2 for full Agenti agent composition and evaluation target specification.
