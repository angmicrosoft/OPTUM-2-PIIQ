<!-- markdownlint-disable-file -->
<!-- markdown-table-prettify-ignore-start -->
# PIIQ AI Data Product — Product Requirements Document (PRD)

Version 1.1 | Status Draft | Owner Pinki Dutta | Team ISE × Optum PIIQ | Target Hackathon POC (March 10–13, 2026) | Lifecycle POC / Validation

## Progress Tracker

| Phase | Done | Gaps | Updated |
|-------|------|------|---------|
| Context | ✅ | None | 2026-03-11 |
| Problem & Users | ✅ | None | 2026-03-11 |
| Scope | ✅ | None | 2026-03-11 |
| Requirements | ✅ | Ground-truth response templates TBD | 2026-03-11 |
| Metrics & Risks | ✅ | Baselines TBD post-hackathon | 2026-03-11 |
| Operationalization | ✅ | Production deployment deferred | 2026-03-11 |
| Finalization | ⏳ | Stakeholder review pending | 2026-03-11 |

Unresolved Critical Questions: 0 | TBDs: 3

---

## 1. Executive Summary

### Context

Pharmacy Instant IQ (PIIQ) is an externally facing analytics product operated by Optum (a Pharmacy Benefit Manager) that provides pharmaceutical manufacturers with near real-time visibility into drug performance across the Optum pharmacy ecosystem. PIIQ surfaces prescriber-level, geography-level, and plan-level utilization data through Power BI dashboards embedded in a web application called Orbit. As a PBM, Optum has cross-manufacturer visibility into drug dispensing data — including competitor drug performance within therapeutic classes defined by ICD-10 codes.

Users include **field reimbursement managers**, **account teams**, and **pharmaceutical leadership** working for manufacturer clients. Field agents typically have approximately **30 minutes** before a prescriber visit to review data, identify relevant trends, and build conversation-ready insights — a constraint that current dashboards do not adequately address.

Prior attempts to address this challenge include evaluation of **Databricks Genie**, which produced acceptable responses for descriptive "what" questions but was unable to answer reasoning-based "why" questions or produce narrative summaries appropriate for field conversations. The **Microsoft Fabric Data Agent** was evaluated as a primary query mechanism but is **not yet approved** in the Optum environment; therefore, a **custom domain-specific agent** is the primary technical approach for the POC.

### Core Opportunity

Layer Generative AI on top of the existing PIIQ data product to transform structured analytics into clear, contextual, and role-specific narratives that better support real-world field interactions — reducing manual dashboard interpretation and enabling data-driven prescriber conversations at scale.

### Goals

| Goal ID | Statement | Type | Baseline | Target | Timeframe | Priority |
|---------|-----------|------|----------|--------|-----------|----------|
| G-001 | Enable field agents to access AI-generated, prescriber-specific performance summaries from a standalone application before and during prescriber meetings | Operational | Manual dashboard review (~30 min) | AI summary generation in seconds | POC Phase | Must Have |
| G-002 | Produce a working POC that generates AI-driven answers to a defined set of priority questions, validated against PIIQ data | Validation | 0 priority questions answered by AI | All 6 priority questions answered accurately | POC Phase | Must Have |
| G-003 | Enable AI-generated executive and client insight summaries on configurable cadences (daily/weekly) | Operational | Manual executive briefings | Automated narrative generation | POC Phase | Must Have |
| G-004 | Demonstrate a replicable, extensible AI agent engineering pattern applicable to other Optum analytics data products | Platform | No agent pattern exists | Documented, replicable pattern | POC Phase | Should Have |
| G-005 | Increase PIIQ platform adoption by reducing preparation friction for field and account team users | Business | Current adoption rate (TBD) | Measurable increase post-launch | Post-POC | Should Have |
| G-006 | Surface key influencing factors behind drug performance changes (correlation-based, not definitive causality) | Analytical | No automated factor analysis | Correlation-based influencer identification | POC Phase | Should Have |

### Objectives (Optional)

| Objective | Key Result | Priority | Owner |
|-----------|------------|----------|-------|
| Validate AI accuracy against PIIQ data | 100% of priority questions return data-grounded, accurate answers | Must Have | ISE + Optum |
| Demonstrate end-to-end field agent workflow | Working demo: query → AI summary → prescriber talking points | Must Have | ISE |
| Establish data dictionary pattern | AI-assisted dictionary covers Share Report + Switch Report schemas | Must Have | ISE + Optum |
| Evaluate multi-agent architecture | Compare single vs. multi-agent orchestration for query complexity | Should Have | ISE |

---

## 2. Problem Definition

### Current Situation

PIIQ delivers rich, high-value analytics through Power BI dashboards, but users consistently face workflow friction when translating structured dashboard data into clear, contextual talking points. Field agents must manually:

- Navigate multiple reports across different report groups (Share, Switch, Turnaround Time, etc.)
- Extract drug-specific data for their manufacturer context
- Interpret trends and identify what changed and why
- Compose their own talking points in plain, non-technical language
- Complete this entire preparation cycle in **≤30 minutes** before each prescriber visit

This process is repeated before every prescriber visit, and preparation quality is **inconsistent and dependent on individual analytical skill**.

### Problem Statement

PIIQ delivers rich, high-value analytics, but users experience significant friction when interpreting dashboards quickly or translating metrics into concrete, conversation-ready insights. Existing tooling — including previously evaluated Databricks Genie — has not been able to answer reasoning-level or insight-driven questions such as *"Why did this drug lose market share?"* or *"What should I discuss with this prescriber today?"*

The POC addresses the question: **Can Generative AI reliably convert PIIQ's structured data into accurate, trustworthy, and business-relevant insights that augment — not replace — existing dashboards?**

