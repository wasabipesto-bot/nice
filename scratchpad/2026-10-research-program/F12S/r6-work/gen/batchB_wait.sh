#!/bin/bash
# start batch B after batch A (PID given) has exited
while kill -0 $1 2>/dev/null; do sleep 60; done
echo "BATCH A ENDED, starting B $(date -u +%FT%TZ)" >> $3
exec ~/research/f12s-r6/gen-d/batch69b.sh $2 $3
