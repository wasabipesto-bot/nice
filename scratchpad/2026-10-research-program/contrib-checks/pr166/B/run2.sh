#!/bin/sh
# PR 166 referee B, run 2: scalar checks.
cd "$(dirname "$0")"
nice -n 19 /opt/homebrew/bin/python3 -I -B t5_scalar.py > t5.out 2>&1
touch run2.done
