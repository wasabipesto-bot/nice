# Audit TH of `digitsum-low`: the addition `DigitSumLow/Headline.lean` (closing audit gap G1)

Auditor: a fresh agent that did not write the module (no subagents). Brief: `LEANC/BRIEF-AUDIT.md` with the
director's substitutions. Times by `date -u` (2026-12-12): start 05:44, build 05:45:08–05:49:01, report 05:58 UTC.
Working files: `PUSH24/T/digitsum-low/audit-headline/` (`build.log`, `build.start`, `check.out`, `AuditH.lean`,
`auditH.out`, `mirror.sha`, `integration.sha`, `prev-audit.sha`, `numbers_h.py` + `numbers_h_out.txt`,
`numbers_h2.py` + `numbers_h2_out.txt`).

## Verdict

**Every claimed theorem is proved on the three standard axioms, and the four claims state what the Lean text
says. No ERROR. One GAP. Five REMARKs.**

- The ε-forms `digit_sum_local_limit_written`, `_low`, `_dy` and the Gaussian forms
  `digit_sum_local_limit_gaussian_written`, `_low`, `_dy` are **character for character** the statements of
  `digitsum-exact`'s `digit_sum_local_limit` / `digit_sum_local_limit_gaussian`. The only change is the hypothesis on b:
  `B0 d ≤ b` is replaced by ∀k ≥ 2, the stage's (K_k) and its separate 2-power condition. The conclusion types are
  identical (checked in Lean by type ascription, `AuditH.lean`). The definitions are the same constants
  (`DigitSum.cen`, `RP`, `U`, `sig2`), which are imported, not redefined. Nothing is newly vacuous.
- `low_C_*_large` is Theorem T of the stage, for every w ≥ b, under (R).
- The corollary `digit_sum_local_limit_pow2` / `_gaussian_pow2` holds for **every natural number** b ≥ 2^40, 2^237,
  2^1190 (d = 2, 3, 4) and **every** P ∈ ℤ[X] of degree d with leading coefficient > 0 and P(n) ≥ 0 on ℕ. It has no
  parity, primality or monic condition. The thresholds are discharged inside Lean (`dy_k4`). My exact integer
  check confirms that 2^40, 2^237 and 2^1190 satisfy the stage-3 conditions at k = 4 and that 2^39, 2^236 and 2^1189
  fail (K_4).
