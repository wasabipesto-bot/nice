#!/bin/bash
PY=~/claude/line-a/venv/bin/python
while read -r tag rest; do
  nice -n 19 timeout 200 $PY fam.py $tag $rest > log_$tag.txt 2>&1
  $PY -c "
import json; r=json.load(open(\"fam_$tag.json\")); print(\"$tag\", r[\"arc_violations\"], r[\"A1_window_exact\"], \"four_ext_union\", r[\"four_ext_union\"], \"Gext\", r[\"G_ext\"], \"A1\", r[\"A1_bound_4E_form\"], \"T0&T2\", r[\"pair_intersections\"][\"T0&T2\"], \"T2&S1\", r[\"pair_intersections\"][\"T2&S1\"])"
done <<LIST
E25j5x 25 5 -1 211 720 268 720
E25j5a 25 5 -1 224 720 272 720
E27x 27 6 -1 211 720 268 720
E27a 27 6 -1 224 720 272 720
E29j5x 29 5 -1 211 720 268 720
E29j5a 29 5 -1 224 720 272 720
E25j9x 25 9 -1 211 720 268 720
LIST
