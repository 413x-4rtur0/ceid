---
doc_id: ARC-001
title: Software Architecture Description
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Developers
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.4.4 Architecture definition; 6.4.5 Design definition"
iso_9001: "8.3.3 D&D inputs; 8.3.5 D&D outputs"
scrum: "Increment (emergent design)"
---

# Software Architecture Description

Views follow ISO/IEC/IEEE 42010 (stakeholders → concerns → viewpoints). Diagrams use C4.

## Context (C4 level 1)
*(Who uses CEID and which external systems it talks to.)*

## Module view
```
src/
  …             One line per module: its responsibility and what it must not depend on.
```

**Golden rule:** *(the one dependency rule every change must respect, e.g. "core logic has no
OS or UI dependencies; adapters plug in").*

## Key quality-attribute decisions → ADRs
| Concern | ADR |
|---------|-----|
| Language & toolchain | ADR-0002 (pending) |
