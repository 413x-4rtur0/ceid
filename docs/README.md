# Document Register & Standards Map

Master list of controlled documents (ISO 9001 §7.5.3). Every document carries a YAML header
with version, status, owner, approver and its ISO / Scrum mapping.

## Folder → standards map
| Folder | Purpose | ISO/IEC/IEEE 12207:2017 | ISO 9001:2015 | Scrum |
|--------|---------|-------------------------|---------------|-------|
| `00-governance/` | Policy, context, roles, doc control | 6.2 Org. project-enabling | 4, 5, 7.2, 7.5 | Product Goal, accountabilities |
| `01-planning/` | Plan, risk, CM, QA, measurement | 6.3 Technical management | 6, 8.1, 9.1 | Sprint Planning, Daily Scrum |
| `02-requirements/` | Vision, StRS, SRS, traceability | 6.4.1–6.4.3 | 8.2, 8.3.3, 8.5.2 | Product Backlog |
| `03-architecture/` | Architecture, contracts, ADRs | 6.4.4–6.4.5, 6.3.3 | 8.3.5 | Emergent design |
| `04-verification-validation/` | Test strategy & reports | 6.4.8, 6.4.9, 6.4.11 | 8.3.4, 8.6, 8.7 | Definition of Done, Sprint Review |
| `05-release-operations/` | Release, notes, maintenance | 6.4.10, 6.4.12–6.4.14 | 8.5, 8.6 | Increment |
| `06-agile/` | DoR, DoD, backlog, sprint records | 6.2.1, 6.3.1, 6.3.2 | 8.1, 8.3.4, 10.3 | All events & artifacts |
| `07-quality-records/` | Audits, MR, NCR/CAPA, suppliers | 6.3.8, 6.1.1 | 8.4, 9.2, 9.3, 10.2 | Retrospective inputs |
| `08-research/` | Upstream reviews, spikes | 6.2.6 | 7.1.6 | Spikes |
| `99-archive/` | Superseded documents | 6.3.6 | 7.5.3 | — |

ISO 90003:2018 (guidelines for applying ISO 9001 to software) and ISO/IEC 25010 (quality model)
are used as interpretive guidance.

## Scrum ↔ ISO quick map
| Scrum element | 12207 process | ISO 9001 clause | Record |
|---------------|---------------|-----------------|--------|
| Product Backlog | 6.4.2, 6.4.3 | 8.2, 8.3.3 | Issues + SRS |
| Sprint Planning | 6.3.1 | 8.1, 8.3.2 | sprint-plan.md |
| Daily Scrum | 6.3.2 | 9.1.1 | — |
| Definition of Done | 6.3.8, 6.4.9 | 8.3.4, 8.6 | PR + CI |
| Sprint Review | 6.4.11 | 8.3.4 | sprint-review.md |
| Retrospective | 6.2.1 | 10.2, 10.3 | retrospective.md |
| Increment / Release | 6.4.10 | 8.6 | release notes + V&V report |
| ADR | 6.3.3 | 8.3.5, 7.1.6 | adr/NNNN-*.md |

