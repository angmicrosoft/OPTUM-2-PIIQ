<!-- markdownlint-disable-file -->
<!-- markdown-table-prettify-ignore-start -->
# PIIQ AI Agent — Product Requirements Document (PRD)
Version 0.2 | Status Draft | Owner ISE Engagement Team | Team ISE + Optum PIIQ | Target Hackathon POC (March 2026) | Lifecycle Discovery

## Progress Tracker

| Phase                | Done                                          | Gaps                                         | Updated    |
|----------------------|-----------------------------------------------|----------------------------------------------|------------|
| Context              | ✅ Background, drivers, objectives             | —                                            | 2026-03-11 |
| Problem & Users      | ✅ Personas, journeys, pain points             | Quantified baseline prep time (TBD)          | 2026-03-11 |
| Scope                | ✅ In scope / out of scope defined             | —                                            | 2026-03-11 |
| Requirements         | ✅ Functional and non-functional requirements  | SLA target pending token quota confirmation  | 2026-03-11 |
| Metrics & Risks      | ✅ Success metrics, risks, mitigations         | Ground truth labelling status (TBD)          | 2026-03-11 |
| Operationalization   | ✅ Data prep, architecture, deployment         | —                                            | 2026-03-11 |
| Finalization         | ❌ Pending stakeholder review and approval     | Approval sign-off names, SLA target          | 2026-03-11 |

Unresolved Critical Questions: 4 | TBDs: 3

## 1. Executive Summary

### Context

Pharmacy Instant IQ (PIIQ) is Optum's externally facing pharmaceutical analytics product that provides manufacturers with near real-time visibility into drug performance across the Optum pharmacy ecosystem. PIIQ surfaces prescriber-level, geography-level, and plan-level utilization data through Power BI dashboards embedded in a web application called Orbit.

Field reimbursement managers have approximately **30 minutes** before each prescriber visit to review data and create conversation-ready talking points — a constraint that current dashboards do not address. Prior automation attempts including Databricks Genie produced acceptable descriptive answers but failed to handle reasoning-level questions.

### Core Opportunity

Build a conversational AI agent that answers natural language questions about PIIQ drug performance data with grounded, narrative-quality responses — enabling field agents, account teams, and pharmaceutical leadership to act on data faster and with greater confidence.

The solution uses an **H-Star reasoning architecture** that separates semantic understanding from data retrieval, backed by a domain-specific AI-assisted data dictionary, and evaluated against ground truth question-answer pairs derived from a curated 6-month data subset.

### Goals

| Goal ID | Statement                                                                                               | Type         | Baseline         | Target                                              | Timeframe          | Priority   |
|---------|---------------------------------------------------------------------------------------------------------|--------------|------------------|-----------------------------------------------------|--------------------|------------|
| G-001   | Enable field agents to receive AI-generated, prescriber-specific performance summaries                 | Capability   | 0 (manual prep)  | All priority questions answered in POC demo         | Hackathon POC      | Must Have  |
| G-002   | Demonstrate NL2SQL reasoning accuracy using H-Star model against PIIQ data                             | Quality      | 0 (not existing) | Validated against ground truth on 6-month data      | Hackathon POC      | Must Have  |
| G-003   | Build and validate AI-assisted data dictionary for PIIQ star schema                                    | Enabler      | 0 (not existing) | Dictionary covering Share + Switch report groups    | Hackathon POC      | Must Have  |
| G-004   | Demonstrate a replicable custom agent architecture pattern for Optum data products                     | Strategic    | Ad-hoc analysis  | Reusable pattern documented and demonstrated        | Hackathon POC      | Should Have |
| G-005   | Surface key influencing factors for drug performance (correlation-based, not causality)                | Capability   | Not possible today | Implemented and scoped per stakeholder alignment  | Hackathon POC      | Should Have |
| G-006   | Enable executive and portfolio-level insight summaries on a scheduled cadence                          | Capability   | 0 (manual)       | Demonstrated in POC                                 | Post-Hackathon     | Should Have |

## 2. Problem Definition

### Current Situation

Field reimbursement managers access PIIQ analytics through Power BI dashboards embedded in Orbit. Before each prescriber visit, they must:

- Navigate to the correct report in Orbit
- Apply multiple filters (prescriber, drug, geography, time period)
- Interpret trend lines, share metrics, and switch report data
- Manually synthesize insights into talking points — in approximately 30 minutes or less

Representatives managing large territories may serve dozens of prescribers in different geographies, making consistent, quality preparation impractical with the current tooling. The analytical depth required to answer "why did share decline?" or "what should I discuss today?" is beyond what dashboards expose without manual reasoning.

### Problem Statement

PIIQ delivers rich, high-value analytics, but field users experience consistent friction converting structured dashboard data into clear, contextual, conversation-ready insights. Preparation quality is inconsistent, time-constrained, and dependent on individual analytical skill. Existing tooling has not been able to answer reasoning-level questions or produce narrative summaries appropriate for field conversations.

### Root Causes

- PIIQ data is structured for visual exploration, not natural language consumption
- No NL-to-insight translation layer exists between raw metrics and narrative summaries
- Data dictionary and semantic mapping for PIIQ tables is undocumented or incomplete, preventing AI agents from accurately translating natural language to data queries
- Prior tooling attempts (Genie) could answer descriptive "what" questions but lacked reasoning capability for "why" questions
- No ground truth benchmark exists to validate AI-generated answers against known correct outputs

### Impact of Inaction

Without an AI reasoning layer, field preparation quality will remain inconsistent and time-constrained. PIIQ's analytical depth will go underutilised, weakening client retention and competitive differentiation. The opportunity to validate a replicable AI agent engineering pattern for Optum's analytics portfolio will also be lost.

