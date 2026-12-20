import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-20"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def since(p, head, line):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5)
    files[p] = t[:i] + t[i:j].rstrip("\n") + "\n" + line + "\n\n" + t[j+1:]

src75 = (R/"RECORDER-SCRATCH/r75.py").read_text(); ns = {"DAY": DAY, "re": re}
exec(src75[src75.index("OLDWEAK_RE ="):src75.index("CORR_BASES =")], ns)
BASES = ns["BASES"]; WEAK75 = ns["WEAK"]
src78 = (R/"RECORDER-SCRATCH/r78.py").read_text(); ns78 = {"DAY": DAY, "ST": "15:26"}
exec(src78[src78.index('\nLEAN = ("the derivation'):src78.index('\nMAP = ("By')], ns78)
LEAN78 = ns78["LEAN"]; L78c = LEAN78[0].upper() + LEAN78[1:]
MARK = f" [superseded {DAY} {ST} UTC: now 25 hypotheses, two narrowed, 14 statements proved, eight audits (F12S.11)]"

LEAN = ("the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.11; 105 files, "
        "eight audits): `conj12_of_remaining9 : Remaining9 → Niceness.conj12` derives Dan's statement, imported unchanged, from "
        "25 recorded results taken as hypotheses, two of them narrowed (C12.45 only for 3 ≤ i ≤ 10; C12.46 only at its 194 "
        "bases with i ≤ 10 or m < 10⁹), with 14 statements proved there; `c12_55f` (C12.55b) is NOT proved, it is no longer "
        "used; `c12_43L0_holds` and `c12_55n_holds` stay proved but are no longer used by the main theorem; this is not a Lean "
        "proof of conjecture 12")
MAP = ("By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a "
       "result), of the 25 hypotheses **11 are written mathematics** (in Round 5's ranking: C12.45 for 3 ≤ i ≤ 10, C12.62, "
       "C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34), each more than eight legs away and, for "
       "ranks 4 to 10, needing a certified evaluator, and **14 contain computations a kernel cannot replay** (C12.1, C12.9, "
       "C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.65 (b), C12.41, C12.58, C12.35, C12.40, C12.38, C12.46 as "
       "narrowed).")
WEAK = WEAK75.replace("the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3)",
                      "the assembly checked in Lean (F12S.2), with 14 statements proved there by now (F12S.3–F12S.11)")
assert WEAK != WEAK75
STATUS = ("**Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). "
          "Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for "
          + BASES + "; every contributed step checked at least twice by independent AI referees; the chain read a third time "
          "as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; " + LEAN + "; separately every b ≥ 10^5,592,406 + 1 in "
          "Lean (C12.24); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the "
          "contributor Lumen (pull requests 60–106) on top of this program's XII-series. " + WEAK + ". " + MAP)
NOTP = "This is not a Lean proof of conjecture 12."

