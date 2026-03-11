---
title: "[US-204] Out-of-Scope Query Decline"
epic: "EP-02 — Ad-Hoc Natural Language Query"
priority: "Must Have"
persona: "Field Reimbursement Manager"
labels: ["epic-02", "priority-must-have", "persona-field-manager", "scope-adhoc-nl-query", "scope-security"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** the system to clearly tell me when I ask about data or a drug outside my authorized scope,
**so that** I know the system is enforcing data boundaries rather than silently serving wrong data.

## Background / Context

Drug scope enforcement is a critical guardrail in the PIIQ POC. Manufacturers are scoped to their own drug portfolio and competitor data within their attestation agreement boundary. A query about a drug outside the authorized set must be declined with a clear, user-friendly explanation — not silently answered with wrong data.

This is a security and trust requirement: users must know when a boundary has been hit, and the system must make that boundary impossible to bypass through prompt manipulation.

Note: production-grade manufacturer data isolation enforcement is out of scope for the POC. This story delivers basic drug scope enforcement for the single-manufacturer POC context.

## Scope

- Drug scope enforcement layer in the NL2SQL pipeline (Agenti Validation Agent or H-Star Stage 6 Validation Gate)
- Applies to both pre-configured and ad-hoc query flows
- Prompt injection / scope bypass prevention is in scope for this story

## Acceptance Criteria

- [ ] Out-of-scope queries are declined with a clear, user-friendly explanation (not a technical error)
- [ ] System does not serve any data from outside the user's authorized drug set
- [ ] No manipulation of the query prompt can bypass drug scope enforcement (prompt injection resistance)
- [ ] Declined query response explains what the user *can* ask about (helpful guidance)

## Definition of Done

- [ ] Drug scope enforcement implemented and tested in both Agenti and H-Star pipelines
- [ ] At least 2 out-of-scope query scenarios tested and verified
- [ ] Prompt injection test case executed — scope bypass confirmed not possible
- [ ] Code reviewed; security review confirms enforcement is server-side

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-001    | Enable field agents to receive AI-generated summaries          |
| Functional | FR-104   | Drug scope enforcement                                         |
| Functional | FR-302   | Out-of-scope query handling with clear explanation             |
| NFR        | NFR-007  | Principle of least privilege; read-only credentials            |