## 3. Users & Personas

| Persona                            | Goals                                                                       | Pain Points                                                                              | Impact |
|------------------------------------|-----------------------------------------------------------------------------|------------------------------------------------------------------------------------------|--------|
| Field Reimbursement Manager        | Prepare talking points for prescriber visits quickly and confidently        | 30-minute prep window; must manually navigate dashboards; insights are inconsistent      | High   |
| Account Team Member                | Understand prescriber and geography performance in client conversations     | Same dashboard friction; difficulty comparing competitor performance                     | High   |
| Pharmaceutical Executive / Leader  | Receive portfolio-level insight summaries without navigating dashboards     | No automated digest; requires manual report navigation or field team input               | High   |
| PIIQ Product / Data Team (Optum)   | Validate AI-generated outputs match underlying data; manage access controls | Concern about hallucinated metrics; manufacturer data isolation requirements             | High   |
| ISE Engineer                       | Build a working, demonstrable POC with sound architecture                   | Undocumented schema semantics; quota limits for AI model experimentation                | High   |

### Journeys

**Field Agent Pre-Visit Flow (Future State)**

1. Field agent opens PIIQ AI application (mobile or web) 25–30 minutes before a prescriber meeting
2. Selects a prescriber or drug context — pre-generated summaries for priority questions load immediately
3. Reviews narrative summary; asks follow-up questions in natural language
4. Carries AI-generated talking guide into the prescriber meeting
5. During or after the meeting, asks ad-hoc questions against live data

**Executive Digest Flow (Future State)**

1. Scheduled job triggers AI summary generation for the client's drug portfolio
2. Executive receives plain-language digest via email or in-app notification — no dashboard navigation required

## 4. Scope

### In Scope

- Standalone web-based conversational AI application (chatbot), independent of Power BI
- Pre-configured answers to defined priority question set (Share Report + Switch Report focus)
- Ad-hoc natural language query support
- AI-generated prescriber-specific performance summaries for field agents
- AI-generated executive/portfolio insight summaries
- H-Star reasoning model for NL2SQL query generation against PIIQ data
- Custom domain-specific AI agent architecture (primary POC architecture)
- AI-assisted data dictionary construction from star schema and source view metadata
- 6-month curated data subset for ground truth evaluation and agent validation
- Ground truth question-answer pairs with reasoning parameters for model evaluation
- Key influencing factor analysis (correlation-based; not definitive causality)
- Competitor drug comparison using ICD-10 therapeutic class codes
- Read-only access to PIIQ DEV environment data only

### Out of Scope

- Power BI dashboard integration or embedding
- Definitive root cause or causality analysis
- Real-time production deployment (POC only)
- Full coverage of all PIIQ report groups (POC covers 2–3 priority groups)
- Data write operations of any kind
- Production-grade manufacturer data isolation enforcement in POC
- Modifications to PIIQ core data pipelines

### Assumptions

- Optum provides read-only access to the PIIQ DEV environment (Fabric / Databricks) during the hackathon
- Star schema includes 12 fact tables; Shipment fact is the primary fact table (~115M rows in DEV)
- Denormalized source views contain field-level descriptions that can be extracted for dictionary construction
- Ground truth question-answer pairs will be generated or approved by Optum stakeholders prior to or during the hackathon
- The POC operates in a single manufacturer context; multi-manufacturer data isolation is documented as a production requirement
- ICD-10 codes are available in the data to support therapeutic class grouping for competitor comparisons
- GitHub Copilot / VS Code tooling is available for accelerating dictionary construction

### Constraints

- DEV environment only (no production data access)
- All data access is read-only
- Token/quota limits apply for overnight AI model experimentation (limits to be confirmed with Bharath SB)
- 6-month data subset must be filtered and prepared before agent development begins

## 5. Product Overview

### Value Proposition

A conversational AI agent that transforms PIIQ structured analytics data into grounded, narrative-quality answers — enabling field agents to prepare for prescriber visits in minutes, and executives to receive scheduled portfolio digests, without manually navigating dashboards.

### Differentiators

- H-Star reasoning model provides principled separation of semantic understanding, NL2SQL translation, and answer grounding — improving accuracy over general-purpose NL2SQL approaches
- AI-assisted data dictionary built from PIIQ source view metadata bridges the schema semantics gap without expensive manual curation
- Ground truth evaluation framework provides an objective benchmark for POC accuracy — a practice not previously implemented for PIIQ analytics AI attempts
- Architecture is designed as a replicable pattern across Optum analytics data products, not a one-off solution

### UX / UI

- Standalone web and mobile-accessible chatbot interface
- Pre-configured question flows for common field agent scenarios (no query needed); contextual loading by prescriber or drug
- Free-text natural language input for ad-hoc queries
- Responses include narrative summary + supporting data citation (grounded transparency)
- Professional tone appropriate for external client-facing use
- UX Status: Conceptual (mockup not yet produced; not a blocker for POC)

## 6. Functional Requirements

