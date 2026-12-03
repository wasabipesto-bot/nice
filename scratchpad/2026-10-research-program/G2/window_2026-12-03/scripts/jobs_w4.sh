#!/bin/bash
# jobs_w4.sh (the smoke test's jobs.sh with the dd8d9188 binary, output runs/jobs_w4.txt) LABEL [ARGS...]: one nice_jobs run on nice_smoke (127.0.0.1:55433), with the state before and after; appends to runs/jobs.txt.
. "$HOME/research/scripts/env.sh"
L=$1; shift; O=$R/w4prep/runs/jobs_w4.txt
snap() {
  podman exec -i smoke-pg psql -U nice -d nice_smoke -c "SELECT id, checked_niceonly, checked_detailed, minimum_cl FROM bases WHERE id=64" \
    -c "SELECT id, range_size, checked_niceonly, checked_twice, minimum_cl FROM midout_chunks WHERE checked_niceonly>0 OR checked_twice>0 OR minimum_cl>0 ORDER BY id" \
    -c "SELECT md5(string_agg(id||':'||checked_niceonly||':'||checked_twice||':'||minimum_cl, ',' ORDER BY id)) chunks_md5, count(*) FROM midout_chunks" \
    -c "SELECT * FROM midout_job_state" \
    -c "SELECT search_mode, count(*), sum(total_range) FROM cache_search_daily_totals GROUP BY 1" \
    -c "SELECT count(*) subs, max(id), count(*) FILTER (WHERE matches_canon IS NULL) canons, count(*) FILTER (WHERE matches_canon) agreeing, count(*) FILTER (WHERE NOT matches_canon) disagreeing FROM midout_submissions" \
    -c "SELECT check_level, count(*), sum(n_count) FROM midout_fields WHERE check_level>0 OR last_claim_time IS NOT NULL GROUP BY 1 ORDER BY 1"
}
{ echo "### before $L $(date -u +%T)"; snap
  echo "### nice_jobs $* ($L) $(date -u +%T)"
  DATABASE_URL=postgres://nice:nice@127.0.0.1:55433/nice_smoke $R/bin/w4/nice_jobs "$@" 2>&1; echo "rc=$?"
  echo "### after $L $(date -u +%T)"; snap; } >> $O 2>&1
