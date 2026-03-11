---
title: "[US-406] Experiment 1 vs Experiment 2 Comparison Report"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Should Have"
persona: "ISE Engineer"
labels: ["epic-04", "priority-should-have", "persona-ise-engineer", "scope-experiment-1-agenti", "scope-experiment-2-hstar", "scope-nl2sql"]
---

## User Story

**As an** ISE Engineer,
**I want** to produce a side-by-side comparison of Experiment 1 (Agenti) and Experiment 2 (H-Star) results on the same priority questions and ground truth,
**so that** stakeholders can see objective evidence of which approach performs better for the PIIQ domain and why.

## Background / Context

The two-experiment structure is the primary differentiator of this POC (G-002, G-004). Running both approaches in isolation provides no comparative value — the comparison report is what produces the evidence-based recommendation stakeholders need to decide which architecture to invest in post-hackathon.

Comparison dimensions:
- SQL accuracy (syntactically correct and semantically correct results vs ground truth)
- Response grounding (all cited metrics traceable to retrieved data)
- Response latency (time from query to final narrative)
- Stakeholder readability (qualitative — reviewed during demo)

## Scope

- Both experiments run against the same 6-month data subset and same ground truth question set (all 6 PQs)
- Comparison documented as a report (can be a markdown file or presented in the demo deck)
- Results presented during hackathon demo on March 13, 2026

## Acceptance Criteria

- [ ] Both experiments run against the same 6-month data subset and ground truth question set
- [ ] Comparison covers: SQL accuracy, response grounding, response latency, stakeholder readability
- [ ] Results documented and presentable in hackathon demo (FR-805)
- [ ] At least one concrete "Experiment 1 better on X; Experiment 2 better on Y" finding articulated

## Definition of Done

- [ ] Comparison report produced covering all 6 PQs for both experiments
- [ ] Quantitative accuracy scores documented for each experiment
- [ ] Latency measurements documented for each experiment
- [ ] Recommendation stated: which approach to pursue for production, and why
- [ ] Report reviewed before demo rehearsal

## Linked PRD Requirements

| Type       | ID       | Description                                                      |
|------------|----------|------------------------------------------------------------------|
| Goal       | G-002    | Demonstrate and compare NL2SQL accuracy across two experiments   |
| Goal       | G-004    | Replicable custom agent architecture patterns documented         |
| Functional | FR-502   | Experiment 2 H-Star implementation                               |
| Functional | FR-510   | Experiment 1 Agenti implementation                               |
| Functional | FR-805   | AI narrative vs source data comparison                           |
| Section    | 9.1      | Architecture overview and experiment comparison structure        |
