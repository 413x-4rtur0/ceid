#!/usr/bin/env bash
# Check the controlled documents under docs/ (rules: docs/00-governance/document-control.md, ISO 9001 7.5):
#   1. every .md except docs/README.md starts with the YAML header and has all its keys
#   2. doc_id values are unique
#   3. every link in the register (docs/README.md) points to a file that exists
#   4. every document directly in a numbered folder (docs/NN-name/x.md) is listed in the register
# Prints one line per problem and exits 1 when there is any. Run by `make docs-check` and CI.
set -euo pipefail
cd "$(dirname "$0")/.."

keys="doc_id title version status owner approver last_reviewed iso_12207 iso_9001 scrum"
register=docs/README.md
fail=0
bad() { echo "docs-check: $*"; fail=1; }

declare -A seen
count=0
while IFS= read -r f; do
    if [ "$f" = "$register" ]; then continue; fi
    count=$((count + 1))
    if [ "$(head -n1 "$f")" != "---" ]; then bad "$f: no YAML header"; continue; fi
    header="$(awk 'NR>1 && /^---$/{exit} NR>1' "$f")"
    for k in $keys; do
        grep -q "^$k:" <<<"$header" || bad "$f: header has no '$k'"
    done
    id="$(sed -n 's/^doc_id:[[:space:]]*//p' <<<"$header" | head -n1)"
    if [ -z "$id" ]; then continue; fi
    if [ -n "${seen[$id]:-}" ]; then bad "$f: doc_id $id is also used by ${seen[$id]}"; else seen[$id]="$f"; fi
done < <(find docs -type f -name '*.md' | sort)

while IFS= read -r link; do
    case "$link" in http://*|https://*|mailto:*) continue ;; esac
    [ -e "docs/$link" ] || bad "$register: link to missing file $link"
done < <(grep -oE '\]\([^)#]+' "$register" | sed 's/^](//')

for f in docs/[0-9][0-9]-*/*.md; do
    [ -f "$f" ] || continue
    grep -qF "(${f#docs/})" "$register" || bad "$f: not listed in the register ($register)"
done

if [ "$fail" = 1 ]; then exit 1; fi
echo "docs-check: $count controlled documents ok"
