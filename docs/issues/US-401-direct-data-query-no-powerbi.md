---
title: "[US-401] Direct Data Query — No Power BI Dependency"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-data-layer", "scope-agent-framework-devui"]
---

## User Story

**As an** ISE Engineer,
**I want** the agent to query PIIQ data directly from the star schema (Microsoft Fabric DEV) or Databricks delta tables,
**so that** responses are grounded in source data and the system is independent of Power BI availability.

## Background / Context

Prior PIIQ analytics automation attempts (e.g., Databricks Genie) queried data through layers that constrained reasoning capability. The PIIQ AI Agent must query the data directly — either from the PIIQ star schema in Microsoft Fabric DEV (12 fact tables + dimensions) or from the denormalized Databricks delta tables (the source layer) — with no intermediary Power BI dependency.

This is a foundational infrastructure story: if the data connection is not established, no NL2SQL experiment can run. Access is **read-only** (a security requirement: no write, update, or delete operations).

**Data layers available:**
- PIIQ Star Schema in Microsoft Fabric DEV: 12 fact tables + dimensions; Shipment fact ~115M rows
- Databricks delta tables: denormalized source views; used for data dictionary construction and as an alternative query layer

## Scope

- Read-only connectivity to both data layers (DEV environment only — no production)
- Credentials stored in environment variables or Azure Key Vault — no hardcoded secrets (NFR-007)
- Connection validated with at least one successful query against the 6-month data subset

## Acceptance Criteria

- [ ] All NL2SQL-generated queries execute against DEV star schema or Databricks delta tables
- [ ] No dependency on Power BI visuals or the Orbit application for any query
- [ ] Query logs confirm data source for every response
- [ ] Read-only credentials used — no write operations in any data store (FR-504)
- [ ] Credentials stored in environment variables or Azure Key Vault — no hardcoded secrets (NFR-007)

## Definition of Done

- [ ] Successful test query executed against Fabric DEV star schema
- [ ] Successful test query executed against Databricks delta tables
- [ ] Credential storage reviewed — no secrets in code
- [ ] Data access confirmed read-only via service principal or token

## Linked PRD Requirements

| Type       | ID       | Description                                               |
|------------|----------|-----------------------------------------------------------|
| Goal       | G-002    | Demonstrate NL2SQL accuracy against PIIQ data             |
| Functional | FR-501   | Direct data layer query (not Power BI)                    |
| Functional | FR-504   | Read-only data access enforcement                         |
| NFR        | NFR-006  | POC operates stably during demo                           |
| NFR        | NFR-007  | Principle of least privilege; secrets in vault / env vars |

## Dependencies

| Dependency | Owner | Risk |
|------------|-------|------|
| DEV environment read access provisioned | Bharath SB (Optum) | Critical — must be confirmed and tested before hackathon Day 1 |
| Service principal or token with read-only scope | Bharath SB (Optum) | Critical |
