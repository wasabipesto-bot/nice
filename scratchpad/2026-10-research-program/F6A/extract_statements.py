# prints every definition and statement of the scratch package without proofs (Appendix C of BLUEPRINT-F6A.md)
import re, sys, os
root = os.path.join(os.path.dirname(os.path.abspath(__file__)), "scratch-6a-snapshot", "F6A")
order = ["Defs", "Arith", "Prefix", "Params", "Inj", "Expand", "Length", "Count", "Main"]
tot = totsorry = 0
for i, mod in enumerate(order, 1):
    lines = open(os.path.join(root, mod + ".lean")).read().split("\n")
    out = []; nth = nsorry = 0; j = 0
    while j < len(lines):
        ln = lines[j]
        if re.match(r"^(theorem|lemma) ", ln):
            stmt = []; 
            while True:
                stmt.append(lines[j])
                if re.search(r":=( by)?\s*$", lines[j]): break
                j += 1
            # proved or sorry?
            body = []; q = j + 1
            while q < len(lines) and lines[q].strip() != "" and not re.match(r"^(theorem|lemma|def|/--|end |structure|noncomputable)", lines[q]):
                body.append(lines[q]); q += 1
            is_sorry = (len(body) >= 1 and body[0].strip() == "sorry")
            nth += 1; nsorry += is_sorry
            stmt[-1] = re.sub(r"\s*:=( by)?\s*$", "", stmt[-1])
            out.append("\n".join(stmt) + ("   -- sorry" if is_sorry else "   -- PROVED"))
            j = q; continue
        if re.match(r"^(def|noncomputable def|structure|instance) ", ln):
            blk = []
            while j < len(lines) and lines[j].strip() != "":
                blk.append(lines[j]); j += 1
            out.append("\n".join(blk)); continue
        j += 1
    tot += nth; totsorry += nsorry
    print(f"### C.{i} `F6A.{mod}` ({nth} statements, {nsorry} with `sorry`)\n\n```lean")
    print("\n".join(out))
    print("```\n")
print(f"Total: {tot} statements, {totsorry} with `sorry`, {tot - totsorry} proved.")
