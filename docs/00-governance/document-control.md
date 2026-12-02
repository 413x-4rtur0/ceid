---
doc_id: GOV-004
title: Control of Documented Information
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Scrum Master
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.3.6 Information management"
iso_9001: "7.5 Documented information"
scrum: "Artifacts transparency"
---

# Control of Documented Information

## Rules
1. Every controlled document carries the YAML header (doc_id, version, status, owner, approver, last_reviewed, ISO refs).
2. **Git is the system of record**: history = revision log, PR review = approval, tags = baselines.
3. Status changes to `Approved` only via a PR approved by the listed `approver`.
4. Superseded documents are moved to `docs/99-archive/` with `status: Superseded` — never deleted.
5. The master list is `docs/README.md` (Document Register). Update it in the same PR.
6. Records (sprint reviews, audits, test reports) are **immutable once merged**; corrections are new records.

## Documents vs. records
| Kind | Changes? | Examples |
|------|----------|----------|
| Document (maintained) | Versioned | Plans, SRS, architecture, DoD |
| Record (retained) | Never edited after approval | Sprint review notes, test reports, audits, release notes |

## Retention
Records are retained for the supported life of the product + 2 major versions.
