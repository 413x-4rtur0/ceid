#!/usr/bin/env bash
# Start an Architecture Decision Record from docs/03-architecture/adr/0000-template.md, with the next number.
#   scripts/new-adr.sh "Use SQLite for the local store"
set -euo pipefail
cd "$(dirname "$0")/.."

dir=docs/03-architecture/adr
title="${*:-}"
if [ -z "$title" ]; then echo "usage: $0 \"Decision title\""; exit 1; fi

last="$(find "$dir" -maxdepth 1 -type f -name '[0-9][0-9][0-9][0-9]-*.md' | sed 's|.*/||; s/-.*//' | sort -n | tail -n1)"
num="$(printf '%04d' "$((10#${last:-0} + 1))")"
slug="$(printf '%s' "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')"
file="$dir/$num-${slug:-decision}.md"

doc="$(sed -e "s/^doc_id: .*/doc_id: ADR-$num/" \
           -e "s/^last_reviewed: .*/last_reviewed: $(date +%F)/" \
           -e 's/^Proposed | Accepted | .*/Proposed/' "$dir/0000-template.md")"
# the title goes in with string replacement, so any character in it is kept as typed
header="title: \"ADR-$num: ${title//\"/\'}\""
heading="# ADR-$num: $title"
doc="${doc/"title: ADR Template"/"$header"}"
doc="${doc/"# ADR Template"/"$heading"}"
printf '%s\n' "$doc" >"$file"
echo "created $file - list it under 'Key quality-attribute decisions' in docs/03-architecture/architecture-description.md"
