---
title: "[US-704] Data Dictionary Construction Demonstrated"
epic: "EP-07 — POC Demo & Validation"
priority: "Must Have"
persona: "Optum Stakeholder"
labels: ["epic-07", "priority-must-have", "persona-optum-stakeholder", "scope-poc-demo", "scope-data-dictionary"]
---

## User Story

**As an** Optum Stakeholder,
**I want** to see how the AI-assisted data dictionary was constructed during the hackathon,
**so that** I understand the technique and can evaluate whether it is adoptable for other PIIQ report groups.

## Background / Context

The data dictionary is one of the key architectural innovations in this POC (G-003, G-004). Demonstrating *how* it was built — not just that it exists — shows Optum that the pattern is repeatable without ISE involvement post-hackathon.

The demo walk-through should cover:
1. Source material: Databricks denormalized source views (existing field descriptions)
2. Extraction technique: GitHub Copilot-assisted extraction in VS Code
3. Structured output: the JSON/YAML dictionary files in the repository
4. Impact: how the dictionary improved NL2SQL accuracy (A/B result from US-503)

## Scope

- Walk-through of dictionary construction technique during demo
- Show at least the Share Report and Switch Report group coverage
- Include A/B accuracy improvement finding (with vs. without dictionary)
- Replicable guide documentation shown to audience (ties to US-504)

## Acceptance Criteria

- [ ] Dictionary construction technique walk-through included in demo (FR-804)
- [ ] Share Report and Switch Report groups visibly covered in the dictionary
- [ ] Construction steps shown as repeatable by an Optum engineer post-hackathon
- [ ] A/B accuracy improvement result cited during demo (quantitative evidence from US-503)

## Definition of Done

- [ ] Demo section prepared for dictionary walk-through (5–7 minutes)
- [ ] Dictionary files accessible and shown in repository view during demo
- [ ] A/B accuracy finding ready to present as a slide or in-session output

## Linked PRD Requirements

| Type       | ID       | Description                                                        |
|------------|----------|--------------------------------------------------------------------|
| Goal       | G-003    | Build and validate AI-assisted data dictionary                     |
| Goal       | G-004    | Replicable custom agent architecture patterns demonstrated         |
| Functional | FR-804   | Data dictionary construction technique demonstrated in POC session |
