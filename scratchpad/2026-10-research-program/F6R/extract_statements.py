# prints every statement of the scratch package without proofs (Appendix C of BLUEPRINT-F6R.md)
# usage: python3 -I extract_statements.py [--summary]
import re, sys, os
root = os.path.join(os.path.dirname(os.path.abspath(__file__)), "scratch-6rb-snapshot", "F6R")
order = ["Machine", "Prog", "Width", "Spec", "Arith", "Blocks", "Main"]
summary = "--summary" in sys.argv
tot = totsorry = 0
for i, mod in enumerate(order, 1):
    lines = open(os.path.join(root, mod + ".lean")).read().split("\n")
    out = []; nth = nsorry = 0; j = 0
    while j < len(lines):
        ln = lines[j]
        if re.match(r"^(theorem|lemma) ", ln):
            stmt = []
            while True:
                stmt.append(lines[j])
                if ":=" in lines[j]: break
                j += 1
            head, tail = lines[j].split(":=", 1)
            is_sorry = tail.strip() in ("by sorry", "sorry")
            body = []; q = j + 1
            while q < len(lines) and lines[q].strip() != "" and not re.match(r"^(theorem|lemma|def|/--|end |structure|noncomputable|inductive|abbrev|example)", lines[q]):
                body.append(lines[q]); q += 1
            if tail.strip() in ("by", "") and body and body[0].strip() == "sorry": is_sorry = True
            stmt[-1] = head.rstrip()
            nth += 1; nsorry += is_sorry
            out.append("\n".join(stmt) + ("   -- sorry" if is_sorry else "   -- PROVED"))
            j = q; continue
        j += 1
    tot += nth; totsorry += nsorry
    if summary:
        print(f"{mod}: {nth} statements, {nsorry} sorry, {len(lines)} lines")
    else:
        print(f"### C.{i} `F6R.{mod}` ({nth} statements, {nsorry} with `sorry`)\n\n```lean")
        print("\n".join(out))
        print("```\n")
print(f"Total: {tot} statements, {totsorry} with `sorry`, {tot - totsorry} proved.")
