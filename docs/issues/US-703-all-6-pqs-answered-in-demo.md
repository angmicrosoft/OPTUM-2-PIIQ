---
title: "[US-703] All 6 Priority Questions Answered in Demo"
epic: "EP-07 — POC Demo & Validation"
priority: "Must Have"
persona: "Optum Stakeholder"
labels: ["epic-07", "priority-must-have", "persona-optum-stakeholder", "scope-poc-demo", "scope-priority-questions"]
---

## User Story

**As an** Optum Stakeholder,
**I want** to see the AI agent answer all 6 priority questions (PQ-001–PQ-006) for a specific drug and prescriber context,
**so that** I can validate that the core POC scope has been delivered and the agent is addressing real field agent needs.

## Background / Context

The 6 priority questions are the core deliverable of G-001 — they were defined by Optum stakeholders based on real field agent needs. Demonstrating all 6 in the live demo is the primary acceptance signal for the hackathon.

The demo must use a real drug and prescriber context from the 6-month data subset — not simulated or mocked data.

For maximum impact, comparing AI-generated answers side-by-side with the corresponding Power BI report data during the demo (US-705) shows Optum stakeholders that the agent faithfully represents their data.

## Scope

- All 6 PQs demonstrated for at least one real drug + prescriber context from the 6-month data subset
- Both Agenti and H-Star versions shown where comparable
- Side-by-side Power BI comparison as part of the demo (feeds into US-705)

## Acceptance Criteria

- [ ] All 6 PQs (PQ-001–PQ-006) answered demonstrably during the hackathon demo (FR-803)
- [ ] Answers specific to a real drug and prescriber context from the 6-month data subset
- [ ] Answers compared side-by-side with corresponding Power BI report data where possible (FR-805)
- [ ] Stakeholder can confirm answer plausibility in-session during demo

## Definition of Done

- [ ] Demo script explicitly walks through each of the 6 PQs in sequence
- [ ] All 6 PQ answers pre-verified against ground truth before demo day
- [ ] Power BI comparison ready for at least PQ-001 and PQ-002
- [ ] Optum stakeholder confirmation received during or after demo

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-001    | All priority questions answered in POC demo                    |
| Goal       | G-002    | Both experiments validated against ground truth                |
| Functional | FR-803   | Priority question set demonstration (all 6 PQs)               |
| Functional | FR-805   | AI narrative vs source data comparison                         |
