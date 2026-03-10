---
title: PIIQ AI Data Product — Business Requirements Document v2
description: Comprehensive business requirements for the PIIQ AI Data Product, incorporating discovery session findings from March 3–6, 2026. Covers field agent summaries, executive insight digests, standalone AI agent architecture, and data requirements.
author: BRD Builder
ms.date: 2026-03-10
ms.topic: reference
---

> **Version history:** v1 drafted from product overview reference (2026-03-10). v2 incorporates findings from three discovery session transcripts (March 3, 5, and 6, 2026).

## Business Context and Background

Pharmacy Instant IQ (PIIQ) is an externally facing analytics product that provides pharmaceutical manufacturers with near real-time visibility into drug performance across the Optum pharmacy ecosystem. Optum operates as a Pharmacy Benefit Manager (PBM), giving it visibility across drug dispensing data for all manufacturers — including competitor drug performance within drug therapeutic classes defined by ICD-10 codes.

PIIQ surfaces prescriber-level, geography-level, and plan-level utilization data through Power BI dashboards embedded in a web application called Orbit. Users include field reimbursement managers, account teams, and pharmaceutical leadership working for manufacturer clients.

Despite PIIQ's analytical depth, users face consistent workflow friction: translating structured dashboard data into clear, contextual talking points requires manual effort and time that is often unavailable. Field agents typically have approximately **30 minutes** before a prescriber visit to review data, identify relevant trends, and build conversation-ready insights — a constraint that current dashboards do not adequately address.

Prior attempts to address this challenge include evaluation of Databricks Genie, which produced acceptable responses for descriptive "what" questions but was unable to answer reasoning-based "why" questions or produce narrative summaries appropriate for field conversations.

## Problem Statement and Business Drivers

### Problem Statement

PIIQ delivers rich, high-value analytics, but users experience significant friction when interpreting dashboards quickly or translating metrics into concrete, conversation-ready insights. Field agents must manually navigate multiple reports, extract drug-specific data, interpret trends, and compose their own talking points — a process repeated before every prescriber visit. With 30 minutes or less available before each meeting, preparation quality is inconsistent and dependent on individual analytical skill.

Existing tooling (including previously evaluated Genie) has not been able to answer reasoning-level or insight-driven questions such as "why did this drug lose market share?" or "what should I talk about with this prescriber today?"

### Business Drivers

| Driver | Description |
|---|---|
| Operational efficiency | Reducing manual pre-call preparation frees field agent capacity for higher-value interactions and enables more prescriber visits per period |
| Competitive differentiation | AI-augmented analytics positions Optum as an innovation leader in pharmaceutical analytics, differentiating PIIQ from competing products |
| Platform adoption and retention | Lowering cognitive load of PIIQ increases utilization and reinforces subscriber value, supporting renewal and expansion |
| Prescriber engagement quality | Context-specific, prescriber-ready AI summaries improve the quality of commercial conversations |
| POC validation of AI approach | A working hackathon POC validates the technical feasibility of NL-to-insight generation against the PIIQ data architecture before committing to product development |

## Business Objectives and Success Metrics

### Business Objectives

| ID | Objective | Priority |
|----|-----------|----------|
| BO-1 | Enable field agents to access AI-generated, prescriber-specific performance summaries from a standalone application before and during prescriber meetings | Must Have |
| BO-2 | Enable AI-generated executive and client insight summaries on configurable daily or weekly cadences | Must Have |
| BO-3 | Produce a working POC that generates AI-driven answers to a defined set of priority questions, validated against PIIQ data | Must Have |
| BO-4 | Demonstrate a replicable, extensible AI agent engineering pattern applicable to other Optum analytics data products | Should Have |
| BO-5 | Increase PIIQ platform adoption by reducing preparation friction for field and account team users | Should Have |
| BO-6 | Surface key influencing factors behind drug performance changes (correlation-based analysis, not definitive causality) | Should Have |

### Success Metrics

