import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True, mech=False):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n, "mech": mech})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
Z4 = f"""## Z12.4 The number of nice numbers in large bases b = 2^k (k ≥ 3, 4 ∤ k) is the model count M_b up to a factor 1 + O(b^(−1/9)) (ours; a Lean proof ON TOP OF the outside package of Z12.2: the package's open hypothesis `Joint.ExteriorEstimate` proved, and fed into the package's own reductions; audited by an independent rebuild and a second kernel; not in this repository as source) ({DAY} 05:24–06:35 UTC (written text and Lean build), audit 06:41–07:27 UTC; eventeo; `Z12/AUDIT-N4.md`, evidence `Z12/audit-n4/`; the written text `Z12/N4-EXTERIOR.md` with its working files `Z12/n4/`; `Z12/n4-lean/MANIFEST.txt`, `Z12/n4-lean/compile.sh`, `Z12/n4-lean/N4/Check.lean`)

- **Limitations first.** Everything is relative to the outside package as compiled and audited here (Z12.2; the audit's scope: "given
  the package's compiled modules"). The family b = 2^k, k ≥ 3, 4 ∤ k only; nothing for other bases, nothing for levels j ≥ 2. The
  threshold is not explicit: at least 2^120000 in every proof here; the bound of `count_rate` is below 1 only from about
  b = 2.6·10^113. Nothing numeric was checked. `mainTerm`, `UniformCount`, `swaps`, `profileCount`, `observedRatio` are the package's
  definitions; only `conj1` and `niceList` are pinned by the conjectures' author. One builder and one rebuild, on the same machine,
  toolchain and package build. The second kernel (nanoda) re-checked the closure of 22 roots: "Checked 59954 declarations with no
  errors". **The eight proof files are not in this repository; their sha256 are in the manifest; held until the question of reusing
  the package's text is settled** (about a third of their long lines repeat proof text of the outside package or of its regenerated
  layer, and the package states no licence). Published: the statements (`N4/Check.lean`), the manifest, the compile script, the
  audit with its check file and logs, the written text.
- **The audit's verdict:** "verified, relative to the package as compiled. The nine files compile from empty against the package
  oleans …, with axioms exactly [propext, Classical.choice, Quot.sound], and prove without hypothesis exactly the statements claimed."
- **The statements** (the audit's §1, in plain words, with their Lean names):
  - `N4.exterior_estimate`: for every guard density 0 < η ≤ 1/20, the package's `Joint.ExteriorEstimate p`: for every δ > 0, from
    some base on, the exterior count of every target is within δ of its expected value. **New**: the package has it only as a
    hypothesis; its own exterior result is at relative error 1/5.
  - `N4.uniform_count`: the package's `UniformCount`: for every ε > 0, from some base on, |#nice(b) − M_b| ≤ ε·M_b and
    |4·P_ij(b) − M_b| ≤ ε·M_b for every ordered pair i ≠ j, M_b = |A_b|·(b − 1)·b!/b^b (> 0 for every family base b ≥ 512). **New.**
  - `N4.conj1_and_ratio`: the pinned `conj1` (not new: the package's `conjecture_one`) and m(m − 1)·Q₀(b)/Q₁(b) → 4 along the family
    (**new**): a near miss is completed at the fair rate in the limit; conjecture 1 asks for at least a quarter of it.
  - `N4.count_rate`: for every family base b ≥ B (B not explicit), |#nice(b) − M_b| ≤ C·b^(−1/9)·M_b and |4·P_ij − M_b| ≤ C·b^(−1/9)·M_b
    for all i ≠ j, C = 4000000000012. **New.**
  - `N4.exterior_rate` (with `exterior_rate_base`): the exterior count at relative error ≤ 10^12·etaR(s) ≤ 3.7·10^12·b^(−1/9), with
    explicit thresholds s ≥ 120000, guard ≥ 3840. **New** as a stated theorem. `N4.actual_many` is not new (the author's
    `Corollaries.actual_many`).
- **What the package had:** the exterior estimate at relative error 1/5 and the count within 0.44 to 1.64 of M_b; `ExteriorEstimate`
  and `UniformCount` occur in it only as hypotheses; its own note says "The stronger vanishing relative error of
  `Joint.ExteriorEstimate` is outside the claim here."
- **How the proof is made** (the audit's §2): the package's exterior chain with its fixed numerals replaced by a parameter that tends
  to 0 with the base (`ready` with η = 10⁻¹³ → `ready_rate` with η = etaR(s); `bad_heads`, `head_initial`, `head_band`,
  `class_estimate`, `high_law`, `inventory_start`, `low_first`, `independent_bound`, `decouple_relative`, `exterior` → the `_rate`
  versions); the two transfers and `Progression.head_start` are the package's, unchanged; the new term is fed into the package's
  reductions (`from_three_estimates`, `uniform_of_projection`, `main_of_parts`, `pointwise_of_tokens`) with its own `Discrepancy`
  and `Mixing`; `count_rate` re-runs the bodies of `mixing_exponential`, `pointwise_of_tokens`, `main_of_parts`,
  `uniform_of_projection` at one base with the accuracies as variables (`N4/Rate.lean`).
- **[verified] by the audit:** sources = manifest (9 of 9 sha256); ten compiles from an empty build directory, exit 0, no error, warning
  or `sorry`; the auditor's own check file (`N4Audit.lean`: statements typed from the definitions, closed by the builder's theorems;
  folded types alpha-equal, 8 of 8); 22 axiom lines all standard; the auditor's oleans byte-identical to the builder's; a text search
  of the sources (no forbidden construct); the second kernel above. **[judgement]** the written Theorem N4 of `Z12/N4-EXTERIOR.md`
  and `exterior_rate` are the same statement with a constant about 18× larger (the text's 2.2·10^11 against the Lean's
  about 3.7·10^12, stated as 4·10^12).
- **The written text** (`Z12/N4-EXTERIOR.md`) has had no referee; what is claimed is the Lean.
- **The audit's reservations** (all eight, in short): (1) the imported package oleans are audited (Z12.2), their non-pinned meanings
  are not; the package declarations the N4 proofs use outside Z12.2's eleven roots are replayed by the second kernel here; (2) the
  threshold B is not explicit; (3) "large" hides at least b ≥ 2^120000; (4) the constant: the bound beats 1 only above about
  2.6·10^113; (5) only the family; (6) one builder, one rebuild on the same machine, toolchain and package oleans; (7) `mainTerm`,
  `swaps`, `profileCount`, `observedRatio`, `UniformCount` are the package's definitions, not the pinned text's; (8) "the restated
  lemmas are the package's" and "the `_rate` lemmas follow the package's chain" are the builder's claims, sampled; the final types
  are fixed and kernel-checked.
- **Not covered by the audit:** the outside package's own audit (Z12.2); a line-by-line reading of every proof body; whether the
  imported oleans are the package's sources compiled (Z12.2's hash lists); an elaboration with `autoImplicit false`; numerics.
- This is not a statement about any base one can compute with; conjecture 1 itself is the package's theorem.

"""
C43 = f"""## C4.3 Conjecture 4, the proving side: the join test as four conditions, the dense regime reduced to one open window query, and explicit families of valid lists with empty output (ours; written; refereed once with the referee's own transcription of the pinned definitions and its own counts; seven repairs made and confirmed; NOT a proof or a refutation of conjecture 4; not in Lean) ({DAY}, repairs 06:31 UTC; `W3/C4-PROVE.md`, `W3/c4a/`, `W3/REFEREE-C4-PROVE.md` (final table §10), `W3/c4a-ref/`)

- **Nothing here settles conjecture 4**, and the dense regime is not closed. The referee: "Nothing in the report claims conjecture 4,
  and nothing should be recorded as such."
- **Lemma 1.1** (proved as stated; matches the pinned objects exactly): `JoinPasses b x y` is the conjunction of four conditions:
  (i) n = xB + y lies in one interval; (ii) x + y lies in a set of residues mod b − 1; (iii) the digit lists D(x) and E(y) have no
  repeat and are disjoint; (iv) the window value W(x, y) = ⌊n³/b^L⌋ mod B has no digit in D(x) ∪ E(y).
- **Propositions 2.1, 2.2, Corollary 2.3** (proved): the trivial join and a mask join list the output at cost
  poly(b)·(1 + M + min(|X|·|Y|, 2^b·M + Q)), Q the number of pairs with (i)–(iii). These are operation counts in a word model, not
  statements about the pinned machine: a pinned statement would still need a fixed program uniform in b, set operations by
  arithmetic only, sorting and searches with their costs, and, for Theorem K, the window query as a subroutine (the referee's §4).
- **Propositions 3.1, 3.2, Corollary 3.3** (proved; Corollary 3.3 conditional on its two leads, the pinned `conj3`, proved and audited
  elsewhere, and Lemma 3 of `W2/C24-ASSESSMENT.md`, both used within their hypotheses).
- **Theorem K** (proved): a per-suffix window query WQ (for one suffix and a mask of digits, list the prefixes of a class whose window
  avoids the mask) at cost |A|^(1−δ₀) + output gives the pinned bound with δ = δ₀/2 on every input with M ≥ b²·4^b. It does not
  reduce conjecture 4 as a whole: the inputs with b^(k′/δ) < M < b²·4^b that have many forced-compatible pairs stay uncovered.
  **WQ is the open kernel of the dense regime.**
- **Lemma W, its corollary, Theorem W′, Propositions W″, W‴** (proved): an explicit product family of valid lists, of sizes about
  b^(s/2−2) each, on which every pair fails `JoinPasses` for one reason (a single digit is both the leading digit of n² and the top
  window digit); on sublists the output is empty while a pair-by-pair window test pays Q. The added sentence of §4.2 (proved): where
  ⌊b^(s/2−2)/108⌋ ≥ 2^(b/(1−δ)), the κ = 0 rectangle has room for lists of every size in regime (iii); this holds for all large b and
  at no base of the exhibits.
- **[computed]** The exact counts Q and Z (and the low-w columns, |A_b|): reproduced exactly by an independent program at every base
  7 to 34; at 37, 38, 40 counted by the author's program only. Exhibits at b = 64, 80, 97, 98, 100, 120, 128 (the seven rectangles'
  hypotheses re-checked exactly by the referee).
- **[judgement]** The window factor Q/Z grows like e^(0.051·b) (the model's); the routes of §5 for the window query and their stops.
- **Not covered by the referee:** the author's exhaustive Lemma W run and the window-identity run; the exhibits' Q columns; the counts
  at 35 to 40; C4.2's argument; the proofs behind the two leads; §5.

"""
C44 = f"""## C4.4 Conjecture 4, the refuting side: no reduction from Orthogonal Vectors was found; the failing condition is the window clause; what is proved about any such reduction (ours; written; refereed once, seven defects repaired and confirmed; a NEGATIVE result about our routes; nothing here bears on the truth of conjecture 4; not in Lean) ({DAY}, repairs 07:22 UTC; `W3/C4-REFUTE.md`, `W3/c4b/`, `W3/C4-REFUTE-REFEREE.md` (final table §7), `W3/c4b-ref/`)

- The referee: "Nothing in the report claims a refutation of conjecture 4, and nothing should be recorded as one."
- **Proved** (the final table): Lemma B1, Corollary B2, **Theorem B3** (digit control at the bottom: for a unit y₀ the pair (digit i of
  y², digit i of y³) runs over one line mod b, so one of the two digits can be prescribed, never both freely; with the stated
  hypotheses a suffix whose 2s bottom digits are distinct and avoid a given set is found digit by digit); Lemma T1; Lemma W1; the
  smoothness bound of §5.3 (the inequality for all x; the conclusion on the window for b^h | x); **Lemma R** (a pointwise reduction
  needs a rectangle of 2^⌊d/2⌋ × 2^⌈d/2⌉ valid entries on which every pair passes); **Propositions Q, Q′** (replication on an encoding
  through clause 2 reaches only a bounded dimension: c < (21.3 to 23.0)·δ/(2 − δ), respectively (5.9 to 6.4)·δ/(2 − δ) with one
  marker per coordinate, with the measured window rate as hypothesis); the scope count; the residue route (if the residue
  condition separates orthogonal from non-orthogonal pairs, writing the instance already costs more than N²).
- **[computed]** Orthogonal Vectors in dimension 5 carried by clauses 1 and 2, found by search at b = 57, 62, 82, 102: exactly the 243
  orthogonal pairs of 1,024 pass clauses 1 and 2; of them 12, 13, 5, 0 pass the window (the entries from the author's search, every
  pair evaluated by the referee's own transcription). The window rates on rectangles (0.161 … 0.008 at bases 42 to 102): arithmetic
  confirmed by the referee, the rates not re-run.
- **The narrowest open statement of this side** (stated correctly, the referee): *(Q) Are there c > 0 and infinitely many bases b with
  valid lists X, Y of at least 2^(b^c) entries each such that every pair of X × Y passes `JoinPasses`?* A "no" excludes pointwise
  reductions with b ≤ poly(d) (Lemma R), not replicated ones (those are Propositions Q and Q′, for clause-2 encodings only).
- **Where the two sides stop [J]:** (Q) is where the refutation side stops; the proving side (C4.3) stops at the window query WQ of its
  Theorem K and at the inputs with b^(k′/δ) < M < b²·4^b. The common object is the joint behaviour of the s window digits of
  (xB + y)³ on rectangles of prefixes and suffixes; an equidistribution theorem on rectangles would answer (Q) with no and would not
  by itself give WQ.
- **Not covered by the referee:** the rates of `exp_rect.py` and `b3_test.py` (not re-run); the [J] parts; C4.1 (not re-read); the
  Orthogonal Vectors literature statements.

"""
t = get(E); a = t.index("## Z12.2 ")
files[E] = t[:a] + Z4 + C43 + C44 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "Z12.4, C4.3, C4.4 added above Z12.2", "times": 1})