### Root Causes

- Power BI dashboards display aggregate metrics but do not surface hidden patterns or correlating factors within the underlying data
- No automated mechanism exists to translate data trends into prescriber-ready conversation narratives
- Prior AI tooling (Genie) handles "what" questions but lacks capability for "why" or "what should I do" questions
- Field agents support many prescribers across large territories, creating a scale problem that manual preparation cannot address
- Cross-report insights (e.g., linking market share loss to turnaround time changes) require manual correlation across separate dashboards

### Impact of Inaction

- Field agent preparation quality remains inconsistent and time-constrained
- PIIQ adoption plateaus as users hit cognitive load ceiling with dashboard complexity
- Competitive differentiation opportunity lost — static dashboards become table stakes in pharmaceutical analytics
- Manual effort spent interpreting data and preparing summaries remains high, limiting the number of prescriber visits per period
- Optum risks losing ground to competitors who ship AI-augmented analytics products

---

## 3. Users & Personas

| Persona | Goals | Pain Points | Impact |
|---------|-------|-------------|--------|
| **Field Reimbursement Manager** | Prepare prescriber-specific performance summaries in ≤30 min; deliver data-backed talking points during visits; understand competitive positioning | Manual dashboard navigation is slow; can't answer "why" questions on the fly; inconsistent preparation quality across large territories | High — Primary end user; directly benefits from AI-generated summaries |
| **Account Team Member** | Engage prescribers, practice administrators, and plan clients with current drug performance insights | Must cross-reference multiple report groups; lacks pre-built narratives for different stakeholder types | High — Uses AI summaries when engaging prescribers and client stakeholders |
| **Pharmaceutical Leadership / Executive** | Receive recurring insight summaries covering portfolio-wide trends, anomalies, and high-priority actions | Depends on field teams for manual briefing assembly; summaries arrive late or are inconsistent | High — Receives AI-generated executive insight summaries |
| **PIIQ Product Team** (Bharath SB, Varun Krishna) | Increase PIIQ adoption and differentiation; validate AI approach before committing to full product development | Prior Genie evaluation fell short on reasoning questions; Fabric Data Agent not yet approved | High — Data and product owners; provide data access and use case validation |

### Journeys (Optional)

**Field Agent Pre-Call Journey (Current State)**:
1. Agent opens PIIQ/Orbit → navigates to relevant report group (Share, Switch)
2. Filters by manufacturer, drug, prescriber, time period
3. Manually interprets charts: market share trends, patient switches, competitor performance
4. Mentally synthesizes cross-report insights (e.g., share loss + turnaround time)
5. Composes talking points from memory and notes
6. Arrives at prescriber meeting with variable preparation quality

**Field Agent Pre-Call Journey (Target State)**:
1. Agent opens PIIQ AI chatbot → system pre-loads answers to priority questions for their drug portfolio
2. Reviews AI-generated prescriber-specific summary with talking points in plain language
3. Optionally asks follow-up ad-hoc questions ("Why did Drug X lose share in State Y?")
4. Arrives at prescriber meeting with consistent, data-grounded preparation

---

## 4. Scope

### In Scope

- Standalone web-based conversational AI application (chatbot) accepting natural language queries about PIIQ drug performance data
- Pre-configured answers to a defined set of **6 priority questions** (Share Report and Switch Report focus) loaded for a specific field agent's context
- Ad-hoc natural language query support beyond pre-configured questions
- AI-generated, prescriber-specific performance summaries for field agents
- AI-generated executive/client insight summaries (daily or weekly cadence)
- Direct query against PIIQ structured data layers (star schema in Fabric and/or **Databricks delta tables**) — not dependent on Power BI visuals
- AI-assisted data dictionary construction from existing star schema and source view metadata
- Validation of AI-generated outputs against PIIQ data for accuracy
- Competitor drug comparison using ICD-10 drug classification codes
- Key influencing factor analysis for drug performance changes (correlation-based)
- Demonstration of **multi-agent or custom domain-specific agent** approaches
- **Dataset scope: past 6 months** of PIIQ data; ground truth data to be provided by Optum
- POC targets **2–3 priority report groups** (Share Report, Switch Report, and optionally Turnaround Time)

### Out of Scope (justify if empty)

- Power BI dashboard integration or embedding (standalone application confirmed acceptable by Optum stakeholders)
- Definitive root cause or causality analysis (acknowledged as technically infeasible from data alone; correlation-based analysis is in scope)
- Real-time production deployment — this initiative covers hackathon POC and validation only
- Full coverage of all PIIQ report groups; POC targets 2–3 priority report groups
- Data write operations of any kind; all data access is read-only
- Enforcement of manufacturer-level data security for POC (existing semantic model handles this in production; POC may assume a single manufacturer context)
- Modifications to PIIQ core data pipelines or pharmacy claims processing
- Building extensive UI for the standalone conversational application (UI provided by Microsoft agent framework; no custom UI development)
- Mobile-native application development
- Custom UI framework development (Streamlit, Gradio, or React) — using Microsoft agent framework built-in UI instead

### Assumptions

- Optum will provision **read-only** access to the DEV Fabric environment containing PIIQ star schema and to **Databricks delta tables** for denormalized source data
- The shipment fact table (~115M records) and associated dimensions will be accessible for the POC
- Optum will provide **labeled ground truth** examples of expected AI responses for priority questions to support output quality evaluation
- A single manufacturer context is sufficient for the POC (no multi-tenant data security enforcement required)
- GitHub Copilot access with Claude Sonnet 4.6 model (800 requests/month, 1x multiplier) will be available for development
- The 6 priority questions identified by Optum stakeholders are representative of the broader field agent question set
- **Past 6 months** of PIIQ data in the DEV environment is confirmed available and sufficient for demonstrating AI capabilities and trend analysis
- Optum has begun preparing **labeled ground truth** response examples for the 6 priority questions
- Optum's data engineering team (Bharath SB, Varun Krishna) will provide ongoing support for schema clarification and data access issues during the hackathon

