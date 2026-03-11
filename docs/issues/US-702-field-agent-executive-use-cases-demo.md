---
title: "[US-702] Field Agent and Executive Use Cases in Demo"
epic: "EP-07 — POC Demo & Validation"
priority: "Must Have"
persona: "All (Hackathon Demo Audience)"
labels: ["epic-07", "priority-must-have", "persona-all", "scope-poc-demo"]
---

## User Story

**As a** Hackathon Demo Audience member,
**I want** to see both the field agent pre-visit summary use case and the executive portfolio digest use case demonstrated,
**so that** I understand the breadth of value the agent can deliver to different user personas.

## Background / Context

The PIIQ AI Agent POC addresses two distinct use cases:
1. **Field Agent Pre-Visit:** prescriber-specific answers to all 6 PQs, loaded before a visit — enabling 25–30 minute prep time
2. **Executive Portfolio Digest:** automated portfolio-level summary with trends, anomalies, and actions — delivered without dashboard navigation

Demonstrating both proves the architecture is generalizable across user personas and use cases, not just a single-purpose tool.

## Scope

- Field agent flow: pre-configured PQ-001–PQ-006 summaries for at least one prescriber/drug context
- Executive flow: portfolio-level digest for at least one drug portfolio context + cadence simulation
- Both flows must be data-grounded and verifiable against PIIQ source data

## Acceptance Criteria

- [ ] Field agent flow demonstrated: prescriber-specific summary with all 6 PQ (PQ-001–PQ-006) answers shown (FR-802)
- [ ] Executive flow demonstrated: portfolio-level digest with at least one scheduled cadence simulation shown
- [ ] Both flows are data-grounded — responses verifiable against PIIQ source data (NFR-001)
- [ ] Both flows run via Agent Framework DevUI — no Power BI or bespoke UI dependency

## Definition of Done

- [ ] Both flows scripted in demo run-book
- [ ] Both flows rehearsed and confirmed working before demo day
- [ ] Demo transitions between field agent and executive use cases clearly explained to audience

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-001    | Field agents receive AI-generated prescriber summaries         |
| Goal       | G-006    | Executive portfolio-level insight summaries demonstrated       |
| Functional | FR-802   | Both field agent and executive use cases in demo               |
| NFR        | NFR-001  | AI responses grounded in PIIQ data                             |
