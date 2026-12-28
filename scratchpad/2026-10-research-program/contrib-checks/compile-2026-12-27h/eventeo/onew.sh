#!/usr/bin/env bash
# compile ONE file with -DwarningAsError=true: onew.sh <dir> <module> [srcdir]; log in <dir>/logs/<module>.log
set -u
dir=$1; m=$2; src=${3:-src}
cd "$dir"
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH="$dir/build:$(cat leanpath.txt)"
mkdir -p logs
log=logs/$m.log
{ echo "start $(date -u +%FT%TZ) module $m (warningAsError)"; echo "free: $(free -g | awk "/Mem/ {print \"total \"\$2\" avail \"\$7}")"; sha256sum "$src/$m.lean"; } > "$log"
flock ~/research/pr-lean.lock nice -n 10 timeout 540 python3 -I "$dir/wrap.py" lean -DwarningAsError=true -o "build/$m.olean" "$src/$m.lean" >> "$log" 2>&1
rc=$?
echo "rc $rc end $(date -u +%FT%TZ)" >> "$log"
exit $rc
