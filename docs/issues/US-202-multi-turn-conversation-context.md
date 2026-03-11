---
title: "[US-202] Multi-Turn Conversation Context"
epic: "EP-02 — Ad-Hoc Natural Language Query"
priority: "Should Have"
persona: "Field Reimbursement Manager, Account Team Member"
labels: ["epic-02", "priority-should-have", "persona-field-manager", "persona-account-team", "scope-adhoc-nl-query"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** to ask follow-up questions that build on my previous questions in the same session,
**so that** I can explore a topic progressively without re-stating context in every message.

## Background / Context

Field agents often explore a topic through a series of connected questions: "How is [Drug X] performing?" followed by "What about in Texas specifically?" followed by "Which prescribers there are under-indexing?" The agent must maintain session context to resolve pronouns, implicit references, and follow-on qualifiers correctly.

Context is maintained for the duration of a user session only — no cross-session persistence (privacy requirement, NFR-003).

## Scope

- Session-level context management within the Agent Framework DevUI
- Context window maintained across turns within a single session
- Context not persisted beyond the session boundary (privacy: NFR-003)

## Acceptance Criteria

- [ ] Follow-up question correctly resolves references to prior turns (e.g., "what about in that state?" correctly resolves the geography from the previous response)
- [ ] Session context is maintained for the duration of the user's session
- [ ] Context is not persisted or shared across sessions (NFR-003)
- [ ] At least one 3-turn conversation demonstrated correctly in POC (question → follow-up → further refinement)

## Definition of Done

- [ ] Multi-turn context demonstrated in hackathon POC with at least a 3-turn conversation chain
- [ ] Privacy: confirmed session data not persisted after session end
- [ ] Code reviewed; no PII in session logs

## Linked PRD Requirements

| Type       | ID       | Description                                    |
|------------|----------|------------------------------------------------|
| Functional | FR-303   | Multi-turn conversation context maintenance    |
| NFR        | NFR-003  | No PII logged; session data not persisted      |
