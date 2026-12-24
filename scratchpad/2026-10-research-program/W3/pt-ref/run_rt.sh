#!/bin/bash
# one process at a time, in sequence
cd ~/claude/w3-ptref || exit 1
cc -O2 -o rt rt.c || exit 1
./rt 22 11 strict > rt_22.txt 2> rt_22.err; date -u > rt_22.done
./rt 26 7 > rt_26_K7.txt 2> rt_26_K7.err; date -u > rt_26_K7.done
./rt 34 5 > rt_34_K5.txt 2> rt_34_K5.err; date -u > rt_34_K5.done
./rt 26 8 > rt_26_K8.txt 2> rt_26_K8.err; date -u > rt_26_K8.done
