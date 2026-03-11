---
title: "[US-303] Anomaly Highlighting in Executive Summaries"
epic: "EP-03 — Executive Insight Summaries"
priority: "Should Have"
persona: "Pharmaceutical Executive / Leader"
labels: ["epic-03", "priority-should-have", "persona-executive", "scope-executive-summaries", "scope-influencing-factors"]
---

## User Story

**As a** Pharmaceutical Executive / Leader,
**I want** the AI summary to highlight newly detected anomalies or significant performance shifts since the last summary,
**so that** I can focus my attention on what changed rather than re-reading stable information.

## Background / Context

An executive reading a weekly digest does not need to re-read everything — they need to know what changed since last time. Anomaly detection surfaces significant performance shifts (shipment count changes, market share movements, competitor activity spikes) that exceed a threshold since the prior summary period.

This is a differential summary capability: comparing the current period against the previous period and flagging what stands out. It builds on the portfolio summary (US-301) and adds a "what's new / what changed" layer.

## Scope

- Anomaly detection operates on the 6-month data subset in period-over-period comparison mode
- Threshold-based detection (e.g., > X% change in a metric)
- At least one anomaly detection example demonstrable in POC
- Works in conjunction with the scheduled cadence (US-302)

## Acceptance Criteria

- [ ] Anomalies are flagged when performance changes exceed a threshold since the prior period
- [ ] At least one anomaly detection example is demonstrable in POC (FR-403)
- [ ] Anomalies are framed with data context: what changed, by how much, over what period
- [ ] Anomaly framing uses correlation language — not causal claims (FR-207)

## Definition of Done

- [ ] Anomaly detection example demonstrated in hackathon POC
- [ ] Threshold logic documented (what constitutes an anomaly in this context)
- [ ] Framing reviewed for appropriate correlation language

## Linked PRD Requirements

| Type       | ID       | Description                                                   |
|------------|----------|---------------------------------------------------------------|
| Goal       | G-005    | Surface key influencing factors (correlation-based)           |
| Goal       | G-006    | Enable executive portfolio-level insight summaries            |
| Functional | FR-403   | Anomaly detection highlighting in executive summaries         |
| Functional | FR-207   | Key influencing factors — correlation framing                 |
