---
title: PIIQ AI Data Product — BRD v1 vs v2 Comparison
description: Side-by-side comparison of the PIIQ AI Data Product BRD v1 (product overview only) and BRD v2 (enriched with discovery session findings from March 3–6, 2026).
author: BRD Builder
ms.date: 2026-03-10
ms.topic: reference
---

## Overview

This document compares the two versions of the PIIQ AI Data Product Business Requirements Document.

| Dimension | v1 | v2 |
|---|---|---|
| Source basis | Product overview document only | Product overview + 3 discovery transcripts (Mar 3, 5, 6, 2026) |
| Business requirements | 20 (BR-001 – BR-020) | 34 (BR-101 – BR-905, across 9 sections) |
| Business objectives | 5 | 6 (+BO-6: key influencing factors) |
| Success metrics | 4 | 5 (+SM-4: priority question coverage) |
| Data requirements | 4 (DR-001 – DR-004) | 8 (DR-001 – DR-008) |
| Stakeholders | Generic roles | Named individuals per session participant |
| Risks identified | 4 | 8 |

**Reference documents:**

- [BRD v1](piiq-ai-data-product-brd.md)
- [BRD v2](piiq-ai-data-product-brd-v2.md)
- [Discovery Synthesis](../PIIQ-Discovery-Synthesis.md)

---

## Problem Statement

| | v1 | v2 |
|---|---|---|
| Specificity | General friction with dashboard interpretation | Quantified: **30-minute prep window** per prescriber visit |
| Prior art | Not mentioned | Names **Databricks Genie** as previously evaluated and found insufficient for reasoning questions |
| Root cause framing | Manual effort across large territories | Data-based, analytical skill-dependent inconsistency; inability to answer "why" questions specifically called out |

---

## Business Objectives

| ID | v1 | v2 | Change |
|---|---|---|---|
| BO-1 | Enable AI-driven prescriber-specific summaries before and during meetings | Enable summaries from a **standalone application** | Confirmed delivery model: standalone, not Power BI-integrated |
| BO-2 | Executive insight summaries on a recurring cadence | Same | No change |
| BO-3 | Validated POC aligned to **Power BI report output** | Validated POC answering **defined set of priority questions** | Power BI removed as validation benchmark; replaced by underlying data |
| BO-4 | Increase PIIQ adoption | Demonstrate **replicable, extensible AI agent engineering pattern** | Expanded scope: reuse value across Optum data products |
| BO-5 | Differentiate PIIQ through AI | Increase PIIQ platform adoption | Reprioritized |
| BO-6 | — | Surface **key influencing factors** (correlation-based; not causality) | Net new objective; captures stakeholder-aligned scope of "why" questions |

---

## Success Metrics

| ID | v1 | v2 | Change |
|---|---|---|---|
| SM-1 | Accuracy validated against Power BI output | All priority questions answered accurately in POC demo | Benchmark shifted from Power BI to defined question set |
| SM-2 | Reduction in prep time | Same | No change |
| SM-3 | Stakeholder trust rating | Positive stakeholder review at hackathon demo | More specific completion event |
| SM-4 | PIIQ engagement rate after launch | Coverage of **all defined priority questions** by POC completion | Replaced a post-launch metric with a verifiable POC milestone |
| SM-5 | — | PIIQ platform engagement rate post-launch | Moved to SM-5; deferred to post-POC |

---

## Scope Changes

### Added to Scope in v2

| Item | Source |
|---|---|
| Standalone web/mobile chatbot delivery model (no Power BI dependency) | Stakeholder confirmation in March 5 session |
| Ad-hoc natural language query support beyond pre-configured questions | March 5 and March 6 sessions |
| Evaluation of Fabric Data Agent vs custom domain-specific agent approaches | March 6 session |
| AI-assisted data dictionary construction from source view metadata | March 6 session |
| Competitor drug comparison using ICD-10 therapeutic class codes | March 5 session |
| Key influencing factors analysis (in place of causality) | March 3 and March 5 sessions |
| Query against star schema dimensional model and/or denormalized source views | March 5 and March 6 sessions |

### Moved Out of Scope in v2

| Item | Reason |
|---|---|
| Power BI dashboard integration | Stakeholders confirmed standalone approach is acceptable and preferred |
| Definitive root cause / causality analysis | Acknowledged as technically infeasible from data alone; domain expertise required |
| Validation against Power BI report visuals | Validation now done against underlying PIIQ data directly |

---

## Stakeholders

### v1 — Generic Roles

- Field reimbursement teams
- Account teams
- Pharmaceutical leadership
- PIIQ product team
- Data / AI engineering
- Pharmaceutical manufacturers (external)
- Prescribers (external)
- Practice administrators (external)

### v2 — Named Individuals (Added)

