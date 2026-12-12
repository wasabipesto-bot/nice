# Audit TA of `digitsum-low` (independent rebuild and statement audit)

Auditor: a fresh agent that did not write the package (no subagents). Brief: `LEANC/BRIEF-AUDIT.md` with the
director's substitutions for `digitsum-low`. Times by `date -u`: started 03:49 UTC, build 03:50:34–03:53:47 UTC,
report 04:15 UTC (2026-12-12). Working files: `PUSH24/T/digitsum-low/audit/` (`build.log`, `build.start`,
`check.out`, `Audit.lean`, `audit.out`, `numbers.py` + `numbers_out.txt`).

## Verdict

**Every claimed theorem is proved, on the three standard axioms, and states what the blueprint says.** The
three final statements `low_C_written`, `low_C`, `low_C_dy` are the explicit Theorem C of `digitsum-exact`
(case (β) form: explicit range hypotheses on w) with the error 25(C+1)D/√w + 0.45·w^(−1/3), under the hypothesis
(ln b + 4)^(k·g) ≤ b^(k−1) for an integer k ≥ 2 plus a separate 2-power condition on b. My evaluation of the
Lean hypotheses reproduces every claimed threshold to the second decimal (table in §5). Nothing is vacuous:
every hypothesis is satisfiable for a prime-power and a non-prime-power base above each threshold, d = 2, 3, 4,
with error bound 0.025. **No ERROR. Two GAPs** (wording the claim must carry), five REMARKs.

## 1. Rebuild

- Mirror against integration repository: sha256 of all 18 source files of the ivory mirror (without `NOTES.md`,
  `logs/`) equal to `git ls-files` of `eventeo:~/research/leanc/digitsum-low` at head `667bc6d`; working tree
  clean. **No difference.** The three path dependencies on eventeo (`weyl-top`, `digitsum-crude`,
  `digitsum-exact`): every `.lean` file identical (sha256) to the audited ivory mirrors `LEANC/*`; trees clean.
- Checkout: `eventeo:~/research/leanc/audit-low/` rsync'd from the ivory mirror (no `logs/`, `NOTES.md`);
  `lakefile.toml` unchanged (path dependencies `../weyl-top`, `../digitsum-crude`, `../digitsum-exact`, the
  finished packages); `.lake/packages` → `../../digitsum-crude/.lake/packages`. No `lake update`, no cache get.
- `nice -n 10 lake build` (default jobs; two other builds were running on the machine): **exit 0**,
  `Build completed successfully (18340 jobs)`, 3 min 13 s. Only the 11 package modules and the 2 roots were
  built (13 "Built" lines, all `WeylLow.*`/`DigitSumLow.*`); **no Mathlib or dependency file compiled**. No
  warning mentions `sorry`; the only warnings are "imports `Mathlib` … consider adding `module`" on
  `WeylTop/Basic.lean`, `WeylTop/Expo.lean`, `WeylLow/Expo2.lean`. Last lines:

```
✔ [18321/18340] Built DigitSumLow.Params (50s)
✔ [18323/18340] Built DigitSumLow.Flat (50s)
✔ [18325/18340] Built WeylLow.Quadratic (35s)
✔ [18327/18340] Built WeylLow.Main (27s)
✔ [18329/18340] Built WeylLow (4.8s)
✔ [18332/18340] Built DigitSumLow.Main (11s)
✔ [18334/18340] Built DigitSumLow.Dyadic.Generic (14s)
✔ [18336/18340] Built DigitSumLow.Dyadic.Main (60s)
✔ [18338/18340] Built DigitSumLow (4.7s)
Build completed successfully (18340 jobs).
EXIT 0
```

