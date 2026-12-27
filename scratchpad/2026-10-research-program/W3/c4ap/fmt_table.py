#!/usr/bin/env python3
"""Turn the allpass.py lines of the given files into the markdown table of C4-AP.md section 4 (a)."""
import re
import sys

rows = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        if not line.startswith("b="):
            continue
        kv = dict(re.findall(r"([A-Za-z_|=1]+?)[=:]([0-9+]+)", line.replace("maxX_at_|Y|=1:", "mx=")
                             .replace("maxY_at_|X|=1:", "my=").replace("largest_key_class_x=", "cx=")
                             .replace(" y=", " cy=")))
        rows[int(kv["b"])] = kv
print("| b | s | alive x / y | Z | max X, Y=1 | max Y, X=1 | max min side | SM max min | SM max product | SM model | key classes x / y |")
print("|---|---|---|---|---|---|---|---|---|---|---|")
for b in sorted(rows):
    k = rows[b]
    print(f"| {b} | {k['s']} | {k['alive_x']} / {k['alive_y']} | {k['Z']} | {k['mx']} | {k['my']} | {k['max_min_side']} "
          f"| {k['SM_max_min']} | {k['SM_max_product']} | {k['SM_model_side']} | {k['cx']} / {k['cy']} |")
