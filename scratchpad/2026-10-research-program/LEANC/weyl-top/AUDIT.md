# AUDIT of `weyl-top` (Lake package `WeylTop`): milestone A4

Independent auditor (did not write the package), 2026-12-11 16:34–16:50 UTC (`date -u`). Brief:
`LEANC/BRIEF-AUDIT.md`. Written statement: `DAN12/C10U/PROOF.md` §0.1, §0.2, §1, Lemma 1.5. The package's
README.md and NOTES.md were read only after the reading below was written down; they agree with it.

## Verdict on the definition of done (`LEANC/README.md`)

| item | verdict |
|---|---|
| 1. package with the main statements, stated as written, pinned versions | **met** |
| 2. clean build, no forbidden constructs, axioms standard | **met** |
| 3. independent rebuild + statement audit | **met** (this file) |
| 4. README: build, outline, constants, differences | **met** |

## Part 1: rebuild

- Checkout: rsync of the mirror `LEANC/weyl-top/` to eventeo `~/research/leanc/audit-weyl-top/` (the
  formaliser's directory was not touched). Toolchain `leanprover/lean4:v4.36.0`, Mathlib `rev = "v4.36.0"`.
- `lake exe cache get`: first attempt exit 1 (transient: `Cli: failed to fetch the package revision 50810f7…
  from https://github.com/leanprover/lean4-cli`); retry exit 0, "Decompressed 9116 already-cached file(s)
  … Completed successfully". No Mathlib file was compiled (0 `Mathlib.` lines in the build log).
- `nice -n 10 lake build` (default jobs), 16:41:52–16:43:25 UTC: **exit 0**. Last lines:

```
⚠ [18252/18262] Built WeylTop.Expo (14s)
warning: WeylTop/Expo.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
⚠ [18253/18262] Ran WeylTop.Expo:irArts
✔ [18254/18262] Built WeylTop.VanDerCorput (6.3s)
✔ [18256/18262] Built WeylTop.Vinogradov (19s)
✔ [18258/18262] Built WeylTop.Main (22s)
✔ [18260/18262] Built WeylTop (4.6s)
Build completed successfully (18262 jobs).
```

  The only warnings are the "module system" import notice (Basic, Expo); none mentions `sorry`.
- Keyword search over every package `.lean` file (`WeylTop.lean`, `Check.lean`, `WeylTop/*.lean`) for
  `sorry admit axiom native_decide unsafe implemented_by extern opaque partial instance notation macro syntax
  elab set_option local autoImplicit maxRecDepth maxHeartbeats attribute @[`: the only hits are
  `Check.lean:2–7` (the word "axioms" in a comment and five `#print axioms` commands): harmless. No
  `set_option` of any kind, no `@[simp]`, no instance, no notation, no local redefinition. `decide` (kernel
  evaluation, not `native_decide`) is used for the table.
- `Audit.lean` (in the checkout only) — `#print axioms` output:

```
'WeylTop.top_coefficient_inverse' depends on axioms: [propext, Classical.choice, Quot.sound]
'WeylTop.expE_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'WeylTop.expF_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'WeylTop.expo_table' depends on axioms: [propext, Classical.choice, Quot.sound]
'WeylTop.expo_props' depends on axioms: [propext, Classical.choice, Quot.sound]
```

  The `#check` with `pp.parens true` printed:

```
top_coefficient_inverse : ∀ (d : ℕ), 1 ≤ d → ∀ (γ : ℕ → ℝ) (M : ℕ), 1 ≤ M → ∀ (δ : ℝ), 0 < δ → δ ≤ 1 →
  (δ * ↑M) ≤ ‖∑ m ∈ Finset.range M, Complex.exp (((2 * ↑Real.pi) * Complex.I) * ↑(∑ i ∈ Finset.range (d + 1), (γ i) * (↑m ^ i)))‖ →
  ∃ Q, (1 ≤ Q) ∧ (↑Q ≤ (2 ^ expA d) * (δ⁻¹ ^ expE d)) ∧
       (distInt (↑Q * γ d) ≤ ((2 ^ expC d) * (δ⁻¹ ^ expF d)) * ((↑M)⁻¹ ^ d))
expE_closed : ∀ d, 1 ≤ d → 3 * expE d = 2 * (4 ^ (d - 1) - 1)
expF_closed : ∀ d, 2 ≤ d → expF d = (d - 1) * expE d + 2 * d
expo_table  : expo 1 = (0,0,0,1) ∧ expo 2 = (6,2,16,6) ∧ expo 3 = (31,10,74,26) ∧ expo 4 = (129,42,403,134)
              ∧ expo 5 = (518,170,2087,690) ∧ expo 6 = (2064,682,10338,3422)
expo_props  : ∀ d, 2 ≤ d → 10 ≤ 2*expE d + expF d ∧ expE d ≤ expF d ∧ d ≤ expF d ∧ 8 ≤ expE d + expF d
distInt = fun x => |x - ↑(round x)|
expF_succ: expF (d+2) = max (max (2f+4e+4) ((d+2)(4e+4) - expE(d+2))) (((d+2)(2f+2e+2)) ⌈/⌉ (d+1) - expE(d+2))
```

  (`e,f` abbreviate `expE (d+1)`, `expF (d+1)`; `expC_succ` likewise with `- expA (d+2)`.) Also checked in
  `Audit.lean`: `x ⌈/⌉ y = (x + y − 1)/y` for `y > 0` (`Nat.ceilDiv_eq_add_pred_div`); `distInt (1/2) = 1/2`
  and `distInt (−1/2) = 1/2`; `#eval` of `Nat.clog 2 d`, d = 0..9: 0,0,1,2,2,3,3,3,3,4; `#eval expo` for
  d = 0..7 gives the table and `expo 7 = (8228, 2730, 49389, 16394)`.

## Part 2: what the Lean statements say, and comparison

### Item 1 of the brief: `expo` equals the written recursion for every d ≥ 1

Claim: for every d ≥ 1, `expo d` = (a_d, e_d, c_d, f_d) of §0.2 (computed with integer subtraction and
real ceilings). Proof by induction on d. d = 1: both (0,0,0,1). Step D = d + 2 ≥ 2: assume `expo (D−1)` =
(a, e, c, f), all non-negative integers (true at D − 1 = 1; preserved, see below).
- e_D = 4e + 2 and a_D = 2a + 6e + 5 + ⌈log₂ D⌉ involve no subtraction; `Nat.clog 2 D` is the least k ≥ 0
  with D ≤ 2^k, and ⌈log₂ D⌉ is the least integer k with log₂ D ≤ k ⟺ D ≤ 2^k; for D ≥ 1 these are the same.
- For naturals x and y ≥ 1, `x ⌈/⌉ y` is the least z with x ≤ y·z (Mathlib's `ceilDiv_le_iff_le_mul`), which
  is ⌈x/y⌉ for the real quotient. The numerators D(2f + 2e + 2), D(a + 3e + c + 3f + 6) are natural, the
  divisor is D − 1 = d + 1 ≥ 1, and `pp.parens` confirms the parse `(D·(…)) ⌈/⌉ (d + 1)`, then `− e_D`.
- For naturals u, v, `u ∸ v = max(u − v, 0)`. With A ≥ 0 an integer and t any integer,
  max(A, t) = max(A, max(t, 0)). The first entries are A = 2f + 4e + 4 ≥ 4 and A′ = 2a + 6e + 3f + c + 11 ≥ 11,
  so max(max(A, B ∸ E), C ∸ E) = max(A, B − E, C − E), the written maximum, for both f_D and c_D.
- The results are non-negative integers (maxima containing A ≥ 0), so the induction continues. ∎

So `expo` is the written recursion for every d ≥ 1. (`expo 0 = (0,0,0,1)` is a junk value; every statement
assumes d ≥ 1.) Independently, Python with integer arithmetic and exact `Fraction` ceilings computes the
written recursion and the truncated/`(x+y−1)//y` version for d = 1..40: identical; no written entry of any
maximum is ever negative in that range, so the truncation is never even active there.

### Item 2: the hypothesis and conclusion of `top_coefficient_inverse`

Literal reading: for natural d ≥ 1, any γ : ℕ → ℝ, natural M ≥ 1, real δ with 0 < δ ≤ 1: if
δ·M ≤ |Σ_{m=0}^{M−1} exp(2πi·P(m))| with P(m) := Σ_{i=0}^{d} γ_i m^i (a real number, coerced ℝ → ℂ;
`Finset.range M` = {0,…,M−1}; `‖·‖` on ℂ is the modulus), then there is a natural Q with 1 ≤ Q,
Q ≤ 2^{a_d}·(δ⁻¹)^{e_d} and |Qγ_d − round(Qγ_d)| ≤ 2^{c_d}·(δ⁻¹)^{f_d}·(M⁻¹)^d. All powers are `Monoid.npow`
in ℝ with natural exponents; `δ⁻¹ ^ n` parses as `(δ⁻¹)^n` (`pp.parens` output), which equals δ^{−n} since
δ > 0; `((M:ℝ)⁻¹)^d` = M^{−d}.

| clause | written | Lean | classification |
|---|---|---|---|
| degree | d ≥ 1 | `d : ℕ`, `1 ≤ d` | equivalent |
| polynomial | P(m) = γ_d m^d + … + γ_0, real, γ_d = 0 allowed | γ : ℕ → ℝ, P = Σ_{i≤d} γ_i m^i; γ_i for i > d unused | equivalent (any real tuple extends to a function and vice versa) |
| M | integer M ≥ 1 | `M : ℕ`, `1 ≤ M` | equivalent |
| δ | 0 < δ ≤ 1 | same, real | equivalent |
| sum | |Σ_{0≤m<M} e(P(m))| ≥ δM, e(x) = exp(2πix) | as read above | equivalent |
| Q | integer, 1 ≤ Q ≤ 2^{a_d}δ^{−e_d} | `Q : ℕ`, 1 ≤ Q, (Q:ℝ) ≤ 2^{a_d}(δ⁻¹)^{e_d} | equivalent (1 ≤ Q makes ℕ vs ℤ immaterial) |
| ‖x‖ | distance to the nearest integer | `distInt x = |x − round x|` | equivalent: `round_le` gives |x − round x| ≤ |x − z| for every z ∈ ℤ (proved as `distInt_le`), and round x ∈ ℤ, so it is the minimum; at half-integers both are 1/2 (checked at ±1/2) |
| bound | ‖Qγ_d‖ ≤ 2^{c_d}δ^{−f_d}M^{−d} | `distInt (Q * γ d) ≤ 2^{c_d}(δ⁻¹)^{f_d}(M⁻¹)^d`, `Q * γ d` = (Q:ℝ)·γ_d | equivalent |
| exponents | recursion of §0.2 | `expA/expE/expC/expF d` | equivalent (item 1) |

No difference between the Lean and the written Theorem A beyond notation.

### Lemma 1.5 / §0.2 "Moreover"

| written | Lean | classification |
|---|---|---|
| e_d = (2/3)(4^{d−1} − 1), d ≥ 1 | `3 * expE d = 2 * (4^(d−1) − 1)` (ℕ) | equivalent: d − 1 exact for d ≥ 1, 4^{d−1} ≥ 1 so the inner `−` does not truncate; multiplying by 3 is the division-free form |
| f_d = (d − 1)e_d + 2d, d ≥ 2 | `expF d = (d − 1) * expE d + 2 * d` | equivalent (d ≥ 2, no truncation) |
| g_d ≥ 10, f_d ≥ e_d, f_d ≥ d, e_d + f_d ≥ 8, d ≥ 2 | `expo_props` | equivalent |
| table d ≤ 6, columns a, e, c, f | `expo_table` | equivalent; the derived columns g_d and 2a_d + c_d + 4 are not stated, they are arithmetic on the proved values |

Python recomputation (`nice -n 19 timeout 300 python3 -I`, exact integers/Fractions) of the written
recursion for d ≤ 6 gives exactly the table of §0.2, all seven columns (incl. g_d = 1, 10, 46, 218, 1030,
4786 and 2a_d + c_d + 4 = 4, 32, 140, 665, 3127, 14470); closed forms and the four properties hold for
d ≤ 40.

### Item 3: content and non-vacuity

Hypotheses are jointly satisfiable (e.g. P ≡ 0, δ = 1: |S| = M). An instance at d = 2 where the right side is
below 1/2 and the conclusion is not satisfied by a degenerate witness: γ = (0, 0, 1/4), M = 4000, δ = 0.7.
e(m²/4) is 1 for even m and i for odd m, so S = 2000(1 + i), |S| = 2828.43 ≥ δM = 2800. With
(a, e, c, f) = (6, 2, 16, 6): Q ≤ 2⁶·0.7⁻² ≈ 130.6 and the bound is 2¹⁶·0.7⁻⁶·4000⁻² ≈ 0.0348 < 1/2. The Q
in [1, 130] with ‖Q/4‖ ≤ 0.0348 are exactly the 32 multiples of 4, so the theorem forces 4 | Q here: the
conclusion has content (Q = 1, 2, 3 fail). In general the bound is < 1/2 at d = 2 once M > 2^{8.5}δ^{−3}.

### Item 4: the three route deviations

d = 1 by the chord bound (`invTop_one`), f_{d−1} ≥ d − 1 from the recursion (`le_expF`), and Lemma 1.2 with
ε ≥ 0 (`vinogradov`) are internal lemmas. The statements of `top_coefficient_inverse`, `expo`, `expE_closed`,
`expF_closed`, `expo_table`, `expo_props`, `distInt` printed above contain none of them as hypotheses or
changes; no main statement was altered.

## Not proved by the package (written, but outside the target list)

Remarks of Lemma 1.5: which entry of the maximum is largest (b), f_d ≥ e_d + 2d, the identities
g_d = (d+1)e_d + 2d and e_d + f_d = d·e_d + 2d, and monotonicity of e_d, f_d, g_d in d (c). The README says so.
All follow in a line from `expE_closed`/`expF_closed`. Nothing in Theorem A itself is missing.

## Anything vacuous or weakened

None found.

## What this audit could not check

Nothing in scope was left unchecked. The first `cache get` failed on a transient git fetch of lean4-cli and
succeeded on retry; Mathlib itself was neither compiled nor inspected beyond the definitions named above
(`round`, `Nat.clog`, `⌈/⌉`, `Finset.range`, coercions).