| Name | Organization | Role |
|---|---|---|
| Bharath SB | Optum | Data engineering lead; schema and data access owner |
| Varun Krishna Mudragada | Optum | Product owner; data platform access |
| Brij Singh | ISE | Technical lead; schema semantics, data agent architecture |
| Mark D'Souza | ISE | Engagement lead; AI development strategy, GitHub Copilot tooling |
| Vidhya Shankar Venkatesan | ISE | Engineer; data retrieval and context building |
| Kartheek Palepu | ISE | Engineer; question design and summary generation |
| Pinki Dutta | ISE | Engagement coordinator; discovery facilitation |

---

## Business Requirements — Section-by-Section

### Sections present in v1 only

None. All v1 requirement categories are either preserved or superseded in v2.

### Sections present in v2 only

| Section | IDs | Description |
|---|---|---|
| Application and Delivery | BR-101 – BR-104 | Standalone chatbot; mobile access; no Power BI dependency; user drug scope enforcement |
| Data Access and Query Architecture | BR-501 – BR-506 | Direct data layer queries; star schema vs denormalized evaluation; Fabric Agent vs custom agent; read-only constraint |
| Data Dictionary and Schema Semantics | BR-601 – BR-605 | AI-assisted dictionary from source view metadata; replicable pattern for other products |

### Requirements retained with significant changes

| v1 ID | v1 Summary | v2 ID | v2 Change |
|---|---|---|---|
| BR-001 | Generate prescriber-specific narrative summaries | BR-201 | Same intent; adds pre-loaded context for pre-meeting use |
| BR-002 | Summaries include trends, access barriers, discussion themes | BR-202 | Replaced with 5 specific priority question types from stakeholder sessions |
| BR-003 | Generate executive/client insight summaries | BR-401 | Same intent; adds anomaly detection since prior period |
| BR-009 | Validate against Power BI report output | BR-702 | Validation now against underlying data; Power BI no longer the benchmark |
| BR-011 | Data confidentiality — no cross-client data exposure | BR-104, BR-205 | Split: user drug scope enforcement (BR-104) and competitor data attestation (BR-205) |
| BR-016 | Comparison view between AI narrative and Power BI | BR-805 | Replaced: comparison is now AI narrative vs underlying data evidence, not Power BI visuals |

### Net new requirements in v2 (no v1 equivalent)

| ID | Requirement summary |
|---|---|
| BR-103 | Support both pre-configured flows and ad-hoc queries from the same interface |
| BR-207 | Explain what changed and surface key influencing factors; avoid implying definitive causality |
| BR-208 | New pre-configured question types addable without architectural changes |
| BR-301 | Accept ad-hoc natural language queries and return data-grounded answers |
| BR-302 | Decline to answer queries outside the user's authorized drug scope |
| BR-303 | Support multi-turn conversational follow-up with session context |
| BR-304 | Prompt for clarification when a query is ambiguous |
| BR-404 | Executive summaries flag anomalies since the prior summary period |
| BR-503 | Evaluate star schema vs denormalized source views for AI query generation |
| BR-506 | Evaluate Fabric Data Agent; use custom domain-specific agent as fallback |
| BR-601 | Construct AI-assisted data dictionary from star schema and source view metadata |
| BR-603 | Use data dictionary as context input to the AI agent |
| BR-701 | Surface key influencing factors; do not assert definitive causality |
| BR-704 | Use labelled ground truth examples (if provided) to tune AI output quality |
| BR-804 | POC must demonstrate the AI-assisted data dictionary construction technique |
| BR-904 | AI output must use professional tone appropriate for client-facing interactions |
| BR-905 | Architecture must be extensible to additional report groups and question types |

---

## Risks — New in v2

| Risk | Mitigation |
|---|---|
| Fabric Data Agent unavailable in hackathon DEV environment | Build custom domain-specific agent as primary deliverable |
| Data dictionary construction incomplete before hackathon | Scope to 2–3 priority report groups; use AI-assisted techniques to accelerate |
| Token/quota limits restrict overnight agent experimentation | Confirm limits before hackathon; design experiment scope accordingly |
| Manufacturer data isolation not enforced in POC | Scope POC to single manufacturer context; document production requirement separately |
| No labelled ground truth for evaluation | Define expected output format on hackathon day one; use stakeholder review for qualitative validation |

---

## Summary

**v1** established the conceptual *what* — suitable for initial stakeholder alignment based on the product overview document alone.

**v2** reflects *ground truth from the client*, incorporating three discovery sessions. The primary changes are:

1. **Delivery model confirmed**: standalone chatbot, no Power BI integration required
2. **Priority questions defined**: 5 specific question types derived from stakeholder sessions replace generic "insights and summaries" language
3. **Data architecture grounded**: 12 fact tables, Shipment fact (115M rows), two data layers (star schema + denormalized), Fabric/DEV environment
4. **Causality scoped out**: replaced with key influencing factors (correlation-based analysis)
5. **Agent architecture decision framed**: Fabric Data Agent (preferred if available) vs custom domain-specific agent (primary deliverable)
6. **Data dictionary requirement added**: AI-assisted construction from source view metadata is a new explicit deliverable
7. **Named stakeholders and owners**: action items and design decisions traceable to named individuals
