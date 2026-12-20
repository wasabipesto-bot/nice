#!/bin/sh
# PR 136 referee B, third stage (one process at a time, run under nice -n 19 by the caller)
set -e
cd ~/claude/contrib-check-pr136-b
/opt/homebrew/bin/python3 -I certpy.py ends_input.txt > certpy.out
./scan 28 > scan28.out
echo done > run3.done
