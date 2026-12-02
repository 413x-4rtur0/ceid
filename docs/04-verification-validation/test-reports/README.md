---
doc_id: VV-002
title: Test Reports (records)
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Developers
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.4.9 Verification"
iso_9001: "8.6 Release of products; 7.5.3 Records"
scrum: "Increment evidence"
---

# Test Reports (records)

One file per release: `vX.Y.Z-vv-report.md` containing: build ID/commit, environment matrix,
pass/fail by level, requirements coverage (from traceability matrix), open defects, verdict,
approver. Immutable once merged.