- **GAP H1 (the corollary's thresholds).** "Least powers of two" is true only **at k = 4**. The package's own
  `digit_sum_local_limit_dy` takes k as a parameter. The ε-form costs nothing in k, so with a larger k it gives
  smaller bases: 2^28 (k = 40), 2^166 (k = 328) and 2^848 (k = 1091) for d = 2, 3, 4. No power of two below these
  works for any k. These smaller bases are not discharged in Lean: a user must prove (K_k) for their b.

## 1. Rebuild

- **Nothing audited before was changed.** `git diff 667bc6d 78ea8f6 --stat` in the integration repository
  (eventeo, read-only) shows 3 files: `Check.lean` (+18 `#print axioms` lines), `DigitSumLow.lean`
  (+`import DigitSumLow.Headline`) and `DigitSumLow/Headline.lean` (new, 1,116 lines); the working tree is clean. By
  sha256, every other `.lean` file of the ivory mirror equals the earlier audit's root `eventeo:~/research/leanc/audit-low/`
  (12 module files the same; only `Check.lean` and `DigitSumLow.lean` differ, as above).
- **Mirror = integration head.** The sha256 of all 19 tracked files of the ivory mirror (without `NOTES.md`,
  `AUDIT*.md`, `logs/`, `audit*/`) equal `git ls-files` at `78ea8f6`. The three path dependencies on eventeo
  (`weyl-top` 7, `digitsum-crude` 24, `digitsum-exact` 17 `.lean` files) are byte-identical to the audited ivory
  mirrors `LEANC/*`, and their trees are clean.
- **Checkout.** `eventeo:~/research/leanc/audit-low2/` was rsync'd from the ivory mirror. `.lake/packages` →
  `../../digitsum-crude/.lake/packages`. `lakefile.toml` is unchanged (path dependencies `../weyl-top`,
  `../digitsum-crude`, `../digitsum-exact`). No `lake update`, no cache get. No other build was running.
- `nice -n 10 lake build`: **exit 0**, `Build completed successfully (18348 jobs)`, 3 min 53 s. There were 14 "Built"
  lines, all `WeylLow.*`/`DigitSumLow.*` (including `DigitSumLow.Headline`, 45 s). **No Mathlib or dependency file
  was compiled.** No warning mentions `sorry`. The only warnings are "imports `Mathlib` … consider adding `module`"
  (WeylTop/Basic, WeylTop/Expo, WeylLow/Expo2). Last lines:

```
✔ [18342/18348] Built DigitSumLow.Dyadic.Main (62s)
✔ [18344/18348] Built DigitSumLow.Headline (45s)
✔ [18346/18348] Built DigitSumLow (4.5s)
Build completed successfully (18348 jobs).
EXIT 0
```

- `lake env lean Check.lean` (43 lines, including the 17 new TH ones): exit 0, and every line is
  `[propext, Classical.choice, Quot.sound]` (`check.out`).

## 2. Axioms (my `AuditH.lean`, `lake env lean`, exit 0; verbatim)

```
'DigitSum.digit_sum_local_limit_written' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_dy' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_gaussian_written' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_gaussian_low' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_gaussian_dy' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C_written_large' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C_large' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C_dy_large' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.dy_k4' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_pow2' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_gaussian_pow2' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.range_large' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.range_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_gaussian' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.hK_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.b_ge4096' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_headline_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_local_limit_gen' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_local_limit_gaussian_gen' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.lowParams_D_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.lowParams_W_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.lowParamsD_D_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.lowParamsD_W_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C_written' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C_dy' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_gaussian' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`AuditH.lean` also does the following:
- It `#check`s every claimed statement (with `pp.parens` on the stage-3 ones) and `#print`s `cen`, `sig2`, `RP`, `U`
  and `height`.
- It proves `type_of% (digit_sum_local_limit d hd b hb …)` from `digit_sum_local_limit_dy …`, and does the same for
  the Gaussian pair (the same type).
- It feeds the stage-1 and stage-2 ε-forms into one hypothesis whose type is exactly the exact package's conclusion.
- It instantiates `dy_k4` at b = 2^40 + 1, 3^150 and 3·2^1190.
- It instantiates `digit_sum_local_limit_pow2` in full at d = 2, b = 2^40 + 1 (odd, not a power of two),
  P = 3X² + X + 5 (not monic), C = 1/2 and ε = 1/100, discharging `natDegree`, leading coefficient and positivity
  (a non-vacuity instance).

## 3. Forbidden constructs (`grep` over `Headline.lean`, `Check.lean`, `DigitSumLow.lean`)

- `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `notation`,
  `macro`, `syntax`, `elab`, `attribute`, `instance`, `local`, `@[…]`, `decide`: **no hit.**
- `set_option`:
  - `linter.unusedVariables false` (line 19; a linter, allowed).
  - **`exponentiation.threshold 4000 in`** (line 1021, scoped to `dy_k4` only). It is **not on the allowed list**, but
    it is harmless. It raises the elaborator's guard against evaluating `x ^ n` for literal n > 256 inside
    `norm_num`/`simp`/`whnf`. It does not touch the kernel, which re-checks every proof term. I report it as a hit,
    and it is harmless.
- `private`: `aff_le` (unused), `cube_le` and `sq_le` ((j+2)³ ≤ 8·8^j, (j+2)² ≤ 4·4^j). No statement uses any of them.
- **`norm_num` on large numerals that discharge a threshold** (all in `dy_k4`, all re-checked by the kernel):
  - d = 2: `(32:ℝ)^(4*6) = ((2^40:ℕ):ℝ)^(4-1)` (2^120 both sides); `5·2^23 ≤ 2^40`.
  - d = 3: `(169:ℕ)^96 ≤ (2^237)^3` (ℕ); `5·2^93 ≤ 2^237`.
  - d = 4: `(829:ℕ)^368 ≤ (2^1190)^3` (ℕ); `5·2^379 ≤ 2^382 ≤ 2^1190` by `calc`.
  - The real step `n·ln 2 + 4 ≤ 32, 169, 829` is `linarith` from `Real.log_two_lt_d9` (ln 2 < 0.6931471808).
  - The `hK_mono` side condition 4g ≤ 3(n ln 2 + 4) is `nlinarith` with `Real.log_two_gt_d9`.
  - My exact check: 169^96 ≤ 2^711 and 829^368 ≤ 2^3570 hold, with margins of 0.30, 1.11 and 2.26 bits for (K_4) at
    the three base points (`numbers_h_out.txt`).
  - Other `norm_num` calls are small numeric side goals (`(0:ℝ) ≤ 25`, `1/30 > 0`, `-0.3465999 + -0.6534001 = -1`, …).

## 4. Statement audit

The definitions are the audited ones (`LEANC/digitsum-exact/AUDIT.md` §2, `PUSH24/T/digitsum-low/AUDIT.md` §3), as
`#print`ed:
- c_w = `cen b w` = w(b−1)/2 and σ_w² = `sig2 b w` = w(b²−1)/12 (reals).
- R_P(s) = `RP b P s` = #{x ∈ {0,…,b−2} : P(x) ≡ s mod b−1}.
- U_w(s) = `U b w s` = #{f : Fin w → Fin b, Σf = s}/b^w.
- H = `height P` = max(1, |γ₀|, …, |γ_{d−1}|).
- `lowParams`/`lowParamsD` are the earlier audit §3's (re-read from source: k₂ = ⌊(k+1)/⌊log₂ b⌋⌋ + 1, etc.).
- count_m(s) := #{n ∈ {0,…,m−1} : s_b(P(n)) = s}, with s_b via `Nat.digits` of `toNat` (P(n) ≥ 0 by `hpos`, so
  `toNat` is the identity).
