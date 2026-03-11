---
title: "[US-403] Experiment 2 — H-Star NL2SQL Reasoning Pipeline"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-experiment-2-hstar", "scope-nl2sql"]
---

## User Story

**As an** ISE Engineer,
**I want** Experiment 2 to implement the H-Star 6-stage reasoning pipeline (Semantic Parsing → Schema Mapping → SQL Generation → Data Retrieval → Narrative Generation → Validation Gate),
**so that** we can evaluate a structured, auditable NL2SQL approach and compare it against the Agenti multi-agent approach on the same PIIQ data and questions.

## Background / Context

Experiment 2 uses the **H-Star reasoning model** — a structured multi-stage pipeline that separates natural language understanding from data query construction into 6 distinct, auditable stages. Unlike the Agenti approach, H-Star provides explicit traceability at each stage rather than agent-to-agent coordination.

**6 Stages:**
1. **Stage 1 — Semantic Parsing (H layer):** Decomposes NL question into intent classification, entity extraction (drug, prescriber, geography, time), and relationship mapping
2. **Stage 2 — Schema Mapping (Star layer):** Maps entities to PIIQ star schema using AI-assisted data dictionary; entity-to-table, metric-to-fact, ICD-10 class grouping
3. **Stage 3 — SQL Generation:** Produces parameterized SQL with dimensional joins, aggregations (sum / count / percentage share / delta), temporal filters, competitor cohort filtering via ICD-10
4. **Stage 4 — Data Retrieval:** Executes SQL against DEV data store; retrieves result set as grounding context
5. **Stage 5 — Narrative Generation:** LLM produces grounded narrative in prescriber summary or portfolio digest format; correlation framing enforced; professional tone
6. **Stage 6 — Validation Gate:** Hallucination check (all cited metrics present in retrieved data); drug scope confirmation; insufficient-data flagging

Both experiments run against the same PIIQ data subset, data dictionary, and ground truth question-answer pairs to enable direct comparison.

## Scope

- H-Star model custom implementation (6 stages)
- Run against 6-month PIIQ data subset (Fabric DEV / Databricks delta tables — read-only)
- Evaluated against ground truth for all 6 priority questions (PQ-001–PQ-006)
- Token budget: prefer Claude Sonnet 4.6 (1x multiplier) (NFR-013)

## Acceptance Criteria

- [ ] All 6 H-Star stages implemented and traceable in query/execution logs
- [ ] Pipeline generates syntactically valid and semantically correct SQL for all 6 PQs
- [ ] Stage 6 Validation Gate correctly flags responses where data is insufficient or metrics are not present in retrieved data
- [ ] Hallucination check confirms all cited metrics exist in the retrieved data (FR-702)
- [ ] Results comparable with Experiment 1 (Agenti) on same questions and ground truth set

## Definition of Done

- [ ] All 6 stages implemented end-to-end and traceable in logs
- [ ] All 6 PQs tested against ground truth; accuracy score documented
- [ ] Validation Gate tested: at least one intentional hallucination-inducing query caught
- [ ] Token budget monitored; Claude Sonnet 4.6 used by default
- [ ] Code reviewed; no hardcoded credentials

## Linked PRD Requirements

| Type       | ID       | Description                                                       |
|------------|----------|-------------------------------------------------------------------|
| Goal       | G-002    | Demonstrate NL2SQL accuracy across two experiments                |
| Goal       | G-004    | Replicable custom agent architecture patterns                     |
| Functional | FR-502   | Experiment 2 — H-Star NL2SQL reasoning model                     |
| Functional | FR-702   | Data-grounded responses; no hallucination                         |
| NFR        | NFR-001  | 100% of priority-question responses traceable to source data      |
| NFR        | NFR-013  | Token budget management                                           |

## Architecture Reference

See PRD Section 9.3 for full H-Star stage definitions and evaluation target specification.