E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
TF11 = f"""## F12S.11 Conjecture 12 in Lean, round INT8: `c12_55f` bypassed (`conj12_of_remaining8`, 25 hypotheses) and `c12_45`, `c12_46` narrowed (`conj12_of_remaining9`, 25 hypotheses, two narrowed); 14 statements proved; 105 files; the eighth audit. {NOTP} (2026-12-20 16:33–17:32 UTC; eventeo; `F12S/conj12s/NOTES-INT8.md`, `NOTES-SMOOTH.md`, `AUDIT-INT8.md`, `README.md`, `build-all.log`)

- **What it is:** `F12S/C55/Assembly2.lean`: `c12_55_holds'`, C12.55's statement from `c12_57_holds`, `c12_56_holds` and the
  rows, without `c12_55f`. `F12S/Remaining8.lean`: `Remaining8` = `Remaining7` minus `c12_55f` (25 fields),
  `conj12_of_remaining8`; `c12_55f_of_shapes` (the field follows from its restriction to m = 4P, 8P, 2^i, 3·2^i);
  `f62_of_units`. `F12S/Smooth/Leaves.lean`, `Big.lean`: `smooth_big`, no nice two-run number at m = 2^i·3^j ≥ 10⁹ with
  i ≥ 11, j ≥ 3, given `c12_62`, `c12_63i` and the proved `c12_0`. `F12S/Remaining9.lean`: `Remaining9`, with `c12_45`,
  `c12_46` replaced by the weaker `c12_45r` (3 ≤ i ≤ 10 only) and `c12_46r` (only its bases with i ≤ 10 or m < 10⁹: 194 of
  591, counted again by the auditor); `conj12_of_remaining9`; both maps between `Remaining8` and `Remaining9` compile.
- **Exact wording:** `c12_55f` is NOT proved; it is no longer used. `c12_43L0_holds` and `c12_55n_holds` stay proved but are no
  longer used by the main theorem.
- **Build:** full rebuild from empty, 105 of 105 files, 32 of 32 axiom lines exactly [propext, Classical.choice, Quot.sound]
  (integrator 16:38:36–16:53:22 UTC; the auditor's own rebuild also 105 of 105).
- **Audit verdict (verbatim):** "**NO DEFECT IN THE LEAN. ONE WORDING DEFECT IN `README.md`.** Remarks (§10) are not defects."
  The auditor confirmed by a cone search that `c12_55f`, `In55`, `c12_43L0_holds` and `c12_55n_holds` are outside the
  dependency cone of both new main theorems (the same search finds them under `conj12_of_remaining7`); that each narrowed
  field is the full one with one extra hypothesis; that the three proof copies in `Remaining9.lean` (forced by a
  circularity through `In59`) differ from their originals only in where `c12_0` comes from. The wording defect (a stale
  row of the README's ranking) and two remarks on wording were corrected by the director in `int-tools/gen_readme9.py`;
  README regenerated 17:32 UTC. Not covered: whether the 25 hypotheses are true; the earlier audited files; the kernel and
  Mathlib.
- {NOTP} Eight audits now.

"""
TF10 = f"""## F12S.10 Conjecture 12 in Lean: the round-5 design (an assessment, not a result) — what the finite method of C12.77 reaches, two reductions that need no new mathematics (B0, B1), three leads, and what still needs certified numerics (2026-12-20; `F12S/DESIGN-ROUND5.md`, sketches under `F12S/sketch/`)

- **The answer in short (the designer's):** (a) the finite method of `finite-square` (C12.77) reaches none of the other eleven
  written hypotheses: it tests one progression of square labels and loses a factor 1.57 in m, while the remaining ledgers
  have 1.07 to 1.6 of room and each tests an address arc or a pair of digits; (b) `c12_55f` is not needed for the derivation
  (B0; since C12.57 and C12.56 are Lean theorems); (c) `c12_45` follows for i ≥ 11, and 397 of the 591 bases of `c12_46`,
  from engines already in the package (B1); (d) `c12_62` would follow from `c12_64`, `c12_65b` and `c12_65a_holds`
  (`f62_of_units`; cosmetic, deliberately not taken); (e) ranks 4 to 12 need about 5 to 19 legs each and, for ranks 4 to
  10, a certified evaluator (Part 4 is the requirement list); (f) no wrong or missing step found in the written proofs it
  read in full; no ledger recomputed.
- **Facts from exact computation:** at m = 9·2^i (i = 7, 8, 9) the digit m − 3 has both ends about m/9, so that row cannot be
  closed digit by digit (confirming `nine-dyadic`'s sentence); `c12_55s` is used only from i = 44 (`c12_58` covers
  22 ≤ i ≤ 43).
- **Three leads** (not blueprints): L1, an engine for many small walls (would finish `c12_45r`, the part of `c12_46r` above
  10⁹ and the written part of `c12_38`); L2, `c12_55f` at the shape 2^i would give the written part of C12.37 from e = 44;
  L3, walls for the table of C12.68 (at least 15 legs).
- **Part 4, certified numerics:** enclosures of π, sin/sinc and roots at rational arguments; sums of up to 8,192 terms with
  tails; block maxima; exact integer certificates; rows per field from 7 (`c12_55s`) to 43,456 (`c12_68`); smallest
  margins 1.6 % (`c12_62`), 2.5 % (`c12_64`), 1.56·10⁻⁵ absolute (`c12_68`).
- **Trust:** a design and assessment by one designer; B0 and B1 entered the package in F12S.11 and were audited there.

"""
rep(E, HDR, HDR + TF11 + TF10)
since(E, "## C12.55 ", f"- **Since** ({DAY} {ST} UTC): its §5.2 with C12.47 (C12.55b) is no longer an input of the Lean derivation: C12.55's statement is proved in Lean without it (`c12_55_holds'`, F12S.11) from C12.57 and C12.56 and the rows; the written chain is unchanged.")
since(E, "## C12.55b ", f"- **Since** ({DAY} {ST} UTC): NOT proved in Lean; no longer used by the Lean derivation (F12S.11). What is left of it: m = 4P, 8P, 2^i, 3·2^i (`c12_55f_of_shapes`); at 2^i it would give the written part of C12.37 from e = 44 (lead L2).")
since(E, "## C12.45 ", f"- **Since** ({DAY} {ST} UTC): in Lean for i ≥ 11 at m ≥ 10⁹ (`smooth_big`, F12S.11), given C12.62 and C12.63 (i); a hypothesis of the package only for 3 ≤ i ≤ 10 (`c12_45r`).")
since(E, "## C12.46 ", f"- **Since** ({DAY} {ST} UTC): in Lean for its bases with i ≥ 11 at m ≥ 10⁹ (`smooth_big`, F12S.11), given C12.62 and C12.63 (i); a hypothesis of the package only at its 194 bases with i ≤ 10 or m < 10⁹ (`c12_46r`).")
since(E, "## C12.57 ", f"- **Since** ({DAY} {ST} UTC): its Lean proof now also closes the class (4; 2; 16) above 9·10¹² in the derivation, replacing C12.55b there (F12S.11).")
since(E, "## C12.56 ", f"- **Since** ({DAY} {ST} UTC): its Lean proof is one of the inputs of `c12_55_holds'` (F12S.11).")
since(E, "## C12.72 ", f"- **Since** ({DAY} {ST} UTC): {LEAN}. {MAP}")

