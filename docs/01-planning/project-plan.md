---
doc_id: PLN-001
title: Software Development Plan (Agile)
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Scrum Master
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.2.1 Life cycle model management; 6.3.1 Project planning; 6.3.2 Project assessment & control"
iso_9001: "6.3 Planning of changes; 8.1 Operational planning; 8.3.2 D&D planning"
scrum: "Sprint Planning; Daily Scrum"
---

# Software Development Plan (Agile)

## Life-cycle model
Iterative-incremental **Scrum** with 2-week Sprints. ISO/IEC/IEEE 12207 processes are not
phases — they run *inside every Sprint* at the depth the increment needs (12207 Annex on
tailoring). Tailoring decisions are recorded as ADRs.

## Cadence
| Event | Timebox | 12207 process | ISO 9001 | Output record |
|-------|---------|---------------|----------|---------------|
| Backlog refinement | ≤10 % capacity | 6.4.2 / 6.4.3 requirements | 8.2.2, 8.3.3 | Updated stories meeting DoR |
| Sprint Planning | 4 h | 6.3.1 Project planning | 8.1, 8.3.2 | `sprints/S-NN/sprint-plan.md` |
| Daily Scrum | 15 min | 6.3.2 Assessment & control | 9.1.1 | (not recorded) |
| Sprint Review | 2 h | 6.4.11 Validation | 8.3.4 D&D review | `sprints/S-NN/sprint-review.md` |
| Sprint Retrospective | 1.5 h | 6.2.1 LC model mgmt | 10.3 Continual improvement | `sprints/S-NN/retrospective.md` |
| Release | per milestone | 6.4.10 Transition | 8.6 Release | `05-release-operations/release-notes/` |

## Roadmap (Product Goal → milestones)
| Milestone | Outcome | Exit criterion |
|-----------|---------|----------------|
| M0 Foundation | Repo, CI, toolchain decided | CI green, ADR-0002 (language/toolchain) accepted |
| M1 MVP | *(first usable increment)* | Must-have FRs verified |
| M2 *(name)* | | V&V report approved |
