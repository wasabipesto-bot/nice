import sys
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:90]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)

# ---------- EXPERIMENTS ----------
F12B0 = """## F12B.0 Conjecture 12 for every base b ≥ 10^(10⁹) + 1 in Lean: design and skeleton (STATE entry: in progress, statements with `sorry`; nothing proved beyond the bridge) (2026-12-14 21:43–23:17 UTC; ivory and eventeo; `F12B/`)

- **What it is:** a Lean formalisation, being built here, of the contributed explicit bound C12.17 (Lumen,
  `contrib/lumen/c12-effective/`, read with the three reports of `contrib-checks/pr4/`). Target, ascribed verbatim in
  `F12B/conj12b/Check.lean`:
  `conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
  Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n`.
- **Design** (`F12B/BLUEPRINT-F12B.md`, its notes `BLUEPRINT-F12B-NOTES.md`, 21:43–23:03 UTC): every statement compiled
  in a scratch package and every statement with a small case tested on exact data (`blueprint_check.py`, 45 groups,
  0 failures, output `blueprint_check.out`). The constants were re-derived by the designer alone; a referee is reading
  §3 and §5.5–§6 of the design.
- **Skeleton** (`F12B/conj12b/`, package `conj12b`, library `F12B`, nineteen modules; commit `0a3173c`, every module
  exit 0 at 23:11 UTC): 132 statements, 123 with `sorry`. Proved so far: the bridge (`conj12_large` and
  `conj12_above` derived in `Main` from the other statements, with `core`), and the statements the package notes
  list (`force_relation`, `tworun_len`, `big_of_numeral`), besides the contributor's own `Chain.lean` and
  `Lift.lean` (no `sorry`). **Nothing else is proved; the theorem is not established in Lean.**
- **Legs:** six running since 23:17 UTC (FOURIER, BINS, LINEAR, DIGITS, LINFORM, DECOMP); FREQ, BINARY-A, BINARY-B,
  SHORT, LONG, XVALS not started (four of them wait for the referee's pass).
- **Trust:** state only. The mathematics is the contributed proof, checked twice here (C12.17).

"""
C6R1 = """## C6R.1 Conjecture 6, constructive form as pinned (`conj6constructive`): an assessment of how far a Lean proof is (an assessment, not a result) (2026-12-14 22:57–23:20 UTC; ivory and eventeo; `F6R/`)

- **The pinned statement** (`Machine.lean`, `Statements.lean` at `7eb2feab`): one fixed program in the repository's
  logarithmic-cost RAM model and naturals C, k such that for **every** b = 2ᵏ', k' ≥ 3, 4 ∤ k', the program halts on
  [b] within cost C·b^k with cell 0 in I_b and 4·distinctLetters ≥ 3b.
- **Verdict** (`F6R/ASSESSMENT.md`): not provable in Lean at present. Mathematically, k = 11, 14, 15 have no known
  root; if one of them has none, the pinned statement is **false**. Even with the three roots, the band k = 17–27
  has only computed evidence (10⁵–10⁸ digits), which the kernel cannot check, and no structural proof (C6A starts at
  k = 27, where the proof is an exact union of about 10⁸ values; C6M is analytic only from k = 57).
- **By exponent** (the assessment's table, condensed): k = 3, 5: witnesses in the conjectures repository by
  `native_decide`; a kernel proof is trivial. 6, 7, 13: computed roots; kernel feasible (13 in about 5 s at the
  measured size). 9, 10: kernel proofs contributed (PR 11; confirmed here, C6W.2). 11, 14, 15: no root; kernel
  feasible once one exists. 17, 18, 19, 21, 22, 23, 25, 26, 27: computed roots, no feasible Lean route. 29–34:
  structural, the full 5/6 packing, about 5 legs. 35: one closed evaluation with the F6A lemmas. ≥ 36: proved in Lean
  for the explicit root (C6A.2), without a program.
- **Measured kernel limit** (eventeo, one process, 12 GB): a digit count of the required size checks in 2, 5, 8, 16 s
  at k = 11, 13, 14, 15; at k = 17 it runs out of memory (12 GB) after 17 s.
- **The restricted statement** `F6R.conj6constructive_from36` (the pinned statement verbatim over {2ᵏ : k ≥ 36, 4 ∤ k},
  `F6R/lean/Restricted.lean`) compiles with `sorry` against the pinned definitions; a proved bridge lemma
  (`runsWithin_of_spec`) reduces it to one program fact (a run of a fixed program on [2ᵏ] that outputs `F6A.root k`
  within a polynomial cost) plus a real inequality. Estimate: about 6 legs (5–9) for the program and its proof
  (framework, routines, parameters, Horner loop, assembly). **Not started.**
- **Trust:** an assessment with measured kernel limits; nothing proved beyond the two small lemmas in
  `Restricted.lean`.

"""
f="EXPERIMENTS.md"
hdr="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
rep(f,hdr,hdr+F12B0+C6R1)
rep(f,"- **Lean:** the contribution has Lean files said to prove these by kernel reduction against the pinned definitions;\n  they are being compiled here and are **not yet confirmed**.\n",
      "- **Lean** (checked here 23:03–23:08 UTC, `contrib-checks/pr11/CHECK.md`): `Witness.lean` and `AtPin.lean` read in\n"
      "  full and compiled on eventeo against the full pinned package `7eb2feab…`, exit 0, axioms `propext`,\n"
      "  `Classical.choice`, `Quot.sound` only (no `native_decide`; `decide +kernel`); two corollaries added here compile:\n"
      "  `∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n` for k = 9 and k = 10. The reviewer's own\n"
      "  counts: k = 11: 1,500 of 1,536; k = 14: 11,260 of 12,288; k = 15: 22,208 of 24,576 (all three below 3b/4).\n")
