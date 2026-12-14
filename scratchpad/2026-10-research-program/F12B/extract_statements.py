#!/usr/bin/env python3
"""extract_statements.py: Appendix C of BLUEPRINT-F12B.md.  Prints every definition and every statement
(doc comment, name, hypotheses, conclusion; proofs omitted) of F12B/scratch-12b-snapshot/F12B/*.lean,
and a table of counts on stderr."""
import re, sys, os
root = os.path.join(os.path.dirname(os.path.abspath(__file__)), "scratch-12b-snapshot", "F12B")
mods = ["Defs", "Scale", "Fourier", "Bins", "Linear", "Shift", "Tail", "Drift", "Freq", "Binary",
        "Junctions", "TwoRun", "Blocks", "Decomp", "Short", "Long", "Main"]
tot = [0, 0, 0]
for i, mod in enumerate(mods, 1):
    src = open(os.path.join(root, mod + ".lean"), encoding="utf-8").read().split("\n")
    out = []; k = 0; nthm = nsorry = 0
    while k < len(src):
        line = src[k]
        if line.startswith("/--"):
            doc = []
            while True:
                doc.append(src[k])
                if src[k].rstrip().endswith("-/"): break
                k += 1
            k += 1
            out.extend(doc); continue
        if re.match(r"^(noncomputable def|def|theorem|structure) ", line):
            blk = []
            is_thm = line.startswith("theorem")
            while k < len(src):
                blk.append(src[k])
                r = src[k].rstrip()
                if is_thm and (r.endswith(":= by") or r.endswith(":=")): break
                if not is_thm and (k + 1 >= len(src) or src[k + 1].strip() == ""): break
                k += 1
            k += 1
            if is_thm:
                nthm += 1
                r = blk[-1].rstrip()
                blk[-1] = (r[: -len(":= by")] if r.endswith(":= by") else r[: -len(":=")]).rstrip()
                body = []
                while k < len(src) and src[k].strip() != "":
                    body.append(src[k]); k += 1
                if len(body) == 1 and body[0].strip() == "sorry":
                    nsorry += 1
                else:
                    blk.append("  -- proved in the scratch package")
            out.extend(blk); out.append(""); continue
        k += 1
    print(f"### C.{i} `F12B.{mod}` ({nthm} statements, {nsorry} with `sorry`)\n")
    print("```lean"); print("\n".join(out).rstrip()); print("```\n")
    tot[0] += nthm; tot[1] += nsorry; tot[2] += len(src)
    print(f"{mod}: {nthm} statements, {nsorry} sorry, {len(src)} lines", file=sys.stderr)
print(f"TOTAL: {tot[0]} statements, {tot[1]} sorry, {tot[2]} lines", file=sys.stderr)
