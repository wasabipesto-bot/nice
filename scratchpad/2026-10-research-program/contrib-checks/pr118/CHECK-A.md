# PR 118 (`contrib/lumen/cubic-cutoff/`): referee A

Read at the working copy of `~/projects/niceness-conjectures` (read-only, `b87ad27`), 2026-12-20, finished 05:26 UTC
by `date -u`. Working files are in `contrib-checks/pr118/A/`:
- `FIRST.md`, written before I read the proof;
- `margins.py` and `margins.out`: every margin, in exact Fractions with rigorous enclosures of ln 2 and π;
- `tests.py` and `tests.out`: float sanity tests of the lemmas on small instances;
- `AxCheck.lean`, plus `lean/lift.log` and `lean/ax.log`.

Everything ran on eventeo in `~/research/contrib-check-pr118-a/`: one process at a time, `nice -n 15`,
`ulimit -v 3000000`, each under a minute. `check.py` and `reproduce.sh` were read and not run.

## Verdict

**PROVED AS STATED.** I followed §§1–6 line by line. Every step is either proved in the text or cited exactly from
a statement that has already been checked: C10.3 §2 (2) and §4 (6), and the C10 lemmas, all used under their
hypotheses. Every numerical margin holds at k = 125 in exact arithmetic.

The binding inequality is (11), G^21.05 ≤ b with G = 5 + .64 ln b:
- At k = 125, G^21.05/b ∈ [0.741158533073, 0.741158533073].
- It fails, rigorously, at every k ≤ 124.
- **125 is exactly the cutoff of this argument.** It is also exact for any repair inside the argument's structure:
  with exponent 21 (the least the tail sum needs) and the sharper constant that the column bound actually proves,
  (11) holds at 124 but fails at 123. 124 is excluded anyway (4 | 124).
- Its extension to all k ≥ 125 is proved: the logarithmic derivative is < 21.05/k < ln 2 for k ≥ 31. I verified
  the inequality exactly for 125 ≤ k ≤ 400 as well.

Slips, none of which matters:
- §4, proof of (8): the boundary term of the summation by parts is w_{L−1}, not w_L. The same bound
  |w_x| ≤ 8|ρ|(2L + 2q) covers it.
- §3, lifting: the k = qj sum is at most τ(r)Λ²/(2|ν|). The text drops the 1/2.
- §3, initial block: the constant is 10 + 16·9 = 154. The text uses 256.
- §5 (10), case "cube only": the intercept is 9, not 10.

All of these are conservative.

## Recordable statement

For b = 2^k with k ≥ 125 and 4 ∤ k, take any residue class modulo b − 1 of the length interval (n with
ℓ_b(n²) + ℓ_b(n³) = b). At least 0.79/√b of the n in that class have exactly b/2 digits < b/2 among the ordinary
base-b digits of n² and n³ together. Summing over the classes gives the same bound on the original sieve.

This lowers conjecture 10's written cutoff from k = 353 (C10.3) to k = 125. It is a written proof only. `Lift.lean`
proves just the combinatorial bisection/lifting assembly of §3, with both analytic inputs as hypotheses. At
k = 125 the central-probability lower bound is 0.797787162785 against 0.79.

## Item (1): every inequality of §§2–6 used at k = 125

How to read the table:
- **k₀** is the least k such that the inequality holds for every k in [k₀, 400], computed exactly.
- **T-inequalities.** Each has the form c·b^e ≤ T^ε with ε > 0, so it is worst at T = T₀ = b^U, U = 2⁵⁰. I check
  it there in log₂. Its extension in k is linear with positive slope; in T it is monotone.
- **Notation.** U = 2⁵⁰, D = 2⁵⁴, Λ = b³, R = T^4.195, H = ⌊T^4.20⌋.

