---
title: "PIIQ AI Agent — Issues Index"
description: "Complete index of all 34 user story issues for the PIIQ AI Agent POC, organized by epic with priority, persona, and import instructions."
---

## Overview

This folder contains **34 individual issue files** for the PIIQ AI Agent Proof of Concept, covering the hackathon scope (March 10–13, 2026). Each file maps to one user story and is formatted for direct import into GitHub Issues.

**Scope basis:** PRD Section 4 "In Scope" — Agent Framework DevUI, Pre-configured Priority Question Set (Share + Switch Report), Ad-Hoc NL Query, Experiment 1 (Agenti NL2SQL), Experiment 2 (H-Star NL2SQL), 6-month data subset, Ground Truth Q&A pairs, Influencing factor analysis (correlation-based), Competitor drug comparison (ICD-10), Read-only access to Fabric DEV and Databricks delta tables.

---

## Epic Summary

| Epic   | Title                          | Stories | Must Have | Should Have | Primary Persona         |
|--------|--------------------------------|---------|-----------|-------------|-------------------------|
| EP-01  | Pre-Visit Field Preparation    | 7       | 5         | 2           | Field Manager           |
| EP-02  | Ad-Hoc Natural Language Query  | 5       | 4         | 1           | Field Manager           |
| EP-03  | Executive Insight Summaries    | 3       | 2         | 1           | Executive               |
| EP-04  | Data Layer & NL2SQL Engine     | 6       | 3         | 3           | ISE Engineer            |
| EP-05  | Data Dictionary & Schema       | 4       | 3         | 1           | ISE Engineer            |
| EP-06  | Ground Truth & Evaluation      | 4       | 2         | 2           | PIIQ Product / Data     |
| EP-07  | POC Demo & Validation          | 5       | 5         | 0           | Optum Stakeholder / All |
| **Total** |                             | **34**  | **24**    | **10**      |                         |

---

## Full Issue List

### EP-01 — Pre-Visit Field Preparation

| File                                               | Title                                              | Priority    | Persona         |
|----------------------------------------------------|----------------------------------------------------|-------------|-----------------|
| [US-101-pre-loaded-priority-question-answers.md](US-101-pre-loaded-priority-question-answers.md) | Pre-Loaded Priority Question Answers | Must Have | Field Manager |
| [US-102-drug-performance-over-time-pq001.md](US-102-drug-performance-over-time-pq001.md) | Drug Performance Over Time (PQ-001) | Must Have | Field Manager |
| [US-103-icd10-market-comparison-pq002.md](US-103-icd10-market-comparison-pq002.md) | ICD-10 Market Comparison (PQ-002) | Must Have | Field Manager |
| [US-104-patient-segmentation-pq003.md](US-104-patient-segmentation-pq003.md) | Patient Segmentation by Type (PQ-003) | Must Have | Field Manager |
| [US-105-performance-change-explanation-pq004.md](US-105-performance-change-explanation-pq004.md) | Performance Change Explanation (PQ-004) | Must Have | Field Manager |
| [US-106-actionable-field-recommendations-pq005.md](US-106-actionable-field-recommendations-pq005.md) | Actionable Field Recommendations (PQ-005) | Should Have | Field Manager |
| [US-107-under-indexing-states-prescribers-pq006.md](US-107-under-indexing-states-prescribers-pq006.md) | Under-Indexing States and Prescribers (PQ-006) | Should Have | Field Manager |

### EP-02 — Ad-Hoc Natural Language Query

| File                                               | Title                                              | Priority    | Persona         |
|----------------------------------------------------|----------------------------------------------------|-------------|-----------------|
| [US-201-free-text-adhoc-query.md](US-201-free-text-adhoc-query.md) | Free-Text Ad-Hoc Query Input | Must Have | Field Manager |
| [US-202-multi-turn-conversation-context.md](US-202-multi-turn-conversation-context.md) | Multi-Turn Conversation Context | Must Have | Field Manager |
| [US-203-ambiguous-query-clarification.md](US-203-ambiguous-query-clarification.md) | Ambiguous Query Clarification | Must Have | Field Manager |
| [US-204-out-of-scope-query-decline.md](US-204-out-of-scope-query-decline.md) | Out-of-Scope Query Decline | Must Have | Field Manager |
| [US-205-plain-language-non-causal-framing.md](US-205-plain-language-non-causal-framing.md) | Plain Language Non-Causal Framing | Should Have | Field Manager |

### EP-03 — Executive Insight Summaries

| File                                               | Title                                              | Priority    | Persona         |
|----------------------------------------------------|----------------------------------------------------|-------------|-----------------|
| [US-301-portfolio-executive-summary.md](US-301-portfolio-executive-summary.md) | Portfolio-Level Executive Summary | Must Have | Executive |
| [US-302-configurable-summary-cadence.md](US-302-configurable-summary-cadence.md) | Configurable Summary Cadence | Must Have | Executive |
| [US-303-anomaly-highlighting-executive-summaries.md](US-303-anomaly-highlighting-executive-summaries.md) | Anomaly Highlighting in Executive Summaries | Should Have | Executive |

### EP-04 — Data Layer & NL2SQL Engine

