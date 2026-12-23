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
SL1 = f"""## SL.1 Single-label counts over ALL digit positions: a lower bound at the model rate for up to b^(1/3−δ) labels, and a two-sided bound for a logarithmic number of labels (ours; written; refereed once with independent recomputation, repairs applied, second pass on the repaired parts; not in Lean; problem P4) ({DAY} 20:13–20:24, referee 20:46, repairs 20:48, second pass 20:50 UTC; `W2/P4-SINGLE-LABELS.md`, `W2/p4/`, `W2/REFEREE-P4.md` with its "Second pass", `W2/p4-ref/`)

- **Setting:** n uniform on I_b (all residue classes; NOT A_b); positions = all b digits of n² and n³; for a label set J (|J| = q) and
  multiplicities m (M = Σ m_v, M̄ = max m_v), E(J, m) = the roots in which each v ∈ J occurs exactly m_v times; the model
  P_b(m) = b!/(m!(b − M)!)·b^(−M)(1 − q/b)^(b−M).
- **Theorem B and Corollary B1** (proved as stated, conditional on line E's E1 and M1 (`PUSH24/E/PROOF.md` §5), each checked once):
  for b ≥ 2^100 with b mod 5 ≠ 1 and the explicit size condition, #E ≥ (1 − Δ_B)·#I_b·P_b(m); M ≤ b^(1/3−δ) ⇒
  #E ≥ (1 − 7b^(−δ/2))·#I_b·P_b(m) for b ≥ b₁(δ); every base, with b₁ depending on ω(b) for composite b and at least exp(exp(5/δ))
  there.
- **Theorem U** (proved as stated): #E/#I_b ≤ [P_b(m)(1 + Δ_U) + 4b^(−1/3)]/(1 − M/R_b − M/R_t), with the additive 4b^(−1/3) term.
- **Corollary U1** (the second pass): **(a)** every label once, ε ∈ (0, 1/8], M ≤ ε·log₃ b, b large: the ratio #E/(#I_b·P_b(m)) lies in
  [1 − 2ε, 1 + 5ε]: proved as stated (bound 1.507 at ε = 1/8). **(b)** multiplicities ≥ 2: proved as stated, in the exact form: for
  M̄₀ ≥ 2, ε ≤ 1/8 with ε·log₃(M̄₀ + 1) ≤ 1/12 and ε(1 + ln M̄₀!) ≤ 1/4, there is b₂(ε, M̄₀) such that for every b ≥ b₂ with
  b mod 5 ≠ 1, M̄ ≤ M̄₀ and M ≤ ε·log₃ b the ratio lies in [1 − 2ε, 1 + 5ε]. **Caveat:** the repair of U1 (b) (top ladder capped at
  b^(5/6)) was proposed by the referee, written out by the author and checked by the same referee: one referee, and the idea is his
  own. Both corollaries rest on line E's E1 and M1, each checked once.
- **Proposition A:** the middle-only statement is already line E's Lemma M1; with the exact ν it is proved in the range
  q ≲ (b/(2.2·10⁴ log₂ b))^(1/2) (beyond it a judgement).
- **Lemma LOW** (bottom digits): at most 3/b per position for primes, attained (the referee: the maximum of b·π is exactly 3 for primes
  up to 199); Z₃ ≤ 6^ω·b^(2/3). **Lemma TOP**: the leading digit equals a small label w with probability up to ≍ b^(−1/6)·w^(−1/2) for
  n² and of the shape b^(−1/6)·w^(−2/3) for n³; sharp at b ≡ 3, 4 mod 5 (the referee's exact values are 0.77 to 0.95 of the bound).
- **What stops the exponent** (a judgement where the report labels it so): the leading-digit bias costs about √|J|·b^(−1/6) on the
  lower bound; two-sided beyond log b, the top band of about 5κ ∝ |J| positions just below the leading digits.
- **Computations:** exhaustive 17 ≤ b ≤ 30 (the referee's own exhaustive counts at b = 23, 25, 29 for three label sets identical);
  samples at 32 to 40, not checked by the referee; `params.py` as corrected (Δ_B = 0.0100 at q = M = 1, b = 2^100; the largest allowed
  log₂ q/log₂ b: 0.262 at 2^100 by the referee against the author's 0.258, 0.326 at 2^1000).
- **(TB)** (the top-band statement, as restated): well posed, OPEN, checked by nobody; "the one open input" is a judgement.
- **Conjectures 1, 2 and 4: nothing moves** (P4 at |J| ≤ b^(1/3) is a statement at precision e^(−O(|J|)); the three conjectures need all
  b labels at precision e^(−Θ(b))).
- **Not checked by the referee:** residue-class claims, the samples at b = 32 to 40, line E itself; in the second pass nothing was
  re-run.

"""
TB9 = f"""## TB.9 Conjecture T for b = 2q above the proved range: the profile of the levels, and a sufficient condition for the top level (ours; three small statements written and refereed once with independent recomputation; no new range of levels proved; not in Lean) ({DAY} 19:39–20:28, referee 20:31, repairs 20:32 UTC; `W2/P1T-HIGH-LEVELS.md`, `W2/p1t-high/`, `W2/REFEREE-P1T-HIGH.md`, `W2/p1t-high-ref/`)

- **No second range of levels is proved.** TB.8 stays the sharpest proved statement; TB.9 adds no level.
- **The profile [computed]:** full trees at q = 5, 7, 11, 13 and levels 1 to 6 at q = 17, 19: at every level μ_i = b(1 − ρ_i) ≈ 2i + 1,
  within 0.07 for q ≥ 11 and i ≥ 3 (the random-digit heuristic); the inequality is tightest at the bottom and loosest at the top (the
  reading for large q a judgement). The referee recomputed three levels at q = 11: 8.991, 12.999, 16.998.
- **Lemma 2.1 and Proposition 2.2** (proved as stated): the per-node bound ch ≤ 2m (m = q − i) fails only at even nodes with Π₂ = Π₃ whose
  parity class has more than m free letters; at the top level i = q − 1 the failing nodes are exactly at the residue 3s ≡ −1, each with
  four children.
- **Corollary 2.3** (with the referee's repair R1): Σ_(R_(q−1))(2 − ch) ≥ 0 is a SUFFICIENT condition for level q − 1, whose only negative
  terms are at the residue 3s ≡ −1; it is OPEN. Computed margins 1,136 and 1,006,528 at q = 7, 11, both reproduced by the referee's own
  program, and 55,569,024 at q = 13 (the author's only).
- **Judgements (labelled so):** that the i² of the thresholds is intrinsic to the cap relaxation (from three LP thresholds 49, 143, 285;
  R2); that averaging over the slope could reach further (computed only for a carry-free proxy at q = 1009; R3).
- **Not checked by the referee:** q = 13; the author's programs (read, not run).

"""
EX17 = f"""## EX.17 A numerical adversary on the comparison (CT_K): no refutation and no evidence for it; two kinds of extremal family; the edge families and the digit marginals of cubes (ours; computed; refereed once with independent recomputation, seven repairs applied) ({DAY} from 18:21, referee 20:18–20:27, repairs applied 20:25 UTC; `EX/Q-CT-ADVERSARY.md`, `EX/q12/` (protocol `EX/q12/PROTOCOL.md`, fixed 18:26 UTC before the first runs at 18:31), `EX/REFEREE-Q12.md`, `EX/q12-ref/`)

- **No refutation and no evidence:** nothing reachable is in the regime of (CT_K), which needs ln b ≥ 5·10⁴(4K + 1) (about 5.6·10⁵ at
  K = 2.54).
- **Coverage:** full runs at b = 3 (L = 5 … 11, D = 1; L = 5, 6, D = 2), b = 5 (L = 4 … 6), b = 7 (L = 4); edge scans only at b = 3, L = 12,
  b = 5, L = 7, b = 7, L = 5, b = 9, L = 4.
- **Worst values and their class:** the worst |Δ| decreases overall with L (α ≈ 0.36 at b = 3), not monotonically (the period-3 pattern).
  Most worst families (the 0.757 at b = 7, L = 4 among them) are indicators or disk-valued and lie OUTSIDE the unimodular class the
  chain to H1 needs (`EX/Q-CT.md` Lemma U); for that class the worst values are the unimodular adversary's: 0.464, 0.260, 0.133, 0.077 at
  b = 3, L = 5 … 8; 0.286, 0.089 at b = 5, L = 4, 5; 0.289 at b = 7, L = 4.
- **The edge families** see the digit marginals of cubes at the window's ends: at b = 3 the exact digit deviations of n³ are
  3^(−(μ+2)/3), 2·3^(−(μ+4)/3), 0 for μ ≡ 1, 2, 0 (mod 3) (computed for μ ≤ 11 by the author, re-derived as exact rationals for μ ≤ 9 by
  the referee); the period-3 pattern; the decay by about a factor b every three steps within a residue class of μ mod 3 (computed, not
  proved). **The generic families** sit at the sampling floor and appear equally on randomised base points (the randomised null).
  Nothing extremal is near a character, a quadratic phase or the carry event.
- **Five proved statements** (with the referee's repairs): (1) one carry bit (already Q11 Lemma C1); (2) the carry excess has mean zero;
  (3) window characters give Δ = 0 exactly (already in Q10, the Q10 referee); (4) proved for the bottom position at b = 3, μ ≥ 1 (positions
  where the corners agree see only the modulus); its top-position sentence is computed and a judgement; (5) (CT_μ) ⇒ (CT_K) with
  L = ⌈b/5⌉, m clamped at 0, the true threshold C < (10⁴ − 4)c. **(CT_μ) is STRONGER than (CT_K): it is NOT the narrowest open statement;
  (Δ-H1_K) of EX.15/EX.16 stays the narrowest.**
- **The protocol:** the author's own refutation criterion is met by its letter twice in the L-clause (the period-3 plateaus) and once in
  the D-clause (windows above n³, impossible in the regime); the referee confirms the reading "criterion mis-calibrated, not a
  refutation"; at L = 12 the null is extrapolated, not measured.
- **Judgements (labelled so):** "exactly two kinds" (among the families found); "c ≤ 1/3 is forced"; "the edge part should follow from
  complete exponential sums of n³".
- **Not checked by the referee:** the Adam and null-1 runs, the k = 2 scans, b = 9 and b = 7, L = 5, the D = 2 cells, the fits, the carry
  bias, the ablations.

"""
t = get(E); a = t.index("## TB.8 ")
files[E] = t[:a] + SL1 + TB9 + EX17 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "SL.1, TB.9, EX.17 added above TB.8 (text in the file)", "times": 1, "mech": False})

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
rep(O, "*Open:* level 5 at the primes\n  41 ≤ q ≤ 139 (a count is running); the gaps below the thresholds at each level; \"the levels √q ≲ i ≤ q − 1 of the base-2q tree,\n  every level ≥ 5 for b = 2q², and every level of every other composite base that is not a prime power remain open.\" ",
       "*Open:* level 5 at the primes\n  41 ≤ q ≤ 139 (a count is running); the gaps below the thresholds at each level; the levels between about √(q/96) and q − 1, of\n"
       "  which, in the TB.9 referee's words, \"at the top level i = q − 1 every node with more than b − 2i children lies at the residue\n"
       "  3s ≡ −1, and level q − 1 follows from one inequality on the residual class R_{q−1}, which holds in the counts but is not proved\"\n"
       "  (margins 1,136, 1,006,528 and 55,569,024 at q = 7, 11, 13; TB.9); every level ≥ 5 for b = 2q²; every level of every other composite\n"
       "  base that is not a prime power. ")