- w := the number of base-b digits of P(m).

### Claim 1: ε-forms (`digit_sum_local_limit_written`, `_low`, `_dy`)

**In plain mathematics (stage 3):** for all naturals d ≥ 2, k ≥ 2 and b with **(ln b + 4)^(k·g″_d) ≤ b^(k−1)**
(g″_d = e′_d + f′_d = 6, 24, 92 for d = 2, 3, 4) and **5·2^(2a′_d + c′_d + 4) ≤ b**; for every P ∈ ℤ[X] with
deg P = d, leading coefficient > 0 and P(n) ≥ 0 for all n ∈ ℕ; and for every real C ≥ 0: for every ε > 0 there is
m₀ ∈ ℕ such that for all m ≥ m₀, with w = #digits_b(P(m)), and for every integer s with |s − c_w| ≤ C·b·√w,

  |count_m(s) − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s).

Stages 1 and 2 are the same with (ln b + 4)^(k·g) ≤ b^(k−1) and 2^(2a+c+4) ≤ b, where:
- stage 1: g = g_d = 2e_d + f_d = 10, 46, 218 and the written exponents `expA`, `expC` (2^32, 2^140, 2^665);
- stage 2: g = g′_d = 2e′_d + f′_d = 8, 34, 134 and the low exponents (2^23, 2^93, 2^379).

