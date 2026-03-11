---
title: "[US-407] Create Base Structure for the MAF Agent Framework"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
parent-story: "US-402"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-experiment-1-maf", "scope-infrastructure"]
---

## User Story

**As an** ISE Engineer,
**I want** a well-structured foundational codebase scaffolded for the Microsoft Agent Framework (MAF),
**so that** all specialised agents (Orchestrator, Data Retrieval, Causal Analytics, Narrative Generation) can be built on a consistent base with shared contracts, Azure integration, and extensible registration — without duplicating boilerplate across agents.

## Background / Context

Before any individual agent can be implemented, the team needs a shared base that defines:

* How agents are registered and discovered
* The contract (interface) every agent must satisfy
* How Azure services (Azure OpenAI, Azure Identity, Databricks) are wired in
* How inter-agent messages and context objects are structured
* How logging and tracing are emitted consistently across the pipeline

This story delivers the skeleton only — no agent business logic. It unblocks US-408 (Orchestrator Agent) and all subsequent agent implementation stories.

## Scope

* Project / solution structure with a clear module layout (`agents/`, `core/`, `tools/`, `config/`, `tests/`)
* Base agent abstract class or interface defining the agent contract (`run`, `name`, `description`, input/output schemas)
* Agent registry for registering and resolving agents by name at runtime
* Shared context object passed between agents (question, intent, session ID, token budget, trace ID)
* Azure service clients bootstrapped via Azure Identity (no hardcoded credentials)
  * Azure OpenAI client factory (configurable model endpoint and deployment)
  * Databricks / Fabric DEV connection factory (read-only enforcement hook)
* Structured logging and trace ID propagation across all agent invocations
* Configuration management: environment-variable-driven; `.env.example` committed; real `.env` gitignored
* Skeleton unit test module with at least one passing smoke test confirming the registry loads

## Acceptance Criteria

- [ ] Project layout created with `agents/`, `core/`, `tools/`, `config/`, and `tests/` directories
- [ ] Abstract base agent class or interface defined with `name`, `description`, `run(context) → result` contract
- [ ] Agent registry implemented; new agents can be registered without modifying core framework code
- [ ] Shared `AgentContext` object defined with fields: `question`, `session_id`, `trace_id`, `intent`, `token_budget`, `history`
- [ ] Azure OpenAI client factory created; reads endpoint and deployment from environment variables; uses Azure Identity (`DefaultAzureCredential`)
- [ ] Databricks / Fabric DEV connection factory created with read-only enforcement flag (write operations raise an error)
- [ ] Structured logging emits `trace_id`, `agent_name`, and `duration_ms` for every agent invocation
- [ ] `.env.example` file committed to repository; real credentials excluded via `.gitignore`
- [ ] Smoke test passes: registry loads, a stub agent registers and resolves successfully

## Definition of Done

- [ ] All acceptance criteria checked
- [ ] Code reviewed; no hardcoded secrets or connection strings
- [ ] README section added documenting how to register a new agent
- [ ] CI check passes (lint + smoke tests green)

## Linked Stories

| Story  | Relationship | Title                                    |
|--------|--------------|------------------------------------------|
| US-402 | Parent       | Experiment 1 — Custom Multi-Agent NL2SQL |
| US-408 | Blocked by   | Create LLM Orchestrator Agent            |

## Architecture Reference

See [Architecture.md](../../References/Architecture.md) — Option 1: Custom Multi-Agent Orchestration (Microsoft Agent Framework), Orchestration Flow and Azure Integration sections.
