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
def append_to_entry(p, head, text):
    t = get(p); a = t.index(head); b_ = t.index("\n## ", a + 5)
    body = t[a:b_].rstrip("\n")
    files[p] = t[:a] + body + "\n" + text + "\n" + t[b_:]
    LOG.append({"file": p, "line": t[:a].count("\n")+1, "old": "(end of entry " + head[:12] + ")", "new": text, "times": 1, "mech": False})

E = "EXPERIMENTS.md"
EX13 = f"""## EX.13 A numerical test of H1 at small bases against a structured adversary: a null result (ours; computation; the first version refereed once and withdrawn, then rerun under a rule fixed in advance; the rerun has had no referee) ({DAY} 16:24 UTC; `EX/Q-ADVERSARY.md`, `EX/q5/` with `DECISION-RULE-2.md`, `run2-29.out`, `run2-3753.out`; `EX/REFEREE-Q5.md`, `EX/q5-ref/`)

- **First version withdrawn:** it compared with b^(−|S|/2); the referee found a structured adversary that beat its table, the
  factor e(a·d/(b − 1)) at every free position (0.2961 against 0.1862 at |S| = 1 and 0.0834 against 0.0355 at |S| = 2,
  b = 29), because relation (R) (EX.6) moves a real frequency a/(b − 1) onto the flat digits.
- **The rerun** (rule `EX/q5/DECISION-RULE-2.md`, fixed at 16:05 UTC before any run): statistic E_F = best value found / Φ,
  Φ = ∏ F(e(c_i d²/b)) the product of H1's F over the flat positions. Best E_F: b = 29 (exhaustive over A_29): 0.950 (|S| = 1),
  0.911 (|S| = 2), 0.897 (|S| = 3); b = 37: 0.979 (|S| = 1), 0.924 (|S| = 2); b = 53: 0.973, 0.913 (6·10⁶-root samples). The full
  per-cell table (31 cells, with twist frequency, Φ, null gain and control) is in the report.
- **Verdict (the report's words):** a null result: the best value stays below Φ in every cell tested (margin ≥ 0.05 at b = 29,
  ≥ 0.02 at b = 37, 53). H1 makes no numerical claim at these bases, so this is a sanity check, not evidence of the size a
  proof would need.
- **The maximisers** are the relation-(R) twists with one common frequency a/(b − 1); for unequal units E_F falls to
  0.49–0.85, because (R) supplies one frequency to all flat digits while ∏ F lets each choose its own.
- **Control:** the flat block permuted within strata of its digit sum mod b − 1 (keeps (R)); at |S| = 1 it is almost the
  identity, so only the null gain is meaningful there.
- **Not run:** the "cube" and "ext" restrictions; |S| = 3 at b = 37, 53; adversary families other than the twists; |S| = 4
  at b = 29 is below the overfitting floor and excluded by the rule.
- **Checked by:** the first version by one referee (verdict withdrawn); the referee's adversary values were reproduced by
  the author (0.29606 → 0.29614 at |S| = 1, 0.08338 → 0.08375 at |S| = 2); the rerun itself was not re-checked by a referee.

"""
EX12 = f"""## EX.12 The four-fold window lemma for squares on short windows, and a first two-sided case of the model lemma (ours; written; refereed once, repairs applied) ({DAY} 16:03, repairs 16:23 UTC; `EX/Q-FOURFOLD.md`, `EX/q7/`, `EX/REFEREE-Q7.md`, `EX/q7-ref/`)

- **Theorem W** (proved; a restricted-range VARIANT of the open lemma quoted in EX.8, not a proof of it): for an odd prime b,
  every F : ℤ/b^w → ℂ with |F| ≤ 1 (no digit-product hypothesis) and arbitrary subintervals of n, the Fejér-weighted four-fold
  window average along squares is at most an explicit main term C·E_(b^κ)(F) (E_(b^κ)(F) = the largest ℓ² mass of F̂ on a cyclic
  interval of length b^κ) plus carries, tail, off-diagonal and near-diagonal terms, under (V) μ ≥ w + ρ + δ + j + 2 and k ≤ b^δ.
  Corollary W: if 5ρ + 4σ + 5κ + 2θ + 5 ≤ L and 4ρ + 5σ + 4κ + 3θ + 5 ≤ L (windows of about L/5), the left side of the open lemma
  is ≤ C_W·max_J Σ_(h∈J)|F̂(h)|² + poly(L log b)·b^(−θ), C_W = O(L³·b·log²b). The open lemma's own form (absolute C, c) follows
  only for ρ, σ, κ ≤ L/25 and b ≥ an absolute b₁ (c = 1/25 − o(1)).
- **Corollary Q** (proved; the first two-sided case in our record): for every K > 0, ε ∈ (0, 1/5) and every prime b ≥ b₀(K, ε),
  for n uniform on an interval J ⊂ [b^(L−1), b^L) with b^L/|J| ≤ 2b^(2/3) (e.g. I_b) or on a class mod b − 1 inside it (hence
  A_b), with flat factors e(c_i d_i(n²)²/b) on S and arbitrary functions of modulus ≤ 1 of the digit of n² at every position
  outside S (both sides free): |E| ≤ e^(−Kb) whenever S has at least (4K + o(1))·b/ln b positions in the strip
  [L + εL, L + L/5 − C_K·b/ln b). For the strip form b₀ is of order exp(320K/(1 − 5ε)); Lemma Q₂ follows when τ > 4/5 − ε.
- **The referee's judgement, in his words:** "a known method made explicit in the base; not new in substance" (the double van
  der Corput method of Mauduit–Rivat and Drmota–Mauduit–Rivat along squares); new in this program as a base-explicit
  statement, and Corollary Q is the first two-sided case here.
- **Tests:** of the steps only (worst ratio 0.97, no failure); Theorem W as a whole is vacuous at every computable size (its
  errors drop below 1 only from L = 44, 36, 33 at b = 3, 5, 7). Exact computation of the open lemma at b = 5, 7, 11 found no
  growth (author's runs, not rerun by the referee).
- **Not checked by the referee:** the author's numerics; Mauduit–Rivat 2009 and 2018; the base-2 paper's §7 line by line; the
  flat bound P4 beyond numerical retests.
- **Not reached:** S in [1.2L, 2L − εL) with both sides free. Cubes: the diagonal step uses the constant box defect, which cubes
  lack (a judgement that this is fatal; the report's §5).
- **Checked by:** one referee (Theorem W proved as stated; Corollary Q proved with two repairs); seven repairs applied.

"""
EX11 = f"""## EX.11 The cubic Weyl sum with prime-power modulus at the top level: the uniform W(θ) is false past 1/3; no consequence for Lemma Q either way (ours; written; refereed once, repairs applied) ({DAY} 16:03, repairs 16:15 UTC; `EX/Q-WEYL.md`, `EX/q9/` (scripts and outputs only), `EX/REFEREE-Q9.md`, `EX/q9-ref/`)

- **Literature (the report's §1–2, read at the depths stated there):** at modulus q ≈ N² nothing beats Weyl's exponent 1/4 for
  cubic sums (Heath-Brown 2009: Weyl's 3/4 "has never been improved on"; his q-van der Corput needs N ≤ q ≤ N^(3/2) and coprime
  factors; Kerr 2021 only for q ≥ N^(2+c)); several sources only as quoted or recalled; "uniform in q" is the author's gloss.
- **Theorem B** (proved; classical in shape): |Σ_(n∈P) e(an³/q)| ≤ 3p·Y/(q₀q^(1/3)) + 2 + 6.2·p^(1/2)q^(1/2)(1 + ln q) for q = p^σ, so
  |E_P| ≤ b^(O(1))·(q^(−1/3) + q^(1/2)(1 + ln q)/X); in level units θ_B(x) = min((1 + x)/3, (1 − x)/2), above 1/4 exactly for
  x < 1/2, worthless at x → 1.
- **Theorem C** (proved): if p ≥ 5 and 3 | σ, the sum equals N_(σ/3) (the count of n ≡ 0 mod p^(σ/3)) up to
  2.2·p^(1/2)q^(1/2)(1 + ln q): the main term q^(−1/3) is attained.
- **Corollary C′** (proved): W(θ) AS WRITTEN in `EX/Q-CUBES.md` §6 (uniform over every class mod b − 1 of I_b and every level
  b^L < q_h ≤ b^(2L)), and its A_b form, are FALSE for every θ > 1/3 (prime powers p^r, p ≥ 5, b mod 5 ≠ 1). Untouched: the
  level-weighted form that the implication to Lemma Q needs, W(θ) restricted to levels x ≥ θ + 1/4 − η, and W′. So there is
  no consequence for the lemma either way.
- **Proposition D** (proved, with the referee's sharpening: a level m occurs only if m − 1 ∈ S): the level-weighted form of
  C1's error. **Corollary D′** (the referee's, proved by him and written into the report with credit; one reader): with the
  known exponents no positional corollary goes beyond C1's |S| < L/2, whatever the shape of S; the binding level is
  x* = (max S + 1)/L (the first version's "the top level always binds" was wrong as worded).
- **The sharpest open statement W′:** for fixed s ∈ (1/2, 0.98], a saving θ > min(x, s) − s/2 + η at every level
  x ∈ [1/4 + s/2 − η, 1]; at x = 1 it is the classical open problem of beating Weyl for cubic sums with q ≈ N², here for
  prime-power q.
- **Route S** (a judgement): even the stripped sums need θ(x) > (x − λ/2)/2 up to x = 1 − λ/2; Theorem B does not help there.
- **Not checked by the referee:** the author's two programs (not re-run; his own `check.py` replaces them); three literature
  sources (Milićević and Blomer–Milićević, the Vinogradov mean-value sources, Postnikov/Gallagher/Iwaniec and Vaughan);
  whether (2e) is proved at λ = 1/3.

"""
EX10 = f"""## EX.10 Lowering the degree for cubes (route 3 of EX.5): the route stops, and why (ours; written; refereed once, repairs applied) ({DAY} 15:19–15:47, repairs 15:52 UTC; `EX/Q-DEGREE-LOWERING.md`, `EX/q6/`, `EX/REFEREE-Q6.md`, `EX/q6-ref/`)

- **What route 3 was** (EX.5, ranked third): control the cube's "twisted box" (the four window values after two van der Corput
  steps, whose defect 6rs′n varies with n) by its nonlinearity, in the manner of degree-lowering arguments.
- **No lemma toward Lemma Q was proved; the route stops** at the step after the two van der Corput steps (the report's §7, the
  referee's paragraph): the twisted box is exactly a box norm on the linear boxes n₀ + r + s·b^µ, |E T| ≤ (E_(n₀)‖F_(n₀)‖_□⁴)^(1/4)
  + edge, and what remains is a box-local Lemma Q against arbitrary rank-one twists χ(r)ψ(s).
- **The box-norm reformulation, one direction only** (proved): the remaining box statement implies Lemma Q's estimate on those
  boxes; the converse is not shown.
- **Lemma 4** (proved, with the repaired bound): on cube positions [µ, 2µ) each row of the box is a digit word along the exact
  progression ⌊m₁³/b^µ⌋ + 3m₁²t, m₁ = (n₀ + r) mod b^µ (route 2's two-slope relation); the proportion of n₀ with a collision is
  ≤ 3b^(−(µ−3v)) (the first version's bound was wrong for v ≥ 1; the referee's counterexample).
- **Lemma 5** (proved with a repair; realised at b = 5 by the referee): the first lemma proposed for route 3 in
  `EX/Q-LITERATURE.md` §6 (a bound by min ‖ĝ_i‖_∞) is FALSE whenever the window is longer than n.
- **Judgements:** that nothing is left for degree lowering; Weyl sums along the curve m₁ ↦ (⌊m₁³/b^µ⌋, 3m₁²) were not ruled out.
- **Computation:** exact box averages at b = 5, 7, 13 find no flat digit-product counterexample (tiny parameters); a structured
  excess over the noise model is real, about 28 control standard deviations at one flat position, b = 5 (the referee's
  measurement), and decays with added flat positions; its cause was NOT tested.
- **Checked by:** one referee (identities and Lemma 3 proved; Lemma 4's bound repaired; Lemma 5 proved with a repair; seven
  over-reaching statements narrowed); all repairs applied.

"""
C6B3 = f"""## C6B.3 The ceiling 9/10 as a theorem on one slice of the two-breakpoint reset skeleton (ours; written; refereed once, repairs applied; not in Lean; problem P11) ({DAY} 16:01, repairs 16:17 UTC; `W2/P11-CEILING.md`, `W2/p11/`, `W2/REFEREE-P11.md`, `W2/p11-ref/`)

- **The slice:** C6B's three-lane members: odd k, q = 3, γ = 6, j₀ = 1, t = 0 (no dropped blocks), minimal e₀ (no added steps,
  no opposite-sign steps), any block-slope parameter ℓ₀ and any phases a, c. It contains the A1 and A2 members (C6B.2, C6B.1).
- **Theorem 1** (proved): for odd k ≥ 21, j ∈ 𝒥₆(k), under conditions (C) and (H\*) 2m² + 8m + (2|ℓ₀ + 1| + 1)·s + 3 ≤ p/5,
  n ∈ I_b and D(n) ≤ 9b/10 + 30b/m + (145 + 72|ℓ₀ + 1| + 1.5|ℓ₀| + 1.5|ℓ₀ + 2|)·s + 3m² + 17.5m + 9
  ≤ 9b/10 + (59 + 14.4|ℓ₀ + 1| + 0.3|ℓ₀| + 0.3|ℓ₀ + 2|)·b/m + 3m² + 17.5m + 9.
- **Corollary 1:** (a) limsup D/b ≤ 9/10 on the slice when m → ∞, m²/b → 0 and ℓ₀/m → 0; (b) the A2 member satisfies
  D ≤ 9b/10 + 556·b^(2/3) + 47·b^(1/3) + 9, so with C6B.1 Theorem A2 is sharp: |D − 9b/10| ≤ 556·b^(2/3) + O(b^(1/3)). At k = 21, 23,
  25 the upper bound rests on computed conditions ([P + V]); the two-sided form at 21 ≤ k ≤ 29 also uses C6B.1's computed lower
  bound ([P + V]).
- **Proposition 2 (where the method stops):** (a) as stated, the hull–density bound for q-odd members with outer steps σ₀s, σ₂s
  of the same sign is 0.2 + 0.2σ₁ + 0.6/σ₁ (σ₁ = σ₀ + σ₂), above 0.9 as soon as σ₁ > 2; (b) at σ = (3/2, 3/2, 3), with adjacent
  arcs, a configuration with the same hulls, counts and local densities covers the whole circle, so, in the referee's words,
  every bound that is a function of these data alone (a "hull–density argument") gives ≥ 1 there. Its use beyond q = 3 leans
  on the record's lane calculus, which is checked by computation, not proved; whether real members with these data exist was
  not checked.
- **The computation cannot test 9/10 at the reachable k** (the referee): the stated bound is 1.2 to 1.8·b there (exact D/b
  0.52–0.80 at k = 21, 23; 0 formula mismatches against true digits); the ceiling rests on the written proof alone.
- **NOT proved:** the ceiling for the rest of the two-breakpoint family, and any cap below 1 for general short-lane reset
  geometries.
- **Checked by:** one referee with his own program (Theorem 1 and Corollary 1(a) lean only on proved, twice-checked lemmas);
  repairs R1–R6 applied.

"""
C6B4 = f"""## C6B.4 Designed roots for even exponents: where the odd construction fails, and a verified substitute (ours; written; refereed once, repairs applied; not in Lean; problem P9) ({DAY} 15:29–15:58, repairs 16:25 UTC; `W2/P9-EVEN.md`, `W2/p9/`, `W2/REFEREE-P9.md`, `W2/p9-ref/`)

- **k ≡ 0 (mod 4)** (proved): b ≡ 1 (mod 5), so I_b = ∅ and both statements are void (checked exactly at k = 4, 8, 12).
- **Theorem N, the mod-3 slope rule** (as repaired; for even k, 3 | p): (a)–(c) for every member of the block-reset form
  A = (1 − Xˢ) + pH + p²T: a non-drifting block forces 3 | m and the three block slopes congruent mod 3; with full reset the
  outer slopes differ by (m/3)(y₀ − y₂ + sm) mod p. Consequence of (b) alone: the slope triples of both C6B members, (−1, 0, 1)
  and (1, −4, 3), occur in no even-k member of the skeleton u = 1 − Xˢ with at least one non-drifting block (other skeletons not
  covered). (d) Under full reset, constant slopes, gcd(m/3, p) = 1 and |y₀ − y₂| < sm < p − |y₀ − y₂| (for three-lane members:
  |e₀ − e₂| < 3sm), the outer slopes differ, so they cannot both be ±1 (only for three-lane full-reset members; without the last
  hypothesis the referee built a member with slopes (1, −2, 1)). (e) An outer third with |λ| = ℓ ≥ 2, 3 ∤ ℓ, has lane density
  ≤ ½ + O(1/R + 1/s); RESTRICTED by the author's repair: the case R ≤ |λ| < 2R is excluded from the statement (not proved), as is
  J = 3 with both outer slopes multiples of 3 of size ≥ 6.
- **Lemma P** (prefix residues for even k, any γ ∈ 3ℤ; proved, checked on 85 members by the referee).
- **The substitute member** (slopes (−2, 1, 1), half-density outer third): digit formulas equal the true digits at every used
  position at k = 14, 18, 22 (the referee and the author) and k = 26 (the author only); exact D = 0.817466·b at k = 26, one run,
  not reproduced; k = 30 is a formula-set value (0.851427·b), never compared with true digits. All D values are for the
  T-rule of the repaired report (the code's rule, `bre.py`); the text and the code disagreed before the repair (C6A's rule gives
  a different n, D/b 0.300598, 0.267525, 0.263886 at k = 14, 18, 22).
- **For even k nothing positive is proved.** Judgements (labelled so): that the A1 route fails (model ceiling about 11/15 of b);
  that the substitute would reach 9b/10 − O(b^(3/4)) with a sweep over s (§5 lists the lemmas a proof needs).
- **Correction to the record:** the sentence on even k in `AGENDA/LINE-A-STEP1.md` (line 241) is wrong as written; a dated
  correction note was added there.
- **Checked by:** one referee (I_b = ∅, Theorem N (a)–(d), Lemma P proved; (e) corrected; the T-rule mismatch found); seven
  repairs applied. Not checked by him: k = 26, 30; the packing and sweep models; three of the author's scripts.

"""
t = get(E); a = t.index("## Z3.5 ")
files[E] = t[:a] + C6B4 + EX13 + EX12 + C6B3 + EX11 + EX10 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "C6B.4, EX.13, EX.12, C6B.3, EX.11, EX.10 added above Z3.5 (text in the file)", "times": 1, "mech": False})
append_to_entry(E, "## EX.5 ", f"- **Pointer ({DAY}):** the first lemma proposed here for route 3 is false whenever the window is longer than n (EX.10, Lemma 5).")
append_to_entry(E, "## EX.6 ", f"- **Pointer ({DAY}):** W(θ) as written in O1 (uniform over classes and levels) is false for θ > 1/3; the level-weighted form the implication needs is untouched (EX.11).")
append_to_entry(E, "## EX.8 ", f"- **Pointer ({DAY}):** the open lemma quoted here is proved on a restricted range (windows of about L/5; EX.12, Theorem W); the full range stays open.")

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
rep(O, "(O1) pure Lemma Q for (1/2 − τ′)L < |S| ≤ .98L (a uniform cubic Weyl saving b^(−θL), θ > |S|/(2L), at\n    moduli in (b^L, b^(2L)] would give it);",
       "(O1) pure Lemma Q for (1/2 − τ′)L < |S| ≤ .98L (a cubic Weyl saving at the high levels would give it: θ(x) > min(x, s) − s/2\n    at levels x ≥ 1/4 + s/2 − η, statement W′ of EX.11; the uniform form W(θ) over all classes and levels is false for θ > 1/3,\n    and with the known exponents no positional bookkeeping goes past |S| < L/2, EX.11);")
