#!/bin/bash
# csv.sh: the run's database rows as CSV into $R/w4prep/csv (as the morning's e2e-cards/eventeo/csv).
. "$HOME/research/scripts/env.sh"; O=$R/w4prep/csv; mkdir -p $O
q() { podman exec -i smoke-pg psql -U nice -d nice_smoke --csv -c "$2" > $O/nice_smoke_$1.csv; }
q bases "SELECT * FROM bases ORDER BY id"
q midout_bases "SELECT * FROM midout_bases ORDER BY 1"
q midout_chunks "SELECT * FROM midout_chunks ORDER BY id"
q midout_claims "SELECT * FROM midout_claims ORDER BY id"
q midout_fields_touched "SELECT * FROM midout_fields WHERE check_level > 0 OR last_claim_time IS NOT NULL ORDER BY id"
q midout_job_state "SELECT * FROM midout_job_state"
q midout_submissions "SELECT * FROM midout_submissions ORDER BY id"
q cache_search_daily_totals "SELECT * FROM cache_search_daily_totals ORDER BY 1,2,3"
wc -l $O/*.csv
