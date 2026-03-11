---
title: "[US-101] Pre-Loaded Priority Question Answers"
epic: "EP-01 — Pre-Visit Field Preparation"
priority: "Must Have"
persona: "Field Reimbursement Manager"
labels: ["epic-01", "priority-must-have", "persona-field-manager", "scope-agent-framework-devui", "scope-priority-questions"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** the AI application to automatically load answers to all 6 priority questions for my drug portfolio when I open it,
**so that** I can review prescriber-specific performance insights in the 25–30 minutes I have before a visit — without manually navigating dashboards.

## Background / Context

Field reimbursement managers have approximately 30 minutes before each prescriber visit to prepare talking points. Current Power BI dashboards require manual navigation, filter application, and manual synthesis. This story delivers the core value proposition: the Agent Framework DevUI pre-generates answers to all 6 stakeholder-defined priority questions (PQ-001–PQ-006) the moment the application opens, covering Share Report and Switch Report focus areas.

The 6 priority questions are:
- PQ-001: Drug performance over time
- PQ-002: Performance vs ICD-10 market / state
- PQ-003: Shipments by patient type (Overall / New / Returning)
- PQ-004: Performance change explanation with influencing factors
- PQ-005: Actionable field recommendations
- PQ-006: Under-indexing states and prescribers

## Scope

Delivered via **Agent Framework DevUI** (developer-facing web UI; no bespoke dashboard or chatbot build). Pre-configured answers use either Experiment 1 (Agenti) or Experiment 2 (H-Star) NL2SQL pipeline against the 6-month curated PIIQ data subset in Microsoft Fabric DEV or Databricks delta tables (read-only).

## Acceptance Criteria

- [ ] On application open, all 6 priority questions (PQ-001–PQ-006) are answered and displayed for the user's drug context
- [ ] Answers load within 30 seconds of application open (NFR-002)
- [ ] No manual query input is required to trigger the pre-loaded answers
- [ ] Responses are scoped to the user's authorized drug set (FR-104)
- [ ] Each pre-loaded answer cites the data source and time range used (NFR-001)
- [ ] All queries execute against DEV star schema or Databricks delta tables — no Power BI dependency (FR-501)

## Definition of Done

- [ ] Feature implemented and running via Agent Framework DevUI
- [ ] All 6 PQ answers load within NFR-002 latency target for the hackathon demo
- [ ] Demonstrable for at least one drug/prescriber context in the 6-month data subset
- [ ] Code reviewed; no hardcoded credentials (NFR-007)

## Linked PRD Requirements

| Type       | ID       | Description                                              |
|------------|----------|----------------------------------------------------------|
| Goal       | G-001    | Enable field agents to receive AI-generated prescriber-specific summaries |
| Functional | FR-101   | Agent Framework DevUI delivery                           |
| Functional | FR-201   | Prescriber-specific pre-generated summaries              |
| Functional | FR-202   | Priority question set coverage (all 6 PQs)               |
| NFR        | NFR-001  | AI responses grounded in PIIQ data; no hallucinations    |
| NFR        | NFR-002  | < 30 seconds for all 6 PQ answers on open                |

## Out of Scope for This Issue

- Bespoke chatbot or standalone dashboard UI
- Power BI embedding
- Production data access
- Multi-manufacturer data isolation (POC: single manufacturer context)