P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
for p in [P, D]:
    t = get(p); i = t.index("- **Where it stands (2026-12-20, updated 15:26 UTC):**"); j = t.index("\n", i)
    files[p] = t[:i] + f"- **Where it stands ({DAY}, updated {ST} UTC):** " + STATUS + " [The wording of 15:26 UTC is superseded.]" + t[j:]
for p in [P, D, F, O, E]:
    t = get(p)
    t = t.replace(L78c + ".", L78c + MARK + ".").replace(LEAN78 + ";", LEAN78 + MARK + ";").replace(LEAN78 + ".", LEAN78 + MARK + ".")
    files[p] = t
NEWB = (f"- **In Lean, since {DAY} {ST} UTC:** " + LEAN[0].upper() + LEAN[1:] + ". Records: F12S.10 (the round-5 design, an "
        "assessment), F12S.11 (INT8). " + MAP + " Leads for later work (F12S.10): L1, an engine for many small walls; L2, C12.55b at "
        "the shape 2^i; L3, walls for the table of C12.68.\n")
t = get(P); i = t.index("- **In Lean, since 2026-12-20 15:26 UTC:**"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - **F12S.10, F12S.11 (" + DAY + "): " + LEAN + ". " + MAP.replace("**", "") + "**\n" + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **F12S.10, F12S.11 recorded**: #12's assembly: `c12_55f` bypassed (not proved), C12.45 and C12.46 narrowed; 25 hypotheses, 14 statements proved, eight audits (not a Lean proof of #12); round-5 design with leads L1–L3.\n")
t = get(F); i = t.index("**Since 2026-12-20 15:26 UTC: twelve statements proved in Lean"); j = t.index("\n\n", i)
files[F] = (t[:j] + f"\n\n**Since {DAY} {ST} UTC: 25 hypotheses, two narrowed, 14 statements proved.** " + LEAN[0].upper() + LEAN[1:] + ". "
            + MAP.replace("**", "") + " Conjecture 12's status and the count of settled conjectures (seven) do not change." + t[j:])