### Constraints

- **Fabric Data Agent** is not yet approved in the Optum environment — custom agent approach is required
- GitHub Copilot token limits: **800 requests/user/month** with Claude Sonnet 4.6 (1x multiplier) or Claude Opus 4.5 (3x multiplier)
- Context window: **64K–128K tokens** per request
- Development environment: Optum VDI with GitHub Enterprise, Databricks notebooks, Fabric read access, Databricks delta table access
- No custom UI development required — Microsoft agent framework provides built-in conversational UI
- Hackathon timeframe: **March 10–13, 2026** (~4 days of active development)
- All code to be authored in Optum's GitHub Enterprise repository

---

## 5. Product Overview

### Value Proposition

PIIQ AI transforms static pharmaceutical analytics dashboards into an intelligent, conversational data product that enables field agents to prepare for prescriber visits in seconds instead of minutes — delivering data-grounded, prescriber-specific narrative summaries and actionable recommendations directly from the underlying PIIQ data layers. For pharmaceutical leadership, it provides automated executive insight summaries that eliminate manual dashboard interpretation.

### Differentiators (Optional)

- **Correlation-based influencer analysis**: Goes beyond "what happened" to surface "what factors influenced it" — a capability that Databricks Genie could not deliver
- **Pre-configured + ad-hoc query model**: Combines pre-loaded priority question answers with flexible natural language querying in a single interface
- **Cross-report insight synthesis**: Links data across multiple fact tables (shipment, switch, turnaround time) to provide holistic performance narratives
- **PBM data advantage**: Leverages Optum's unique cross-manufacturer visibility to enable competitive drug comparison within ICD-10 therapeutic classes

### UX / UI (Conditional)

- **Application type**: Standalone conversational AI chatbot, independent of Power BI
- **Primary interaction model**: Pre-loaded answers to priority questions displayed on open + ad-hoc natural language query input
- **UI approach**: No custom UI framework will be built explicitly; the **Microsoft agent framework** provides a built-in conversational interface that will be used for the POC
- **Mobile**: Agent framework UI expected to be web-accessible; native mobile app out of scope
- **UX Status**: POC-quality — agent framework default UI, not production-polished

---

## 6. Functional Requirements

### Priority Questions (Optum Stakeholder-Defined)

These 6 priority questions form the core requirement set for the POC. The AI agent must generate accurate, data-grounded answers to each:

| PQ ID | Priority Question | Report Group | Data Dimensions |
|-------|-------------------|--------------|-----------------|
| PQ-001 | How has my drug performed over a time period? | Share Report | Drug, Time Period, Shipments, Patients |
| PQ-002 | How has my drug performed in isolation and versus relevant (ICD-10) market/state? | Share Report | Drug, ICD-10 Class, State/Geography, Competitor Drugs |
| PQ-003 | What is the performance in terms of shipments, overall / New (N) / Returning (R) patients? | Share Report | Shipments, Patient Type (New/Returning), Drug |
| PQ-004 | What has changed over a time period to explain the above (if any)? | Share + Switch | Time Period, Performance Deltas, Influencing Factors |
| PQ-005 | What actions should I take to increase market share / shipments / patients? | Share + Switch | Actionable Recommendations, Competitive Positioning |
| PQ-006 | Which are the under-indexing states / prescribers with high number of new patients starting on competitor drugs? | Share Report | State, Prescriber, New Patient Starts, Competitor Drugs |

### Functional Requirements Table

