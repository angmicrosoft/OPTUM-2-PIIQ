---
title: PIIQ AI Data Product — Business Requirements Document
description: Business requirements for layering Generative AI onto the Pharmacy Instant IQ (PIIQ) analytics platform to produce contextual, role-specific narratives for field and account teams.
author: BRD Builder
ms.date: 2026-03-10
ms.topic: reference
---

## Business Context and Background

Pharmacy Instant IQ (PIIQ) is an externally facing analytics product that provides pharmaceutical manufacturers with near real-time visibility into drug performance across the Optum pharmacy ecosystem. It surfaces prescriber-level, geography-level, and plan-level utilization data to support commercial teams in understanding how their products perform in market.

PIIQ is actively used by field reimbursement teams, account teams, and pharmaceutical leadership. These users represent the primary commercial interface between pharmaceutical manufacturers and the prescribers, practice administrators, and plan stakeholders who influence prescribing behavior.

Despite PIIQ's analytical depth, users face a consistent workflow friction: translating structured dashboard data into clear, contextual talking points requires manual effort, domain knowledge, and time — resources that are often scarce in the field.

## Problem Statement and Business Drivers

### Problem Statement

PIIQ delivers rich, high-value analytics, but users experience significant friction when interpreting dashboards quickly or translating metrics into concrete actions. Field and account teams must manually review dashboards before every prescriber interaction, interpret trends, identify relevant insights, and construct talking points — a process that is both time-intensive and inconsistent across the salesforce.

This challenge is amplified when teams manage large territories with many prescribers, increasing the preparation burden and reducing the quality of individualized engagement.

### Business Drivers

* **Operational efficiency** — Reducing manual pre-call preparation time frees capacity for higher-value activities and increases the number of quality prescriber interactions per representative.
* **Competitive differentiation** — AI-augmented analytics layers a differentiating capability on top of existing PIIQ data, positioning Optum as an innovation leader among pharmaceutical analytics vendors.
* **Adoption and retention** — Lowering the cognitive load of interpreting PIIQ data increases platform utilization and reinforces subscriber value, supporting renewal and expansion.
* **Prescriber engagement quality** — Enabling field teams to walk into every meeting with context-specific, prescriber-ready summaries improves conversation quality and outcomes.

## Business Objectives and Success Metrics

### Business Objectives

| ID   | Objective                                                                                       | Priority |
|------|-------------------------------------------------------------------------------------------------|----------|
| BO-1 | Enable field and account teams to generate AI-driven, prescriber-specific summaries from PIIQ data before and during meetings | Must Have |
| BO-2 | Enable pharmaceutical leadership and clients to receive AI-generated executive insight summaries on a recurring cadence | Must Have |
| BO-3 | Produce a validated, working POC demonstration that generates AI summaries aligned with existing Power BI report output | Must Have |
| BO-4 | Increase adoption of the PIIQ platform by reducing preparation friction for end users | Should Have |
| BO-5 | Differentiate the PIIQ product through AI-augmented analytics capabilities | Should Have |

### Success Metrics

| ID    | Metric                                                                              | Baseline       | Target                      |
|-------|-------------------------------------------------------------------------------------|----------------|-----------------------------|
| SM-1  | AI-generated summary accuracy validated against Power BI report output              | N/A (new)      | Alignment confirmed via POC |
| SM-2  | Reduction in manual pre-call preparation time for field representatives             | TBD            | Measurable reduction        |
| SM-3  | Stakeholder trust and actionability rating for AI-generated narratives              | TBD            | Positive stakeholder feedback |
| SM-4  | PIIQ platform engagement rate following AI feature introduction                     | Current baseline | Increase post-launch       |

## Stakeholders and Roles

### Internal Stakeholders

| Stakeholder                      | Role in Initiative                                                                           | Impact Level |
|----------------------------------|----------------------------------------------------------------------------------------------|--------------|
| Field Reimbursement Teams        | Primary end users of AI-generated prescriber summaries; drive adoption and provide feedback  | High         |
| Account Teams                    | Primary end users of AI-generated prescriber and account summaries; influence client outcomes | High         |
| Pharmaceutical Leadership        | Consumers of executive insight summaries; sponsor or evaluate the AI capability              | High         |
| PIIQ Product Team                | Owns the underlying analytics platform; governs data access and UI integration               | High         |
| Data Engineering / AI Engineering | Builds and validates the AI summary generation pipeline                                      | High         |

