# PR 188 (`contrib/lumen/flat-columns/`), referee A

## State and next step

Report complete, written 01:45 UTC 2026-12-27 (date -u). Nothing of mine runs on the M4 or on ivory. Next step
(the director's): set this beside referee B's report and the compile report.

## Verdict

**NOT ESTABLISHED as stated. One error, in §4 (line 392); everything else checks.**

| Section | Verdict |
|---|---|
| §1 (μ ≤ 17) | sound (every step re-derived; cited local counts re-derived independently) |
| §2 ((1): T ≤ 130 b^(1/24), T ≤ 550 b^(1/80)) | sound (cited kernel estimate used within its hypotheses; Γ bounds recomputed exactly) |
| §3 (exclusion (2), 984 < 1000) | sound (refinement re-derived from C4.25 §3; all constants recomputed exactly) |
| §4 | **fails at line 392 when s = 2**; sound for s ≥ 3; not reached when T² ≤ L |
| Statement | proved for 3 ≤ s ≤ 7 (every b ≥ 210) and for s = 2 with 210 ≤ b ≤ (1000/121)^40 ≈ 4.88·10^36; **not established for s = 2, b > (1000/121)^40** |

**The error (line 390 to 393).** The text writes, using μ/M ≤ T·b^(−5/6),
`nμ ≤ 17 + 12·T³·b^(−1/6)/L ≤ 17 + 12·130³/L`. The bound that follows from the displayed inputs is
nμ ≤ μ + (2b+3)·K·μ/M ≤ 17 + (2b+3)·4(T²/L)·T·b^(−5/6) ≤ 17 + 12·T³·**b^(+1/6)**/L (sign of the exponent wrong).
With (1) this is 12·550³·b^(3/80+1/6)/L, unbounded in b. Exactly (own computation, `A/out_consts.txt`): s = 2, M = 1,
T at the cap of (1): the term (2b+3)Kμ/M is 1.9·10^10 at b = 10^37, 6.5·10^10 at b = 10^40 (needs < 983). Nothing
proved earlier excludes that configuration (μ = T·b^(1/6)·√(M/B) is then tiny, so μ ≤ 17 holds, and n ≤ B/M = b²
leaves room for nμ > 1000). The grid count alone cannot do better: with θ = 3ΔM/(bB) of reduced form 1/U,
U = bB/M, the condition ‖θz‖ < K/B admits every z < bK/M, i.e. about 2bK/M values, which is the cross term.

**Where it bites.** §4 is entered only when T² > L. By (1), T² ≤ (550 b^(1/80))² ≤ L exactly when
b ≤ (1000/121)^40 = 10^36.689 (since 550²·(1000/121) = L); below that §4's first paragraph already closes. For
s ≥ 3 the same line with B ≥ b³ gives μ/M ≤ T·b^(1/6−3/2), the term ≤ 12·T³·b^(−1/3)/L ≤ 12·130³/L < 11, and the
written conclusion 17 + 12·130³/L < 1000 is right (the written exponent −1/6 is then a valid, weaker bound). So
the failure is exactly: **s = 2 and b > (1000/121)^40.**

**Repair.** None found within this check. A plausible route (not in the text, not checked): Dirichlet-approximate θ
by w′/v with v ≤ N; for small v the selected z lie on one progression of step v inside an initial segment of
length about (K/B)/|θ − w′/v|, where §3's quadratic count with that shorter length should apply. This needs its own
constants. With no repair the constant for s = 2, b > (1000/121)^40 stays C4.27's K (and C4.28's sizes).

## The sentence the record may state