- **The same as `digit_sum_local_limit`?** Yes. The binder list after b and the conclusion are identical (the
  `#check` outputs agree token for token, and Lean accepts one for the other's type). The differences are the extra
  ∀k (k ≥ 2) and the replacement of `B0 d ≤ ↑b` by (K_k) ∧ the separate condition. In comparison the new
  hypothesis is **weaker** (so the theorem is stronger). For b ≥ B₀(d), (K_k) with k = 4 holds (e.g. d = 2:
  ln B₀ = 151.4 ≥ 27.64), and so does the separate condition. Conversely, b = 2^40 satisfies stage 3 but not B₀(2).
- **What is quantified.** P ranges over all integer polynomials of exact degree d with positive leading coefficient
  that are non-negative on ℕ. C ≥ 0 is fixed before ε and m₀, so the result is not uniform in C (as in exact). m₀
  depends on (d, k, b, P, C, ε). The window is the one of exact: |s − c_w| ≤ C·b·√w. The relation between m and w is
  that w is the digit length of P(m), so w → ∞ with m. The count is over {0,…,m−1}.
- **The main term** is m·R_P(s)·U_w(s), with the same constants `RP`, `U` (imported from `DigitSumCore`, not
  redefined).
- **Vacuity.**
  - The hypotheses are satisfiable (`dy_k4`, and the full instance in §2).
  - C = 0 can make the window empty when w(b−1) is odd (REMARK R1, as in exact).
  - For C > 0 and large m the window lies inside {0,…,w(b−1)} and contains a complete residue system mod b−1, so
    some s in it has R_P(s) ≥ 1 and U_w(s) > 0. The bound is then a non-trivial relative error ε.
  - m₀ depends on nothing it should not. In the proof it is max((dH)², b^W₀ + 2, ⌈b/e⌉ + 1), with W₀ from
    `range_tendsto` built from D₁, W₁ at a′ := ℓ.toNat (ℓ ≤ b^ℓ by `le_pow_toNat`).
- **Verdict: as claimed.**

### Claim 2: Gaussian forms (`digit_sum_local_limit_gaussian_*`)

They are the same as claim 1, with the main term m·R_P(s)·G_w(s), where
G_w(s) = exp(−(s − c_w)²/(2σ_w²))/√(2π σ_w²). Here `-x ^ 2` is `-(x ^ 2)` (`pp.parens`). Each is character for
character `digit_sum_local_limit_gaussian` with the hypothesis on b replaced (type ascription accepted).

The proof re-uses `theoremC_gaussian`'s body as `low_gaussian`, with 4096 ≤ b in place of B₀(d) ≤ b. I checked the
body: it uses b only through `U_gaussian` (needs 64 ≤ b) and 0.1089·b² ≤ 0.6534001(b²−1)/6 (needs
b² ≥ c/(c − 0.1089), c = 0.6534001/6, i.e. b ≥ 2557, so 4096 suffices). 4096 ≤ b follows from (K_k) with g ≥ 6 (`b_ge4096`). **As claimed.**

### Claim 3: the case w ≥ b (`low_C_written_large`, `low_C_large`, `low_C_dy_large`)

**In plain mathematics (stage 3; stages 1, 2 analogous with `lowParams` and their own exponents):** the hypotheses
are:
- d ≥ 2, k ≥ 2, (K_k) with g″_d, and 5·2^(2a′_d+c′_d+4) ≤ b;
- P as above, and a′ ∈ ℕ with ℓ ≤ b^a′;
- **(R): 4·10⁶·D₁²·(2 + 0.44 ln b) ≤ b and 4·W₁ ≤ b**, where D₁, W₁ := `lowParamsD(e′_d, f′_d, k, b, a′, κ₀ = 1,
  A = 1)`.D, .W;
- m ≥ (dH)², m₁ ≤ 1, w = #digits_b(P(m)) with **b ≤ w**, A = max(1, ⌈log_b w⌉), D = `lowParamsD(…, A)`.D;
- 0 ≤ C ≤ 0.33√(ln w), and s ∈ ℤ with |s − c_w| ≤ C·b·√w.

The conclusion is Theorem T's verbatim (the `#check` output is identical to `low_C_dy`'s conclusion), for the count
over [m₁, m₁+m):
- (b−1)ν = R_P(s)(1+η) with |η| ≤ (b−1)/m;
- R_P(s) = 0 ⇒ count = 0;
- otherwise count = m(b−1)ν·U_w(s)(1+ϑ) with |ϑ| ≤ 25(C+1)D/√w + 0.45·w^(−1/3).

Compared with `low_C_dy`, the two range hypotheses W ≤ w and (C+1)D/√w ≤ 10⁻³ are replaced by w ≥ b and (R). This is
not literally exact's case (α) ("w ≥ b" with no further condition): (R) is an extra hypothesis on b (REMARK R2). The
proof is `range_large`, which I read: for A = 1 it uses w ≥ b, and for A = j + 2 it uses b^(j+1) < w with
(j+2)³ ≤ 8·8^j, (j+2)² ≤ 4·4^j and b ≥ 8. It is sound as written.