t = get(O); a = t.index("- **(P4) Single labels.**"); b_ = t.index("\n- **(P5)", a); old = t[a:b_]
newP4 = ("- **(P4) Single labels: lower bound for up to b^(1/3−δ) labels, two-sided for a logarithmic number.** For a set J of labels and\n"
         "  prescribed multiplicities, the number of roots in which each label of J occurs as prescribed, against the multinomial model.\n"
         "  *State (SL.1), in the referee's allowed sentences:* \"P4 (refereed twice on the repaired parts): over all b digits of n², n³ on\n"
         "  I_b, #E(J, m) ≥ (1 − 7b^(−δ/2))·#I_b·P_b(m) for every J, m with M ≤ b^(1/3−δ), b ≥ b₁(δ), b ≢ 1 mod 5 (written proof, conditional on\n"
         "  line E's E1 and M1, each checked once). Two-sided: the ratio lies in [1 − 2ε, 1 + 5ε] for M ≤ ε·log₃ b, for every label prescribed\n"
         "  once and for bounded multiplicities, b large; so P4 holds as 1 + o(1) for M = o(log b). Open: the upper bound for polynomially many\n"
         "  labels; a candidate input is the top-band statement (TB), unchecked.\" (The repair for bounded multiplicities ≥ 2 is the referee's own\n"
         "  idea, written out by the author and checked by the same referee.) Nothing moves for conjectures 1, 2, 4. File: `W2/P4-SINGLE-LABELS.md`.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP4, "times": 1, "mech": False})
files[O] = t[:a] + newP4 + t[b_:]
rep(O, "  - *The open statement behind H1, parked (EX.15, EX.16; written, each refereed once):*",
       "  - *Numerical adversary (EX.17, computed, refereed once), the referee's sentences:* \"at bases 3 to 9 and D ≤ 2, no window digit family\n"
       "    was found whose comparison error |avg(𝓑 − 𝓓)| fails to decrease as L grows at fixed (b, D); the worst families either sit on the\n"
       "    bottom or top window digit and track the non-uniform digit marginals of cubes there (decaying like b^(−μ/3), checked exactly), or\n"
       "    look like random functions at the sampling floor. No computable case is in the regime of (CT_K), so the data neither support nor\n"
       "    refute it.\" H1 stays open and the line stays parked.\n"
       "  - *The open statement behind H1, parked (EX.15, EX.16; written, each refereed once):*")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
DP = ("- [P/J] **Unimodular numerical searches for (CT) (EX.17; nearest earlier item: the edge cases of EX.14's numerical search).**\n"
      "  Unimodular-valued numerical searches for (CT) cannot see positions where the four corners' digits agree: there a unimodular factor\n"
      "  enters only as |φ|² and cancels identically (at b = 3, μ ≥ 1 this is the bottom window position for every element). Such searches\n"
      "  therefore underestimate the edge discrepancies, which are reached only by indicators or densities. This matters for small-base\n"
      "  numerics, not for the chain, which needs only unimodular factors (`EX/Q-CT-ADVERSARY.md` §6a).\n\n")
rep(D, "## 4. Conjecture 10: routes left behind on the way to the proof", DP + "## 4. Conjecture 10: routes left behind on the way to the proof", log=False)
LOG.append({"file": D, "line": 0, "old": "(end of §3b)", "new": "EX.17 paragraph added", "times": 1, "mech": False})

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '"EX/BRIEF-3.md", "EX/Q-CT-ADVERSARY.md", "EX/q12", "W2/P4-SINGLE-LABELS.md", "W2/p4", "W2/P1T-HIGH-LEVELS.md", "W2/p1t-high",',
        '"EX/BRIEF-3.md",', log=False)
