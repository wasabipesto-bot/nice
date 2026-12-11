# Audit X6 of `digitsum-exact` (independent rebuild and statement audit)

Auditor: a fresh agent that did not write the package. Brief: `LEANC/BRIEF-AUDIT.md` with the director's
adaptations for X6. Times by `date -u`: started 20:28 UTC, build 20:31:13–20:37:29 UTC, report 20:50 UTC
(2026-12-11). Artifacts: `LEANC/digitsum-exact/audit/` (`build.log`, `cache-get.log`, `check.out`, `Audit.lean`,
`audit.out`, `numbers.py` + `numbers_out.txt`, `nonvacuity.py` + `nonvacuity_out.txt`).

## Verdict on the definition of done (`LEANC/README.md`)

| item | verdict |
|---|---|
| 1. Lake package with the main statements, stated as in the written proof, on the pinned versions | **met** |
| 2. clean build; no `sorry`/`admit`/`axiom`/`native_decide`/`unsafe`/`implemented_by`/`extern`; standard axioms | **met** |
| 3. independent rebuild from the mirror and statement audit | **met** (this report) |
| 4. README: build, outline, constants, differences and why | **met** (accurate; two small omissions listed in §6) |

No statement of Theorem B, Theorem C, the Remark, Lemma 8.1 or §11 was found weaker than the written text, and
none is vacuous. Every difference is one of form, or makes the Lean statement stronger.

## 1. Rebuild (Part 1)

- Checkout: on eventeo, new root `~/research/leanc/audit-x6/` with `digitsum-exact/`, `digitsum-crude/` (without
  `audit/`, `AUDIT.md`) and `weyl-top/` (without `audit/`, `AUDIT.md`), rsync'd from the ivory mirrors. Disk before:
  32 GB free on `/`.
- `lake exe cache get`: exit 0, "No files to download / Decompressed 9116 already-cached file(s)" (`cache-get.log`).
- `taskset -c 0-2 nice -n 10 lake build` (three cores; `lake build` has no `-j` option in this version):
  **exit 0**, 18 322 jobs, 6 min 16 s. **No Mathlib file was compiled** (every built module is `WeylTop.*`,
  `DigitSumCore.*` or `DigitSumExact.*`; 35 of them). **No warning mentions `sorry`**; the only warnings (4) are
  "imports `Mathlib` … consider adding `module`" on `WeylTop/Basic.lean` and `WeylTop/Expo.lean`. Last lines:

```
✔ [18306/18322] Built DigitSumExact.Eadd (21s)
✔ [18308/18322] Built DigitSumExact.Edge (58s)
✔ [18310/18322] Built DigitSumExact.Range (62s)
✔ [18312/18322] Built DigitSumExact.TheoremB (26s)
✔ [18314/18322] Built DigitSumExact.TheoremC (34s)
✔ [18316/18322] Built DigitSumExact.Numbers (15s)
✔ [18318/18322] Built DigitSumExact.Headline (28s)
✔ [18320/18322] Built DigitSumExact (4.6s)
Build completed successfully (18322 jobs).
EXIT 0
```

- **Forbidden constructs** (my own grep over all 17 `.lean` files of the package: 14 modules, the root, `Check.lean`,
  `Sanity.lean`; 4,166 lines, comments included): no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`,
  `implemented_by`, `extern`, `opaque`, `partial`, `instance`, `notation`, `macro`, `syntax`, `elab`, `attribute`,
  `@[…]`, `local`, `variable`-shadowing of a statement's name. (`axiom` occurs only in `#print axioms` lines of
  `Check.lean`.) `set_option`s:
  - `linter.unusedVariables false` — 14 files, one per module: silences a linter, no effect on checking.
  - `exponentiation.threshold 3000` — `Numbers.lean:367` (`Wlow_d3_ten`) and `:382` (`least_powers`), each scoped with
    `in`: raises the exponent above which the elaborator refuses to evaluate a literal power `x ^ n` (default 256),
    so that `10 ^ 411`, `2 ^ 1366` may be normalised. It makes the elaborator do more work, never accepts less; the
    kernel still checks the proof. Harmless.
  - No `autoImplicit`, `maxHeartbeats`, `maxRecDepth`.
