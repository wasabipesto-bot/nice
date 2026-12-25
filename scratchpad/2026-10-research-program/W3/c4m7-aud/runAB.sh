#!/bin/sh
cd "$(dirname "$0")"
echo "runAB driver $$" >> pids.txt
. ./jobA.sh
. ./jobB.sh