rep(f,"- **Lower bounds, below target** (reported by the contribution; a recomputation here is in progress):",
      "- **Lower bounds, below target** (reported by the contribution; recomputed here, same values):")
rep(f,"- **Trust:** contributed witnesses, verified here by exact computation. Nothing about a uniform algorithm or running\n  time. Contributed by Lumen.",
      "- **Trust:** contributed witnesses, verified here by exact computation and, for k = 9, 10, proved in Lean against the\n  pinned definitions (checked here). Nothing about a uniform algorithm or running time. Contributed by Lumen.")
# C12.17 / C12.18 addenda: insert before their Trust lines
s=open(P+f,encoding="utf-8").read()
def add_before_trust(s, head, line):
    i=s.index(head); j=s.index("- **Trust:**", i); return s[:j]+line+s[j:]
s=add_before_trust(s,"## C12.18 ","- **Revised text (2026-12-14):** the contributor's revised text `contrib/lumen/c12-revisions/continuity/PROOF.md`\n  (pull request 9) was reviewed here (`contrib-checks/pr9/REVIEW.md`): a faithful incorporation of the reports; no\n  statement, hypothesis or constant changed; residual cosmetic points listed there. A formaliser should use the\n  revised text.\n")
s=add_before_trust(s,"## C12.17 ","- **Revised text (2026-12-14):** the contributor's revised text `contrib/lumen/c12-revisions/effective/PROOF.md`\n  (pull request 9) was reviewed here (`contrib-checks/pr9/REVIEW.md`): a faithful incorporation of the three reports;\n  no statement, threshold, exponent or constant changed; the repaired `audit.py` is sound; residual cosmetic points\n  listed there. A formaliser should use the revised text.\n")
open(P+f,"w",encoding="utf-8").write(s)

# ---------- FOR-DAN ----------
f="DAN12/FOR-DAN.md"
rep(f,"These by kernel reduction against the pinned definitions; they are being compiled here and are not yet confirmed. The\nsame contribution reports lower bounds below the target (a recomputation here is in progress):".replace("These","these"),
      "these by kernel reduction against the pinned definitions; checked here (`contrib-checks/pr11/CHECK.md`): read in full,\ncompiled against the full pinned package, exit 0, standard axioms only, with two corollaries added here,\n`∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n` for k = 9 and 10. The\nsame contribution reports lower bounds below the target (recomputed here, same values):")
rep(f,"18, 21, 22, 23, 25, 26; not settled: k = 11, 14, 15.\n\n**How it was checked.**",
    "18, 21, 22, 23, 25, 26; not settled: k = 11, 14, 15.\n\n"
    "**How far from the pinned statement (an assessment, 2026-12-14; `F6R/ASSESSMENT.md`).** The pinned\n"
    "`conj6constructive` asks for one program in the repository's RAM model that, for every 2ᵏ with k ≥ 3 and 4 ∤ k,\n"
    "outputs a root with 4·D ≥ 3b within a polynomial cost. It is not provable in Lean at present: k = 11, 14, 15 have\n"
    "no known root (if one of them has none, the statement is false), and for k = 17–27 the only evidence is exact\n"
    "computation on 10⁵–10⁸ digits, beyond the measured kernel limit (k = 15 checks in 16 s; k = 17 runs out of 12 GB),\n"
    "with no structural proof. The statement restricted to k ≥ 36 (`F6R.conj6constructive_from36`, verbatim otherwise)\n"
    "compiles with `sorry`, and a proved bridge lemma reduces it to one program fact; estimate about 6 legs, not started.\n\n"
    "**How it was checked.**")