**(R) at the least admissible base, k = 4** (b = 2^n, so λ_b = 1, a′ = 0; Decimal at 80 digits;
`numbers_h_out.txt`):

| stage | d | least admissible 2^n | D₁ | W₁ | log₂ of (R1) LHS | log₂(4W₁) | (R) holds? | (R) from |
|---|---|---|---|---|---|---|---|---|
| S1 | 2 | 2^79 | 372 | 2,247,464 | 43.72 | 23.10 | yes | 2^79 |
| S1 | 3 | 2^523 | 1604 | 70,590,200 | 50.56 | 28.07 | yes | 2^523 |
| S1 | 4 | 2^3237 | 7316 | 1,817,193,184 | 57.56 | 32.76 | yes | 2^3237 |
| S2 | 2 | 2^59 | 316 | 1,685,672 | 42.86 | 22.68 | yes | 2^59 |
| S2 | 3 | 2^363 | 1268 | 49,036,248 | 49.36 | 27.55 | yes | 2^363 |
| S2 | 4 | 2^1845 | 4964 | 1,035,992,512 | 55.63 | 31.95 | yes | 2^1845 |
| S3 | 2 | 2^40 | 1119 | 20,525,403 | **46.02 > 40** | 26.29 | **no (R1 fails)** | **2^47** |
| S3 | 3 | 2^237 | 4383 | 588,349,764 | 52.34 | 31.13 | yes | 2^237 |
| S3 | 4 | 2^1190 | 17055 | 12,336,227,505 | 58.56 | 35.52 | yes | 2^1190 |

- **(R) holds at the least admissible power of two in every row except stage 3, d = 2** (2^40: (R1) needs
  2^46.0 ≤ 2^40). There it holds from 2^47.
- At stage 3, d = 2, other k (λ = 1): (K_k) + separate condition from 2^69, 2^47, 2^40, 2^33, 2^30 for
  k = 2, 3, 4, 8, 16; (R) from 2^69, 2^47, 2^47, 2^49, 2^51.
- This agrees with the runner's `range_large_out.txt`. Its W₁ = 24,029,358 for that row is the value at 2^47, where
  its D₁, W₁ columns are evaluated; mine is at 2^40.
- At 2^40 the failure is genuine for Theorem T: at w = b, A = 1, so (C+1)D/√w ≥ 1119/2^20 = 0.00107 > 10⁻³.
- For bases that are not prime powers, λ_b > 1 and (R) asks more. In the worst case b = 2p (λ_b ≈ log₂ b), stage 3
  at k = 4 has (R) from about 2^54 (d = 2) and already at the admissible thresholds for d = 3, 4
  (`numbers_h2_out.txt`).
- **The claim is correct as stated** ("under an extra explicit condition (R)").

### Claim 4: the corollary at stage 3, k = 4 (`dy_k4`, `digit_sum_local_limit_pow2`, `_gaussian_pow2`)

**In plain mathematics:** for naturals d, b with (d = 2 ∧ b ≥ 2^40) ∨ (d = 3 ∧ b ≥ 2^237) ∨ (d = 4 ∧ b ≥ 2^1190), the
statement of claim 1 (resp. 2) holds for every P ∈ ℤ[X] of degree d with leading coefficient > 0 and P ≥ 0 on ℕ,
and every C ≥ 0.

- **Every integer b above the power of two**, not only powers of two. There is no parity, primality or prime-power
  condition (my Lean instance is b = 2^40 + 1). The polynomials are all integer polynomials of exact degree d with
  positive leading coefficient that are non-negative on ℕ (my instance is 3X² + X + 5, not monic). Only d ∈ {2, 3, 4}.
