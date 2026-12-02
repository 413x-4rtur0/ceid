---
doc_id: PLN-004
title: Software Quality Assurance Plan
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Quality Lead
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.3.8 Quality assurance; 6.2.5 Quality management"
iso_9001: "8.3.4 D&D controls; 9.1 Monitoring & measurement"
scrum: "Definition of Done"
---

# Software Quality Assurance Plan

## Quality gates
| Gate | When | Criteria | Evidence |
|------|------|----------|----------|
| G1 Ready | Before sprint commit | Definition of Ready | Issue checklist |
| G2 Merge | Each PR | CI green, review approved, DoD items for the change | PR record |
| G3 Increment | Sprint Review | Sprint Goal & acceptance criteria demonstrated | Sprint review record |
| G4 Release | Before tag | Release checklist, V&V report, no open Sev-1/2, SCA clean | Release record |

## Reviews
Code review (every PR), design review (ADR PR), document review (doc PR), independent
internal audit (quarterly, see `07-quality-records/internal-audits/`).

## Static & dynamic analysis
Warnings as errors, linters/formatters (`make lint`), SAST (CodeQL), SCA (dependency scanning,
Dependabot), and — where the product parses untrusted input — fuzzing of those parsers.