# ---------- DAN12 README ----------
f="DAN12/README.md"
rep(f,"**C6W.2 (contributed by Lumen, verified here): witnesses at k = 9, 10, so not settled only at k ∈ {11, 14, 15}**",
      "**C6W.2 (contributed by Lumen, verified here; Lean files checked here, standard axioms): witnesses at k = 9, 10, so not settled only at k ∈ {11, 14, 15}**")
rep(f,"(contributed lower bounds 0.7324, 0.6873, 0.6777);",
      "(contributed lower bounds 0.7324, 0.6873, 0.6777, recomputed here); C6R.1 (assessment): the pinned `conj6constructive` is not provable in Lean at present (k = 11, 14, 15 open; k = 17–27 beyond the kernel); restricted to k ≥ 36 about 6 legs, not started;")
rep(f,"Log (newest first):\n","Log (newest first):\n- 2026-12-14 23:23 UTC: **Round 36 recorded**: PR 11 Lean check done (k = 9, 10 witnesses proved against the pinned definitions); PR 9 revised texts reviewed (faithful); C6R.1 assessment; F12B.0 state (skeleton, legs running); three new contributions (PR 12, 14, 16) submitted, under check, not established.\n")

# ---------- OPEN ----------
f="PUBLIC/OPEN.md"
rep(f,"- **Conjecture 12, the explicit bound in Lean.** A Lean formalisation of the contributed theorem (no nice two-run root for b − 1 ≥ 10^(10⁹)) against the pinned statement of conjecture 12 is being designed (a blueprint first, to appear as `F12B/`); it reuses the contributor's `Chain.lean` and `Lift.lean` and the digit bridge of `F12/conj12p/`.",
      "- **Conjecture 12, the explicit bound in Lean.** A Lean formalisation of the contributed theorem (no nice two-run root for b − 1 ≥ 10^(10⁹)) against the pinned statement of conjecture 12: the design is published as `F12B/` (blueprint, notes, check script) with the skeleton `F12B/conj12b/` (in progress: statements with `sorry`); proving is under way here. Ask in an issue before working on it.")
rep(f,"- **(d) Conjecture 12, an explicit deficit at an explicit lower threshold: claimed (issue 10, the contributor Lumen,\n  `contrib/lumen/c12-density`).** A quantitative strengthening of the two contributed theorems (`EXPERIMENTS.md` C12.17,\n  C12.18).\n",
      "- **(d) Conjecture 12, an explicit deficit at an explicit lower threshold.** Claim released (issue 10 closed); the\n  submission, pull request 12, is under check (below).\n"
      "- **(e) Conjecture 5, the 19 bases in [21, 70] where the interior condition fails: claimed (issue 17, the contributor\n  Lumen, `contrib/lumen/c5-interior`).**\n\n"
      "### Submitted, under check (not established)\n\n"
      "Merged as submitted on 2026-12-14; two independent referees each are reading them; reports will be in\n"
      "`contrib-checks/pr12/`, `pr14/`, `pr16/`. Nothing here is a result until the reports are in.\n\n"
      "- **Pull request 12** (`contrib/lumen/c12-density`), claim: D/b ≤ 1 − 10^(−700,000) for every two-run root of length\n  ⌈b/5⌉ when b − 1 ≥ 10^8,000,000.\n"
      "- **Pull request 14** (`contrib/lumen/bounded-runs`), claim (qualitative): for fixed k, roots of length ⌈b/5⌉ covered\n  up to an ε fraction by k constant substrings have D/b ≤ 1 − δ for b ≥ B; so the number of runs of nice numbers\n  tends to infinity.\n"
      "- **Pull request 16** (`contrib/lumen/run-growth`), claim: a nice number with k maximal constant runs has\n  b − 1 < 10^(10^(30(k+1)³)).\n")
rep(f,"  `EXPERIMENTS.md` C6W.2). Its Lean files are being compiled here, not yet confirmed.\n- **Revised texts of the two contributed conjecture 12 proofs** (pull request 9) are in `contrib/lumen/c12-revisions/`,\n  under review here.\n",
      "  `EXPERIMENTS.md` C6W.2). Its Lean files were checked here (`contrib-checks/pr11/`): compiled against the pinned\n  package, standard axioms only.\n"
      "- **Revised texts of the two contributed conjecture 12 proofs** (pull request 9, `contrib/lumen/c12-revisions/`):\n  reviewed here (`contrib-checks/pr9/REVIEW.md`), faithful incorporations of the reports, nothing of the mathematics\n  changed; a formaliser should use the revised texts.\n")
