---
doc_id: GOV-002
title: Context, Interested Parties & QMS Scope
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Product Owner
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.4.1 Business or mission analysis"
iso_9001: "4.1 Context; 4.2 Interested parties; 4.3 Scope; 4.4 QMS & processes"
scrum: "Product Goal"
---

# Context, Interested Parties & QMS Scope

## Scope of the QMS
Design, development, verification, release and maintenance of the CEID software,
its documentation and release artefacts.

## Internal / external issues
| Issue | Type | Impact | Handled in |
|-------|------|--------|-----------|
| *(e.g. an OS / API / dependency this product relies on changes between releases)* | External | | Risk register, CI |
| *(e.g. one maintainer — knowledge concentrated in one person)* | Internal | | ADRs, docs |

## Interested parties
| Party | Needs / expectations | Where captured |
|-------|---------------------|----------------|
| End users | *(what they need from the product)* | Stakeholder requirements |
| Contributors | Clear process, fast review | CONTRIBUTING.md, working agreement |
| Suppliers / licensors of dependencies | License compliance | Supplier register |

## Process interaction (ISO 9001 §4.4)
Requirements (02) → Architecture (03) → Implementation (`src/`) → V&V (04) → Release (05),
driven by Scrum events (06), monitored through quality records (07).
