---
title: PIIQ AI Data Product — Discovery Synthesis
description: Synthesized findings from discovery sessions held March 3–6, 2026, covering use case definition, data architecture, technical constraints, and open questions for the PIIQ AI hackathon.
author: BRD Builder
ms.date: 2026-03-10
ms.topic: reference
---

## Purpose

This document synthesizes key findings from three recorded discovery sessions conducted between March 3 and March 6, 2026, with the Optum PIIQ team. It serves as a consolidated reference for the BRD v2, technical planning, and hackathon preparation.

**Sessions covered:**

- March 3, 2026 — Initial scoping discussion
- March 5, 2026 — Pharmacy Instant IQ follow-up (use case deep dive)
- March 6, 2026 — PIIQ hackathon continuation (data architecture and access)

**Key participants:** Bharath SB (Optum data engineering), Varun Krishna Mudragada (Optum), Brij Singh (ISE), Mark D'Souza (ISE), Vidhya Shankar Venkatesan (ISE), Kartheek Palepu (ISE), Pinki Dutta (ISE)

---

## Use Case Definition

### Core Problem (Confirmed in Sessions)

Field agents (pharmaceutical manufacturer representatives) visit prescribers (doctors) to discuss drug performance. Before each visit, they have approximately **30 minutes** to review PIIQ dashboards, extract insights, and build talking points — a time-constrained, manual process.

The existing PIIQ Power BI dashboards surface summary-level data but do not surface **deeper analytical insights** or **explain why** performance changed. Genie (Databricks AI assistant) has been evaluated previously but could not answer reasoning or "why" questions satisfactorily.

### "PIIQ in Your Pocket" — Field Agent Use Case

- A standalone web-based chatbot or mobile-accessible application
- The agent pre-loads answers to a defined set of **priority questions** before the field agent's prescriber meeting
- The agent also supports **ad-hoc natural language queries** during or after the meeting
- The application does **not need to be integrated with Power BI dashboards** — stakeholders confirmed a standalone approach is acceptable and preferred for the POC

### Executive Insight Summary Use Case

- Daily or weekly AI-generated narrative summaries aggregating performance trends, anomalies, and recommended actions across a client's drug portfolio
- Targeted at pharmaceutical leadership and client account teams

---

## Priority Questions (Defined by Stakeholders)

The following question types were presented by the Optum team as priority items the AI agent must address. These form the basis for pre-configured queries.

### Share Report Questions

| # | Question |
|---|---|
| 1 | How has this drug performed over time — in isolation and versus the relevant market (competitor drugs within the same ICD-10 class)? |
| 2 | What events or changes occurred that explain the performance change over a given time period? |
| 3 | What actionable insights are available? What should the field agent do to increase market share? |
| 4 | For which states and prescribers are competitor drugs performing better than our drug? |

### Switch Report Questions

| # | Question |
|---|----------|
| 5 | How many patients switched from this drug to a competitor drug, and vice versa? |
| 6 | What factors may have influenced patient switching behavior? |

### Cross-Report Questions

| # | Question |
|---|----------|
| 7 | Why is drug performance declining or improving compared to the prior period? |
| 8 | What is the market share trend for a specific drug, therapeutic class, or geography? |

> **Note on Causality:** The team acknowledged that definitive causal explanation ("why this happened") is technically hard and may not be achievable from data alone. The agreed scope is **key influencing factors** analysis — identifying correlated conditions that preceded or accompanied the outcome. True causality requires domain expertise and historical context that data alone cannot provide.

---

## Data Architecture

### Layer 1 — Fact Dimensional Model (Star Schema)

- Used to power the PIIQ Power BI reports
- Approximately **12 fact tables** with associated dimension tables
- Main fact table: **Shipment** (~115 million records in the DEV environment, refreshed daily from 2025 onwards)
- Key reports driven by Shipment data: Share Report, Switch Report, Turnaround Time Report
- Star schema / semantic model documentation exists; field-level descriptions exist in **source views** (Layer 2) but are absent in the dimensional model — need to be mapped

### Layer 2 — Denormalized Source Views

- Source for the star schema dimensional model
- More tables, wider, fewer joins
- Contains the field descriptions that the dimensional model lacks
- Located in a separate catalog/workspace — requires separate access provisioning

### Platform

- DEV environment runs on **Microsoft Fabric** (Databricks + Delta Lake backend)
- Power BI is embedded inside an application called **Orbit** (Power BI Premium license)
- Data available: **2025 onwards**, refreshed daily

### Drug Taxonomy

- Competitor drug comparison uses **ICD-10 codes** (drug classification/therapeutic class)
- All drugs from all manufacturers are available to Optum as a PBM
- Manufacturer attestation governs which competitor drugs a specific manufacturer's field agent is allowed to view
- The semantic model already enforces **row-level security** scoping users to their authorized drug set

