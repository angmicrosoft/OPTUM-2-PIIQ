---
title: "[US-701] End-to-End POC Flow Demonstration"
epic: "EP-07 — POC Demo & Validation"
priority: "Must Have"
persona: "All (Hackathon Demo Audience)"
labels: ["epic-07", "priority-must-have", "persona-all", "scope-poc-demo"]
---

## User Story

**As a** Hackathon Demo Audience member,
**I want** to see a complete, live demonstration from a natural language query through to an AI-generated prescriber summary,
**so that** I can evaluate whether the PIIQ AI agent is ready for further investment.

## Background / Context

The end-to-end flow is the primary demo deliverable — it proves the entire system works together: UI → NL input → NL2SQL pipeline → data retrieval → AI narrative → prescriber-ready response. If any component fails during the live demo, the POC's credibility is undermined.

The full flow must be demonstrated for at least one complete prescriber / drug context using the 6-month data subset.

**Flow:**
1. User opens Agent Framework DevUI
2. Pre-configured PQ answers load (or user types a question)
3. NL2SQL pipeline (Agenti or H-Star) generates SQL
4. SQL executes against Fabric DEV or Databricks delta tables (read-only)
5. AI narrative generated from retrieved data
6. Response displayed in DevUI — grounded, professional, prescriber-ready

A demo rehearsal is required before the live presentation to confirm no critical failures (NFR-006).

## Scope

- Full end-to-end flow from query to prescriber summary
- Both Agenti (Exp 1) and H-Star (Exp 2) pipelines demonstrable
- Agent Framework DevUI as the UI layer — no custom front-end
- Demo date: March 13, 2026

## Acceptance Criteria

- [ ] Full flow demonstrated live: NL query → NL2SQL → data retrieval → AI narrative → prescriber summary (FR-801)
- [ ] Demonstrated for at least one complete prescriber / drug context using the 6-month data subset
- [ ] No critical system failures during live demo (NFR-006)
- [ ] Demo rehearsal executed before presentation — issues resolved prior to live session

## Definition of Done

- [ ] Demo rehearsal completed at least one day before live presentation (March 12)
- [ ] All flow components stable: DevUI, both NL2SQL pipelines, Fabric DEV / Databricks connections, narrative generation
- [ ] Fallback plan documented in case of live demo connectivity issue
- [ ] Demo script prepared showing full flow step-by-step

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-001    | All priority questions answered in POC demo                    |
| Goal       | G-002    | Both experiments validated in demo                             |
| Functional | FR-801   | End-to-end POC flow demonstrated live                          |
| NFR        | NFR-006  | No critical failures during live demo                          |
