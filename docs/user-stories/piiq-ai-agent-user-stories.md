<!-- markdownlint-disable-file -->
<!-- markdown-table-prettify-ignore-start -->
# PIIQ AI Agent — User Stories

Version 1.0 | Status Draft | Owner Pinki Dutta | Team ISE + Optum PIIQ | Linked PRD: `docs/prds/piiq-ai-agent-prd.md` v0.5 | Date 2026-03-11

---

## Story Map

| Epic | Stories | Personas |
|------|---------|----------|
| EP-01 Pre-Visit Field Preparation | US-101 – US-107 | Field Reimbursement Manager |
| EP-02 Ad-Hoc Natural Language Query | US-201 – US-205 | Field Manager, Account Team |
| EP-03 Executive Insight Summaries | US-301 – US-303 | Pharmaceutical Executive / Leader |
| EP-04 Data Layer & NL2SQL Engine | US-401 – US-406 | ISE Engineer |
| EP-05 Data Dictionary & Schema | US-501 – US-504 | ISE Engineer, PIIQ Product Team |
| EP-06 Ground Truth & Evaluation | US-601 – US-604 | ISE Engineer, PIIQ Product Team |
| EP-07 POC Demo & Validation | US-701 – US-705 | All |

---

## EP-01 — Pre-Visit Field Preparation

### US-101 — Pre-Loaded Priority Question Answers

**As a** Field Reimbursement Manager,
**I want** the AI application to automatically load answers to all 6 priority questions for my drug portfolio when I open it,
**so that** I can review prescriber-specific performance insights in the 25–30 minutes I have before a visit — without manually navigating dashboards.

**Acceptance Criteria:**
- [ ] On application open, all 6 priority questions (PQ-001–PQ-006) are answered and displayed for the user's drug context
- [ ] Answers load within 30 seconds
- [ ] No manual query input is required to trigger the pre-loaded answers
- [ ] Responses are scoped to the user's authorized drug set

**Linked PRD:** G-001, FR-101, FR-201, FR-202, NFR-001, NFR-002

---

### US-102 — Drug Performance Over Time (PQ-001)

**As a** Field Reimbursement Manager,
**I want** a narrative summary showing how my drug has performed over a configurable time period,
**so that** I can clearly communicate trend direction, magnitude, and recent changes to a prescriber without manually interpreting charts.

**Acceptance Criteria:**
- [ ] Summary includes time-series trend with directional change (improved / declined / stable) and magnitude
- [ ] Covers shipments and patient counts for the selected time period
- [ ] Default analysis window is the past 6 months; can be adjusted
- [ ] Response cites the data source and time range used

**Linked PRD:** PQ-001, G-001, FR-003 (ref), FR-201, FR-703

---

### US-103 — ICD-10 Market Comparison (PQ-002)

**As a** Field Reimbursement Manager,
**I want** to see how my drug is performing relative to the ICD-10 therapeutic class market and at state level,
**so that** I can identify competitive positioning and discuss gaps or wins with prescribers using data.

**Acceptance Criteria:**
- [ ] Summary shows relative market share vs. competitor drugs in the same ICD-10 class
- [ ] Geography breakdown available at state level
- [ ] Competitor drug set is correctly identified using ICD-10 class codes
- [ ] Summary identifies over-indexing and under-indexing vs. competitors

**Linked PRD:** PQ-002, G-001, FR-203, FR-204, FR-203

---

### US-104 — Patient Segmentation by Type (PQ-003)

**As a** Field Reimbursement Manager,
**I want** shipment and patient data broken down by overall, New (N), and Returning (R) patients,
**so that** I understand whether performance trends are driven by new patient acquisition or existing patient retention.

**Acceptance Criteria:**
- [ ] Summary distinguishes New patients from Returning patients with shipment counts for each segment
- [ ] Both absolute counts and relative percentages are included where meaningful
- [ ] Covers the default 6-month analysis window
- [ ] Data is scoped to the user's authorized drug

**Linked PRD:** PQ-003, G-001, FR-201

---

### US-105 — Performance Change Explanation with Influencing Factors (PQ-004)

