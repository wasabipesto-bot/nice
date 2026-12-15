# PR 30 (`middle-alphabet`) — referee B

Referee B, 2026-12-15 (finished 05:07 UTC by `date -u`). Working files: `contrib-checks/pr30/B/` (`FIRST.md`
written before the proof was read; `checks.py`, `checks_out.txt`). Foundations read first as assigned: pinned
`conj3`, `conj6` (`Statements.lean`, `Basic.lean`), `PUSH24/III/NOTES.md` (W1, W2, why out of reach),
`DAN12/C6/PROOF.md` §0 and `DAN12/README.md` row 6. I derived the reserved-alphabet optimum 1 − 3/(5e) and the
exponents 0.623144 / 1.454920 / 1.073012 myself before reading §5 (`FIRST.md`).

## Verdict

- **Claim (i)** (fixed L-set M, fraction e^(−0.624b) per class): **PROVED, CONDITIONAL ON PR 28's GREEDY.md**
  (its Prefix lemma, in the generalized form below). §§2–5 checked line by line, no error.
- **Claim (ii)** (conj6 existence for every θ < 1 − 3/(5e) = 0.779272…): **PROVED, CONDITIONAL ON THE SAME**.
  Without G nothing above 3/4 follows: the worst-case greedy (C6 Lemma 2.2 / W1) stops near s ≈ b/10, and with
  p = 0.2b prescribed letters the reserved-alphabet optimum is only 1 − 0.8/e ≈ 0.706.

## What is used from G (PR 28, `GREEDY.md`), and with what change

Used: the Prefix lemma (G) — at least b^s·exp{b(∫₀^{2α} log(1 − x)dx − o(1))} low parts a < b^s, a ≡ b − 1
(mod b²), with 2s distinct low digits of a², a³ — **with the initial unused set replaced** by a fixed label set U
(|U| = ⌊ub⌋, 2/5 < u < 1, containing 1, b − 2, b − 1, 2; max nontrivial normalized Fourier coefficient
ε₂ = o(1); initial valid fraction ≥ u² − o(1)), giving exponent J(u) = ∫₀^{2/5} log(u − x)dx and all labels in U.
Changes: u_* := (u − 2/5)/2 for 1 − 2α_*; V₂ ≥ u² − o(1) for V₂ ≥ 1 − 25/b; initial comparison value
Db^(−1/3) + ε₂ for Db^(−1/3); u_k = |U|/b − 2k/b in the path count.

What I checked of G: every place where the initial state enters (V₂; the density floor u_k ≥ u_* up to k = s since
2s/b < 2/5; ε₂ in the recurrence and the comparison ODE y' = Dω(y), y(1) → 0 whenever y(0) → 0; the path-count sum
giving J(u)); identity (9) and the bound 5ε² (derived; tested exactly on random sets b = 6–10, max ratio 2.375);
the line transition, the start digits 1, b − 2, b − 1, 2, the c₂⁺, c₃⁺ formulas (6,300 exact cases, no mismatch)
and the ≤ 72 multiplicity of I⁺ (max observed 3). The drift of the order-2/3 characters (§4 of G), (11)–(14) and
the martingale/ODE induction of G §5 do not use the full alphabet, but **I did not verify them**: the result is
conditional on them. §1's random-block construction of U (McDiarmid, 2b + 2 statistics, z = 1/log b,
K = ⌈(log b)⁴⌉, adjustment of o(b) labels) checked: sound for ln b ≳ 51.

## Recordable statements (if G stands)

(i) For every sufficiently large b with b mod 5 ≠ 1 (ineffective b₀), with L = ⌊(b+3)/5⌋, T = ⌈b/√ln b⌉,
s = L − 1 − T, there is one L-set M (a union of O((log b)⁴) intervals) such that in every residue class mod b − 1 at
least e^(−0.624b) of the roots of I_b in the class have: all L middle cube digits in M; the 2s low digits of n², n³
pairwise distinct and outside M; every exterior digit outside a fixed set of ≤ 4T + 5 positions outside M;
D_ext ≥ 0.5573b and D ≥ 0.6838b. Same fraction on A_b (a union of classes) when nonempty; b ∈ ℬ included.
(ii) For every θ < 1 − 3/(5e) there is b₀(θ) (ineffective) such that every b ≥ b₀ with b mod 5 ≠ 1 has n ∈ I_b with
θb distinct digit values; this implies `conj6` with any such θ > 1 − 1/e (Admissible b ⇒ b mod 5 ≠ 1; digits counted
only at genuine positions).

