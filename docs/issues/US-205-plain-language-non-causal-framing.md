---
title: "[US-205] Plain Language Non-Causal Response Framing"
epic: "EP-02 — Ad-Hoc Natural Language Query"
priority: "Must Have"
persona: "Field Reimbursement Manager, Account Team Member"
labels: ["epic-02", "priority-must-have", "persona-field-manager", "persona-account-team", "scope-influencing-factors", "scope-tone"]
---

## User Story

**As an** Account Team Member,
**I want** all AI-generated summaries and answers to use plain, professional language that avoids asserting definitive causality,
**so that** I can confidently share insights with clients and prescribers without risk of overstating conclusions.

## Background / Context

PIIQ data supports correlation analysis — it shows what happened and what other factors changed simultaneously. It does not support definitive causal claims. If the AI agent says "[Drug X] lost patients *because* of competitor Y's new formulary position," that is an overclaim that could mislead prescribers and expose Optum to reputational or legal risk.

The approved framing standard is:
- **Use:** "associated with," "correlated with," "linked to," "coincided with"
- **Avoid:** "caused by," "resulted from," "due to" (when asserting causality)

This framing must be applied consistently across all response types — pre-configured answers, ad-hoc responses, executive summaries.

## Scope

- Applies to all AI-generated narrative output from both Experiment 1 (Agenti Narrative Agent) and Experiment 2 (H-Star Stage 5 Narrative Generation)
- Framing standard enforced via prompt instructions or output validation
- Response tone must also be professional and appropriate for external client interactions (NFR-004)

## Acceptance Criteria

- [ ] Responses use language like "associated with", "correlated with", "linked to" for influencing factors
- [ ] Terms "caused by", "resulted from" are not present in AI-generated influencing factor responses
- [ ] Tone is professional and appropriate for external client-facing conversations (NFR-004)
- [ ] Stakeholder review during POC demo confirms language acceptability
- [ ] Causal framing enforcement verified via at least 5 ground truth response reviews

## Definition of Done

- [ ] Framing instructions embedded in LLM prompt templates for both experiments
- [ ] Output reviewed against causal language checklist during hackathon demo prep
- [ ] Stakeholder confirms language tone during demo (NFR-004)
- [ ] At least one ground truth example includes a "causal vs correlational" parameter set to correlational

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-005    | Surface key influencing factors (correlation-based, not causality) |
| Functional | FR-207   | Key influencing factors — correlation framing enforced         |
| Functional | FR-701   | Key influencing factor surface — no root cause assertions      |
| NFR        | NFR-004  | Professional tone for external client interactions             |
