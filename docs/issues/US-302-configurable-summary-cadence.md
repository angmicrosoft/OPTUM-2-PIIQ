---
title: "[US-302] Configurable Executive Summary Cadence"
epic: "EP-03 — Executive Insight Summaries"
priority: "Must Have"
persona: "Pharmaceutical Executive / Leader"
labels: ["epic-03", "priority-must-have", "persona-executive", "scope-executive-summaries"]
---

## User Story

**As a** Pharmaceutical Executive / Leader,
**I want** to configure the AI executive summary to generate daily or weekly,
**so that** I receive ongoing, up-to-date intelligence on a cadence that suits my workflow without manual effort.

## Background / Context

The executive digest flow requires a scheduled trigger that automatically generates the portfolio summary at a configured interval. For the POC, this can be simulated (a scheduled trigger does not need to be running automatically — a demonstration of the cadence configuration mechanism is sufficient).

Daily or weekly cadence covers the two most common executive reporting rhythms. The cadence configuration must be demonstrable in the POC to validate the production-readiness of the pattern.

## Scope

- Cadence options: daily and weekly
- Simulation acceptable for POC (not required to run overnight during hackathon)
- Delivered via Agent Framework DevUI configuration or scheduling mechanism

## Acceptance Criteria

- [ ] Daily and weekly cadence options are configurable in the system
- [ ] Summary generation is triggered (or can be triggered) at the configured interval
- [ ] Cadence configuration demonstrated in POC — simulated scheduling is acceptable (FR-402)
- [ ] Configuration does not require code change (user-configurable parameter)

## Definition of Done

- [ ] Cadence configuration mechanism demonstrated in hackathon demo
- [ ] At least one simulated scheduled digest shown during demo
- [ ] Documentation of how cadence would be operationalized in production

## Linked PRD Requirements

| Type       | ID       | Description                                              |
|------------|----------|----------------------------------------------------------|
| Goal       | G-006    | Enable executive portfolio-level summaries               |
| Functional | FR-402   | Scheduled digest — daily or weekly cadence               |
