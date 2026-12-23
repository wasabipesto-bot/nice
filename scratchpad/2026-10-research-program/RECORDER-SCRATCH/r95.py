import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-23"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True, mech=False):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n, "mech": mech})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
TB4 = f"""## TB.4 Conjecture T on the digit tree: proved at levels 1, 2 and 4 for the bases 2q and 2q² (ours; written; refereed once with independent recounts, repairs applied; not in Lean) ({DAY} 16:35, referee 17:11, repairs 17:11 UTC; `W2/P1-CONJECTURE-T.md`, `W2/p1t/` with `m4out/`, `W2/REFEREE-P1T.md`, `W2/p1t-ref/`)

- **Conjecture T** (TB.3): T_{{i+1}}(b) ≤ (b − 2i)·T_i(b) for every b ≥ 3 and every i ≥ 1 with 2i < b; it gives
  T_k(b) ≤ T_1(b)·∏_{{1≤i<k}}(b − 2i).
- **Proved** for b = 2q and b = 2q², q ≥ 5 prime, at the levels i = 1, 2 and 4 (Theorems A, A′, B), hence
  T₃(b) ≤ T₁(b)(b − 2)(b − 4) there (T₁(2q) = 2q − 4, T₁(2q²) = 2q² − 2q − 2, below P1's first factor b − 2). Level 1 for
  b = 2q² (Theorem A′): by the written proof for q ≥ 29; for 5 ≤ q ≤ 23 by the same proof with the referee's exact count of N
  (N = 8, 19, 52, 71, 127, 165, 245, each ≥ q); the seven bases b = 50, 98, 242, 338, 578, 722, 1058 are also verified by the
  earlier exact counts of T_1, T_2.
- **The method:** a translation that keeps every letter of a node and flips a parity class of its new digits; what averages
  to exactly 2i is a lower bound on the loss (2|S| or 2|K|), not the loss itself.
- **Theorem C** (one direction only): at every level i, Conjecture T at level i follows from one inequality on a residual set
  R_i of nodes ("R_i good"); level i can hold with R_i not good. **Proposition D** (proved): on R_i the parities of the new
  square and cube digits are fixed by the letters; that any proof must compare nodes with different letters is a judgement.
- **Level 3 for b = 2q, the open sufficient statement (the referee's wording):** for every prime q ≥ 5, with R_3(2q) the set of
  even residues r mod (2q)³ whose six low digits are pairwise distinct, Σ_(r∈R_3) ch(r) ≤ (2q − 6)·|R_3|, ch(r) the number of
  t mod 2q such that the eight low digits of (r + t(2q)³)², (r + t(2q)³)³ are pairwise distinct. With the unit-node lemma it
  implies T_4(2q) ≤ (2q − 6)T_3(2q); verified for 5 ≤ q ≤ 61; sufficient, not necessary.
- **Verified:** Conjecture T at i ≤ 3 for every b ≤ 200 and at i ≤ 2 for every b ≤ 600 (the author's counts and the referee's
  own programs: identical for all 598 bases).
- **NOT proved:** any level for any other composite base that is not a prime power (the nodes whose coefficients 2r₀, 3r₀² share
  an odd prime with b are an obstruction to this method only); level 3 and levels ≥ 5 for 2q and 2q². Conjecture T stays open
  in general.
- **Checked by:** one referee with his own programs (all T_k for 598 bases, class tallies at 18 bases, the translation claims on
  every node at seven bases); five wording repairs applied. Not checked by him: the step from nice numbers to the tree, family
  goodness for q ≥ 43, the report's programs as code.

"""
MB2 = f"""## MB.2 The moment barrier: exact values at degrees 4 and 5, and a better constant at the full degree (ours; written; refereed once with independent exact recomputation, repairs applied; not in Lean; problem P12) ({DAY} 15:50–16:39, referee 16:49, repairs 16:50 UTC; `W2/P12-MOMENT.md`, `W2/p12/`, `W2/REFEREE-P12.md`, `W2/p12-ref/`)

- **The quantity:** M(b, D) is the largest mass on the pandigital profile of a law on count profiles that matches the uniform
  model on every label-symmetric statistic of degree < D (MB.1). A larger M is a stronger barrier: such statistics rule out less.
- **Theorem A** (proved, exact LP checked): M(b, 4) = (b² − b + 2)/(2b²) for b ≡ 0, 2 (mod 3), b ≥ 6, and (b − 1)/(2b) for
  b ≡ 1 (mod 3), b ≥ 4; M(3, 4) = 2/9, M(5, 4) = 2/5. So M(b, 4) ≥ 3/8 for every b ≥ 4 and → 1/2: this answers the question
  of P12 whether M(b, 4) stays above a constant.
- **Theorem C:** for every b ≥ 2 and D ≥ 5, M(b, D) ≤ (2b² − b + 2)/(b²(b + 2)) (b even) or 2(b − 1)/(b(b + 1)) (b odd), with
  equality at D = 5 for b = 10, 12, 14 and every b ≥ 16 (proof from b = 30, exact LP below; the three bases 27 to 29 by the
  referee's and the author's exact LPs); strictly smaller at b = 5–9, 11, 13, 15.
- **Theorem B** (proved): −ln M(b, D) ≤ 0.74722·b + 2 ln b + 2.89 for b ≥ 8 and D ≤ D* = 2⌊(b − 1)/5⌋: MB.1's constant 0.85
  becomes 0.747. The record already had about 0.744 for these nodes as a measured value (`MB/PROOF.md` §5), so the theorem
  proves a number known numerically; same certificate as MB.1, sharp bookkeeping, not a new method.
- **Independent recomputation:** the referee's own exact simplex in another basis gives M(b, 4) for 2 ≤ b ≤ 30, M(b, 5) for
  5 ≤ b ≤ 30, and M(16, 6), M(20, 6), M(17, 7), M(21, 8), M(30, 7): all equal to the report's.
- **Open:** the true exponent at D*: between 0.312 and 0.747 by proof; float LPs give ln M/b = −0.190 and −0.224 (0.19 to 0.22)
  at b = 30, 40 (not certificates; exact family certificates give ≥ −0.258 and −0.288 there); the author's extrapolation to about
  0.33 is a judgement, not evidence of the constant. Also open: the problem with the real constraints (leading digits, digit
  sum, two words, block laws).
- **Not checked by the referee:** one program (`repmp.py`, outputs read, not rerun), the float-evaluated 0.3124, MB's inputs
  beyond reading, M(30, 10).

"""
t = get(E); a = t.index("## BX.6 ")
files[E] = t[:a] + TB4 + MB2 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "TB.4, MB.2 added above BX.6 (text in the file)", "times": 1, "mech": False})
# EX.13 update
rep(E, "a null result (ours; computation; the first version refereed once and withdrawn, then rerun under a rule fixed in advance; the rerun has had no referee)",
       "a null result (ours; computation; the first version refereed once and withdrawn, then rerun under a rule fixed in advance; the rerun refereed in a second pass, see the update)")