**As a** Field Reimbursement Manager,
**I want** an AI-generated explanation of what changed in drug performance over a selected time period, including key influencing factors,
**so that** I can answer "why did share change?" questions in prescriber conversations — without claiming false certainty.

**Acceptance Criteria:**
- [ ] Summary identifies what changed (metric, direction, magnitude) and when
- [ ] Influencing factors are presented as correlated conditions, not definitive causes
- [ ] Response uses language such as "associated with," "correlated with," or "influenced by" — never "caused by" or "resulted from"
- [ ] At least one correlated factor is surfaced where data supports it

**Linked PRD:** PQ-004, G-001, G-006, FR-006 (ref), FR-207, FR-701, NFR-009

---

### US-106 — Actionable Field Recommendations (PQ-005)

**As a** Field Reimbursement Manager,
**I want** specific, data-backed action suggestions for how to increase market share, shipments, or patient counts,
**so that** I arrive at every prescriber visit with a clear, prioritised discussion plan rather than vague talking points.

**Acceptance Criteria:**
- [ ] At least 2–3 actionable recommendations generated per prescriber/drug context
- [ ] Recommendations are expressed in plain, non-technical language appropriate for field conversations
- [ ] Each recommendation references supporting data (e.g., "share declined 3 pts in this state vs. competitor X")
- [ ] Recommendations do not assert definitive causality

**Linked PRD:** PQ-005, G-001, FR-206, FR-207, NFR-008

---

### US-107 — Under-Indexing States and Prescribers (PQ-006)

**As a** Field Reimbursement Manager,
**I want** to see which states and prescribers have high numbers of new patients starting on competitor drugs relative to my drug,
**so that** I can prioritise my outreach and visit planning to the areas with the highest conversion opportunity.

**Acceptance Criteria:**
- [ ] Output lists specific states where competitor new-patient starts exceed a threshold
- [ ] Output lists specific prescribers with disproportionate competitor new-patient volumes
- [ ] Results are ranked or otherwise prioritised by opportunity size
- [ ] Competitor identification uses ICD-10 class codes

**Linked PRD:** PQ-006, G-001, FR-203, FR-204

---

## EP-02 — Ad-Hoc Natural Language Query

### US-201 — Free-Text Query Input

**As a** Field Reimbursement Manager,
**I want** to type any question about PIIQ drug performance data in plain language and receive a data-grounded answer,
**so that** I can explore insights beyond the pre-configured 6 priority questions without technical knowledge of dashboards or SQL.

**Acceptance Criteria:**
- [ ] Agent accepts free-text NL input and returns a response for in-scope questions
- [ ] Response is grounded in underlying PIIQ data (no fabricated metrics)
- [ ] Response is returned within 45 seconds
- [ ] At least 3 ad-hoc queries outside the pre-configured set can be answered in POC demo

**Linked PRD:** G-001, FR-301, NFR-001, NFR-002

---

### US-202 — Multi-Turn Conversation Context

**As a** Field Reimbursement Manager,
**I want** to ask follow-up questions that build on my previous questions in the same session,
**so that** I can explore a topic progressively without re-stating context in every message.

**Acceptance Criteria:**
- [ ] Follow-up question correctly resolves references to prior turns (e.g., "what about in that state?" resolves the geography from the previous response)
- [ ] Session context is maintained for the duration of the user's session
- [ ] Context is not persisted or shared across sessions (privacy)

**Linked PRD:** FR-303, NFR-003

---

### US-203 — Ambiguous Query Clarification

**As a** Field Reimbursement Manager,
**I want** the system to ask me a targeted clarifying question when my query is ambiguous,
**so that** I get a precise answer rather than a guess or an incorrect response.

**Acceptance Criteria:**
- [ ] When a drug name matches multiple products, the system prompts: "Did you mean X or Y?"
- [ ] Clarification prompt is specific and actionable (not generic error messaging)
- [ ] System does not proceed with a guessed interpretation

**Linked PRD:** FR-304

---

### US-204 — Out-of-Scope Query Decline

**As a** Field Reimbursement Manager,
**I want** the system to clearly tell me when I ask about data or a drug outside my authorized scope,
**so that** I know the system is enforcing data boundaries rather than silently serving wrong data.

