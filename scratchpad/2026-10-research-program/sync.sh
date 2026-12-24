#!/usr/bin/env bash
# Snapshot this directory into the `research-program` branch and push it to the fork,
# without touching the main checkout (scratchpad/ is gitignored there). Files over
# 5 MB and build dirs are left out; raw data that size goes to braize or the fork's
# releases instead.
set -euo pipefail
REPO="$HOME/projects/nice"; DIRS="scratchpad/2026-10-research-program scratchpad/2026-11-fresh-eyes scratchpad/2026-11-midout-design"; BRANCH="research-program"
MSG="${1:-sync $(date -u +%F)}"
cd "$REPO"
if ! git show-ref --quiet "refs/heads/$BRANCH"; then
  git fetch -q origin main && git branch "$BRANCH" origin/main
fi
export GIT_INDEX_FILE; GIT_INDEX_FILE="$(mktemp)"
trap 'rm -f "$GIT_INDEX_FILE"' EXIT
git read-tree "refs/heads/$BRANCH"
# Other people's papers are never published from here: downloaded PDFs and the text extracted from them are left out,
# and any that an earlier sync put into the tree are dropped from it (they remain in the branch's history).
# The same holds for other people's proof sources: the 39 Lean modules regenerated from an outside proof for the audit
# of 2026-12-24 (Z12/audit-lean/gen39/) are left out and dropped from the tree (they remain in the branch's history from the sync of 2026-12-24 04:48 UTC on).
git ls-files -z | grep -zE '\.pdf$|/L7/pdf/|/EX/q[0-9]+/(src|txt)/|/Z12/audit-lean/gen39/|/Z12/src-[^/]*/' | git update-index -z --force-remove --stdin || true
find $DIRS -type f -size -5M -not -path '*/target/*' -not -path '*/__pycache__/*' -not -path '*/.worktrees/*' -not -path '*/2026-11-midout-design/screenshots/*' \
  -not -name '*.pdf' -not -path '*/L7/pdf/*' -not -path '*/EX/q[0-9]*/src/*' -not -path '*/EX/q[0-9]*/txt/*' -not -path '*/Z12/audit-lean/gen39/*' -not -path '*/Z12/src-*/*' -print0 \
  | xargs -0 git add -f --
tree="$(git write-tree)"
if [ "$tree" = "$(git rev-parse "refs/heads/$BRANCH^{tree}")" ]; then echo "sync: no changes"; exit 0; fi
commit="$(printf '%s\n\nCo-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>\n' "research program: $MSG" | git commit-tree "$tree" -p "refs/heads/$BRANCH")"
git update-ref "refs/heads/$BRANCH" "$commit"
echo "sync: $BRANCH -> $commit"
for i in 1 2 3 4; do git push -q -u fork "$BRANCH" && exit 0; sleep $((2**i)); done
echo "sync: push failed after retries" >&2; exit 1
