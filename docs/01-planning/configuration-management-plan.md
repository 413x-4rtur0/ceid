---
doc_id: PLN-003
title: Configuration Management Plan
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Developers
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.3.5 Configuration management"
iso_9001: "7.5.3 Control of documented information; 8.5.2 Identification & traceability; 8.5.6 Control of changes"
scrum: "Increment; Definition of Done"
---

# Configuration Management Plan

## Configuration items (CIs)
Source (`src/`), tests (`tests/`), build scripts (`build/`, `scripts/`), CI (`.github/workflows/`),
controlled docs (`docs/`), third-party dependency manifests and lockfiles, signing configuration.

## Branching & baselines
- Trunk-based: `main` is always releasable; short-lived branches `feat/<issue>-slug`, `fix/<issue>-slug`, `docs/<slug>`.
- Every change via PR; ≥1 review; CI green; linked issue (traceability, §8.5.2).
- **Baselines** = annotated tags `vMAJOR.MINOR.PATCH` (SemVer). Each tag has release notes + V&V record.
- Commits follow Conventional Commits (`feat:`, `fix:`, `docs:` …) → changelog generation.

## Change control (ISO 9001 §8.3.6 / §8.5.6)
Change request = GitHub issue. Impact recorded in PR template (requirements, tests, docs, risk).
Changes to Approved docs bump `version` and reset `status` to In Review.

## Status accounting & audits
`CHANGELOG.md`, release notes, and the traceability matrix are the status accounting.
Functional/physical configuration audit is part of the release checklist.