---

## Technical Architecture Direction

### Option A — Microsoft Fabric Data Agent (Preferred if Available)

- Generic AI agent built into Microsoft Fabric capable of handling natural language queries against any schema
- Closest analogy to Databricks Genie
- Status as of March 6: **Not confirmed as available** — Optum team was awaiting approval/enablement in their environment
- If available in DEV: use read-only access against the Fabric workspace

### Option B — Custom Domain-Specific Agent (Fallback)

- Build a custom AI agent scoped to the PIIQ schema
- Approach: Use VS Code + GitHub Copilot (GPT-5.x or Claude Opus 4.x model) to:
  1. Generate an AI-assisted data dictionary from existing source view metadata
  2. Build semantic understanding of the star schema
  3. Author a natural language query interface against the dimensional model or denormalized views
- More limited in generality than Fabric Data Agent but tailored to PIIQ-specific questions
- Can be built as a Python-based chatbot/API

### Recommended Approach for Hackathon

- Evaluate both options in parallel during day one
- If Fabric Data Agent is available, use it for rapid exploration
- Build the custom domain-specific agent as the primary deliverable, as it demonstrates a replicable, extensible AI engineering pattern
- Both options use **read-only** data access only — no writes to any data layer

---

## Technical Constraints

| Constraint | Detail |
|---|---|
| Access type | Read-only to all data environments |
| AI models available | GPT-5.x, Claude Opus 4.x via internal Azure AI gateway (not direct GitHub Copilot) |
| Development tool | VS Code + GitHub Copilot (GitHub Enterprise accounts, not personal) |
| Fabric Data Agent | Status TBC — may not be available in hackathon environment |
| Token/quota limits | To be confirmed by Optum team; affects feasibility of overnight agent runs |
| Data scope | DEV environment only; data from 2025 onwards |
| Report scope | POC targets 2–3 report groups (Share + Switch reports as priority) |
| Security layer | Manufacturer-level data isolation handled in semantic model; POC can assume single manufacturer context |
| Power BI integration | Not required; standalone application approach confirmed acceptable |
| Labelled ground truth | No existing sample responses; first implementation — team to define expected output format |

---

## Data Requirements for AI Agent

| Requirement | Status |
|---|---|
| Star schema / semantic model documentation | Available (shared as Excel mapping) |
| Report-to-dataset mapping | Available |
| Field-level descriptions for dimensional model | Not present — need to pull from source views or generate via AI |
| Sample "expected responses" for priority questions | Not available — to be created by Optum team or defined during hackathon |
| Denormalized source views | Available in separate catalog — access to be provisioned |
| ICD-10 drug classification reference | Available in dimensional model |

---

## Open Questions and Action Items

| Item | Owner | Status |
|---|---|---|
| Confirm Fabric Data Agent availability in DEV environment | Varun Krishna (Optum) | Open |
| Confirm GitHub Copilot token/quota limits for hackathon accounts | Bharath SB (Optum) | Open |
| Provision read-only access to denormalized source view catalog | Optum data team | Open |
| Provide star schema with field descriptions (from source views) | Bharath SB | In progress |
| Define expected response format / sample output for priority questions | Optum (check with stakeholder John) | Open |
| Confirm MFA setup for ISE team members accessing Optum systems | Pinki Dutta / Optum IT | Open |
| Confirm Fabric workspace access for ISE team (read-only) | Bharath SB / Optum | Open |
| Resolve which data layer is better for the AI agent: star schema vs denormalized views | ISE + Optum (evaluate both) | Open |

---

## Glossary

| Term | Definition |
|---|---|
| PIIQ | Pharmacy Instant IQ — Optum's externally facing pharmaceutical analytics product |
| Field Agent / Field Reimbursement Manager | Pharmaceutical manufacturer employee who visits doctors/prescribers to discuss drug performance |
| Prescriber | A licensed physician (MD/DO) who prescribes drugs and is the subject of field agent visits |
| PBM | Pharmacy Benefit Manager — Optum's role as administrator of drug benefits, giving it visibility across all drugs from all manufacturers |
| ICD-10 | International Classification of Diseases code — used here to group drugs by therapeutic class for competitor comparison |
| Genie | Databricks AI assistant previously evaluated for NL-to-SQL queries; found insufficient for "why" questions |
| Orbit | The web application in which PIIQ Power BI dashboards are embedded |
| Star Schema | Dimensional data model with a central fact table and surrounding dimension tables |
| Key Influencing Factors | Correlated conditions that precede or accompany an outcome, as distinct from definitive causal root cause |
| Fabric Data Agent | Microsoft Fabric's built-in AI agent capability for natural language queries against Fabric data |
