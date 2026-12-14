#!/usr/bin/env python3
"""extract_statements.py: Appendix C of BLUEPRINT-F12.md.  Prints every definition and every statement
(doc comment, name, hypotheses, conclusion; proofs omitted) of F12/scratch-12-snapshot/F12/*.lean."""
import re, sys, os
root = os.path.join(os.path.dirname(os.path.abspath(__file__)), "scratch-12-snapshot", "F12")
mods = ["Defs", "Digits", "Forms", "Bridge", "Trig", "Expsum", "Split", "Cert", "Endgame", "Main"]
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
        if re.match(r"^(noncomputable def|def|theorem) ", line):
            blk = []
            is_thm = line.startswith("theorem")
            while k < len(src):
                blk.append(src[k])
                if is_thm and src[k].rstrip().endswith(":= by"): break
                if not is_thm and (k + 1 >= len(src) or src[k + 1].strip() == ""): break
                k += 1
            k += 1
            if is_thm:
                nthm += 1
                blk[-1] = blk[-1].rstrip()[: -len(":= by")].rstrip()
                body = []
                while k < len(src) and src[k].strip() != "":
                    body.append(src[k]); k += 1
                if len(body) == 1 and body[0].strip() == "sorry":
                    nsorry += 1
                else:
                    blk.append("  -- proved in the scratch package (from the statements above)")
            out.extend(blk); out.append(""); continue
        k += 1
    print(f"### C.{i} `F12.{mod}` ({nthm} statements, {nsorry} with `sorry`)\n")
    print("```lean"); print("\n".join(out).rstrip()); print("```\n")
