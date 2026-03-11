---
title: "[US-107] Under-Indexing States and Prescribers (PQ-006)"
epic: "EP-01 — Pre-Visit Field Preparation"
priority: "Must Have"
persona: "Field Reimbursement Manager"
labels: ["epic-01", "priority-must-have", "persona-field-manager", "scope-priority-questions", "scope-competitor-comparison", "pq-006"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** to see which states and prescribers have high numbers of new patients starting on competitor drugs relative to my drug,
**so that** I can prioritise my outreach and visit planning to the areas with the highest conversion opportunity.

## Background / Context

PQ-006 asks: "Which are the under-indexing states / prescribers with high numbers of new patients starting on competitor drugs?" This is a Share Report question using State, Prescriber, New Patient Starts, and Competitor Drugs as dimensions.

This is a prioritisation tool: it surfaces the geographic and prescriber-level gaps where competitor drugs are winning new patients. A field agent with this view can make data-driven decisions about where to focus their limited visit time.

Under-indexing is defined as: prescribers or states where New patient starts on competitor drugs (identified via ICD-10 class) significantly exceed New patient starts on the manufacturer's drug.

## Scope

- Share Report group; Shipment fact with New Patient (N) segmentation + Geography + Prescriber dimensions
- Competitor identification via ICD-10 therapeutic class codes (FR-204)
- Results ranked by opportunity size (states/prescribers with the largest gap)
- Delivered via Agent Framework DevUI as pre-configured answer (PQ-006)

## Acceptance Criteria

- [ ] Output lists specific states where competitor New-patient starts exceed a threshold relative to the manufacturer's drug
- [ ] Output lists specific prescribers with disproportionate competitor New-patient volumes
- [ ] Results are ranked or prioritised by opportunity size (gap magnitude)
- [ ] Competitor identification uses ICD-10 therapeutic class codes (FR-204)
- [ ] Response grounded in queried PIIQ data — no fabricated rankings (NFR-001)
- [ ] Scoped to the user's authorized drug set (FR-104); attestation boundary respected (FR-205)

## Definition of Done

- [ ] PQ-006 answer demonstrable in hackathon POC for at least one drug and ICD-10 class
- [ ] Ranked output shows at >= 3 under-indexing prescribers or states from the 6-month data subset
- [ ] ICD-10 competitor grouping verified against PIIQ schema
- [ ] Code reviewed; read-only data access confirmed

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-001    | Enable field agent AI-generated summaries                      |
| Priority Q | PQ-006   | Under-indexing states / prescribers vs. competitor drugs       |
| Functional | FR-203   | ICD-10 therapeutic class scoping                               |
| Functional | FR-204   | Competitor drug comparison via ICD-10 codes                    |
| Functional | FR-205   | Competitor data attestation boundary                           |
| Functional | FR-703   | Dimensional response grounding                                 |
| NFR        | NFR-001  | AI responses grounded in PIIQ data                             |

## Data Dimensions

| Dimension        | Source                                                |
|------------------|-------------------------------------------------------|
| State            | Geography dimension                                   |
| Prescriber       | Prescriber dimension (NPI-level)                      |
| New Patient Starts | Shipment fact — New patient type (N) count          |
| Competitor Drugs | ICD-10 class join to identify competitor drug set     |