rep(E, "the rerun itself was not re-checked by a referee.\n",
       "the rerun itself was not re-checked by a referee. [Superseded {0}: see the update below.]\n".format(DAY))
t = get(E); a = t.index("## EX.13 "); b_ = t.index("\n## ", a + 5)
upd = (f"- **Update ({DAY} 16:56 UTC; second referee pass, `EX/REFEREE-Q5-RERUN.md`, `EX/q5-ref/rerun/`; the report repaired):** the rule\n"
       "  was fair and fixed before the runs (file times 16:05:35 against outputs at 16:15 and 16:24 UTC); Φ reproduced in all 28\n"
       "  cells; the best values reproduced at b = 29 and on the referee's own sample at b = 37 (largest E_F 0.981); no cell reached\n"
       "  the ceiling; four adversary families the author had not used (a common real frequency, separate frequencies on square and\n"
       "  cube, characters mod b) added nothing; the statistic is generous: it could not show an excess of up to about 5 % at b = 29\n"
       "  or 2 % at b = 37 over the twist, and the sharper comparison is also null. \"Exactly the (R)-twists\" is corrected to \"the\n"
       "  (R)-twists to within the null gain, checked per position in the cells named\". Not checked: b = 53 (except Φ), the control,\n"
       "  the |S| = 3 maximisation, |S| = 4.")
