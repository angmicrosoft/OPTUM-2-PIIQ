---
title: "[US-601] Ground Truth Question-Answer Pairs"
epic: "EP-06 — Ground Truth & Evaluation"
priority: "Must Have"
persona: "ISE Engineer, PIIQ Product / Data Team"
labels: ["epic-06", "priority-must-have", "persona-ise-engineer", "persona-piiq-product-team", "scope-ground-truth"]
---

## User Story

**As an** ISE Engineer,
**I want** labelled ground truth examples for each of the 6 priority questions, including the expected narrative answer and supporting SQL,
**so that** I can objectively measure whether the AI agent is generating accurate, data-grounded responses.

## Background / Context

No ground truth benchmark existed for PIIQ analytics AI attempts before this hackathon. Without it, evaluation of AI output quality relies on subjective assessment — the same flaw that limited prior attempts (e.g., Databricks Genie).

Each ground truth example consists of:
1. The natural language question (as a field agent would ask it)
2. The expected narrative answer (what a high-quality, correct response looks like)
3. The SQL query or queries that produce the underlying supporting data
4. The relevant dimensional context (prescriber, drug, time period, geography)

Ground truth examples are labelled and approved by Optum stakeholders (Varun Krishna / Bharath SB) to ensure the expected answers reflect real PIIQ business logic, not ISE's interpretation.

## Scope

- At least 1 labelled example per priority question (6 examples minimum)
- Each example: NL question + expected narrative + supporting SQL + dimensional context
- Approved by: Varun Krishna or Bharath SB (Optum)

## Acceptance Criteria

- [ ] At least one labelled example exists for each of the 6 priority questions (PQ-001–PQ-006) (FR-704)
- [ ] Each example includes: natural language question, expected narrative answer, supporting SQL, and dimensional context
- [ ] Ground truth examples reviewed and approved by Optum stakeholders (Varun Krishna / Bharath SB)
- [ ] Examples stored in repository in a structured, reviewable format

## Definition of Done

- [ ] Minimum 6 ground truth examples committed to repository
- [ ] Optum stakeholder sign-off obtained (email or review comment)
- [ ] Format reviewed — examples loadable by the evaluation runner (US-603)
- [ ] At least 2 examples cover questions with competitor comparisons (PQ-002, PQ-006)

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-002    | Demonstrate NL2SQL accuracy validated against ground truth     |
| Functional | FR-704   | Ground truth tuning and evaluation                             |
| Section    | 8.2      | Ground truth specification (Component 1 — Answer Reasoning)   |

## Dependencies

| Dependency | Owner | Risk |
|------------|-------|------|
| Ground truth examples generated or approved | Varun Krishna / Bharath SB (Optum) | High — must be ready before evaluation run |
| 6-month data subset available for SQL verification | Bharath SB (Optum) | Critical — SQL must run against actual data |
