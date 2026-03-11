---
title: "[US-502] Source View Field Description Extraction"
epic: "EP-05 — Data Dictionary & Schema"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-05", "priority-must-have", "persona-ise-engineer", "scope-data-dictionary"]
---

## User Story

**As an** ISE Engineer,
**I want** to extract field-level descriptions from the Databricks denormalized source views and map them to star schema fields,
**so that** the data dictionary is grounded in Optum's own data documentation rather than manually authored from scratch.

## Background / Context

The Databricks denormalized source layer contains field-level descriptions that Optum's data team has maintained. Rather than writing all business definitions from scratch (which is slow and error-prone), the AI-assisted dictionary construction starts by systematically extracting these existing descriptions and mapping them to the corresponding dimensional model fields in the PIIQ star schema.

This extraction process:
1. Queries the Databricks catalog/information schema for column comments and descriptions
2. Maps each source view field to its corresponding star schema field (via the report-to-dataset mapping documentation)
3. Flags fields where source view descriptions are missing — these become manual supplement candidates

This story is a prerequisite for US-501 (dictionary construction) and must be completed before substantive NL2SQL testing begins.

## Scope

- Databricks denormalized source views (separate catalog/workspace from the star schema)
- Extraction scope: all tables in Share Report + Switch Report groups
- Mapping output: source field → star schema field cross-reference

## Acceptance Criteria

- [ ] Field descriptions extracted from denormalized source views (Databricks delta tables) for all in-scope tables (FR-602)
- [ ] Descriptions mapped to corresponding dimensional model fields in the star schema
- [ ] Gaps in source view descriptions are flagged for manual supplement
- [ ] Extraction output committed to repository alongside the data dictionary files

## Definition of Done

- [ ] Extraction completed for all Share + Switch Report group tables
- [ ] Cross-reference mapping documented: source view field → star schema field → business definition
- [ ] Outstanding gaps (fields with no description) listed and prioritised for manual supplement
- [ ] Reviewed by Optum stakeholder (Bharath SB) for accuracy before dictionary finalisation

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-003    | Build and validate AI-assisted data dictionary                 |
| Functional | FR-602   | Source view metadata extraction and mapping                    |

## Dependencies

| Dependency | Owner | Risk |
|------------|-------|------|
| Denormalized source view access in DEV | Bharath SB (Optum) | High — source views may not be accessible in DEV |
| Report-to-dataset mapping documentation | Varun Krishna (Optum) | High — needed to identify correct source tables |