| FR ID  | Title                                            | Description                                                                                                                                                         | Goals             | Personas                            | Priority   | Acceptance Criteria                                                                                           | Notes                                       |
|--------|--------------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------|-------------------|-------------------------------------|------------|---------------------------------------------------------------------------------------------------------------|---------------------------------------------|
| FR-101 | Standalone chatbot delivery                      | System is delivered as a standalone web-based conversational AI application, independent of Power BI or Orbit                                                       | G-001             | Field Manager, Account Team         | Must Have  | Application runs independently with no Power BI dependency                                                    | Confirmed by stakeholders in March 5 session |
| FR-102 | Mobile accessibility                             | Application accessible on mobile devices for field agents before and during prescriber visits                                                                       | G-001             | Field Manager                       | Should Have | Functional on standard mobile browsers                                                                        |                                             |
| FR-103 | Pre-configured + ad-hoc query in one interface   | Same interface supports pre-loaded question flows and ad-hoc natural language queries                                                                               | G-001             | Field Manager, Account Team         | Must Have  | User can switch between pre-configured summary and free-text query without session restart                    |                                             |
| FR-104 | Drug scope enforcement                           | Application scopes data and responses to the user's authorized drug set                                                                                             | G-001             | Field Manager, PIIQ Product Team    | Must Have  | Queries outside authorized scope are declined with a clear message                                            |                                             |
| FR-201 | Prescriber-specific pre-generated summaries      | Generate AI narrative summaries for a prescriber, pre-loaded in response to the priority question set before a meeting                                              | G-001             | Field Manager                       | Must Have  | Summary covers all 5 priority question types for a given prescriber + drug context                            |                                             |
| FR-202 | Priority question set coverage                   | Pre-configured summaries address: (a) drug performance over time, (b) vs competitor market, (c) recent change events, (d) actionable field recommendations, (e) geographies where competitors outperform | G-001 | Field Manager    | Must Have  | All five types demonstrable in POC for at least one drug/therapeutic class                                    | Derived from March 3 and 5 discovery sessions |
| FR-203 | ICD-10 therapeutic class scoping                 | Questions and summaries answerable for a single drug, drug set, or ICD-10 therapeutic class                                                                         | G-001             | Field Manager, Account Team         | Must Have  | Queries by ICD-10 class return competitor drug comparisons correctly                                          |                                             |
| FR-204 | Competitor drug comparison                       | Competitive comparisons use ICD-10 codes to identify the correct competitor drug set                                                                                 | G-001             | Field Manager, Account Team         | Must Have  | Competitor drug set matches expected ICD-10 grouping                                                          |                                             |
| FR-205 | Competitor data attestation boundary             | Summaries only surface competitor data covered by the manufacturer's attestation agreement                                                                          | G-001             | PIIQ Product Team                   | Must Have  | POC scoped to single manufacturer; production requirement documented separately                               |                                             |
| FR-206 | Plain-language discussion themes                 | Summaries include suggested discussion themes for the field agent, expressed in non-technical language                                                               | G-001             | Field Manager                       | Must Have  | Discussion themes generated and reviewable in POC demo                                                        |                                             |
| FR-207 | Key influencing factors (not causality)          | Summaries explain what changed and surface correlated influencing factors; phrasing avoids asserting definitive causality                                            | G-001, G-005      | Field Manager                       | Must Have  | Responses frame factors as correlated, not causal; stakeholder-reviewed during demo                          |                                             |
| FR-301 | Ad-hoc NL query                                  | System accepts ad-hoc natural language questions and returns data-grounded answers                                                                                  | G-001             | Field Manager, Account Team         | Must Have  | At least 3 ad-hoc queries outside the pre-configured set answered correctly in POC                            |                                             |
| FR-302 | Out-of-scope query handling                      | Queries outside authorized drug scope are declined with a clear explanation                                                                                          | G-001             | Field Manager                       | Must Have  | System declines out-of-scope queries and explains the restriction                                             |                                             |
| FR-303 | Multi-turn conversation context                  | System maintains context across multiple turns within a session                                                                                                     | G-001             | Field Manager, Account Team         | Should Have | Follow-up question correctly references prior turn's context                                                  |                                             |
| FR-304 | Ambiguous query clarification                    | System prompts for clarification when a query is ambiguous (e.g., drug name matches multiple products)                                                               | G-001             | Field Manager                       | Should Have | Clarification prompt triggered when drug name is ambiguous                                                    |                                             |
| FR-401 | Executive portfolio insight summary              | System generates AI-driven executive summaries aggregating trends, anomalies, and actions across a client's full drug portfolio                                      | G-006             | Pharmaceutical Executive            | Must Have  | Executive summary generated and reviewable in POC demo                                                        |                                             |
| FR-402 | Scheduled digest cadence                         | Executive summaries configurable for daily or weekly generation                                                                                                     | G-006             | Pharmaceutical Executive            | Must Have  | Cadence configuration demonstrated in POC (simulated if necessary)                                            |                                             |
| FR-403 | Anomaly detection in executive summaries         | Executive summaries highlight anomalies or significant shifts since the prior summary period                                                                         | G-005, G-006      | Pharmaceutical Executive            | Should Have | At least one anomaly detection example demonstrated in POC                                                    |                                             |
| FR-501 | Direct data layer query (not Power BI)           | System queries PIIQ structured data directly from the star schema or denormalized source view layer                                                                  | G-002             | ISE Engineer                        | Must Have  | Queries execute against DEV data store; no Power BI dependency                                                |                                             |
| FR-502 | H-Star NL2SQL reasoning model                    | System implements the H-Star model architecture to translate natural language questions into SQL queries against the PIIQ star schema                                | G-002             | ISE Engineer                        | Must Have  | H-Star model generates syntactically correct SQL for all priority question types                              | See Section 9 for architecture detail       |
| FR-503 | Schema layer evaluation (star schema vs source views) | System evaluates and compares query accuracy between the star schema dimensional model and denormalized source view layer                                        | G-002, G-003      | ISE Engineer                        | Must Have  | Evaluation results documented; recommended layer identified                                                   |                                             |
| FR-504 | Read-only data access                            | All data access is strictly read-only; no writes, modifications, or deletions                                                                                       | G-002             | PIIQ Product Team, ISE Engineer     | Must Have  | No write operations in any data store                                                                         |                                             |
| FR-601 | AI-assisted data dictionary construction         | An AI-assisted data dictionary is constructed for the PIIQ star schema, mapping field names to human-readable business definitions                                  | G-003             | ISE Engineer                        | Must Have  | Dictionary covers all tables in Share Report + Switch Report groups                                           |                                             |
| FR-602 | Source view metadata extraction                  | Field-level descriptions from denormalized source views are extracted and mapped to corresponding dimensional model fields                                           | G-003             | ISE Engineer                        | Must Have  | Source view field descriptions mapped to star schema fields for in-scope tables                               |                                             |
| FR-603 | Data dictionary as agent context                 | The data dictionary is used as context input to the AI agent to enable accurate NL2SQL translation                                                                  | G-002, G-003      | ISE Engineer                        | Must Have  | Agent NL2SQL accuracy improves measurably when dictionary context is included vs excluded                     |                                             |
| FR-604 | Dictionary scoped to priority report groups      | Dictionary covers Share Report and Switch Report groups for POC; full coverage deferred post-POC                                                                    | G-003             | ISE Engineer                        | Must Have  | Coverage confirmed for Share and Switch report tables                                                         |                                             |
| FR-701 | Key influencing factor surface                   | System identifies correlated conditions associated with performance outcomes; does not assert root cause                                                             | G-005             | Field Manager                       | Must Have  | Responses reference correlated factors; no definitive causality claims                                        |                                             |
| FR-702 | Data-grounded responses (no hallucination)       | All AI-generated responses are grounded in queried PIIQ data; no fabricated trends, metrics, or events                                                              | G-002             | All                                 | Must Have  | Ground truth evaluation confirms all responses reference correct underlying data                              |                                             |
| FR-703 | Dimensional response grounding                   | Responses involving performance analysis reference specific data dimensions (time, geography, prescriber, plan, drug)                                               | G-002             | All                                 | Must Have  | Responses include relevant dimensional qualifiers                                                             |                                             |
| FR-704 | Ground truth tuning                              | Where labelled ground truth examples are provided, they are used to evaluate and tune AI output quality                                                             | G-002             | ISE Engineer                        | Should Have | Ground truth evaluation run; accuracy score reported in POC demo                                              | See Section 8.2 for ground truth spec       |
| FR-801 | End-to-end POC flow                              | POC demonstrates at least one complete flow from data query to AI-generated prescriber summary                                                                     | G-001, G-002      | All                                 | Must Have  | Full flow executed live during demo                                                                           |                                             |
| FR-802 | Field agent and executive use cases in demo      | POC demonstrates both field agent summary and executive insight use cases                                                                                           | G-001, G-006      | All                                 | Must Have  | Both use cases demonstrable in hackathon demo                                                                 |                                             |
| FR-803 | Priority question set demonstration              | POC demonstrates answers to all five priority question types for at least one drug or therapeutic class                                                             | G-001             | All                                 | Must Have  | All five question types answered                                                                              |                                             |
| FR-804 | Data dictionary technique demonstration          | POC includes demonstration of AI-assisted data dictionary construction                                                                                              | G-003, G-004      | All                                 | Must Have  | Dictionary construction technique demonstrated in POC session                                                 |                                             |
| FR-805 | AI narrative vs source data comparison           | POC includes comparison between AI-generated narrative and the corresponding underlying data evidence                                                               | G-002             | All                                 | Must Have  | Side-by-side comparison shown during demo                                                                     |                                             |

