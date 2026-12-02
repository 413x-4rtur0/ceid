#!/usr/bin/env bash
# Open the records of a new Sprint from docs/06-agile/sprints/_template (plan, review, retrospective).
#   scripts/new-sprint.sh        the number after the highest S-NN folder
#   scripts/new-sprint.sh 7      Sprint 07
set -euo pipefail
cd "$(dirname "$0")/.."

dir=docs/06-agile/sprints
n="${1:-}"
if [ -z "$n" ]; then
    last="$(find "$dir" -maxdepth 1 -type d -name 'S-[0-9]*' | sed 's/.*S-//' | sort -n | tail -n1)"
    n=$((10#${last:-0} + 1))
fi
case "$n" in *[!0-9]*) echo "usage: $0 [sprint number]"; exit 1 ;; esac
nn="$(printf '%02d' "$((10#$n))")"
dest="$dir/S-$nn"
if [ -e "$dest" ]; then echo "$dest already exists"; exit 1; fi

mkdir "$dest"
today="$(date +%F)"
for f in sprint-plan sprint-review retrospective; do
    case "$f" in sprint-plan) id=PLAN ;; sprint-review) id=REVIEW ;; *) id=RETRO ;; esac
    sed -e "s/^doc_id: .*/doc_id: S-$nn-$id/" \
        -e "s/^last_reviewed: .*/last_reviewed: $today/" \
        -e "s/Sprint NN/Sprint $nn/g" "$dir/_template/$f.md" >"$dest/$f.md"
done
echo "created $dest/sprint-plan.md, sprint-review.md, retrospective.md"
