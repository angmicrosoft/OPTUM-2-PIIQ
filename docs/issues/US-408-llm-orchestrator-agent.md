---
title: "[US-408] Create LLM Orchestrator Agent"
epic: "EP-04 — Data Layer & NL2SQL Engine"
priority: "Must Have"
persona: "ISE Engineer"
parent-story: "US-402"
depends-on: "US-407"
labels: ["epic-04", "priority-must-have", "persona-ise-engineer", "scope-experiment-1-maf", "scope-orchestrator"]
---

## User Story

**As an** ISE Engineer,
**I want** a LLM Orchestrator Agent that acts as the central controller in the MAF pipeline,
**so that** every incoming question is correctly interpreted, classified by intent, routed to the right downstream agents (Data Retrieval, Causal Analytics, Narrative Generation), and returned as a grounded, scoped response — with full multi-turn context support and data access rule enforcement.

## Background / Context

The LLM Orchestrator Agent is the entry point for all user questions in the Experiment 1 pipeline. Per Architecture Option 1, it is responsible for:

* **Interpreting** the natural language question using the configured LLM
* **Classifying intent** (descriptive / comparative / explanatory / recommendatory)
* **Planning tool invocation** — deciding which downstream agents to call and in what order
* **Managing multi-turn context** — carrying session history so follow-up questions resolve correctly
* **Enforcing data access rules** — blocking out-of-scope drug queries before any downstream call is made

The Orchestrator does not execute SQL or generate narratives itself. It delegates to the Data Retrieval, Causal Analytics, and Narrative Generation agents via the agent registry established in US-407.

## Scope

* Orchestrator agent class implementing the base agent contract from US-407
* Intent classification: categorises each question as descriptive, comparative, explanatory, or recommendatory
* Entity extraction: pulls drug names, prescriber IDs, geographies, and time periods from the question
* Tool/agent planning: selects and sequences downstream agents based on classified intent
* Multi-turn context: reads and writes `AgentContext.history`; resolves pronoun and ellipsis references across turns
* Data access enforcement: validates drug scope and manufacturer constraints before routing; returns a structured refusal for out-of-scope requests
* Pre-defined flow support: maps the 6 priority questions (PQ-001–PQ-006) to known orchestration plans to reduce token usage
* Ad-hoc flow support: falls back to dynamic LLM-driven planning for questions outside the pre-defined set
* Token budget tracking: records prompt and completion tokens per turn; enforces the per-session ceiling from NFR-013

## Acceptance Criteria

- [ ] Orchestrator Agent registered in the agent registry and resolves successfully
- [ ] Intent classification correctly categorises all 6 priority questions (PQ-001–PQ-006) — verified against ground truth labels
- [ ] Entity extraction pulls correct drug name, time period, and geography from a representative set of test questions
- [ ] Orchestrator routes each classified intent to the correct downstream agent sequence (e.g., explanatory → Data Retrieval + Causal Analytics → Narrative Generation)
- [ ] Multi-turn: a follow-up question ("What about in Texas?") correctly inherits drug and time-period context from the prior turn
- [ ] Out-of-scope drug query returns a structured refusal without calling any downstream agent
- [ ] Pre-defined flows for PQ-001–PQ-006 execute without dynamic LLM planning overhead
- [ ] Token usage (prompt + completion) is recorded on `AgentContext` after each orchestrator turn
- [ ] Claude Sonnet 4.6 used as the default LLM; model name configurable via environment variable

## Definition of Done

- [ ] All acceptance criteria checked
- [ ] Unit tests cover intent classification, entity extraction, scope enforcement, and multi-turn context resolution
- [ ] Integration test: end-to-end call from Orchestrator through a stub Data Retrieval agent returns a valid context object
- [ ] Code reviewed; no hardcoded model names, credentials, or drug scope lists
- [ ] Orchestration log emits `trace_id`, `intent`, `planned_agents`, and `token_usage` for each invocation

## Linked Stories

| Story  | Relationship  | Title                                              |
|--------|---------------|----------------------------------------------------|
| US-402 | Parent        | Experiment 1 — Custom Multi-Agent NL2SQL           |
| US-407 | Depends on    | Create base structure for the MAF agent framework  |

## Architecture Reference

See [Architecture.md](../../References/Architecture.md) — Option 1, **LLM Orchestrator Agent** section: "Interprets questions, plans tool invocation, supports pre-defined and ad-hoc flows, handles multi-turn context, and enforces data access rules."
