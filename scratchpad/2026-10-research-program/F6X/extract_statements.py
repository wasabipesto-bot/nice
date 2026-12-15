# prints every definition and statement of the scratch package without proofs (Appendix B of BLUEPRINT-F6X.md)
# usage: python3 -I extract_statements.py     (reads scratch-6x-snapshot/F6X/*.lean)
import re, os
root = os.path.join(os.path.dirname(os.path.abspath(__file__)), "scratch-6x-snapshot", "F6X")
order = ["Defs", "Rows", "Phase", "Count", "Cert", "Main"]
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
                if re.search(r"(:=( by)?|where)\s*$", lines[j]) or " := " in lines[j]: break
                j += 1
            body = []; q = j + 1
            while q < len(lines) and lines[q].strip() != "" and not re.match(r"^(theorem|lemma|def|/--|end |structure|noncomputable)", lines[q]):
                body.append(lines[q]); q += 1
            is_sorry = (len(body) >= 1 and body[0].strip() == "sorry")
            nth += 1; nsorry += is_sorry
            kernel = any("decide +kernel" in b for b in body) or "decide +kernel" in stmt[-1]
            if " := " in stmt[-1] and not re.search(r"(:=( by)?|where)\s*$", stmt[-1]):
                kernel = kernel or "decide +kernel" in stmt[-1]
                stmt[-1] = stmt[-1].split(" := ")[0]
            stmt[-1] = re.sub(r"\s*(:=( by)?|where)\s*$", "", stmt[-1])
            name = stmt[0].split()[1]
            show = not (mod == "Cert" and re.search(r"_(30|31|33|34|35)$", name))
            if show:
                out.append("\n".join(stmt) + ("   -- sorry" if is_sorry else
                                              ("   -- PROVED (kernel evaluation)" if kernel else "   -- PROVED")))
            j = q; continue
        if re.match(r"^(def|noncomputable def|structure|instance) ", ln):
            blk = []
            while j < len(lines) and lines[j].strip() != "":
                blk.append(lines[j]); j += 1
            out.append("\n".join(blk)); continue
        j += 1
    tot += nth; totsorry += nsorry
    extra = " (shown for k = 29; the same seven statements for 30, 31, 33, 34, 35)" if mod == "Cert" else ""
    print(f"### B.{i} `F6X.{mod}` ({nth} statements, {nsorry} with `sorry`){extra}\n\n```lean")
    print("\n".join(out))
    print("```\n")
print(f"Total: {tot} statements, {totsorry} with `sorry`, {tot - totsorry} proved.")
