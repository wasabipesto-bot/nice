#!/bin/bash
# api.sh NAME DB PORT: nice_api on 127.0.0.1:PORT against database DB of the smoke-pg container; detached; PID in runs/NAME.pid.
. "$HOME/research/scripts/env.sh"
NAME=$1; DB=$2; PORT=$3; O=$R/w4prep/runs; mkdir -p $O
echo "START $NAME $(date -u +%FT%T.%3N) db=$DB port=$PORT md5=$(md5sum $R/bin/smoke/nice_api | cut -c1-8)" >> $O/$NAME.log
DATABASE_POOL_SIZE=${POOL:-30} DATABASE_URL=postgres://nice:nice@127.0.0.1:55433/$DB ROCKET_ADDRESS=127.0.0.1 ROCKET_PORT=$PORT $R/bin/smoke/nice_api >> $O/$NAME.log 2>&1 &
P=$!; echo $P > $O/$NAME.pid; wait $P; echo "END $NAME $(date -u +%FT%T.%3N) rc=$?" >> $O/$NAME.log
