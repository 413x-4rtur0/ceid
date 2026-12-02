#!/usr/bin/env bash
# Tag a release after re-checking the release checklist (docs/05-release-operations/release-process.md, gate G4).
#   scripts/release.sh 1.2.0     checks, then creates the annotated tag v1.2.0. It never pushes.
set -euo pipefail
cd "$(dirname "$0")/.."

v="${1:-}"
if ! [[ "$v" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then echo "usage: $0 MAJOR.MINOR.PATCH"; exit 1; fi
notes="docs/05-release-operations/release-notes/v$v.md"
report="docs/04-verification-validation/test-reports/v$v-vv-report.md"

fail=0
need() { echo "release: $*"; fail=1; }
branch="$(git rev-parse --abbrev-ref HEAD)"
[ "$branch" = main ] || need "on branch '$branch' - releases are tagged on main"
[ -z "$(git status --porcelain)" ] || need "the working tree has uncommitted changes"
if git rev-parse -q --verify "refs/tags/v$v" >/dev/null; then need "tag v$v already exists"; fi
grep -qF "## [$v]" CHANGELOG.md || need "CHANGELOG.md has no '## [$v]' section"
[ -f "$notes" ] || need "no release notes: $notes"
[ -f "$report" ] || need "no V&V report: $report"
if [ "$fail" = 1 ]; then exit 1; fi

make check
git tag -a "v$v" -m "Release v$v"
echo "tagged v$v - publish with: git push origin main v$v"
