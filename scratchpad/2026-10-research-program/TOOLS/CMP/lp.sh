#!/bin/bash
# lp.sh PKGDIR...: print the LEAN_PATH of existing lake builds without running lake: each package's own
# .lake/build/lib/lean, those of its `path = "..."` dependencies in lakefile.toml (recursively), and those of
# every package under .lake/packages (symlinks followed; Dan's package keeps its Lean project in
# conjectures/lean). Nothing is built or changed.
declare -A seen
out=""
add() { local x; x=$(readlink -f "$1"); [ -d "$x" ] || return; [ -n "${seen[$x]:-}" ] && return; seen[$x]=1; out="$out${out:+:}$x"; }
visit() {
  local d; d=$(readlink -f "$1")
  [ -n "${seen[pkg:$d]:-}" ] && return; seen[pkg:$d]=1
  add "$d/.lake/build/lib/lean"
  if [ -f "$d/lakefile.toml" ]; then
    for p in $(grep -E '^\s*path\s*=' "$d/lakefile.toml" | sed -E 's/.*"(.*)".*/\1/'); do visit "$d/$p"; done
  fi
  for k in "$d"/.lake/packages/*; do
    [ -e "$k" ] || continue
    r=$(readlink -f "$k")
    add "$r/.lake/build/lib/lean"
    add "$r/conjectures/lean/.lake/build/lib/lean"
  done
}
for d in "$@"; do visit "$d"; done
echo "$out"
