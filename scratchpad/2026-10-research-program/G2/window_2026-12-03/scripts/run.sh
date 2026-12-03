#!/bin/sh
# run.sh NAME CMD...: window 4. Starts CMD under setsid nohup in its own session (process group = its PID),
# records "NAME PGID" in $W/pgids, output to $W/out/NAME.out. Prints the PGID.
W=$HOME/claude-exp-2026-12-03-w4; NAME=$1; shift
mkdir -p $W/out
setsid nohup "$@" > $W/out/$NAME.out 2>&1 < /dev/null &
P=$!
echo "$NAME $P" >> $W/pgids
echo "$NAME pgid=$P started $(date -u +%T)"