| File                                               | Title                                              | Priority    | Persona         |
|----------------------------------------------------|----------------------------------------------------|-------------|-----------------|
| [US-401-direct-data-query-no-powerbi.md](US-401-direct-data-query-no-powerbi.md) | Direct Data Query — No Power BI Dependency | Must Have | ISE Engineer |
| [US-402-experiment1-agenti-nl2sql.md](US-402-experiment1-agenti-nl2sql.md) | Experiment 1 — Agenti Multi-Agent NL2SQL Pipeline | Must Have | ISE Engineer |
| [US-403-experiment2-hstar-nl2sql.md](US-403-experiment2-hstar-nl2sql.md) | Experiment 2 — H-Star NL2SQL Reasoning Pipeline | Must Have | ISE Engineer |
| [US-404-schema-vs-source-view-evaluation.md](US-404-schema-vs-source-view-evaluation.md) | Star Schema vs. Denormalized Source View Evaluation | Should Have | ISE Engineer |
| [US-405-read-only-data-access-enforcement.md](US-405-read-only-data-access-enforcement.md) | Read-Only Data Access Enforcement | Should Have | ISE Engineer |
| [US-406-experiment-comparison-report.md](US-406-experiment-comparison-report.md) | Experiment 1 vs. Experiment 2 Comparison Report | Should Have | ISE Engineer |

### EP-05 — Data Dictionary & Schema

| File                                               | Title                                              | Priority    | Persona         |
|----------------------------------------------------|----------------------------------------------------|-------------|-----------------|
| [US-501-data-dictionary-construction.md](US-501-data-dictionary-construction.md) | AI-Assisted Data Dictionary Construction | Must Have | ISE Engineer |
| [US-502-source-view-field-extraction.md](US-502-source-view-field-extraction.md) | Source View Field Description Extraction | Must Have | ISE Engineer |
| [US-503-dictionary-as-agent-context.md](US-503-dictionary-as-agent-context.md) | Data Dictionary as Agent Context Input | Must Have | ISE Engineer |
| [US-504-replicable-dictionary-pattern.md](US-504-replicable-dictionary-pattern.md) | Replicable Dictionary Pattern Documentation | Should Have | ISE Engineer |

### EP-06 — Ground Truth & Evaluation

| File                                               | Title                                              | Priority    | Persona                 |
|----------------------------------------------------|----------------------------------------------------|-------------|-------------------------|
| [US-601-ground-truth-qa-pairs.md](US-601-ground-truth-qa-pairs.md) | Ground Truth Question-Answer Pairs | Must Have | PIIQ Product / Data Team |
| [US-602-reasoning-parameters-ground-truth.md](US-602-reasoning-parameters-ground-truth.md) | Reasoning Parameters per Ground Truth Example | Must Have | PIIQ Product / Data Team |
| [US-603-ground-truth-evaluation-run.md](US-603-ground-truth-evaluation-run.md) | Ground Truth Evaluation Run | Should Have | PIIQ Product / Data Team |
| [US-604-hallucination-check.md](US-604-hallucination-check.md) | Hallucination Check on All Responses | Should Have | PIIQ Product / Data Team |

### EP-07 — POC Demo & Validation

| File                                               | Title                                              | Priority    | Persona                 |
|----------------------------------------------------|----------------------------------------------------|-------------|-------------------------|
| [US-701-end-to-end-poc-flow.md](US-701-end-to-end-poc-flow.md) | End-to-End POC Flow Demonstration | Must Have | All (Demo Audience) |
| [US-702-field-agent-executive-use-cases-demo.md](US-702-field-agent-executive-use-cases-demo.md) | Field Agent and Executive Use Cases in Demo | Must Have | All (Demo Audience) |
| [US-703-all-6-pqs-answered-in-demo.md](US-703-all-6-pqs-answered-in-demo.md) | All 6 Priority Questions Answered in Demo | Must Have | Optum Stakeholder |
| [US-704-dictionary-construction-demonstrated.md](US-704-dictionary-construction-demonstrated.md) | Data Dictionary Construction Demonstrated | Must Have | Optum Stakeholder |
| [US-705-ai-narrative-vs-source-data-comparison.md](US-705-ai-narrative-vs-source-data-comparison.md) | AI Narrative vs. Source Data Comparison | Must Have | Optum Stakeholder |

---

## Importing to GitHub Issues

Once `gh` CLI is available, import all issues with:

```bash
# From the docs/issues directory
for file in US-*.md; do
  title=$(grep '^title:' "$file" | sed 's/title: "\(.*\)"/\1/')
  labels=$(grep '^labels:' "$file" -A 1 | tail -1 | tr -d '[]"' | sed 's/, /,/g' | xargs)
  gh issue create --title "$title" --body-file "$file" --label "$labels"
done
```

Or import individually via web: paste each `.md` file's body into the GitHub Issues "New Issue" form.

---

## Label Taxonomy

| Label Prefix   | Values                                                                                       |
|----------------|----------------------------------------------------------------------------------------------|
| `epic-`        | `epic-01` through `epic-07`                                                                  |
| `priority-`    | `priority-must-have`, `priority-should-have`                                                 |
| `persona-`     | `persona-field-manager`, `persona-executive`, `persona-ise-engineer`, `persona-piiq-product-team`, `persona-optum-stakeholder` |
| `scope-`       | `scope-agent-framework-devui`, `scope-priority-questions`, `scope-nl-query`, `scope-experiment-1-agenti`, `scope-experiment-2-hstar`, `scope-data-dictionary`, `scope-ground-truth`, `scope-competitor-comparison`, `scope-security`, `scope-poc-demo` |
