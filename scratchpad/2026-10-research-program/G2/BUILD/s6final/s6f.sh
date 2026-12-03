#!/bin/bash
# s6f.sh: S6 final end-to-end proof at dd8d9188, eventeo, local stack only.
# Source: ~/research/s6f/src (git archive of dd8d9188, no worktree). Target ~/research/t/s6f (debug, new).
# Container s6f-pg on 127.0.0.1:55437 (left running). APIs on 127.0.0.1:18710 (item 1/3), 18711 (restart test),
# 18713 (refusals, its own database), proxy 18712. Every process stopped by its recorded PID.
. "$HOME/research/scripts/env.sh"
R6=$HOME/research/s6f; SRCD=$R6/src; O=$R6/out; mkdir -p $O
export PATH=$HOME/research/prs/pgbin:$PATH
PG=postgres://nice:nice@127.0.0.1:55437; DB=s6f_small; DBR=s6f_refusals
export CARGO_TARGET_DIR=$HOME/research/t/s6f NICE_BUILD_SHA=dd8d9188 CARGO_BUILD_JOBS=3
T=$CARGO_TARGET_DIR/debug
log() { echo "$(date -u +%FT%T) $*" | tee -a $O/rc.txt; }
step=${1:-all}

if [ $step = all ] || [ $step = build ]; then
log "build start (src $(cat $SRCD/.s6f-ref 2>/dev/null))"
cd $SRCD
nice -n 12 cargo build --locked -p nice_api -p nice_jobs -p nice_client > $O/build.txt 2>&1; log "build api+jobs+client rc=$?"
nice -n 12 cargo test --locked --no-run -p nice_client > $O/build_test.txt 2>&1; log "build client tests rc=$?"
for s in insert_midout_fields insert_new_fields; do
  I=$R6/$s; mkdir -p $I/src; cp $SRCD/rust-toolchain.toml $I/; cp $SRCD/scripts/$s.rs $I/src/main.rs; cp $SRCD/Cargo.lock $I/
  cat > $I/Cargo.toml <<TOML
[package]
name = "$s"
version = "0.0.0"
edition = "2024"

[dependencies]
nice_common = { path = "$SRCD/common", features = ["database"] }
clap = { version = "4.6", features = ["derive"] }
read_input = "0.8"

[workspace]
TOML
  (cd $I && CARGO_TARGET_DIR=$HOME/research/t/s6f-ins nice -n 12 cargo build > $O/build_$s.txt 2>&1); log "build $s rc=$?"
done
fi

if [ $step = all ] || [ $step = db ]; then
podman rm -f s6f-pg > /dev/null 2>&1
podman run -d --name s6f-pg -p 127.0.0.1:55437:5432 -e POSTGRES_USER=nice -e POSTGRES_PASSWORD=nice -e POSTGRES_DB=nice docker.io/library/postgres:17 > $O/pg.txt 2>&1
for i in $(seq 60); do psql $PG/nice -qc "select 1" >/dev/null 2>&1 && break; sleep 2; done
log "container s6f-pg up: $(podman ps --filter name=s6f-pg --format '{{.Status}} {{.Ports}}')"
for d in $DB $DBR; do psql $PG/nice -qc "CREATE DATABASE $d" >> $O/create.txt 2>&1; psql $PG/$d -f $SRCD/schema/schema.sql > $O/schema_$d.txt 2>&1
  log "schema into $d: ERROR lines $(grep -c ERROR $O/schema_$d.txt)"; done
INS=$HOME/research/t/s6f-ins/debug/insert_midout_fields
for d in $DB $DBR; do
  for a in "10 midout:0,1,0" "12 midout:1,2,1" "13 midout:1,2,1"; do set -- $a
    echo y | DATABASE_URL=$PG/$d $INS --base $1 --coordinate $2 --any-coordinate > $O/ins_${d}_$1.txt 2>&1; log "insert base $1 $2 into $d rc=$?"
  done
  log "$d fields per base: $(psql $PG/$d -Atc 'select base_id, count(*) from midout_fields group by 1 order by 1' | tr '\n' ' ') chunks: $(psql $PG/$d -Atc 'select count(*) from midout_chunks')"
done
fi

if [ $step = all ] || [ $step = item1 ]; then
DATABASE_URL=$PG/$DB ROCKET_ADDRESS=127.0.0.1 ROCKET_PORT=18710 nohup $T/nice_api >> $O/api18710.log 2>&1 < /dev/null &
echo $! > $O/api18710.pid; log "api 18710 pid $(cat $O/api18710.pid)"; sleep 4
cd $SRCD; s0=$(date +%s)
NICE_TEST_MIDOUT_DB=$PG/$DB NICE_TEST_MIDOUT_API=http://127.0.0.1:18710 NICE_TEST_MIDOUT_JOBS=$T/nice_jobs \
NICE_TEST_MIDOUT_API_BIN=$T/nice_api NICE_TEST_MIDOUT_API_PORT=18711 \
nice -n 12 cargo test --locked -p nice_client -- --test-threads 1 --nocapture local_api > $O/local_api.txt 2>&1; rc=$?
log "local_api tests rc=$rc $(( $(date +%s) - s0 )) s $(grep -h -o 'test result: [a-zA-Z]*\. [0-9]* passed; [0-9]* failed; [0-9]* ignored; [0-9]* measured; [0-9]* filtered out' $O/local_api.txt) SKIPPED-lines: $(grep -c SKIPPED $O/local_api.txt)"
fi

if [ $step = all ] || [ $step = refusals ]; then
DATABASE_URL=$PG/$DBR ROCKET_ADDRESS=127.0.0.1 ROCKET_PORT=18713 nohup $T/nice_api >> $O/api18713.log 2>&1 < /dev/null &
echo $! > $O/api18713.pid; log "api 18713 pid $(cat $O/api18713.pid)"; sleep 4
python3 -I $R6/refusals.py http://127.0.0.1:18713 $PG/$DBR > $O/refusals.out 2>&1; log "refusals rc=$? $(tail -1 $O/refusals.out)"
kill $(cat $O/api18713.pid); log "api 18713 stopped by pid"
fi
