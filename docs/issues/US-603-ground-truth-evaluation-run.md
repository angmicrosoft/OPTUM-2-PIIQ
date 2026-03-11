---
title: "[US-603] Ground Truth Evaluation Run"
epic: "EP-06 — Ground Truth & Evaluation"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-06", "priority-must-have", "persona-ise-engineer", "scope-ground-truth", "scope-experiment-1-agenti", "scope-experiment-2-hstar"]
---

## User Story

**As an** ISE Engineer,
**I want** to run the ground truth evaluation against both experiments (Agenti and H-Star) and report accuracy scores,
**so that** the hackathon demo includes objective evidence of AI output quality.

## Background / Context

The evaluation run is the culmination of the ground truth work (US-601, US-602). It executes each labelled ground truth question through both Experiment 1 (Agenti) and Experiment 2 (H-Star), compares the generated answers against the expected answers, and computes accuracy scores.

Accuracy metrics:
- SQL correctness (syntactically valid and produces the expected data result)
- Response grounding (all cited metrics present in the retrieved data)
- Reasoning parameter alignment (do the agent's intermediate outputs align with the expected reasoning parameters?)
- Overall accuracy score per experiment per question type

Results must be presentable at the demo on March 13, 2026.

## Scope

- Both experiments (Agenti and H-Star) evaluated against the full ground truth set
- Accuracy scores computed per question type (PQ-001–PQ-006) and in aggregate per experiment
- Failed or low-confidence responses identified and noted for the demo

## Acceptance Criteria

- [ ] Evaluation run executed for both experiments against the same ground truth set (FR-704)
- [ ] Accuracy scores reported per question type and in aggregate per experiment
- [ ] Any failed or low-confidence responses identified and documented
- [ ] Results presentable during hackathon demo (March 13, 2026) (FR-801)
- [ ] Evaluation results include both quantitative accuracy and qualitative observations

## Definition of Done

- [ ] Full evaluation run completed before demo rehearsal
- [ ] Accuracy scores documented in structured result file (committed to repository)
- [ ] Low-confidence and failed responses reviewed — root cause identified
- [ ] Comparison summary prepared for demo presentation

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-002    | Both experiments validated against ground truth on 6-month data |
| Functional | FR-704   | Ground truth evaluation run with accuracy score                |
| Functional | FR-801   | End-to-end POC flow demonstrated live                          |
| Section    | 8.5      | Metrics and success criteria                                   |
