---
title: "[US-604] Hallucination Check on All Responses"
epic: "EP-06 — Ground Truth & Evaluation"
priority: "Should Have"
persona: "PIIQ Product / Data Team"
labels: ["epic-06", "priority-should-have", "persona-piiq-product-team", "scope-ground-truth", "scope-experiment-1-agenti", "scope-experiment-2-hstar"]
---

## User Story

**As a** PIIQ Product / Data Team member,
**I want** every AI-generated response to be verified so that all cited metrics exist in the retrieved data,
**so that** I can trust the agent is not fabricating performance data that could mislead field agents or executives.

## Background / Context

Hallucination — AI systems generating plausible-sounding but factually incorrect outputs — is the highest-risk failure mode for PIIQ. A field agent acting on a fabricated drug performance statistic could damage prescriber relationships and Optum's credibility.

Both experiments include a validation stage that performs the hallucination check:
- **Agenti (Experiment 1):** Validation Agent verifies all cited metrics against retrieved data before returning the response
- **H-Star (Experiment 2):** Stage 6 Validation Gate performs the same check

The hallucination check must also be run as part of the formal ground truth evaluation (US-603): 100% of priority-question responses in the evaluation must be traceable to source data (NFR-001).

## Scope

- Both Agenti Validation Agent and H-Star Stage 6 Validation Gate implement hallucination checks
- Hallucination check: every metric cited in the narrative must be present in the data retrieved by the SQL query
- Results of hallucination checks logged and included in evaluation report

## Acceptance Criteria

- [ ] Agenti Validation Agent and H-Star Stage 6 Validation Gate both verify response grounding before returning answers
- [ ] Any response citing a metric not present in the retrieved data is flagged or withheld from the user
- [ ] 100% of priority question responses are traceable to source data in ground truth evaluation (NFR-001)
- [ ] Hallucination check results logged per response in evaluation report

## Definition of Done

- [ ] Hallucination check implemented and tested in both experiments
- [ ] At least one test case where hallucination is intentionally induced — confirmed flagged/withheld by validation stage
- [ ] 100% traceability confirmed in evaluation run results
- [ ] Hallucination check findings included in demo presentation

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-002    | NL2SQL accuracy validated against ground truth                 |
| Functional | FR-702   | Data-grounded responses — no hallucinated metrics              |
| NFR        | NFR-001  | 100% of priority-question responses traceable to source data   |
| Section    | 9.2      | Agenti Validation Agent specification                          |
| Section    | 9.3      | H-Star Stage 6 Validation Gate specification                   |
