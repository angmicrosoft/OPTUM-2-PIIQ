---
title: "[US-503] Data Dictionary as Agent Context Input"
epic: "EP-05 — Data Dictionary & Schema"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-05", "priority-must-have", "persona-ise-engineer", "scope-data-dictionary", "scope-nl2sql"]
---

## User Story

**As an** ISE Engineer,
**I want** the data dictionary to be injected as context into the NL2SQL pipeline for both experiments,
**so that** the agent can accurately map natural language terms to the correct PIIQ tables, fields, and joins.

## Background / Context

The data dictionary is only valuable if the NL2SQL agents can use it at query time. This story integrates the dictionary (built in US-501, populated via US-502) into both:
- **Experiment 1 (Agenti):** Schema Agent receives dictionary as context during entity-to-table and field mapping
- **Experiment 2 (H-Star):** Stage 2 (Schema Mapping) receives dictionary as context for entity-to-table and metric-to-fact mapping

The A/B comparison (with vs. without dictionary) provides quantitative evidence for the dictionary's contribution to NL2SQL accuracy — this is a key POC finding for the stakeholder demo.

## Scope

- Dictionary injection into both Agenti (Schema Agent) and H-Star (Stage 2) pipelines
- A/B accuracy comparison: with dictionary context vs. without
- Orchestration logs must show dictionary context being referenced

## Acceptance Criteria

- [ ] Dictionary provided as structured context to both Experiment 1 (Agenti Schema Agent) and Experiment 2 (H-Star Stage 2) pipelines (FR-603)
- [ ] Agent references dictionary entries during schema mapping — traceable in orchestration logs
- [ ] A/B comparison of agent accuracy with vs. without dictionary context documented (FR-603 acceptance criterion)
- [ ] Dictionary injection does not exceed token budget constraints for a single query (NFR-013)

## Definition of Done

- [ ] Dictionary injection implemented and logged for both experiments
- [ ] A/B test results documented: accuracy delta with vs. without dictionary
- [ ] Token cost of dictionary injection measured per query
- [ ] Findings prepared for demo: "dictionary improves accuracy by X% on Y question types"

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-002    | Demonstrate NL2SQL reasoning accuracy                          |
| Goal       | G-003    | Build and validate AI-assisted data dictionary                 |
| Functional | FR-603   | Data dictionary as agent context for NL2SQL translation        |
| NFR        | NFR-013  | Token budget management; prefer Sonnet 4.6                     |