- **Axioms.** The package's `Check.lean` (31 statements): every line `[propext, Classical.choice, Quot.sound]`
  (`check.out`). My `Audit.lean` adds `theoremC'`, `x0_spec`, `height_spec`: **34 statements, all exactly the three
  standard axioms**; no other axiom appears.

## 2. The two headline statements

As compiled (`audit.out`, with `pp.parens`):

**`digit_sum_local_limit`**: for d ≥ 2, b ∈ ℕ with B₀(d) ≤ b (real comparison), P ∈ ℤ[X] with `natDegree P = d`,
leading coefficient > 0 and P(n) ≥ 0 for all n ∈ ℕ, and real C ≥ 0:
∀ε > 0 ∃m₀ ∀m ≥ m₀, with w := #digits_b(P(m)), ∀s ∈ ℤ with |s − w(b−1)/2| ≤ C·b·√w:
|#{n < m : s_b(P(n)) = s} − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s).

**`digit_sum_local_limit_gaussian`**: the same with U_w(s) replaced by G_w(s) := e^{−(s−c_w)²/(2σ_w²)}/√(2πσ_w²),
c_w = w(b−1)/2, σ_w² = w(b²−1)/12 (`-x ^ 2` is `-(x ^ 2)`, confirmed with `pp.parens`).

Readings checked against the definitions:
- `B0 d` is real, `max(exp(x0 (gE d)), 2^(2a+c+4), exp 40)`; `hb` compares it with the cast of b. `x0 g` is
  `sInf {x | 3g−4 < x ∧ 0 ≤ x − 3g·ln(x+4)}`, which for g ≥ 10 is [x₀, ∞) with inf x₀ (`x0_spec` proves it is the
  unique zero on (3g−4, ∞)). By `threshold_d*`, B₀(d) = e^{x₀(g_d)}.
- w is `(Nat.digits b (P(m)).toNat).length`; P(m) ≥ 0 by `hpos`, so `toNat` is the identity, and the length is the
  number of base-b digits for P(m) > 0 (0 at P(m) = 0, which large m excludes). s_b is `(Nat.digits b ·).sum`
  (`(Nat.digits 10 123).sum = 6` checked).
- `U b w s` = #{f : Fin w → Fin b, Σf = s}/b^w, 0 outside {0, …, w(b−1)} (checked: `U 10 2 3 = 4/100`,
  `U 10 2 19 = 0`). `RP b P s` counts x ∈ {0, …, b−2} with P(x) ≡ s mod b−1 (checked: b = 4, P = X²: R(0), R(1),
  R(2) = 1, 2, 0).
- C is fixed before m₀ (m₀ depends on d, b, P, C, ε); the count is over `range m` = {0, …, m−1} only.

What a reader could misread:
- **C = 0 may make the window empty**: when w(b−1) is odd, no integer s has |s − c_w| ≤ 0, and the statement is then
  vacuous for that m. Proved in `Audit.lean` for b = 2^1366, w = 6·10¹⁰ + 1. For C > 0 the window has width
  2Cb√w ≥ b − 1 once w ≥ 1/(4C²), so it contains a full residue system mod b−1, hence some s with R_P(s) ≥ 1.
  The README says "with C = 0 it allows only s = c_w (when c_w is an integer)", which is accurate.