## Register
| ID | Document | Owner | ISO/IEC/IEEE 12207 | ISO 9001 | Scrum |
|----|----------|-------|--------------------|----------|-------|
| GOV-001 | [Quality Policy & Objectives](00-governance/quality-policy.md) | Product Owner | 6.2.5 Quality management | 5.2 Quality policy; 6.2 Quality objectives | Product Goal |
| GOV-002 | [Context, Interested Parties & QMS Scope](00-governance/context-and-scope.md) | Product Owner | 6.4.1 Business or mission analysis | 4.1 Context; 4.2 Interested parties; 4.3 Scope; 4.4 QMS & processes | Product Goal |
| GOV-003 | [Roles, Responsibilities & RACI](00-governance/roles-raci.md) | Scrum Master | 6.2.4 Human resource management | 5.3 Roles, responsibilities & authorities; 7.2 Competence | Scrum Team accountabilities |
| GOV-004 | [Control of Documented Information](00-governance/document-control.md) | Scrum Master | 6.3.6 Information management | 7.5 Documented information | Artifacts transparency |
| PLN-001 | [Software Development Plan (Agile)](01-planning/project-plan.md) | Scrum Master | 6.2.1 Life cycle model management; 6.3.1 Project planning; 6.3.2 Project assessment & control | 6.3 Planning of changes; 8.1 Operational planning; 8.3.2 D&D planning | Sprint Planning; Daily Scrum |
| PLN-002 | [Risk & Opportunity Register](01-planning/risk-register.md) | Scrum Master | 6.3.4 Risk management; 6.3.3 Decision management | 6.1 Actions to address risks & opportunities | Sprint Planning input |
| PLN-003 | [Configuration Management Plan](01-planning/configuration-management-plan.md) | Developers | 6.3.5 Configuration management | 7.5.3 Control of documented information; 8.5.2 Identification & traceability; 8.5.6 Control of changes | Increment; Definition of Done |
| PLN-004 | [Software Quality Assurance Plan](01-planning/quality-assurance-plan.md) | Quality Lead | 6.3.8 Quality assurance; 6.2.5 Quality management | 8.3.4 D&D controls; 9.1 Monitoring & measurement | Definition of Done |
| PLN-005 | [Measurement Plan](01-planning/measurement-plan.md) | Scrum Master | 6.3.7 Measurement | 9.1.1 Monitoring, measurement, analysis & evaluation; 9.1.3 Analysis | Sprint Review; Retrospective |
| REQ-001 | [Product Vision & Product Goal](02-requirements/product-vision.md) | Product Owner | 6.4.1 Business or mission analysis | 8.2.1 Customer communication; 8.2.2 Determining requirements | Product Goal |
| REQ-002 | [Stakeholder Requirements (StRS)](02-requirements/stakeholder-requirements.md) | Product Owner | 6.4.2 Stakeholder needs & requirements definition | 8.2.2 Determining requirements; 8.2.3 Review of requirements | Product Backlog (epics) |
| REQ-003 | [Software Requirements Specification (SRS)](02-requirements/software-requirements-spec.md) | Product Owner | 6.4.3 System/Software requirements definition | 8.3.3 D&D inputs | Product Backlog items (user stories) |
| REQ-004 | [Requirements Traceability Matrix](02-requirements/traceability-matrix.md) | Developers | 6.4.3; 6.4.9 Verification | 8.5.2 Identification & traceability; 8.3.4 | Definition of Done (traceability) |
| ARC-001 | [Software Architecture Description](03-architecture/architecture-description.md) | Developers | 6.4.4 Architecture definition; 6.4.5 Design definition | 8.3.3 D&D inputs; 8.3.5 D&D outputs | Increment (emergent design) |
| ARC-002 | [ADR Template](03-architecture/adr/0000-template.md) | Developers | 6.3.3 Decision management | 8.3.5 D&D outputs; 7.1.6 Organizational knowledge | Sprint Backlog (technical decisions) |
| ARC-003 | [ADR-0001: Record Architecture Decisions](03-architecture/adr/0001-record-architecture-decisions.md) | Developers | 6.3.3 Decision management | 7.5 Documented information | Developers' self-management |
| ARC-004 | [Interface & Data Contracts](03-architecture/interface-contracts.md) | Developers | 6.4.5 Design definition; 6.4.8 Integration | 8.3.5 D&D outputs | Sprint Backlog |
| VV-001 | [Verification & Validation Strategy](04-verification-validation/test-strategy.md) | Developers | 6.4.9 Verification; 6.4.11 Validation; 6.4.8 Integration | 8.3.4 D&D controls; 8.6 Release; 8.7 Nonconforming outputs | Definition of Done; Sprint Review |
| VV-002 | [Test Reports (records)](04-verification-validation/test-reports/README.md) | Developers | 6.4.9 Verification | 8.6 Release of products; 7.5.3 Records | Increment evidence |
| REL-001 | [Release & Transition Process](05-release-operations/release-process.md) | Developers | 6.4.10 Transition; 6.3.5 Configuration management | 8.5.1 Controlled conditions; 8.6 Release of products and services | Increment; Release |
| REL-002 | [Operation, Maintenance & Support](05-release-operations/maintenance-and-support.md) | Product Owner | 6.4.12 Operation; 6.4.13 Maintenance; 6.4.14 Disposal | 8.5.5 Post-delivery activities; 9.1.2 Customer satisfaction; 8.7 | Product Backlog (bugs) |
| REL-003 | [Release Notes (records)](05-release-operations/release-notes/README.md) | Developers | 6.4.10 Transition | 8.6; 7.5.3 | Increment |
| AGL-001 | [Definition of Ready](06-agile/definition-of-ready.md) | Scrum Master | 6.4.3 Requirements definition | 8.2.3 Review of requirements | Product Backlog refinement |
| AGL-002 | [Definition of Done](06-agile/definition-of-done.md) | Scrum Master | 6.3.8 Quality assurance; 6.4.9 Verification | 8.3.4 D&D controls; 8.6 Release | Definition of Done (Increment commitment) |
| AGL-003 | [Team Working Agreement](06-agile/working-agreement.md) | Scrum Master | 6.2.1 Life cycle model management | 7.4 Communication; 7.3 Awareness | Scrum values |
| AGL-004 | [Product Backlog (index)](06-agile/product-backlog.md) | Product Owner | 6.4.2 / 6.4.3 Requirements; 6.3.1 Planning | 8.2 Requirements; 8.3.3 D&D inputs | Product Backlog |
| AGL-005 | [Sprint NN — Plan](06-agile/sprints/_template/sprint-plan.md) | Scrum Master | 6.3.1 Project planning | 8.1; 8.3.2 | Sprint Planning → Sprint Goal & Sprint Backlog |
| AGL-006 | [Sprint NN — Review (record)](06-agile/sprints/_template/sprint-review.md) | Product Owner | 6.4.11 Validation; 6.3.2 Assessment & control | 8.3.4 D&D review & validation; 9.1.3 Analysis | Sprint Review |
| AGL-007 | [Sprint NN — Retrospective (record)](06-agile/sprints/_template/retrospective.md) | Scrum Master | 6.2.1 Life cycle model management | 10.3 Continual improvement; 10.2 Corrective action | Sprint Retrospective |
| QR-001 | [Internal Audit Programme](07-quality-records/internal-audits/README.md) | Quality Lead | 6.3.8 Quality assurance | 9.2 Internal audit | Retrospective input |
| QR-002 | [Management Review](07-quality-records/management-reviews/README.md) | Product Owner | 6.2.5 Quality management; 6.2.3 Portfolio management | 9.3 Management review | Product Goal review |
| QR-003 | [Nonconformity & Corrective Action Log](07-quality-records/nonconformities-capa/README.md) | Quality Lead | 6.3.8 Quality assurance; 6.4.13 Maintenance | 8.7 Nonconforming outputs; 10.2 Nonconformity & corrective action | Retrospective |
| QR-004 | [Supplier & Third-Party Component Register](07-quality-records/supplier-register.md) | Developers | 6.1.1 Acquisition; 6.3.5 Configuration management | 8.4 Control of externally provided processes, products and services | — |
| RES-001 | [Research & Spikes](08-research/README.md) | Developers | 6.2.6 Knowledge management | 7.1.6 Organizational knowledge | Spike |
| TPL-001 | [Controlled Document Template](templates/document-template.md) | Scrum Master | 6.3.6 Information management | 7.5.2 Creating & updating | — |