"For b ≥ 210, B = b^s, X ⊂ [B, bB), Y ⊂ [0, B) with |Y| ≥ 2, if ⌊(xB + y)³/(bB²)⌋ mod B is constant on X for each
y ∈ Y, then |X|·|Y| ≤ 1000·b^(1/3)·B, when 3 ≤ s ≤ 7, or s = 2 and b ≤ (1000/121)^40 (≈ 4.9·10^36). Written proof;
referee A: §§1–3 and §4 checked (§4 suffices in this range); eight auxiliary lemmas in Lean, compiled separately;
counting, selection and analytic steps in writing only." Pending referee B.
Must not state: s = 2 above (1000/121)^40; s = 1; one column (fails, C4.28 review); anything on listing or on
conjecture 4's status. Of OPEN item 2(i) it answers: the strip b ≥ 210, 3 ≤ s ≤ 7, and s = 2 up to the threshold,
all sizes with |Y| ≥ 2; s = 2 above the threshold and s = 1 remain.

## (a) The statement

- Quantifiers as in `A/FIRST.md`. W(x, y) = ⌊(xB+y)³/(bB²)⌋ mod B is C4.23's window verbatim (same floor, modulus,
  X ⊂ [B, bB), Y ⊂ [0, B)), and `W3/C4-PROVE.md` §1's ⌊n³/b^L⌋ mod B with n = xB + y, L = 2s + e, e = 1
  (b^L = bB²). Same object.
- Non-vacuous: m ≤ (b−1)B and n ≤ B. At b = 210, s = 2 the bound binds only from n = 29 and m = 5944 on (exact).
- n ≥ 2 is used in §1 case (iii) (two denominators) and in §2 (M < B, q > 1). §1 cases (i), (ii) use one column.
  At n = 1, G = bB and M ≥ bB/3 ≥ B, so §2 does not start: consistent with the single-column counterexample.
  The text says "two columns are essential" but does not flag each use; no step uses two columns silently.
- New against the record: 1000 (not C4.26's undetermined K, not C4.27's 2^(2^96035), no condition (A), no size
  restriction of C4.28) for b ≥ 210 and 2 ≤ s ≤ 7, subject to the error above. No recorded example contradicts
  it (the only recorded counterexample has |Y| = 1).

## (b) §1, line by line (all re-derived by me)

- Offsets u/l in lowest terms, l | B; y = 0 is u = 0, l = 1 (falls in case (iii) or (ii) never (i)). Cases
  l² > B for one / some l² ∈ (B/b, B] / both l² ≤ B/b: exhaustive; each uses only one column except (iii).
- Large denominator: x = r₀ + kB, 1 ≤ k < b. P(x + jB) − P(x) = 3jy(2xB+y)/(bB) + integer (expansion: the
  x²B and jB², j²B³ terms are integers since b | B; this is Lean `shift`); replacing x by r₀ changes the numerator
  by 6jkB²y, a multiple of bB. Both values in one half-open bin of width 1/B ⇒ increment ∈ (−1/B, 1/B) mod 1 ⇒
  |z| < b. Correct.
- z = 0: integer iff l² | 3j(B/b)·u(2r₀l+u); u(2r₀l + u) ≡ u² (mod l) is a unit mod l², for every r₀. Steps:
  < b·gcd(l², 3B/b)/l² ≤ 3B/l²; total < 3B since l² > B. Correct.
- z ≠ 0: mod B, 3jy² ≡ z, so z(j − j′) ≡ 3jy²(j − j′) ≡ 0: B | z(j − j′), |·| < b² ≤ B ⇒ j = j′ (Lean
  `uniqueStep`, c = 3y²). Then 6jy·r₀ ≡ (z − 3jy²)/B (mod b): ≤ (B/b)·gcd(6jy, b) values of r₀; the gcd divides 2z
  (Lean `divisor`), so ≤ 2gcd(z, b). Sum over ±z: (4B/b)·Σ_{z<b} gcd(z,b) ≤ (4B/b)·Σ_{d|b} φ(d)(b/d) ≤ 4Bτ(b).
  With B charged points: m ≤ (4 + 4τ)B ≤ 17tB as t ≥ 4 (b ≥ 64). Correct.
