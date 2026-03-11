---
title: "[US-301] Portfolio-Level Executive Summary"
epic: "EP-03 — Executive Insight Summaries"
priority: "Must Have"
persona: "Pharmaceutical Executive / Leader"
labels: ["epic-03", "priority-must-have", "persona-executive", "scope-executive-summaries"]
---

## User Story

**As a** Pharmaceutical Executive / Leader,
**I want** to receive an AI-generated summary covering key trends, anomalies, and high-priority actions across my full drug portfolio,
**so that** I can stay informed on performance without manually navigating dashboards or waiting for field team briefings.

## Background / Context

Pharmaceutical executives and portfolio leaders currently have no automated digest — they must manually navigate Power BI dashboards or rely on field team input to get a portfolio view. This is time-consuming and inconsistent.

The executive summary use case is a second distinct flow (alongside the field agent pre-visit flow). It aggregates performance trends across the full drug portfolio for a client, flags anomalies, and surfaces high-priority actions — all in plain-language executive format.

This flow is delivered via the same Agent Framework DevUI but uses a portfolio digest format rather than a prescriber-specific format (H-Star Stage 5 / Agenti Narrative Agent portfolio mode).

## Scope

- Delivered via Agent Framework DevUI
- Portfolio-level aggregation: all drugs in client's authorized set
- Uses the same NL2SQL pipeline (Agenti or H-Star) operating in portfolio digest mode
- 6-month data subset; Share + Switch Report groups
- Scheduling/cadence configurable (see US-302)

## Acceptance Criteria

- [ ] Summary covers all drugs in the client's portfolio in one response
- [ ] Includes trend direction, anomalies flagged, and at least one high-priority recommended action
- [ ] Expressed in plain, non-technical executive language (NFR-004)
- [ ] Demonstrable in hackathon POC with at least one portfolio context (FR-802)
- [ ] Response grounded in PIIQ data — no fabricated portfolio trends (NFR-001)

## Definition of Done

- [ ] Executive summary flow demonstrated live in hackathon POC
- [ ] Portfolio aggregation verified against at least 2 drugs in the 6-month subset
- [ ] Tone reviewed by stakeholder during demo (NFR-004)
- [ ] Code reviewed; read-only access confirmed

## Linked PRD Requirements

| Type       | ID       | Description                                                      |
|------------|----------|------------------------------------------------------------------|
| Goal       | G-006    | Enable executive and portfolio-level insight summaries           |
| Functional | FR-401   | Executive portfolio insight summary generation                   |
| Functional | FR-802   | Both field agent and executive use cases in POC demo             |
| NFR        | NFR-001  | AI responses grounded in PIIQ data                               |
| NFR        | NFR-004  | Professional tone for external interactions                      |