### External Stakeholders

| Stakeholder                     | Role in Initiative                                                                             | Impact Level |
|---------------------------------|------------------------------------------------------------------------------------------------|--------------|
| Pharmaceutical Manufacturers    | Clients who subscribe to PIIQ; ultimate beneficiaries of AI-generated intelligence             | High         |
| Prescribers                     | Subject of AI-generated summaries; indirectly affected through improved field engagement       | Medium       |
| Practice Administrators         | Engage with field teams; benefit indirectly from better-prepared representatives               | Low          |

## Scope

### In Scope

* AI-generated, prescriber-specific narrative summaries derived from PIIQ structured analytics data
* AI-generated executive and client insight summaries at configurable daily or weekly cadences
* Integration with or validation against existing PIIQ Power BI report data
* A working POC demonstration covering at least one end-to-end summary generation flow

### Out of Scope

* Modifications to core PIIQ data ingestion pipelines or pharmacy claims processing
* Real-time synchronization of AI summaries with live dashboard data (POC phase)
* Direct prescriber-facing AI features or consumer-oriented outputs
* Full production deployment; this initiative covers POC and validation only

## Business Requirements

### Functional Requirements

#### AI Summary Generation

| ID     | Requirement                                                                                                                         | Linked Objective | Priority   |
|--------|-------------------------------------------------------------------------------------------------------------------------------------|------------------|------------|
| BR-001 | The system shall generate AI-driven narrative summaries for individual prescribers based on available PIIQ utilization and performance data. | BO-1             | Must Have  |
| BR-002 | Prescriber-specific summaries shall include recent performance trends, potential access or utilization changes, and suggested discussion themes relevant to the prescriber's context. | BO-1             | Must Have  |
| BR-003 | The system shall generate executive or client-level insight summaries that aggregate key trends, anomalies, and high-priority actions across a client's PIIQ data. | BO-2             | Must Have  |
| BR-004 | Executive summaries shall be configurable for daily or weekly generation cadence. | BO-2             | Must Have  |
| BR-005 | AI-generated summaries shall be expressed in plain, non-technical language appropriate for field conversations and executive briefings. | BO-1, BO-2       | Must Have  |
| BR-006 | Summaries shall highlight *why* performance has changed, not only *what* has changed, providing causal or contextual framing where supported by the data. | BO-1             | Must Have  |
| BR-007 | The system shall support role-based narrative outputs, producing field-facing summaries distinct from executive-facing summaries. | BO-1, BO-2       | Must Have  |

#### Data and Validation

| ID     | Requirement                                                                                                                         | Linked Objective | Priority   |
|--------|-------------------------------------------------------------------------------------------------------------------------------------|------------------|------------|
| BR-008 | The POC shall consume structured PIIQ analytics data as the primary input for AI summary generation. | BO-3             | Must Have  |
| BR-009 | The system shall validate AI-generated summary content against the corresponding Power BI report data to confirm accuracy and alignment. | BO-3             | Must Have  |
| BR-010 | Summaries shall focus on the most actionable insights for the specific prescriber or account, filtering noise from less relevant data points. | BO-1             | Must Have  |
| BR-011 | The system shall preserve data confidentiality by ensuring AI outputs do not expose information about one client or prescriber to unauthorized users. | BO-3             | Must Have  |

#### User Experience

| ID     | Requirement                                                                                                                         | Linked Objective | Priority   |
|--------|-------------------------------------------------------------------------------------------------------------------------------------|------------------|------------|
| BR-012 | Field and account team users shall be able to retrieve a prescriber-specific summary without navigating multiple dashboards. | BO-1, BO-4       | Must Have  |
| BR-013 | The AI summary interface shall support retrieval by prescriber identifier, geography, or plan context as available in PIIQ. | BO-1             | Should Have |
| BR-014 | Users shall be able to access summaries in a format suitable for pre-meeting review and in-meeting reference. | BO-1             | Should Have |

#### POC Demonstration