## 7. Non-Functional Requirements

| NFR ID  | Category       | Requirement                                                                                                                | Metric / Target                                                       | Priority   | Validation                                      | Notes                                          |
|---------|----------------|----------------------------------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------|------------|-------------------------------------------------|------------------------------------------------|
| NFR-001 | Accuracy       | AI-generated responses are grounded in queried PIIQ data; no hallucinated metrics                                         | 100% of priority-question responses traceable to source data          | Must Have  | Ground truth evaluation                         |                                                |
| NFR-002 | Performance    | Summary generation completes within a response time acceptable for pre-meeting use                                         | TBD — to be set in technical design once token quota confirmed         | Should Have | Load simulation during POC                      | Bharath SB to provide quota limits             |
| NFR-003 | Privacy        | System does not retain, log, or expose sensitive prescriber or manufacturer data beyond query processing                   | No PII logged; session data not persisted beyond request boundaries   | Must Have  | Code review + architecture review               |                                                |
| NFR-004 | Tone           | AI output phrasing is appropriate for external-facing client and prescriber interactions                                   | No speculative, legally sensitive, or overclaiming statements          | Must Have  | Stakeholder review during POC demo              |                                                |
| NFR-005 | Extensibility  | Architecture supports addition of new report groups, drug portfolios, and question types without rebuilding core agent     | New question type addable without core agent code change              | Should Have | Architecture walkthrough during demo            |                                                |
| NFR-006 | Reliability    | POC operates stably for the duration of the hackathon demo session                                                         | No critical failures during live demo                                  | Must Have  | Demo rehearsal before presentation              |                                                |
| NFR-007 | Security       | Data access uses principle of least privilege; read-only credentials only; no credentials hardcoded                        | Read-only service principal or token; secrets in key vault / env vars  | Must Have  | Code review                                     |                                                |
| NFR-008 | Maintainability | Data dictionary and schema mapping files are human-readable and version-controlled                                        | Stored in Git repository alongside agent code                          | Should Have | Repository inspection                           |                                                |

## 8. Data & Analytics

### 8.1 Data Inputs

