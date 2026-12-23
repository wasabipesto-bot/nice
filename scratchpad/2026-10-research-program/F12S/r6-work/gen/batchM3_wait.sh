#!/bin/bash
# after the batch with PID $1 has exited (and ended with BATCH DONE), compile the M3 files in order
while kill -0 $1 2>/dev/null; do sleep 60; done
if ! tail -1 $3 | grep -q "BATCH DONE"; then echo "M3 NOT STARTED: previous batch did not finish $(date -u +%FT%TZ)" >> $3; exit 1; fi
exec ~/research/f12s-r6/gen-d/batch69c.sh $2 $3