| § | Inequality (as used) | At k = 125 | k₀ | Extension to all k ≥ 125 |
|---|---|---|---|---|
| 6 | **(11) G^21.05 ≤ b**, G = 5 + .64 ln b | G ∈ [60.4517744448, 60.4517744448]; **G^21.05/b ∈ [0.741158533073, 0.741158533073]** | **125** (fails, certainly, at 118–124) | proved (derivative < 21.05/k < ln 2, k ≥ 31) |
| 6 | contributor's majorant (5 + .64·.694k)^421 < 2^20k | 20th root of the ratio 0.758967 | 125 | same argument |
| 6 | decay: exp(−b/(500U)) ≤ b^(−4U) ⟺ b ≥ 2000U² ln b | b/(2000U²·ln b) = 193.6 | **118** | b/ln b increasing (proved) |
| 6 | central: √(2b/(π(b+1)))(1 − 16D²/(b − 4D)) − 2b^(−3/2) > .79 | lower bound 0.797787162785 | **119** | each factor increasing in b |
| 6 | text's sufficient form 797(b−1)(b−32D²) − 2000b > 790b² | holds | 120 | monotone |
| 2 | (3b) 4.195/45 + 6·2⁴⁵/(kU) ≤ .095 (τ(n) ≤ T^.095 for n ≤ T^4.195) | 0.0947222 ≤ 0.095 (slack 2.8·10⁻⁴) | **106** | cost 0.1875/k decreasing |
| 2 | (3a) 8.41/45 + 6·2⁴⁵/(kU) ≤ .19 | 0.1883889 ≤ 0.19 | 61 | same |
| 2 | τ(n) ≤ 2^(6·2⁴⁵) n^(1/45): 45(j+1) ≤ 64·2^j | holds for j < 200 | — | doubling |
| 2 | (2a) 2²⁰b²⁰ ≤ T^.001 | 2520 ≤ 1.4·10¹⁴ (log₂) | 1 | linear |
| 2 | (2b) 1 + 3b ln b ≤ b³ (Λ ≥ 1 + log M³, M < b^b) | holds | 1 | — |
| 3 | L² ≤ 4T^8.40 ≤ T^8.41 | holds | 1 | — |
| 3 | initial: 154 ≤ 256; 256b³T^.19 < T^.195 | 383 < 7·10¹⁴ | 1 | — |
| 3 | H ≥ R (T^.005 ≥ 2); 27R/H < 1/2 (108 < T^.005) | holds | 1 | — |
| 3 | lift: 74 ≤ 100; 100Λ/H ≤ T⁻⁴/2 ⟸ 400b³ ≤ T^.2 | holds | 1 | — |
| 3 | lift: 32τ(r)Λ²T⁴ ≤ R ⟸ 32b⁶ ≤ T^.1 | holds | 1 | — |
| 4 | cube: 6b³R ≤ T^4.2, 64b⁴V ≤ T^4.2 | holds | 1 | — |
| 4 | d_h² ≤ (1 + 8Λ)/M + 2g/r ≤ 16Λg/r (uses r ≤ R ≤ M); ε coefficients 8 + 12 + 9 ≤ 32 | holds | — | constants |
| 4 | H′ ≥ 16/η ⟸ 512b^1.5T^2.095 ≤ T^6.3 | holds | 1 | — |
| 4 | ε ≤ η/32 ⟸ 2¹⁵b^2.5 ≤ T^.01 | holds | 1 | — |
| 4 | exponents .095 + 4 + 4.195/2 = 6.1925; .095 + 2 + 4.195 = 6.290 | exact | — | — |
| 4 | square u: 512b^4.5T^4.1925 ≤ T^4.2; radius 2¹⁹b^5.5T^6.29 ≤ T^6.30 | holds | 1 | — |
| 5 | (1 + ln b)/b ≤ .001; π/b ≤ .001 | holds | 14; 12 | decreasing |
| 5 | column: 2 + π/b + (1 + π/b)J ≤ G | 59.6882 ≤ 60.4518 | 6 | slope .6376 < .64, intercept 4.535 < 5 |
| 5 | free digit: 2 + π/b + (2 + π/b)J ≤ 2G | 117.376 ≤ 120.904 | 4 | slope 1.2739 < 1.28 |
| 5 | (10) slopes 3·4.2 + 6.3, 2·4.2 + 2·6.3 ≤ 21; 5·4.2 = 21; intercepts 4/k, 10/k ≤ 1 | exact | 10 | — |
| 6 | 1 − 2^(−1/421) > 1/1024 ⟺ 2·1023⁴²¹ > 1024⁴²¹ | holds | — | constant |
| 6 | tail 2²²b^(1−U/421) < b⁻² | holds | 1 | — |
| 6 | M ≥ b^((b−11)/5)/4 ≥ T₀^6.30 | holds | 55 | — |
| 6 | prefix 2⌈4.2U⌉ + 1 ≤ 10U + 1 < D; suffix ≤ 7U + 3 < D; w_j ≥ (2b−7)/5 > 2D | holds | 57 | linear |
| 6 | edge mass 10 + 21U ≤ 21.05U; 7U − D − 1 = −9U − 1 | exact | — | — |
| 6 | dyadic 2πb^(1−9U) ≤ b^(−3U) | holds | 1 | — |
| 6 | blocks ⌊(w − 2D)/(5U+1)⌋ ≥ b/(20U) | holds | 58 | slope 2/(25U+5) > 1/(20U) |
| 6 | ln(1/.96) ≥ .04 | 0.040799 (lower bound) | — | constant |
| 6 | 12D ≤ b (C10 Lemma 8.2: 2·2D ≤ (b − 4D)/2) | holds | 58 | — |

