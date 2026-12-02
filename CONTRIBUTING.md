# Contributing

1. Pick a Ready item from the Product Backlog (see `docs/06-agile/definition-of-ready.md`).
2. Branch `feat/<issue>-slug` from `main`; use Conventional Commits.
3. Run `make check`; open a PR using the template; satisfy `docs/06-agile/definition-of-done.md`.
4. Significant design decisions → ADR in `docs/03-architecture/adr/` (`make adr T="…"`).
5. Changing a controlled document → bump its `version`, set `status: In Review`, update `docs/README.md`.

Third-party code: only with a compatible license, and listed in
`docs/07-quality-records/supplier-register.md`.
