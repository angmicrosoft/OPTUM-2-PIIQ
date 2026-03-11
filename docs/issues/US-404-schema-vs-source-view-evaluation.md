---
title: "[US-404] Star Schema vs. Denormalized Source View Evaluation"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-data-layer", "scope-nl2sql"]
---

## User Story

**As an** ISE Engineer,
**I want** to evaluate and compare query accuracy between querying the PIIQ star schema directly and querying through the denormalized Databricks source views,
**so that** we identify the optimal data layer for NL2SQL queries and document the recommendation for production.

## Background / Context

The PIIQ data landscape has two queryable layers:
1. **Star Schema (Microsoft Fabric DEV):** 12 fact tables + dimensions; normalized; Shipment fact ~115M rows; optimized for analytical queries
2. **Databricks Delta Tables (denormalized source layer):** Field-level descriptions available; denormalized structure; used as source for the star schema and data dictionary construction

NL2SQL accuracy may differ significantly between these layers based on join complexity, field naming conventions, and semantic clarity. Running both experiments against both layers (or a representative subset) provides evidence for a production architecture recommendation.

## Scope

- Evaluation: NL2SQL queries against both layers for at least 3 priority questions
- Comparison dimensions: SQL accuracy, result completeness, query latency, NL2SQL generation complexity
- Evaluation results documented with recommended layer and rationale

## Acceptance Criteria

- [ ] NL2SQL queries executed against both layers for at least 3 priority questions
- [ ] Accuracy and completeness of results compared between the two layers
- [ ] Evaluation results documented; recommended layer identified with rationale (FR-503)
- [ ] Latency measurements included in comparison (NFR-002)
- [ ] Data dictionary coverage confirmed for both layers

## Definition of Done

- [ ] Evaluation report produced with results for at least 3 PQs across both layers
- [ ] Recommended layer documented with data-backed rationale
- [ ] Results presentable in hackathon demo architecture walkthrough
- [ ] Any data dictionary gaps identified for either layer noted

## Linked PRD Requirements

| Type       | ID       | Description                                                     |
|------------|----------|-----------------------------------------------------------------|
| Goal       | G-002    | Demonstrate NL2SQL reasoning accuracy                           |
| Goal       | G-003    | Build and validate AI-assisted data dictionary                  |
| Functional | FR-503   | Schema layer evaluation: star schema vs source views            |
| NFR        | NFR-002  | Performance targets: 30s (PQs) / 45s (ad-hoc)                  |
