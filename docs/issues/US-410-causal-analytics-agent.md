---
title: "[US-410] Create Causal Analytics Agent"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
parent-story: "US-402"
depends-on: "US-407, US-409"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-experiment-1-maf", "scope-analytics"]
---

## User Story

**As an** ISE Engineer,
**I want** a Causal Analytics Agent that analyses the structured data returned by the Data Retrieval Agent to surface influencing factors, trend changes, under-indexing patterns, and competitor uptake insights,
**so that** the Narrative Generation Agent can produce grounded explanatory and recommendatory answers for the priority questions that require more than a raw data summary.

## Background / Context

Several priority questions require analysis beyond data retrieval. PQ-004 asks why performance changed; PQ-005 asks for field recommendations; PQ-006 asks which states and prescribers are under-indexing. These questions demand a layer of structured reasoning over the retrieved data set.

Per Architecture Option 1, the Causal Analytics Agent is responsible for:

* **Influencing-factor analysis** — correlation-based identification of variables most associated with performance changes (e.g., prescriber age, geography, payer mix)
* **Trend change explanation** — segmenting time-series data to detect break points and annotate likely explanatory factors
* **Under-indexing detection** — comparing actual vs expected performance at state and prescriber level to identify gaps and rank them
* **Competitor uptake analysis** — benchmarking PIIQ drug performance against competitor molecules in comparable segments
* **Structured insight output** — packaging findings as `InsightObject` with fields for insight type, magnitude, confidence, supporting data references, and recommended action

The agent receives a `RetrievalResult` from the Data Retrieval Agent and returns one or more `InsightObject` instances to the Orchestrator, which forwards them to the Narrative Generation Agent.

## Scope

* Causal Analytics Agent class implementing the base agent contract from US-407
* Influencing-factor analysis: correlation scoring over retrieved data dimensions (geography, prescriber segment, payer type, time period)
* Trend analysis: break-point detection on time-series data; factor annotation per break
* Under-indexing detection: calculates expected vs actual performance ratio at state and prescriber level; ranks gaps descending by magnitude
* Competitor benchmarking: computes share-of-voice and growth-rate delta between PIIQ drug and identified competitors within the same segment
* `InsightObject` schema: fields for `insight_type`, `subject`, `magnitude`, `direction`, `confidence_score`, `supporting_rows`, `recommended_action`
* Handles cases where data is insufficient to reach a confidence threshold — returns a low-confidence insight flagged for narrative handling
* Does not re-query the database; operates solely on the `RetrievalResult` passed by the Orchestrator

## Acceptance Criteria

- [ ] Causal Analytics Agent registered in the agent registry and resolves successfully
- [ ] Influencing-factor analysis returns ranked factors with correlation scores for PQ-004 (performance change explanation)
- [ ] Trend break-point detection correctly identifies a known inflection in test time-series data — verified against ground truth
- [ ] Under-indexing detection ranks states and prescribers correctly for PQ-006 — output matches ground truth direction (top 3 under-indexed states)
- [ ] Competitor benchmarking returns correct share-of-voice delta and growth-rate delta for PQ-002 / PQ-003 comparison questions
- [ ] `InsightObject` produced for each analysis type with all required fields populated (`insight_type`, `subject`, `magnitude`, `direction`, `confidence_score`, `supporting_rows`, `recommended_action`)
- [ ] Insufficient-data case flagged correctly: when `row_count` in `RetrievalResult` is below the minimum threshold, a low-confidence `InsightObject` is returned with `confidence_score < 0.5` and `flagged: true`
- [ ] Agent does not initiate any database connection or query — all analysis operates on the input `RetrievalResult`

## Definition of Done

- [ ] All acceptance criteria checked
- [ ] Unit tests cover influencing-factor correlation, trend break detection, under-indexing ranking, and competitor benchmarking
- [ ] Integration test: agent receives a real `RetrievalResult` from US-409 for PQ-004 and PQ-006 and produces correct `InsightObject` instances
- [ ] Code reviewed; no hardcoded thresholds or drug-specific logic embedded outside configuration
- [ ] Analytics log emits `trace_id`, `insight_types_produced`, `confidence_scores`, and `duration_ms` for each invocation

## Linked Stories

| Story  | Relationship  | Title                                                      |
|--------|---------------|------------------------------------------------------------|
| US-402 | Parent        | Experiment 1 — Custom Multi-Agent NL2SQL                   |
| US-407 | Depends on    | Create base structure for the MAF agent framework          |
| US-408 | Called by     | Create LLM Orchestrator Agent                              |
| US-409 | Depends on    | Create Data Retrieval Agent                                |

## Architecture Reference

See [Architecture.md](../../References/Architecture.md) — Option 1, **Causal Analytics Agent** section: "Performs correlation-based influencing-factor analysis, supports trend change explanation, identifies under-indexing states and prescribers, analyzes competitor uptake, and produces structured insight objects."