- `lake env lean Check.lean` (the package's, 25 lines): exit 0, every line `[propext, Classical.choice, Quot.sound]`
  (`check.out`).
- My `Audit.lean` (`lake env lean Audit.lean`, exit 0, no error; output `audit.out`), verbatim:

```
'DigitSum.low_B' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C_gen' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C_written' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C_dy' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_C_gen_dy' depends on axioms: [propext, Classical.choice, Quot.sound]
'WeylLow.invTopLow' depends on axioms: [propext, Classical.choice, Quot.sound]
'WeylLow.invTop_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'WeylLow.vinogradov2' depends on axioms: [propext, Classical.choice, Quot.sound]
'WeylLow.lowExpo_props' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.transfer_dy' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.level_mass_dy' depends on axioms: [propext, Classical.choice, Quot.sound]
'DigitSum.low_B_dy' depends on axioms: [propext, Classical.choice, Quot.sound]
```

  It also `#check`s every statement (with `pp.parens` for the three final ones), `#print`s `lowParams`,
  `lowParamsD`, `gL`, `gD`, `gE`, `InvTop`, and compiles: g = 10/46/218 (`gE`), 8/34/134 (`gL`), 6/24/92 (`gD`)
  for d = 2, 3, 4 and the separate exponents 23/93/379 (low) and 32/140/665 (written), all by `decide`;
  `(lowParams (lowE 2) (lowF 2) 4 (2^59) 0 1 1).D = 316` and `.W = 2·316 + 17·59·28·60`;
  `(lowParamsD (lowE 2) (lowF 2) 4 (2^40) 0 1 1).D = 1119` (via `lam_prime_pow`, `Nat.log_pow`, `norm_num`);
  and the stage-2 threshold hypothesis `hK` of `low_C` at d = 2, k = 4, b = 2^59 (via `Real.log_two_lt_d9`).

## 2. Forbidden constructs

My `grep -nE` over all 14 `.lean` files of the package (11 modules, 2 roots, `Check.lean`; 3,861 lines):

- `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `notation`,
  `macro`, `syntax`, `elab`, `attribute`, `local`, `@[…]`: **no hit**. (`instance` occurs only in comments:
  "the `CoreHyp` instance".)
- `set_option`: `linter.unusedVariables false` (head of `Dyadic/Level`, `Big`, `Generic`, `Main`; a linter) and
  `maxHeartbeats 400000 in` (scoped to `low_Eadd`, `Params.lean:293`, and `low_EaddD`, `Dyadic/Main.lean:235`).
  Both allowed; neither weakens checking.
- `private`: helpers copied verbatim from the core (`range_split`, `disj_split`, `gJ`, `prod_gJ`,
  `den_le_of_mul_eq`, `pval_eq_sum`, `shell_point`, `avg_mul_left`, `prod_le_pow_of_blocks`, `distInt_neg'`);
  none is a name a statement uses.
- `decide` (allowed): `lowExpo_table` (`Expo2.lean:48`, the d = 3, 4 entries; d = 2 by `rfl`); the base cases of
  `le_lowF`, `lowE_le_lowF` (`:113`, `:123`); `six_le_lowE_add_lowF` (`:135`); `lowA_le_lowC` (`:145`, `:147`);
  `one_le_lowF`, `gD_ge` (`Dyadic/Main.lean:132`, `:146`). All closed natural-number facts about `lowExpo 2..4`.

## 3. Definitions the statements use

Reused from the audited packages with their audited meaning (`LEANC/digitsum-crude/AUDIT.md`,
`LEANC/digitsum-exact/AUDIT.md`): `InvTop`, `weyl`, `distInt`, `expo`/`expA…expF`, `gE` (= 2e_d + f_d), `height`,
`cen` (= w(b−1)/2), `nu`, `RP`, `U`, `prob`, `sP`, `PolyData`, `Zc`, `InArc`, `QT`, `VT`, `pT`, `sT`, `Delta`,
`Ebig`, `lam` (λ_b = max_{p|b} ln b/(v_p(b) ln p), 1 for b ≤ 1). New, read from the compiled `#print`:

- `lowExpo d` (`Expo2`): (0,0,0,1) at d ≤ 1, (3,2,13,4) at d = 2, and for d ≥ 3 from (a,e,c,f) at d−1:
  e′ = 4e+2, a′ = 2a+6e+5+⌈log₂ d⌉ (`Nat.clog 2 d`), f′ = max(2f+2e+2, d(2e+2) ∸ e′, ⌈d(2f+2e+2)/(d−1)⌉ ∸ e′),
  c′ = max(a+3e+3f+c+5, d(a+3e+4) ∸ a′, ⌈d(a+3e+c+3f+6)/(d−1)⌉ ∸ a′) (∸ natural subtraction, ⌈/⌉ `Nat` ceiling
  division): exactly §1.5. `lowA…lowF` the components; `gL d = 2·lowE d + lowF d`; `gD d = lowE d + lowF d`.
- `lowParams e f k b a′ κ₀ A`: L := `Nat.log 2 b` = ⌊log₂ b⌋, k₂ = ⌊(k+1)/L⌋+1, m = a′+κ₀+2A+3+k₂,
  K₁ = ekm+a′+1, K₂ = fkm+κ₀+1, Y = (k∸1)m+a′+κ₀+2A+4, D = ⌈λ_b K₁⌉ + 2K₁ + K₂ + A + Y + 2,
  W = 2D + 17(K₁+2)Y(L+1). Identical to BLUEPRINT-T §2.1 and Appendix A (`diff`: identical). `k∸1 = k−1` since
  k ≥ 2 is a hypothesis; at L = 0 (b ≤ 1) k₂ = 1 (Lean's x/0 = 0), but b > 1024 follows from hK.
- `lowParamsD`: the same with m = 2(a′+κ₀+2A+2k₂+7), Y = 2(k∸1)m + a′+κ₀+2A+4: §2.3.
- `massD b a e c f a′ κ₀ T = Σ_{i ≤ ⌊log₂(2^a T^e)⌋} 2b·(ln b+4)^(⌈log_b 2Q_i²⌉ + ⌈log_b(2V_i+1)⌉)`,
  Q_i = `QD` = 2^(i+1) b^a′, V_i = `VD` = ⌊V_T/2^i⌋ + 1, V_T = 2^(c+1) b^κ₀ T^f: §1.6.
- `A = max 1 (Nat.clog b w)` = max(1, ⌈log_b w⌉) for b ≥ 2, w ≥ 1 (an integer, as §2.1 says).

**D row recomputed** (Python from the definitions above, and in Lean for two rows): a′ = 0, κ₀ = 1, A = 1,
k = 4, b = least power of 2 allowed (λ_b = 1), so k₂ = 1:

| stage | d = 2 | d = 3 | d = 4 | blueprint |
|---|---|---|---|---|
| S1 (b = 2^79, 2^523, 2^3237) | 372 | 1604 | 7316 | (not tabulated) |
| S2 (b = 2^59, 2^363, 2^1845) | **316** (Lean) | 1268 | 4964 | 316, 1268, 4964 |
| S3 (b = 2^40, 2^237, 2^1190) | **1119** (Lean) | 4383 | 17055 | 1119 (d = 2) |

S2 at k = 16, b = 2^64: 1240, 5048, 19832 (blueprint: same). S2, d = 2 by hand: m = 7, K₁ = 57, K₂ = 114,
Y = 28, D = 57+114+114+1+28+2 = 316, W = 1,685,672. **No drift**: natural division only enters k₂ (k₂ = 2 at
k = 4 only for L ≤ 5, i.e. b < 64, excluded by hK); `Nat.clog` is ⌈log_b⌉; `k − 1` is exact.

## 4. The statements, theorem by theorem

### Stage 1: `low_C_written` (and `low_C_gen`, `low_B`)

**`low_C_written`** (compiled; `audit.out`). For natural numbers d ≥ 2, k ≥ 2, b with
**(ln b + 4)^(k·g_d) ≤ b^(k−1)**, g_d = 2e_d + f_d = 10, 46, 218 (d = 2, 3, 4; written exponents of `WeylTop`),
and **2^(2a_d + c_d + 4) ≤ b** (2^32, 2^140, 2^665); P ∈ ℤ[X] with deg P = d, leading coefficient ℓ > 0,
P(n) ≥ 0 for all n ∈ ℕ; a′ ∈ ℕ with ℓ ≤ b^a′; m ∈ ℕ with m ≥ (d·H)², H = max(1, |γ_0|, …, |γ_{d−1}|); m₁ ∈ {0, 1};
w = the number of base-b digits of P(m); A = max(1, ⌈log_b w⌉); D = D(e_d, f_d, k, b, a′, κ₀ = 1, A) and
W(…) ≤ w; real C with 0 ≤ C ≤ 0.33√(ln w); integer s with |s − w(b−1)/2| ≤ C·b·√w; and (C+1)D/√w ≤ 10⁻³.
Then, with N_s := #{n ∈ [m₁, m₁+m) : s_b(P(n)) = s} and ν := the proportion of n in the same interval with
P(n) ≡ s (mod b−1): (i) (b−1)ν = R_P(s)(1+η) for some |η| ≤ (b−1)/m; (ii) R_P(s) = 0 ⇒ N_s = 0; (iii) R_P(s) ≠ 0 ⇒
**N_s = m·(b−1)·ν·U_w(s)·(1+ϑ) with |ϑ| ≤ 25(C+1)D/√w + 0.45·w^(−1/3)** (`-(1/3)` parses as −(1/3), checked).

**`low_C_gen`**: the same for any exponents (a, e, c, f) with `InvTop d a e c f`, 2e+f ≥ 5, f ≥ d, in place of the
written ones (hK with g = 2e+f, separate 2^(2a+c+4) ≤ b). `low_C_written` is its instance at the written
exponents. **`low_B`** (interval form, any κ₀): for d ≥ 1, `InvTop d a e c f`, k ≥ 2, 2e+f ≥ 5, d ≤ f, hK,
2^(2a+c+4) ≤ b, `PolyData b w d a′ κ₀ P m₁ M` (deg d, 0 < ℓ ≤ b^a′, 0 ≤ P(m₁+t) < b^w for t < M,
b^w ≤ 2ℓM^d b^κ₀), an integer A ≥ 1 with w ≤ b^A, W(…κ₀, A) ≤ w, C, s and (C+1)D/√w ≤ 10⁻³ as above: R_P(s) = 0 ⇒
Pr_{t<M}[s_P(t) = s] = 0 and ν = 0; otherwise Pr = (b−1)ν U_w(s)(1+ϑ), |ϑ| ≤ 25(C+1)D/√w + 0.45 w^(−1/3). This is
§2.1's "interval version (Theorem B, any κ₀)"; A is any integer with w ≤ b^A (not only the least): stronger in
form.

Against the blueprint §2.1 Theorem T and Appendix A: **equivalent**, clause by clause (Appendix A's `low_C` is
character-for-character the compiled `low_C`, by `diff`; `low_C_written` differs only in `gE`, `expA…expF`).

### Stage 2: `invTopLow`, `invTop_two`, `vinogradov2`, `lowExpo_props`, `lowExpo_table`; `low_C`

- **`vinogradov2`**: for real β, H ∈ ℕ, 0 < η ≤ 1, 0 ≤ ε ≤ η/16, ηH ≥ 2: if at least ηH integers h ∈ [1, H] have
  ‖hβ‖ ≤ ε (‖x‖ = |x − round x|, the distance to the nearest integer, also at half-integers), then some integer
  1 ≤ q ≤ 8/η has ‖qβ‖ ≤ 4ε/(ηH). = Lemma V′ of §1.3 (the hypothesis η ≤ 1 is unused, NOTES W1).
- **`invTop_two`**: `InvTop 2 3 2 13 4`: for every γ : ℕ → ℝ, M ≥ 1, 0 < δ ≤ 1 with
  |Σ_{m<M} e(γ₂m² + γ₁m + γ₀)| ≥ δM there is an integer 1 ≤ Q ≤ 2³δ⁻² with ‖Qγ₂‖ ≤ 2¹³δ⁻⁴M⁻². = Theorem A′₂.
  (`quad_main` also proves the joint form Q‖Qγ₂‖ ≤ 2⁶δ⁻⁴M⁻² for M ≥ 2⁸δ⁻³.)
- **`invTopLow d`** (d ≥ 1): `InvTop d a′_d e′_d c′_d f′_d`, i.e. |Σ_{m<M} e(γ_d m^d + … + γ_0)| ≥ δM (M ≥ 1,
  0 < δ ≤ 1) implies an integer 1 ≤ Q ≤ 2^(a′_d) δ^(−e′_d) with ‖Qγ_d‖ ≤ 2^(c′_d) δ^(−f′_d) M^(−d), for the exponents
  of `lowExpo`. = Theorem A′.
- **`lowExpo_table`**: lowExpo 2, 3, 4 = (3,2,13,4), (25,10,39,14), (117,42,141,50) (recomputed: same).
- **`lowExpo_props d`** (d ≥ 2): 5 ≤ 2e′+f′, d ≤ f′, e′ ≤ f′, a′ ≤ c′+1. = §1.5's list.
- **`low_C`**: `low_C_written` with g′_d = `gL d` = 8, 34, 134 and the separate hypothesis 2^(2a′_d+c′_d+4) ≤ b
  (2^23, 2^93, 2^379), D from `lowParams (lowE d) (lowF d) …`. Same conclusion.

*"Smaller exponents than `top_coefficient_inverse`"* (REMARK R1): `top_coefficient_inverse d` is
`InvTop d a_d e_d c_d f_d` (written). Recomputed for d = 1…8: (a′, e′, c′, f′) ≤ (a, e, c, f) componentwise, with
**e′_d = e_d** for every d and a, c, f strictly smaller for d ≥ 2 (d = 2: (3,2,13,4) vs (6,2,16,6); d = 3:
(25,10,39,14) vs (31,10,74,26); d = 4: (117,42,141,50) vs (129,42,403,134)). Since δ⁻¹ ≥ 1, componentwise ≤ makes
`invTopLow` imply `top_coefficient_inverse`. The comparison itself is not a Lean statement. The claim should say
"smaller a, c, f; the same e".

### Stage 3: `low_C_dy` (with `low_C_gen_dy`, `transfer_dy`, `level_mass_dy`)

- **`transfer_dy`**: under `InvTop d a e c f`, d ≥ 1, b ≥ 2, `PolyData`, T ≥ 1, h < b^w with |Z(h)| ≥ 1/T: there is
  i ≤ ⌊log₂(2^a T^e)⌋ and a rational r with den r ≤ 2^(i+1) b^a′ and |h/b^w − r| ≤ (⌊V_T/2^i⌋+1)/b^w,
  V_T = 2^(c+1) b^κ₀ T^f. = Lemma 5.1′.
- **`level_mass_dy`**: under `InvTop`, d ≥ 1, b ≥ 10, 2D ≤ w, `PolyData`, θ real, T′ ≥ 1:
  Σ_{h < b^w, |Z(h)| ≥ 1/T′} |Δ_θ(h)| ≤ massD(T′). = §1.6 "mass of a level".
- **`low_C_gen_dy`**: the conclusion of `low_C` for any `InvTop` exponents, b ≥ 1000, any D ≥ 4 with w − 2D ≥ 64,
  w ≥ a′+2d+3, a `CoreHypD` instance and E_small + E_big ≤ 2b^(−(2A+1)), and the window/λ hypotheses. A generic
  intermediate (its content is carried by the `CoreHypD` hypothesis; `low_C_dy` discharges it).
- **`low_C_dy`**: `low_C_written` with g″_d = `gD d` = e′_d + f′_d = 6, 24, 92, the separate hypothesis
  **5·2^(2a′_d+c′_d+4) ≤ b** (5·2^23, 5·2^93, 5·2^379), D from `lowParamsD (lowE d) (lowF d) …`. Same conclusion.
  It is the blueprint's §2.1 "stage 3" sentence and §2.3 exactly.

### Same statement as `crude_C`? (REMARK R2)

Against `crude_C` (`DigitSumCrude/Main.lean`): **same counted set** (n ∈ [m₁, m₁+m), m₁ ≤ 1, s_b(P(n)) = s via
`Nat.digits` of `toNat`), **same w**, **same main term** m(b−1)ν U_w(s)(1+ϑ), same η and R_P(s) = 0 clauses.
Differences: (a) window: crude's `25(2s − w(b−1))² ≤ b²w` is |s − c_w| ≤ b√w/10, i.e. C = 1/10, which the low
theorems allow (0.1 ≤ 0.33√ln w for w ≥ 2), so the low window **contains** crude's and grows to 0.33√(ln w)·b√w;
(b) error: crude 4·10⁵·D_cr/√w, low 25(C+1)D/√w + 0.45w^(−1/3): different shape (the low one has the additive
w^(−1/3) term); (c) crude assumes any H ≥ 1 bounding |γ_i|, i < d, low uses H = height(P) (crude stronger there);
(d) range: crude 10¹²D_cr² ≤ w; low W ≤ w and (C+1)D ≤ 10⁻³√w. The low conclusion is literally that of
`digitsum-exact`'s `theoremC` in case (β), with 0.45 for 0.43 + the merged 1.48b^(−1/2)w^(−0.0465) term, A an
integer, and no hypothesis a′ ≤ log₂ b.

### Findings

- **GAP G1 (all three stages; `low_C_written`, `low_C`, `low_C_dy`).** The theorems are the explicit form only:
  the range of w is two explicit hypotheses (W ≤ w and (C+1)D/√w ≤ 10⁻³, with D growing linearly in k and in A);
  there is no case "w ≥ b suffices" (exact's (α)), no ∀ε∃m₀ statement (exact's `digit_sum_local_limit`) and no
  tendsto statement. The asymptotic local limit theorem follows on paper (for fixed b, P, C: A = O(log w), so D = O(log w)
  and W = O((log w)²), and both range hypotheses hold for large m) but is not proved in Lean. A claim "the local
  limit theorem as in the finished packages" must say "in the explicit form of Theorem C (β), with the range
  conditions w ≥ W and (C+1)D ≤ 10⁻³√w".
- **GAP G2 (the thresholds).** The Lean hypothesis is (ln b + 4)^(k·g) ≤ b^(k−1) for one chosen integer k ≥ 2,
  plus a separate 2^(2a+c+4) ≤ b (stage 3: 5·2^(2a′+c′+4) ≤ b). The numbers 54.19 … 824.24 are the k = 4 values;
  the least ln b decreases strictly in k with infimum the k → ∞ limit, not attained (§5), and D is proportional
  to k, so a smaller base costs a later range of w. The separate condition is **implied numerically** by the
  hK-hypothesis for every k ≥ 2 and d = 2, …, 8 in all three stages (closest: stage 3, d = 2: ln(5·2^23) = 17.55
  against the k → ∞ limit 18.75), but **not in Lean** (blueprint risk 5): the theorems carry it as a hypothesis.
  A claim "for ln b ≥ 40.49" must read "at k = 4 (both hypotheses then hold: the second is implied)".
- **REMARK R1**: "smaller exponents" = a, c, f smaller, e equal; comparison not in Lean (above).
- **REMARK R2**: comparison with `crude_C` (above).
- **REMARK R3**: at C = 0 the window may be empty (w(b−1) odd): the statement is then vacuous for that m, as in
  `digitsum-exact`; for C > 0 and w in the range the window has width 2Cb√w ≥ b−1 (every instance below).
- **REMARK R4**: stage 3's separate hypothesis is 5·2^(2a′+c′+4) ≤ b (§2.1), while `massD_le` (§1.6) needs only
  5·2^(a′+c′+4) ≤ b; the stronger one is used in `low_coreHypD` (Q_{T₀} ≤ b^K₁ etc.) and is implied anyway (G2).
- **REMARK R5**: `vinogradov2` carries the unused hypothesis η ≤ 1 (harmless: a stronger lemma would drop it).

## 5. Thresholds: claimed against evaluated from the Lean hypothesis

hK ⇔ (k−1)·x ≥ k·g·ln(x+4), x = ln b (b ≥ 1; b = 0, 1 fail). φ(x) = (k−1)x − kg ln(x+4) decreases then
increases and φ(0) < 0, so hK holds exactly for x ≥ x*(k, g), the larger root. `numbers.py` (Decimal, 80 digits;
the least integer b found exactly at ≈ 1000-digit precision): least integer b at k = 4 has ln b = x* to 6
decimals in every case; values rounded up to 0.01.

| stage, g | d | claimed (k = 4) | **evaluated, k = 4** | k = 2 | k = 16 | k = 1000 | k → ∞ (inf, not attained) | least 2^n (k = 4) | separate hyp. ln b ≥ |
|---|---|---|---|---|---|---|---|---|---|
| S1, 10 | 2 | 54.19 | **54.19** (x* = 54.180720) | 91.10 | 40.49 | 37.23 | 37.18 | 2^79 | 22.18 |
| S1, 46 | 3 | 362.04 | **362.04** (362.033850) | 587.16 | 276.59 | 256.06 | 255.75 | 2^523 | 97.04 |
| S1, 218 | 4 | 2243.21 | **2243.21** (2243.203032) | 3566.71 | 1734.94 | 1612.16 | 1610.29 | 2^3237 | 460.94 |
| S2, 8 | 2 | 40.49 | **40.49** (40.480556) | 68.55 | 30.13 | 27.68 | 27.63 | 2^59 | 15.94 |
| S2, 34 | 3 | 251.25 | **251.25** (251.248018) | 409.72 | 191.29 | 176.91 | 176.69 | 2^363 | 64.46 |
| S2, 134 | 4 | 1278.67 | **1278.67** (1278.662537) | 2043.31 | 985.90 | 915.28 | 914.20 | 2^1845 | 262.70 |
| S3, 6 | 2 | 27.64 | **27.64** (27.633813) | 47.24 | 20.47 | 18.78 | 18.75 | 2^40 | 17.55 |
| S3, 24 | 3 | 163.96 | **163.96** (163.959046) | 269.31 | 124.27 | 114.77 | 114.62 | 2^237 | 66.07 |
| S3, 92 | 4 | 824.24 | **824.24** (824.233541) | 1323.10 | 633.74 | 587.85 | 587.15 | 2^1190 | 264.31 |

All nine agree. Before (`digitsum-exact`, B₀ = e^{x₀}): 151.38, 946.23, 5650.73. x*(k) is checked strictly
decreasing for k = 2…59; so there is no minimising k (G2).

## 6. Non-vacuity

`numbers.py`, every hypothesis of `low_C_written`/`low_C`/`low_C_dy` at k = 4 for P = X^d (height 1, ℓ = 1,
a′ = 0), m = b^j (so P(m) = b^{dj} has w = dj+1 digits, m ≥ 4 = (d·1)², written out, not materialised), m₁ = 0,
C = 0.07, s = ⌊c_w⌋, j the least found with W ≤ w and (C+1)D/√w ≤ 10⁻³ (A recomputed from w each time):
hK (80-digit check) and the separate hypothesis hold; C ≤ 0.33√ln w; the window has width ≥ b−1 (so it contains
s with R_P(s) ≥ 1); the ϑ-bound is 0.0249–0.0250. Bases: the least power of 2 and the least power of 6
(non-prime-power, λ = log₂ 6) above each k = 4 threshold:

| stage | d = 2 | d = 3 | d = 4 |
|---|---|---|---|
| S1 | 2^79: w ≈ 1.6·10¹¹ (D 372); 6^31: w ≈ 2.5·10¹¹ (D 463) | 2^523: 3.0·10¹² (D 1604); 6^203: 4.8·10¹² | 2^3237: 6.2·10¹³; 6^1252: 9.7·10¹³ |
| S2 | 2^59: 1.1·10¹¹ (D 316); 6^23: 1.9·10¹¹ (D 407) | 2^363: 1.9·10¹²; 6^141: 3.4·10¹² | 2^1845: 2.8·10¹³; 6^714: 5.4·10¹³ |
| S3 | 2^40: 2.0·10¹² (A = 2, D 1306); 6^16: 2.3·10¹² (D 1425) | 2^237: 2.2·10¹³; 6^92: 4.0·10¹³ | 2^1190: 3.3·10¹⁴; 6^461: 6.3·10¹⁴ |

No hypothesis is unsatisfiable and the conclusions are non-trivial (|ϑ| ≤ 0.025 with a positive main term).
Lean checks of part of this: hK at (S2, d = 2, k = 4, b = 2^59) and the D, W values in §3 (`Audit.lean`).

## 7. What I did not check

- The proofs beyond the kernel's acceptance (I read statements and definitions, not proof scripts), in
  particular the new mathematics of §1.3–§1.6 (checked by the build only).
- The definitions reused from `weyl-top`, `digitsum-crude`, `digitsum-exact` are taken as audited (A4, C9, X6);
  I re-read those the statements use and confirmed the sources on eventeo are byte-identical to the audited
  mirrors.
- The non-vacuity instances are Python, not Lean (except hK at one base and two D/W rows); m = b^j is never
  materialised (its digit count is exact by construction).
- Whether the separate 2-power hypothesis follows from hK for every d (checked d ≤ 8 only, numerically).
- `Dyadic/Big`'s claim to be a verbatim copy of `Core/Compare` (not diffed; irrelevant to soundness).