# README
RM = "PUBLIC/README.md"
rep(RM, "has nice numbers, with no explicit threshold (the proof's is at least 2^120000);",
        "has nice numbers, with no explicit threshold (the proof's is at least 2^120000), and on that family the number of nice numbers is the model count up to a factor 1 + O(b^(−1/9)) (Z12.4, ours: Lean on top of the outside package, audited);")
t = get(RM); a = t.index("- **Status: proved in Lean elsewhere (the user perfperfperf"); b_ = t.index("\n", a) + 1
ins = ("- **Ours, on top of the outside proof (Z12.4; Lean, audited by an independent rebuild and a second kernel):** for every large base "
       "b = 2^k (k ≥ 3, 4 ∤ k), |#nice(b) − M_b| ≤ 4000000000012·b^(−1/9)·M_b with M_b = |A_b|·(b − 1)·b!/b^b, the same for four times each "
       "level-one profile count, and m(m − 1)·Q₀/Q₁ → 4: a near miss is completed at the fair rate in the limit, where the conjecture asks "
       "for no less than a quarter of it. First limitations: no explicit threshold (at least 2^120000; the bound is below 1 only from about "
       "2.6·10^113), and the proof files are not published here yet (they repeat text of the outside package, which states no licence; "
       "their hashes and the statements are).\n")