| ID | Metric | Baseline | Target |
|----|---------|----------|--------|
| SM-1 | AI-generated answers validated as accurate and aligned to underlying PIIQ data | N/A (new) | All priority questions answered accurately in POC demo |
| SM-2 | Field agent pre-call preparation time | TBD (current manual effort) | Measurable reduction post-adoption |
| SM-3 | Stakeholder confidence in AI-generated narrative quality | TBD | Positive stakeholder review at hackathon demo |
| SM-4 | Coverage of defined priority questions by AI agent | 0 | All defined priority questions answerable by POC completion |
| SM-5 | PIIQ platform engagement rate following AI feature introduction | Current baseline (TBD) | Increase post-launch |

## Stakeholders and Roles

### Internal Stakeholders (Optum)

| Stakeholder | Role in Initiative | Impact |
|---|---|---|
| Field Reimbursement Managers | Primary end users; use AI summaries in pre-meeting preparation and during prescriber visits | High |
| Account Teams | Use AI summaries when engaging prescribers, practice administrators, and plan clients | High |
| Pharmaceutical Leadership / Executives | Receive recurring AI-generated executive insight summaries | High |
| PIIQ Product Team (Bharath SB, Varun Krishna) | Data and product owners; provide data access, schema documentation, and use case validation | High |
| Optum Data Engineering | Owns data platform (DEV/Fabric), provisions access, manages semantic model and data layers | High |

### External Stakeholders

| Stakeholder | Role in Initiative | Impact |
|---|---|---|
| Pharmaceutical Manufacturers (Clients) | PIIQ subscribers; field agents work for these clients; executive summaries are delivered to them | High |
| Prescribers (Physicians) | Subject of AI-generated field summaries; indirectly benefit from better-prepared field agents | Medium |
| Practice Administrators | Engage with field teams; benefit indirectly | Low |

### ISE Delivery Team

| Stakeholder | Role |
|---|---|
| Brij Singh | ISE technical lead — data agent architecture, schema semantics |
| Mark D'Souza | ISE engagement lead — AI development strategy, GitHub Copilot tooling |
| Vidhya Shankar Venkatesan | ISE engineer — data retrieval, context building |
| Kartheek Palepu | ISE engineer — question design, summary generation |
| Pinki Dutta | Engagement coordinator, discovery facilitation |

## Scope

### In Scope (POC Phase)

- Standalone web-based conversational AI application (chatbot) that accepts natural language queries about PIIQ drug performance data
- Pre-configured answers to a defined set of priority questions (Share Report and Switch Report focus) loaded for a specific field agent's context
- Ad-hoc natural language query support beyond pre-configured questions
- AI-generated, prescriber-specific performance summaries for field agents
- AI-generated executive/client insight summaries (daily or weekly cadence)
- Direct query against PIIQ structured data layers (fact dimensional model and/or denormalized source views) — not dependent on Power BI visuals
- AI-assisted data dictionary construction from existing star schema and source view metadata
- Validation of AI-generated outputs against PIIQ data for accuracy
- Competitor drug comparison using ICD-10 drug classification codes
- Key influencing factor analysis for drug performance changes (correlation-based)
- Demonstration of both Fabric Data Agent (if available) and custom domain-specific agent approaches

### Out of Scope

- Power BI dashboard integration or embedding (standalone application is confirmed acceptable)
- Definitive root cause or causality analysis (acknowledged as technically infeasible from data alone)
- Real-time production deployment; this initiative covers hackathon POC and validation only
- Full coverage of all PIIQ report groups; POC targets 2–3 priority report groups
- Data write operations of any kind; all data access is read-only
- Enforcement of manufacturer-level data security for POC (existing semantic model handles this in production; POC may assume a single manufacturer context)
- Modifications to PIIQ core data pipelines or pharmacy claims processing

## Business Requirements

### BR-100 — Application and Delivery

| ID | Requirement | Linked Objective | Priority |
|----|-------------|------------------|----------|
| BR-101 | The system shall be delivered as a standalone web-based conversational AI application (chatbot), independent of Power BI dashboard access. | BO-1, BO-3 | Must Have |
| BR-102 | The application shall be accessible on mobile devices to support field agents using it immediately before or during prescriber visits. | BO-1 | Should Have |
| BR-103 | The application shall support both pre-configured question flows and ad-hoc natural language queries from the same interface. | BO-1 | Must Have |
| BR-104 | The application shall be scoped to a specific user's authorized drug set, surfacing only the drugs and data the user is permitted to view. | BO-1, BO-3 | Must Have |

