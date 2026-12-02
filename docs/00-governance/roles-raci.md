---
doc_id: GOV-003
title: Roles, Responsibilities & RACI
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Scrum Master
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.2.4 Human resource management"
iso_9001: "5.3 Roles, responsibilities & authorities; 7.2 Competence"
scrum: "Scrum Team accountabilities"
---

# Roles, Responsibilities & RACI

## Accountabilities
| Scrum accountability | QMS role mapping | Authority |
|----------------------|------------------|-----------|
| Product Owner | Requirements owner, release approver, document approver | Orders backlog, accepts increments |
| Scrum Master | Process owner (life-cycle model), QA facilitator | Owns DoD/DoR evolution, runs retros |
| Developers | Design, implementation, verification | Own the Sprint Backlog & technical decisions (ADRs) |
| Quality Lead *(hat, may rotate)* | Internal auditor, NCR/CAPA owner | Must not audit own work |

## RACI (R=Responsible, A=Accountable, C=Consulted, I=Informed)
| Activity | PO | SM | Dev | QL |
|----------|----|----|-----|----|
| Backlog ordering | A/R | C | C | I |
| Requirements & acceptance criteria | A | I | R | C |
| Architecture decisions (ADR) | C | I | A/R | C |
| Definition of Done | C | A | R | C |
| Release approval | A | I | R | C |
| Internal audit | I | C | C | A/R |
| Management review | A | R | C | R |
| NCR / CAPA | I | C | R | A |

## Competence records
Track the skills matrix (domain, language/toolchain, platforms, security) in
`docs/07-quality-records/competence-matrix.md` when the team grows beyond one person.
