---
title: "[US-106] Actionable Field Recommendations (PQ-005)"
epic: "EP-01 — Pre-Visit Field Preparation"
priority: "Must Have"
persona: "Field Reimbursement Manager"
labels: ["epic-01", "priority-must-have", "persona-field-manager", "scope-priority-questions", "pq-005"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** specific, data-backed action suggestions for how to increase market share, shipments, or patient counts,
**so that** I arrive at every prescriber visit with a clear, prioritised discussion plan rather than vague talking points.

## Background / Context

PQ-005 asks: "What actions should I take to increase market share / shipments / patients?" This spans Share + Switch Report groups and uses Actionable Recommendations and Competitive Positioning as dimensions.

This is the recommendation layer — building on PQ-001 through PQ-004, the agent synthesises the performance and competitive picture into specific, prioritised actions a field agent can take in the prescriber meeting. Recommendations must be expressed in plain, non-technical language (FR-206) and must not assert definitive causality (FR-207).

Examples of recommendation types:
- "Dr. Smith's Returning patient count for [Drug X] declined 15% in Q1 — consider discussing adherence support programs"
- "[Drug X] is under-indexed in [State Y] vs. ICD-10 class competitors — prioritise outreach to prescribers with high New patient volumes"

## Scope

- Share + Switch Report groups
- Recommendation generation uses correlated performance signals — not causal assertions
- Delivered via Agent Framework DevUI as pre-configured answer (PQ-005)

## Acceptance Criteria

- [ ] At least 2–3 actionable recommendations generated per prescriber/drug context
- [ ] Recommendations expressed in plain, non-technical language appropriate for field conversations (FR-206)
- [ ] Each recommendation references supporting data (e.g., "share declined 3 pts in this state vs. competitor X")
- [ ] Recommendations do not assert definitive causality (FR-207, FR-701)
- [ ] Competitive positioning referenced where ICD-10 data supports it (FR-204)
- [ ] Response grounded in queried PIIQ data — no fabricated recommendations (NFR-001)

## Definition of Done

- [ ] PQ-005 answer demonstrable for at least one prescriber/drug context in hackathon POC
- [ ] Recommendation language reviewed by stakeholder during demo (NFR-004)
- [ ] At least one recommendation references a specific competitive or geographic signal
- [ ] Code reviewed; no hardcoded credentials

## Linked PRD Requirements

| Type       | ID       | Description                                                        |
|------------|----------|--------------------------------------------------------------------|
| Goal       | G-001    | Enable field agent AI-generated summaries                          |
| Priority Q | PQ-005   | Actionable recommendations to increase share / shipments           |
| Functional | FR-206   | Plain-language discussion themes                                   |
| Functional | FR-207   | Key influencing factors — correlation framing, not causality       |
| Functional | FR-701   | Key influencing factor surface                                     |
| NFR        | NFR-001  | AI responses grounded in PIIQ data                                 |
| NFR        | NFR-004  | Professional tone appropriate for external-facing interactions     |
