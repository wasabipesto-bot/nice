#!/bin/bash
# The old paths on two API builds: oldpaths.sh TEMPLATE_DB TAG
# Clones TEMPLATE_DB into ${TAG}_main and ${TAG}_head; runs the same client sequence (main's client, CPU,
# detailed and niceonly) against main's API and against the head's API, each behind a recording proxy; runs
# each build's jobs (incremental, then --full); dumps every old table without ids-of-time and times; diffs.
# Everything on 127.0.0.1. Processes are stopped by their recorded PIDs.
set -u
TMPL=$1 TAG=$2
P=postgres://nice:nice@127.0.0.1:55432
HERE=$(cd "$(dirname "$0")" && pwd)
OUT=$HERE/old-$TAG
S=/tmp/claude-1000/-home-claude/324735b8-5439-5545-8cc9-5971228cc742/scratchpad/s3a
MAIN=/home/claude/projects/nice/.worktrees/s3a-main/target/debug
HEAD=${HEADDIR:-/home/claude/projects/nice/.worktrees/mo-server/target/debug}
CLIENT=$MAIN/nice_client
rm -rf "$OUT"; mkdir -p "$OUT"
q() { psql "$1" -X -q -At -v ON_ERROR_STOP=1 -c "$2"; }

for side in main head; do
  db=${TAG}_$side
  q $P/nice "DROP DATABASE IF EXISTS $db" >/dev/null
  q $P/nice "CREATE DATABASE $db TEMPLATE $TMPL" >/dev/null
done

dump() { # dump DB FILE: every old table's rows, ids kept, times dropped
  local db=$1 f=$2
  {
    echo "== bases"; q $P/$db "SELECT id, range_start, range_end, range_size, checked_detailed, checked_niceonly, minimum_cl, niceness_mean, niceness_stdev, distribution, numbers FROM bases ORDER BY id"
    echo "== chunks"; q $P/$db "SELECT * FROM chunks ORDER BY id"
    echo "== fields"; q $P/$db "SELECT id, base_id, chunk_id, range_start, range_end, range_size, check_level, prioritize, canon_submission_id, last_claim_time IS NOT NULL FROM fields ORDER BY id"
    echo "== claims"; q $P/$db "SELECT id, field_id, search_mode, user_ip FROM claims ORDER BY id"
    echo "== submissions"; q $P/$db "SELECT id, claim_id, field_id, search_mode, username, user_ip, client_version, disqualified, distribution, numbers FROM submissions ORDER BY id"
    for t in cache_notable_numbers cache_search_daily_totals cache_search_rate_daily cache_search_leaderboard; do
      echo "== $t"; q $P/$db "SELECT * FROM $t ORDER BY 1, 2, 3" 2>&1
    done
    echo "== job_state"; q $P/$db "SELECT id, last_processed_submission_id, cache_last_submission_id FROM job_state"
    echo "== midout (rows per table)"; q $P/$db "SELECT (SELECT COUNT(*) FROM midout_bases), (SELECT COUNT(*) FROM midout_fields), (SELECT COUNT(*) FROM midout_claims), (SELECT COUNT(*) FROM midout_submissions), (SELECT last_submission_id FROM midout_job_state)"
  } > "$f"
}

run_side() { # run_side SIDE APIBIN JOBSBIN API_PORT PROXY_PORT
  local side=$1 api=$2 jobs=$3 port=$4 pport=$5 db=${TAG}_$1
  local log=$OUT/$side-api.log
  "$S/start_api.sh" "$api" "$P/$db" "$port" "$log" "$OUT/$side-api.pid" > "$OUT/$side-start.txt"
  python3 -I "$HERE/proxy.py" "$pport" "$port" "$OUT/$side-http.jsonl" > "$OUT/$side-proxy.log" 2>&1 &
  echo $! > "$OUT/$side-proxy.pid"
  sleep 1
  local base=http://127.0.0.1:$pport
  local run=0
  client() { run=$((run+1)); echo "--- $side run $run: $*" >> "$OUT/$side-client.log";
    "$CLIENT" "$@" --api-base "$base" -u s3a -t 1 --api-max-retries 3 -n >> "$OUT/$side-client.log" 2>&1;
    echo "exit $?" >> "$OUT/$side-client.log"; }
  client detailed; client detailed; client detailed
  client niceonly; client niceonly; client niceonly
  client detailed; client niceonly
  # every claim aged two hours (as if they had expired), then more of both
  q $P/$db "UPDATE claims SET claim_time = claim_time - INTERVAL '2 hours'; UPDATE fields SET last_claim_time = last_claim_time - INTERVAL '2 hours' WHERE last_claim_time IS NOT NULL" >/dev/null
  client detailed; client niceonly; client detailed
  kill "$(cat "$OUT/$side-proxy.pid")"; kill "$(cat "$OUT/$side-api.pid")"
  dump "$db" "$OUT/$side-0-before-jobs.txt"
  DATABASE_URL=$P/$db "$jobs" > "$OUT/$side-jobs-incr.log" 2>&1; echo "exit $?" >> "$OUT/$side-jobs-incr.log"
  dump "$db" "$OUT/$side-1-after-incremental.txt"
  DATABASE_URL=$P/$db "$jobs" --full > "$OUT/$side-jobs-full.log" 2>&1; echo "exit $?" >> "$OUT/$side-jobs-full.log"
  dump "$db" "$OUT/$side-2-after-full.txt"
}

run_side main "$MAIN/nice_api" "$MAIN/nice_jobs" 18520 18530
run_side head "$HEAD/nice_api" "$HEAD/nice_jobs" 18521 18531

# the HTTP exchanges with ids-of-claims and times masked
for side in main head; do
  python3 -I - "$OUT/$side-http.jsonl" > "$OUT/$side-http-normalized.txt" <<'EOF'
import json, re, sys
for l in open(sys.argv[1]):
    r = json.loads(l)
    text = f"{r['method']} {r['path']} {r['request']} -> {r['status']} {r['reply']}"
    text = re.sub(r'"(claim_time|submit_time|last_claim_time)":"[^"]*"', r'"\1":"T"', text)
    text = re.sub(r'\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d[.\d]*Z?', 'T', text)
    print(text)
EOF
done
echo "== diff of HTTP exchanges (main vs head)"; diff "$OUT/main-http-normalized.txt" "$OUT/head-http-normalized.txt" && echo SAME
for f in 0-before-jobs 1-after-incremental 2-after-full; do
  echo "== diff of database $f"; diff "$OUT/main-$f.txt" "$OUT/head-$f.txt" && echo SAME
done