- A_b ≤ 14t: worst ratio over all b is 3^24/111546435 = 2531.9 < 2744 = 14³ (exact); τ(b)³/b ≤ 43.89 < 64 (exact,
  local maxima at e = 3, 2, 1, 1 for p = 2, 3, 5, 7). Also brute-checked for every 2 ≤ b ≤ 200000. Hold for every b.
- Cited local counts (C4.26 §2, C4.21 §2 as quoted there): I re-derived them. Fixed target, p | l: unit
  difference quotient (X² + XX′ + X′² ≡ 3u², valuation exactly 1 at 3): one class, three at 3. p | b, p ∤ l:
  ≤ 3p^(2β/3) for every target (units ≤ 3 roots; valuation 3w < β: 3p^(2w); zero target p^(β−⌈β/3⌉)). At 2 the
  factor 3 drops (cubing is a bijection on (Z/2^k)^*): the sharpening is right. Every prime of l divides b, so
  A_b·b^(2/3) suffices. Simultaneous count, p ∤ T₀: for any solution one column has argument valuation ≤ ν =
  v_p(V₁−V₂); all solutions of that column (nonzero target: same valuation) number ≤ 3p^(2ν); product ≤ (V₁−V₂)² <
  T₀². Used exactly as proved there (C4.26 used profiles; this text avoids them by the arc-length split, valid).
- Case (ii): ≤ 2bl²/B targets × A_b b^(2/3) classes × 2B/l² representatives = 4A_b b^(5/3) ≤ 56b² ≤ 56B ≤ 17tB.
  Case (iii): arc ≤ 1 ⇒ one target each; m ≤ A_b·min(T₀², b^(2/3))·(1 + B/T₀²) ≤ 14t(B + b^(2/3)) ≤ 17tB.
  At n = 2, nμ ≤ 34 < 1000. Correct.

## (c) §2 (re-derived; citations read)

- G ≤ 3M, 1 ≤ M < B (from some 0 < y − y₀ < B), M | y − y₀: correct, M ∤ B allowed.
- Combination: assigning each prime of q to the last unit witness; each choice excludes one residue; integers in
  [1, (j+1)2^j] avoiding one class mod each of j primes exist (main ≥ 2^j, error < 2^j − 1). C₀ ≤ (ω+1)2^ω ≤ 6√b:
  ((ω+1)2^ω)² ≤ 36·primorial(ω) checked exactly for ω = 1..15 (tight at ω = 3: 1024 ≤ 1080).
- Arc: with all c_y > 0 the combination deviates from a fixed phase by ≤ (Σc_y + |Σc_y|)/(2B) = C₀/B. Correct.
- Cited estimate (C4.23 §1, which spells out M16 §1 steps 1, 3 and the M17 §1 divisor average): there the arc is
  3/B, J = ⌊B/9⌋; its derivation uses the arc only through "Fejér ≥ 2J/3 on ‖v‖ ≤ 1/(3J)" and the reduced leading
  denominator Q, with an arbitrary linear term ("translates the frequency grid"). With C₀/B ≤ 1/(3J₀),
  J₀ = ⌊B/(3C₀)⌋ ≥ B/(4C₀) (B ≥ 12C₀: b³ ≥ 72² at b ≥ 210), the hypotheses are met. Γ uses only primes of b.
- Terms: (3/2)W₀/J₀ ≤ 12(b−1)C₀ ≤ 72b^(3/2) ≤ 72r; (3/2)ΓW₀/√q ≤ 3Γr√G ≤ 3√3Γr√M; last ≤ 5.264r ≤ 6r (π < 22/7,
  √2 < 99/70). T ≤ 78 + 5.2Γ. Γ ≤ 12b^(1/24): Γ^24/b ≤ 2^12·∏(factors > 1) = 0.136·12^24; Γ ≤ 90b^(1/80): 0.563·90^80
  (12 and 46 active primes, last 37 and 199; rigorous rational upper bounds of p^(−1/2), mine). Then (1). Sound.