files[RM] = t[:b_] + ins + t[b_:]
LOG.append({"file": RM, "line": t[:b_].count("\n")+1, "old": "(none)", "new": ins, "times": 1})
t = get(RM); a = t.index("### Conjecture 4: listing end-passing pairs"); b_ = t.index("- **Shared obstruction**", a); old = t[a:b_]
new4 = ("### Conjecture 4: listing end-passing pairs\n\n"
        "- **Statement:** the pairs passing both ends and s middle cube digits can be listed in M^(2−δ) + Z operations.\n"
        "- **Status:** open; the payoff claimed for it does not follow (a judgement: arithmetic on the definition and a\n"
        "  conditional hardness reduction).\n"
        "- **Proved about the pinned statement, the proving side (C4.3; written, refereed once; not a proof of the conjecture):** the join test is four conditions of different kinds, and a per-suffix window query WQ at cost |A|^(1−δ₀) + output would give the pinned bound on every input with M ≥ b²·4^b; explicit families of valid lists have empty output while a pair-by-pair window test pays for every forced-compatible pair.\n"
        "- **Proved about the pinned statement, the refuting side (C4.4; written, refereed once; a negative result about our routes):** no reduction from Orthogonal Vectors was found; the window clause is where it fails; a pointwise reduction needs large rectangles on which every pair passes, and replication reaches only a bounded dimension.\n"
        "- **Where each side stops:** the window query WQ (C4.3) and the statement (Q) (C4.4): are there c > 0 and infinitely many bases with valid lists of at least 2^(b^c) entries each on which every pair passes?\n"
        "- **A judgement of the director:** the pinned statement asserts an algorithm. A refutation would be a lower bound for every program of the pinned machine; our routes give none. A conditional refutation through Orthogonal Vectors would have to work for every δ > 0; by C4.4 replication reaches only a bounded dimension, so it needs large rectangles on which every pair passes (statement (Q)), of which we found none. On the proving side every route we have loses a factor e^(Θ(b)) at the window digits. No further attack is running.\n")
