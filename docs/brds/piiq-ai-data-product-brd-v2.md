# PIIQ AI Data Product — Business Requirements Document

## Business Context and Background

**L1:** Pharmacy Instant IQ (PIIQ) is an externally facing analytics product that provides pharmaceutical manufacturers with near real-time visibility into drug performance across the Optum pharmacy ecosystem. Optum operates as a Pharmacy Benefit Manager (PBM), giving it visibility across drug dispensing data for all manufacturers — including competitor drug performance within drug therapeutic classes defined by ICD-10 codes.

**L2:** PIIQ surfaces prescriber-level, geography-level, and plan-level utilization data through Power BI dashboards embedded in a web application called Orbit. Users include field reimbursement managers, account teams, and pharmaceutical leadership working for manufacturer clients.

**L3:** Despite PIIQ's analytical depth, users face consistent workflow friction: translating structured dashboard data into clear, contextual talking points requires manual effort and time that is often unavailable. Field agents typically have approximately **30 minutes** before a prescriber visit to review data, identify relevant trends, and build conversation-ready insights — a constraint that current dashboards do not adequately address.

**L4:** Prior attempts to address this challenge include evaluation of Databricks Genie, which produced acceptable responses for descriptive "what" questions but was unable to answer reasoning-based "why" questions or produce narrative summaries appropriate for field conversations.

---

## Problem Statement and Business Drivers

### Problem Statement

**L5:** PIIQ delivers rich, high-value analytics, but users experience significant friction when interpreting dashboards quickly or translating metrics into concrete, conversation-ready insights. Field agents must manually navigate multiple reports, extract drug-specific data, interpret trends, and compose their own talking points — a process repeated before every prescriber visit.

**L6:** Existing tooling (including previously evaluated Genie) has not been able to answer reasoning-level or insight-driven questions such as *“why did this drug lose market share?”* or *“what should I talk about with this prescriber today?”*

---

### Business Drivers

| Driver | Description |
|------|------------|
| Operational efficiency | Reducing manual pre-call preparation frees field agent capacity for higher-value interactions |
| Competitive differentiation | AI-augmented analytics positions Optum as an innovation leader |
| Platform adoption and retention | Lowering cognitive load increases utilization and subscriber value |
| Prescriber engagement quality | Context-specific AI summaries improve commercial conversations |
| POC validation of AI approach | Hackathon POC validates feasibility before product commitment |

---

## Business Objectives and Success Metrics

### Business Objectives

| ID | Objective | Priority |
|----|----------|----------|
| BO-1 | AI-generated prescriber summaries for field agents | Must Have |
| BO-2 | Executive/client insight summaries (daily/weekly) | Must Have |
| BO-3 | Working POC for priority questions | Must Have |
| BO-4 | Replicable AI agent pattern | Good to have |
| BO-5 | Increase PIIQ adoption | Good to have |
| BO-6 | Surface influencing factors (correlation-based) | Good to have |

---

### Success Metrics

| ID | Metric | Baseline | Target |
|----|-------|----------|--------|
| SM-1 | Accuracy of AI answers | N/A | All priority questions correct |
| SM-2 | Pre-call prep time | TBD | Measurable reduction |
| SM-3 | Narrative quality confidence | TBD | Positive demo feedback |
| SM-4 | Question coverage | 0 | All priority questions |
| SM-5 | Platform engagement | TBD | Increase post-launch |

---

## Stakeholders and Roles

### Internal Stakeholders (Optum)

| Stakeholder | Role | Impact |
|------------|------|--------|
| Field Reimbursement Managers | Primary end users | High |
| Account Teams | Client and prescriber engagement | High |
| Pharmaceutical Leadership | Executive summaries | High |
| PIIQ Product Team | Data ownership and validation | High |
| Optum Data Engineering | Data platform ownership | High |

---

### External Stakeholders

| Stakeholder | Role | Impact |
|------------|------|--------|
| Pharmaceutical Manufacturers | PIIQ subscribers | High |
| Prescribers | Subject of summaries | Medium |
| Practice Administrators | Indirect beneficiaries | Low |

---

### ISE Delivery Team

| Name | Role |
|----|------|
| Brij Singh | Technical lead |
| Mark D'Souza | Engagement lead |
| Vidhya Shankar Venkatesan | Data retrieval |
| Kartheek Palepu | Question & summary design |
| Pinki Dutta | Engagement coordination |

---

## Scope

### In Scope (POC Phase)

- Standalone conversational AI web app
- Pre-configured priority questions
- Ad-hoc natural language queries
- Prescriber and executive summaries
- Direct query on PIIQ data layers
- AI-assisted data dictionary
- Correlation-based influencing factor analysis

### Out of Scope

- Power BI embedding
- Definitive causality analysis
- Production deployment
- Full report group coverage
- Data write operations
- Pipeline modifications

---

## Business Requirements

### BR-100 — Application and Delivery

| ID | Requirement | Priority |
|----|------------|----------|
| BR-101 | Standalone conversational AI app | Must Have |
| BR-102 | Mobile accessibility | Should Have |
| BR-103 | Pre-configured + ad-hoc queries | Must Have |
| BR-104 | User-authorized drug scoping | Must Have |

---

### BR-200 — Pre‑Configured Field Agent Summaries

