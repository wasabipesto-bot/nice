#!/bin/sh
# referee B, PR 286: the four runs in sequence, one process at a time
cd "$(dirname "$0")"
echo $$ > pid.txt
nice -n 19 python3 -I -B hinge.py small > log_hinge_small.txt 2>&1
nice -n 19 python3 -I -B mass.py main > log_mass_main.txt 2>&1
nice -n 19 python3 -I -B mass.py mut > log_mass_mut.txt 2>&1
nice -n 19 python3 -I -B hinge.py large > log_hinge_large.txt 2>&1
echo finished > MARKER_done
