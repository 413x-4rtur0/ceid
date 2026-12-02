---
doc_id: PLN-005
title: Measurement Plan
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Scrum Master
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.3.7 Measurement"
iso_9001: "9.1.1 Monitoring, measurement, analysis & evaluation; 9.1.3 Analysis"
scrum: "Sprint Review; Retrospective"
---

# Measurement Plan

| Metric | Information need | Collection | Frequency | Threshold / action |
|--------|-----------------|------------|-----------|-------------------|
| Velocity / throughput | Forecasting | Issue tracker | Sprint | Trend only — never a target |
| Sprint Goal success rate | Predictability (QO-2) | Sprint review | Sprint | < 80 % → retro action |
| Lead time (issue → merged) | Flow | Git/issue data | Sprint | Rising 3 sprints → retro |
| Escaped defects | Quality (QO-1) | Bugs labelled `escaped` | Release | > 0 → NCR + CAPA |
| Requirements verified | Verification depth (QO-3) | Traceability matrix | Release | < 100 % blocks release |
| Open CVEs | Supply chain (QO-4) | SCA | Weekly | Critical → release block |
