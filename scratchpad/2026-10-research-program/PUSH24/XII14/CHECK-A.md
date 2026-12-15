# First reading (referee A) of `PUSH24/XII14/PROOF.md` (Theorem U): the referee's returned report, recorded by the director

Recorded 2026-12-15 04:16 UTC, on the maintainer's standing instruction of 2026-12-15 that refused referee reports be written
by the director. The referee (one Opus agent, alone; brief `PUSH24/BRIEF-READING.md`; finished 2026-12-15 04:14
UTC) reported that the harness declined its write of `checkA/FINDINGS-FIRST.md` and that it therefore returned its
report as text. What follows is that text, unedited. It did not read `CHECK-B.md` or `checkB/`. Its scripts and
outputs are in `checkA/`; eventeo use 17.6 minutes at nice 15.

---

**Verdict:** PROVED AS STATED (Theorem U, Lemma W, Corollary W, Proposition E, Corollary U′). It is conditional on
[X5.C] (Theorem C of XII-5 at α = 1/10, two referee readings), [C12] and [X5.1].

**Statement that may be recorded:** let d ≥ 11, let P be a prime with P ≥ P₀(d) = 6216·d·min(d, 168,723)^{7/4}, and
let b = dP + 1. Then every digit 1 ≤ x ≤ m − 1 has J(x), K(x) < m/10, so base b has no nice two-run number.

**Gaps or failures:** none.

### What I wrote before reading the proof (the findings file the harness declined)
- **What would refute it:** a counterexample to Lemma W in any base; [X5.C] not applying to composite m; or a constant
  chase that does not reach 6|τ|qd² ≤ m.
- **Where I expected weakness:** the cited classification used outside its tested range, the bridging step
  e₀·r | d, and the threshold arithmetic.

### Line-by-line
- **Lemma W.** I re-derived every step independently: (1)–(3), the identity E₂(k − qd) = E₁(k), the wall class
  (P ∤ 2τ because |τ| ≤ P/(6qd)), and the wrap cases of (5). For (6) and (7) I redid the algebra myself, confirming
  ρ = −(dτ/m)(3qd/2 − b/m), 0 < |ρ| ≤ 1/4 and the half-integer argument. |ρ| ≥ 2ε is equivalent to 3qd/2 ≥ 5b/m. The
  window step (N − 4qd ≥ P) is correct.
- **Corollary W.** Correct; z₃ ≤ 2 gives the +5.
- **[X5.C] for composite m.**
  - The statement has no primality or squarefree hypothesis.
  - In the proof, §4 writes h/m = p/ℓ with ℓ | m, and r | m/d_X is shown prime by prime. §5 uses only √m/T < δ_T and
    the bound d_X ≤ 27 (D(1/10) = 27).
  - It therefore applies to every d ≥ 11: odd or even, with square factors, divisible by 3, 5 or 9.
  - The case τ ≢ 0 (mod m) is proved for α ≥ 1/14; 1/10 qualifies.
- **The new step e₀·r | d.**
  - g ≤ 10 < P gives P ∤ x, so d_X | d.
  - r | (d/d_X)·P with r < 6,250 ≤ P gives r | d/d_X. With e₀ | d_X this gives e₀·r | d, so
    e₀·r ≤ min(d, 27·6,249) = ϱ.
  - q ≤ 2(2e₀r − 1) = 4e₀r − 2 ≤ 4ϱ − 2.
  - |τ| ≤ 2H·e₀^{1/4}(e₀r)^{3/4} ≤ 258.31·ϱ^{3/4}.
  - The r-even reduction 2pX ≡ 2τ′ (mod m) is correct.
- **Proposition E and Theorem U.** The logic is correct. The two-run passage is §3.7 of XII-7 via [C12], and [C12] as
  stated in XII-2 §0 has no prime hypothesis. The cases c = 0, a = m and c = m are handled.
- **Proposition V.** Both parts are correct: (i) 5 | m is impossible because the total digit count b lies in
  5ℓ−3…5ℓ; (ii) m ≡ 2 (mod 4) is impossible by the parity of n²(n + 1). So d = 2, 5, 6, 10 are settled. For
  d = 4…10, Proposition E gives P + 16d² + 5 > m/10, so the wall alone is not enough there, as the proof says.

