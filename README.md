# CEID

Centro de Emprendimiento e Innovación Digital

Developed with Scrum inside a QMS aligned to **ISO 9001:2015** and **ISO/IEC/IEEE 12207:2017**.

## Repository layout
```
.github/                 Issue/PR templates, CODEOWNERS, CI + release workflows  (CM 6.3.5 · ISO 9001 8.5.6)
config/                  Configuration examples (no secrets)
deploy/                  Packaging, installers, environments                     (6.4.10 Transition)
docs/                    Controlled documentation — see docs/README.md           (ISO 9001 7.5)
  00-governance/         Policy, context, roles, document control
  01-planning/           Dev plan, risks, CM, QA, measurement
  02-requirements/       Vision, StRS, SRS, traceability
  03-architecture/       Architecture, contracts, ADRs
  04-verification-validation/  Test strategy & V&V reports
  05-release-operations/ Release, release notes, maintenance
  06-agile/              DoR, DoD, backlog, sprint records
  07-quality-records/    Audits, management reviews, NCR/CAPA, suppliers
  08-research/           Reviews of prior art & spikes
  99-archive/            Superseded documents
  templates/             Document templates
scripts/                 Dev & CI helper scripts
src/                     Source code                                             (6.4.7 Implementation)
tests/{unit,integration,e2e}                                                     (6.4.9 Verification)
```

Start with [`docs/README.md`](docs/README.md) — the document register and standards map.

## Working on it
```
make               list the targets
make check         what CI runs: controlled docs, lint, tests
make sprint        open the next Sprint records (plan, review, retrospective)
make adr T="…"     new Architecture Decision Record
make release V=X.Y.Z   re-check the release checklist and tag
```

First steps: fill in the product vision (`docs/02-requirements/product-vision.md`), the first
needs and requirements, then decide the language and toolchain in ADR-0002 (`make adr`).