| Source                        | Description                                                                                  | Access        | Notes                                                   |
|-------------------------------|----------------------------------------------------------------------------------------------|---------------|---------------------------------------------------------|
| PIIQ Star Schema (DEV)        | 12 fact tables + dimensions; primary data source; Shipment fact ~115M rows (daily refresh from 2025) | Read-only DEV | Main data store for query; Fabric / Databricks backend  |
| Denormalized Source Views     | Separate catalog/workspace; field-level descriptions; source for dimensional model           | Read-only DEV | Used for data dictionary construction                   |
| 6-Month Curated Data Subset   | Filtered extract of Shipment and related tables for top ICD-10 therapeutic classes; used for ground truth evaluation and agent development | Prepared subset | See Section 8.3 for preparation specification           |
| ICD-10 Code Reference         | Maps therapeutic drug classes for competitor comparison grouping                             | Reference data | Available within PIIQ data schema                      |
| Report-to-Dataset Mapping     | Optum-provided documentation mapping PIIQ report types to underlying fact tables             | Document       | Needed to ensure correct source data per report type   |

### 8.2 Ground Truth Specification

The ground truth dataset provides labelled question-answer pairs used to evaluate and tune AI-generated responses. It consists of two components.

**Ground Truth Component 1 — Answer Reasoning**

For each priority question type, at least one labelled example is created with:

- The natural language question (as a field agent would ask it)
- The expected narrative answer (what a correct, high-quality response looks like)
- The SQL query or queries that produce the underlying data supporting that answer
- The relevant dimensional context (prescriber, drug, time period, geography)

| Question Type              | Example Question                                                                              | Expected Answer Structure                                    |
|----------------------------|-----------------------------------------------------------------------------------------------|--------------------------------------------------------------|
| Drug performance over time | "How has [Drug X] performed for Dr. Smith over the last 6 months?"                           | Trend narrative with monthly/quarterly data points           |
| vs. competitor market      | "How is [Drug X] performing against the [ICD-10 class] market for Dr. Smith's patients?"     | Share comparison narrative with competitor context           |
| Recent change events       | "What changed in [Drug X] performance in the last 30 days?"                                  | Change event narrative with before/after metrics             |
| Field recommendations      | "What should I focus on when I visit Dr. Smith this week?"                                   | Prioritised action points with data-backed rationale         |
| Competitor geography gaps  | "Where are competitors outperforming [Drug X] in this region?"                               | Geography-level competitor advantage narrative               |

**Ground Truth Component 2 — Reasoning Parameters**

For each labelled example, the following parameters are recorded to enable model evaluation and H-Star reasoning validation:

| Parameter                  | Description                                                                                   |
|----------------------------|-----------------------------------------------------------------------------------------------|
| Fact table(s) used         | Which of the 12 fact tables are required to answer the question                               |
| Dimension filters applied  | Which dimension values are active (prescriber ID, drug, ICD-10 class, geography, time range) |
| Aggregation type           | Count, sum, percentage share, delta, rank, or other aggregation used                         |
| Temporal scope             | Time range of the query (e.g., last 6 months, last 30 days, year-over-year)                  |
| Comparison group           | Competitor set definition (ICD-10 class, specific drugs, or geography cohort)                |
| Causal vs correlational    | Whether the expected answer frames findings as correlation or causal — enforces framing standard |
| Reasoning depth            | Descriptive (what), analytical (how much), explanatory (why/what influenced), or recommendatory (what next) |

### 8.3 Data Subset Preparation Specification

The 6-month curated data subset is the primary dataset for agent development, NL2SQL testing, and ground truth evaluation. It must be prepared before substantive agent development begins.

**Extraction criteria:**

| Dimension         | Filter                                                                                         |
|-------------------|------------------------------------------------------------------------------------------------|
| Time range        | Most recent 6 months of dispensing data (relative to hackathon start date)                     |
| ICD-10 scope      | Top N ICD-10 therapeutic classes by Shipment volume (recommended: top 5–10)                   |
| Geography         | Representative sample covering at least 3 states                                              |
| Prescribers       | Include prescribers with sufficient transaction volume for meaningful trend analysis            |
| Manufacturer      | Scoped to a single manufacturer context for POC (multi-manufacturer isolation deferred)        |
| Fact tables       | Shipment fact + associated dimension tables; Switch fact if Switch Report is in scope          |

**Output deliverables:**

- Filtered data extract accessible in DEV environment (Fabric / Databricks)
- Row counts and coverage summary confirming ICD-10 class selection
- List of included prescribers and geographies (anonymized if necessary)
- Schema mapping confirming dimension join paths in the subset

**Owner:** Bharath SB (Optum) to prepare and validate; ISE to confirm suitability for agent testing

### 8.4 Instrumentation Plan

| Event                             | Trigger                           | Payload                                                       | Purpose                               | Owner    |
|-----------------------------------|-----------------------------------|---------------------------------------------------------------|---------------------------------------|----------|
| Query received                    | User submits NL query             | Query text, user context, drug scope                          | Audit trail; error analysis           | ISE Eng  |
| NL2SQL generated                  | H-Star model produces SQL         | NL input, generated SQL, model version                        | Accuracy tracking; debugging          | ISE Eng  |
| Data query executed               | SQL runs against data store       | SQL, table(s) hit, row count returned, execution time         | Performance monitoring                | ISE Eng  |
| Response generated                | AI model produces summary          | Input data context, response text, model used                 | Quality review; ground truth compare  | ISE Eng  |
| Ground truth evaluation           | Evaluation run against labelled set| Question, expected answer, generated answer, match score      | Accuracy benchmarking                 | ISE Eng  |

