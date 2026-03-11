---
title: "[US-201] Free-Text Ad-Hoc Query Input"
epic: "EP-02 — Ad-Hoc Natural Language Query"
priority: "Must Have"
persona: "Field Reimbursement Manager, Account Team Member"
labels: ["epic-02", "priority-must-have", "persona-field-manager", "persona-account-team", "scope-adhoc-nl-query", "scope-agent-framework-devui"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** to type any question about PIIQ drug performance data in plain language and receive a data-grounded answer,
**so that** I can explore insights beyond the pre-configured 6 priority questions without technical knowledge of dashboards or SQL.

## Background / Context

Beyond the 6 pre-configured priority questions, field agents and account team members will have contextual, follow-on questions specific to the prescriber or market situation they're facing. The Agent Framework DevUI must accept free-text natural language input and route it through the NL2SQL pipeline (Experiment 1: Agenti or Experiment 2: H-Star) to return a data-grounded response.

Ad-hoc queries cover the same PIIQ data scope (Share Report + Switch Report groups, 6-month subset, authorized drug set). Responses must be grounded — no fabricated metrics.

Performance target: ad-hoc queries return within 45 seconds (NFR-002).

## Scope

- Agent Framework DevUI free-text input field
- Both Experiment 1 (Agenti) and Experiment 2 (H-Star) NL2SQL pipelines must handle ad-hoc queries
- Data scope: 6-month curated subset, authorized drug set, Share + Switch Report groups
- Read-only access to PIIQ star schema (Microsoft Fabric DEV) and Databricks delta tables

## Acceptance Criteria

- [ ] Agent accepts free-text NL input and returns a response for in-scope questions
- [ ] Response is grounded in underlying PIIQ data — no fabricated metrics or trends (NFR-001)
- [ ] Response is returned within 45 seconds (NFR-002)
- [ ] At least 3 ad-hoc queries outside the pre-configured set can be answered correctly in POC demo (FR-301)
- [ ] All queries execute against DEV star schema or Databricks delta tables — no Power BI dependency (FR-501)
- [ ] User can submit ad-hoc query without session restart (same interface as pre-configured answers) (FR-103)

## Definition of Done

- [ ] Free-text input operational in Agent Framework DevUI
- [ ] At least 3 ad-hoc query types tested and verified in 6-month data subset
- [ ] Latency measured and confirmed within 45-second target
- [ ] Code reviewed; no hardcoded credentials

## Linked PRD Requirements

| Type       | ID       | Description                                              |
|------------|----------|----------------------------------------------------------|
| Goal       | G-001    | Enable field agents to receive AI-generated summaries    |
| Functional | FR-103   | Pre-configured + ad-hoc query in one interface           |
| Functional | FR-301   | Ad-hoc NL query acceptance and response                  |
| Functional | FR-501   | Direct data layer query (not Power BI)                   |
| NFR        | NFR-001  | AI responses grounded in PIIQ data                       |
| NFR        | NFR-002  | < 45 seconds per ad-hoc query                            |