- **Discharged in Lean.** `dy_k4` proves 2 ≤ d, (K_4) with gD d and 5·2^(2a′+c′+4) ≤ b from `hdb` alone. It is a
  theorem with no extra hypotheses, and `_pow2` takes only `hdb`. Two steps:
  - (K_4) at the base point, by the numerals of §3.
  - (K_4) for all b ≥ b₀, by `hK_mono`. I read the proof: φ(x) = (k−1)x − kg·ln(x+4) is non-decreasing for
    x + 4 ≥ kg/(k−1), via ln(x+4) − ln(y+4) ≤ (x−y)/(y+4). The side condition 4g ≤ 3(ln b₀ + 4), i.e. 24 ≤ 95.2,
    96 ≤ 504.8, 368 ≤ 2486.6, holds.
- **Independent evaluation** (`numbers_h.py`: exact integers, ln 2 bracketed by the series Σ1/(j2^j) with tail
  bound, width < 10⁻⁷⁵):

| d | g″ | 2^(n−1): (K_4) | 2^n: (K_4) | margin at 2^n | separate 5·2^(2a′+c′+4) | least n for separate |
|---|---|---|---|---|---|---|
| 2 | 6 | 2^39: **fails** | 2^40: **holds** | 0.298 bits | 5·2^23 ≤ 2^39, 2^40 | 26 |
| 3 | 24 | 2^236: **fails** | 2^237: **holds** | 1.110 bits | 5·2^93 | 96 |
| 4 | 92 | 2^1189: **fails** | 2^1190: **holds** | 2.255 bits | 5·2^379 | 382 |

So 2^40, 2^237 and 2^1190 are the least powers of two meeting stage 3 **at k = 4**. 2^39, 2^236 and 2^1189 fail
(K_4) (the separate condition holds there). **As claimed, with GAP H1:** at larger k, the same theorem
`digit_sum_local_limit_dy` gives smaller bases:

| d | least 2^n for which some k ≥ 2 works (exact check at that k) | k | 2^(n−1) fails for every k |
|---|---|---|---|
| 2 | 2^28 | 40 | yes (6·ln(27 ln 2 + 4) ≥ 27 ln 2, exactly) |
| 3 | 2^166 | 328 | yes |
| 4 | 2^848 | 1091 | yes |

The infimum over k is ln b > 18.75, 114.62, 587.15 (earlier audit §5), not attained. The bases between 2^28 and 2^40
(etc.) are covered by a Lean theorem, but only after (K_k) is proved for that b. Only the k = 4 numbers are
discharged in Lean. A sentence "for every base b ≥ 2^40" is correct. A sentence "2^40 is the least power of two"
must say "at k = 4".

## 5. Findings

- **GAP H1** (`Headline.lean:1019–1114`, `dy_k4` / `digit_sum_local_limit_pow2`): "least powers of two" holds only
  at k = 4. The proved `digit_sum_local_limit_dy` gives the ε- and Gaussian forms down to 2^28 / 2^166 / 2^848 with
  larger k, but those thresholds are not discharged in Lean.
- **REMARK R1**: C = 0 may leave the window empty (w(b−1) odd). This is the same as `digitsum-exact`, and the
  statements are then vacuous for that m.
- **REMARK R2**: `low_C_*_large` is not exact's unconditional case (α). It needs (R), which fails at the stage-3,
  d = 2 threshold (2^40 ≤ b < 2^47 at k = 4, prime powers), where "every w ≥ b" is genuinely false for Theorem T.
  (R) also depends on a′ and on λ_b.
- **REMARK R3**: `set_option exponentiation.threshold 4000 in` on `dy_k4` is outside the allowed list. It is
  harmless (an elaboration guard; the kernel re-checks).
- **REMARK R4**: the earlier audit's G1 is **closed** for the asymptotic statements. The ε-form and the Gaussian form
  now exist for all three stages, with no range hypothesis, the same shape as exact's `digit_sum_local_limit`. The
  earlier G2 (the separate 2-power condition is a hypothesis, not derived from (K_k)) still applies to the
  per-stage forms. It is discharged in the k = 4 corollary.
- **REMARK R5**: in the ε-forms the window/w-range quantifiers are as in exact. The theorem is for fixed C and gives
  no rate in m (the explicit rate is Theorem T itself).

## 6. What I did not check

