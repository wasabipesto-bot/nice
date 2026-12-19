#!/bin/bash
cd ~/research/contrib-check-pr104-a
ulimit -v 3000000
echo "start $(date -u +%T)"
timeout 3000 python3 -I lemtest.py short
echo "short exit $? $(date -u +%T)"
timeout 5400 python3 -I lemtest.py real 2
echo "real exit $? $(date -u +%T)"