**Acceptance Criteria:**
- [ ] Out-of-scope queries are declined with a clear, user-friendly explanation
- [ ] System does not serve any data from outside the user's authorized drug set
- [ ] No manipulation of the query prompt can bypass drug scope enforcement

**Linked PRD:** FR-104, FR-302, NFR-010

---

### US-205 — Plain Language, Non-Causal Responses

**As an** Account Team Member,
**I want** all AI-generated summaries and answers to use plain, professional language that avoids asserting definitive causality,
**so that** I can confidently share insights with clients and prescribers without risk of overstating conclusions.

**Acceptance Criteria:**
- [ ] Responses use language like "associated with", "correlated with", "linked to" for influencing factors
- [ ] Terms "caused by", "resulted from" are not used in AI-generated responses
- [ ] Tone is professional and appropriate for external client-facing conversations
- [ ] Stakeholder review confirms language acceptability during POC demo

**Linked PRD:** FR-207, FR-701, NFR-004, NFR-009

---

## EP-03 — Executive Insight Summaries

### US-301 — Portfolio-Level Executive Summary

**As a** Pharmaceutical Executive / Leader,
**I want** to receive an AI-generated summary covering key trends, anomalies, and high-priority actions across my full drug portfolio,
**so that** I can stay informed on performance without manually navigating dashboards or waiting for field team briefings.

**Acceptance Criteria:**
- [ ] Summary covers all drugs in the client's portfolio in one response
- [ ] Includes trend direction, anomalies, and at least one high-priority recommended action
- [ ] Expressed in plain, non-technical executive language
- [ ] Demonstrable in POC with at least one portfolio context

**Linked PRD:** G-003, G-006, FR-401, FR-802

---

### US-302 — Configurable Summary Cadence

**As a** Pharmaceutical Executive / Leader,
**I want** to configure the AI executive summary to generate daily or weekly,
**so that** I receive ongoing, up-to-date intelligence on a cadence that suits my workflow without manual effort.

**Acceptance Criteria:**
- [ ] Daily and weekly cadence options are configurable
- [ ] Summary generation is triggered automatically at the configured interval
- [ ] Cadence configuration demonstrated in POC (simulated scheduling acceptable)

**Linked PRD:** G-003, FR-402

---

### US-303 — Anomaly Highlighting in Executive Summaries

**As a** Pharmaceutical Executive / Leader,
**I want** the AI summary to highlight newly detected anomalies or significant performance shifts since the last summary,
**so that** I can focus my attention on what changed rather than re-reading stable information.

**Acceptance Criteria:**
- [ ] Anomalies are flagged when performance changes exceed a threshold since the prior period
- [ ] At least one anomaly detection example is demonstrable in POC
- [ ] Anomalies are framed with data context (what changed, by how much, over what period)

**Linked PRD:** G-005, G-006, FR-403

---

## EP-04 — Data Layer & NL2SQL Engine

### US-401 — Direct Data Query (No Power BI Dependency)

**As an** ISE Engineer,
**I want** the agent to query PIIQ data directly from the star schema or Databricks delta tables,
**so that** responses are grounded in source data and the system is independent of Power BI availability.

**Acceptance Criteria:**
- [ ] All queries execute against the DEV star schema or Databricks delta tables
- [ ] No dependency on Power BI visuals or the Orbit application
- [ ] Query logs confirm data source for every response

**Linked PRD:** G-002, FR-501, NFR-006, NFR-007

---

### US-402 — Experiment 1: Agenti Multi-Agent NL2SQL (FR-510)

**As an** ISE Engineer,
**I want** Experiment 1 to implement an Agenti multi-agent pipeline that orchestrates specialised agents for NL2SQL query generation and reasoning,
**so that** we can evaluate whether multi-agent decomposition (Intent → Schema → SQL → Retrieval → Narrative → Validation) improves NL2SQL accuracy over a single-step approach.

**Acceptance Criteria:**
- [ ] Six specialised agents are implemented: Intent Agent, Schema Agent, SQL Agent, Retrieval Agent, Narrative Agent, Validation Agent
- [ ] Pipeline generates syntactically valid SQL for all 6 priority questions (PQ-001–PQ-006)
- [ ] SQL queries return correct results against the 6-month PIIQ data subset
- [ ] Experiment 1 results can be compared directly against Experiment 2 on the same questions and ground truth