rep(O, "  - *The model problem for squares (EX.8; written, refereed once):* the quadratic lemma for squares is proved with free\n    factors on one side only (above position L + O(b/log b), or below 4L/3), for b with ln b ≥ 10K + o(1) (route A); the\n    two-sided case is open. Its intended first step, open and under test:",
       "  - *Route 3 for cubes (EX.10; written, refereed once):* after two van der Corput steps the twisted box is a box norm on\n"
       "    linear boxes, and what remains is a box-local Lemma Q against arbitrary rank-one twists (it implies Lemma Q's estimate\n"
       "    there; the converse is not shown); the first lemma proposed for this route is false for windows longer than n.\n"
       "  - *The model problem for squares (EX.8, EX.12; written, refereed once):* the quadratic lemma for squares is proved with free\n"
       "    factors on one side (above position L + O(b/log b), or below 4L/3), and, in the referee's words for EX.12, \"for large\n"
       "    primes b, products of digit factors of n² over n in I_b or A_b are at most e^(−Kb) whenever (4K + o(1))b/ln b positions\n"
       "    carrying quadratic phases e(c·d²/b) lie in [L + εL, 1.2L − O(Kb/ln b)), with arbitrary factors of modulus ≤ 1 at all\n"
       "    other positions\": a first two-sided case, from a base-explicit form of the Mauduit–Rivat double van der Corput bound on\n"
       "    windows of length at most about L/5; nothing for cubes. Open: S in [1.2L, 2L − εL) with both sides free, and the four-fold\n"
       "    window lemma on longer windows:")
