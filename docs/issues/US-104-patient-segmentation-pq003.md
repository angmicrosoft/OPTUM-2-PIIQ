---
title: "[US-104] Patient Segmentation by Type (PQ-003)"
epic: "EP-01 — Pre-Visit Field Preparation"
priority: "Must Have"
persona: "Field Reimbursement Manager"
labels: ["epic-01", "priority-must-have", "persona-field-manager", "scope-priority-questions", "pq-003"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** shipment and patient data broken down by overall, New (N), and Returning (R) patients,
**so that** I understand whether performance trends are driven by new patient acquisition or existing patient retention.

## Background / Context

PQ-003 asks: "What is the performance in terms of shipments, overall / New (N) / Returning (R) patients?" This is a Share Report question using Shipments, Patient Type (New / Returning), and Drug as dimensions.

New vs. Returning patient segmentation is a key clinical and commercial signal — a drug losing New patients (N) while retaining Returning patients (R) has a very different competitive story than one losing both segments. The AI agent must correctly segment patient counts from the PIIQ star schema and express them in plain language appropriate for a prescriber conversation.

The 6-month curated data subset must contain sufficient patient-type segmentation fields to support this breakdown.

## Scope

- Share Report group; Shipment fact + Patient dimension (or derived patient type field)
- Segments required: Overall, New (N), Returning (R) patients
- Delivered via Agent Framework DevUI as pre-configured answer (PQ-003)

## Acceptance Criteria

- [ ] Summary distinguishes New (N) patients from Returning (R) patients with shipment counts for each segment
- [ ] Both absolute counts and relative percentages are included where meaningful
- [ ] Covers the default 6-month analysis window scoped to the curated data subset
- [ ] Data is scoped to the user's authorized drug set (FR-104)
- [ ] Response is grounded in queried PIIQ data — no fabricated patient counts (NFR-001)
- [ ] Patient type field correctly mapped via the AI-assisted data dictionary (FR-601, FR-603)

## Definition of Done

- [ ] PQ-003 answer demonstrable in hackathon POC for at least one drug/prescriber
- [ ] New vs. Returning patient breakdown verified against PIIQ source data
- [ ] Data dictionary entry confirmed for patient type field (N/R segmentation)
- [ ] Code reviewed; read-only data access confirmed

## Linked PRD Requirements

| Type       | ID       | Description                                              |
|------------|----------|----------------------------------------------------------|
| Goal       | G-001    | Enable field agent AI-generated summaries                |
| Priority Q | PQ-003   | Shipments by patient type (Overall / New / Returning)    |
| Functional | FR-201   | Prescriber-specific pre-generated summaries              |
| Functional | FR-703   | Dimensional response grounding                           |
| NFR        | NFR-001  | AI responses grounded in PIIQ data                       |

## Data Dimensions

| Dimension    | Source                                             |
|--------------|----------------------------------------------------|
| Shipments    | Shipment fact — count / volume                     |
| Patient Type | Patient type field (N = New, R = Returning) on Shipment fact or Patient dimension |
| Drug         | Drug / Product dimension                           |
