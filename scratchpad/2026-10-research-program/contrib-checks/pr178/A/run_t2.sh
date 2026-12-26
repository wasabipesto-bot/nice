#!/bin/bash
cd "$(dirname "$0")"
timeout 1500 /opt/homebrew/bin/python3 -I -B t2_averages.py > t2_out.txt 2>&1
echo "exit $?" > t2.marker