rep(O, "is at most b^C·max over cyclic intervals J of length b^κ of\n    Σ_(h∈J)|F̂(h)|² + b^(−cL) (`EX/Q-SQUARES.md` §5); that it gives the two-sided case is a judgement.",
       "is at most b^C·max over cyclic intervals J of length b^κ of\n    Σ_(h∈J)|F̂(h)|² + b^(−cL) (`EX/Q-SQUARES.md` §5; proved for ρ, σ, κ ≤ L/25, EX.12); that it gives the two-sided case is a\n    judgement.")
rep(O, "    H1 has to give absolute bounds.\n",
       "    H1 has to give absolute bounds.\n"
       "  - *A small-base test (EX.13; computation, the rerun not refereed):* at b = 29, 37, 53 and one to three flat positions the best\n"
       "    single-digit products found stay below H1's product of flatness values in every cell; it is no evidence at the bases H1\n"
       "    speaks about.\n")
t = get(O); a = t.index("- **(P9) "); b_ = t.index("\n- **(P10)", a); old = t[a:b_]
newP9 = ("- **(P9) Designed roots, even exponents.** The statements of C6B.1 and C6B.2 for even k. *Proved (C6B.4; written, refereed\n"
         "  once):* for k ≡ 0 (mod 4) both are void (I_b = ∅); for k ≡ 2 (mod 4), 3 | p forces the block slopes of a non-drifting block\n"
         "  to be congruent mod 3, so C6B's members (slopes (−1, 0, 1), (1, −4, 3)) do not exist in the skeleton u = 1 − Xˢ, and in\n"
         "  three-lane full-reset members with gcd(m/3, p) = 1 and |e₀ − e₂| < 3sm the two outer thirds cannot both have slope ±1.\n"
         "  *Open:* any positive construction for even k; for even k nothing positive is proved. A substitute member (slopes\n"
         "  (−2, 1, 1)) has exact digit formulas at k = 14, 18, 22 (two programs) and 26 (one), D = 0.817466·b at k = 26 for the code's\n"
         "  T-rule; a proof needs the parameter, extents, count and sweep lemmas listed in `W2/P9-EVEN.md` §5.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP9, "times": 1, "mech": False})
files[O] = t[:a] + newP9 + t[b_:]
t = get(O); a = t.index("- **(P11) "); b_ = t.index("\n- **(P12)", a); old = t[a:b_]
newP11 = ("- **(P11) Designed roots, the ceiling.** *Proved (C6B.3; the referee's sentence):* \"On one slice of the two-breakpoint\n"
          "  skeleton (C6B's three-lane members: q = 3, γ = 6, odd k, any block slopes and phases) a written proof, refereed once and not\n"
          "  in Lean, gives D(n) ≤ 9b/10 + O((1 + |ℓ₀|)b/m + m²), so the ceiling 9/10 holds there whenever m → ∞, m²/b → 0 and ℓ₀/m → 0,\n"
          "  and Theorem A2 is sharp to O(b^(2/3)).\" *Open:* the ceiling for the rest of the two-breakpoint family (other q, γ, j₀,\n"
          "  larger or opposite-sign steps), and any cap below 1 for every reset geometry whose lanes have length ≤ p^(1/2−ε); the\n"
          "  hull-and-density bookkeeping of that proof provably gives no cap below 1 at one other point of the family's model (outer\n"
          "  lane steps 3s/2; Proposition 2 of `W2/P11-CEILING.md`), so the column shapes are needed. Known for macroscopic lanes: W.3.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP11, "times": 1, "mech": False})
files[O] = t[:a] + newP11 + t[b_:]
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
rep(RD, "the model problem for squares is proved with free factors on one side, the two-sided case open (EX.8);",
        "the model problem for squares is proved with free factors on one side, and with both sides free for flat positions in [L + εL, 1.2L) (EX.8, EX.12: a first two-sided case; nothing for cubes);")
rep(RD, "exceeds 5/6 only from about k = 37); even k not treated.",
        "exceeds 5/6 only from about k = 37). On one slice of this skeleton (C6B's three-lane members: q = 3, γ = 6, odd k, any block slopes and phases) a written proof, refereed once and not in Lean, gives D(n) ≤ 9b/10 + O((1 + |ℓ₀|)b/m + m²), so the ceiling 9/10 holds there and Theorem A2 is sharp to O(b^(2/3)) (C6B.3). For even k the construction does not exist (the block slopes are forced congruent mod 3) and nothing positive is proved (C6B.4).")

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
P11P = ("- [P/J] **Hull–density bookkeeping for the 0.90 ceiling of the two-breakpoint skeleton (C6B.3, problem P11).** Bounding the\n"
        "  union by the hulls of four families plus half the free space for a third whose columns are ≥ 2s apart proves 9/10 exactly\n"
        "  on the three-lane slice and wherever two thirds are hull-tight; it gives 0.2 + 0.2σ₁ + 0.6/σ₁ > 0.9 in the model of q-odd\n"
        "  members (for q ≠ 3 via the record's lane calculus, checked by computation, not proved) with outer steps summing to σ₁·s > 2s,\n"
        "  and at σ = (3/2, 3/2, 3) a configuration with identical hulls, counts and local densities (adjacent arcs) covers everything\n"
        "  (Proposition 2, a statement about the hull–density model). Whether real members with these data exist has not been\n"
        "  checked. The rest of the family needs the shapes of the columns, not their densities (`W2/P11-CEILING.md`).\n"
        "- [P/J] **Even k, designed exteriors (C6B.4, problem P9, A1).** For k ≡ 2 (mod 4), 3 | p forces every block slope ≡ J (mod 3)\n"
        "  in all three cube thirds and, in three-lane full-reset members with gcd(m/3, p) = 1 and |e₀ − e₂| < 3sm, the two outer slopes\n"
        "  to differ (Theorem N); so there the outer thirds cannot both be dense (without the last condition a member with slopes\n"
        "  (1, −2, 1) exists), and the tiling of the exterior by four dense families that proves C6B.2 does not exist. Model ceiling of\n"
        "  the three-lane family: about 11/15 of b (a judgement); search-aid values 0.69–0.71·b at k = 26, 30.\n"
        "- [J] **Even k, designed roots, 9/10 (C6B.4, P9, A2).** C6B's members do not exist for even k (Theorem N); the substitute with\n"
        "  slopes (−2, 1, 1) and a half-density outer third has the same ideal 0.90 and exact digit formulas (k ≤ 26: D = 0.8175·b at\n"
        "  k = 26), but its anchor V²/3 − 3s − 1 is an uncontrolled residue mod p/3; hitting the layout needs a sweep over s costing\n"
        "  about m³/60, so the expected error is O(b^(3/4)), not O(b^(2/3)). Not proved (`W2/P9-EVEN.md`).\n\n")
rep(D, "## 3. Conjecture 12: a proof for every base from two lemmas about single digits", P11P + "## 3. Conjecture 12: a proof for every base from two lemmas about single digits", log=False)
CUB = ("- [P/J] **Route 3 for Lemma Q on cubes: the twisted box (EX.10).** Proved: with shifts r < b^ρ and s·b^µ,\n"
       "  |E T| ≤ (E_(n₀)‖F_(n₀)‖_□⁴)^(1/4) + edge, a box norm on the linear boxes n₀ + r + s·b^µ; the \"twist\" is the exact second\n"
       "  difference 6nrs + 3r²s + 3rs²b^µ; so what remains is a box-local Lemma Q against arbitrary rank-one twists χ(r)ψ(s), which\n"
       "  implies Lemma Q's estimate (converse not shown). On cube positions [µ, 2µ) each row is a digit word along\n"
       "  ⌊m₁³/b^µ⌋ + 3m₁²t (route 2's two-slope relation). The first lemma proposed for the route (EX.5, a bound by min ‖ĝ_i‖_∞) is\n"
       "  false whenever the window is longer than n. Judgement, not proved: nothing is left for degree lowering; Weyl sums along the\n"
       "  curve m₁ ↦ (⌊m₁³/b^µ⌋, 3m₁²) were not ruled out (nearest earlier item: the transfer of the squares method, EX.5).\n"
       "- [P] **The uniform cubic Weyl hypothesis W(θ) past 1/3 (EX.11), refuted.** W(θ) as written in `EX/Q-CUBES.md` §6 (one θ for\n"
       "  every class mod b − 1 and every level b^L < q ≤ b^(2L)), and its A_b form, are false for θ > 1/3: at σ ≡ 0 (mod 3) the sum\n"
       "  has its main term q^(−1/3). What survives: the level-weighted form the implication to Lemma Q uses, W(θ) at levels\n"
       "  x ≥ θ + 1/4 − η, and W′; with the known exponents no positional bookkeeping goes past |S| < L/2 (nearest earlier item: EX.6,\n"
       "  O1).\n\n")
rep(D, "## 4. Conjecture 10: routes left behind on the way to the proof", CUB + "## 4. Conjecture 10: routes left behind on the way to the proof", log=False)
LOG.append({"file": D, "line": 0, "old": "(none)", "new": "P11 Proposition 2 and two P9 paragraphs at the end of §2; route 3 (EX.10) and W(θ) past 1/3 (EX.11) at the end of §3b", "times": 1, "mech": False})

# ---------- AGENDA correction note ----------
A = "AGENDA/LINE-A-STEP1.md"
old = "- **Not treated:** even k (the E-member should carry over with γ = 2, m = 15·2ʲ; the S-member does not, since\n  |λ| = 3 needs 3 ∤ e); general bases; the optimisation of the O-member."
rep(A, old,
    "- *[Corrected 2026-12-23; the sentence on even k below is wrong as written, see the correction note after this item.]*\n"
    "  **Not treated:** even k (the E-member should carry over with γ = 2, m = 15·2ʲ; the S-member does not, since\n  |λ| = 3 needs 3 ∤ e); general bases; the optimisation of the O-member.\n"
    "  *Correction note, 2026-12-23 (`W2/P9-EVEN.md` Theorem N; refereed in `W2/REFEREE-P9.md` §5):* **Not treated:** even k. For\n"
    "  k ≡ 0 (mod 4), I_b is empty. For k ≡ 2 (mod 4), 3 ∣ p forces all three block slopes of a block-reset member of this skeleton\n"
    "  to be congruent mod 3, so neither the E-member (−1, 0, 1) nor the S-member (1, −4, 3) exists, and γ ∉ 3ℤ (in particular\n"
    "  γ = 2) is impossible.")

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '"F12S/design6-work/", "F12S/e0-work/", "F12S/DESIGN-ROUND6.md",   # the Lean line of 2026-12-23, still running',
    '"F12S/design6-work/", "F12S/e0-work/", "F12S/DESIGN-ROUND6.md", "F12S/r6-work/", "F12S/BRIEF-LEG6.md",   # the Lean line of 2026-12-23, still running\n'
    '                    "EX/q9/src", "EX/q9/txt",   # downloaded papers and their text: never published', log=False)
rep(PP, '    ("W2/P14-COVERAGE.md", "W2/P14-COVERAGE.md"), ("W2/REFEREE-P14.md", "W2/REFEREE-P14.md"), ("W2/p14", "W2/p14"), ("W2/p14-ref", "W2/p14-ref"),',
    '    ("W2/P14-COVERAGE.md", "W2/P14-COVERAGE.md"), ("W2/REFEREE-P14.md", "W2/REFEREE-P14.md"), ("W2/p14", "W2/p14"), ("W2/p14-ref", "W2/p14-ref"),\n'
    '    ("EX/Q-DEGREE-LOWERING.md", "EX/Q-DEGREE-LOWERING.md"), ("EX/REFEREE-Q6.md", "EX/REFEREE-Q6.md"), ("EX/q6", "EX/q6"), ("EX/q6-ref", "EX/q6-ref"),\n'
    '    ("EX/Q-WEYL.md", "EX/Q-WEYL.md"), ("EX/REFEREE-Q9.md", "EX/REFEREE-Q9.md"), ("EX/q9", "EX/q9"), ("EX/q9-ref", "EX/q9-ref"),   # EX/q9/src, EX/q9/txt excluded (EXCLUDE_PREFIXES)\n'
    '    ("W2/P11-CEILING.md", "W2/P11-CEILING.md"), ("W2/REFEREE-P11.md", "W2/REFEREE-P11.md"), ("W2/p11", "W2/p11"), ("W2/p11-ref", "W2/p11-ref"),\n'
    '    ("EX/Q-FOURFOLD.md", "EX/Q-FOURFOLD.md"), ("EX/REFEREE-Q7.md", "EX/REFEREE-Q7.md"), ("EX/q7", "EX/q7"), ("EX/q7-ref", "EX/q7-ref"),\n'
    '    ("W2/P9-EVEN.md", "W2/P9-EVEN.md"), ("W2/REFEREE-P9.md", "W2/REFEREE-P9.md"), ("W2/p9", "W2/p9"), ("W2/p9-ref", "W2/p9-ref"),\n'
    '    ("EX/Q-ADVERSARY.md", "EX/Q-ADVERSARY.md"), ("EX/REFEREE-Q5.md", "EX/REFEREE-Q5.md"), ("EX/q5", "EX/q5"), ("EX/q5-ref", "EX/q5-ref"),', log=False)
rep(PP, '"EX.8", "TB.3", "EX.9", "Z3.5",', '"EX.8", "TB.3", "EX.9", "Z3.5", "EX.10", "EX.11", "C6B.3", "EX.12", "EX.13", "C6B.4",', log=False)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: EX.10 (route 3 for cubes stops), EX.11 (uniform W(θ) false past 1/3; no consequence for Lemma Q), C6B.3 (9/10 ceiling proved on one slice), EX.12 (four-fold lemma on short windows; first two-sided case for squares), EX.13 (small-base test of H1: null; rerun not refereed), C6B.4 (even k: C6B members do not exist; nothing positive proved) recorded; P9, P11, P13 rewritten; dated correction note in AGENDA/LINE-A-STEP1.md; no status changes. Subagent tokens: not given to the recorder.** |"; hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 94):** round 93 published at 16:05 UTC. The Lean line for conjecture 12 "
    "(round 6, target the hypothesis `c12_69`): the design (`F12S/DESIGN-ROUND6.md`: 40 analytic statements, 199 ledger rows, 22 retests, a "
    "certificate of 6,416 cases; about 23.5 legs), the pilot of the certified evaluator finished (sound core, not audited), legs 1 to 4 built "
    "without `sorry` by 16:15 UTC, one frozen statement found false as stated and corrected under a primed name (D4), four builders from 16:18 "
    "UTC; no hypothesis discharged; the package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of conjecture 12; "
    "nothing of round 6 is published. Recorded: EX.10, EX.11, C6B.3, EX.12, EX.13 (rerun not refereed), C6B.4.\n\n") + t[j+1:]

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r94_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