files[E] = t[:b_].rstrip("\n") + "\n" + upd + "\n" + t[b_:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(EX.13)", "new": upd, "times": 1, "mech": False})

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
rep(O, "  - *A small-base test (EX.13; computation, the rerun not refereed):* at b = 29, 37, 53 and one to three flat positions the best\n    single-digit products found stay below H1's product of flatness values in every cell; it is no evidence at the bases H1\n    speaks about.\n",
       "  - *A small-base test (EX.13; computation, refereed in two passes), the referee's sentence:* \"on all of A_29 and on samples of\n"
       "    A_37, A_53, with one to three middle quadratic digit phases, the best products of single-digit factors found are the\n"
       "    relation-(R) twists e(a·d/(b − 1)) plus the null overfit. They stay below H1's in-model ceiling ∏ F(φ_i), with a margin of at\n"
       "    least 5 % at b = 29 and 2 % at b = 37, 53, and further families (a common real frequency, separate frequencies on square and\n"
       "    cube, characters mod b; tried at b = 29, 37) gave nothing more. This is no evidence about H1 where it has content (c\\*L flat\n"
       "    positions, saving e^(−Kb), b → ∞), and the margin is a statement about the twist family only, not a bound on all products.\"\n")
rep(O, "the bases of TB.3's table; not proved for any composite base that is not a prime power. The family b = 2q (q prime) at\n  level i = 1 looks the most promising first case (a judgement). Also open: the prime-power bound in Lean.",
       "the bases of TB.3's table. *Proved for two families (TB.4; written, refereed once), the referee's sentences:* \"For the bases\n"
       "  b = 2q and b = 2q² with q ≥ 5 prime, Conjecture T (T_{i+1}(b) ≤ (b − 2i)·T_i(b)) is proved at the levels i = 1, 2 and 4 (at level 1\n"
       "  for b = 2q², 5 ≤ q ≤ 23, with one finite exact count), so that T_3(b) ≤ T_1(b)(b − 2)(b − 4) there, while level 3 and every level\n"
       "  i ≥ 5 remain open for these bases. For every other composite base that is not a prime power no level is proved; Conjecture T is\n"
       "  verified by exact counts at i = 1, 2, 3 for every b ≤ 200 and at i = 1, 2 for every b ≤ 600, and remains open in general.\" The\n"
       "  sufficient open statement for level 3 of 2q is in `W2/REFEREE-P1T.md`. Also open: the prime-power bound in Lean.")
t = get(O); a = t.index("- **(P12) "); b_ = t.index("\n- **(P13)", a); old = t[a:b_]
newP12 = ("- **(P12) The moment barrier, its open part.** *Proved (MB.2; written, exact-LP checked, refereed once), the referee's\n"
          "  sentences:* \"degree < 4 label-symmetric count statistics cannot push the pandigital mass below (b − 1)/(2b) or\n"
          "  (b² − b + 2)/(2b²) (exact values, so at least 3/8 and tending to 1/2), at degree < 5 the exact value is (2b² − b + 2)/(b²(b + 2))\n"
          "  (b even) or 2(b − 1)/(b(b + 1)) (b odd) for b ≥ 16 and b = 10, 12, 14, and at the corollary degree 2⌊(b − 1)/5⌋ the mass is at\n"
          "  least e^(−0.7473b − 2 ln b − 2.89).\" So M(b, 4) stays above a constant (MB.2, Theorem A). *Open:* \"the true exponent at that\n"
          "  degree, which lies between 0.312 and 0.747 by proof and about 0.19–0.22 at b = 30, 40 by floating-point LP (an extrapolation\n"
          "  suggests about 0.33, not evidence of the constant), and the whole question with the real constraints (leading digits, digit\n"
          "  sum, two words, block laws)\"; Lean for MB.1 and MB.2 (`MB/`, `W2/P12-MOMENT.md`).")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP12, "times": 1, "mech": False})