| FR ID | Title | Description | Goals | Personas | Priority | Acceptance | Notes |
|-------|-------|-------------|-------|----------|----------|------------|-------|
| FR-001 | Standalone Chatbot Application | The system shall be delivered as a standalone web-based conversational AI application (chatbot), independent of Power BI dashboard access | G-001, G-002 | All | Must Have | Application loads independently; accepts NL queries; returns formatted responses | — |
| FR-002 | Pre-Configured Priority Question Answers | The system shall pre-load AI-generated answers to 6 defined priority questions (PQ-001 through PQ-006) for a field agent's drug portfolio on application open | G-001, G-002 | Field Agent | Must Have | All 6 PQ answers rendered on app open; answers validated against PIIQ data | Dataset: past 6 months |
| FR-003 | Drug Performance Over Time | The system shall generate narrative summaries of drug performance over a configurable time period, covering shipments, patient counts, and market share trends | G-001, G-002 | Field Agent, Executive | Must Have | Summary includes time-series trend, directional change, and magnitude | Maps to PQ-001 |
| FR-004 | Competitive Market Comparison | The system shall compare drug performance against the relevant competitor market using ICD-10 therapeutic class codes, at drug, state, and prescriber levels | G-001, G-002 | Field Agent | Must Have | Comparison shows relative market share; identifies over/under-indexing vs. competitors | Maps to PQ-002 |
| FR-005 | Patient Segmentation Analysis | The system shall break down performance by patient type: overall patients, new patients (N), and returning patients (R), with shipment volume for each | G-001, G-002 | Field Agent | Must Have | Summary distinguishes N vs. R patients with shipment counts per segment | Maps to PQ-003 |
| FR-006 | Performance Change Explanation | The system shall explain what changed over a time period and identify key influencing factors (correlation-based, not causal) driving performance shifts | G-001, G-006 | Field Agent, Executive | Must Have | Explanation cites specific data dimensions (time, geography, drug, plan); avoids causal language | Maps to PQ-004 |
| FR-007 | Actionable Recommendations | The system shall generate suggested actions for field agents to increase market share, shipments, or patients, expressed in plain non-technical language | G-001 | Field Agent | Must Have | Recommendations are specific, data-grounded, and framed as discussion themes for prescriber visits | Maps to PQ-005 |
| FR-008 | Under-Indexing Identification | The system shall identify states and prescribers where competitor drugs have high new patient starts relative to the user's drug, flagging under-indexing opportunities | G-001, G-002 | Field Agent | Must Have | Output lists specific states/prescribers with competitor new-patient-start volumes | Maps to PQ-006 |
| FR-009 | Ad-Hoc Natural Language Query | The system shall accept ad-hoc natural language questions beyond the pre-configured set and return data-grounded answers | G-001 | Field Agent | Must Have | System returns valid response or acknowledges inability to answer; no hallucinated data | — |
| FR-010 | Drug Scope Authorization | The system shall scope all responses to a user's authorized drug set, surfacing only drugs and data the user is permitted to view | G-001 | All | Must Have | Queries outside authorized scope are declined with clear messaging | POC may use single manufacturer context |
| FR-011 | Multi-Turn Conversation | The system shall support follow-up questions within a conversation session, maintaining context across multiple turns | G-001 | Field Agent | Should Have | Follow-up questions resolve correctly using session context | — |
| FR-012 | Ambiguity Clarification | The system shall prompt for clarification when a natural language query is ambiguous (e.g., drug name matches multiple products) | G-001 | Field Agent | Should Have | System asks targeted clarification question instead of guessing | — |
| FR-013 | Executive Insight Summaries | The system shall generate AI-driven executive summaries aggregating key trends, anomalies, and high-priority actions across a client's full drug portfolio | G-003 | Executive | Must Have | Summary covers portfolio-wide view; highlights anomalies and performance shifts | — |
| FR-014 | Configurable Summary Cadence | Executive summaries shall be configurable to generate on a daily or weekly cadence | G-003 | Executive | Must Have | Cadence is selectable; summaries refresh on schedule | — |
| FR-015 | Anomaly Highlighting | Executive summaries shall highlight newly detected anomalies or significant performance shifts since the prior summary period | G-003, G-006 | Executive | Should Have | Delta-based detection of changes exceeding configurable thresholds | — |
| FR-016 | Extensible Question Framework | The system shall support addition of new pre-configured question types without requiring architectural changes to the core agent | G-004 | PIIQ Product Team | Should Have | New question type added via configuration, not code changes | — |
| FR-017 | AI-Assisted Data Dictionary | The system shall construct an AI-assisted data dictionary mapping star schema field names to human-readable business definitions, used as context input for query generation | G-002, G-004 | PIIQ Product Team | Must Have | Dictionary covers Share Report + Switch Report schemas; field descriptions extracted from denormalized source views | — |
| FR-018 | Single-to-Multi-Agent Architecture | The system shall begin with a **single custom agent** handling end-to-end query processing, then decompose into a **multi-agent framework** where demonstrably beneficial for task specialization (data retrieval, analysis, narrative generation) | G-002, G-004 | PIIQ Product Team | Must Have | Phase 1: Single agent answers all 6 PQs; Phase 2: Multi-agent decomposition where complexity warrants it | Primary approach given Fabric Data Agent unavailability; progressive architecture |
| FR-019 | Dataset: Past 6 Months | All queries and summaries shall operate against the **past 6 months** of PIIQ data as the default analysis window | G-002 | All | Must Have | Time filter defaults to 6-month rolling window; consistent across all PQ answers | Ground data provided by Optum |
| FR-020 | Ground Truth Validation | Where labeled ground truth examples are provided by Optum, the system shall use them to evaluate and tune AI output quality | G-002 | PIIQ Product Team | Should Have | Quality comparison report generated between AI output and ground truth | — |

### Feature Hierarchy (Optional)

```plain
PIIQ AI Data Product
├── Conversational AI Chatbot (Standalone Web App)
│   ├── Pre-Configured Priority Questions (PQ-001 → PQ-006)
│   │   ├── Drug Performance Over Time (FR-003)
│   │   ├── Competitive Market Comparison (FR-004)
│   │   ├── Patient Segmentation Analysis (FR-005)
│   │   ├── Performance Change Explanation (FR-006)
│   │   ├── Actionable Recommendations (FR-007)
│   │   └── Under-Indexing Identification (FR-008)
│   ├── Ad-Hoc Natural Language Query (FR-009)
│   ├── Multi-Turn Conversation (FR-011)
│   └── Ambiguity Clarification (FR-012)
├── Executive Insight Summaries
│   ├── Portfolio-Wide Trend Summary (FR-013)
│   ├── Configurable Cadence (FR-014)
│   └── Anomaly Highlighting (FR-015)
├── Multi-Agent / Custom Agent Framework (FR-018)
│   ├── Data Retrieval Agent (query star schema / denormalized views)
│   ├── Analysis Agent (trend analysis, correlation, influencer identification)
│   ├── Narrative Agent (plain-language summary generation)
│   └── Orchestrator (routes queries, manages agent coordination)
├── Data Layer
│   ├── Star Schema Access (12 fact tables + dimensions in Fabric)
│   ├── Databricks Delta Tables (denormalized source data)
│   ├── AI-Assisted Data Dictionary (FR-017)
│   └── Dataset Window: Past 6 Months (FR-019)
└── Authorization & Scoping
    └── Drug Scope Authorization (FR-010)
```

---

## 7. Non-Functional Requirements