- The proof scripts beyond what is named above. I read `range_large`, `hK_mono`, `low_gaussian`'s use of b,
  `dy_k4` and the wrappers. I skimmed `range_tendsto`, `low_headline_core` and the parameter lemmas, whose
  correctness rests on the kernel.
- The definitions reused from `weyl-top`, `digitsum-crude`, `digitsum-exact` and the earlier `digitsum-low` modules
  are taken as audited. I confirmed by hash that they are unchanged.
- (R) for non-prime-power bases beyond the b = 2p worst case. (R) at a′ > 0.
- Whether minimal bases between consecutive powers of two satisfy the conditions (the corollary is stated with
  powers of two; any b ≥ 2^n is covered).

## HeadlineBest (gap H1)

Follow-up audit by the same auditor, 2026-12-12 06:21–06:29 UTC (`date -u`). New working files in `audit-headline/`:
`mirror2.sha`, `integration2.sha`, `build2.log`, `check2.out`, `AuditB.lean` + `auditB.out`, `numbers_h3.py` +
`numbers_h3_out.txt`.

**Verdict: GAP H1 is closed. No ERROR, no GAP, three REMARKs.** For every natural base
b ≥ 2^28 (d = 2), 2^166 (d = 3), 2^848 (d = 4), the ε-form and the Gaussian form hold. The polynomials are the same
class as before, the thresholds are discharged inside Lean, and the axioms are standard. My exact arithmetic
confirms:
- 2^28, 2^166 and 2^848 meet stage 3 at k = 40, 332 and 1272;
- 2^27, 2^165 and 2^847 fail for **every** k ≥ 2;
- D₁ = 13399, 488655 and 6339607.

**What changed.**
- `git diff 78ea8f6 2e09b73 --stat`: `Check.lean` (+4), `DigitSumLow.lean` (+1 import),
  `DigitSumLow/HeadlineBest.lean` (new, 115 lines). The working tree is clean.
- The sha256 of the ivory mirror's 20 source files equal `git ls-files` at `2e09b73`. Against `78ea8f6` only those
  three files differ (`Headline.lean` and all other modules are unchanged).
- The dependency packages on eventeo are still byte-identical to the `LEANC/*` mirrors.

**Rebuild.**
- rsync of the mirror into `~/research/leanc/audit-low2/`, then `nice -n 10 lake build`: **exit 0**,
  `Build completed successfully (18350 jobs)`. Only `DigitSumLow.HeadlineBest` (7.5 s) and the root were rebuilt:
  the other modules' sources are unchanged and were built in this root at 05:45. No Mathlib or dependency file was
  compiled, and no `sorry` appears.
- `Check.lean`: exit 0, every line is the standard triple.
- `AuditB.lean` (exit 0), verbatim:

```
'DigitSum.dy_kbest' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_pow2_best' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.digit_sum_local_limit_gaussian_pow2_best' depends on axioms: [propext, Classical.choice, Quot.sound]
```

**Forbidden constructs.** None. The `set_option`s are `linter.unusedVariables false` and
`exponentiation.threshold 4000 in` on `dy_kbest` (harmless, as in R3).

How the large numerals are discharged, per d:
- **Logarithm bound:** `linarith` from `Real.log_two_lt_d9`, giving n·ln 2 + 4 ≤ 23.41, 119.07, 592
  (true values 23.408, 119.062, 591.789).
- **Power regrouping:** the power is regrouped by `pow_mul`: 23.41^240 = (23.41^20)^12, 119.07^7968 = (119.07^48)^166,
  592^117024 = (592^138)^848.
- **Base comparisons, by `norm_num` on reals:** 23.41^20 ≤ 2^91, 119.07^48 ≤ 2^331 and 592^138 ≤ 2^1271. These are
  real literals; the kernel checks the resulting rational arithmetic. Each holds exactly (my check). The exponents
  agree: 91·12 = 28·39, 331·166 = 166·331, 1271·848 = 848·1271.
- **The separate condition:** 5·2^23 ≤ 2^28 etc., by `norm_num`.
- **Above the base points:** monotonicity is `hK_mono` (audited above). Its side condition kg ≤ (k−1)(ln b₀ + 4) is
  discharged by `nlinarith` (240 ≤ 912.9, 7968 ≤ 39410, 117024 ≤ 752164).

