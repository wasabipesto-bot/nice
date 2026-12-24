import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
F18 = f"""## F12S.18 Conjecture 12 in Lean, round 12: the hypothesis `c12_39` (no nice two-run number in base 9·2^i + 1 for i ≥ 58) proved in Lean from its written proof as a stand-alone theorem, audited (independent rebuild from empty, own statement comparison at the level of kernel terms, second kernel): VERIFIED WITH RESERVATIONS; not in the integrated tree. This is not a Lean proof of conjecture 12. ({DAY} 09:14–10:36 UTC (four builders), audit phase 2 10:40–11:11 UTC; eventeo; `F12S/r12-work/AUDIT-R12.md` ("Phase 2"); the sources, notes, design and the auditor's evidence folder are not published)

- **The theorem:** `F12S.R12.c12_39_R12 : Field39`, no hypothesis, axioms exactly [propext, Classical.choice, Quot.sound]; `Field39`'s
  body is Expr-equal (alpha and strict) to the type of the package's field `c12_39` (∀ i, 58 ≤ i → no two-run nice root in base
  9·2^i + 1). 89 modules, 11,532 lines.
- **The rebuild:** a new tree from empty, 90 modules (the 89 and the package's `LayerSin`, compiled from source), every one exit 0,
  10:40:53 to 10:54:22 UTC; sources hash-checked; none of the builders' compiled files used. Of the 36 sketch theorems 35 are IDENTICAL
  as text and Expr-equal (alpha and strict) as compiled; the 36th is K1 (below). Grep of the sources: no forbidden construct.
- **The second kernel accepted:** nanoda on the closure of `c12_39_R12`: "Checked 54387 declarations with no errors", exit 0, with
  exactly the three standard axioms.
- **The reservations.** **R1: one frozen statement is false and is not proved.** The inner statement K1 `count2` of the frozen
  design is FALSE as frozen (at P = 1) and is not proved as frozen; the builder proved its negation (`k1_count2_false`, Expr-equal to
  ¬ the frozen statement) and the corrected `count2'` (the frozen statement with one added hypothesis `0 ≤ Bq`), which is what the
  written text's step states and needs; its only user, `count_end`, calls it with P = 2^kcnt ≥ 2^55 and discharges `0 ≤ Bq`. "The
  written text is not false": it states the bound with a nonnegative explicit error; the freeze generalised it and lost the
  nonnegativity. The auditor's own slip: its phase-1 reading had judged K1 true, by a derivation that assumed `Bq ≥ 0` without
  checking it. "The final theorem is unaffected." Every other frozen statement is proved exactly as frozen. **R2: raised limits:** 12
  `set_option` lines, not the seven the builders' notes name (two file-level in the contributed `R12Local`, ten scoped to one
  declaration each: `maxHeartbeats` from 400,000 to 10,000,000, `maxRecDepth` 10,000); all finite resource limits, none weakens
  checking. **R3: routes:** several legs take routes other than the text's; each is inside a proof whose statement is frozen and
  kernel-checked twice, so none changes what is proved. **R4: sampled reading:** as in rounds 10 and 11, the proof bodies were
  sampled, not read line by line; the earlier rounds' compiled modules come from their audited from-empty trees, not rebuilt.
- **The deviations, as the audit judges them** (each "no change" to what is proved): C4 and C5 compute r = m/gcd(hX, m) (the same
  number); C5 uses the grid's values directly; L5 and L8 import round 11's modules (audited); L4 restates two round-8 lemmas and
  proves them; L14, L17, V2 import modules of this round (acyclic); L28 uses `c7_pairs` with `five` (the same content); L16, L18, L20
  import audited round-10 modules; K3 uses a weaker sine bound with a different constant that still closes (margin .0036 against
  the text's .0074); V3 `arc_hit` takes another route to the same frozen statement (a hit within m/500 of the midpoint instead of
  .001m); the N1 tables are kernel evaluations.
- **What it rests on:** rounds 8 and 10 (audited, integrated); four modules of round 11 as proved lemmas (`R11Y1Cert`, `R11M2Cross`
  with `R11M1Seg7`, `R11M1Quad`; audited as part of round 11's stand-alone theorem, NOT integrated; the field `c12_34` is not used);
  the package's `LayerSin`; Mathlib and the conjectures' author's package (the pinned builds, trusted, not audited here); Lean's
  kernel, cross-checked by nanoda for this closure.
- **Not covered:** a line-by-line reading of the proof bodies; rebuilding rounds 8, 10, 11, Mathlib and the author's package; the
  builders' own comparison scripts; elaboration with `autoImplicit=false` (all statements are strictly Expr-equal to the sketch);
  the README wording after an integration (none was done).
- **The wording that holds now:** six hypotheses proved in Lean as stand-alone theorems (`c12_69`, `c12_55s`, `c12_62`, `c12_32`,
  `c12_34`, `c12_39`) and one DERIVED (`c12_63i`, from `c12_67` and `c12_68`, which remain hypotheses), each audited. The integrated and
  audited tree (F12S.16) is the one before rounds 11 and 12: it has 15 hypotheses, `c12_34` and `c12_39` among them; integrating both
  rounds would leave 13, and that is not done.

"""
t = get(E); a = t.index("## TL.2 ")
files[E] = t[:a] + F18 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "F12S.18 added above TL.2", "times": 1})