| NFR ID | Category | Requirement | Metric/Target | Priority | Validation | Notes |
|--------|----------|-------------|---------------|----------|------------|-------|
| NFR-001 | Performance | Pre-configured priority question answers shall load within an acceptable response time on application open | < 30 seconds for all 6 PQ answers | Must Have | Load test with 6 PQ queries against DEV dataset | Acceptable for POC; production target TBD |
| NFR-002 | Performance | Ad-hoc natural language queries shall return responses within an acceptable response time | < 45 seconds per query | Should Have | End-to-end latency measurement | Depends on query complexity and data volume |
| NFR-003 | Accuracy | AI-generated answers shall be grounded in underlying PIIQ data and shall not fabricate trends, metrics, or events not supported by the data | 0 hallucinated facts per validated query set | Must Have | Comparison of AI output against PIIQ data / Power BI reports | Critical trust requirement |
| NFR-004 | Accuracy | Responses involving performance analysis shall reference specific data dimensions (time, geography, prescriber, plan, drug) where relevant | All quantitative claims traceable to source dimensions | Must Have | Manual review against source data | — |
| NFR-005 | Scalability | The agent architecture shall support adding new report groups and question types without core redesign | New report group integrable via configuration + data dictionary update | Should Have | Add one new report group during validation | Extensibility demonstration |
| NFR-006 | Security | All data access shall be read-only; the system shall not write, modify, or delete any data | Zero write operations to any connected data store | Must Have | Code review + runtime audit | — |
| NFR-007 | Security | Data access shall be provisioned to the DEV environment only for the POC phase | No production data access | Must Have | Access review | — |
| NFR-008 | Usability | AI-generated summaries shall use plain, non-technical language appropriate for field agent conversations with prescribers | Stakeholder readability assessment: positive review from Optum team | Must Have | Stakeholder review at hackathon demo | — |
| NFR-009 | Usability | Correlation-based influencing factors shall avoid implying definitive causality | No causal language ("caused by", "resulted from") in factor descriptions | Must Have | Language review of AI outputs | Use "associated with", "correlated with", "influenced by" |
| NFR-010 | Reliability | The system shall gracefully handle queries it cannot answer, providing clear messaging rather than incorrect responses | System declines or caveats uncertain answers 100% of the time | Must Have | Test with out-of-scope and ambiguous queries | — |
| NFR-011 | Maintainability | The data dictionary shall be designed as a replicable pattern applicable to other Optum data products | Documented construction process; runnable for new schemas | Should Have | Apply pattern to one additional report group | — |
| NFR-012 | Observability | The system shall log queries, agent responses, and data retrieval events for debugging and quality evaluation | Query logs accessible for post-hackathon review | Should Have | Log review | — |
| NFR-013 | Constraint | Token budget per user: 800 requests/month (Claude Sonnet 4.6, 1x multiplier) or ~267 requests/month (Claude Opus 4.5, 3x multiplier) | System design stays within token budget for 9 users across hackathon | Must Have | Token usage tracking | Prefer Sonnet 4.6 for budget efficiency |

---

## 8. Data & Analytics (Conditional)

### Inputs

- **Primary data source**: PIIQ star schema in Microsoft Fabric DEV environment
  - **12 fact tables** (Shipment being the key table for Share and Switch reports; ~115M records)
  - Associated dimension tables (Drug, Prescriber, Geography/State, Time Period, Plan, ICD-10 Classification, Manufacturer, Patient Type)
- **Secondary data source**: **Databricks delta tables** containing denormalized source data (upstream of star schema); contain field-level descriptions useful for data dictionary construction
- **Dataset window**: Past 6 months of PIIQ data (refreshed daily in DEV)
- **Ground truth data**: Labeled examples provided by Optum for evaluating AI output quality
- **Schema metadata**: Star schema ERD, report-to-dataset mapping, semantic model screenshots

### Outputs / Events

- AI-generated prescriber-specific narrative summaries (pre-configured PQ answers)
- Ad-hoc query responses with data-grounded insights
- Executive insight summaries (daily/weekly cadence)
- Correlation-based influencing factor analysis
- AI-assisted data dictionary artifact

### Instrumentation Plan

| Event | Trigger | Payload | Purpose | Owner |
|-------|---------|---------|---------|-------|
| PQ Answer Generated | App open / PQ refresh | PQ ID, drug context, response text, data sources queried, latency | Quality evaluation, accuracy tracking | ISE |
| Ad-Hoc Query Submitted | User submits NL query | Query text, user context, parsed intent | Query pattern analysis, coverage assessment | ISE |
| Ad-Hoc Response Generated | Agent completes response | Response text, data sources queried, confidence indicators, latency | Accuracy validation, performance monitoring | ISE |
| Agent Orchestration Trace | Per-agent invocation | Agent type, input, output, token usage, duration | Architecture debugging, token budget tracking | ISE |
| Ground Truth Comparison | Post-response (when GT available) | AI response, ground truth, similarity score | Output quality measurement | ISE + Optum |

### Metrics & Success Criteria

| Metric | Type | Baseline | Target | Window | Source |
|--------|------|----------|--------|--------|--------|
| Priority question answer accuracy | Quality | 0 | All 6 PQs answered accurately and validated against PIIQ data | POC Demo | Manual validation vs. Power BI reports |
| Field agent pre-call preparation time | Efficiency | ~30 min (manual) | Measurable reduction demonstrated | Post-POC | User feedback |
| Stakeholder confidence in AI narrative quality | Trust | No AI narratives exist | Positive stakeholder review at hackathon demo | POC Demo | Stakeholder assessment |
| Priority question coverage by AI agent | Coverage | 0% | 100% of 6 PQs answerable | POC Demo | Functional testing |
| Data dictionary completeness | Completeness | 0 | Share Report + Switch Report schemas fully documented | POC Demo | Dictionary artifact review |
| Token budget utilization | Operational | 0 | Within 800 requests/user/month across 9 users during hackathon | Hackathon period | Token usage logs |