### 8.5 Metrics & Success Criteria

| Metric                   | Type        | Baseline      | Target                                          | Window          | Source                          |
|--------------------------|-------------|---------------|-------------------------------------------------|-----------------|---------------------------------|
| Priority question coverage | Functional | 0             | All 5 question types answerable in POC demo     | Hackathon POC   | Live POC demo                   |
| Ground truth accuracy      | Quality     | N/A (new)     | TBD — stakeholder-reviewed threshold            | POC demo        | Ground truth evaluation run     |
| NL2SQL correctness         | Quality     | N/A           | Syntactically valid + semantically correct SQL for all priority Qs | POC demo | Manual and automated review |
| AI summary grounding       | Quality     | N/A           | 100% of responses traceable to source data      | POC demo        | Data citation review            |
| Stakeholder confidence     | Qualitative | None          | Positive stakeholder review at hackathon demo   | Demo day        | Stakeholder feedback            |
| Field prep time reduction  | Outcome     | TBD (current) | Measurable reduction post-adoption              | Post-launch     | Usage telemetry                 |

## 9. Custom Agent Architecture

### 9.1 Overview

The PIIQ AI Agent uses a **custom domain-specific agent architecture** as the sole POC implementation. The customer does not hold a Microsoft Fabric Data Agent licence; this option is not in scope. The custom architecture is chosen because:

- PIIQ schema semantics require domain-specific context that generic NL2SQL agents lack
- The H-Star reasoning model provides principled, auditable query decomposition
- A custom architecture is designed for extensibility and reuse across Optum analytics products

### 9.2 H-Star Reasoning Model for NL2SQL

The H-Star model is the core reasoning engine. It separates natural language understanding from data query construction through a structured multi-stage pipeline.

**Stage 1 — Semantic Parsing (H layer)**

Decomposes the user's natural language question into structured semantic components:

- Intent classification: descriptive / comparative / explanatory / recommendatory
- Entity extraction: drug names, prescriber identifiers, geographies, time periods
- Relationship mapping: what entities are being compared, over what time scope, in what context

**Stage 2 — Schema Mapping (Star layer)**

Maps extracted semantic components to the PIIQ star schema using the AI-assisted data dictionary:

- Entity-to-table mapping: prescriber → prescriber dimension; drug → drug/product dimension; geography → geography dimension
- Metric-to-fact mapping: utilization count, market share percentage, switch events → Shipment fact, Switch fact
- ICD-10 class grouping: competitor set identification via therapeutic class code joins

**Stage 3 — SQL Generation**

Generates parameterized SQL for the target query layer (star schema or denormalized source views):

- Dimensional joins via fact table foreign keys
- Aggregations (sum, count distinct, percentage share, delta)
- Temporal filtering (last N months, year-over-year windows)
- Competitor cohort filtering via ICD-10 class codes

**Stage 4 — Data Retrieval and Grounding**

Executes generated SQL against the DEV data store and retrieves result set used as grounding context for narrative generation.

**Stage 5 — Narrative Generation**

Passes retrieved data + semantic structure into a language model to produce a grounded narrative response:

- Prescriber summary format for field agent use cases
- Portfolio digest format for executive use cases
- Correlation-based framing for influencing factor analysis (not causality)
- Professional tone appropriate for external client interactions

**Stage 6 — Validation Gate**

Before returning the response to the user:

- Verifies all cited metrics are present in the retrieved data (hallucination check)
- Confirms response stays within authorized drug scope
- Flags responses where data is insufficient for a confident answer

### 9.3 Technology Stack

| Component                   | Technology                                                   | Notes                                                        |
|-----------------------------|--------------------------------------------------------------|--------------------------------------------------------------|
| LLM (primary)               | GPT-5.x via Azure AI Gateway                                 | Primary language model for NL parsing + narrative generation  |
| LLM (alternative)           | Claude Opus 4.x via Azure AI Gateway                         | Fallback; comparison evaluation during hackathon             |
| NL2SQL reasoning             | H-Star model pipeline (custom implementation)                | Stages 1–6 as defined in Section 9.2                         |
| Data store                  | Microsoft Fabric DEV (Databricks + Delta Lake backend)       | Read-only access; star schema + source views                  |
| Data dictionary             | AI-assisted construction using VS Code + GitHub Copilot      | Stored as structured context files (JSON / YAML)             |
| Application framework       | TBD — lightweight web framework (Python FastAPI or similar)  | Standalone; no Power BI dependency                           |
| Development environment     | GitHub Enterprise + VS Code + GitHub Copilot                 | ISE standard tooling                                         |
| Secrets management          | Environment variables / Azure Key Vault                      | No hardcoded credentials                                     |

## 10. Dependencies

| Dependency                                     | Type         | Criticality | Owner              | Risk                                              | Mitigation                                                          |
|------------------------------------------------|--------------|-------------|--------------------|----------------------------------------------------|---------------------------------------------------------------------|
| DEV environment read access                    | Data         | Critical    | Bharath SB (Optum) | Access not provisioned before hackathon begins     | Confirm and test access before hackathon day one                    |
| 6-month data subset preparation                | Data         | Critical    | Bharath SB (Optum) | Subset not ready before agent development begins   | Agree on preparation timeline; ISE to confirm schema coverage       |
| Report-to-dataset mapping documentation        | Data         | High        | Varun Krishna (Optum) | Missing documentation leads to incorrect data grounding | Request from Optum team; use source view inspection as fallback |
| Ground truth question-answer pairs             | Evaluation   | High        | Varun Krishna / ISE | Ground truth not finalized reduces evaluation confidence | Define expected format on hackathon day one; use qualitative review as secondary validation |
| Azure AI Gateway access (GPT-5.x, Claude 4.x) | Technology   | Critical    | Mark D'Souza (ISE) | Token quota limits restrict overnight testing       | Confirm quota with Bharath SB; design experiment scope accordingly  |
| ICD-10 code reference in PIIQ schema           | Data         | High        | Bharath SB (Optum) | ICD-10 mapping not exposed in targeted tables      | Confirm via schema inspection during data subset preparation        |
| Denormalized source view access                | Data         | High        | Bharath SB (Optum) | Source views not accessible in DEV               | Identify alternate field description source; use schema introspection |