rep(f,"Best known D/b (contributed lower bounds, `contrib/lumen/c6-perturb/`; a\n  recomputation here is in progress):",
      "Best known D/b (contributed lower bounds, `contrib/lumen/c6-perturb/`;\n  recomputed here, `contrib-checks/pr11/`):")
rep(f,"  Separately, not claimed: Lean for the admissible k = 27, 29–35 of the written theorem (they need the full 5/6 lane\n  bound: the design estimates about five more legs; `F6A/BLUEPRINT-F6A.md`).\n",
      "  Separately, open and unclaimed, in Lean (`F6R/ASSESSMENT.md`): the admissible k = 29–35 of the written theorem\n"
      "  (they need the full 5/6 lane bound: the design estimates about five more legs; `F6A/BLUEPRINT-F6A.md`; k = 27 is out\n"
      "  of reach); the pinned RAM statement restricted to k ≥ 36 (`F6R/lean/Restricted.lean`, `conj6constructive_from36`:\n"
      "  compiles with `sorry`, reduced to one program fact, about 6 legs); kernel-checked witnesses for the small exponents\n"
      "  k = 3, 5, 6, 7, 13 against the pinned definitions (k = 9, 10 done, `contrib-checks/pr11/`).\n")
rep(f,"The bases below 20 and the 19 bases in [21, 70] where the interior condition fails.",
    "The bases below 20, and the 19 bases in [21, 70] where the interior condition fails (claimed, section 1(e)).")
s=open(P+f,encoding="utf-8").read()
import re
s2=re.sub(r"^Updated 2026-12-14 \d\d:\d\d UTC\.","Updated 2026-12-14 23:23 UTC.",s,count=1,flags=re.M); assert s2!=s
open(P+f,"w",encoding="utf-8").write(s2)

# ---------- CONTRIBUTING ----------
f="PUBLIC/CONTRIBUTING.md"
rep(f,"Dependencies reached through a link (for example `F5/conj10` needs `../weyl-top`) resolve through the same links.",
    "Dependencies reached through a link (for example `F5/conj10` needs `../weyl-top`) resolve through the same links.\n\n"
    "**Unfinished (statements with `sorry`; not among the thirteen above):** `F12B/conj12b` (in progress; needs\n"
    "`../weyl-top` and `../conj12p`: `ln -s ../LEANC/weyl-top F12B/weyl-top` and `ln -s ../F12/conj12p F12B/conj12p`) and\n"
    "`F6R/lean` (an assessment's scratch package: `Restricted.lean` with `sorry`, and kernel-cost probes; no local path).")

# ---------- publish.py ----------
f="PUBLIC/publish.py"
rep(f,'    ("F6A", "F6A"),   # without scratch-6a-snapshot, BRIEF-LEG.md, ar-work, ct-work: EXCLUDE_PREFIXES\n',
      '    ("F6A", "F6A"),   # without scratch-6a-snapshot, BRIEF-LEG.md, ar-work, ct-work: EXCLUDE_PREFIXES\n'
      '    ("F6R", "F6R"),   # the assessment and its scratch Lean package (Restricted.lean with sorry, probes)\n'
      '    ("F12B", "F12B"),   # IN PROGRESS (statements with sorry); without scratch-12b-snapshot, BRIEF-LEG.md, referee: EXCLUDE_PREFIXES\n')
rep(f,'"C6A.2", "C6C.3", "C6W.2",','"C6A.2", "C6C.3", "C6W.2", "C6R.1", "F12B.0",')
rep(f,'"F6A/scratch-6a-snapshot/", "F6A/BRIEF-LEG.md", "F6A/ar-work/", "F6A/ct-work/")',
      '"F6A/scratch-6a-snapshot/", "F6A/BRIEF-LEG.md", "F6A/ar-work/", "F6A/ct-work/",\n                    "F12B/scratch-12b-snapshot/", "F12B/BRIEF-LEG.md", "F12B/referee/")')
rep(f,'                         "F6A/conj6a/audit/Audit2.lean")',
      '                         "F6A/conj6a/audit/Audit2.lean",\n                         "F6R/lean/",\n                         "F12B/conj12b/F12B/", "F12B/conj12b/F12B.lean", "F12B/conj12b/Check.lean", "F12B/conj12b/lakefile.toml",\n                         "F12B/conj12b/lake-manifest.json", "F12B/conj12b/lean-toolchain")')
print("ok")