LOG.append({"file": RM, "line": t[:a].count("\n")+1, "old": old, "new": new4, "times": 1}); files[RM] = t[:a] + new4 + t[b_:]

# OPEN
O = "PUBLIC/OPEN.md"
rep(O, "a nice number in every large base b = 2^k (k ≥ 3, 4 ∤ k), at 0.44 to 1.64 of the\n  model count, in Lean, audited here;",
       "a nice number in every large base b = 2^k (k ≥ 3, 4 ∤ k), at 0.44 to 1.64 of the\n  model count, in Lean, audited here; and, ours on top of it (Z12.4; Lean, audited), #nice(b) = (1 + O(b^(−1/9)))·M_b on that family;")
rep(O, "the rate\n  1 − o(1) (reduced to one named statement, `ExteriorEstimate`); an explicit threshold;",
       "an explicit threshold (for\n  the rate 1 − o(1), no longer open on the family, too);")
rep(O, "    with a shortened window an asymptotic M^(2−δ) algorithm exists (C4.2, δ = 1/16 and 1/40), with no saving at any\n    computable base and far dearer than the present join at base 64.",
       "    with a shortened window an asymptotic M^(2−δ) algorithm exists (C4.2, δ = 1/16 and 1/40), with no saving at any\n    computable base and far dearer than the present join at base 64. On the pinned statement (C4.3, C4.4; written, each refereed\n"
       "    once; neither a proof nor a refutation): the join test is four conditions; a per-suffix window query WQ at cost\n"
       "    |A|^(1−δ₀) + output would give the pinned bound on every input with M ≥ b²·4^b (the inputs with b^(k′/δ) < M < b²·4^b stay\n"
       "    uncovered); no reduction from Orthogonal Vectors was found, the window clause is where it fails, and replication reaches only\n"
       "    a bounded dimension. *The two open statements:* WQ, and (Q): are there c > 0 and infinitely many bases b with valid lists X, Y\n"
       "    of at least 2^(b^c) entries each such that every pair of X × Y passes `JoinPasses`? (`W3/C4-PROVE.md`, `W3/C4-REFUTE.md`.)")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[1234] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# DEAD-ENDS