**The statements as I would sign them.**
- `dy_kbest`: if (d = 2 ∧ b ≥ 2^28) ∨ (d = 3 ∧ b ≥ 2^166) ∨ (d = 4 ∧ b ≥ 2^848), then d ≥ 2, **there exists k ≥ 2**
  with (ln b + 4)^(k·g″_d) ≤ b^(k−1), and 5·2^(2a′_d+c′_d+4) ≤ b.
- `digit_sum_local_limit_pow2_best` (resp. `_gaussian_`): for every natural number b above the bound (not only
  powers of two; no parity or primality condition), every P ∈ ℤ[X] of degree d with positive leading coefficient
  and P ≥ 0 on ℕ, and every C ≥ 0: ∀ε > 0 ∃m₀ ∀m ≥ m₀ (w = #digits_b P(m)), for all s ∈ ℤ with |s − c_w| ≤ C·b·√w,
  |count_m(s) − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s) (resp. with the Gaussian main term).
- The conclusion types are identical to those of `digit_sum_local_limit_pow2`/`_gaussian_pow2` (Lean accepts one for
  the other, `AuditB.lean`); only the bounds on b are lower.
- Non-vacuity instances checked in Lean: `dy_kbest` at b = 2^28 + 1, 3·2^166, 2^848 + 7; the full ε-form at
  b = 2^28 + 1, P = 3X² + X + 5, C = 1/2, ε = 1/100.

**Independent evaluation** (`numbers_h3.py`; exact integers, ln 2 bracketed by the series with tail bound, rounded
outward to 10⁻¹²):

| d | g″ | (K_k) at 2^n, runner's k | least k at 2^n | 2^(n−1), every k | limit (k → ∞) | D₁ at runner's k | D₁ at k = 4 (own threshold) |
|---|---|---|---|---|---|---|---|
| 2 | 6 | 2^28, k = 40: holds | 40 | fails | ln b > 18.7465 = 2^27.045 | 13399 | 1119 |
| 3 | 24 | 2^166, k = 332: holds | 328 | fails | ln b > 114.6228 = 2^165.366 | 488655 | 4383 |
| 4 | 92 | 2^848, k = 1272: holds | 1091 | fails | ln b > 587.1505 = 2^847.079 | 6339607 | 17055 |

D₁ is taken at a′ = 0, A = 1, b = 2^n (λ_b = 1); these values agree with the runner's.

**Why 2^(n−1) fails for every k.** (K_k) ⇔ k·g·ln(x+4) ≤ (k−1)·x, with x = ln b > 0. This implies
g·ln(x+4) ≤ ((k−1)/k)·x < x. So if g·ln(x+4) ≥ x, (K_k) fails for every k ≥ 2. At x = (n−1)·ln 2 this is
(x+4)^g ≥ 2^(n−1), which I checked exactly with the lower bound of ln 2 for n − 1 = 27, 165, 847. The function
x − g·ln(x+4) is increasing for x > g − 4, so the infimum is its root: 2^27.045, 2^165.366, 2^847.079, never attained
(the inequality there is strict for finite k). The separate condition holds already from 2^26, 2^96, 2^382. **So
2^28, 2^166 and 2^848 are the least powers of two reachable by stage 3 at any k**, as the runner says. Every b with
ln b above the limit is reachable for some k, but only the power-of-two bounds are discharged in Lean.

**REMARKs.**
- **B1:** `dy_kbest` states only ∃k; the values 40, 332, 1272 appear in its proof, not in its type. This is harmless,
  since the corollaries use only existence.
- **B2:** the minimality ("least powers of two at any k") is not a Lean statement; it is my exact argument above.
- **B3:** D grows linearly in k, so m₀ in the ε-form comes much later (D₁ = 13399 against 1119 for squares). For
  bases ≥ 2^40 the k = 4 corollary still gives the smaller D. The ε-form has no rate, so the statements do not show
  this.

**Not checked:** the proof scripts of the earlier modules beyond the kernel (as before); `nlinarith`'s side goals
beyond the value check above.
