#!/bin/sh
# PR 136 referee B, second stage (one process at a time, run under nice -n 19 by the caller)
set -e
cd ~/claude/contrib-check-pr136-b
/usr/bin/cc -O2 -o ends ends.c
/opt/homebrew/bin/python3 -I lists.py Ledger.lean > lists.out
./ends dump < dump_input.txt > dump.out
/opt/homebrew/bin/python3 -I valid.py < dump.out > valid.out
./ends 3000000 < ends_input.txt > ends.out
echo done > run2.done
