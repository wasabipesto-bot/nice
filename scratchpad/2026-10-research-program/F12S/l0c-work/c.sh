#!/bin/bash
# usage: c.sh Module [Module...]  (sync l0c-work/*.lean to eventeo src/ and compile each in order)
cd "$(dirname "$0")"
tar cf - *.lean | ssh claude@eventeo 'cd ~/research/f12s-l0c/src && tar xf -'
ssh claude@eventeo "cd ~/research/f12s-l0c && export PATH=\$HOME/.elan/bin:\$PATH && export LEAN_PATH=\"\$(cat leanpath.txt):\$PWD/build\" && for m in $*; do echo \"=== \$m \$(date -u +%H:%M:%S)\"; flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o build/\$m.olean src/\$m.lean 2>&1 | head -80; e=\${PIPESTATUS[0]}; echo \"=== \$m exit \$e \$(date -u +%H:%M:%S)\"; [ \$e -ne 0 ] && break; done"