**What (i) gives for conjecture 3:** neither clause. Clause 1 (exterior Nodup) holds only for the 2s low letters;
the ≈ 2L tested exterior letters repeat (D_ext ≈ 0.557b of 0.8b). Clause 2 (middle avoids the exterior) holds except
at ≤ 4T + 5 = O(b/√ln b) untested exterior positions. It is the W1 ∧ W2 statement of PUSH24/III, with s ≈ L
instead of ≈ L/2, the exterior restricted, and a written proof of the W2 half for one fixed interval-union M; the
missing piece is still the distinctness of the 2L middle-regime exterior letters, as our assessment said.

## Steps checked (no gap found)

- §2 mean-square test: every exponent recomputed (δ = E^(−2)/2; q ≤ E⁵; ‖·‖ ≤ E^17/N²; Lemma 1.2 with η = E^(−7),
  then η = E^(−2); N²Y = b^(3m−s)/Q³, NY = b^(2m−s)/Q²; Q³E^32 < b^T; den(Sα₃) ≤ E^14, den(Sα₂) ≤ E^40). Theorem A
  (d = 2: Q ≤ 2⁶δ^(−2), 2^16δ^(−6)M^(−2)) and Lemma 1.2 of C10U are used exactly as stated, hypotheses met. The
  q₃-class split (stride identity) verified by hand.
- §3: the digit-vector bijection h ↔ (l_i); per-factor bound C(log b)⁴/(1 + min(l, b−1−l)) for all positions
  (full alphabet included); ℓ¹ mass exp(O(b log log b)) = E^(o(1)) (needs √ln b ≫ ln ln b: b astronomically large,
  covered by "sufficiently large"); the small-denominator grid sum Σ_q (qS/P)(1 + log qS) ≤ E^81 b^(−T) covers every
  preimage (injective, nonnegative terms, overlaps harmless); (4) follows. Position count b − 5m + 4T ≤ 4T + 5
  (b − 5m = t + 2 ≤ 5); middle inside the tested cube range for L ≥ T + 4.
- §4: conditional pattern probabilities via singleton modifications (polynomially many, exceptional
  proportion exp(−ω(b)) against the e^(−0.77b) prefix density); Bonferroni with 2^k patterns; Chebyshev; uniform in
  labels. Sound.
- §5: constants to 40 digits (`checks_out.txt`): 0.6231435513 < 0.624; D_ext 0.5573877 > 0.5573; D 0.6838118 >
  0.6838; 1.4549201680 < 1.455; 1.0730116670 < 1.074; 1 − 3/(5e) = 0.7792723353; the δ-limits are continuous (δ = 10⁻⁶:
  cost 1.454907, coverage 0.779272). Fraction normalization (class size ≤ bP/Q + 1, one full leading block) correct;
  full blocks exist at every tested b ≤ 2048 with b mod 5 ≠ 1 (`checks_out.txt`).
- Consistency of θ > 3/4: 1 − 3/(5e) is exactly the independent-model optimum for ≤ 2L prescribed letters plus
  load-1 reserved alphabets (convexity), as I derived first; nothing known contradicts it (random root 1 − 1/e;
  witnesses ≥ 3b/4 at every k of ℬ; searches reach 0.78 at bases 100–160).

## Slips

None affecting the argument. The margins 1.2·10⁻⁵b (D) and 8.8·10⁻⁵b (D_ext) are absorbed only asymptotically.

## Lean

`Grid.lean`: `stride` (a polynomial identity over ℚ for the q₃-shifted difference), `embed` and `inject` (a
frequency h/M with M | qSh maps injectively to k/(qS), 0 < k < qS). Auxiliary only; not compiled (referee B).
Scan: only the three `#print axioms` lines; nothing else.

## Not checked

G's §§2–5 core (drift for order-2/3 characters, (11)–(14), the martingale and the ODE induction) beyond the points
listed; the effective size of b₀; contributed scripts (not run, by rule).

## Rule notes

No subagents, nothing under /tmp, one niced script on ivory (a few seconds, load 1.15), nothing on eventeo. Before
writing this report, while locating the State section of `PLAN-2026-12-13.md`, I saw the line recording PR 28
referee A's verdict on G; I did not read `contrib-checks/pr28/`, and my verdict does not rely on that line
(G's core is still marked unchecked here).