D = "PUBLIC/DEAD-ENDS.md"
DP = ("- [P/J] **Conjecture 4 against Orthogonal Vectors on the pinned test (C4.4; nearest earlier item: C4.1).** These routes fail, for\n"
      "  these reasons (none says that no reduction exists): encoding through the forced digits with the window left to chance (the window\n"
      "  passes at a rate e^(−0.047·b) and replication reaches only a bounded dimension, Propositions Q, Q′); transplanting C4.1 (its window\n"
      "  identity needs short suffixes and sparse prefixes, and then the forced-digit or the window clause fails on every pair); smooth\n"
      "  prefixes (leading window digits only); lists that differ in few digits (one changed digit moves all window digits above it);\n"
      "  closed forms for the top digits (repeats between the digit lists of x² and x³); the residue condition (writing the instance\n"
      "  already costs more than N²). `W3/C4-REFUTE.md` §8.\n"
      "- [J] **The window query of conjecture 4's dense regime (C4.3 §5).** Classes on which the window is constant (C4.2's route) lose\n"
      "  every saving at window width 2s/3; linearisation in the upper half of the prefix, both halves free, counting by bilinear sums\n"
      "  instead of listing, and smooth rectangles each stop at the window digits, at a factor e^(Θ(b)). `W3/C4-PROVE.md` §5.\n\n")