### BR-200 — Pre-Configured Field Agent Summaries ("PIIQ in Your Pocket")

| ID | Requirement | Linked Objective | Priority |
|----|-------------|------------------|----------|
| BR-201 | The system shall generate AI-driven narrative summaries for individual prescribers, pre-loaded with answers to a defined set of priority questions before a field agent's meeting. | BO-1 | Must Have |
| BR-202 | Pre-configured summaries shall address at minimum the following question types: (a) drug performance over time in isolation, (b) drug performance versus the relevant competitor market, (c) recent performance-change events, (d) actionable recommendations for the field agent, (e) geographies and prescribers where competitor drugs are performing better. | BO-1 | Must Have |
| BR-203 | Pre-configured questions shall be answerable for a single drug, a set of drugs, or a therapeutic class (ICD-10 grouping) as specified by the user. | BO-1 | Must Have |
| BR-204 | Competitive comparison in summaries shall use ICD-10 therapeutic class codes to identify the relevant competitor drug set. | BO-1 | Must Have |
| BR-205 | Summaries shall distinguish between drugs the user's manufacturer makes and competitor drugs, and shall only surface competitor data covered by the manufacturer's attestation agreement. | BO-1, BO-3 | Must Have |
| BR-206 | Summaries shall include suggested discussion themes the field agent can raise with the prescriber, expressed in plain, non-technical language. | BO-1 | Must Have |
| BR-207 | Summaries shall explain *what* changed in performance and, where data supports it, identify key influencing factors (correlated conditions); phrasing shall avoid implying definitive causality where correlation is the basis. | BO-1, BO-6 | Must Have |
| BR-208 | The system shall support the addition of new pre-configured question types without requiring architectural changes to the core agent. | BO-4 | Should Have |

### BR-300 — Ad-Hoc Natural Language Query

| ID | Requirement | Linked Objective | Priority |
|----|-------------|------------------|----------|
| BR-301 | The system shall accept ad-hoc natural language questions from field agents beyond the pre-configured set and return data-grounded answers. | BO-1 | Must Have |
| BR-302 | When a user asks a question outside their authorized drug scope, the system shall decline to answer and indicate the data is outside their access. | BO-1 | Must Have |
| BR-303 | The system shall support follow-up questions within a conversation session, maintaining context across multiple turns. | BO-1 | Should Have |
| BR-304 | The system shall prompt for clarification when a natural language query is ambiguous (for example, when a drug name could match multiple products). | BO-1 | Should Have |

### BR-400 — Executive and Client Insight Summaries

| ID | Requirement | Linked Objective | Priority |
|----|-------------|------------------|----------|
| BR-401 | The system shall generate AI-driven executive insight summaries that aggregate key trends, anomalies, and high-priority actions across a client's full drug portfolio. | BO-2 | Must Have |
| BR-402 | Executive summaries shall be configurable to generate on a daily or weekly cadence. | BO-2 | Must Have |
| BR-403 | Executive summaries shall be expressed in language appropriate for pharmaceutical leadership briefings, without requiring access to underlying dashboards. | BO-2 | Must Have |
| BR-404 | Executive summaries shall highlight newly detected anomalies or significant performance shifts since the prior summary period. | BO-2, BO-6 | Should Have |

### BR-500 — Data Access and Query Architecture

| ID | Requirement | Linked Objective | Priority |
|----|-------------|------------------|----------|
| BR-501 | The system shall query PIIQ structured data directly from the underlying data layers (fact dimensional model or denormalized source views) rather than from Power BI report visuals. | BO-3 | Must Have |
| BR-502 | The system shall support querying the star schema fact dimensional model (12 fact tables plus dimensions) as the primary data source. | BO-3 | Must Have |
| BR-503 | The system shall evaluate and compare the suitability of the star schema dimensional model versus the denormalized source view layer for AI agent query generation. | BO-3, BO-4 | Must Have |
| BR-504 | All data access shall be read-only; the system shall not write, modify, or delete any data in any connected data store. | BO-3 | Must Have |
| BR-505 | Data access shall be provisioned to the DEV environment only for the POC phase. | BO-3 | Must Have |
| BR-506 | The system shall evaluate the Microsoft Fabric Data Agent capability as a potential primary query mechanism, with a custom domain-specific agent as the fallback architecture. | BO-3, BO-4 | Must Have |

