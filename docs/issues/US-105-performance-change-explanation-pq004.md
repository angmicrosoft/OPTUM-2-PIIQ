---
title: "[US-105] Performance Change Explanation with Influencing Factors (PQ-004)"
epic: "EP-01 — Pre-Visit Field Preparation"
priority: "Must Have"
persona: "Field Reimbursement Manager"
labels: ["epic-01", "priority-must-have", "persona-field-manager", "scope-priority-questions", "scope-influencing-factors", "pq-004"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** an AI-generated explanation of what changed in drug performance over a selected time period, including key influencing factors,
**so that** I can answer "why did share change?" questions in prescriber conversations — without claiming false certainty.

## Background / Context

PQ-004 asks: "What has changed over a time period to explain the above (if any)?" This spans Share + Switch Report groups and uses Time Period, Performance Deltas, and Influencing Factors as dimensions.

This is one of the hardest questions for field agents — current dashboards show *what* changed but not *why*. The AI agent surfaces correlated conditions (not definitive causes) using the key influencing factor analysis capability (G-005). Language must be carefully framed: "associated with", "correlated with" — never "caused by" or "resulted from".

The Switch Report is relevant here: switch events (patients switching to/from competitor drugs) are a key signal in explaining performance deltas.

## Scope

- Share + Switch Report groups; Shipment fact + Switch fact
- Correlated influencing factors surfaced from available data dimensions (geography shifts, plan changes, competitor activity)
- Delivered via Agent Framework DevUI as pre-configured answer (PQ-004)
- Key influencing factor analysis is correlation-based only — definitive causality is out of scope

## Acceptance Criteria

- [ ] Summary identifies what changed (metric, direction, magnitude) and when
- [ ] Influencing factors are presented as correlated conditions, not definitive causes
- [ ] Response uses language such as "associated with," "correlated with," or "influenced by" — never "caused by" or "resulted from" (FR-207, FR-701)
- [ ] At least one correlated factor is surfaced where data supports it
- [ ] Switch events (if available in the data subset) are referenced when explaining performance shifts
- [ ] Response grounded in queried PIIQ data — no fabricated events or trends (NFR-001)

## Definition of Done

- [ ] PQ-004 answer demonstrable in hackathon POC for at least one drug/prescriber context showing a performance delta
- [ ] Correlated factor language reviewed and confirmed by stakeholder during demo (NFR-004)
- [ ] Causal framing check passes: response reviewer confirms no causality assertions
- [ ] Code reviewed; read-only data access confirmed

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-001    | Enable field agent AI-generated summaries                      |
| Goal       | G-005    | Surface key influencing factors (correlation-based)            |
| Priority Q | PQ-004   | Performance change explanation with influencing factors        |
| Functional | FR-207   | Key influencing factors (not causality) framing                |
| Functional | FR-701   | Key influencing factor surface (correlation only)              |
| Functional | FR-703   | Dimensional response grounding                                 |
| NFR        | NFR-001  | AI responses grounded in PIIQ data                             |
| NFR        | NFR-004  | Appropriate tone — no overclaiming statements                  |

## Data Dimensions

| Dimension             | Source                                         |
|-----------------------|------------------------------------------------|
| Time Period           | Temporal filter on Shipment / Switch fact      |
| Performance Deltas    | Derived: period-over-period change calculation |
| Influencing Factors   | Correlated signals: geography, plan, switch events |
