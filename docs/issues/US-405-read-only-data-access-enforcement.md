---
title: "[US-405] Read-Only Data Access Enforcement"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-data-layer", "scope-security"]
---

## User Story

**As an** ISE Engineer,
**I want** all data access in the system to be strictly read-only with credentials stored securely,
**so that** the POC meets Optum's security requirements and cannot modify DEV or production data.

## Background / Context

As a data security baseline, the PIIQ AI Agent must operate under the principle of least privilege. The POC accesses a DEV environment containing real PIIQ data — any accidental write, update, or delete operation could corrupt the data subset or the broader DEV schema.

Security requirements (NFR-007):
- Read-only service principal or token for all data store connections
- No credentials hardcoded in source code
- Secrets stored in environment variables or Azure Key Vault

This must be verified via code review before the hackathon demo.

## Scope

- Applies to Fabric DEV star schema and Databricks delta table connections
- Credential management: environment variables or Azure Key Vault
- Code review verification required

## Acceptance Criteria

- [ ] No write, update, or delete operations executed against any connected data store during any test or demo
- [ ] Credentials stored in environment variables or Azure Key Vault — no hardcoded secrets anywhere in the codebase (NFR-007)
- [ ] Code review confirms read-only access pattern throughout the entire codebase
- [ ] Service principal or token scope confirmed as read-only by Optum (Bharath SB)

## Definition of Done

- [ ] Read-only access verified against both Fabric DEV and Databricks connections
- [ ] Secret scanning run on codebase — zero hardcoded credentials confirmed
- [ ] Code review sign-off documents read-only enforcement
- [ ] Security posture documented for stakeholder review

## Linked PRD Requirements

| Type       | ID       | Description                                                    |
|------------|----------|----------------------------------------------------------------|
| Functional | FR-504   | Read-only data access: no writes, modifications, or deletions  |
| NFR        | NFR-006  | POC stability during demo                                      |
| NFR        | NFR-007  | Principle of least privilege; secrets in vault / env vars      |