### Exact arithmetic (`checkA/constA.py`, output `constA.out`)
- **Constants.** 2·56.66·27^{1/4} = 258.3137 < 259. 6·259·4 = 6216. 27·6,249 = 168,723.
- **P₀(d)** for d = 11, 12, 13, 100, 10⁴, 168,723: 4.542981·10⁶, 5.771111·10⁶, 7.192092·10⁶, 1.965672·10⁹,
  6.216·10¹⁴, 1.473127·10¹⁸.
- **Smallest m in range:** m = 11·P₀(11) = 4.9973·10⁷.
- **Theorem U inequality.** min over d of P₀(d)(d − 10)/(10(16ϱd + 5)) is 234 (at d = 11), checked for
  d = 11…1,999 plus large d.
- **Hypothesis of Lemma W at the extreme q, τ.** 6|τ|qd²/(dP₀) is 0.9545 at d = 11 and 0.999997 for d ≥ 168,723. So
  it holds, but with almost no slack at large d.
- **Corollary U′.** 10.3^{15}/6216⁴ = 1.0436. 6216·168,723^{7/4} = 8.73104·10¹² < 8.74·10¹².
  (2.96·10⁶)² ≥ 8.74·10¹². P² ∤ m is automatic in its range. The claim "cofactor ≥ 11 and P ≥ 10.3·m^{11/15}" is
  correct.
- **Corollaries 7 and 8.** The arithmetic holds: 3,603,600 = 100·7·13·396; P/5 − 553 − √(182P) > 0;
  1,029 = 16·64 + 5.

### Tests with my own code
**Lemma W and the digit formula** (`checkA/wallA.py`, output `wall1.out`):
- **Digit formula D(k).** Checked against long division and b-adic expansion on 7 composite bases: 0 mismatches.
- **Lemma W, all digits** of 10 bases (d = 1, 2, 3, 4, 5, 8, 9, 11, 12, 16): 4,566 classes and 18,203 wall points;
  neither pair collides 0 times.
- **Boundary.** qd = 4, and P the least prime with 6|τ|qd² ≤ m (equality is impossible because 6|τ|qd would have to
  be prime), for |τ| ≤ 30: about 220 digits, 1,300 wall points, 0 failures. In 113 cases only the second pair
  collides, so both pairs are needed. No distinct run exceeds P + 4qd − 1.
- **Controls with the hypothesis violated:** neither pair collides at 58 of 338, 360 of 364 and 768 of 1,286 wall
  points, so the test can fail.

**Ends from cube digits only, on eventeo** (`endsA.c`, cross-checked against Python): these are upper bounds,
J ≤ low run and K ≤ z₃ + 4 + high run.
- **Every digit of 3 bases below the threshold:** d = 11, m = 1,100,033: maximum 0.0781·m. d = 12, m = 1,200,036:
  maximum 0.0796·m. d = 27, m = 1,350,567: maximum 0.0371·m. All are < m/10. The 42 digits with an end ≥ m/25 all lie
  in classes with q ≤ 5, |τ| ≤ 216.
- **Inside the range: b = 49,972,902** (d = 11, P = 4,542,991 ≥ P₀(11)). I tested every digit with q·x³ ≡ τ, q ≤ 42,
  0 < |τ| ≤ 1567 (80,586 digits, a superset of the whole [X5.C] list), plus 20,000 random digits. The maximum bound
  is 0.0750·m < m/10.
- **Lemma W at that base:** the 22 longest digits (all with τ = ±121) have 1,052 wall points and 0 failures.
- **Not reached:** every digit of an in-range base (about 10¹² steps).

**Observation (no defect):** for the long digits, low run + high run ≈ P, which is the wall that Lemma W predicts.

### Not checked
- The proofs of [C12] and of XII-5's Theorem C beyond a re-read of Theorem C's proof (§§4–5) for composite m: nothing
  there uses the factorisation.
- The case r > 1 of Theorem C is vacuous in all data, so it has never been tested numerically.
- §6 (Corollaries 4, 7, 8): only the arithmetic and logic, not [X8.4] or [X9.W].
- Every digit of a base inside the theorem's range.