## (d) §3 (re-derived; C4.25 §3 read)

- (2) and the phase: weights on gap increments, ε = C/B, α = 3dM²/(bB²), R ≤ √C·r/M (d ≥ 1). ε < 1/2;
  εR ≤ 1/√(3b) ≤ 1/24 (C = 1, d ≥ 2); large C: εR ≤ C^(3/2)/√b < 1/24. μ/M = T b^(1/6)/√(BM) ≤ 130 b^(−19/24) ≤ 1.886
  < 2; Cμ/M ≤ 130³/1250000 < 2.
- Refinement: C4.25 §3 states, for Nε ≤ 1 and εR ≤ 1/24: v < R; one line per slope; the flat middles of that line
  lie within R of its first and last selected points (product of distances < R²), at most 2R/v of them (middles
  are not the line's end points); derivative samples separated by (5/6)/(v_i v_{i+1}), range 2αV. Hence
  Σ_{i<last} 2R/v_i ≤ (12/5)R²·2αV = (48/5)Vε, and every selected point of a cell is a cell end point (≤ 2), a
  nonflat middle (≤ 2^(2/3)Vα^(1/3) + 8Vε), a middle on a non-last slope, or on the last line, hence in
  [e₁, e₁+R] ∪ [e₂−R, e₂]. Two intervals because one line; 17.6 ≤ 18. Correct. J = ⌈C/M⌉ = ⌈Nε⌉ cells of length
  ≤ 1/ε; 2JR ≤ 2C^(3/2)r/M (⌈C/M⌉ ≤ C). Curvature·μ = 12^(1/3)((d/h)T²)^(1/3) (identity checked) ≤ 399.75 ≤ 400.
- Rank gap: Σ_i (x_{i+k} − x_i) ≤ k(bB) ⇒ some span ≤ kbB/(m−k); spans ≥ k. k/m ≤ 0.002 + 0.052 < 1/2 ⇒ d₂ ≤ 2kh.
- Second count: C4.25 (4) with p ≤ 2J intervals, Nε₂ = 1/M ≤ 1: 4J + 2^(2/3)Vα₂^(1/3) + 8Vε₂ + 2R₂ + 10Nε₂ ≤ …
  + 18/M + 2R₂; "2R₂ once" is (4)'s own statement (flat triples charged once to the full list). Correct.
  2μR₂ = 2√(2/3)Tb^(2/3)/√(d₂M) ≤ 100. V/N ≤ 2C^(3/2)/√b. x ≤ 15.19 ≤ 16, y ≤ 281.22 ≤ 282 (exact sixth powers);
  550^26/(130^8·1250000^9) = 0.292. Assembly 400 + 298 + 100 + 6μ + 24Cμ/M + 18μ/M ≤ 984. Sound.

## (e) §4

- T² ≤ L: k = 2 pair, 2 ≤ d ≤ 2bB/(m−2) ≤ 2.1h (m ≥ 42) contradicts (2) with C = 1. Correct.
- D = ⌊T²/L⌋ ≥ 1; pigeonhole on D+1 points of the circle gives 1 ≤ i ≤ D, j = nearest integer to ia/c ∈ [0, i],
  |ia − jc| ≤ c/(D+1) (ties fine). Weight i + j ≤ 2D, and 1250000·2D = DL ≤ T²; (d/h)T² ≤ 2.1T²/(D+1) < 2.1L.
  Correct. ia = jc ⇒ a/g, c/g ≤ D.
- Weights (c, −a−c, a)/g kill constant and linear terms, give Δ = ac(a+c)/g; Σ|w| = 2(a+c)/g ≤ 4D = K. Correct.
- Grid count n ≤ (1 + 2KU/B)(1 + B/(MU)) ≤ 1 + (2b+3)K/M: correct (Lean `grid`). **The next line fails for
  s = 2 (above).** U < B/K ⇒ θz integral ⇒ bB | ΔG ⇒ q | Δ; 0 < ΔG ≤ D(2.1h)²·3M·… ≤ 26.46·bB/L < bB (the text's
  factor 2D is slack, Δ ≤ ac·2D). Correct.

## Recomputed constants (exact integers/fractions; `A/consts.py`, output `A/out_consts.txt`)

| Line | Claimed | Mine |
|---|---|---|
| 73 | 3^24/111546435 < 14³ | 2531.95 < 2744 |
| 76 | ∏ maxima < 4³ | 43.886 < 64 |
| 109 | (4+4τ)B ≤ 17tB | yes, needs b ≥ 64 |
| 142 | 4bA_b b^(2/3) ≤ 56B ≤ 17tB | yes (56³ ≤ 17³·210) |
| 147 | 14t(B + b^(2/3)) ≤ 17tB | yes |
| 181 | (ω+1)2^ω ≤ 6√b | yes, ω = 1..15 |
| 188 | J₀ ≥ B/(4C₀) | yes (B ≥ 12C₀) |
| 202–204 | 72r, 3√3Γr√M, 6r; T ≤ 78 + 5.2Γ | 72r; 5.196Γ; 5.264r |
| 207 | Γ ≤ 12b^(1/24), 90b^(1/80) | ratios 0.136, 0.563 (of the 24th, 80th powers) |
| 214 | 78 ≤ 67.6b^(1/24) | yes at 210 |
| 237–239 | εR ≤ 1/24 | yes both cases |
| 241 | 130b^(−19/24) < 2 | 1.886 |
| 245 | 130³ b^(−17/24)/1250000 < 2 | 1.758 at b^0 |
| 276 | (48/5)Vε; total 18Vε | 17.6Vε |
| 287 | 2.3(2.1L)^(1/3) ≤ 400 | 399.74 |
| 299 | k/m < 1/2 | ≤ 0.054 |
| 317 | 2μR₂ ≤ 100 | ≤ 81.65 |
| 322 | 4.6 ≥ 2·12^(1/3) | 4.579 |
| 337–338 | 80·130^22 ≤ 130^4·1250000^9; 550^26 ≤ 130^8·1250000^9 | yes; ratio 0.292 |
| 339 | x ≤ 16, y ≤ 282 | 15.19, 281.22 |
| 344 | 984 | 984 |
| 352 | 2bB/(m−2) ≤ 2.1h | yes (m ≥ 42) |
| 367–369 | 2D ≤ T²/1250000; < 2.1L | yes |
| **392** | **17 + 12T³b^(−1/6)/L ≤ 17 + 12·130³/L** | **17 + 12T³b^(+1/6)/L at s = 2: unbounded; s ≥ 3: ≤ 27.6** |
| 400 | (2.1)²(6/L) < 1 | 1.06·10^(−5) |

## (f) Lean (`Flat.lean`, read in full; **Lean not compiled by me**)

Scan of rule 5: only hits are the eight `#print axioms` lines (143–150), harmless. No `sorry`, `axiom`
declarations, `native_decide`, `IO`, `extern`, etc. Note for the compile: the first import is
`Mathlib.Basic.Real.Basic`, not the usual `Mathlib.Data.Real.Basic`; whether it resolves is for the compile report.

| Lemma | Statement in ordinary mathematics | Step carried | Use matches? |
|---|---|---|---|
| `shift` | for B = bS: ((x+jB)B+y)³ − (xB+y)³ = B²·3jy(2xB+y) + bB³·(integer) | §1 line 85–89 | yes |
| `uniqueStep` | b > 0, b² ≤ B, z ≠ 0, abs z < b, 0 < j, k < b, B ∣ cj − z, B ∣ ck − z ⇒ j = k | §1 line 97–99, c = 3y² | yes |
| `divisor` | 3jy(2rB+y) = z + kbB, g ∣ 6jy, g ∣ b ⇒ g ∣ 2z | §1 line 102 | yes |
| `grid` (reals) | B, U, K > 0, B ≤ KU, MU ≤ bB, n·BMU ≤ (B+2KU)(MU+B) ⇒ nM ≤ M + (2b+3)K | §4 line 388 | yes; it stops before the failing line 392 |
| `localTriple` (reals) | a, c, D, M, G, Q > 0, a+c ≤ 2.1h, 2500000D ≤ Z, G ≤ 3M, h²ZM = Q ⇒ ac·2D·G < Q | §4 line 399–400 (with Z = T², Q = bB; Δ ≤ ac·2D in writing) | yes |
| `powers` (reals) | b ≥ 210, w^24 = b, w^8 = u, v^26 ≤ u, T ≤ 130w, T ≤ 550v, C = 1 or 1250000C ≤ T² ⇒ 80C⁹T⁴ ≤ 130⁴b and C⁹T⁸ ≤ 130⁸u | §3 line 332 | yes |
| `secondCost` | with those two, x⁶b³ ≤ 4.6⁶·16C⁹T⁴, y⁶u·2500² ≤ 4.6⁶·4C⁹T⁸ ⇒ x + y ≤ 298 | §3 line 339 | yes (x⁶, y⁶ match the definitions) |
| `assemble` | a³ ≤ 2.3³·2.1·2500000, x+y ≤ 298, μ ≤ 17, μ ≤ 2M, Cμ ≤ 2M, JμM ≤ μM + Cμ, f ≤ 100, nμM ≤ (a+x+y+f+6Jμ)M + 18(C+1)μ ⇒ nμ ≤ 984 | §3 line 343–344 | yes |

No natural-number subtraction or division occurs (ℤ and ℝ only). The lemmas are arithmetic shells; the counting,
the cell argument, the kernel estimate and the selection are not in Lean.

## (g) `check.py` (read, not run)

It asserts the Γ products (k = 24, 80; S = 10^10, ⌊√(S²/p)⌋+1 upper bounds), the A_b and τ maxima, the §2–§4 scalar
inequalities, the sixth powers, and finite controls (windows at small b, rounding, grid, strips). The proof rests on
it for the two Γ products (my own computation above agrees, ratios 0.136 and 0.563). **Its line 52 asserts
`17+12*F(130**3, 2500000) < 1000`, i.e. the misprinted line 392 with b to a nonpositive power; the control cannot
detect the error.** Its finite controls use s ≥ 2 at b ≤ 13 and cannot reach §4 (T² > L needs b > 10^36).

## (i) Kill rules of issue 187

The rules: a numerical constant ≤ 10000 for every size and fibre of the claimed range, exactly two columns
included; base and length restrictions tracked; optimised inequalities checked in Lean or by exact rational
controls; "if a step fails report the precise remaining range and obstruction". **Not met:** at s = 2,
b > (1000/121)^40 the text gives no constant (§4 line 392), the exact control checks the wrong inequality, and the
remaining range is not reported. Met elsewhere (§1 includes exactly two columns; |Y| ≥ 2 side of the C4.28
boundaries: the claim covers all sizes, both boundaries included).

## Re-derived vs read

Re-derived: every step of §§1–4 and every constant above, and the local counts of C4.26 §2 / C4.21 §2 and the
refinement from C4.25 §3's argument. Read only: the Fourier details of M16 §1 / M17 §1 (through C4.23 §1's transfer,
which I checked for arc and denominator use), C4.25 §3's slope-separation proof (taken as checked in pr172).
Not done: tests (h) (referee B's), the compile.

## Rule notes

`A/FIRST.md` was written after one reading of the whole NOTES.md (statement and proof read in one file view), not
before the proof. Computation: one script on the M4 (in the assigned folder `contrib-check-pr188-a/`, nice 19, busy count 0
read first, about a second). On ivory only reading, writing and `gh issue view` (read only). Nothing left running.