rep(F, "F12S.9,", "F12S.9, F12S.10, F12S.11,")
t = get(O); i = t.index("- **(x3) Then the 13 written hypotheses"); j = t.index("\n- **", i + 5)
files[O] = (t[:j] + f" [{DAY} {ST} UTC: the package now has 25 hypotheses (F12S.11): 11 written, in the ranking of `F12S/DESIGN-ROUND5.md` §2.4: C12.45 for 3 ≤ i ≤ 10, C12.62, C12.69, C12.64,\n"
            "  C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34; and 14 computations. C12.55b is bypassed, not proved.]\n"
            "- **(x4) Three leads of the round-5 design** (`F12S/DESIGN-ROUND5.md` §3.3; open, unclaimed): L1, an engine for many small\n"
            "  walls (would finish `c12_45r`, the part of `c12_46r` above 10⁹ and the written part of `c12_38`); L2, `c12_55f` at the\n"
            "  shape 2^i (would give the written part of C12.37 from e = 44); L3, walls for the table of C12.68 (at least 15 legs).\n"
            "- **(x5) A certified evaluator for the ledgers** (layer I): its requirement list is `F12S/DESIGN-ROUND5.md` Part 4 (π, sin,\n"
            "  sinc and roots at rational arguments with outward rounding; sums of up to 8,192 terms with tails; block maxima; rows\n"
            "  per field from 7 to 43,456; margins down to 1.6 % relative and 1.56·10⁻⁵ absolute). Unclaimed." + t[j:])
rep(O, "**Claimed: a direct Lean exclusion for the\n  class (4; 2; 16), aimed at the hypothesis `c12_55f` (issue 131, the contributor Lumen, acknowledged).**",
    f"**Claimed: a direct Lean exclusion for the\n  class (4; 2; 16), aimed at the hypothesis `c12_55f` (issue 131, the contributor Lumen, acknowledged).** [{DAY}: a note was posted\n  for the contributor at 16:31 UTC: the field is bypassed in the package (F12S.11); what is left of it is m = 4P, 8P, 2^i,\n  3·2^i; at 2^i a proof would still give the written part of C12.37 from e = 44 (lead L2).]")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|20) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

PP = "PUBLIC/publish.py"
t = get(PP); t, n = re.subn(r'\n[ ]*"F12S/DESIGN-ROUND5.md",[^\n]*', "", t); assert n == 1; files[PP] = t
rep(PP, '                    "F12S/audit7-work/",',
    '                    "F12S/audit7-work/", "F12S/audit8-work/",   # the INT7/INT8 auditors\' evidence\n'
    '                    "F12S/DESIGN-LAYER-I.md",   # a feasibility study in progress\n                   ')
rep(PP, '"F12S.9",', '"F12S.9", "F12S.10", "F12S.11",')

Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| F12S |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: F12S.10 (round-5 design: B0, B1, leads L1–L3, evaluator requirements) and F12S.11 (INT8): `conj12_of_remaining9`, 25 hypotheses, two narrowed, 14 statements proved, 105 files, eight audits; `c12_55f` bypassed, not proved. Not a Lean proof of #12. Since round 78 about nine agent runs (one design-level run on the larger model; prover, integrator twice, auditor, implementer of the second program; three still running: a reviewer, a packager, the feasibility study). Usage estimate 9 % / 9 % at 17:33 UTC.** |"; hit += 1
assert hit == 1
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-20"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** F12S.10 (the round-5 design, an assessment: the finite method reaches none of the other written hypotheses; B0 bypasses `c12_55f`; B1 proves the smooth rows from i = 11 at m ≥ 10⁹; leads L1–L3; Part 4 lists what a certified evaluator needs) and F12S.11 (INT8: `conj12_of_remaining9`, 25 hypotheses, two narrowed, 14 statements proved, 105 of 105 files; audit: no defect in the Lean, one README wording defect and two remarks, corrected in `gen_readme9.py`, README regenerated 17:32 UTC). Not a Lean proof of conjecture 12. A note for the contributor on claim 131 was posted at 16:31 UTC. The harness declined the launch of the machine-replay agent (plan line CMP) at about 15:25 UTC; not done by another route; told to the user; parked. Integrator's deviations (`NOTES-INT8.md`): a fourth import in `Assembly2.lean`; three proof copies in `Remaining9.lean` forced by a circularity; `CheckInt8.lean` folded into `CheckAll`; nothing under `/tmp`. Usage estimate 9 % / 9 % at 17:33 UTC.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