rep(PP, '"F12S/BRIEF-LEG8.md", "F12S/r8-work/", "TL/BRIEF.md",   # running or unrefereed',
        '"F12S/BRIEF-LEG8.md", "F12S/r8-work/", "TL/BRIEF.md",   # running or unrefereed\n'
        '                    "F12S/audit13-work/", "F12S/DESIGN-ROUND9.md", "F12S/design9-work/", "F12S/BRIEF-LEG9.md", "F12S/r9-work/",   # Lean rounds 6-9, audits (sketch/ and r6/r7/r8-work already excluded)', log=False)
rep(PP, '    ("EX/Q-CORNERS.md", "EX/Q-CORNERS.md"),',
    '    ("EX/Q-CT-ADVERSARY.md", "EX/Q-CT-ADVERSARY.md"), ("EX/REFEREE-Q12.md", "EX/REFEREE-Q12.md"), ("EX/q12", "EX/q12"), ("EX/q12-ref", "EX/q12-ref"),\n'
    '    ("W2/P1T-HIGH-LEVELS.md", "W2/P1T-HIGH-LEVELS.md"), ("W2/REFEREE-P1T-HIGH.md", "W2/REFEREE-P1T-HIGH.md"), ("W2/p1t-high", "W2/p1t-high"), ("W2/p1t-high-ref", "W2/p1t-high-ref"),\n'
    '    ("W2/P4-SINGLE-LABELS.md", "W2/P4-SINGLE-LABELS.md"), ("W2/REFEREE-P4.md", "W2/REFEREE-P4.md"), ("W2/p4", "W2/p4"), ("W2/p4-ref", "W2/p4-ref"),\n'
    '    ("EX/Q-CORNERS.md", "EX/Q-CORNERS.md"),', log=False)