RM = "PUBLIC/README.md"
rep(RM, "Separately, `c12_34` is proved in Lean as a stand-alone theorem from its written proof and audited, with a second kernel (F12S.17); it is not yet integrated, so the package still lists it as a hypothesis.",
        "Separately, `c12_34` and `c12_39` are proved in Lean as stand-alone theorems from their written proofs and audited, each with a second kernel (F12S.17, F12S.18; round 12 with one inner design statement corrected, the written text not affected); they are not integrated, so the package still lists them as hypotheses.")
rep(RM, "`c12_34` is proved in Lean as a stand-alone theorem and audited, not yet integrated (F12S.17);",
        "`c12_34` and `c12_39` are proved in Lean as stand-alone theorems and audited, not integrated (F12S.17, F12S.18);")

O = "PUBLIC/OPEN.md"
rep(O, "`c12_34` is proved as a stand-alone theorem and audited (F12S.17), not yet integrated.",
       "`c12_34` and `c12_39` are proved as stand-alone theorems and audited (F12S.17, F12S.18), not integrated.")
rep(O, "`c12_34` is proved stand-alone, not integrated (F12S.17).",
       "`c12_34` and `c12_39` are proved stand-alone, not integrated (F12S.17, F12S.18).")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[1234] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

rep("PUBLIC/RESULTS.md", "computations of (i)); integrated and audited, the second kernel's replay of it not completed.",
    "computations of (i)); integrated and audited, the second kernel's replay of it not completed; two of the 15\n  (`c12_34`, `c12_39`) are proved in Lean as stand-alone theorems and audited, not integrated.")

PP = "PUBLIC/publish.py"
rep(PP, '("F12S/r11-work/AUDIT-R11.md", "F12S/r11-work/AUDIT-R11.md"),',
        '("F12S/r11-work/AUDIT-R11.md", "F12S/r11-work/AUDIT-R11.md"), ("F12S/r12-work/AUDIT-R12.md", "F12S/r12-work/AUDIT-R12.md"),', log=False)
rep(PP, '"TL.1", "TL.2",', '"TL.1", "TL.2", "F12S.18",', log=False)

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: F12S.18 (c12_39 stand-alone, audited, verified with reservations; K1 false as frozen, corrected "
            "statement proved; second kernel accepted; not integrated). Six proved, one derived, each stand-alone; the audited package still 15 "
            "hypotheses; not a Lean proof of conjecture 12.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 112):** round 111 published (`c06bf492`) and synced. F12S.18 recorded: `c12_39` proved "
    "in Lean as a stand-alone theorem and audited (one inner design statement false as frozen, its corrected form proved; second kernel "
    "accepted); not integrated; the published package unchanged.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 112 done).** F12S.18 recorded; README, OPEN.md, RESULTS.md wording; `F12S/r12-work/AUDIT-R12.md` by name;\n"
    "  package pin unchanged; log `RECORDER-SCRATCH/clerk-2026-12-24j.md`; not pushed.\n\n", log=False)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r112_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