---

## 9. Dependencies

| Dependency | Type | Criticality | Owner | Risk | Mitigation |
|------------|------|-------------|-------|------|------------|
| Fabric DEV environment read access | Infrastructure | Critical | Optum Data Engineering (Bharath SB, Varun Krishna) | Access provisioning delays | Early access request; fallback to exported sample data |
| Star schema + dimension table access | Data | Critical | Optum Data Engineering | Schema documentation gaps | AI-assisted data dictionary construction; iterative schema exploration |
| Denormalized source view access | Data | High | Optum Data Engineering | Data resides in Databricks delta tables | Access Databricks delta tables for denormalized source data |
| Ground truth labeled examples | Data | High | Optum Product Team | May not exist for all PQs; first-time summary generation | Validate against Power BI report outputs as proxy ground truth |
| GitHub Enterprise access + repository | Infrastructure | Critical | Optum IT | Account provisioning timeline | Request early; all code authored in Optum GitHub Enterprise |
| GitHub Copilot with Claude models | Development Tooling | High | Optum IT | 800 request/month limit may constrain intensive development | Prefer Sonnet 4.6 (1x) over Opus (3x); monitor token usage |
| Azure Foundry / LLM API access | Infrastructure | Critical | Optum AI Platform | Model endpoint configuration | Confirm endpoint URLs and auth mechanisms before hackathon |
| Report-to-dataset mapping document | Documentation | High | Optum (Bharath SB) | Mapping completeness | Shared during discovery; gaps filled via stakeholder Q&A |
| Semantic model screenshots | Documentation | Medium | Optum (Bharath SB) | Visual-only, may lack field-level detail | Supplement with denormalized source view descriptions |
| Optum VDI environment | Infrastructure | Critical | Optum IT | VDI setup and configuration | All team members have VDI access confirmed before hackathon |
| Past 6 months of PIIQ data availability | Data | Critical | Optum Data Engineering | Confirmed available in DEV | Validate as sanity check on day 1 |

---

## 10. Risks & Mitigations

| Risk ID | Description | Severity | Likelihood | Mitigation | Owner | Status |
|---------|-------------|----------|------------|------------|-------|--------|
| R-001 | Fabric Data Agent not approved in Optum environment, eliminating the low-friction query approach | High | Confirmed | Build custom domain-specific agent (multi-agent framework); this is now the primary approach | ISE | Mitigated |
| R-002 | AI-generated answers hallucinate data not present in PIIQ, eroding trust | Critical | Medium | Ground all responses in data dictionary context; implement source-citation in responses; validate against Power BI reports | ISE | Open |
| R-003 | Star schema complexity (12 fact tables + dimensions) exceeds context window limits | High | Medium | Focus on 2–3 report groups (Share, Switch); use data dictionary to provide concise schema context; evaluate star schema vs. denormalized views | ISE | Open |
| R-004 | Ground truth labeled examples not available, preventing quality validation | Medium | Low | Optum has confirmed preparation of labeled ground truth examples is underway; Power BI report outputs available as supplementary proxy | ISE + Optum | Mitigated |
| R-005 | Token budget exhaustion during hackathon (800 requests/user/month × 9 users) | Medium | Low | Use Sonnet 4.6 (1x multiplier) as default; monitor usage; rotate users if approaching limits | ISE + Optum | Open |
| R-006 | Causality expectations exceed what correlation-based analysis can deliver | Medium | High | Set clear stakeholder expectations: system identifies influencing factors (correlation), not root causes. Use language that avoids causal framing | ISE + Optum | Open |
| R-007 | No UI developers on Optum team; chatbot interface quality may be limited | Low | Low | No custom UI development needed; Microsoft agent framework provides built-in conversational UI for the POC | ISE + Optum | Mitigated |
| R-008 | DEV environment data freshness or coverage may not match production | Medium | Low | Optum confirmed full 6-month data coverage in DEV environment; validate on hackathon day 1 as a sanity check | ISE + Optum | Mitigated |
| R-009 | Multi-agent orchestration complexity impairs hackathon timeline | High | Low | Confirmed approach: start with single custom agent → decompose into multi-agent only where demonstrably beneficial; time-boxed architecture decisions | ISE | Mitigated |
| R-010 | Cross-report correlation insights require joining multiple fact tables, increasing query complexity | Medium | High | Pre-compute key joins in data dictionary context; limit cross-report analysis to Share + Switch for POC | ISE | Open |

---

## 11. Privacy, Security & Compliance

### Data Classification

PIIQ data contains pharmaceutical manufacturing performance data, prescriber identifiers, and drug dispensing information. For the POC:

- Data is accessed in **DEV environment only** — no production data
- All access is **read-only**
- No Protected Health Information (PHI) is directly exposed in the star schema used for the POC
- Manufacturer-level data security is enforced in production by the semantic model; POC may assume a single manufacturer context

### PII Handling

- **Prescriber identifiers** (names, NPIs) may be present in dimension tables; AI-generated summaries should reference prescribers by identifier only as needed for field agent context
- No patient-level PII is surfaced in AI-generated summaries
- All data remains within the Optum environment (VDI, Fabric DEV, GitHub Enterprise)

### Threat Considerations

- **Prompt injection**: User NL queries could attempt to extract unauthorized data or manipulate agent behavior → Input sanitization and drug scope authorization (FR-010)
- **Data leakage across manufacturers**: Agent must not surface competitor data outside attestation agreement scope → POC assumes single manufacturer context; production requires semantic model enforcement
- **Token exhaustion**: Malicious or inadvertent excessive querying → Token budget monitoring and rate limiting

