#!/usr/bin/env python3
"""Generate F12S/C38C45C46.lean and F12S/Remaining11.lean (INT10) from F12S/Remaining10.lean.

C38C45C46: `c12_65b_of_ordinary` (from `Lumen.UnitPairs.Ordinary` to the field type of `c12_65b`, by
`Lumen.UnitPairs.c12_65b`), and `c12_38_of_six`, `c12_46r_of_six`, `c12_45r_of_six`, with the six hypotheses
(`c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i`) and the conclusion written out as the field types'
text cut from Remaining10.lean (not rephrased); proofs are the bare terms `Lumen.FourThree.c12_38 ⟨…⟩`,
`Lumen.Mixed.c12_46r ⟨…⟩`, `Lumen.Mixed.c12_45r ⟨…⟩`.
Remaining11: the 20 fields: the 19 field blocks of `structure Remaining10` other than `c12_38`, `c12_46r`, `c12_45r`,
`c12_65b`, checked token by token (whitespace-split) against Remaining10.lean and written back unchanged, in order,
with `c12_65b` replaced in place by `c12_65o : Lumen.UnitPairs.Ordinary`.
Usage: python3 -I gen_remaining11.py <package dir>"""
import re, sys, pathlib
pkg = pathlib.Path(sys.argv[1])
src = (pkg / "F12S/Remaining10.lean").read_text()
lines = src.split("\n")
i = lines.index("structure Remaining10 : Prop where") + 1
blocks, cur = [], []
while lines[i].strip() != "":
    l = lines[i]
    if l.startswith("  /--") and cur:
        blocks.append(cur); cur = []
    cur.append(l); i += 1
blocks.append(cur)
named = []
for b in blocks:
    k = next(j for j, l in enumerate(b) if re.match(r"^  ([A-Za-z0-9_]+) :", l))
    name = re.match(r"^  ([A-Za-z0-9_]+) :", b[k]).group(1)
    named.append((name, b, b[k:]))  # (name, whole block, statement lines)
names = [n for n, _, _ in named]
assert len(names) == 23 and len(set(names)) == 23, names
body_tokens = " ".join(src[src.index("structure Remaining10 : Prop where"):].split("\n\n")[0].split())
stmt = {n: s for n, _, s in named}

def typ(n):
    """the field's type text: statement lines with the `  name : ` prefix removed (line breaks kept)"""
    s = stmt[n]
    first = s[0][len(f"  {n} : "):]
    return [first] + s[1:]

SIX = ["c12_64", "c12_65b", "c12_67", "c12_68", "c12_69", "c12_63i"]
REMOVED = ["c12_38", "c12_46r", "c12_45r"]

def binders():
    out = []
    for n in SIX:
        t = typ(n)
        out.append(f"    ({n} : {t[0]}")
        out.extend("  " + l for l in t[1:])
        out[-1] = out[-1] + ")"
    return out

def concl(field):
    t = typ(field)
    o = [f"    : {t[0]}"]
    o += ["  " + l for l in t[1:]]
    o[-1] += " :="
    return o

def thm(name, field, term, doc):
    o = [f"/-- {doc} -/", f"theorem {name}"]
    o += binders()
    o += concl(field)
    o.append(f"  {term} ⟨" + ", ".join(SIX) + "⟩")
    return o

c = ["""import F12S.Remaining10
import UpperRow
import FourThree
import Shifts

/-!
# F12S.C38C45C46: the fields `c12_38`, `c12_46r`, `c12_45r` from six other fields, and `c12_65b` from `Ordinary`

`c12_65b_of_ordinary` concludes the type of the field `c12_65b` exactly as in `Remaining10` from the narrower
hypothesis `Lumen.UnitPairs.Ordinary` (C12.65 (b) without its two enlarged ranges), by `Lumen.UnitPairs.c12_65b`
(pull request 142, `Lumen/Shifts.lean`).
`c12_38_of_six`, `c12_46r_of_six` and `c12_45r_of_six` take the six hypotheses `c12_64`, `c12_65b`, `c12_67`,
`c12_68`, `c12_69`, `c12_63i` with their types exactly as in `Remaining10`, and conclude the type of the field `c12_38`
(the row 4·3^j, j ≥ 14), resp. `c12_46r`, `c12_45r` (the mixed powers 2^i·3^j), exactly as in `Remaining10` (all
texts cut from `F12S/Remaining10.lean` by `int-tools/gen_remaining11.py`). Each proof is the contributed theorem
applied to the anonymous constructor of `Lumen.Dyadic.Given`: `Lumen.FourThree.c12_38` (pull request 140,
`Lumen/FourThree.lean`, with the generated `Generated/OddCert.lean`), `Lumen.Mixed.c12_46r`, `Lumen.Mixed.c12_45r`
(pull request 138, `Lumen/UpperRow.lean`, with the generated `Generated/MixedLedger.lean`). The contributed files
were checked by two AI referees each (`contrib-checks/pr138/`, `pr140/`, `pr142/`) and read by no person; the two
generated files are ours (referees' own generators, beside them in `Generated/`).
-/

namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55
"""]
t = typ("c12_65b")
c += ["/-- the field `c12_65b` (C12.65 (b)) from its ordinary cases, by `Lumen.UnitPairs.c12_65b` (pull request 142) -/",
      "theorem c12_65b_of_ordinary (h : Lumen.UnitPairs.Ordinary)"]
