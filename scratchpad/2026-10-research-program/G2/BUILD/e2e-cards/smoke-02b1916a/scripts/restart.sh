#!/bin/bash
# restart.sh CLIENTNAME: with CLIENTNAME running under --repeat directly against the API (127.0.0.1:18700):
# after its first recorded submission, wait 40 s (mid-field), stop the API by its recorded PID, start it again
# 30 s later, then wait for the client's next recorded submission and stop the client by its recorded PID.
cd "$HOME/research/smoke"; C=runs/$1.log; O=runs/restart.txt
rec() { grep -c "recorded (submission\|recorded as a check" "$C"; }
until [ "$(rec)" -ge 1 ]; do sleep 0.2; done
echo "$(date -u +%FT%T.%3N) client's first submission recorded; waiting 40 s" >> $O
sleep 40
P=$(cat runs/api.pid); echo "$(date -u +%FT%T.%3N) kill -TERM API $P" >> $O; kill -TERM $P
while kill -0 $P 2>/dev/null; do sleep 0.1; done; echo "$(date -u +%FT%T.%3N) API $P gone" >> $O
sleep 30
POOL=20 nohup setsid bash scripts/api.sh api nice_smoke 18700 > /dev/null 2>&1 < /dev/null &
sleep 1; echo "$(date -u +%FT%T.%3N) API restarted, PID $(cat runs/api.pid)" >> $O
N=$(rec); until [ "$(rec)" -gt "$N" ]; do sleep 0.2; done
echo "$(date -u +%FT%T.%3N) client's next submission recorded ($(rec) in all); kill -TERM client $(cat runs/$1.pid)" >> $O
kill -TERM "$(cat runs/$1.pid)"