| ID     | Requirement                                                                                                                         | Linked Objective | Priority   |
|--------|-------------------------------------------------------------------------------------------------------------------------------------|------------------|------------|
| BR-015 | The POC shall demonstrate at least one complete end-to-end flow: from PIIQ data input to AI-generated summary output. | BO-3             | Must Have  |
| BR-016 | The POC demonstration shall include a comparison view between the AI-generated narrative and the corresponding Power BI report output. | BO-3             | Must Have  |
| BR-017 | The POC shall generate summaries for both the field use case ("PIIQ in Your Pocket") and the executive use case. | BO-3             | Must Have  |

### Non-Functional Requirements

| ID     | Requirement                                                                                                                         | Linked Objective | Priority   |
|--------|-------------------------------------------------------------------------------------------------------------------------------------|------------------|------------|
| BR-018 | AI-generated summaries shall be accurate and trustworthy, with content verifiably grounded in the underlying PIIQ data. | BO-3             | Must Have  |
| BR-019 | Summary generation shall complete within a response time acceptable for pre-meeting preparation workflows (specific SLA to be defined in technical design). | BO-1             | Should Have |
| BR-020 | The system shall not retain or log sensitive prescriber or pharmaceutical manufacturer data beyond what is required for summary generation. | BO-3             | Must Have  |

## Current and Future Business Processes

### Current State

Before meetings with prescribers or clients, field and account team members:

1. Log in to PIIQ and navigate to relevant dashboards.
2. Manually review utilization trends, access barriers, and performance changes.
3. Identify which data points are relevant for the specific prescriber or account.
4. Construct talking points and narratives in their own words.
5. Carry those notes into the meeting alongside or instead of dashboard access.

This process is repeated across every prescriber interaction, creating cumulative preparation overhead — particularly for representatives supporting large territories.

### Future State

With AI-augmented PIIQ capabilities, field and account team members:

1. Search or select a prescriber or account within the PIIQ AI interface.
2. Receive an AI-generated summary that highlights relevant trends, changes, and suggested discussion themes.
3. Review the summary before the meeting or reference it during the meeting.
4. Focus the conversation on high-value dialogue rather than data navigation.

Executive and client stakeholders receive recurring AI-generated insight digests without requiring manual report interpretation.

## Data and Reporting Requirements

| ID     | Requirement                                                                                                            |
|--------|------------------------------------------------------------------------------------------------------------------------|
| DR-001 | AI summary generation shall consume PIIQ structured analytics data including prescriber-level, geography-level, and plan-level utilization metrics. |
| DR-002 | The system shall reference existing Power BI reports as the validation benchmark for AI-generated summary accuracy. |
| DR-003 | Audit or traceability mechanism shall link each AI-generated summary to the underlying data snapshot used for generation. |
| DR-004 | Summary generation inputs shall support data as recent as the current PIIQ near-real-time feed allows. |

## Benefits and High-Level Economics

### Quantitative Benefits

* Reduction in manual pre-call preparation time per field representative
* Increased number of prescriber interactions per representative per period
* Higher PIIQ platform engagement and utilization rates

### Qualitative Benefits

* Improved quality and consistency of prescriber conversations across the salesforce
* Stronger client perceived value from the PIIQ subscription
* Competitive differentiation for Optum in the pharmaceutical analytics market
* Reduced cognitive load on field teams, enabling focus on relationship and outcome

### Risk and Constraints

| Risk                                                                            | Mitigation                                                     |
|---------------------------------------------------------------------------------|----------------------------------------------------------------|
| AI-generated summaries contain inaccurate or misleading information             | Validation gate against Power BI report data before delivery   |
| Prescriber data included in summaries violates data usage constraints           | Data access governance review prior to POC build               |
| Field teams distrust AI-generated content and revert to manual preparation      | Include trust-building mechanisms: source transparency, accuracy validation |
| POC scope expands beyond hackathon timeline                                     | Limit POC to defined use cases; defer production hardening     |

## Approval and Sign-Off

| Name | Role | Status | Date |
|------|------|--------|------|
| TODO | Business Sponsor | Pending | |
| TODO | PIIQ Product Owner | Pending | |
| TODO | Data / AI Engineering Lead | Pending | |
