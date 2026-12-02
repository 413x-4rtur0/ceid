---
doc_id: ARC-003
title: ADR-0001: Record Architecture Decisions
version: 0.1
status: Draft            # Draft -> In Review -> Approved -> Superseded
owner: Developers
approver: Product Owner
last_reviewed: 2026-12-02
iso_12207: "6.3.3 Decision management"
iso_9001: "7.5 Documented information"
scrum: "Developers' self-management"
---

# ADR-0001: Record Architecture Decisions

## Status
Accepted

## Context
ISO 9001 §8.3.5 requires retained D&D outputs and ISO/IEC/IEEE 12207 §6.3.3 requires decision
records; Scrum favours emergent design over upfront documents.

## Decision
Use lightweight ADRs (Nygard format) in `docs/03-architecture/adr/`, one per significant decision,
reviewed by PR. ADRs are records: once Accepted, they are superseded, not edited.

## Consequences
Design rationale is auditable without a big upfront design document.
