#!/bin/sh
# usage: run.sh name gen-args...  ; writes name.cases and name.out (cases joined with ends)
name=$1; shift
nice -n 19 /opt/homebrew/bin/python3 -I gen.py "$@" > $name.cases
awk '{print $1, $2}' $name.cases | nice -n 19 ./ends > $name.ends
paste -d' ' $name.cases $name.ends > $name.out
wc -l $name.out