### BR-600 — Data Dictionary and Schema Semantics

| ID | Requirement | Linked Objective | Priority |
|----|-------------|------------------|----------|
| BR-601 | An AI-assisted data dictionary shall be constructed for the PIIQ star schema, mapping field names to human-readable descriptions and business definitions. | BO-3, BO-4 | Must Have |
| BR-602 | Field-level descriptions available in the denormalized source views shall be extracted and mapped to corresponding fields in the dimensional model as inputs to the data dictionary. | BO-3 | Must Have |
| BR-603 | The data dictionary shall be used as context input to the AI agent to enable accurate natural language query translation. | BO-3 | Must Have |
| BR-604 | The data dictionary construction shall cover the 2–3 priority report groups (Share Report, Switch Report) for the POC phase; full coverage of all report groups is deferred to post-POC. | BO-3 | Must Have |
| BR-605 | The data dictionary approach shall be designed as a replicable pattern applicable to other Optum data products. | BO-4 | Should Have |

### BR-700 — Key Influencing Factors and Insight Quality

| ID | Requirement | Linked Objective | Priority |
|----|-------------|------------------|----------|
| BR-701 | The system shall identify and surface key influencing factors (correlated conditions) associated with drug performance outcomes rather than asserting definitive root cause. | BO-6 | Must Have |
| BR-702 | AI-generated responses shall be grounded in the underlying PIIQ data and shall not fabricate trends, metrics, or events not supported by the data. | BO-3 | Must Have |
| BR-703 | Responses involving performance analysis shall reference specific data dimensions available in the system (time period, geography, prescriber, plan, drug) where relevant. | BO-3 | Must Have |
| BR-704 | Where labelled ground truth examples of expected AI responses are provided by the Optum team, those examples shall be used to evaluate and tune AI output quality. | BO-3 | Should Have |

### BR-800 — POC Demonstration

| ID | Requirement | Linked Objective | Priority |
|----|-------------|------------------|----------|
| BR-801 | The POC shall demonstrate at least one complete end-to-end flow: from PIIQ data query to AI-generated prescriber summary output. | BO-3 | Must Have |
| BR-802 | The POC shall demonstrate the field agent "PIIQ in Your Pocket" use case and the executive insight summary use case. | BO-3 | Must Have |
| BR-803 | The POC shall demonstrate answers to at least the five priority question types defined in BR-202 for at least one drug or therapeutic class. | BO-3 | Must Have |
| BR-804 | The POC shall include a demonstration of the AI-assisted data dictionary construction technique. | BO-3, BO-4 | Must Have |
| BR-805 | The POC shall be presented at the hackathon project sharing session with a comparison between AI-generated narrative and the corresponding underlying data evidence. | BO-3 | Must Have |

### BR-900 — Non-Functional Requirements

| ID | Requirement | Linked Objective | Priority |
|----|-------------|------------------|----------|
| BR-901 | AI-generated summaries shall be accurate and verifiably grounded in the underlying PIIQ data (no hallucinated trends or metrics). | BO-3 | Must Have |
| BR-902 | Summary generation shall complete within a response time acceptable for pre-meeting use (specific SLA to be defined in technical design based on confirmed token quotas and model access). | BO-1 | Should Have |
| BR-903 | The system shall not retain, log, or expose sensitive prescriber or manufacturer data beyond what is necessary for query processing. | BO-3 | Must Have |
| BR-904 | AI output phrasing shall be appropriate for use in external-facing client and prescriber interactions (professional tone, no speculative or legally sensitive claims). | BO-1, BO-2 | Must Have |
| BR-905 | The system architecture shall be designed for extensibility, such that additional report groups, drug portfolios, or question types can be added without rebuilding the core agent. | BO-4 | Should Have |

## Current and Future Business Processes

### Current State — Field Agent Preparation

1. Field agent logs into Power BI via Orbit and navigates to relevant PIIQ dashboards.
2. Agent manually filters dashboards to the prescriber, drug, and geography of interest.
3. Agent reviews utilization trends, market share data, and switch report data.
4. Agent identifies which data points are most relevant for the upcoming conversation.
5. Agent manually constructs talking points, often in personal notes or memory.
6. Agent enters the prescriber meeting with self-prepared narrative, without guaranteed consistency or depth.