### Regulatory / Compliance (Conditional)

| Regulation | Applicability | Action | Owner | Status |
|------------|---------------|--------|-------|--------|
| HIPAA | Potentially applicable (pharmacy data) | Confirm DEV data does not contain PHI; all access within Optum secured environment | Optum Compliance | TBD |
| Manufacturer attestation agreements | Applicable (competitor data access) | POC assumes single manufacturer context; production must enforce attestation-based access control | Optum Product | Deferred to post-POC |

---

## 12. Operational Considerations

| Aspect | Requirement | Notes |
|--------|-------------|-------|
| Deployment | POC deployed within Optum VDI/Fabric DEV environment; no external hosting | All artifacts remain within Optum security boundary |
| Rollback | POC is standalone; no integration with production PIIQ — no rollback needed | — |
| Monitoring | Query logs + agent orchestration traces for debugging during hackathon | Post-hackathon: review logs for accuracy assessment |
| Alerting | Token budget usage alerts if approaching 800 request/user/month limit | Manual monitoring during hackathon |
| Support | ISE + Optum Data Engineering available during hackathon for data access and schema questions | Bharath SB and Varun Krishna as primary Optum contacts |
| Capacity Planning | Star schema queries against ~115M record shipment table; query performance depends on Fabric DEV capacity | Monitor query latency; optimize with filters (6-month window, single manufacturer) |

---

## 13. Rollout & Launch Plan

### Phases / Milestones

| Phase | Date | Gate Criteria | Owner |
|-------|------|--------------|-------|
| Discovery & Access Setup | March 3–9, 2026 | Schema shared; DEV access provisioned; priority questions defined; team onboarded to VDI | Optum + ISE |
| Hackathon Execution | March 10–13, 2026 | Working demo: NL query → AI summary for all 6 PQs; data dictionary artifact; accuracy validation report | ISE + Optum |
| Hackathon Demo & Validation | March 13, 2026 | Stakeholder review by ISE team and Optum customer participants; AI outputs compared against Power BI reports; decision on next phase | ISE + Optum |
| Post-POC Assessment | TBD | Go/no-go decision on productionization; scope expansion roadmap; architecture documentation | Optum Product |

### Feature Flags (Conditional)

| Flag | Purpose | Default | Sunset Criteria |
|------|---------|---------|-----------------|
| `enable_multi_agent` | Toggle between single-agent and multi-agent orchestration | OFF (start single) | Switch ON when multi-agent decomposition is validated during hackathon |
| `enable_correlation_analysis` | Enable/disable influencing factor analysis in responses | ON | Validated during hackathon |
| `enable_executive_summaries` | Enable/disable cadenced executive summary generation | ON | Demonstrated during hackathon |

### Communication Plan (Optional)

- **Pre-hackathon**: Technical readiness confirmation with Optum + ISE teams
- **During hackathon**: Daily stand-ups; Optum Teams channel for real-time coordination
- **Post-hackathon**: Demo presentation on March 13 at hackathon project sharing session for ISE team and Optum customer participants; comparison of AI narratives vs. Power BI data evidence

---

## 14. Open Questions

| Q ID | Question | Owner | Deadline | Status |
|------|----------|-------|---------|--------|
| OQ-001 | ~~Will Optum provide labeled ground truth response examples for the 6 priority questions?~~ | Optum (Bharath SB / Varun Krishna) | Before hackathon | Closed — Preparation confirmed underway |
| OQ-002 | ~~What are the exact hackathon dates and available working hours?~~ | ISE (Pinki Dutta) | — | Closed — March 10–13, 2026 |
| OQ-003 | ~~Is the denormalized source view accessible from the same Fabric workspace, or does it require separate access provisioning?~~ | Optum Data Engineering | — | Closed — Databricks delta tables to be used for denormalized source data |
| OQ-004 | Are there additional priority questions beyond the 6 identified for Share and Switch reports that should be included for the POC? | Optum Stakeholders | Before hackathon | Closed — 6 PQs confirmed |
| OQ-005 | ~~What is the preferred UI framework for the chatbot — Python-based (Streamlit/Gradio) or React?~~ | ISE + Optum | — | Closed — No custom UI; Microsoft agent framework built-in UI |
| OQ-006 | ~~Does the DEV environment data cover a full 6-month window, or is coverage partial?~~ | Optum Data Engineering | — | Closed — Full 6-month coverage confirmed |

---

## 15. Changelog

| Version | Date | Author | Summary | Type |
|---------|------|--------|---------|------|
| 1.0 | 2026-03-11 | PRD Builder (AI-assisted) | Initial PRD created from BRD v2.0, original product file, 4 meeting transcripts, and Optum stakeholder priority questions. Incorporated multi-agent/custom agent approach, 6-month dataset scope, and ground truth data requirements. | Creation |
| 1.1 | 2026-03-11 | PRD Builder (AI-assisted) | Updated hackathon dates to March 10–13, 2026. Added demo audience: ISE team + Optum customer participants. Closed OQ-002. | Update |
| 1.2 | 2026-03-11 | PRD Builder (AI-assisted) | Confirmed progressive architecture: single custom agent first → multi-agent decomposition. Confirmed 6-month DEV data coverage. Confirmed ground truth preparation underway. Closed OQ-001, OQ-006. Mitigated R-004, R-008, R-009. | Update |
| 1.3 | 2026-03-11 | PRD Builder (AI-assisted) | Databricks delta tables confirmed as denormalized source data layer. No custom UI — Microsoft agent framework built-in UI. Closed OQ-003, OQ-005. Mitigated R-007. All open questions now resolved. | Update |

---

## 16. References & Provenance

