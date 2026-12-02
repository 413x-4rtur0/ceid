---
doc_id: REL-001
title: Release & Transition Process
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Developers
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.4.10 Transition; 6.3.5 Configuration management"
iso_9001: "8.5.1 Controlled conditions; 8.6 Release of products and services"
scrum: "Increment; Release"
---

# Release & Transition Process

## Release checklist (G4)
- [ ] All stories in milestone meet DoD; Sprint Review accepted
- [ ] V&V report written and approved
- [ ] No open Sev-1/Sev-2; SCA shows no critical CVEs
- [ ] Traceability matrix updated; CHANGELOG generated
- [ ] Release artefacts built in CI from the tag — signed and with an SBOM (CycloneDX/SPDX) where the product ships binaries
- [ ] Annotated tag `vX.Y.Z`; release notes in `release-notes/`
- [ ] PO approval recorded on the release PR

## How to release
1. `CHANGELOG.md`: rename `[Unreleased]` to `[X.Y.Z] - YYYY-MM-DD`, open a new `[Unreleased]`.
2. Write `release-notes/vX.Y.Z.md` and `../04-verification-validation/test-reports/vX.Y.Z-vv-report.md`.
3. Merge to `main`, then `make release V=X.Y.Z` — `scripts/release.sh` re-checks this list
   (clean tree, `main`, changelog section, release notes, V&V report, `make check`) and creates
   the annotated tag. It never pushes.
4. `git push origin main vX.Y.Z` — `.github/workflows/release.yml` publishes the GitHub Release
   from the release notes. Deployment steps and environments: `deploy/README.md`.