files[O] = t[:a] + newP12 + t[b_:]
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
rep(RD, "puts at most 2/(b + 2) on the pandigital words for D ≥ 5 and at most about e^(−0.312b) at D = 2⌊(b − 1)/5⌋, but can put e^(−0.85b) there for every b ≥ 8 (e^(0.15b) above the model): such statistics cap the count exponentially but cannot certify it near the model.",
        "puts at most 2/(b + 2) on the pandigital words for D ≥ 5 and at most about e^(−0.312b) at D = 2⌊(b − 1)/5⌋, but can put e^(−0.7473b − 2 ln b − 2.89) there for every b ≥ 8 (MB.2, refereed once; exact values at degrees 4 and 5: at least 3/8 at degree 4): such statistics cap the count exponentially but cannot certify it near the model.")
rep(RD, "the exact product bound for other composite bases (Conjecture T) holds in every count made and is open.",
        "the exact product bound for other composite bases (Conjecture T) holds in every count made and is open in general; for b = 2q and b = 2q² (q ≥ 5 prime) it is proved at the levels 1, 2 and 4, so that T_3(b) ≤ T_1(b)(b − 2)(b − 4) there (TB.4, ours; written, refereed once).")

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
rep(D, "but can certify nothing below e^(−0.85b), e^(0.15b) above the model's mass;",
       "but can certify nothing below e^(−0.7473b) (MB.2; previously e^(−0.85b)), far above the model's mass;")
MBP = ("- [P/V] **Lower bounds for the moment barrier through the worst-case agreement ratio (MB.2; nearest earlier item: MB.1's\n"
       "  certificate, its Lemma 4).** Bounding each agreement probability of a word with a uniform permutation by its maximum over all\n"
       "  words loses all cancellation in the reproducing measure; with the best nodes the bound stalls at about e^(−0.62b)…e^(−0.66b)\n"
       "  (one-dimensional LP, b ≤ 80), against float-LP optima with ln M/b = −0.190 and −0.224 at D* for b = 30, 40 (not certificates;\n"
       "  exact family certificates give ln M/b ≥ −0.258 and −0.288 there; the asymptotic exponent is open). The same representer\n"
       "  family with the exact maximum over profiles is within a factor 2–13 of the truth at b ≤ 40 (exact certificates), losing about\n"
       "  e^(0.065b) at D*; a proof must control max_c Σ_j γ_j β_j e_j(c)/C(b, j) over all count profiles, not term by term\n"
       "  (`W2/P12-MOMENT.md`).\n\n")
rep(D, "## 2. Building a nice or nearly nice root instead of searching", MBP + "## 2. Building a nice or nearly nice root instead of searching", log=False)
LOG.append({"file": D, "line": 0, "old": "(end of §1)", "new": "MB.2 paragraph added", "times": 1, "mech": False})

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '"F12S/r6-work/", "F12S/BRIEF-LEG6.md",   # the Lean line of 2026-12-23, still running',
        '"F12S/r6-work/", "F12S/BRIEF-LEG6.md", "F12S/design7-work/", "F12S/DESIGN-ROUND7.md", "F12S/BRIEF-LEG7.md",   # the Lean line of 2026-12-23, still running', log=False)
rep(PP, '    ("W2/P6-CONGRUENCE.md", "W2/P6-CONGRUENCE.md"),',
    '    ("W2/P12-MOMENT.md", "W2/P12-MOMENT.md"), ("W2/REFEREE-P12.md", "W2/REFEREE-P12.md"), ("W2/p12", "W2/p12"), ("W2/p12-ref", "W2/p12-ref"),\n'
    '    ("EX/REFEREE-Q5-RERUN.md", "EX/REFEREE-Q5-RERUN.md"),   # its folder EX/q5-ref/rerun comes with EX/q5-ref\n'
    '    ("W2/P1-CONJECTURE-T.md", "W2/P1-CONJECTURE-T.md"), ("W2/REFEREE-P1T.md", "W2/REFEREE-P1T.md"), ("W2/p1t", "W2/p1t"), ("W2/p1t-ref", "W2/p1t-ref"),   # binaries skipped\n'
    '    ("ADVISOR/2026-12-23-cubes-tests", "ADVISOR/2026-12-23-cubes-tests"),\n'
    '    ("W2/P6-CONGRUENCE.md", "W2/P6-CONGRUENCE.md"),', log=False)
