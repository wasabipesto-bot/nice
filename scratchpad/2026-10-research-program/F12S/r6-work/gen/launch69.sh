#!/bin/bash
# launch69.sh INFLIGHT_PID (builder D): wait for the in-flight lock compile to end; compile the remaining data files
# (stream 0, sequential); start stream 1 (A + B5) and stream 2 (B4) in parallel outside the lock; when both end
# with STREAM DONE, compile the M3 files through the lock (they import Mathlib).
cd ~/research/f12s-r6 || exit 1
G=gen-d
while kill -0 $1 2>/dev/null; do sleep 10; done
$G/stream69.sh $G/orderS0.txt $G/batchS0.log || exit 1
$G/stream69.sh $G/orderS1.txt $G/batchS1.log &
P1=$!
$G/stream69.sh $G/orderS2.txt $G/batchS2.log &
P2=$!
echo "LAUNCH streams pid $P1 (S1) $P2 (S2) $(date -u +%FT%TZ)" >> $G/batchS0.log
wait $P1; wait $P2
if tail -1 $G/batchS1.log | grep -q "STREAM DONE" && tail -1 $G/batchS2.log | grep -q "STREAM DONE"; then
  exec $G/batch69c.sh $G/lean4/order_M3.txt $G/batchM3.log
else
  echo "M3 NOT STARTED: a stream failed $(date -u +%FT%TZ)" >> $G/batchS0.log
fi
