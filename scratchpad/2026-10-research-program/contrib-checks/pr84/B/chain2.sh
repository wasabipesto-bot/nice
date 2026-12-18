#!/bin/sh
cd ~/claude/contrib-check-pr84-b
while [ ! -f chain.done ]; do sleep 30; done
nice -n 19 /opt/homebrew/bin/python3 -I mech.py above 2 40 > mech_above.out 2> mech_above.err
nice -n 19 /opt/homebrew/bin/python3 -I mech.py below 2 40 > mech_below.out 2> mech_below.err
echo DONE > chain2.done
