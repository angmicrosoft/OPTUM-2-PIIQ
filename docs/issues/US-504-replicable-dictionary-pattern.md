---
title: "[US-504] Replicable Dictionary Pattern Documentation"
epic: "EP-05 — Data Dictionary & Schema"
priority: "Should Have"
persona: "PIIQ Product / Data Team"
labels: ["epic-05", "priority-should-have", "persona-piiq-product-team", "scope-data-dictionary"]
---

## User Story

**As a** PIIQ Product / Data Team member,
**I want** the data dictionary construction approach to be documented as a replicable pattern,
**so that** it can be applied to other Optum analytics data products beyond PIIQ without rebuilding the process from scratch.

## Background / Context

G-004 aims to demonstrate replicable architecture patterns. The data dictionary construction technique — using VS Code + GitHub Copilot to extract field descriptions from source views and build a structured schema context file — is one of the most portable patterns from this POC.

If documented clearly, an Optum engineering team working on a different data product (e.g., medical claims, specialty pharmacy) can follow the same steps to build their own AI-assisted data dictionary without ISE involvement.

## Scope

- Documentation of the dictionary construction process as a step-by-step guide
- Includes: tooling setup (VS Code, GitHub Copilot prompts used), extraction steps, gap-filling approach, validation with stakeholders
- Optional: verify the pattern is applicable to a second Optum report group during hackathon if time permits

## Acceptance Criteria

- [ ] Dictionary construction process documented as a step-by-step replication guide
- [ ] Guide includes specific tooling steps (VS Code setup, GitHub Copilot prompts used)
- [ ] Pattern reviewed and marked as applicable to a second Optum report group (or infeasibility noted with reason)
- [ ] Guide committed to repository alongside dictionary files (NFR-008)

## Definition of Done

- [ ] Replication guide committed to repository
- [ ] Guide reviewed by one team member who was not involved in original construction — confirms it is followable
- [ ] Pattern applicability assessment documented

## Linked PRD Requirements

| Type       | ID       | Description                                                         |
|------------|----------|---------------------------------------------------------------------|
| Goal       | G-004    | Replicable custom agent architecture patterns documented            |
| Functional | FR-601   | AI-assisted data dictionary construction                            |
| Functional | FR-804   | Dictionary construction technique demonstrated in POC               |
| NFR        | NFR-008  | Dictionary files human-readable and version-controlled              |