| ID | Requirement | Priority |
|----|------------|----------|
| BR-201 | Prescriber AI summaries | Must Have |
| BR-202 | Performance, competition, recommendations | Must Have |
| BR-203 | Drug / set / therapeutic class queries | Must Have |
| BR-204 | ICD‑10 competitor grouping | Must Have |
| BR-205 | Manufacturer vs competitor distinction | Must Have |
| BR-206 | Suggested discussion themes | Must Have |
| BR-207 | Explain changes with correlation framing | Must Have |
| BR-208 | Extensible question types | Should Have |

---

### BR-300 — Ad‑Hoc Natural Language Query

| ID | Requirement | Priority |
|----|------------|----------|
| BR-301 | Ad-hoc NL questions | Must Have |
| BR-302 | Enforce access scope | Must Have |
| BR-303 | Multi-turn context | Should Have |
| BR-304 | Ambiguity clarification | Should Have |

---

### BR-400 — Executive & Client Summaries

| ID | Requirement | Priority |
|----|------------|----------|
| BR-401 | Portfolio-level summaries | Must Have |
| BR-402 | Daily / weekly cadence | Must Have |
| BR-403 | Exec-ready language | Must Have |
| BR-404 | Highlight anomalies | Should Have |

---

### BR-500 — Data Access & Architecture

| ID | Requirement | Priority |
|----|------------|----------|
| BR-501 | Query underlying data layers | Must Have |
| BR-502 | Star schema primary source | Must Have |
| BR-503 | Compare schema vs source views | Must Have |
| BR-504 | Read-only access | Must Have |
| BR-505 | DEV environment only | Must Have |
| BR-506 | Evaluate Fabric Data Agent | Must Have |

---

### BR-600 — Data Dictionary

| ID | Requirement | Priority |
|----|------------|----------|
| BR-601 | AI-assisted data dictionary | Must Have |
| BR-602 | Map source views to schema | Must Have |
| BR-603 | Dictionary used as AI context | Must Have |
| BR-604 | 2–3 report groups for POC | Must Have |
| BR-605 | Replicable pattern | Should Have |

---

### BR-700 — Insight Quality

| ID | Requirement | Priority |
|----|------------|----------|
| BR-701 | Correlation-based influencing factors | Must Have |
| BR-702 | No hallucinated metrics | Must Have |
| BR-703 | Reference data dimensions | Must Have |
| BR-704 | Use ground-truth examples | Should Have |

---

### BR-800 — POC Demonstration

| ID | Requirement | Priority |
|----|------------|----------|
| BR-801 | End-to-end demo | Must Have |
| BR-802 | Field + executive use cases | Must Have |
| BR-803 | Five priority questions | Must Have |
| BR-804 | Data dictionary demo | Must Have |
| BR-805 | Hackathon presentation | Must Have |

---

### BR-900 — Non‑Functional Requirements

| ID | Requirement | Priority |
|----|------------|----------|
| BR-901 | Accurate, data-grounded AI output | Must Have |
| BR-902 | Acceptable response time | Should Have |
| BR-903 | No sensitive data retention | Must Have |
| BR-904 | External-facing professional tone | Must Have |
| BR-905 | Extensible architecture | Should Have |

---

## Current and Future Business Processes

### Current State — Field Agent Preparation

1. Log into Power BI via Orbit  
2. Filter dashboards  
3. Review trends and switches  
4. Identify talking points  
5. Manually construct narrative  
6. Enter meeting with inconsistent prep  

---

### Future State — AI‑Assisted Preparation

1. Open PIIQ AI app  
2. Select prescriber or drug  
3. Review AI-generated summary  
4. Ask follow-up questions  
5. Use narrative as talking guide  
6. Executives receive scheduled digests  

---

## Data and Reporting Requirements

| ID | Requirement |
|----|------------|
| DR-001 | Shipment fact + dimensions |
| DR-002 | ICD‑10 competitor comparison |
| DR-003 | Star + source views |
| DR-004 | Dictionary with definitions |
| DR-005 | Daily refreshed DEV data |
| DR-006 | Traceable summaries |
| DR-007 | Filter by drug, prescriber, geo, plan |
| DR-008 | Use report-to-dataset mapping |

---

## Benefits, Risks, and Constraints

### Quantitative Benefits
- Reduced pre-call prep time
- Increased quality interactions
- Improved consistency
- Higher platform engagement

### Qualitative Benefits
- Better commercial conversations
- Stronger subscription value
- Competitive differentiation
- Reusable AI foundation

### Risks and Mitigations

| Risk | Mitigation |
|----|------------|
| Hallucinated metrics | Data grounding and validation |
| Fabric unavailable | Custom agent fallback |
| User distrust | Data transparency |
| Incomplete dictionary | Scope to priority reports |
| Token limits | Confirm quotas |
| Security gaps | Single-manufacturer scope |
| Causality expectations | Align expectations |
| No ground truth | Stakeholder validation |

---

## Approval and Sign‑Off

| Name | Role | Status | Date |
|----|------|--------|------|
| TODO | Business Sponsor | Pending | |
| TODO | PIIQ Product Owner | Pending | |
| TODO | Data Engineering Lead | Pending | |
| TODO | ISE Engagement Lead | Pending | |
