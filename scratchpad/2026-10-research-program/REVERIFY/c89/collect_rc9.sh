#!/bin/bash
# RC9 collection (written 2026-12-16): run from ivory by the coordinator once the M4 recount is over.
#   bash ~/projects/nice/scratchpad/2026-10-research-program/REVERIFY/c89/collect_rc9.sh
# 1. refuses unless ~/claude/runs/rc9-1216/progress.txt on the M4 ends with "all done" and neither the
#    driver nor any worker in workers_now.txt is alive (and no bin/cube* process runs);
# 2. copies the whole run directory in one compressed tar stream to REVERIFY/c89/rc9/collected/;
# 3. compares the sha256 of every file with the M4's copy; deletes nothing on the M4;
# 4. prints the commands that run the comparison on eventeo (compute stays off ivory).
set -euo pipefail
P=~/projects/nice/scratchpad/2026-10-research-program
DEST=$P/REVERIFY/c89/rc9/collected
M4=justin@mayalaran
RUN=claude/runs/rc9-1216

echo "== 1. state on the M4"
timeout 60 ssh "$M4" "cd ~/$RUN && last=\$(tail -1 progress.txt) && echo \"last progress line: \$last\" &&
  test \"\$last\" = 'all done' || { echo 'REFUSED: progress.txt does not end with all done'; exit 1; }
  for p in \$(awk '{print \$2}' workers_now.txt); do
    if ps -p \$p > /dev/null; then echo \"REFUSED: process \$p of the run is alive\"; exit 1; fi; done
  if ps -A -o comm | grep -q '^bin/cube'; then echo 'REFUSED: a bin/cube process is running'; exit 1; fi
  test ! -s errors.txt || { echo 'NOTE: errors.txt is not empty:'; cat errors.txt; }
  echo 'state OK'"

echo "== 2. copy (one tar stream)"
if [ -e "$DEST" ]; then echo "REFUSED: $DEST exists already; move it aside first"; exit 1; fi
mkdir -p "$DEST"
timeout 480 ssh "$M4" "cd ~/claude/runs && COPYFILE_DISABLE=1 tar czf - rc9-1216" | timeout 480 tar xzf - -C "$DEST"
du -sh "$DEST"

echo "== 3. sha256 of every file"
timeout 300 ssh "$M4" "cd ~/claude/runs && find rc9-1216 -type f | LC_ALL=C sort | tr '\n' '\0' | xargs -0 shasum -a 256" > "$DEST/sha256_m4.txt"
(cd "$DEST" && find rc9-1216 -type f | LC_ALL=C sort | tr '\n' '\0' | timeout 300 nice -n 19 ionice -c3 xargs -0 sha256sum) > "$DEST/sha256_ivory.txt"
if cmp -s "$DEST/sha256_m4.txt" "$DEST/sha256_ivory.txt"; then
  echo "sha256 equal for $(wc -l < "$DEST/sha256_ivory.txt") files"
else
  echo "SHA256 DIFFER:"; diff "$DEST/sha256_m4.txt" "$DEST/sha256_ivory.txt" | head -20; exit 1
fi

cat <<EOF
== 4. run the comparison on eventeo (copy-paste; each call well under nine minutes):
~/.local/bin/wake-eventeo
timeout 60 ssh claude@eventeo 'mkdir -p ~/research/rc9collect && touch ~/research/keep-up.rc9collect'
tar czf - -C $DEST rc9-1216 | timeout 300 ssh claude@eventeo 'tar xzf - -C ~/research/rc9collect'
timeout 540 ssh claude@eventeo 'cd ~/research/rc9collect/rc9-1216 && nice -n 10 timeout 500 python3 -I compare_rc9.py queue.txt pub_all.txt . . > compare_rc9.out 2>&1; tail -8 compare_rc9.out'
timeout 60 ssh claude@eventeo 'cat ~/research/rc9collect/rc9-1216/compare_rc9.out' > $DEST/compare_rc9.out
timeout 60 ssh claude@eventeo 'rm -f ~/research/keep-up.rc9collect'
# The last line of $DEST/compare_rc9.out is EQUAL or DIFFERENT; every disagreement is listed above it.
# Nothing on the M4 was deleted; ~/claude/runs/rc9-1216 can be removed there once the result is recorded.
EOF
