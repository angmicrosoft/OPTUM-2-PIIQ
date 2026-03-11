---
title: "[US-402] Experiment 1 — Custom Multi-Agent NL2SQL Pipeline (Microsoft Agent Framework)"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-experiment-1-maf", "scope-nl2sql"]
child-stories: ["US-407", "US-408", "US-409", "US-410", "US-411"]
---

## User Story

**As an** ISE Engineer,
**I want** Experiment 1 to implement a custom multi-agent NL2SQL pipeline using the Microsoft Agent Framework (MAF),
**so that** we can evaluate whether domain-specific multi-agent decomposition (Intent → Schema → SQL → Retrieval → Narrative → Validation) improves NL2SQL accuracy and response quality over a single-step approach.

## Background / Context

Experiment 1 uses the **Microsoft Agent Framework (MAF)** to build a custom multi-agent orchestration pipeline for NL2SQL. This aligns with Architecture Option 1 — a domain-specific multi-agent system where a central LLM Orchestrator coordinates specialised agents, each responsible for a distinct step in translating a natural language question into a grounded narrative answer against the PIIQ star schema.

**Agent Composition:**

| # | Agent | Responsibility |
|---|-------|----------------|
| 1 | **LLM Orchestrator Agent** | Interprets questions, classifies intent (descriptive / comparative / explanatory / recommendatory), plans tool invocation, supports pre-defined and ad-hoc flows, handles multi-turn context, and enforces data access rules |
| 2 | **Data Retrieval Agent** | Connects to Databricks / Fabric DEV, maps entities to PIIQ star schema using the AI-assisted data dictionary, generates parameterized SQL with dimensional joins and temporal filters, executes queries (read-only), and returns grounding data |
| 3 | **Causal Analytics Agent** | Performs correlation-based influencing-factor analysis, supports trend change explanation, identifies under-indexing states and prescribers, analyzes competitor uptake, and produces structured insight objects |
| 4 | **Narrative Generation Agent** | Converts analytics output into prescriber-ready and executive-ready summaries; ensures professional tone and grounded citations; enforces drug scope; flags insufficient data |

The pipeline extends with a **Validation step** (within the Narrative Generation Agent or as a post-processing hook) that verifies response grounding against source data before delivery.

Experiment 1 is evaluated against the same ground truth question-answer pairs as Experiment 2 (H-Star) to enable direct comparison.

## Child Stories

| Story  | Title                                              | Status      |
|--------|----------------------------------------------------|-------------|
| US-407 | Create base structure for the MAF agent framework  | Not Started |
| US-408 | Create LLM Orchestrator Agent                      | Not Started |
| US-409 | Create Data Retrieval Agent                        | Not Started |
| US-410 | Create Causal Analytics Agent                      | Not Started |
| US-411 | Create Narrative Generation Agent                  | Not Started |

## Scope

- Microsoft Agent Framework (MAF) implementation
- All 4 specialised agents implemented and orchestrated by the LLM Orchestrator Agent
- Run against 6-month PIIQ data subset (Fabric DEV / Databricks delta tables — read-only)
- Evaluated against ground truth for all 6 priority questions (PQ-001–PQ-006)
- Token budget: prefer Claude Sonnet 4.6 (1x multiplier); Opus 4.5 at 3x — monitor usage (NFR-013)
- Azure integration: Azure OpenAI, Azure Identity, Azure container hosting

## Acceptance Criteria

- [ ] MAF base framework structure is in place (US-407 complete)
- [ ] LLM Orchestrator Agent implemented and routes questions to correct downstream agents (US-408 complete)
- [ ] Data Retrieval Agent connects to Databricks DEV, generates valid parameterized SQL, and returns grounding results for all 6 PQs
- [ ] Causal Analytics Agent produces structured insight objects for trend and under-indexing questions
- [ ] Narrative Generation Agent produces grounded, professional-tone summaries and correctly flags out-of-scope or insufficient data
- [ ] Pipeline generates syntactically valid and semantically correct SQL for all 6 priority questions (PQ-001–PQ-006)
- [ ] Experiment 1 results can be compared directly against Experiment 2 on same questions and ground truth
- [ ] Token usage monitored per user/session; stays within budget (NFR-013)

## Definition of Done

- [ ] All 4 agents implemented and orchestrated end-to-end by the LLM Orchestrator
- [ ] All 6 PQs tested against ground truth; accuracy score documented
- [ ] Agent orchestration logs traceable (orchestrator → retrieval → analytics → narrative)
- [ ] New agents can be added without architecture changes (pipeline is extensible)
- [ ] Token budget monitored; Claude Sonnet 4.6 used by default
- [ ] No hardcoded credentials; Azure Identity used for all service authentication

## Linked PRD Requirements

| Type       | ID       | Description                                                        |
|------------|----------|--------------------------------------------------------------------|
| Goal       | G-002    | Demonstrate NL2SQL accuracy across two experiments                 |
| Goal       | G-004    | Demonstrate replicable custom agent architecture patterns          |
| Functional | FR-510   | Experiment 1 — custom multi-agent NL2SQL implementation (MAF)      |
| Functional | FR-702   | Data-grounded responses; no hallucination                          |
| NFR        | NFR-001  | 100% of priority-question responses traceable to source data       |
| NFR        | NFR-013  | Token budget: 800 req/user/month; prefer Sonnet 4.6 (1x)          |

## Architecture Reference

See [Architecture.md](../../References/Architecture.md) — Option 1: Custom Multi-Agent Orchestration (Microsoft Agent Framework) for full agent composition and evaluation target specification.