- Not uniform in C (Theorem C and `theoremC_tendsto` are), not for {1, …, m}, main term with R_P(s) instead of
  (b−1)ν_m(s): all by design (director's decision 7, compiled statements identical to it).
- When R_P(s) = 0 the statement says the count is 0 (true and elementary: s_b(N) ≡ N mod b−1).

**Verdict: both are true, non-trivial local limit theorems in a fixed base.** Nothing is silently vacuous: for
C > 0 and large m the window lies inside {0, …, w(b−1)} (Cb√w ≤ w(b−1)/2 once √w ≥ 2Cb/(b−1)), so U_w(s) > 0 and
G_w(s) > 0 there; the window contains s with R_P(s) ≥ 1; the right side is then a positive multiple of ε. The
hypotheses are satisfiable (P = X³, b = 2^1366: `audit_B0`, `audit_hyp_common`). The window is the CLT scale
(|s − c_w| ≤ C·√12·σ_w·b/√(b²−1)).

## 3. Theorem C against §0.4, and the Remark

`theoremC` (compiled), clause by clause against the written §0.4:

| written | Lean | verdict |
|---|---|---|
| d ≥ 2, b ≥ B₀(d) integer | `hd`, `b : ℕ`, `hb : B0 d ≤ ↑b` | equivalent |
| P ∈ ℤ[X] degree d, ℓ ≥ 1 | `natDegree P = d`, `0 < leadingCoeff` | equivalent (ℓ ∈ ℤ) |
| P(n) ≥ 0 for integers n ≥ 0 | `∀ n : ℕ, 0 ≤ P.eval n` | equivalent |
| a′ ≥ 0 integer, ℓ ≤ b^{a′}, a′ ≤ log₂ b | `a' : ℕ`, `ha'` (in ℤ), `(a' : ℝ) ≤ logb 2 b` | equivalent |
| H = max(1, \|γ₀\|, …, \|γ_{d−1}\|), m ≥ (dH)² integer | `height P = max 1 (sup_{i<natDegree} \|coeff i\|)`, `(d·height P)² ≤ m`, m ∈ ℕ | equivalent (height checked: X³ ↦ 1, X² − 3X + 2 ↦ 3) |
| w = number of base-b digits of P(m) | `w = (digits b (P m).toNat).length` | equivalent |
| A = max(1, log_b w) | `hA : A = max 1 (logb b w)` | equivalent |
| D = D(A), W_low(1), D(1), κ₀ = 1 | `params d b a' 1 A`, `params d b a' 1 1` | equivalent |
| 0 ≤ C ≤ 0.33√(ln w) | `hC0`, `hC` | equivalent |
| s integer, \|s − w(b−1)/2\| ≤ Cb√w | `s : ℤ`, `\|↑s − cen b w\| ≤ C·b·√w`, `cen b w = w(b−1)/2` | equivalent |
| (α) w ≥ b or (β) W_low(1) ≤ w < b ∧ (C+1)D(1)/√w ≤ 10⁻³ | `hcase` | equivalent |
| intervals {0..m−1} and {1..m}, ν over the same set | `m₁ : ℕ`, `m₁ ≤ 1`, count over `Ico m₁ (m₁+m)`, `nu b P m₁ m` | equivalent (both in one statement) |
| count = 0 if R_P(s) = 0 | `RP = 0 → count = 0` | equivalent |
| otherwise count = m(b−1)ν_m U_w (1+ϑ), \|ϑ\| ≤ 25(C+1)D/√w + 0.43w^{−1/3} + 1.48b^{−1/2}w^{−0.0465} | `RP ≠ 0 → ∃ϑ, …` with exactly these three terms | equivalent |
| (b−1)ν_m(s) = R_P(s)(1+η), \|η\| ≤ (b−1)/m (in the "otherwise" case) | `∃η` for **every** s | Lean **stronger** (at R_P(s) = 0 it also asserts ν_m(s) = 0, which is true) |
| ϑ, η → 0 uniformly in C | `theoremC_tendsto` (§7 below) | see §7 |

Since ϑ is existential: when R_P(s) ≥ 1 the main term is positive (Theorem B (iii)'s lower bound 1.36b^{−1}w^{−1.1535}),
so ϑ is unique; the existential says exactly what the written equation says.

`theoremC_large` against the Remark: no `a' ≤ log₂ b`; (α) replaced by `max b (2 ^ a') ≤ w`; (β) unchanged and
without a condition on a′. **Equivalent.** The "in particular" instance a′ := ⌈log_b ℓ⌉ is not stated separately
(it is a direct instance; the headline uses a′ := ℓ.toNat instead).

`theoremC'` (any H ≥ 1 bounding |γ_i|, i < d) is stronger than Theorem C (H = height is an instance).

## 4. Theorem B against §0.3, and `params` symbol by symbol

`HypB d b a' κ₀ w M A P m₁` = `2 ≤ d`, `B0 d ≤ b`, `PolyData` (natDegree = d, 0 < ℓ ≤ b^{a′}, 0 ≤ P(m₁+t) < b^w for
t < M, `b^w ≤ 2ℓM^d b^{κ₀}`), `1 ≤ κ₀ ≤ gE d`, `1 ≤ A`, `W_low ≤ w ∧ w ≤ b^A` (rpow).

| written | Lean | verdict |
|---|---|---|
| M ≥ 1 consecutive integers from m₁ | `m₁ : ℤ`, `M : ℕ`; M ≥ 1 forced by `size` (M = 0 gives b^w ≤ 0) | equivalent |
| w ≥ 1, 0 ≤ P(n) < b^w on I | `range`; w ≥ 1 forced by W_low ≥ 2 | equivalent |
| (S) 2ℓM^d ≥ b^{w−κ₀} | `b^w ≤ 2ℓM^d·b^{κ₀}` | equivalent (multiply by b^{κ₀}; when w < κ₀ both hold for M ≥ 1) |
| s_P(n) = Σ_{i<w} digit_i(P(n)), Pr over I | `sP b w P m₁ t = dsum b w (P(m₁+t)).toNat`, `prob M` | equivalent (`dsum 10 3 123 = 6`, `dsum 10 2 123 = 5` checked) |
| (i) e^{−ν₋} > ε_U e^u ⟹ \|Pr − (b−1)νU_w\| ≤ ε(b,w,s)(b−1)νU_w + 2b^{−1.2A−3/2} | `theoremB_i` | equivalent |
| (ii) window, 0 ≤ C ≤ 0.33√ln w, λ ≤ 10⁻³ ⟹ hypothesis of (i) and ε ≤ 25λ + 0.43w^{−1/3} | `theoremB_ii` | equivalent |
| (iii) bracket, η_I = (b−1)/M < 2b^{1−(w−κ₀−a′)/d} (no window) | `theoremB_bracket` (only `HypB`) | equivalent |
| (iii) under (ii): R_P = 0 ⟹ Pr = 0 = ν_I | first conjunct | equivalent |
| otherwise (b−1)νU_w ≥ 1.36b^{−1}w^{−1.1535}, Pr = (b−1)νU_w(1+ϑ), \|ϑ\| ≤ 25λ + 0.43w^{−1/3} + 1.48b^{−1.2A−1/2}w^{1.1535} | second conjunct | equivalent |
| 1.48b^{−1.2A−1/2}w^{1.1535} ≤ 1.48b^{−1/2} | third conjunct | equivalent |

Precedence checked with `pp.parens`: `b ^ ((-1.2) * A - 3/2)`, `(-1.2)*A − 1/2`, `w ^ (-(1/3))`, `(b)⁻¹`.

**`params` against the written §0.3** (I read §0.3 myself; the director's list agrees with it symbol by symbol):

| written | Lean (`#print params`) | |
|---|---|---|
| m₀ = ⌈1.8A + (2a′+κ₀)/(2g)⌉ + 4 | `⌈1.8*A + (2*↑a' + ↑κ₀)/(2*↑g)⌉₊ + 4` | same (argument > 0 for A ≥ 1, so ⌈⌉₊ = ⌈⌉) |
| K₁ = e·m₀ + a′ + 1 | `expE d * m₀ + a' + 1` | same |
| K₂ = f·m₀ + κ₀ + 1 | `expF d * m₀ + κ₀ + 1` | same |
| τ₁ = (2a′+κ₀+2)/(3g) | `(2*↑a' + ↑κ₀ + 2)/(3*↑g)` | same |
| Y = m₀/3 + 1.2A + 2 + τ₁ | `↑m₀/3 + 1.2*A + 2 + τ₁` (real division; `Sanity.lean` `rfl`) | same |
| c_ρ = 17Y | `17 * Y` | same |
| D = ⌈λ_bK₁⌉ + K₂ + a′ + ⌈2.2A + m₀/3⌉ + 4 | `⌈lam b * ↑K₁⌉₊ + K₂ + a' + ⌈2.2*A + ↑m₀/3⌉₊ + 4` | same |
| W_low = 2D + (K₁+2)⌈c_ρL⌉, L = log₂ b | `2*D + (K₁+2) * ⌈cρ * logb 2 b⌉₊` | same |
| B₀(d) = max(e^{x₀(g)}, 2^{2a+c+4}, e^{40}) | `max (exp (x0 (gE d))) (max (2^(2*expA d + expC d + 4)) (exp 40))` | same |
| ε_U*(N) = 0.2001/N + (1+0.7237√N)e^{−0.4111N} + 0.7237√N·2^{1−N}/(N−1) | same, `2 ^ (1 − (N:ℤ))` zpow, real N − 1 | same (unfolded at N = 4 in `Audit.lean`) |
| λ_b = max_{p\|b} ln b/(v_p(b) ln p) | `primeFactors.sup' (log b / (factorization b p * log p))` (1 if b ≤ 1) | same (λ_8 = 1, λ_10 = log₂ 10, λ_6 = log₂ 6 checked) |
| N = w − 2D, X = D(b−1), y₀, u, ν₊, ν₋, ε(b,w,s) | `uB`, `nuP`, `nuM`, `epsB` with `sig2 b (w − 2D)` (ℕ subtraction, honest since 2D ≤ W_low ≤ w) | same |
| c_N, σ_N² | `cen b N = N(b−1)/2`, `sig2 b N = N(b²−1)/12` | same (`cen 10 3 = 27/2`, `sig2 10 3 = 99/4`) |

**No discrepancy** between the written §0.3, the director's list and the Lean code. Toy checks in Lean:
`params 2 2 0 1 1`: D = 60, W_low = 120 + 15·91; at A = 2.25 the m₀ ceiling moves to 9.

## 5. Lemma 8.1

`U_gaussian`: for b ≥ 64, N ≥ 4, every x ∈ ℤ, |√σ_N²·√(2π)·U_N(x) − e^{−(x−c_N)²/(2σ_N²)}| ≤ ε_U*(N): **equivalent** to
Lemma 8.1. `epsU_le`: ε_U*(N) ≤ 0.21/N for N ≥ 64: **equivalent**. `theoremC_gaussian` (the paragraph after
Theorem C): for b ≥ B₀(d), w ≥ 64, 0 ≤ C ≤ 0.33√ln w and s in the window, U_w(s) = e^{…}/(σ_w√(2π))·(1 + r′),
|r′| ≤ 0.21w^{−0.3465999}: **stronger** than "in the window of Theorem C" (it needs only b, w ≥ 64, C, s, which every
instance of Theorem C supplies: w ≥ b in (α), w ≥ W_low(1) ≥ 64 in (β)). The intermediate claim
e^{−(s−c_w)²/(2σ_w²)} ≥ w^{−0.6534001} is proved inside, not stated.

## 6. §11 against Lean and an independent recomputation

`numbers.py` (Python, standard library, `Fraction` and 80-digit `Decimal`; output `numbers_out.txt`):

| item | written §11 | Lean | recomputed | agree |
|---|---|---|---|---|
| (a,e,c,f), g, 2a+c+4, d ≤ 6 | table §0.2 | `exponent_table` (g, 2a+c+4) | from the recursion of §0.2 | yes |
| x₀(g₂) | 151.3753…, ≤ 151.38 | 151.37 < x₀ ≤ 151.38 | 151.375305476691 | yes |
| x₀(g₃) | 946.2243…, ≤ 946.23 | (946.22, 946.23] | 946.224338085658 | yes |
| x₀(g₄) | 5650.7209…, ≤ 5650.73 | (5650.72, 5650.73] | 5650.720906148401 | yes |
| x₀(g₅) | 32060.2894…, ≤ 32060.29 | (32060.28, 32060.29] | 32060.289476598116 | yes |
| x₀(g₆) | 173188.4765…, ≤ 173188.48 | (173188.47, 173188.48] | 173188.476572514124 | yes |
| B₀(d) = e^{x₀} (x₀ > 40, e^{x₀} > 2^{2a+c+4}) | yes, d = 2…6 | `B0 d = exp (x0 (gE d))` | x₀ > (2a+c+4) ln 2 in each case | yes |
| φ_g(x̄) > 0 > φ_g(x̄ − 0.01) | stated | implied by the brackets | true d = 2…6 | yes |
| prime-power table d = 2: m₀, K₁, K₂, D, c_ρ, 10⁶D² | 6, 13, 38, 60, 90.1, 3.6·10⁹ | same, exact | same | yes |
| d = 3 | 6, 61, 158, 228, 88.4 + 17/46, 5.1984·10¹⁰ | same | same | yes |
| d = 4 | 6, 253, 806, 1068, 88.4779…, 1.140624·10¹² | same, c_ρ = 88.4 + 17/218 exactly (= 88.47798…) | same | yes |
| D(1) = 167 + ⌈61λ_b⌉ (d = 3) | stated | `D_d3`, all b | 167 | yes |
| λ_{10^j} = log₂ 10, D = 370, 10⁶D² = 1.369·10¹¹ | stated | `lam_pow_ten`, `D_d3_pow_ten` | 61 log₂ 10 = 202.6376…, D = 370 | yes |
| λ_b = L for b ≡ 2 mod 4 | stated | `lam_two_mod_four` | (by hand: p = 2 term is L, others smaller) | yes |
| W_low(1) at 2^1366 | 7,639,836 | `Wlow_d3_two` | 7,639,836 | yes |
| W_low(1) at 10^411 | 7,636,277 | `Wlow_d3_ten` | 7,636,277 | yes |
| least powers | 2^1366, 10^411 (≥ e^{946.23}) | `least_powers` | 1365 ln 2 = 946.1459 < 946.23 ≤ 946.8390; 410 ln 10 = 944.0599 < 946.23 ≤ 946.3625; also with the true x₀ | yes |
| formal W_low at L = 946.23/ln 2 | 7,634,922 | not stated | 7,634,922 | (no Lean counterpart; the text says it is not an instance) |
| (β) needs w ≥ 10⁶D²(C+1)² | stated | `beta_cond_iff` | — | yes |
| D(A) ≤ 67.6A + 190.1 (d = 3, prime power) | stated | `D_d3_le` (all A ≥ 1) | min slack 0.136 (at m₀ jump points), 0.244 on a 1/500 grid, A ∈ [1, 101] | yes |
| the two error bounds for cubes | 5700(C+1)/√w (β); 25(C+1)(67.6 log_b w + 190.1)/√w (α) | `theoremC_d3` (ℓ ≤ 1, prime power) | 25·228 = 5700 | yes |

## 7. `theoremC_tendsto` and the gap it leaves

It says: for d ≥ 2, any b ≥ 2, P of degree d with ℓ > 0, any a′: ∀ε > 0 ∃m₀ ∀m ≥ m₀ (w = digit length of P(m)):
b ≤ w, (b−1)/m ≤ ε, and for every C ∈ [0, 0.33√ln w] the bound on |ϑ| of `theoremC` (with A = max(1, log_b w)) is
≤ ε. It does not mention ϑ, η, the count, or the other hypotheses of Theorem C. Combined with `theoremC` it gives
the written sentence exactly: for fixed b ≥ B₀(d) and P with a′ ≤ log₂ b, take m ≥ max(m₀, (d·H)²); case (α) holds
(b ≤ w), and |ϑ|, |η| ≤ ε uniformly in C. (For a′ > log₂ b one uses `theoremC_large`, which needs w ≥ 2^{a′}; the
tendsto statement does not provide that, but w → ∞ does, and `headline_core` forces it by evaluating the bound at
C = 0.) Its hypotheses are weaker than the sentence needs, so as a statement it is **stronger**. **The headline
statements close the gap** for fixed C: they state the conclusion itself (no existential ϑ) for all large m.
The uniformity in C up to 0.33√ln w is only in the pair `theoremC` + `theoremC_tendsto`.

## 8. Non-vacuity (Lean and Python)

In `Audit.lean` (compiled, no `sorry`, `EXIT 0`):
- `audit_B0`: B₀(3) ≤ 2^1366 (from `threshold_d3`, `least_powers`).
- `audit_w`: the digit length of P(b^k) = b^{3k} for P = X³, b = 2^1366 is 3k + 1 (`Nat.length_digits`).
- `audit_hypB`: `HypB 3 (2^1366) 0 1 (3k+1) ((2^1366)^k) 1 (X^3) 0` for every k with 7,639,836 ≤ 3k + 1 ≤ 2^1366;
  instantiated at k = 2·10¹⁰.
- `audit_theoremC_inst` + two examples: **every hypothesis of `theoremC` discharged** for P = X³, b = 2^1366, a′ = 0,
  m = b^k, m₁ = 0, C = 0.07, s = ⌊c_w⌋: case (β) at k = 2·10¹⁰ (w = 6·10¹⁰ + 1, W_low(1) ≤ w < b,
  (C+1)·228/√w ≤ 10⁻³) and case (α) at k = 2^1366 (w = 3·2^1366 + 1 ≥ b).
- `audit_theta_beta`: in that (β) instance the bound on |ϑ| is < 1 (crude Lean bound ≤ 0.77).

`nonvacuity.py`: the (β) bound is 0.0250 (C = 0.07, w = 6·10¹⁰+1), 0.0154 (C = 1.7, w = 10¹²); in the (α) instance
2.5·10⁻¹³⁸ at the largest allowed C. The least w for (β) at C = 0 is 5.1984·10¹⁰.

## 9. README and NOTES (read after the above)

The README's account is **accurate**: the headline statements and their conventions (B0 real; w via `Nat.digits`
of `toNat`; U zero outside the support; C fixed before m₀; `range m`; C = 0 window), the Theorem B/C texts (both the
quoted written statements and the Lean code match the compiled statements), the departures D1–D4, D7–D9, the
cruder intermediate constants, the forms (bundled `HypB`, (S) multiplied out, η clause for every s), the §11 table,
and "What is NOT in Lean". The NOTES' clause-by-clause table agrees with mine; the compiled headline statements
are identical to the director's decision 7.

Small omissions, none affecting a claim:
1. The README does not say that `theoremC_gaussian` is stronger than the sentence (it needs no hypothesis of
   Theorem C beyond b, w ≥ 64, C, s) — the NOTES say it.
2. Among the §11 items not in Lean the README lists only the "≈" approximations; also not stated: the formal value
   W_low = 7,634,922 at L = 946.23/ln 2 (§11 itself says it is no instance), x₀ beyond two decimals
   ("151.3753…"), the decimal values ln 2^1365 = 946.15 etc. (only the inequalities are proved), the intermediate
   steps m₀ ≤ 1.8A + 1/92 + 5 and K₁ + K₂ = 36m₀ + 3 of §11, the strictness "e^{x₀} > 2^{2a+c+4}" (Lean gives
   B₀ = e^{x₀}, i.e. ≥), and the in-window bound e^{−(s−c_w)²/(2σ_w²)} ≥ w^{−0.6534001} as a statement.

**Written statements of §0.3, §0.4, §11 with no Lean counterpart:** the "≈ 2^{…}" approximations; the formal
W_low 7,634,922; x₀ to more than two decimals; the decimal logarithms of §11; the "in particular a′ := ⌈log_b ℓ⌉"
sentence of the Remark (a direct instance); the side facts of Lemma 7.4 (b) (outside §0.3/§0.4/§11). Everything
else in §0.3, §0.4 (incl. the Remark and the Gaussian paragraph) and §11 has a Lean statement.

## 10. What I could not check

- The proofs themselves beyond the kernel's acceptance (that is the build's job); I read statements and
  definitions, not proof scripts.
- Package A and `DigitSumCore` were audited before (A4, C9) and are taken as audited; I read only the core
  definitions the statements use (`PolyData`, `RP`, `nu`, `U`, `dsum`, `digit`, `prob`, `sP`, `pval`, `gE`).
- I did not compile `Sanity.lean` separately (its content is two `rfl` cast checks and two numeric facts that
  `Audit.lean` covers).
