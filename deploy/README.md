# Deployment

How CEID gets from a tagged release to where it runs (ISO/IEC/IEEE 12207 §6.4.10
Transition · ISO 9001 §8.5.1 Controlled conditions). The release itself — checklist, tag, GitHub
Release — is in `docs/05-release-operations/release-process.md`.

Keep here the files that perform a deployment: installers, packaging, service units, container
or infrastructure definitions, one folder per target.

## Environments
| Environment | Purpose | Deployed from | How | Who approves |
|-------------|---------|---------------|-----|--------------|
| local | Development | working tree | `make …` | — |
| *(staging)* | Validation before release | `main` | | Developers |
| *(production)* | Users | tag `vX.Y.Z` | | Product Owner |

## Rules
- Deploy only what CI built from a tag; never from a working tree.
- Configuration lives in `config/` as examples (`*.example`); real values and secrets stay
  outside git (`.env`, secret store).
- Every deployment can be rolled back: write the rollback steps next to the deploy steps.
- A failed or rolled-back production deployment opens an NCR
  (`docs/07-quality-records/nonconformities-capa/`).

## Deploy
*(steps or the script to run)*

## Roll back
*(steps or the script to run)*