**Linked PRD:** G-002, G-004, FR-510, Section 9.2

---

### US-403 — Experiment 2: H-Star NL2SQL Reasoning (FR-502)

**As an** ISE Engineer,
**I want** Experiment 2 to implement the H-Star 6-stage reasoning pipeline (Semantic Parsing → Schema Mapping → SQL Generation → Data Retrieval → Narrative Generation → Validation Gate),
**so that** we can evaluate a structured, auditable NL2SQL approach and compare it against the Agenti multi-agent approach on the same data and questions.

**Acceptance Criteria:**
- [ ] All 6 H-Star stages are implemented and traceable in query logs
- [ ] Pipeline generates syntactically valid and semantically correct SQL for all 6 PQs
- [ ] Validation Gate correctly flags responses where data is insufficient for a confident answer
- [ ] Hallucination check confirms all cited metrics exist in the retrieved data

**Linked PRD:** G-002, FR-502, Section 9.3

---

### US-404 — Star Schema vs. Denormalized Source View Evaluation

**As an** ISE Engineer,
**I want** to evaluate and compare query accuracy between querying the star schema directly and querying through denormalized Databricks source views,
**so that** we identify the optimal data layer for NL2SQL queries and document the recommendation for production.

**Acceptance Criteria:**
- [ ] NL2SQL queries executed against both layers for at least 3 priority questions
- [ ] Accuracy and completeness of results compared between the two layers
- [ ] Evaluation results documented; recommended layer identified with rationale

**Linked PRD:** G-002, FR-503

---

### US-405 — Read-Only Data Access Enforcement

**As an** ISE Engineer,
**I want** all data access in the system to be strictly read-only with credentials stored securely,
**so that** the POC meets Optum's security requirements and cannot modify production or DEV data.

**Acceptance Criteria:**
- [ ] No write, update, or delete operations are executed against any connected data store
- [ ] Credentials stored in environment variables or Azure Key Vault — no hardcoded secrets
- [ ] Code review confirms read-only access pattern throughout the codebase

**Linked PRD:** FR-504, NFR-006, NFR-007

---

### US-406 — Experiment Comparison Report

**As an** ISE Engineer,
**I want** to produce a side-by-side comparison of Experiment 1 (Agenti) and Experiment 2 (H-Star) results on the same priority questions and ground truth,
**so that** stakeholders can see objective evidence of which approach performs better for the PIIQ domain and why.

**Acceptance Criteria:**
- [ ] Both experiments run against the same 6-month data subset and ground truth question set
- [ ] Comparison covers: SQL accuracy, response grounding, response latency, and stakeholder readability
- [ ] Results documented and presentable in hackathon demo

**Linked PRD:** G-002, G-004, FR-502, FR-510, FR-805, Section 9.1

---

## EP-05 — Data Dictionary & Schema

### US-501 — AI-Assisted Data Dictionary Construction

**As an** ISE Engineer,
**I want** to build an AI-assisted data dictionary mapping PIIQ star schema fields to human-readable business definitions using VS Code and GitHub Copilot,
**so that** the NL2SQL agent has accurate schema context to translate natural language questions into correct SQL queries.

**Acceptance Criteria:**
- [ ] Dictionary covers all fact and dimension tables in the Share Report and Switch Report groups
- [ ] Each field entry includes: field name, table, data type, business definition, and example values where available
- [ ] Dictionary is stored as structured context files (JSON or YAML) in the Git repository
- [ ] NL2SQL accuracy demonstrably improves when dictionary context is included vs. excluded

**Linked PRD:** G-003, FR-601, FR-603, FR-604, FR-804

---

### US-502 — Source View Field Description Extraction

**As an** ISE Engineer,
**I want** to extract field-level descriptions from the Databricks denormalized source views and map them to star schema fields,
**so that** the data dictionary is grounded in Optum's own data documentation rather than manually authored from scratch.

**Acceptance Criteria:**
- [ ] Field descriptions extracted from denormalized source views (Databricks delta tables) for all in-scope tables
- [ ] Descriptions mapped to corresponding dimensional model fields in the star schema
- [ ] Gaps in source view descriptions are flagged for manual supplement