rep(PP, '    "2026-12-23-exist.astra63-1.txt", "2026-12-23-exist.astra63-2.txt", "2026-12-23-exist.astra63-3.txt",',
    '    "2026-12-23-exist.astra63-1.txt", "2026-12-23-exist.astra63-2.txt", "2026-12-23-exist.astra63-3.txt",\n'
    '    "2026-12-23-cubes.md", "2026-12-23-cubes.prompt.txt", "2026-12-23-cubes.reply2.txt", "2026-12-23-cubes.reply3.txt",\n'
    '    "2026-12-23-cubes.astra63-1.txt", "2026-12-23-cubes.astra63-2.txt", "2026-12-23-cubes.astra63-3.txt",', log=False)
rep(PP, '"C6B.4", "BX.6",', '"C6B.4", "BX.6", "MB.2", "TB.4",', log=False)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: MB.2 (moment barrier: M(b, 4) exact and ≥ 3/8; M(b, 5) exact for b ≥ 16; exponent 0.85 → 0.747), "
            "TB.4 (Conjecture T at levels 1, 2, 4 for 2q and 2q²), EX.13 updated (the rerun refereed: holds) recorded; P1, P12, P13 updated. "
            "Outside-model dialogue on the two-sided lemma for cubes (`ADVISOR/2026-12-23-cubes.md`, 16:34–16:57 UTC, three turns, $2.632; December "
            "about $39.54 of the $40 ceiling: no further dialogue this month): a LEAD, not a result; assignment Q10 is writing it out, no outcome. "
            "Subagent tokens: not given to the recorder.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 95):** round 94 published at 16:34 UTC and synced at 16:35 UTC. The pacing decision "
    "of 15:55 UTC was changed at 16:28 UTC (research lines reopened: the Lean legs take 6 to 15 minutes, not 10 to 40). The Lean line of round 6 "
    "(target `c12_69`): legs 1 to 8 and both shared definition files handed in by 16:58 UTC, leg 9 (`R6Row`) and `R6DiagSound` in the build "
    "directory by 17:12 UTC; five frozen statements corrected under primed names: A5 `det_dvd'` (leg 2), D3 `split'` and D4 `axis_le'` (false "
    "for negative `P.w` or `P.p`), E3 `joint'` and E4 `box_le'` (false for negative θ at I = 0); measured kernel costs: a 4,096-term row by "
    "`decide +kernel` in 1.56 s, about 13 ms and 0.9 MB per certificate leaf, the largest block (797 leaves) 26.9 s, the whole certificate "
    "(about 15,000 leaves) about 3.3 minutes; a designer for round 7 launched at 17:12 UTC. No hypothesis discharged; the package remains a "
    "Lean check of the assembly from 20 hypotheses, not a Lean proof of conjecture 12; nothing of rounds 6 and 7 is published. The outside-model "
    "dialogue on the two-sided lemma for cubes (`ADVISOR/2026-12-23-cubes.md`; three turns, 16:34–16:57 UTC, $2.632; December about $39.54 of $40, "
    "so no further dialogue this month) gave a LEAD, not a result: in the log's words, the diagonal identity was tested exact, the increment "
    "lemma consistent at b = 7, three predictions of the outside model held and an adversarial search found no resonance; untested: the "
    "pruning bookkeeping, the deletion lemma and the implication. Assignment Q10 is writing it out with complete proofs or finding the failing "
    "step; no outcome. Recorded: MB.2, TB.4, the update of EX.13.\n\n") + t[j+1:]

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r95_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