## 11. Risks & Mitigations

| Risk ID | Description                                                                          | Severity | Likelihood | Mitigation                                                                                        | Owner              | Status  |
|---------|--------------------------------------------------------------------------------------|----------|------------|----------------------------------------------------------------------------------------------------|--------------------|---------|
| R-001   | AI-generated responses contain hallucinated or inaccurate metrics                    | High     | Medium     | Ground all responses in queried data; include data citation in output; evaluate against ground truth | ISE Eng           | Active  |
| R-003   | Data dictionary construction incomplete before hackathon                             | High     | Medium     | Scope to 2–3 priority report groups; use AI-assisted (Copilot) techniques to accelerate           | ISE Eng + Bharath  | Active  |
| R-004   | Token/quota limits prevent overnight AI experimentation                              | Medium   | High       | Confirm limits before hackathon; design experiment scope per confirmed quota                       | Mark D'Souza       | Active  |
| R-005   | Manufacturer data isolation not enforceable in POC                                   | Low      | High       | Scope POC to single manufacturer context; document production requirement separately               | ISE Eng            | Active  |
| R-006   | No labelled ground truth available before hackathon begins                           | High     | Medium     | Define format and generate samples on hackathon day one; stakeholder qualitative review as backup  | Varun Krishna      | Active  |
| R-007   | Stakeholders expect definitive causality answers that data cannot support            | High     | Medium     | Align expectations during POC demo; present key influencing factors framing as agreed scope        | Pinki Dutta        | Active  |
| R-008   | DEV data refresh latency means data is older than expected                           | Low      | Low        | Confirm DEV refresh cadence with Bharath SB; document data currency in POC demo                   | Bharath SB         | Active  |

## 12. Privacy, Security & Compliance

### Data Classification

PIIQ data contains prescriber-level dispensing data and manufacturer-specific drug performance data. In the POC context, data is accessed from a DEV environment that mirrors production structures.

### PII Handling

- Prescriber data (NPI numbers, names) is accessed for summary generation but is not logged or persisted beyond query processing
- The POC operates in a single manufacturer context; cross-manufacturer data exposure is not applicable for this POC phase
- No prescriber PII is included in exported summaries or comparison documents

### Threat Considerations

- Read-only data access eliminates data modification threats
- API credentials are stored in environment variables or Azure Key Vault; no hardcoded secrets
- Out-of-scope query handling prevents exposure of unauthorized drug data via prompt manipulation
- AI prompt injection risk is mitigated by schema-enforced query construction in the H-Star pipeline (SQL generated via parameterized schema mapping, not free-form text execution)

### Regulatory / Compliance

| Regulation        | Applicability                                                       | Action                                                 | Owner        | Status  |
|-------------------|---------------------------------------------------------------------|--------------------------------------------------------|--------------|---------|
| HIPAA (US)        | Prescriber dispensing data may include protected health information | Confirm DEV data de-identification status with Bharath SB | Bharath SB | TBD     |
| Manufacturer Attestation | Controls competitor data access per client agreement          | POC scoped to single manufacturer; attestation enforcement deferred to production | ISE Eng | Documented |

## 13. Operational Considerations

| Aspect            | Requirement                                                                                 | Notes                                                        |
|-------------------|---------------------------------------------------------------------------------------------|--------------------------------------------------------------|
| Deployment        | Standalone web application deployed for hackathon demo; no production deployment in scope   | Local or Azure App Service deployment acceptable for POC    |
| Rollback          | POC code in Git; rollback by branch reset                                                   |                                                              |
| Monitoring        | Instrumentation as defined in Section 8.4 (query log, NL2SQL log, response log)            | Lightweight; POC only                                        |
| Alerting          | Not applicable for POC                                                                      | Production alerting deferred                                 |
| Support           | ISE team during hackathon; Optum team for data access issues                                |                                                              |
| Capacity Planning | Sized for hackathon demo volume (low concurrency); not production-scale                     |                                                              |

## 14. Rollout & Launch Plan

### Phases / Milestones

| Phase         | Date              | Gate Criteria                                                                             | Owner           |
|---------------|-------------------|-------------------------------------------------------------------------------------------|-----------------|
| Data Prep     | Pre-hackathon     | 6-month subset extracted; ground truth framework defined; DEV access confirmed            | Bharath SB / ISE |
| Dictionary Build | Hackathon Day 1 | AI-assisted data dictionary constructed for Share + Switch report groups                 | ISE Eng         |
| Agent Build   | Hackathon Days 1–2 | H-Star NL2SQL pipeline implemented; priority questions answerable                        | ISE Eng         |
| Ground Truth Eval | Hackathon Day 2 | Agent responses evaluated against ground truth; scores reported                         | ISE Eng         |
| POC Demo      | Hackathon Day 3   | All FR-801 through FR-805 demonstrated; stakeholder review positive                      | All             |
| Post-Hackathon Review | TBD        | Architecture documented; replication pattern published; production roadmap defined        | ISE + Optum     |