**Linked PRD:** G-003, FR-602

---

### US-503 — Data Dictionary as Agent Context Input

**As an** ISE Engineer,
**I want** the data dictionary to be injected as context into the NL2SQL pipeline for both experiments,
**so that** the agent can accurately map natural language terms to the correct PIIQ tables, fields, and joins.

**Acceptance Criteria:**
- [ ] Dictionary provided as structured context to both Experiment 1 (Agenti) and Experiment 2 (H-Star) pipelines
- [ ] Agent references dictionary entries during schema mapping (traceable in orchestration logs)
- [ ] A/B comparison of agent accuracy with vs. without dictionary context is documented

**Linked PRD:** G-002, G-003, FR-603

---

### US-504 — Replicable Dictionary Pattern for Other Optum Products

**As a** PIIQ Product / Data Team member,
**I want** the data dictionary construction approach to be documented as a replicable pattern,
**so that** it can be applied to other Optum analytics data products beyond PIIQ without rebuilding the process from scratch.

**Acceptance Criteria:**
- [ ] Dictionary construction process documented as a step-by-step guide
- [ ] Guide includes tooling steps (VS Code, GitHub Copilot prompts used)
- [ ] Pattern reviewed and confirmed applicable to a second Optum report group during hackathon (if time permits)

**Linked PRD:** G-004, FR-601, FR-804, NFR-011

---

## EP-06 — Ground Truth & Evaluation

### US-601 — Ground Truth Question-Answer Pairs

**As an** ISE Engineer,
**I want** labelled ground truth examples for each of the 6 priority questions, including the expected narrative answer and supporting SQL,
**so that** I can objectively measure whether the AI agent is generating accurate, data-grounded responses.

**Acceptance Criteria:**
- [ ] At least one labelled example exists for each of the 6 priority questions (PQ-001–PQ-006)
- [ ] Each example includes: natural language question, expected narrative answer, supporting SQL, and dimensional context
- [ ] Ground truth examples reviewed and approved by Optum stakeholders (Varun Krishna / Bharath SB)

**Linked PRD:** G-002, FR-704, Section 8.2

---

### US-602 — Reasoning Parameters per Ground Truth Example

**As an** ISE Engineer,
**I want** each ground truth example to include 7 structured reasoning parameters (fact tables used, dimension filters, aggregation type, temporal scope, comparison group, causal/correlational framing, reasoning depth),
**so that** I can evaluate not just whether the answer is correct but whether the agent's reasoning process is sound.

**Acceptance Criteria:**
- [ ] All 7 reasoning parameters captured for each labelled ground truth example
- [ ] Parameters align with the H-Star stage definitions and Agenti agent outputs
- [ ] Parameters enable comparison of reasoning quality between Experiment 1 and Experiment 2

**Linked PRD:** G-002, FR-704, Section 8.2

---

### US-603 — Ground Truth Evaluation Run

**As an** ISE Engineer,
**I want** to run the ground truth evaluation against both experiments (Agenti and H-Star) and report accuracy scores,
**so that** the hackathon demo includes objective evidence of AI output quality.

**Acceptance Criteria:**
- [ ] Evaluation run executed for both experiments against the same ground truth set
- [ ] Accuracy scores reported per question type and in aggregate
- [ ] Any failed or low-confidence responses are identified and noted
- [ ] Results presentable during hackathon demo (March 13)

**Linked PRD:** G-002, FR-704, FR-801, Section 8.5

---

### US-604 — Hallucination Check on All Responses

**As a** PIIQ Product / Data Team member,
**I want** every AI-generated response to be verified so that all cited metrics exist in the retrieved data,
**so that** I can trust the agent is not fabricating performance data that could mislead field agents or executives.

**Acceptance Criteria:**
- [ ] Validation Gate (H-Star Stage 6) and Validation Agent (Agenti) both verify response grounding before returning answers
- [ ] Any response citing a metric not present in the retrieved data is flagged or withheld
- [ ] 100% of priority question responses are traceable to source data in ground truth evaluation

**Linked PRD:** G-002, FR-702, NFR-001, Section 9.2, Section 9.3

---

## EP-07 — POC Demo & Validation

### US-701 — End-to-End POC Flow

