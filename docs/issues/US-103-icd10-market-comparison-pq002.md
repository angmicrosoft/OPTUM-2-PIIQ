---
title: "[US-103] ICD-10 Market Comparison (PQ-002)"
epic: "EP-01 — Pre-Visit Field Preparation"
priority: "Must Have"
persona: "Field Reimbursement Manager"
labels: ["epic-01", "priority-must-have", "persona-field-manager", "scope-priority-questions", "scope-competitor-comparison", "pq-002"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** to see how my drug is performing relative to the ICD-10 therapeutic class market and at state level,
**so that** I can identify competitive positioning and discuss gaps or wins with prescribers using data.

## Background / Context

PQ-002 addresses: "How has my drug performed in isolation and versus the relevant ICD-10 market / state?" This is a Share Report question using Drug, ICD-10 Class, State / Geography, and Competitor Drugs as dimensions.

Competitor drugs are identified using ICD-10 therapeutic class codes available in the PIIQ schema (FR-203, FR-204). The agent must correctly group competitor drugs by ICD-10 class and compare market share at state level. This is one of the most important questions for field conversations — agents need competitive context to discuss formulary positioning effectively.

The POC operates in a **single manufacturer context** (multi-manufacturer isolation is a production requirement only). Competitor data surfaced must comply with the manufacturer's attestation agreement boundary (FR-205).

## Scope

- Share Report group; Shipment fact + ICD-10 / therapeutic class dimension
- Competitor drug set identified via ICD-10 class codes in the PIIQ schema
- State-level geography available via Geography dimension
- Delivered via Agent Framework DevUI as pre-configured answer (PQ-002)

## Acceptance Criteria

- [ ] Summary shows relative market share vs. competitor drugs in the same ICD-10 therapeutic class
- [ ] Geography breakdown available at state level
- [ ] Competitor drug set is correctly identified using ICD-10 class codes (FR-204)
- [ ] Summary identifies over-indexing and under-indexing positions vs. competitors
- [ ] Response stays within the single-manufacturer POC context (FR-205)
- [ ] ICD-10 queries return correct competitor drug comparisons (FR-203 acceptance criterion)

## Definition of Done

- [ ] PQ-002 answer demonstrable in hackathon POC for at least one drug and ICD-10 class
- [ ] Competitor set matches expected ICD-10 grouping — verified against PIIQ schema
- [ ] State-level breakdown shown in at least one demo scenario
- [ ] Attestation boundary documented; production isolation requirement noted

## Linked PRD Requirements

| Type       | ID       | Description                                              |
|------------|----------|----------------------------------------------------------|
| Goal       | G-001    | Enable field agent AI-generated summaries                |
| Priority Q | PQ-002   | Drug performance vs ICD-10 market / state                |
| Functional | FR-203   | ICD-10 therapeutic class scoping                         |
| Functional | FR-204   | Competitor drug comparison via ICD-10 codes              |
| Functional | FR-205   | Competitor data attestation boundary                     |
| Functional | FR-703   | Dimensional response grounding                           |
| NFR        | NFR-001  | AI responses grounded in PIIQ data                       |

## Data Dimensions

| Dimension        | Source                                        |
|------------------|-----------------------------------------------|
| Drug             | Drug / Product dimension                      |
| ICD-10 Class     | ICD-10 therapeutic class code reference       |
| State/Geography  | Geography dimension                           |
| Competitor Drugs | ICD-10 class join to identify competitor set  |
