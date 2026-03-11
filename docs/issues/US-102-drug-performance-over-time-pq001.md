---
title: "[US-102] Drug Performance Over Time (PQ-001)"
epic: "EP-01 — Pre-Visit Field Preparation"
priority: "Must Have"
persona: "Field Reimbursement Manager"
labels: ["epic-01", "priority-must-have", "persona-field-manager", "scope-priority-questions", "pq-001"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** a narrative summary showing how my drug has performed over a configurable time period,
**so that** I can clearly communicate trend direction, magnitude, and recent changes to a prescriber without manually interpreting charts.

## Background / Context

PQ-001 is the foundational priority question: "How has my drug performed over a time period?" It targets the Share Report group and uses Drug, Time Period, Shipments, and Patients as core data dimensions. Field agents need a ready-made, plain-language answer that can be delivered verbally to a prescriber — the current Power BI trend chart requires manual interpretation.

The AI agent generates this narrative by querying the PIIQ star schema (Shipment fact table, past 6 months) or Databricks delta tables through the NL2SQL pipeline (Experiment 1: Agenti or Experiment 2: H-Star). The data dictionary provides schema context for accurate dimensional mapping.

## Scope

- Share Report group; Shipment fact table primary
- Default analysis window: past 6 months (scoped to the curated data subset)
- Delivered via Agent Framework DevUI as a pre-configured response (no user query required for pre-load)

## Acceptance Criteria

- [ ] Summary includes time-series trend with directional change (improved / declined / stable) and magnitude
- [ ] Covers shipments and patient counts for the selected time period
- [ ] Default analysis window is the past 6 months; optionally adjustable within the data subset
- [ ] Response cites the data source, time range, and drug context used
- [ ] Response is grounded in queried PIIQ data — no fabricated trends or metrics (NFR-001)
- [ ] Response includes relevant dimensional qualifiers: drug, time period, geography if applicable (FR-703)

## Definition of Done

- [ ] PQ-001 answer demonstrable live in hackathon POC for at least one drug/prescriber
- [ ] Narrative references actual data values from the 6-month subset
- [ ] Response language does not assert causality (correlation framing only where influencing factors mentioned)
- [ ] Code reviewed; read-only data access confirmed

## Linked PRD Requirements

| Type       | ID       | Description                                                     |
|------------|----------|-----------------------------------------------------------------|
| Goal       | G-001    | Enable field agents to receive AI-generated prescriber summaries |
| Priority Q | PQ-001   | How has my drug performed over a time period?                   |
| Functional | FR-201   | Prescriber-specific pre-generated summaries                     |
| Functional | FR-202   | Priority question set coverage                                  |
| Functional | FR-703   | Dimensional response grounding                                  |
| NFR        | NFR-001  | AI responses grounded in PIIQ data                              |

## Data Dimensions

| Dimension   | Source                              |
|-------------|-------------------------------------|
| Drug        | Drug / Product dimension table      |
| Time Period | Temporal filter on Shipment fact    |
| Shipments   | Shipment fact — count / volume      |
| Patients    | Patient dimension or derived count  |
