---
title: "[US-705] AI Narrative vs. Source Data Comparison"
epic: "EP-07 — POC Demo & Validation"
priority: "Must Have"
persona: "Optum Stakeholder"
labels: ["epic-07", "priority-must-have", "persona-optum-stakeholder", "scope-poc-demo", "scope-ground-truth"]
---

## User Story

**As an** Optum Stakeholder,
**I want** to see a side-by-side comparison of the AI-generated narrative against the underlying PIIQ data for the same question,
**so that** I can verify that the AI output is faithfully grounded in real data and not fabricating insights.

## Background / Context

Trust is the central concern for the PIIQ Product / Data Team: could the AI agent be making up plausible-sounding performance data? The side-by-side comparison directly addresses this concern by showing, in real-time during the demo, that every claim in the AI narrative is traceable to a specific value in the underlying PIIQ data.

This is also the most compelling demonstration of the Validation Agent (Agenti Experiment 1) and Validation Gate (H-Star Stage 6) — the mechanisms that enforce response grounding.

Recommended format for demo: a split-screen or table showing:
- Left: AI-generated narrative response
- Right: The specific data values from the SQL query result that support each claim

## Scope

- At least one priority question demonstrated with full side-by-side view
- Source data shown from actual SQL query results against the 6-month PIIQ subset
- Recommended: PQ-001 (drug performance over time) as the clearest side-by-side

## Acceptance Criteria

- [ ] Side-by-side display shown for at least one priority question during demo (FR-805)
- [ ] AI narrative claims are traceable to specific source data values shown on screen
- [ ] Any discrepancy between AI response and source data (if present) is identified and explained
- [ ] Stakeholder can walk away confident the AI is not fabricating data

## Definition of Done

- [ ] Side-by-side demo format built and rehearsed
- [ ] Source data values verified against AI narrative before demo day
- [ ] Discrepancy handling plan: if a discrepancy is found, team has a clear explanation ready
- [ ] This demonstration included in the demo run-book as a required section

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-002    | Both experiments validated against ground truth                |
| Functional | FR-805   | AI narrative vs. source data comparison during demo            |
| NFR        | NFR-001  | 100% of priority-question responses traceable to source data   |