c += concl("c12_65b")
c.append("  Lumen.UnitPairs.c12_65b h")
c.append("")
c += thm("c12_38_of_six", "c12_38", "Lumen.FourThree.c12_38",
         "the field `c12_38` (C12.38) from the six fields, by `Lumen.FourThree.c12_38` (pull request 140)")
c.append("")
c += thm("c12_46r_of_six", "c12_46r", "Lumen.Mixed.c12_46r",
         "the field `c12_46r` (C12.46, restricted) from the six fields, by `Lumen.Mixed.c12_46r` (pull request 138)")
c.append("")
c += thm("c12_45r_of_six", "c12_45r", "Lumen.Mixed.c12_45r",
         "the field `c12_45r` (C12.45, restricted) from the six fields, by `Lumen.Mixed.c12_45r` (pull request 138)")
c += ["", "end F12S", ""]
(pkg / "F12S/C38C45C46.lean").write_text("\n".join(c))

O_BLOCK = [
    "  /-- C12.65 (b) for the ordinary cases only: |Z| = 1 with H ≤ 100 and |Z| = 2 with H ≤ 64; the two enlarged",
    "  ranges are `Lumen.UnitPairs.wide`, Lean (pull request 142). The rest of the field `c12_65b` of `Remaining10`",
    "  (`contrib/lumen/unit-residuals/`, `contrib-checks/pr94/CHECK-A.md`) -/",
    "  c12_65o : Lumen.UnitPairs.Ordinary",
]
fields = []   # (name, block lines)
unchanged = 0
for n, b, _ in named:
    if n in REMOVED:
        continue
    assert " ".join(" ".join(b).split()) in body_tokens, n  # token-by-token
    assert "\n".join(b) in src, n                            # verbatim
    if n == "c12_65b":
        fields.append(("c12_65o", O_BLOCK))
    else:
        fields.append((n, b)); unchanged += 1
assert len(fields) == 20 and unchanged == 19

r = ["""import F12S.Remaining10
import F12S.C38C45C46

/-!
# F12S.Remaining11: the theorem without the fields `c12_38`, `c12_46r`, `c12_45r`, with `c12_65b` narrowed

`Remaining11` holds 20 fields: the fields of `Remaining10` other than `c12_38`, `c12_46r` and `c12_45r`, copied
verbatim with their doc comments, in the same order, from `F12S/Remaining10.lean` (generated by
`int-tools/gen_remaining11.py`), except that `c12_65b` is replaced in place by the narrower `c12_65o :
Lumen.UnitPairs.Ordinary`. In `remaining10_of_remaining11` every kept field is a bare projection, `c12_65b` is
`c12_65b_of_ordinary` of the projection `c12_65o`, and `c12_38`, `c12_46r`, `c12_45r` are `c12_38_of_six`,
`c12_46r_of_six`, `c12_45r_of_six` (`F12S/C38C45C46.lean`) fed by five projections and the rebuilt `c12_65b`: the
three fields are DERIVED from six other fields, which stay hypotheses. `remaining11_of_remaining10` shows that
nothing is strengthened. Nothing audited is edited.
-/

namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55

/-- the fields of `Remaining10` other than `c12_38`, `c12_46r`, `c12_45r` (verbatim), with `c12_65b` narrowed to
`c12_65o`; 20 fields -/
structure Remaining11 : Prop where"""]
for n, b in fields:
    r.extend(b)
r.append("")
B65 = "(c12_65b_of_ordinary R.c12_65o)"
six = " ".join(B65 if n == "c12_65b" else f"R.{n}" for n in SIX)
r.append("/-- every kept field is a bare projection; `c12_65b` from `c12_65o`; `c12_38`, `c12_46r`, `c12_45r` from five")
r.append("projections and the rebuilt `c12_65b` by `C38C45C46` -/")
r.append("theorem remaining10_of_remaining11 (R : Remaining11) : Remaining10 where")
for n in names:
    if n == "c12_65b":
        r.append(f"  c12_65b := c12_65b_of_ordinary R.c12_65o")
    elif n in REMOVED:
        r.append(f"  {n} := {n}_of_six {six}")
    else:
        r.append(f"  {n} := R.{n}")
r.append("")
r.append("/-- every field of `Remaining11` follows from `Remaining10` by a projection (`c12_65o` from the full field")
r.append("`c12_65b` in one line): nothing is strengthened -/")
r.append("theorem remaining11_of_remaining10 (R : Remaining10) : Remaining11 where")
for n, _ in fields:
    if n == "c12_65o":
        r.append("  c12_65o := fun m x Z hm hx hx' hc hz ha => "
                 "R.c12_65b m x Z hm hx hx' hc hz (ha.elim Or.inl (fun h => Or.inr (Or.inr (Or.inl h))))")
    else:
        r.append(f"  {n} := R.{n}")
r.append("")
r.append("/-- `Niceness.conj12` from the 20 hypotheses of `Remaining11` -/")
r.append("theorem conj12_of_remaining11 (R : Remaining11) : Niceness.conj12 :=")
r.append("  conj12_of_remaining10 (remaining10_of_remaining11 R)")
r.append("")
r.append("end F12S")
r.append("")
(pkg / "F12S/Remaining11.lean").write_text("\n".join(r))
print("fields", [n for n, _ in fields])
