---
title: "[US-501] AI-Assisted Data Dictionary Construction"
epic: "EP-05 — Data Dictionary & Schema"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-05", "priority-must-have", "persona-ise-engineer", "scope-data-dictionary", "scope-nl2sql"]
---

## User Story

**As an** ISE Engineer,
**I want** to build an AI-assisted data dictionary mapping PIIQ star schema fields to human-readable business definitions using VS Code and GitHub Copilot,
**so that** the NL2SQL agent has accurate schema context to translate natural language questions into correct SQL queries.

## Background / Context

The PIIQ star schema is undocumented or insufficiently documented for AI consumption — field names like `SHPMT_CNT`, `PCT_SHARE`, or `RX_NPI` do not carry enough semantic meaning for an LLM to reliably map natural language terms to the correct fields and joins.

An AI-assisted data dictionary bridges this gap by mapping every relevant field to:
- A human-readable business definition
- Example values where possible
- Table context (which fact/dimension table; what it joins to)

The dictionary is constructed using VS Code + GitHub Copilot to accelerate extraction from the Databricks denormalized source views, which contain field-level descriptions. It is stored as structured context files (JSON or YAML) in the Git repository (NFR-008).

This dictionary is foundational — NL2SQL accuracy is measurably lower without it (tested via US-503 A/B comparison).

## Scope

- Dictionary covers Share Report and Switch Report groups for POC (FR-604)
- Field entries include: field name, table, data type, business definition, example values
- Stored as JSON or YAML in the Git repository
- Constructed using VS Code + GitHub Copilot (accelerated AI-assisted approach)

## Acceptance Criteria

- [ ] Dictionary covers all fact and dimension tables in Share Report and Switch Report groups (FR-604)
- [ ] Each field entry includes: field name, table, data type, business definition, and example values where available
- [ ] Dictionary stored as structured context files (JSON or YAML) in the Git repository (NFR-008)
- [ ] NL2SQL accuracy demonstrably improves when dictionary context is included vs. excluded (FR-603 test)
- [ ] Dictionary construction technique demonstrable in POC (FR-804)

## Definition of Done

- [ ] Dictionary committed to Git repository with all Share + Switch Report tables covered
- [ ] At least one A/B test run: NL2SQL accuracy with vs. without dictionary context documented
- [ ] Construction technique walk-through prepared for demo (FR-804)
- [ ] Optum stakeholder confirms business definitions are accurate for key fields

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Goal       | G-003    | Build and validate AI-assisted data dictionary for PIIQ schema |
| Functional | FR-601   | AI-assisted data dictionary construction                       |
| Functional | FR-603   | Data dictionary as agent context for NL2SQL                    |
| Functional | FR-604   | Dictionary scoped to Share + Switch report groups              |
| Functional | FR-804   | Dictionary construction technique demonstrated in POC          |
| NFR        | NFR-008  | Dictionary files human-readable and version-controlled in Git  |

## Dependencies

| Dependency | Owner | Risk |
|------------|-------|------|
| Denormalized source view access (Databricks) | Bharath SB (Optum) | High — needed for extraction |
| Report-to-dataset mapping documentation | Varun Krishna (Optum) | High — needed to scope correct tables |
