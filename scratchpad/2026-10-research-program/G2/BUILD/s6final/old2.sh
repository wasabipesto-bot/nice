#!/bin/bash
# old.sh: item 3. The dd8d9188 client's niceonly and detailed modes (CPU) against the dd8d9188 API on 127.0.0.1:18710
# (item 1's database s6f_small, base 17 added by scripts/insert_new_fields.rs --field-size 5e2), through a recording
# proxy on 18712; the same sequence and crafted requests as S3a's oldpaths.sh; then the jobs (incremental, --full).
. "$HOME/research/scripts/env.sh"
R6=$HOME/research/s6f; O=$R6/out/${OLDTAG:-old}; mkdir -p $O
export PATH=$HOME/research/prs/pgbin:$PATH
PG=postgres://nice:nice@127.0.0.1:55437; DB=${OLDDB:-s6f_small}
T=$HOME/research/t/s6f/debug; CLIENT=$T/nice_client
log() { echo "$(date -u +%FT%T) $*" | tee -a $R6/out/rc.txt; }
q() { psql "$PG/$DB" -X -q -At -v ON_ERROR_STOP=1 -c "$1"; }
[ -n "$SKIPINS" ] || echo y | DATABASE_URL=$PG/$DB $HOME/research/t/s6f-ins/debug/insert_new_fields --base 17 --field-size 5e2 > $O/ins17.txt 2>&1
log "insert_new_fields base 17 5e2 rc=$? fields=$(q 'select count(*) from fields') chunks=$(q 'select count(*) from chunks')"
python3 -I $R6/proxy.py ${PPORT:-18712} ${APORT:-18710} $O/http.jsonl > $O/proxy.log 2>&1 &
echo $! > $O/proxy.pid; sleep 1
base=http://127.0.0.1:${PPORT:-18712}; run=0
client() { run=$((run+1)); echo "--- run $run: $*" >> $O/client.log
  "$CLIENT" "$@" --api-base "$base" -u s6f -t 1 --api-max-retries 3 -n >> $O/client.log 2>&1
  echo "exit $?" >> $O/client.log; }
client detailed; client detailed; client detailed
client niceonly; client niceonly; client niceonly
client detailed; client niceonly
q "UPDATE claims SET claim_time = claim_time - INTERVAL '2 hours'; UPDATE fields SET last_claim_time = last_claim_time - INTERVAL '2 hours' WHERE last_claim_time IS NOT NULL" >/dev/null
client detailed; client niceonly; client detailed
c=(-s -o /dev/null --max-time 30)
curl "${c[@]}" "$base/ping"; curl "${c[@]}" "$base/"; curl "${c[@]}" "$base/no/such/path"
curl "${c[@]}" "$base/claim/validate"
curl "${c[@]}" -X POST -H 'Content-Type: application/json' -d '{' "$base/submit"
curl "${c[@]}" -X POST -H 'Content-Type: application/json' -d '{"claim_id": 999999, "username": "s3a", "client_version": "x", "unique_distribution": null, "nice_numbers": []}' "$base/submit"
curl "${c[@]}" -X POST -H 'Content-Type: application/json' -d '{"claim_id": 1, "username": "s3a", "client_version": "x", "unique_distribution": null, "nice_numbers": [{"number": 5000, "num_uniques": 17}]}' "$base/submit"
curl "${c[@]}" -X POST -H 'Content-Type: application/json' -d '{"claim_id": 1, "username": "s3a", "client_version": "x", "unique_distribution": null, "nice_numbers": []}' "$base/submit"
kill "$(cat $O/proxy.pid)"
log "old-path client runs: $(grep -c '^exit 0' $O/client.log) exit 0, $(grep -c '^exit [1-9]' $O/client.log) nonzero; exchanges $(wc -l < $O/http.jsonl)"
dump() { { echo "== bases"; q "SELECT id, range_start, range_end, range_size, checked_detailed, checked_niceonly, minimum_cl, numbers FROM bases ORDER BY id"
  echo "== chunks"; q "SELECT * FROM chunks ORDER BY id"
  echo "== fields"; q "SELECT id, base_id, chunk_id, range_start, range_end, range_size, check_level, prioritize, canon_submission_id, last_claim_time IS NOT NULL FROM fields ORDER BY id"
  echo "== claims"; q "SELECT id, field_id, search_mode, user_ip FROM claims ORDER BY id"
  echo "== submissions"; q "SELECT id, claim_id, field_id, search_mode, username, user_ip, client_version, disqualified, distribution, numbers FROM submissions ORDER BY id"
  echo "== job_state"; q "SELECT id, last_processed_submission_id, cache_last_submission_id FROM job_state"
  echo "== midout"; q "SELECT (SELECT COUNT(*) FROM midout_fields), (SELECT COUNT(*) FROM midout_claims), (SELECT COUNT(*) FROM midout_submissions), (SELECT last_submission_id FROM midout_job_state)"; } > $1; }
dump $O/db-0-before-jobs.txt
DATABASE_URL=$PG/$DB $T/nice_jobs > $O/jobs-incr.log 2>&1; log "jobs incremental rc=$?"
dump $O/db-1-after-incremental.txt
DATABASE_URL=$PG/$DB $T/nice_jobs --full > $O/jobs-full.log 2>&1; log "jobs --full rc=$?"
dump $O/db-2-after-full.txt
python3 -I - $O/http.jsonl > $O/http-normalized.txt <<'EOF'
import json, re, sys
for l in open(sys.argv[1]):
    r = json.loads(l)
    text = f"{r['method']} {r['path']} {r['request']} -> {r['status']} {r['reply']}"
    text = re.sub(r'"(claim_time|submit_time|last_claim_time)":"[^"]*"', r'"\1":"T"', text)
    text = re.sub(r'\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d[.\d]*Z?', 'T', text)
    print(text)
EOF
log "old.sh done"