rep(D, "## 2. Building a nice or nearly nice root instead of searching", DP + "## 2. Building a nice or nearly nice root instead of searching")

# publish.py
PP = "PUBLIC/publish.py"
rep(PP, '"W3/BRIEF", "W3/c4", "W3/C4-", "W3/H1-", "W3/ha", "W3/hb", "W3/hc", "W3/REFEREE-C4-PROVE", "W3/TL-2Q", "W3/tl2q",',
        '"W3/BRIEF", "W3/H1-", "W3/ha", "W3/hb", "W3/hc", "W3/TL-2Q", "W3/tl2q",', log=False)
rep(PP, '("Z12/CONSEQUENCES.md", "Z12/CONSEQUENCES.md"),',
        '("Z12/CONSEQUENCES.md", "Z12/CONSEQUENCES.md"),\n'
        '    ("Z12/AUDIT-N4.md", "Z12/AUDIT-N4.md"), ("Z12/audit-n4", "Z12/audit-n4"), ("Z12/N4-EXTERIOR.md", "Z12/N4-EXTERIOR.md"), ("Z12/n4", "Z12/n4"),   # Z12.4 (Z12/n4/: our scripts and outputs, names only)\n'
        '    ("Z12/n4-lean/MANIFEST.txt", "Z12/n4-lean/MANIFEST.txt"), ("Z12/n4-lean/compile.sh", "Z12/n4-lean/compile.sh"), ("Z12/n4-lean/N4/Check.lean", "Z12/n4-lean/N4/Check.lean"),   # the eight proof files are NOT published (held)\n'
        '    ("W3/C4-PROVE.md", "W3/C4-PROVE.md"), ("W3/REFEREE-C4-PROVE.md", "W3/REFEREE-C4-PROVE.md"), ("W3/c4a", "W3/c4a"), ("W3/c4a-ref", "W3/c4a-ref"),   # C4.3\n'
        '    ("W3/C4-REFUTE.md", "W3/C4-REFUTE.md"), ("W3/C4-REFUTE-REFEREE.md", "W3/C4-REFUTE-REFEREE.md"), ("W3/c4b", "W3/c4b"), ("W3/c4b-ref", "W3/c4b-ref"),   # C4.4', log=False)
rep(PP, '"Z12.2", "Z12.3",', '"Z12.2", "Z12.3", "Z12.4", "C4.3", "C4.4",', log=False)

# LEDGER JOURNAL PLAN
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.4 (ours, Lean on top of the outside package, audited: #nice = (1 + O(b^(−1/9)))·M_b and the ratio → 4 on the "
            "family; no explicit threshold; proof files held); C4.3 (conjecture 4, proving side; WQ) and C4.4 (refuting side; (Q)), written, refereed "
            "once, neither settles conjecture 4. README conjecture 1 and 4 sections, top; OPEN.md P13, (g) 4; DEAD-ENDS §1.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 109):** round 108 published (`2c8c56c6`) and synced. Z12.4 recorded (the count of nice "
    "numbers is the model count up to 1 + O(b^(−1/9)) on the family 2^k, ours in Lean on top of the outside package, audited; the proof files "
    "held). C4.3 and C4.4 recorded (conjecture 4: the proving side stops at the window query WQ, the refuting side at statement (Q); "
    "conjecture 4 stays open).\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 109 done).** Z12.4, C4.3, C4.4 recorded; README top, conjecture 1 bullet, conjecture 4 section; OPEN.md\n"
    "  P13, (g) 4; DEAD-ENDS §1 two items; N4 proof files not staged; log `RECORDER-SCRATCH/clerk-2026-12-24g.md`; not pushed.\n\n", log=False)

# mechanical
for f in ["W3/C4-PROVE.md", "W3/C4-REFUTE.md", "W3/REFEREE-C4-PROVE.md", "W3/C4-REFUTE-REFEREE.md"]:
    for o, n in [("`justin@mayalaran`", "`<M4>`"), ("justin@mayalaran", "<M4>"), ("/Users/justin/", "~/")]:
        c = get(f).count(o)
        if c: rep(f, o, n, n=c, mech=True)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r109_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