| Ref ID | Type | Source | Summary | Conflict Resolution |
|--------|------|--------|---------|---------------------|
| REF-001 | Product Overview | originalproductfile_Optum.md | PIIQ overview, use cases, problem statement, expected outcomes, team roster | Baseline context; superseded by BRD where detail differs |
| REF-002 | Business Requirements Document | PIIQ productBRD.md (v2.0, March 10, 2026) | Comprehensive BRD with 9 requirement groups (BR-100–BR-900), business objectives, success metrics, stakeholder matrix | Primary requirements source |
| REF-003 | Meeting Transcript | transcriptOptum_3Mar.md | Star schema discussion (12 fact tables), priority questions document request, ground truth need, causality vs. correlation framing | Discovery context |
| REF-004 | Meeting Transcript | Optum 2_ Pharmacytranscript5march.md | Standalone app confirmation, PIIQ in Your Pocket, share report priority questions walkthrough, ICD-10 classification, denormalized vs. dimensional model options | Requirements clarification |
| REF-005 | Meeting Transcript | Optum 2 PIIQ discussiontrannscript_6Mar.md | Fabric Data Agent unavailable (confirmed), custom agent as primary approach, two-prong architecture strategy, token/quota constraints, GitHub Copilot model access | Architecture decision; constraint identification |
| REF-006 | Meeting Transcript | Optum 2 PIIQ discussion for the hackathon9Martranscript.md | Claude Sonnet 4.6 model selection (1x multiplier), 800 requests/month budget, UI requirement confirmed (lightweight chatbot), Figma/React approach | Constraint confirmation |
| REF-007 | Stakeholder Input | Priority questions (user attachment) | 6 priority questions from Optum stakeholders: drug performance, market comparison, patient segmentation, change explanation, actionable recommendations, under-indexing analysis | Core functional requirements driver |

### Citation Usage

- Business objectives and requirement IDs (BO-x, BR-x) referenced from REF-002
- Technical constraints (token limits, model selection) from REF-005 and REF-006
- Priority questions mapped to functional requirements from REF-007
- Architecture decision (custom agent over Fabric Data Agent) from REF-005 and REF-006
- Dataset scope (past 6 months) and ground truth requirements from user instruction

---

## 17. Appendices (Optional)

### Glossary

| Term | Definition |
|------|-----------|
| PIIQ | Pharmacy Instant IQ — Optum's externally facing pharmaceutical analytics product |
| PBM | Pharmacy Benefit Manager — Optum's role in the pharmaceutical supply chain, providing cross-manufacturer drug dispensing visibility |
| ICD-10 | International Classification of Diseases, 10th Revision — used to classify drug therapeutic classes and enable competitive drug comparison |
| Star Schema | Dimensional data model with 12 fact tables and associated dimension tables used by PIIQ |
| Fact Table | Central data tables in the star schema (e.g., Shipment) containing transactional/event data |
| Dimension Table | Reference data tables (Drug, Prescriber, Geography, Time, etc.) linked to fact tables |
| Denormalized Source Views | Upstream data layer from which the star schema is built; resides in **Databricks delta tables**; contains field-level descriptions |
| Field Agent | Pharmaceutical manufacturer employee who visits prescribers to discuss drug performance and positioning |
| Prescriber | Physician or healthcare provider who prescribes drugs; subject of field agent visits |
| Orbit | Web application that embeds PIIQ Power BI dashboards |
| Genie | Databricks AI assistant; previously evaluated by Optum; handles "what" questions but not "why" |
| Fabric Data Agent | Microsoft Fabric's AI agent capability for data querying; not yet approved in Optum environment |
| NPI | National Provider Identifier — unique identifier for prescribers |
| Attestation Agreement | Manufacturer agreement defining which competitor drug data they are permitted to access |
| N / R Patients | New patients (first-time users of a drug) and Returning patients (repeat users) |
| Share Report | PIIQ report group showing drug market share, shipments, and patient counts vs. competitors |
| Switch Report | PIIQ report group showing patient gain/loss between drugs (switching behavior) |
| Ground Truth | Labeled data examples of expected correct AI responses, provided by Optum for quality evaluation |

### Additional Notes

**Technical Approach — Multi-Agent / Custom Agent Framework**:

The POC follows a **progressive architecture strategy**: begin with a **single custom agent** and evolve to a **multi-agent framework** where complexity warrants it.

**Phase 1 — Single Custom Agent** (Hackathon Days 1–2):
- Single agent handles end-to-end: NL query parsing → SQL generation → data retrieval → analysis → narrative generation
- Validates core capability against all 6 priority questions
- Establishes baseline accuracy and response quality

**Phase 2 — Multi-Agent Decomposition** (Hackathon Days 3–4, where beneficial):
- Decompose into specialized agents only where the single agent hits quality or complexity limits:
  1. **Data Retrieval Agent**: Translates natural language queries into SQL/KQL against the PIIQ star schema or denormalized views; manages data dictionary context
  2. **Analysis Agent**: Performs trend analysis, correlation identification, and influencing factor extraction from retrieved data; operates on the 6-month dataset window
  3. **Narrative Agent**: Converts analytical outputs into plain-language, prescriber-ready summaries with actionable recommendations; manages causal language guardrails
  4. **Orchestrator**: Routes incoming queries, coordinates agent execution, manages multi-turn conversation context, and enforces drug scope authorization

This progressive approach minimizes risk of over-engineering during the hackathon while preserving the option to demonstrate multi-agent orchestration for complex cross-report queries. The chosen pattern should be documented as a replicable template for other Optum data products (G-004).

Generated 2026-03-11T01:38:00Z by PRD Builder (mode: comprehensive)
<!-- markdown-table-prettify-ignore-end -->