### Feature Flags

| Flag                    | Purpose                                                      | Default     | Sunset Criteria                                      |
|-------------------------|--------------------------------------------------------------|-------------|------------------------------------------------------|
| `enable_ground_truth_eval` | Run automated ground truth evaluation on each response  | Off         | When ground truth dataset is finalized               |
| `enable_executive_summary` | Enable scheduled executive digest flow                  | Off         | When cadence scheduling is implemented               |

## 15. Open Questions

| Q ID  | Question                                                                        | Owner              | Deadline        | Status  |
|-------|---------------------------------------------------------------------------------|--------------------|-----------------|---------|
| OQ-001 | What are the sign-off names for the approval table?                            | Pinki Dutta        | Pre-demo        | Open    |
| OQ-002 | What is the confirmed token quota for overnight experimentation?               | Bharath SB         | Hackathon Day 1 | Open    |
| OQ-004 | Are ground truth examples available pre-hackathon or must they be created on Day 1? | Varun Krishna / ISE | Pre-hackathon | Open    |
| OQ-005 | What is the confirmed DEV data refresh cadence and most recent refresh timestamp? | Bharath SB        | Pre-hackathon   | Open    |
| OQ-006 | Is HIPAA de-identification applied to the DEV environment data?                | Bharath SB         | Pre-hackathon   | Open    |
| OQ-007 | What is the quantified baseline for field agent manual prep time per visit?    | Optum (TBD)        | Post-hackathon  | Open    |

## 16. Changelog

| Version | Date       | Author           | Summary                                                                         | Type     |
|---------|------------|------------------|---------------------------------------------------------------------------------|----------|
| 0.3     | 2026-03-11 | ISE BRD Builder  | Removed Microsoft Fabric Data Agent from scope — customer does not hold licence; custom agent architecture is sole implementation | Revision       |
| 0.2     | 2026-03-11 | ISE BRD Builder  | Regenerated and confirmed; all sections reviewed against latest context; dates refreshed                | Revision       |
| 0.1     | 2026-03-10 | ISE BRD Builder  | Initial PRD created from BRD v2 + H-Star model, data subset prep, and custom agent architecture inputs | Initial Draft  |

## 17. References & Provenance

| Ref ID | Type       | Source                                         | Summary                                                                                     | Conflict Resolution |
|--------|------------|------------------------------------------------|---------------------------------------------------------------------------------------------|---------------------|
| REF-01 | BRD        | `docs/brds/piiq-ai-data-product-brd-v2.md`    | Authoritative business requirements; 34 BRs across 9 sections; March 10 2026               | Primary source      |
| REF-02 | Transcript | `References/transcriptOptum_3Mar.md`           | March 3 discovery session; initial problem framing, 30-min prep constraint, agent options   | Incorporated        |
| REF-03 | Transcript | `References/Optum 2_ Pharmacytranscript5march.md` | March 5 session; priority questions defined; field agent workflow; ICD-10 competitor logic | Incorporated        |
| REF-04 | Transcript | `References/Optum 2 PIIQ discussiontrannscript_6Mar.md` | March 6 session; data architecture detail; data dictionary approach; custom agent design | Incorporated        |
| REF-05 | Product Overview | `References/PIIQ_AI_Data_Product.md`    | Initial product overview; base context for all discovery sessions                          | Superseded by BRD v2 |
| REF-06 | Synthesis  | `docs/PIIQ-Discovery-Synthesis.md`             | Consolidated discovery findings across all three sessions                                   | Companion reference |

## 18. Appendices

### Glossary

| Term                      | Definition                                                                                                              |
|---------------------------|-------------------------------------------------------------------------------------------------------------------------|
| PIIQ                      | Pharmacy Instant IQ — Optum's externally facing pharmaceutical analytics platform                                       |
| Orbit                     | Web application that embeds PIIQ Power BI dashboards for manufacturer client access                                     |
| Field Reimbursement Manager | Pharmaceutical manufacturer field agent who visits prescribers to discuss drug utilization and reimbursement         |
| Prescriber                | Licensed physician (MD/DO) who writes drug prescriptions; the subject of PIIQ field summaries                          |
| PBM                       | Pharmacy Benefit Manager — Optum's role; administers drug benefits and has visibility across all manufacturer dispensing |
| H-Star Model              | Multi-stage NL2SQL reasoning architecture separating semantic parsing, schema mapping, SQL generation, and narrative grounding |
| NL2SQL                    | Natural Language to SQL — the process of translating a natural language question into a structured database query       |
| Star Schema               | Data modeling pattern using a central fact table joined to dimension tables; PIIQ dimensional model has 12 fact tables  |
| Shipment Fact             | Primary fact table in PIIQ star schema; ~115M rows in DEV; records drug dispensing events                               |
| ICD-10                    | International Classification of Diseases, 10th revision; used in PIIQ to define therapeutic drug class groupings for competitor comparison |
| Share Report              | PIIQ report type covering market share of a drug within its therapeutic class                                           |
| Switch Report             | PIIQ report type covering patient switch events between drugs within a therapeutic class                                |
| Ground Truth              | Labelled question-answer pairs with reasoning parameters used to evaluate and benchmark AI agent output quality         |
| Genie                     | Databricks NL query tool previously evaluated; sufficient for descriptive but not reasoning-level PIIQ questions        |
| Key Influencing Factors   | Correlated conditions associated with a performance outcome; explicitly not asserted as definitive root causes          |
| AI-Assisted Data Dictionary | Structured mapping of schema field names to human-readable business definitions, constructed using AI tooling (Copilot + VS Code) |

<!-- markdown-table-prettify-ignore-end -->
