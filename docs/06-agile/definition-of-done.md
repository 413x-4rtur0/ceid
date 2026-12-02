---
doc_id: AGL-002
title: Definition of Done
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Scrum Master
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.3.8 Quality assurance; 6.4.9 Verification"
iso_9001: "8.3.4 D&D controls; 8.6 Release"
scrum: "Definition of Done (Increment commitment)"
---

# Definition of Done

An increment is Done when **all** apply:
- [ ] Code reviewed and merged to `main` via PR; CI green (`make check`)
- [ ] Unit + integration tests added/updated
- [ ] No new compiler/linter/SAST warnings; no new critical/high SCA findings
- [ ] Acceptance criteria demonstrated; PO accepted
- [ ] Traceability matrix row updated (FR ↔ story ↔ test)
- [ ] User-facing docs / help and CHANGELOG entry updated
- [ ] ADR written for any significant design decision
- [ ] No fake/demo data paths in production code
- [ ] Non-functional requirements (SRS NFRs) not regressed
