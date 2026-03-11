---
title: "[US-203] Ambiguous Query Clarification"
epic: "EP-02 — Ad-Hoc Natural Language Query"
priority: "Should Have"
persona: "Field Reimbursement Manager"
labels: ["epic-02", "priority-should-have", "persona-field-manager", "scope-adhoc-nl-query"]
---

## User Story

**As a** Field Reimbursement Manager,
**I want** the system to ask me a targeted clarifying question when my query is ambiguous,
**so that** I get a precise answer rather than a guess or an incorrect response.

## Background / Context

Drug names in the PIIQ context can be ambiguous — a name may match multiple products, formulations, or dosage strengths. Rather than proceeding with an incorrect interpretation (which could produce misleading data), the agent should surface a targeted, specific clarification prompt.

This is a quality guardrail: a wrong SQL query silently producing incorrect data is worse than asking for one clarifying input.

## Scope

- Applies to NL2SQL pipeline (both Experiment 1: Agenti Intent Agent and Experiment 2: H-Star Stage 1 Semantic Parsing)
- Clarification prompt triggered during entity extraction when ambiguity is detected
- Disambiguation must be specific and actionable — not generic error messages

## Acceptance Criteria

- [ ] When a drug name matches multiple products, the system prompts: "Did you mean [Drug A] or [Drug B]?" with specific, recognisable options
- [ ] Clarification prompt is specific and actionable (not generic errors like "I couldn't understand your question")
- [ ] System does not proceed with a guessed interpretation when ambiguity is detected
- [ ] After clarification, the agent proceeds with the correct interpretation

## Definition of Done

- [ ] Ambiguity detection implemented in the NL parsing stage (Agenti Intent Agent or H-Star Stage 1)
- [ ] At least one ambiguous drug name scenario tested and verified
- [ ] Clarification prompt wording reviewed for clarity and professionalism

## Linked PRD Requirements

| Type       | ID       | Description                                                      |
|------------|----------|------------------------------------------------------------------|
| Functional | FR-304   | Ambiguous query clarification prompt                             |
