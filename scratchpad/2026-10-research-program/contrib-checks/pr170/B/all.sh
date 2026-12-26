#!/bin/sh
# one sequential run: mutants first, then the full tests; marker at the end
P=/opt/homebrew/bin/python3
for a in "mut1 4" "mut2 4" "mut3 4" "two 10" "one 6"; do
  echo "== $a"; $P -I gadgets.py $a
done
echo done > DONE