rep(PP, '"EX.16", "TB.8",', '"EX.16", "TB.8", "EX.17", "TB.9", "SL.1",', log=False)

# ---------- LEDGER, JOURNAL, PLAN ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: EX.17 (numerical adversary on (CT_K): no refutation, no evidence), TB.9 (Conjecture T for 2q above "
            "√(q/96): profile; top level reduced to a sufficient open inequality; no new level), SL.1 (P4: lower bound for up to b^(1/3−δ) labels, "
            "two-sided for o(log b); conditional on line E) recorded; P1, P4, P13 updated; nothing moves for conjectures 1, 2, 4. Subagent tokens: "
            "not given to the recorder.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 101):** round 100 published and synced at 19:43 and 19:44 UTC. The Lean line: round 8 "
    "reached its milestone M3 at 20:18 UTC (`c12_55s_M3 : Field55s` with no hypothesis, standard axioms; `c12_55s` replaced by its numeric ledger of "
    "7 rows: built, not audited; phase 1 of its audit found no path to a wrong theorem); rounds 6 and 7 wait for round 6's last kernel files (round 6's "
    "stream S1 ended at 20:49 UTC with every file exit 0); track N of round 8 (four of its legs done, one frozen statement false as frozen and "
    "corrected under a primed name) and round 9 (target `c12_62`, design in at 20:41 UTC, two fresh builders) are under way. No hypothesis is "
    "discharged in the package, which remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of conjecture 12; nothing of "
    "rounds 6 to 9 is published. Recorded: EX.17, TB.9, SL.1.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 101 done).** EX.17 (Q12), TB.9 (the high levels), SL.1 (P4) recorded; OPEN.md P1, P4, P13; DEAD-ENDS one\n"
    "  paragraph; log `RECORDER-SCRATCH/clerk-2026-12-23n.md`; dry run of `publish.py` lint clean (see the log); not pushed.\n\n", log=False)

# mechanical
B = "brief 2 of line EX (not published)"
fs = ["EX/Q-CT-ADVERSARY.md","EX/REFEREE-Q12.md","W2/P1T-HIGH-LEVELS.md","W2/REFEREE-P1T-HIGH.md","W2/P4-SINGLE-LABELS.md","W2/REFEREE-P4.md"]
pairs = [("P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`","P = this program's directory"),("`PUBLIC/OPEN.md`","`OPEN.md`"),("`PUBLIC/DEAD-ENDS.md`","`DEAD-ENDS.md`"),("`PUBLIC/README.md`","`README.md`"),
         ("`TOOLS/IVORY-RULES.md`","the machine rules (not published)"),("`EX/BRIEF-2.md`",B),("`EX/BRIEF-3.md`","brief 3 of line EX (not published)"),("`W2/BRIEF.md`","the wave-2 brief (not published)"),
         ("justin@mayalaran","<M4>"),("-u justin","-u <M4 user>"),("for justin","for the M4 user")]
for f in fs:
    for o, n in pairs:
        c = get(f).count(o)
        if c: rep(f, o, n, n=c, mech=True)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r101_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
