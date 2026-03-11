---
title: "[US-602] Reasoning Parameters per Ground Truth Example"
epic: "EP-06 — Ground Truth & Evaluation"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-06", "priority-must-have", "persona-ise-engineer", "scope-ground-truth", "scope-experiment-1-agenti", "scope-experiment-2-hstar"]
---

## User Story

**As an** ISE Engineer,
**I want** each ground truth example to include 7 structured reasoning parameters (fact tables used, dimension filters, aggregation type, temporal scope, comparison group, causal/correlational framing, reasoning depth),
**so that** I can evaluate not just whether the answer is correct but whether the agent's reasoning process is sound.

## Background / Context

The 7 reasoning parameters go beyond simple answer correctness — they capture the reasoning *path* that a correct response must follow. This is especially important for evaluating the H-Star model (which has explicit stage-level traceability) and the Agenti framework (where agent handoffs should reflect these parameters).

**The 7 reasoning parameters:**
1. **Fact tables used** — which of the 12 PIIQ fact tables are required
2. **Dimension filters applied** — prescriber ID, drug, ICD-10 class, geography, time range
3. **Aggregation type** — count, sum, percentage share, delta, rank
4. **Temporal scope** — last 6 months, last 30 days, year-over-year
5. **Comparison group** — competitor set definition (ICD-10 class, specific drugs, geography cohort)
6. **Causal vs correlational** — enforces the correct framing standard
7. **Reasoning depth** — descriptive (what) / analytical (how much) / explanatory (why) / recommendatory (what next)

These parameters align directly with H-Star Stage 1–3 outputs and Agenti Intent Agent + Schema Agent outputs, enabling experiment-level reasoning quality comparison.

## Scope

- 7 parameters captured for each labelled ground truth example (minimum: all 6 PQ examples)
- Parameter schema stored as structured metadata alongside the ground truth Q&A pairs (US-601)

## Acceptance Criteria

- [ ] All 7 reasoning parameters captured for each labelled ground truth example (Section 8.2)
- [ ] Parameters align with H-Star stage definitions (Stages 1–3) and Agenti agent outputs (Intent, Schema Agents)
- [ ] Parameters enable comparison of reasoning quality between Experiment 1 and Experiment 2
- [ ] Parameter schema stored in a machine-readable format (JSON or YAML) usable by the evaluation runner

## Definition of Done

- [ ] 7-parameter schema defined and documented
- [ ] All 6 ground truth examples annotated with full parameter set
- [ ] Parameter schema committed to repository
- [ ] Reasoning parameter values verified against PIIQ schema (fact tables, dimensions confirmed)

## Linked PRD Requirements

| Type       | ID       | Description                                                       |
|------------|----------|-------------------------------------------------------------------|
| Goal       | G-002    | Demonstrate NL2SQL reasoning accuracy across two experiments      |
| Functional | FR-704   | Ground truth evaluation and tuning                                |
| Section    | 8.2      | Ground truth specification (Component 2 — Reasoning Parameters)  |