This cycle repeats for every prescriber interaction, with approximately 30 minutes available for preparation. Representatives managing large territories may support dozens of prescribers across multiple geographies, making consistent preparation increasingly difficult.

### Future State — AI-Assisted Field Preparation

1. Before a prescriber meeting, field agent opens the PIIQ AI application (mobile or web).
2. Agent selects a prescriber or enters a drug/therapeutic class of interest.
3. The application surfaces pre-generated AI narrative summaries answering the priority question set for that context.
4. Agent reviews the summary, asks follow-up questions as needed via natural language.
5. Agent carries the AI-generated narrative into the meeting as a structured talking guide.
6. During or after the meeting, agent can ask ad-hoc questions against the live data.

Executive and client stakeholders receive scheduled AI-generated digest summaries without requiring manual report navigation.

## Data and Reporting Requirements

| ID | Requirement |
|---|---|
| DR-001 | The AI agent shall consume PIIQ structured data including the Shipment fact table and its associated dimensions (prescriber, geography, plan, drug, time) as primary inputs. |
| DR-002 | The agent shall support comparison of a manufacturer's drugs against competitor drugs within the same ICD-10 therapeutic class. |
| DR-003 | Data inputs shall include both the star schema dimensional model and the denormalized source view layer; the agent shall be evaluated against both to determine optimal query approach. |
| DR-004 | The data dictionary constructed for the agent shall include field names, business definitions, data types, and example values for all tables in scope. |
| DR-005 | Summary generation shall use data as recent as the current PIIQ DEV environment refresh (daily refresh from 2025 onwards). |
| DR-006 | Each AI-generated summary shall be traceable to the specific data snapshot and time range used as input. |
| DR-007 | The system shall support queries filtered by one or more of: drug name, ICD-10 therapeutic class, prescriber (NPI or internal ID), geography (state), plan, and time period. |
| DR-008 | Report-to-dataset mapping documentation provided by the Optum team shall be used to ensure AI-generated answers are grounded in the correct source data for each report type. |

## Benefits and High-Level Economics

### Quantitative Benefits

- Reduction in manual pre-call preparation time per field agent per prescriber interaction
- Increased number of quality prescriber interactions achievable per representative per period
- Improved consistency of insight quality across the salesforce
- Higher PIIQ platform engagement and utilization rates (supporting retention metrics)

### Qualitative Benefits

- Elevated commercial conversation quality through better-prepared field agents
- Stronger perceived value of the PIIQ subscription for pharmaceutical manufacturer clients
- Competitive differentiation for Optum in the pharmaceutical analytics market
- Foundation for AI capability replication across other Optum analytics data products

### Risks and Constraints

| Risk | Mitigation |
|---|---|
| AI responses contain inaccurate or hallucinated metrics | Ground all responses in queried data; include data citation in generated output; validate against Power BI report data during POC |
| Fabric Data Agent unavailable in hackathon DEV environment | Build custom domain-specific agent as primary deliverable; use Fabric Data Agent only as enhancement if available |
| Field teams distrust AI-generated narratives | Include source data transparency in AI output; demonstrate accuracy alignment during demo |
| Data dictionary construction is incomplete before hackathon | Scope data dictionary to 2–3 priority report groups; use AI-assisted techniques (VS Code + Copilot) to accelerate construction |
| Token/quota limits restrict overnight agent experimentation | Confirm limits before hackathon begins; design experiment scope according to confirmed quota |
| Manufacturer data isolation not enforced in POC | Explicitly scope POC to single manufacturer context; document production security requirement separately |
| Causality answers are expected by end users but not technically achievable | Align stakeholder expectations during POC demo; present key influencing factors framing as the achievable scope |
| No labelled ground truth exists for evaluation | Define expected output format during hackathon day one; use stakeholder review as qualitative validation |

## Approval and Sign-Off

| Name | Role | Status | Date |
|------|------|--------|------|
| TODO | Business Sponsor (Pharmaceutical Manufacturer Client) | Pending | |
| TODO | PIIQ Product Owner (Optum) | Pending | |
| TODO | Optum Data Engineering Lead | Pending | |
| TODO | ISE Engagement Lead | Pending | |
