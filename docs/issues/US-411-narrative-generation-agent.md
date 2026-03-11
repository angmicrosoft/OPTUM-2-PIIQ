---
title: "[US-411] Create Narrative Generation Agent"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
parent-story: "US-402"
depends-on: "US-407, US-409, US-410"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-experiment-1-maf", "scope-narrative"]
---

## User Story

**As an** ISE Engineer,
**I want** a Narrative Generation Agent that converts `RetrievalResult` and `InsightObject` inputs into grounded, professional-tone summaries tailored for field prescriber and executive audiences,
**so that** every pipeline response is readable, scoped to the intended drug, traceable to source data, and free from hallucinated claims.

## Background / Context

Raw data rows and structured insight objects are not consumable by field representatives or executives without translation into clear, concise language. The Narrative Generation Agent is the final stage of the Experiment 1 pipeline.

Per Architecture Option 1, it is responsible for:

* **Audience-aware narrative synthesis** — producing prescriber-ready narratives (actionable, field-contextualised) and executive-ready summaries (strategic, concise, anomaly-highlighted)
* **Grounded citations** — every claim in the narrative is backed by a reference to a specific row or statistic in the `RetrievalResult` or `InsightObject`
* **Drug scope enforcement** — narratives are restricted to the PIIQ drug(s) in scope; references to out-of-scope products are blocked or flagged
* **Insufficient-data handling** — when upstream inputs are sparse or low-confidence, the narrative flags this explicitly rather than generating speculative content
* **Validation hook** — a post-generation grounding check verifies that all numeric claims in the narrative match source data before delivery to the caller

The agent receives both a `RetrievalResult` and zero or more `InsightObject` instances from the Orchestrator. For descriptive questions (PQ-001), only `RetrievalResult` is needed. For explanatory and recommendatory questions (PQ-004, PQ-005, PQ-006), `InsightObject` inputs drive the narrative body.

## Scope

* Narrative Generation Agent class implementing the base agent contract from US-407
* Audience routing: selects narrative template (prescriber-ready vs executive-ready) based on audience flag in `AgentContext`
* Prescriber-ready template: concise, action-oriented, metric-anchored (e.g., "Dr. Smith's TRx share declined 4 pp in Q3 — primary factor: formulary tier change in IL")
* Executive-ready template: strategic framing, portfolio-level trend, anomaly callouts, recommended next steps
* Citation insertion: appends inline data references (`[Source: dim_prescriber row 1042, executed_at 2026-03-11]`) for every quantitative claim
* Drug scope enforcement: validates all entity references in the generated text against the allowed drug list in `AgentContext`; replaces or removes out-of-scope references
* Insufficient-data path: when input confidence is below threshold or `row_count` is zero, returns a structured refusal narrative ("Insufficient data available for this period — please broaden the date range or verify prescriber ID")
* Grounding validation hook: post-generation pass that checks numeric values in narrative text against source `RetrievalResult` rows; marks narrative as `grounded: true/false`
* Response object: `NarrativeResponse` with fields `text`, `audience`, `grounded`, `citations`, `flagged_claims`, `drug_scope_checked`

## Acceptance Criteria

- [ ] Narrative Generation Agent registered in the agent registry and resolves successfully
- [ ] Prescriber-ready narrative produced for PQ-001 (drug performance over time) — text is concise, metric-anchored, and matches source data values
- [ ] Executive-ready narrative produced for PQ-003 (ICD-10 market comparison) — strategic framing and anomaly callout present
- [ ] Inline citations inserted for every quantitative claim; each citation traces to a named source in `RetrievalResult`
- [ ] Drug scope enforcement blocks a narrative referencing an out-of-scope competitor drug — substitution or removal applied and logged
- [ ] Insufficient-data path returns structured refusal narrative when `row_count == 0` or upstream `confidence_score < 0.5`
- [ ] Grounding validation passes for all 6 PQ narratives — no numeric value in output text differs from source by more than rounding tolerance
- [ ] `NarrativeResponse` returned with all fields populated: `text`, `audience`, `grounded`, `citations`, `flagged_claims`, `drug_scope_checked`
- [ ] Narratives for PQ-005 (field recommendations) include a recommended action derived from `InsightObject.recommended_action`

## Definition of Done

- [ ] All acceptance criteria checked
- [ ] Unit tests cover prescriber-ready template, executive-ready template, citation insertion, scope enforcement, and insufficient-data path
- [ ] Integration test: end-to-end call from Orchestrator → Data Retrieval → Causal Analytics → Narrative Generation produces a grounded `NarrativeResponse` for PQ-004
- [ ] Grounding validation hook tested against a deliberately altered numeric value — correctly sets `grounded: false`
- [ ] Code reviewed; no hardcoded drug names, audience types, or narrative templates embedded outside configuration
- [ ] Narrative log emits `trace_id`, `audience`, `grounded`, `citation_count`, and `duration_ms` for each invocation

## Linked Stories

| Story  | Relationship  | Title                                                      |
|--------|---------------|------------------------------------------------------------|
| US-402 | Parent        | Experiment 1 — Custom Multi-Agent NL2SQL                   |
| US-407 | Depends on    | Create base structure for the MAF agent framework          |
| US-408 | Called by     | Create LLM Orchestrator Agent                              |
| US-409 | Receives from | Create Data Retrieval Agent                                |
| US-410 | Receives from | Create Causal Analytics Agent                              |

## Architecture Reference

See [Architecture.md](../../References/Architecture.md) — Option 1, **Narrative Generation Agent** section: "Converts analytics output into prescriber-ready and executive-ready summaries; ensures professional tone and grounded citations; enforces drug scope; flags insufficient data."