**As a** Hackathon Demo Audience member,
**I want** to see a complete, live demonstration from a natural language query through to an AI-generated prescriber summary,
**so that** I can evaluate whether the PIIQ AI agent is ready for further investment.

**Acceptance Criteria:**
- [ ] Full flow demonstrated live: NL query → NL2SQL → data retrieval → AI narrative → prescriber summary
- [ ] Demonstrated for at least one complete prescriber / drug context
- [ ] No critical system failures during the live demo

**Linked PRD:** G-001, G-002, FR-801, NFR-006

---

### US-702 — Field Agent and Executive Use Cases in Demo

**As a** Hackathon Demo Audience member,
**I want** to see both the field agent pre-visit summary use case and the executive portfolio digest use case demonstrated,
**so that** I understand the breadth of value the agent can deliver to different user personas.

**Acceptance Criteria:**
- [ ] Field agent flow: prescriber-specific summary with PQ-001–PQ-006 answers demonstrated
- [ ] Executive flow: portfolio-level digest with at least one scheduled cadence simulation demonstrated
- [ ] Both flows are data-grounded and verifiable against PIIQ source data

**Linked PRD:** G-001, G-003, FR-802

---

### US-703 — All 6 Priority Questions Answered in Demo

**As an** Optum Stakeholder,
**I want** to see the AI agent answer all 6 priority questions (PQ-001–PQ-006) for a specific drug and prescriber context,
**so that** I can validate that the core POC scope has been delivered and the agent is addressing real field agent needs.

**Acceptance Criteria:**
- [ ] All 6 PQs answered demonstrably during the hackathon demo
- [ ] Answers are specific to a real drug and prescriber context in the 6-month data subset
- [ ] Answers are compared side-by-side with corresponding Power BI report data during demo

**Linked PRD:** G-001, G-002, FR-803, FR-805

---

### US-704 — Data Dictionary Construction Demonstrated

**As an** Optum Stakeholder,
**I want** to see how the AI-assisted data dictionary was constructed during the hackathon,
**so that** I understand the technique and can evaluate whether it is adoptable for other PIIQ report groups.

**Acceptance Criteria:**
- [ ] Dictionary construction technique walkthrough included in the demo
- [ ] At least the Share Report and Switch Report groups are covered
- [ ] Construction steps are documented and repeatable by an Optum engineer post-hackathon

**Linked PRD:** G-003, G-004, FR-804

---

### US-705 — AI Narrative vs. Source Data Comparison

**As an** Optum Stakeholder,
**I want** to see a side-by-side comparison of the AI-generated narrative against the underlying PIIQ data for the same question,
**so that** I can verify that the AI output is faithfully grounded in real data and not fabricating insights.

**Acceptance Criteria:**
- [ ] Side-by-side display shown for at least one priority question during demo
- [ ] AI narrative claims are traceable to specific source data values
- [ ] Any discrepancies between AI response and source data are identified and explained

**Linked PRD:** G-002, FR-805, NFR-001

---

## Story Summary

| Epic | Story Count | Must Have | Should Have |
|------|-------------|-----------|-------------|
| EP-01 Pre-Visit Field Preparation | 7 | 7 | 0 |
| EP-02 Ad-Hoc Natural Language Query | 5 | 3 | 2 |
| EP-03 Executive Insight Summaries | 3 | 2 | 1 |
| EP-04 Data Layer & NL2SQL Engine | 6 | 5 | 1 |
| EP-05 Data Dictionary & Schema | 4 | 3 | 1 |
| EP-06 Ground Truth & Evaluation | 4 | 3 | 1 |
| EP-07 POC Demo & Validation | 5 | 5 | 0 |
| **Total** | **34** | **28** | **6** |

---

## Persona → Epic Matrix

| Persona | Primary Epics |
|---------|--------------|
| Field Reimbursement Manager | EP-01, EP-02 |
| Account Team Member | EP-02 |
| Pharmaceutical Executive / Leader | EP-03 |
| PIIQ Product / Data Team (Optum) | EP-05, EP-06, EP-07 |
| ISE Engineer | EP-04, EP-05, EP-06 |
| All (hackathon demo) | EP-07 |

<!-- markdown-table-prettify-ignore-end -->
