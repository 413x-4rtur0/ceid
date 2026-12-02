---
doc_id: VV-001
title: Verification & Validation Strategy
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Developers
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.4.9 Verification; 6.4.11 Validation; 6.4.8 Integration"
iso_9001: "8.3.4 D&D controls; 8.6 Release; 8.7 Nonconforming outputs"
scrum: "Definition of Done; Sprint Review"
---

# Verification & Validation Strategy

Testing aligns with ISO/IEC/IEEE 29119 concepts.

| Level | Scope | Where | Gate |
|-------|-------|-------|------|
| Unit | Logic of one module, no I/O | `tests/unit/` | G2 PR |
| Integration | Modules together and against real external systems | `tests/integration/` | G2 PR |
| System / E2E | User flows, smoke | `tests/e2e/` | G3 Sprint |
| Non-functional | NFRs of the SRS (performance, reliability …) | `tests/` (add a folder per kind) | G4 Release |
| Security | SAST, SCA, abuse cases | CI | G4 Release |
| Validation | Stakeholder acceptance in Sprint Review | `docs/06-agile/sprints/` | G3 |

**Verification** = "built it right" (tests vs. SRS). **Validation** = "built the right thing"
(Sprint Review with stakeholders, recorded per sprint).

`make test` runs every `tests/**/test-*.sh` and `tests/run.sh`; wire the project's own test
runner into the `test` target of the `Makefile` once the toolchain is chosen (ADR-0002).

Reports: `test-reports/vX.Y.Z-vv-report.md` per release (record).