Which inequality binds:
- (11) is the only margin that is not astronomically loose. The next ones are:
  - the decay step, from k = 118;
  - the central probability, from k = 119 (k = 120 in the text's sufficient form);
  - the divisor exponent (3b), from k = 106.
- (11) fails at every k ≤ 124, so 125 is exact for this argument.
- With the sharper constant G* = 2 + π/b + (1 + π/b)·J_bound and exponent 21, the inequality first holds at
  k = 124 (excluded) and fails at 123. So nothing inside the argument reaches a lower admissible k.
- Every extension to larger k is proved: monotone or linear forms, plus the derivative argument for (11). None is
  only asserted.

## Items (2)–(6)

### (2) §3 as a proof

- **(4) Weyl–van der Corput.** I re-derived it:
  - |S|² ≤ L + 2Σ|S_h|, then |S|⁴ ≤ 2L² + 8LΣ|S_h|²;
  - |S_h|² ≤ L + 2Σ_k F_L(hkξ), since the second difference is linear in m with slope 6γ₃hk;
  - with |S| ≥ L/T this gives (4) with 2/L² + 8/L ≤ 10/L.

  Random cubic blocks give a maximum of lhs/rhs = 0.11.
- **Initial block.** The steps check out in turn:
  - Dirichlet with parameter ⌊L³/R⌋ gives |rξ − a| ≤ R/L³ ≤ 1/r.
  - In a run of ⌈r/2⌉ consecutive u, the separation is ≥ 1/r − (r/2)/r² = 1/(2r), and the j-th closest point lies
    at distance ≥ (j − 1)/(4r).
  - So the run sum is ≤ L + 2r(1 + log r) ≤ L + 2rΛ, using r ≤ M³, and there are ≤ 2L²/r + 1 runs.
  - The multiplicity is ≤ T^.19, using the maximal divisor bound only for n ≤ L² ≤ T^8.41, that is, on the short
    block.
  - If r > R, substituting gives T⁻⁴ ≤ 154ΛT^.19/R, which is false.
- **Lifting.** This is the step that keeps the same rational:
  - L²|ν| ≤ 27R/H < 1/2. For q = r/(h, r) ∤ k, ‖hkξ‖ ≥ s/q − 1/(2r) ≥ s/(2q). Each s occurs at most twice per period,
    because (h/g)a is a unit mod q. This gives (6). Tested: maximum ratio 0.33.
  - For k = qj, ‖hkξ‖ = h j|ν|/g exactly. Then Σ_h (h, r)/h ≤ τ(r)(1 + log L). Tested: maximum ratio 0.95.
  - So (4) gives L³|ν| ≤ 32τ(r)Λ²T⁴ ≤ R.

  The step never needs a divisor bound beyond τ(r) ≤ T^.095. It uses only the a-priori 27R to keep a/r the nearest
  numerator.

  Why the same rational survives: err(r) = ‖rξ‖ does not depend on the block. Each parent is at most 3 times its
  child, so the child's L³ err ≤ R becomes ≤ 27R at the parent, and the lift restores ≤ R. What is paid is
  τ(r)Λ² = T^.095·b⁶ per level, absorbed once into R. The levels do not accumulate, because the bound is restored
  at every level rather than multiplied.
- **Assembly.** I checked the Lean statement (below) against this use:
  - f(m) = e(P(m)), δ = 1/T;
  - the seed is the initial block, the step is the lifting;
  - H = ⌊T^4.2⌋ ≤ M.

  The err function with a non-coprime nearest numerator has value 1, which makes the step's hypothesis false
  (L³ > 27R), so it is harmless. Ties cannot occur, because err ≤ R/L³ ≪ 1/2.

### (3) §4

- **Cube row.** u = 6rc³, ‖uα₃‖ = ‖rξ‖ ≤ V/M³, and (1) gives the factor 64b⁴.
- **Square row.** The steps check out in turn:
  - d_h² ≤ 16Λg/r, from (6) at L = M (valid since M²|ν| ≤ R/M < 1/2) plus the multiples of q.
  - Good shifts carry weight ≥ M/(4T²) (needs M ≥ 4T²). There are ≤ τ(r) gcd classes, so (7) holds, and η ≤ 1
    follows from count ≤ H′.
- **Linear estimate (8).** Re-derived: f(x + 2q) = e(2qB)e(ρ(2x + 2q))f(x), the shift difference is ≤ 4q (using
  the quadratic formula beyond N), Abel summation gives ≤ 48M|ρ|Y, and |e(t) − 1| ≥ 4‖t‖. Tested on 3000 random and
  near-rational cases: maximum ratio 0.67.
- **Identity.** I expanded 4rjc³α₂ = c(2qB) − (ch + 2n₁)(2qA) by hand; it holds. ‖2qA‖ = ‖rjξ‖ ≤ jV/M³ ≤ V/(gM²).
  The bound ε = 32b(rT² + V)/(gM) uses c < b, 1/d_h ≤ 8T², q ≤ r/g and ch + 2n₁ < 9bM.
- **C10.3 §2 (2).** It is applied with β = 4rc³α₂ on the j ∈ [1, H′] with gj good, and its hypotheses (η ≤ 1,
  H′ ≥ 16/η, ε ≤ η/32) are met (table). The multiplier is t ≤ 8/η.

The bounds on u and on the radius are recomputed in the table. The linear term and the short ranges are handled
correctly:
- the linear term enters only through B;
- M < T^4.2 and T^4.2 ≤ M < T^6.3 are paid by the full masses in (10).

### (4) §5

- **Pairing.** a = s and b − 1 − s share s. Because 4 | b, the two sines are |sin(π(s + x)/2)| and
  |sin(π(s + 1 − x)/2)|, whose sum is exactly sin(πx/2) + cos(πx/2) = P_{a′}, with x = a′/b. Checked numerically to
  10⁻¹².
- **Weights and J.** 1 ≤ P_a ≤ 1 + π(s+1)/(2b) holds for both members of a pair. The four parts of the J bound are
  re-derived; the exact J is below the bound at b = 2³…2¹².
- **Column claims at small b.** Σ_a P_a g(a, a′) ≤ G·P_{a′} holds with a maximum ratio of 0.88 at b = 2³…2¹². The
  free-digit sum is ≤ 2G (maximum ratio 0.76). The envelope dominates both the true and the model factor at
  b = 64, 256, 1024 (maximum excess −1.4·10⁻⁵).
- **Chain.** Each factor at position i depends on the fractional digits i+1 and i+2 of α_j. The chain from the most
  significant digit, starting from P ≥ 1 and ending at the padded 0 (P₀ = 1), gives G^w. A string with a free
  following digit gives 2G^ℓ.
- **(9).** As in C10.3 §5, with W b^(1−i) ≥ 1, an enlarged prefix cell < 2b^(−p) ≤ b^(−2i), ≤ 2 centres, ≤ 2 cells
  each, giving 16G^(p+s) and then 32G^(5 + log_b Q + log_b W).
- **Tail exponent 21.** Both covered gives 2·5 + 8.4λ + 10.5λ = 10 + 18.9λ. Cube only gives 5 + 8.4λ + (4 + 12.6λ).
  M < T^4.2 gives 8 + 21λ. So 21 is the maximum of 18.9, 21 and 21, and it is attained in the two short ranges.

### (5) §6 and the uses of C10 and C10.3

- **Tail.** Each shell is ≤ 2^12·b·T^(−1/421), using G¹⁰ ≤ b and (2T)^(420/421). The total is < b⁻².
- **Large sums at T₀.** §4 applies (M ≥ T₀^6.3). u ≤ b^(5U), so dyadic u divides b^(5U). The interior phase error is
  b^(−9U−1). For non-dyadic u, every 5U + 1 consecutive indices contain one with ‖·‖ ≥ 1/(2b), so both factors are
  ≤ .96 there, giving b^(−4U). The edge-only form of (9) applies (p ≤ 10U + 1, s ≤ 7U + 3 < D). The total is
  2¹¹b^(−2U).
- **Count.** The count step is the same as in C10.3, with D = 2⁵⁴.
- **Reused unchanged.** From C10: §0, Lemmas 1.1–1.2 (b ≥ 64), §2, Lemmas 3.2–3.3 and 8.1–8.2 (12D ≤ b). From
  C10.3: §1 (with D = 16U), §2 (2) spacing, §4 (6) envelope, and the §5 prefix/suffix argument with new Q and W.
- **Replaced.** C10.3 §2 (3) and §3 are replaced by §§2–4 here and (8). C10.3 (7) is replaced by the weighted column
  bound. C10.3 (8) G⁴⁵ ≤ b is replaced by (11), and T₀ = b¹²⁸ by b^(2⁵⁰).
- **Checks of the reused statements.** Each was checked against its statement in pr114 and is used here with the
  same hypotheses.

### (6) `Lift.lean`

- **Scan.** No hits for any token in the brief's list. The only command is the file's own `#print axioms lift`.
- **Statement.** `Lumen.Cubic.lift`, printed by my `AxCheck.lean`, says the following. Let f : ℕ → ℂ, δ ∈ ℝ, and
  1 ≤ H ≤ M. Let err ≥ 0 and suppose block [0, M) is large. Suppose further:
  - (seed) every large block of length in [H, 2H) inside [0, M) has some r ∈ [1, R] with L³err r ≤ R;
  - (step) on every large block of length ≥ H inside [0, M), every r ∈ [1, R] with L³err r ≤ 27R has L³err r ≤ R.

  Then some r ∈ [1, R] has M³err r ≤ R.
- **Match with §3.** This is exactly §3's assembly, with seed = initial block and step = lifting. It proves no
  analytic content.
- **Compile.** On eventeo: Lean v4.36.0, Mathlib `fc4f59e` (the contribution's pin), unmodified file, systemd scope
  with MemoryMax 7500M, under `flock`. Results:
  - `lake env lean -o build/Lift.olean src/Lift.lean`: exit 0, 6 s, no warnings.
  - `AxCheck.lean`: exit 0.
  - Axioms: `[propext, Classical.choice, Quot.sound]`.

  An earlier invocation exited with 127 before Lean started (`/usr/bin/time` is absent on eventeo). Lean did not
  run, so I do not count it as an attempt.

## Not checked

- The statement at small k. The theorem claims nothing there; that is referee B's test.
- C10's own lemmas. I relied on the earlier checks (pr114) and verified only that their hypotheses hold here.
- Wallis' product.

## Rule notes

- Nothing was written under /tmp or /dev/shm.
- All computation and both Lean runs were on eventeo.
- Nothing of mine is left running on ivory or eventeo (checked with `ps` on both at 05:25 UTC).
- The ivory `ps` listing incidentally showed another referee's M4 command line. I did not read any B files.
