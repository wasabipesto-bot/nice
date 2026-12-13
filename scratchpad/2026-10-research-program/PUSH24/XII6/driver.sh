#!/bin/bash
# Feeds pieces.txt to six workers. Restartable: completed pieces are skipped.
# Start:  cd ~/research/bridge6 && setsid nohup ./driver.sh </dev/null >>driver.log 2>&1 &
cd "$(dirname "$0")" || exit 1
echo $$ > driver.pid
mkdir -p out
echo "$(date -u +%FT%TZ) start driver pid=$$" >> progress.txt
xargs -P 6 -L 1 ./piece.sh < pieces.txt
echo "$(date -u +%FT%TZ) all done" >> progress.txt
