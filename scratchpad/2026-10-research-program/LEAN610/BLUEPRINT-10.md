# BLUEPRINT-10: a Lean 4 proof of `Niceness.conj10` (package `conj10`)

Written 2026-12-11 from 22:45 UTC by the second blueprint designer (the first one's run was cut off; what was kept of
its drafts: `BLUEPRINT-10-NOTES.md` §0). The mathematics is `DAN12/C10/PROOF.md` (cited as "PROOF §x"). Checks behind
this file: `LEAN610/blueprint10_check.py` (output `blueprint10_check_out.txt`, cited as [bc §n]) and the scratch Lake
package `eventeo:~/research/leanc/scratch-10/` (every Lean statement printed below in a `lean` block compiles there
with `sorry`; the final theorem compiles from T₁₀ and the bridge lemmas with no `sorry` of its own). Lean 4 v4.36.0,
Mathlib v4.36.0. Every Mathlib or core name in `code font` was run through `#check` in that environment (the last
run, over all 339 identifiers of this file: `scratch-10/logs/names2-01.log`; the only unknown ones are the names this
file says do not exist, the core's `private` lemmas, and module or projection names). Difficulty marks: ★ routine, ★★ needs
care, ★★★ long or risky. "Core" = `DigitSumCore` (package `digitsum-crude`); "the crude package" = `DigitSumCrude`.

**State of this file:** sections are added in order; the last line of the file says what is still missing.

## 0. Verdict

**The bridge holds.** The written theorem, read through his definitions, implies `Niceness.conj10`; no mismatch was
found (§1). The final theorem is already compiled from the intermediate theorem T₁₀ and six bridge lemmas.

**T₁₀ (`Conj10.main10`), the theorem to prove, in convenient terms.** Let b = 2ᵏ with k ≥ 80000, and let
w₂, w₃, N₁, M be natural numbers with w₂ + w₃ = b, b ≤ 3w₂, b ≤ 3w₃, M ≥ 1, N₁ ≤ M + 1, n² < b^{w₂} and n³ < b^{w₃}
for N₁ ≤ n < N₁ + M, b^{w₂} ≤ b²M² and b^{w₃} ≤ b²M³ (the structure `Setup`). For n = N₁ + t let
S(n) := #{i < w₂ : digit_i(n²) < b/2} + #{i < w₃ : digit_i(n³) < b/2}. Then

  #{t < M : (b − 1) | n² + n³ and S(n) = b/2}  ≥  #{t < M : (b − 1) | n² + n³} / (8√b).

`conj10` follows with **c = 1/8 and B = 2^80000** (the written proof: c = 0.79, B = 2^36369). Nothing in T₁₀ mentions
`Nat.digits`, `I b`, `A b` or 4 ∤ k: those are the bridge's business.

**What is reused.** Theorem A (`WeylTop.invTop`, degrees 3 and 2); from the core, unchanged: the digit-product
inversion, orthogonality, the coefficient extraction, the arc-mass lemma (both forms), the cell lemma, the lemmas on
`distInt`, the dichotomy for b-smooth rationals (at J = 0), the natural-number threshold lemmas; and, through one
identity (D4), every lemma on the uniform local factor `phi` (envelope, its sum, ρ = 24/25, Lipschitz), applied in
base b/2. **What is new** (about 3,700 lines, 11 modules and a check file): the bridge (the structure of I_b by sixth powers), a
two-coefficient inverse theorem for cubic Weyl sums deduced from `invTop` (degrees 3 and 2) by a finite Fourier
expansion and Abel summation, the transfer for two frequencies at once, the comparison for a product of two digit
functions (modelled on the core's `Compare`, which is stated for one polynomial and cannot be applied), a discrete
inversion, two elementary binomial inequalities, the parameters.

**Departures from the written proof** (each proved in full in §4):

- D1. I_b is described by sixth powers of natural numbers (no real roots β_t, no L, no t): I_b = {n : b^u ≤ n⁶ < b^v}.
- D2. The congruence of A_b is expanded into the b − 1 additive characters modulo b − 1; the Weyl sums run over the
  whole interval I_b. No residue classes, no Lemma 1.2, no pigeonhole over classes.
- D3. The two-coefficient inverse theorem is not proved from scratch (PROOF §4, with its own W2): it is deduced from
  `WeylTop.invTop 3` and `WeylTop.invTop 2`; the cubic term is removed by a finite Fourier expansion of the periodic
  factor (no residue classes) and Abel summation. Exponents (257, 84, 707, 232) in place of (240, 78, 711, 232).
- D4. φ_θ(t) = φ₁^{(b/2)}(t)·(e(θ) + e(−(b/2)t))/2: the local factor of the low-half indicator is the uniform local
  factor of base b/2 times a factor of modulus ≤ 1. Lemmas 3.1–3.3 follow from the core's lemmas on `phi`;
  ρ = 24/25 (not 0.96 by a separate calculus argument).
- D5. Dyadic/non-dyadic (Lemma 6.2) is the core's `BSmooth` dichotomy at J = 0, with threshold 1/(b + 1).
- D6. The small frequencies: natural-number levels T_j = (b³2ʲ)², finitely many shells, one abstract lemma; the arc
  lemma with constant 2; no condition κ ≤ 1/3 with real exponents, only G^1600 ≤ b.
- D7. No integral over θ: the point probability is extracted by the finite Fourier transform on ℤ/(b + 1).
- D8. No Wallis product: C(2m, m)²·4m ≥ 16ᵐ by induction, and C(2m, m + y)·m ≥ C(2m, m)·(m − y²) by induction.
  (The bound C(2m, m) ≥ 4ᵐ/(2m + 1), which Mathlib has, is **not** enough: it gives c/b, not c/√b.)

## 1. The bridge

### 1.1 His definitions, read literally (`Basic.lean`, `Statements.lean`, `Lemmas.lean` at `7eb2feab`)

```lean
def len (b x : ℕ) : ℕ := (Nat.digits b x).length
def word (b e₁ e₂ n : ℕ) : List ℕ := Nat.digits b (n ^ e₁) ++ Nat.digits b (n ^ e₂)
def powTwoFamily : Set ℕ := {b | ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}
def rootBound (b e₁ e₂ : ℕ) : ℕ := (b - 2) / (e₁ + e₂) + 1
def lengthRoots (b e₁ e₂ : ℕ) : Finset ℕ :=
  (Finset.range (b ^ rootBound b e₁ e₂)).filter (fun n => len b (n ^ e₁) + len b (n ^ e₂) = b)
def DigitSumOK (b e₁ e₂ n : ℕ) : Prop := n ^ e₁ + n ^ e₂ ≡ b * (b - 1) / 2 [MOD b - 1]
def sieveRoots (b e₁ e₂ : ℕ) : Finset ℕ := (lengthRoots b e₁ e₂).filter (DigitSumOK b e₁ e₂)
abbrev I (b : ℕ) : Finset ℕ := lengthRoots b 2 3
abbrev A (b : ℕ) : Finset ℕ := sieveRoots b 2 3
def lowHalfCount (b n : ℕ) : ℕ := (word b 2 3 n).countP (fun d => decide (d < b / 2))
def conj10 : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b →
    c * (A b).card / Real.sqrt b ≤ ((A b).filter (fun n => lowHalfCount b n = b / 2)).card
-- Lemmas.lean (his, proved, axioms: propext, Classical.choice, Quot.sound):
theorem mem_lengthRoots {b e₁ e₂ n : ℕ} (hb : 1 < b) (he : 0 < e₁ + e₂) :
    n ∈ lengthRoots b e₁ e₂ ↔ len b (n ^ e₁) + len b (n ^ e₂) = b
```

The points where a mismatch could hide, and what was found:

1. **The range cut** `range (b ^ rootBound b 2 3)`: his own lemma `Niceness.mem_lengthRoots` shows it loses nothing,
   so n ∈ `I b` ⟺ `len b (n²) + len b (n³) = b` for b ≥ 2. The package imports `NicenessConjectures.Lemmas` for this
   one lemma (it builds; if the auditor wants no dependence on `Lemmas`, its 18-line proof can be copied under another
   name). [bc §1] checks `I b` by brute force for 4 ≤ b ≤ 20 against the description of D1.
2. **Which digits are counted.** `Nat.digits b x` has no leading zeros and `digits b 0 = []`; `countP` runs over
   exactly `len b x` digits. So `lowHalfCount b n` is the number of i < `len b (n²)` with digit_i(n²) < b/2 plus the
   same for n³, **with no padding**: a padded zero would count as a low digit, so T₁₀'s S(n) must use exactly
   w₂ = `len b (n²)` and w₃ = `len b (n³)`. That is what `I_structure` provides (the lengths are constant on I_b).
3. **`b / 2`** is natural division, in the predicate `d < b / 2` and in the target `= b / 2`. T₁₀ is stated with the
   same `b / 2` in both places, so no rounding question arises; for b = 2ᵏ it is 2^{k−1}, used only inside T₁₀'s proof
   (through `2 ∣ b`).
4. **`DigitSumOK b 2 3 n`** is `n² + n³ ≡ b(b−1)/2 [MOD b−1]` with natural subtraction and division. For even b,
   b(b−1)/2 = (b/2)(b−1) ≡ 0, so it is `(b − 1) ∣ n² + n³` (`digitSumOK_iff`). [bc §1] checks it for even b ≤ 20.
5. **`A b` when it is empty or small.** Not an edge case here: for b ≥ 64 with b mod 5 ≠ 1, I_b is an interval of
   length M ≥ b², and A_b contains every n ≡ 0 (mod b − 1) in it. For 4 | k, I_b = ∅; `conj10` excludes these k.
6. **`powTwoFamily` and `B ≤ b`:** b = 2ᵏ, 3 ≤ k, 4 ∤ k, and 2^80000 ≤ 2ᵏ gives k ≥ 80000
   (`Nat.pow_le_pow_iff_right`). 4 ∤ k gives 2ᵏ mod 5 ≠ 1 (`two_pow_mod_five`), needed for the structure of I_b.
7. **Casts.** `c * (A b).card / Real.sqrt b` is `(c * ↑card) / √↑b` in ℝ; the right side is `↑card`. With c = 1/8 it
   is T₁₀'s inequality after `field_simp` (compiled).
8. **n = 0** is not in `I b` (`len b 0 = 0`), and T₁₀'s interval starts at N₁ ≥ 1; not used anywhere.

### 1.2 T₁₀ implies `conj10`: the proof on paper

Let b ∈ `powTwoFamily` with 2^80000 ≤ b: b = 2ᵏ, k ≥ 80000, 4 ∤ k. Then b ≥ 64, 2 | b and b mod 5 ≠ 1.

*Step 1 (D1, `I_structure`).* With w₂ := (2b + 3)/5 and w₃ := b − w₂ (natural division) there are N₁, M with
`Setup b w₂ w₃ N₁ M`, `I b` = {n : N₁ ≤ n < N₁ + M}, and `len b (n²) = w₂`, `len b (n³) = w₃` for every such n.

*Step 2.* `A b = (I b).filter (DigitSumOK b 2 3)` by definition (`rfl`), so `A b` = {n ∈ [N₁, N₁+M) : (b−1) | n²+n³}
(`digitSumOK_iff`), and under t ↦ N₁ + t (`card_filter_shift`) |A b| = #{t < M : `Cong b N₁ t`}.

*Step 3.* For n = N₁ + t ∈ I b, `lowHalfCount b n = lowc b w₂ (n²) + lowc b w₃ (n³)` (`lowHalfCount_eq`, from
`countP_digits`: the `countP` over `Nat.digits b N` equals Σ_{i < len b N} [digit_i N < b/2]). So the filtered set of
`conj10` has the cardinality of {t < M : `Cong b N₁ t` ∧ `Scnt b w₂ w₃ N₁ t = b / 2`}.

*Step 4.* T₁₀ for (b, k, w₂, w₃, N₁, M) is the inequality of `conj10` with c = 1/8. ∎

### 1.3 The bridge in Lean (compiled in `Scratch10/Defs.lean`; the proof of `conj10_holds` in `Scratch10/Final.lean`)

```lean
namespace Conj10
/-- the number of the `w` lowest base-`b` digits of `N` that are `< b/2` -/
def lowc (b w N : ℕ) : ℕ := ∑ i ∈ range w, if digit b i N < b / 2 then 1 else 0
/-- the same over the `2D` edge positions `[0, D) ∪ [w − D, w)` -/
def lowcE (b w D N : ℕ) : ℕ :=
  ∑ i ∈ range D ∪ Ico (w - D) w, if digit b i N < b / 2 then 1 else 0
/-- the arithmetic data: `I_b = {N₁ + t : t < M}`, lengths `w₂`, `w₃` -/
structure Setup (b w₂ w₃ N₁ M : ℕ) : Prop where
  hw : w₂ + w₃ = b
  hw2 : b ≤ 3 * w₂
  hw3 : b ≤ 3 * w₃
  hM : 1 ≤ M
  hN : N₁ ≤ M + 1
  r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂
  r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃
  s2 : b ^ w₂ ≤ b ^ 2 * M ^ 2
  s3 : b ^ w₃ ≤ b ^ 2 * M ^ 3
def Scnt (b w₂ w₃ N₁ t : ℕ) : ℕ := lowc b w₂ ((N₁ + t) ^ 2) + lowc b w₃ ((N₁ + t) ^ 3)
def Sedge (b w₂ w₃ D N₁ t : ℕ) : ℕ :=
  lowcE b w₂ D ((N₁ + t) ^ 2) + lowcE b w₃ D ((N₁ + t) ^ 3)
def Cong (b N₁ t : ℕ) : Prop := (b - 1) ∣ (N₁ + t) ^ 2 + (N₁ + t) ^ 3
instance (b N₁ : ℕ) : DecidablePred (Cong b N₁) := fun _ => inferInstanceAs (Decidable (_ ∣ _))

theorem countP_digits {b : ℕ} (hb : 2 ≤ b) (N : ℕ) :
    (Nat.digits b N).countP (fun d => decide (d < b / 2)) = lowc b (Niceness.len b N) N
theorem lowHalfCount_eq {b n w₂ w₃ : ℕ} (hb : 2 ≤ b) (h2 : Niceness.len b (n ^ 2) = w₂)
    (h3 : Niceness.len b (n ^ 3) = w₃) :
    Niceness.lowHalfCount b n = lowc b w₂ (n ^ 2) + lowc b w₃ (n ^ 3)
theorem two_pow_mod_five {k : ℕ} (hk : ¬ 4 ∣ k) : 2 ^ k % 5 ≠ 1
theorem digitSumOK_iff {b n : ℕ} (hb : 2 ≤ b) (he : 2 ∣ b) :
    Niceness.DigitSumOK b 2 3 n ↔ (b - 1) ∣ n ^ 2 + n ^ 3
/-- Lemma 1.1 in natural numbers (D1) -/
theorem I_structure {b : ℕ} (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ N₁ M : ℕ, Setup b ((2 * b + 3) / 5) (b - (2 * b + 3) / 5) N₁ M ∧
      (∀ n, n ∈ Niceness.I b ↔ N₁ ≤ n ∧ n < N₁ + M) ∧
      (∀ t < M, Niceness.len b ((N₁ + t) ^ 2) = (2 * b + 3) / 5 ∧
        Niceness.len b ((N₁ + t) ^ 3) = b - (2 * b + 3) / 5)
theorem card_filter_shift (N₁ M : ℕ) (p : ℕ → Prop) [DecidablePred p] :
    ((Ico N₁ (N₁ + M)).filter p).card = ((range M).filter (fun t => p (N₁ + t))).card

/-- **T₁₀** -/
theorem main10 {b k w₂ w₃ N₁ M : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k)
    (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt b)
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = b / 2)).card : ℝ)

theorem conj10_holds : Niceness.conj10       -- proved in Scratch10/Final.lean from the above (Appendix B)
end Conj10
```

`digit` is the core's `DigitSum.digit b i N = N / b ^ i % b`. The proof of `conj10_holds` (40 lines, Appendix B) was
compiled on 2026-12-11; `#print axioms` shows `sorryAx` only through `main10` and the six bridge lemmas.

How each bridge lemma is proved:

| name | proof | needs | |
|---|---|---|---|
| `lowc_succ` (helper) | `lowc b (w+1) N = (if N % b < b/2 then 1 else 0) + lowc b w (N / b)` | `Finset.sum_range_succ'`, core `digit_succ`, `pow_zero`, `Nat.div_one` | ★ |
| `countP_digits` | strong induction on N: N = 0 is `Nat.digits_zero`, `lowc b 0 0 = 0`; N > 0: `Nat.digits_def'` gives `N % b :: digits b (N / b)`, then `List.countP_cons`, `lowc_succ`, `List.length_cons` (as the core's `dsum_eq_digits_sum`, but with the exact length instead of any w with N < b^w) | `Nat.digits_def'`, `List.countP_cons`, `Nat.div_lt_self` | done (Appendix B) |
| `lowHalfCount_eq` | unfold `lowHalfCount`, `word`; `List.countP_append`; `countP_digits` twice; rewrite the lengths | `List.countP_append` | ★ |
| `two_pow_mod_five` | k = 4q + r, r ∈ {1,2,3}: `2^k % 5 = (2^4 % 5)^q * 2^r % 5`, i.e. `Nat.pow_mod`, `pow_add`, `pow_mul`, then `omega`/`decide` on r (or: induction on q of `2^(4q+r) % 5 = 2^r % 5`) | `Nat.pow_mod`, `Nat.mul_mod`, `Nat.div_add_mod` | ★ |
| `digitSumOK_iff` | b = 2c: `b * (b - 1) / 2 = c * (b - 1)` (`Nat.mul_div_assoc` after commuting, or `Nat.mul_div_cancel_left`), `c * (b-1) ≡ 0`, `Nat.modEq_zero_iff_dvd`, transitivity of `Nat.ModEq` | `Nat.modEq_zero_iff_dvd`, `Nat.ModEq.trans` | ★ |
| `card_filter_shift` | `Finset.card_nbij'` with t ↦ N₁ + t and n ↦ n − N₁ (or `Finset.image_add_left_Ico`, `Finset.filter_image`, `Finset.card_image_of_injective`, `Finset.range_eq_Ico`) | | ★ |
| `I_structure` | D1 (§4), 200–250 lines | his `mem_lengthRoots`, `Nat.digits_length_le_iff`, `Nat.lt_digits_length_iff`, `Nat.find`, `Nat.pow_le_pow_iff_left`, `Nat.pow_lt_pow_iff_left` | ★★ |

## 2. Architecture

### 2.1 The Lake package

Directory `~/research/leanc/conj10/` on eventeo (mirror `LEAN610/conj10/`), one library `Conj10`, namespace `Conj10`,
`open Finset WeylTop DigitSum`. `lakefile.toml` (the scratch package's, with the names changed; it resolves and builds):

```toml
name = "conj10"
defaultTargets = ["Conj10"]

[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4"
rev = "v4.36.0"

[[require]]
name = "niceness-conjectures"
git = "https://github.com/danstoyell/nice_numbers_research"
rev = "7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c"
subDir = "conjectures/lean"

[[require]]
name = "WeylTop"
path = "../weyl-top"

[[require]]
name = "digitsumCrude"
path = "../digitsum-crude"

[[lean_lib]]
name = "Conj10"
```

`lean-toolchain`: `leanprover/lean4:v4.36.0`. `.lake/packages`: a real directory of links to
`../digitsum-crude/.lake/packages/*` plus Lake's own clone `niceness-conjectures`; `lake-manifest.json` as in
`scratch-10` (same revisions as `digitsum-crude` for every shared package). Copy `scratch-10`'s `lakefile.toml`,
`lake-manifest.json`, `lean-toolchain` and `.lake/packages` layout; never `lake update`, never `lake exe cache get`.

Only `Bridge` and `Main` import his package (`NicenessConjectures.Statements`, `NicenessConjectures.Lemmas`); nothing
in `Conj10` defines a name in namespace `Niceness`, and no `Conj10` name coincides with one of his (`len`, `dig`,
`word`, `I`, `A`, `lowHalfCount`, … are his; ours are `lowc`, `lowcE`, `Scnt`, `Sedge`, `Cong`, `Setup`, …; do **not**
`open Niceness`).

### 2.2 Modules, contents, sizes (lines of Lean, estimated)

| module | contents (PROOF §; departure) | lines | imports |
|---|---|---|---|
| `Basic` | `lowc`, `lowcE`, `Setup`, `Scnt`, `Sedge`, `Cong`; `lowc_succ`, `lowc_le`, `Scnt_le`, `Sedge_le` | 110 | DigitSumCore.Basic |
| `Bridge` | the six bridge lemmas of §1.3, `I_structure` (§1; D1) | 400 | Basic, NicenessConjectures.Lemmas |
| `Weyl2` | `InvTwo`; `norm_ee_sub_le`, `distInt_nat_mul_le`, `abel_bound`, `periodic_fourier`, `invTwo` (§4; D3) | 400 | WeylTop, DigitSumCore.Dist, DigitSumCore.Fourier |
| `Local` | `flow`, `mu`, `philow`, `g10`; the factorisation D4; envelope, its sum, ρ, Lipschitz (§3; D4) | 280 | DigitSumCore.Envelope |
| `Expand` | `Flow`, `FlowM`, `Delta10`, `Z10`, `chi10`, `chiM10`; the two expansions, `cong_char`, `norm_Z10_le_one`, `chi_sub10` (§2; D2) | 380 | Basic, Local, DigitSumCore.Model |
| `Transfer` | `transfer10` (Lemma 6.1; D2) | 230 | Expand, Weyl2 |
| `Compare` | `Hyp10`, `eta10`, `Ebig10`; `shells_abs`, `mid_bound10`, `level_mass10`, `big_sum10`, `compare10`, `chi_compare` (§5–§7; D5, D6) | 750 | Transfer, DigitSumCore.Arc, DigitSumCore.Smooth |
| `Invert` | `qmod10`, `inversion10` (§8, first half; D7) | 280 | Expand |
| `Binom` | `central_sq`, `choose_ratio`, `choose_near_central` (Lemmas 8.1, 8.2; D8) | 150 | Mathlib |
| `Params` | `G10`, `T10`, `stabIndex_two_pow`, `G10_pow_le`, `hyp10`, `eadd10` (§9) | 430 | Compare, DigitSumCrude.Params |
| `Main` | `card_cong_lower`, `qmod_lower`, `final_arith`, `main10`, `conj10_holds` | 280 | Bridge, Weyl2, Params, Invert, Binom (core `Residue` through `Params`) |
| `Check` | `#print axioms Conj10.conj10_holds` | 5 | Main |

Total ≈ 3,700 lines. For comparison, the core's `Compare` is 770 lines, `Model` 426, `Transfer` 136, the crude
`Params` 409.

### 2.3 Dependency graph and what runs in parallel

```
DigitSumCore ─ Basic ─┬─ Bridge ─────────────────────────────────────────────┐
                      ├─ Local ─ Expand ─┬─ Transfer ─ Compare ─ Params ─────┤
                      │                  └─ Invert ──────────────────────────┼─ Main ─ Check
WeylTop ─ Weyl2 (def InvTwo) ───────────── (into Transfer; `invTwo` into Main)│
Mathlib ─ Binom ─────────────────────────────────────────────────────────────┘
```

`Compare`, `Transfer` and `Params` take the two-coefficient theorem as a hypothesis `hW : InvTwo a e c f` for abstract
exponents (as the core takes `InvTop`); only `Main` applies `invTwo`. After the skeleton (S0) every module compiles
against the statements of its imports, so any two modules can be proved at the same time. Natural pairs:
{Bridge} ∥ {Weyl2}; {Local, Expand} ∥ {Transfer}; {Compare} ∥ {Invert, Binom}; {Params} ∥ {Main}.

## 3. Reuse, decided ingredient by ingredient

"Core" names are in namespace `DigitSum` (package `digitsum-crude`), `WeylTop` names in `WeylTop`; every statement
quoted was read in the source (`LEANC/digitsum-crude/DigitSumCore/*.lean`, `LEANC/weyl-top/WeylTop/*.lean`).

| ingredient of the written proof | decision | Lean |
|---|---|---|
| §0 the Lean target | new, §1 | `Bridge`, `Main.conj10_holds` |
| Lemma 1.1 (I_b is an interval; the lengths are constant) | **new** (D1); the core's `PolySize` is about one polynomial and `Nat.digits` of its value at the end point, not about a sum of two lengths | `I_structure` |
| Lemma 1.2 (classes modulo b − 1: M_r, n₁(r), b^{w_e} ≤ …M_r^e) | **dropped** (D2). What remains: `Setup.s2`, `Setup.s3`, `Setup.hN` (inside `I_structure`), and \|A_b\| ≥ M/(2b) | `card_cong_lower` from core `count_res_bound` |
| Lemma 2.1 (transform of a digit product, inversion) | **reused as is**: core `digitProd_inversion {b w N} (hb : 2 ≤ b) (hN : N < b ^ w) (f : ℕ → ℕ → ℂ)`; it is generic in the local functions `f i a` | `lowc_expansion`, `lowcE_expansion` |
| §2.2, §2.3 (χ, χ_mod, Z) | **new**: the core's `chi`, `chiJ`, `Zc`, `chi_expansion` are stated for `dsum` of one `ℤ[X]` value; here two powers, the indicator, and the congruence | `Expand` |
| Lemma 3.1 (envelope g, G ≤ 2 ln b + 4) | **reused through D4**: core `cell` (base b), then `norm_phi_le_env` and `sum_env_le` in base b/2 at centre c = 0 | `norm_phihalf_le_g`, `sum_g10_le`, `norm_Flow_le`, `norm_FlowM_le` |
| Lemma 3.2 (ρ) | **reused through D4**: core `norm_phi_le_rho {b t} (hb : 10 ≤ b) (ht : 1 / (3 * (b:ℝ)) ≤ distInt t) : ‖phi b t‖ ≤ 24 / 25` in base b/2 | `norm_phihalf_le_rho` |
| Lemma 3.3 (Lipschitz) | **new, 15 lines** from the identity of D4 (the core's `norm_phi_sub_le` is not needed) | `norm_philow_sub_le` |
| Lemma 4.1 (Vinogradov-type), Lemma 4.2 (van der Corput) | inside `WeylTop` (`vinogradov`, `van_der_corput`); not called by `Conj10` | — |
| Lemma 4.3 (Abel summation) | **new, 25 lines** from Mathlib `Finset.sum_range_by_parts` | `abel_bound` |
| Proposition 4.4 (W2: both coefficients of a quadratic sum) | **not needed**: Step 4 of 4.5 uses only the top coefficient, which is `WeylTop.invTop 2` | — |
| Proposition 4.5 (W3: γ₃ and γ₂) | **new** (D3), from `WeylTop.invTop 3`, `WeylTop.invTop 2`, `expo_table` | `invTwo : InvTwo 257 84 707 232` |
| Lemma 5.1 (arc mass, both forms) | **reused as is**: core `arc_mass`, `arc_mass_full` (weights `g : ℕ → ℕ → ℝ` arbitrary in [0, 1] with `∑ a ∈ range b, g i a ≤ G`; constant 2), with `g i a := g10 b a`; applied once per coordinate, the product over (h₂, h₃) by `Finset.sum_product`, `Finset.sum_mul_sum` | `level_mass10`, `big_sum10` |
| Lemma 6.1 (transfer) | **new** (D2): the core's `transfer` is for `PolyData`/`Zc` and one coefficient | `transfer10` |
| Lemma 6.2 (dyadic / non-dyadic) | **reused** (D5): core `BSmooth`, `StabIndex`, `smooth_stab`, `not_smooth_recur` with `J = 0` (`xJ b 0 = 0`); new: a 10-line `stabIndex_two_pow` | `mid_bound10` |
| §7.1 (small sums, dyadic layers) | the summation is **new and abstract** (D6); the core's `shells` is stated for `Zc`/`Delta`, its `shell_point` is `private` | `shells_abs`, `level_mass10` |
| §7.2 (large sums) | **new**, on the model of the core's `mid_smooth`, `mid_none`, `big_sum`; reused: core `norm_prod_sub_prod_le`; restated (private in the core): `prod_le_pow_of_blocks` | `mid_bound10`, `big_sum10` |
| Proposition 7.3 | **new** | `compare10`, `chi_compare` |
| §8 inversion by ∫₀¹ | **new** (D7), from core `coeff_extract` | `inversion10` |
| Lemma 8.1 (Wallis), Lemma 8.2 | **new** (D8), elementary; Mathlib: `Nat.succ_mul_centralBinom_succ`, `Nat.centralBinom_eq_two_mul_choose`, `Nat.choose_succ_right_eq` | `central_sq`, `choose_ratio`, `choose_near_central` |
| §9 (B1)–(B3) | **new**; reused: core `G_pow_le`, crude `threshold_nat`, `log_le_G`, `rho_pow` | `Params` |

**Which core lemmas are generic and which are tied to the digit-sum character** (the brief's question).

- Generic, used unchanged: `digit`, `digit_lt`, `digit_succ`; all of `Dist`; `sum_ee_div`, `sum_digitProd`,
  `digitProd_transform`, `digitProd_inversion`, `coeff_extract` (`Fourier`); `cell` (`Envelope`); `rat_sep`,
  `arc_close`, `arc_mass`, `arc_mass_full` (`Arc`); `InArc`, `QT`, `VT`, `pT`, `sT` (`Basic`); `BSmooth`, `StabIndex`,
  `den_dvd_of_mul_eq`, `smooth_stab`, `not_smooth_recur` (`Smooth`); `norm_prod_sub_prod_le`, `rho_pow` (`Phi`);
  `ee_sum` (`Uniform`); `G_pow_le` (`Compare`); `count_res_bound` (`Residue`); `threshold_nat`, `log_le_G`,
  `four_mul_le_two_pow` (`DigitSumCrude.Params`).
- Stated for the digit-sum character e(θ·digit), i.e. for `phi b (t − c)`: `norm_phi_le_env`, `sum_env_le`,
  `norm_phi_le_rho`, `norm_phi_le_one`, `phi_add_int`. **They are not redone:** D4 writes the indicator's local factor
  as `phi (b/2) t` times a factor of modulus ≤ 1, so these lemmas are applied in base b/2 at c = 0.
- Stated for one polynomial `P : ℤ[X]` with `PolyData`, `Zc`, `Fhat`, `FhatJ`, `Delta`, `chi`, `chiJ`: all of
  `Transfer`, `Model`, `Compare` (except `G_pow_le`), `Generic`, `PolySize`, and everything in `DigitSumCrude` on the
  law `U` of a digit sum. **They are redone in `Conj10`, not generalised.** Reason: the frequency is a pair (h₂, h₃),
  Z couples the two powers, and the model replaces the middle factors by a constant μ times `phi b` instead of a sum
  over J; a common generalisation would need a new abstraction layer under an audited package for a saving of about
  250 lines (`shells`, parts of `level_mass` and `big_sum`). The one piece worth generalising, the shell summation, is
  done abstractly in `Conj10.shells_abs` (any index type, any weights); if `LEANC` is revised later, the core's
  `shells` can be re-proved from it.
- `private` in the core, hence restated in `Conj10` (a few lines each): `norm_ee_sub_le` (`Phi`), `shell_point`,
  `prod_le_pow_of_blocks` (`Compare`), `den_le_of_mul_eq` (`Transfer`; use the public `den_dvd_of_mul_eq` and
  `Nat.le_of_dvd`).

## 4. Departures from the written proof, proved in full

Notation: e(x) = `ee x`, ‖x‖ = `distInt x`; b ≥ 2; for a real x and a natural N, digit_i(N) = `digit b i N`.

### D1. I_b through sixth powers (replaces Lemma 1.1 and the notation β_t, L, t)

**Statement.** Let b ≥ 64 with b mod 5 ≠ 1, w₂ := ⌊(2b + 3)/5⌋, w₃ := b − w₂, u := max(3w₂ − 3, 2w₃ − 2),
v := min(3w₂, 2w₃). Then (a) 3w₂ − 2w₃ ∈ {−1, 0, 1, 2}; hence u + 1 ≤ v, v ≥ 3w₂ − 2 and v ≥ 2w₃ − 1.
(b) For every natural n: ℓ(n²) = w₂ and ℓ(n³) = w₃ ⟺ b^u ≤ n⁶ < b^v. (c) If ℓ(n²) + ℓ(n³) = b then ℓ(n²) = w₂ and
ℓ(n³) = w₃. (d) With N₁ := min{n : b^u ≤ n⁶}, N₂ := min{n : b^v ≤ n⁶} and M := N₂ − N₁: I_b = [N₁, N₂), N₂ ≥ 2N₁ − 1,
N₁ ≥ 2, and `Setup b w₂ w₃ N₁ M` holds.

**Proof.** (a) 5 ∤ 2b + 3 (as b ≢ 1 mod 5), so 2b − 1 ≤ 5w₂ ≤ 2b + 2, and 3w₂ − 2w₃ = 5w₂ − 2b. The four cases give
(u, v) = (3w₂−1, 3w₂), (3w₂−2, 3w₂), (3w₂−3, 3w₂−1), (3w₂−3, 3w₂−2). (In Lean: compiled as `structure_arith`,
Appendix B: a case split on b mod 5 and then `omega`, which accepts `max`/`min`; `omega` alone fails.)

(b) For x ≥ 0 and w ≥ 1: ℓ(x) = w ⟺ b^{w−1} ≤ x < b^w (`Nat.lt_digits_length_iff`, `Nat.digits_length_le_iff`).
Raising to the third, resp. second, power is strictly monotone (`Nat.pow_le_pow_iff_left`, `Nat.pow_lt_pow_iff_left`),
so b^{w₂−1} ≤ n² < b^{w₂} ⟺ b^{3w₂−3} ≤ n⁶ < b^{3w₂} and b^{w₃−1} ≤ n³ < b^{w₃} ⟺ b^{2w₃−2} ≤ n⁶ < b^{2w₃}; two lower
bounds b^x ≤ y, b^{x′} ≤ y amount to b^{max(x,x′)} ≤ y, two upper bounds to y < b^{min}. (w₂, w₃ ≥ 1 as b ≥ 64.)

(c) Put ℓ₂ := ℓ(n²), ℓ₃ := ℓ(n³), ℓ₂ + ℓ₃ = b ≥ 64. Then n ≠ 0, so ℓ₂, ℓ₃ ≥ 1, b^{ℓ₂−1} ≤ n² < b^{ℓ₂} and
b^{ℓ₃−1} ≤ n³ < b^{ℓ₃}. Hence b^{3ℓ₂−3} ≤ n⁶ < b^{2ℓ₃} and b^{2ℓ₃−2} ≤ n⁶ < b^{3ℓ₂}, so 3ℓ₂ − 3 < 2ℓ₃ and
2ℓ₃ − 2 < 3ℓ₂ (`Nat.pow_lt_pow_iff_right`). With ℓ₃ = b − ℓ₂: 2b − 1 ≤ 5ℓ₂ ≤ 2b + 2, and since b mod 5 ≠ 1 the only
multiple of 5 in that range is 5w₂ (compiled: case split on b mod 5, then `omega`; Appendix B).

(d) n ↦ n⁶ is monotone, so {n : b^u ≤ n⁶} = [N₁, ∞) and {n : n⁶ < b^v} = [0, N₂) (`Nat.find_min'`, `Nat.find_min`);
with (b), (c) and his `mem_lengthRoots`: n ∈ I_b ⟺ N₁ ≤ n < N₂. Since b^u > 1 (u ≥ 1), N₁ ≥ 2, and (N₁ − 1)⁶ < b^u by
minimality. If N₂ ≤ 2N₁ − 2 then b^v ≤ N₂⁶ ≤ 64(N₁ − 1)⁶ < 64b^u ≤ b^{u+1} ≤ b^v, impossible; so N₂ ≥ 2N₁ − 1, i.e.
M ≥ N₁ − 1 ≥ 1: `hM`, `hN`. `r2`, `r3`: for t < M, n = N₁ + t < N₂, so n⁶ < b^v ≤ b^{3w₂}, b^{2w₃}, i.e. n² < b^{w₂},
n³ < b^{w₃}. `s2`: N₂ = N₁ + M ≤ 2M + 1 ≤ 3M, so b^v ≤ N₂⁶ ≤ 729M⁶ ≤ b²M⁶ (b² ≥ 4096); with v ≥ 3w₂ − 2,
b^{3w₂} ≤ b²·b^v ≤ b⁴M⁶ ≤ (b²M²)³, so b^{w₂} ≤ b²M². `s3`: with v ≥ 2w₃ − 1, b^{2w₃} ≤ b·b^v ≤ b³M⁶ ≤ (b²M³)², so
b^{w₃} ≤ b²M³. `hw`, `hw2`, `hw3` are linear in b (`omega`: 3w₂ ≥ (6b − 3)/5 ≥ b and 3w₃ ≥ (9b − 9)/5 ≥ b). ∎

[bc §1]: for 4 ≤ b ≤ 20 his `I b`, by brute force over his range, equals {n : b^u ≤ n⁶ < b^v} = [N₁, N₂), with constant
lengths (w₂, w₃), and is empty when b mod 5 = 1. [bc §1b]: every field of `Setup` and N₂ ≥ 2N₁ − 1, in exact integers,
for 275 bases 64 ≤ b ≤ 2099 (all b < 400 with b mod 5 ≠ 1, and 2⁹, 2¹⁰, 2¹¹, 777, 1000, 2099); (a) for b < 10⁵.

Compared with Lemma 1.1: no real numbers β_i = b^{L−i/…}, no case split on t = b − (5L − 3), and the facts of
Lemma 1.2 that are still needed (`s2`, `s3`) come with constant b² instead of 16b³, 64b⁴.

### D2. The congruence by additive characters (replaces Lemma 1.2 and the first half of Lemma 6.1)

Let `Setup b w₂ w₃ N₁ M` hold, b ≥ 2, q := b − 1, n_t := N₁ + t, X_t := n_t² + n_t³, A := {t < M : q | X_t}
(= `(range M).filter (Cong b N₁)`), α₂ := h₂/b^{w₂}, α₃ := h₃/b^{w₃}.

**D2.1 (expansion).** For every θ and every D with 2D ≤ w₂, w₃:

  Σ_{t∈A} e(θS(n_t)) − Σ_{t∈A} μ^{b−4D}e(θS_edge(n_t)) = (1/q)·Σ_{j<q} M·Σ_{h₂<b^{w₂}} Σ_{h₃<b^{w₃}} Δ(h)·Z_j(h),
  Z_j(h) := (1/M)·Σ_{t<M} e(j·X_t/q + α₂n_t² + α₃n_t³),  Δ(h) := F̂₂(h₂)F̂₃(h₃) − F̂₂^m(h₂)F̂₃^m(h₃).

*Proof.* [q | X] = (1/q)Σ_{j<q} e(jX/q) (core `sum_ee_div`). By Lemma 2.1 (`digitProd_inversion`; n_t² < b^{w₂},
n_t³ < b^{w₃} by `r2`, `r3`), e(θ·#{i < w : digit_i(N) < b/2}) = Σ_{h<b^w} F̂(h)e(hN/b^w) with F̂(h) = ∏_{i<w} φ_θ(bⁱh/b^w)
(the local functions are f_i(a) = e(θ[a < b/2])), and μ^{w−2D}e(θ·#{i edge : digit_i(N) < b/2}) = Σ_h F̂^m(h)e(hN/b^w)
(local functions e(θ[a < b/2]) at edge positions, the constant μ at the w − 2D middle positions, whose transform is
μ·φ₁^{(b)}). Multiply the two expansions (w₂ + w₃ = b gives μ^{w₂−2D}μ^{w₃−2D} = μ^{b−4D}), multiply by the character
average, sum over t < M and exchange the finite sums. ∎ [bc §2] checks the identity numerically at b = 6.

**D2.2 (transfer).** Let T ≥ 1 and suppose the two-coefficient theorem `InvTwo a e c f` (D3). If |Z_j(h)| ≥ 1/T for
some j ∈ ℕ, then for e′ ∈ {2, 3} there is a rational r with denominator ≤ 2^a·b·T^e and
|α_{e′} − r| ≤ 2^{c+3}b²T^f·b^{−w_{e′}}; that is, `InArc b w₂ (QT b a e 1 T) (VT b (c+2) f 2 T) h₂` and the same for
(w₃, h₃).

*Proof.* Put β₂ := j/q + α₂, β₃ := j/q + α₃. The phase is β₂n² + β₃n³ with n = N₁ + t, a cubic polynomial in t with
coefficients γ₃ = β₃, γ₂ = β₂ + 3N₁β₃, γ₁ = 2N₁β₂ + 3N₁²β₃, γ₀ = N₁²β₂ + N₁³β₃ [bc §5]. So `weyl 3 γ M` = M·Z_j(h)
and |weyl| ≥ (1/T)·M. `InvTwo` with δ = 1/T: some Q ≥ 1, Q ≤ 2^aT^e, has ‖Qγ₃‖ ≤ E·M⁻³ and ‖Qγ₂‖ ≤ E·M⁻²,
E := 2^cT^f. Then ‖Qβ₃‖ ≤ E·M⁻³, and Qβ₂ = Qγ₂ − 3N₁·Qγ₃ gives
‖Qβ₂‖ ≤ ‖Qγ₂‖ + 3N₁‖Qγ₃‖ ≤ E·M⁻²(1 + 3N₁/M) ≤ 7E·M⁻² (N₁ ≤ M + 1 and M ≥ 1 give 3N₁/M ≤ 6).
For e′ ∈ {2, 3} let z := round(Qβ_{e′}) and r := (z·q − Q·j)/(Q·q) ∈ ℚ; its denominator divides Qq ≤ 2^aT^e·b, and
α_{e′} − r = (Qβ_{e′} − z)/Q, so |α_{e′} − r| ≤ ‖Qβ_{e′}‖ ≤ 7E·M^{−e′} ≤ 7E·b²·b^{−w_{e′}} by `s2`, `s3`
(b^{w} ≤ b²M^{e′}). 7·2^c ≤ 2^{c+3} = the power of two in `VT b (c+2) f 2 T`. ∎

**D2.3 (what it costs).** The comparison is made for each j separately (§5.4–5.6: |Σ_h Δ(h)Z_j(h)| ≤ E_tot for
every j), so the left side of D2.1 is at most M·E_tot in modulus, while the main term is proportional to |A|. Since A
contains every t with n_t ≡ 0 (mod q), |A| ≥ M/q − 1 ≥ M/(2b) as soon as M ≥ 2b (core `count_res_bound`;
M ≥ b² by `s2` and w₂ ≥ 6). So the relative error is 2b·E_tot·(4√b), which is why E_tot ≤ b⁻² is asked (§5.7).

### D3. The two top coefficients of a cubic Weyl sum from Theorem A (replaces §4)

```lean
def InvTwo (a e c f : ℕ) : Prop :=
  ∀ (γ : ℕ → ℝ) (M : ℕ), 1 ≤ M → ∀ δ : ℝ, 0 < δ → δ ≤ 1 → δ * M ≤ ‖weyl 3 γ M‖ →
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ a * δ⁻¹ ^ e ∧
      distInt (Q * γ 3) ≤ 2 ^ c * δ⁻¹ ^ f * ((M : ℝ)⁻¹) ^ 3 ∧
      distInt (Q * γ 2) ≤ 2 ^ c * δ⁻¹ ^ f * ((M : ℝ)⁻¹) ^ 2
theorem invTwo : InvTwo 257 84 707 232
```

(`weyl d γ M = ∑ m ∈ range M, ee (∑ i ∈ range (d + 1), γ i * (m : ℝ) ^ i)` is `WeylTop.weyl`.)

**Two auxiliary lemmas.** (P) *A Q-periodic function is a combination of Q characters.* If Q ≥ 1 and f : ℕ → ℂ satisfies
f(m) = f(m mod Q) and |f| ≤ 1, then with c_l := (1/Q)Σ_{v<Q} f(v)e(−lv/Q) (so |c_l| ≤ 1),
f(m) = Σ_{l<Q} c_l·e(lm/Q) for every m. *Proof.* Σ_l c_l e(lm/Q) = (1/Q)Σ_{v<Q} f(v)Σ_{l<Q} e(l(m − v)/Q)
= Σ_{v<Q} f(v)[Q | m − v] = f(m mod Q) (core `sum_ee_div`; for v < Q, Q | m − v ⟺ v = m mod Q). ∎
(A) *Abel summation.* If |Σ_{u<U} x_u| ≤ X for every U ≤ n, |y_u| ≤ 1 and Σ_{u<n−1}|y_{u+1} − y_u| ≤ V, then
|Σ_{u<n} y_u x_u| ≤ X(1 + V). *Proof.* `Finset.sum_range_by_parts`:
Σ_{u<n} y_u x_u = y_{n−1}·Σ_{u<n} x_u − Σ_{u<n−1}(y_{u+1} − y_u)·Σ_{i<u+1} x_i. ∎ [bc §4] tests both.

**Proof of `invTwo`.** Let X := δ⁻¹ ≥ 1, P(m) := γ₀ + γ₁m + γ₂m² + γ₃m³, S := Σ_{m<M} e(P(m)), |S| ≥ δM.

*Step 1.* `invTop 3` with `expo 3 = (31, 10, 74, 26)`: some Q₃ ≥ 1, Q₃ ≤ 2³¹X¹⁰, has ‖Q₃γ₃‖ ≤ 2⁷⁴X²⁶M⁻³.

*Step 2 (the periodic factor).* Let z := round(Q₃γ₃), ν := Q₃γ₃ − z, |ν| = ‖Q₃γ₃‖. Then γ₃m³ = z·m³/Q₃ + (ν/Q₃)m³.
f(m) := e(z·m³/Q₃) is Q₃-periodic (m³ ≡ (m mod Q₃)³ mod Q₃, so the two phases differ by an integer), |f| = 1. By (P),
e(P(m)) = Σ_{l<Q₃} c_l·y_m·x_m^{(l)} with y_m := e((ν/Q₃)m³) and x_m^{(l)} := e(γ₀ + (γ₁ + l/Q₃)m + γ₂m²). Summing
over m < M: δM ≤ |S| ≤ Σ_{l<Q₃}|Σ_{m<M} y_m x_m^{(l)}|, so some l < Q₃ has |Σ_{m<M} y_m x_m^{(l)}| ≥ δM/Q₃.

*Step 3 (Abel).* |y_{m+1} − y_m| ≤ 2π(|ν|/Q₃)((m+1)³ − m³) (|e(u) − e(v)| ≤ 2π|u − v|), so
V := Σ_{m<M−1}|y_{m+1} − y_m| ≤ 2π|ν|(M − 1)³/Q₃ ≤ 2π|ν|M³ ≤ 2π·2⁷⁴X²⁶ (a formaliser may bound each term by
6π|ν|M²/Q₃ instead: (m+1)³ − m³ ≤ 3M²; then V ≤ 6π·2⁷⁴X²⁶). In both cases 1 + V ≤ 2⁷⁹X²⁶ (1 + 6π·2⁷⁴ ≤ 2⁷⁹).
Let Π := max_{U≤M}|Σ_{m<U} x_m^{(l)}|, attained at U. By (A), δM/Q₃ ≤ Π(1 + V), so
Π ≥ M/(X·Q₃·2⁷⁹X²⁶) ≥ M/(2¹¹⁰X³⁷) > 0. In particular U ≥ 1.

*Step 4 (the quadratic sum).* Σ_{m<U} x_m^{(l)} = `weyl 2 γ' U` with γ′ := (γ₀, γ₁ + l/Q₃, γ₂). Put δ₁ := Π/U ∈ (0, 1]
(Π ≤ U trivially). `invTop 2` with `expo 2 = (6, 2, 16, 6)`: some Q₂ ≥ 1, Q₂ ≤ 2⁶δ₁⁻², has ‖Q₂γ₂‖ ≤ 2¹⁶δ₁⁻⁶U⁻².
With Y := M/Π ≤ 2¹¹⁰X³⁷ and U ≤ M: δ₁⁻¹ = U/Π ≤ Y, so Q₂ ≤ 2⁶Y² ≤ 2²²⁶X⁷⁴; and δ₁⁻⁶U⁻² = U⁴/Π⁶ ≤ M⁴/Π⁶ = Y⁶M⁻², so
‖Q₂γ₂‖ ≤ 2¹⁶Y⁶M⁻² ≤ 2⁶⁷⁶X²²²M⁻².

*Step 5.* Q := Q₂Q₃ ≤ 2²⁵⁷X⁸⁴. ‖Qγ₂‖ ≤ Q₃‖Q₂γ₂‖ ≤ 2³¹X¹⁰·2⁶⁷⁶X²²²M⁻² = 2⁷⁰⁷X²³²M⁻² (‖nx‖ ≤ n‖x‖ for natural n).
‖Qγ₃‖ ≤ Q₂‖Q₃γ₃‖ ≤ 2²²⁶X⁷⁴·2⁷⁴X²⁶M⁻³ = 2³⁰⁰X¹⁰⁰M⁻³ ≤ 2⁷⁰⁷X²³²M⁻³. ∎

[bc §4] recomputes the exponent arithmetic: (79, 27) after Step 3 before dividing by Q₃, (110, 37) after;
(226, 74) and (676, 222) in Step 4; (257, 84), (707, 232), (300, 100) in Step 5.

Compared with PROOF §4: no W2 for both coefficients, no residue classes v mod q′ with their own lengths U_v and
polynomials p_v (the Fourier expansion (P) keeps the range [0, M) and the coefficient γ₂ itself, where the written
proof gets q′²γ₂), no "Q = 1 works when M is small" case (the case split is inside `invTop`). The exponents are of the
same size as the written (240, 78, 711, 232).

### D4. The local factor of the low-half indicator through base b/2 (replaces the proofs of Lemmas 3.1–3.3)

Let b be even, b′ := b/2, f_θ(a) := e(θ) if a < b′, 1 otherwise (`flow`), μ := (1 + e(θ))/2 (`mu`),
φ_θ(t) := (1/b)Σ_{a<b} f_θ(a)e(−at) (`philow b θ t`), and φ^{(n)}(t) := (1/n)Σ_{a<n} e(−at) (core `phi n t`).

**Identity.** φ_θ(t) = φ^{(b′)}(t)·(e(θ) + e(−b′t))/2, and φ^{(b)}(t) = φ^{(b′)}(t)·(1 + e(−b′t))/2.
*Proof.* Σ_{a<b} f_θ(a)e(−at) = e(θ)Σ_{a<b′} e(−at) + Σ_{a<b′} e(−(a + b′)t) = (e(θ) + e(−b′t))·Σ_{a<b′} e(−at), and
1/b = (1/b′)(1/2). The second identity is the case θ = 0. ∎

**Consequences.** (i) |φ_θ(t)| ≤ |φ^{(b′)}(t)| and |μφ^{(b)}(t)| ≤ |φ^{(b′)}(t)| (|e(θ) + e(·)| ≤ 2, |μ| ≤ 1,
|1 + e(·)| ≤ 2). (ii) φ_θ(t) − μφ^{(b)}(t) = φ^{(b′)}(t)·(e(θ) − 1)(1 − e(−b′t))/4
[(e(θ) + E) − (1 + e(θ))(1 + E)/2 = (e(θ) − 1)(1 − E)/2], so |φ_θ(t) − μφ^{(b)}(t)| ≤ 1·2·2πb′|t|/4 = πb|t|/2 ≤ πb|t|
(Lemma 3.3). (iii) *Envelope.* If a < b and t − z ∈ [a/b, (a + 1)/b) for an integer z, then with a′ := ⌊a/2⌋ < b′,
a′/b′ = 2a′/b ≤ a/b and (a + 1)/b ≤ (2a′ + 2)/b = (a′ + 1)/b′, so t − z lies in the base-b′ cell of a′ and the core's
`norm_phi_le_env` (base b′ ≥ 2, centre c = 0) gives |φ^{(b′)}(t)| ≤ `env b' 0 a'` =: g(a) (`g10 b a`). 0 ≤ g ≤ 1, and
Σ_{a<b} g(a) = 2Σ_{a′<b′} `env b' 0 a'` ≤ 2(ln b′ + 4) ≤ 2(ln b + 4) (core `sum_env_le`). (iv) *ρ.* If b′ ≥ 10 and
‖t‖ ≥ 1/(b + 1) − 1/b³, then ‖t‖ ≥ 2/(3b) = 1/(3b′) [since 1/(b + 1) − 2/(3b) = (b − 2)/(3b(b + 1)) ≥ 1/b³ ⟺
b²(b − 2) ≥ 3(b + 1), true for b ≥ 4], so the core's `norm_phi_le_rho` gives |φ^{(b′)}(t)| ≤ 24/25, and by (i) both
|φ_θ(t)| and |μφ^{(b)}(t)| are ≤ 24/25. ∎

[bc §3] checks the two identities, (i), (ii), (iii) on a grid for b ∈ {4, …, 1024}, (iv) for b ∈ [20, 4096] (the
supremum found is 0.671), and the scalar inequality of (iv) for 4 ≤ b ≤ 20000 (it fails at b = 3).

Compared with PROOF §3: the envelope is the core's γ(min(a′, b′ − a′)) at the base-b/2 digit, with sum
≤ 2 ln b + 8 instead of 2 ln b + 4; ρ = 24/25 = 0.96 as written, but from the core's lemma with threshold 2/(3b)
instead of 1/(3b); no trigonometric inequality is proved in `Conj10`.

### D5. Dyadic and non-dyadic rationals through the core's `BSmooth` (replaces Lemma 6.2)

For b = 2ᵏ a rational r is dyadic iff `BSmooth b r` (its denominator divides a power of b). The core's lemmas are
stated for `r - xJ b J` with `xJ b J = J/(b − 1)`; take J = 0 (`xJ b 0 = 0`, by `simp [xJ]`):

- `smooth_stab (hb : 2 ≤ b) (hS : StabIndex b K Λ) (hr : r.den ≤ b ^ K) (h : BSmooth b (r - xJ b J)) (hi : Λ ≤ i) :
  ∃ z : ℤ, (b : ℚ) ^ i * (r - xJ b J) = z` is Lemma 6.2 (a) once `StabIndex b K Λ` is known;
- **`stabIndex_two_pow (k K : ℕ) : StabIndex (2 ^ k) K K`** (new): a divisor δ ≤ (2ᵏ)^K of a power of 2ᵏ is 2^v
  (`Nat.dvd_prime_pow Nat.prime_two`, after `← pow_mul`) with 2^v ≤ 2^{kK}, so v ≤ kK and δ | 2^{kK} = (2ᵏ)^K. For
  Λ ≥ K: `StabIndex b K K → StabIndex b K Λ` because b^K | b^Λ (state `stabIndex_mono` or prove `hLam` directly);
- `not_smooth_recur (hb : 2 ≤ b) (hr : r.den ≤ b ^ K) (h : ¬ BSmooth b (r - xJ b J)) (i₀ : ℕ) :
  ∃ i, i₀ ≤ i ∧ i ≤ i₀ + K + 1 ∧ 1 / ((b : ℝ) + 1) ≤ distInt ((b : ℝ) ^ i * ((r - xJ b J : ℚ) : ℝ))` is Lemma 6.2 (b)
  with threshold 1/(b + 1) in place of 1/(2b) and K + 2 consecutive indices in place of K + 1.

With D4 (iv) the threshold 1/(b + 1) − 1/b³ is what a middle position needs (the perturbation bⁱ(α − r) is ≤ b⁻³ in
modulus there, §5.6). Nothing is proved again. [bc §10] tests both statements for b = 2, 4, 8, 16 and small K.

### D6. The small frequencies: one abstract lemma, natural-number levels

```lean
theorem shells_abs {ι : Type*} (S : Finset ι) (Δ z : ι → ℝ) (hΔ : ∀ h, 0 ≤ Δ h)
    (T : ℕ → ℕ) (hT : StrictMono T) (hT0 : 1 ≤ T 0) (Lv : ℕ → ℝ)
    (hlev : ∀ j, ∑ h ∈ S.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ z h), Δ h ≤ Lv j)
    (E : ℝ) (hE : ∀ J, ∑ j ∈ range J, Lv j / (T j : ℝ) ≤ E) :
    ∑ h ∈ S.filter (fun h => z h < 1 / (T 0 : ℝ)), Δ h * z h ≤ E
```

**Proof.** (i) *One point* (the core's private `shell_point`, to be restated): if 0 < T_j for all j, z < 1/T₀ and
1/T_J ≤ z, then z ≤ Σ_{j<J} [1/T_{j+1} ≤ z]/T_j. Induction on J: J = 0 is impossible (z < 1/T₀ ≤ z); for J + 1, if
1/T_J ≤ z use the induction hypothesis and add a non-negative term; if z < 1/T_J the new term is 1/T_J > z and the
old ones are ≥ 0. (ii) Let S′ := {h ∈ S : z_h < 1/T₀} and J := sup_{h∈S′}⌈1/z_h⌉ (0 if empty; ⌈1/z⌉₊ := 0 for z ≤ 0).
T strictly increasing in ℕ gives T_J ≥ J. For h ∈ S′ with z_h > 0: 1/z_h ≤ ⌈1/z_h⌉ ≤ J ≤ T_J, so 1/T_J ≤ z_h and (i)
applies; for z_h ≤ 0 the bound z_h ≤ Σ_{j<J}[…]/T_j holds because the right side is ≥ 0. Multiply by Δ_h ≥ 0, sum
over h ∈ S′ and exchange: Σ_{h∈S′} Δ_h z_h ≤ Σ_{j<J} (1/T_j)·Σ_{h∈S′, 1/T_{j+1} ≤ z_h} Δ_h ≤ Σ_{j<J} Lv_j/T_j ≤ E
(the inner sum is over a subset of the set in `hlev`, terms ≥ 0; so Lv_j ≥ 0 is not needed as a hypothesis). ∎
[bc §8] tests the lemma on random instances.

This is the core's D4 (`shells`) with the index set, the weights and the level bound abstracted. It is applied with
ι = ℕ × ℕ, S = `range (b^w₂) ×ˢ range (b^w₃)`, Δ = ‖`Delta10`‖, z = ‖`Z10 … j`‖, T_j = (b³2ʲ)²,
Lv_j = 8G^{2(p_{j+1}+s_{j+1})} (§5.5). The written proof's layers T_j = b³2ʲ with a real exponent κ ≤ 1/3 become
squares so that √T_j is a natural number and only natural powers occur; the arc lemma is the core's (constant 2
instead of 4); the fall-back "Σ_h Γ = G^w ≤ G^{p+s} when p + s > w" is inside the core's `arc_mass_full`.

### D7. Inversion without an integral (replaces the first lines of "Proof of the theorem" in §8)

Let w₂ + w₃ = b, 4D ≤ b, N′ := b − 4D, A := {t < M : `Cong b N₁ t`}, χ(θ) := Σ_{t∈A} e(θS_t) (`chi10`; S_t = `Scnt`,
0 ≤ S_t ≤ b), χ_mod(θ) := Σ_{t∈A} μ(θ)^{N′}e(θS^edge_t) (`chiM10`; 0 ≤ S^edge_t ≤ 4D). Define for v ∈ ℕ

  q(v) := Σ_{t∈A} [S^edge_t ≤ v]·C(N′, v − S^edge_t)/2^{N′}   (`qmod10`; C(N′, y) = 0 for y > N′).

**Claim.** If |χ(θ) − χ_mod(θ)| ≤ E for every real θ, then |#{t ∈ A : S_t = s} − q(s)| ≤ E for every s ≤ b.

*Proof.* χ(θ) = Σ_{v≤b} c_v e(θv) with c_v := #{t ∈ A : S_t = v} (group by the value). By the binomial theorem
μ(θ)^{N′} = 2^{−N′}Σ_{y≤N′} C(N′, y)e(θy), so χ_mod(θ) = Σ_{t∈A} Σ_{y≤N′} 2^{−N′}C(N′, y)e(θ(S^edge_t + y))
= Σ_{v≤b} q(v)e(θv) (S^edge_t + y ≤ 4D + N′ = b; for fixed t, v = S^edge_t + y runs over [S^edge_t, S^edge_t + N′], and
outside it the summand of q(v) vanishes). With n := b + 1 and θ = k/n, k < n: |Σ_{v<n}(c_v − q(v))e(kv/n)| ≤ E, and the
core's `coeff_extract n (c := fun v => c_v − q v) E` gives |c_s − q(s)| ≤ E for s < n. ∎

This is the core's D1 (`inversion`) for the binomial law instead of the law U of a digit sum; no measure, no
integral. (The written proof integrates over θ ∈ [0, 1].) [bc §9] checks the two coefficient identities at b = 6.

### D8. The binomial point probability without Wallis (replaces Lemmas 8.1, 8.2)

**(a) `central_sq`:** 16ᵐ ≤ C(2m, m)²·4m for m ≥ 1. *Proof.* m = 1: 16 ≤ 2²·4. Step: let c := C(2m, m) and
c′ := C(2m + 2, m + 1); (m + 1)·c′ = 2(2m + 1)·c (`Nat.succ_mul_centralBinom_succ`, with
`Nat.centralBinom_eq_two_mul_choose`). Then
(m + 1)·[c′²·4(m + 1)] = 4((m + 1)c′)² = 16(2m + 1)²c² ≥ 16·4m(m + 1)·c² = 16(m + 1)·(c²·4m) ≥ (m + 1)·16^{m+1},
using (2m + 1)² ≥ 4m(m + 1) and the induction hypothesis; cancel m + 1. ∎
So C(2m, m) ≥ 4ᵐ/(2√m). (Mathlib's `Nat.four_pow_le_two_mul_add_one_mul_centralBinom : 4 ^ n ≤ (2 * n + 1) *
n.centralBinom` and `Nat.four_pow_lt_mul_centralBinom` lose a factor √m and cannot give c/√b.)

**(b) `choose_ratio`:** for y² ≤ m: C(2m, m)·(m − y²) ≤ C(2m, m + y)·m (in ℤ). *Proof.* Induction on y; y = 0 is
equality. Step (y + 1 ≤ m): C(2m, m+y+1)·(m+y+1) = C(2m, m+y)·(m−y) (`Nat.choose_succ_right_eq`). Multiply the
hypothesis by (m − y) ≥ 0: C(2m,m)(m − y²)(m − y) ≤ C(2m,m+y+1)(m+y+1)·m. And
(m − y²)(m − y) − (m − (y+1)²)(m + y + 1) = y³ + (y + 1)³ ≥ 0, so C(2m,m)(m − (y+1)²)(m+y+1) ≤ C(2m,m+y+1)(m+y+1)m;
cancel m + y + 1 > 0. (For the induction to go through, prove the statement for all y ≤ m, with the left side
possibly negative.) ∎

**(c) `choose_near_central`:** if m ≥ 1, 2d² ≤ m and |x − m| ≤ d, then C(2m, x) ≥ 4ᵐ/(4√m). *Proof.* By symmetry
(`Nat.choose_symm`) x = m + y with y ≤ d. By (b), C(2m, x) ≥ C(2m, m)(1 − y²/m) ≥ C(2m, m)/2 (2y² ≤ m), and by (a)
C(2m, m) ≥ 4ᵐ/(2√m). ∎ [bc §7]: (a) for m ≤ 1500, (b) for m ≤ 400, (c) for m ≤ 300, the two polynomial identities.

## 5. The constants, and the proof of T₁₀ from the departures

### 5.1 The complete list of constants

| symbol | value | Lean | where it comes from |
|---|---|---|---|
| (a, e, c, f) | (257, 84, 707, 232) | `invTwo : InvTwo 257 84 707 232` | D3 |
| Q_T | 2²⁵⁷·b·T⁸⁴ | `QT b 257 84 1 T` | D2.2 (a′ = 1: the factor b − 1 ≤ b) |
| V_T | 2⁷¹⁰·b²·T²³² | `VT b (707 + 2) 232 2 T` (`VT b c f κ₀ T = 2^(c+1) b^κ₀ T^f`) | D2.2 (κ₀ = 2: `s2`, `s3`; 7·2⁷⁰⁷ ≤ 2⁷¹⁰) |
| p_T, s_T | ⌈log_b(2Q_T²)⌉, ⌈log_b(2V_T + 1)⌉ | `pT b 257 84 1 T`, `sT b 709 232 2 T` | Lemma 5.1 |
| k₀ | 80000 | `hk : 80000 ≤ k`, `b = 2 ^ k` | G¹⁶⁰⁰ ≤ b via `threshold_nat` at g = 1600 |
| G | 2(⌊log₂ b⌋ + 5) = 2k + 10 | `G10 b` | Σ_a g(a) ≤ 2(ln b + 4) ≤ G (`log_le_G`) |
| T_j | (b³·2ʲ)² = b⁶·4ʲ; T₀ = b⁶ | `T10 b j` | D6 |
| K₁ | 506 | | Q_{T₀} = 2²⁵⁷b⁵⁰⁵ ≤ b⁵⁰⁶ |
| K₂ | 1395 | | V_{T₀} = 2⁷¹⁰b¹³⁹⁴ ≤ b¹³⁹⁵ |
| D | 1500 | | D ≥ K₂ + 2, D ≥ K₁ (stabilisation), D ≥ p_{T₀} (≤ 1011), D ≥ s_{T₀} (≤ 1395) |
| ρ | 24/25 | | D4 (iv) |
| E_small | 32G¹⁴/b³ | | §5.5 |
| η_w | π(w − 2D)b^{K₂}/b^D + 2ρ^{⌊(w−2D)/(K₁+2)⌋} | `eta10 b w D K₁ K₂` | §5.6 |
| E_big | 4G^{2(p_{T₀}+s_{T₀})}(η_{w₂} + η_{w₃}) | `Ebig10 …` | §5.6 |
| c, B | 1/8, 2^80000 | `conj10_holds` | §5.7 |

Everything is a natural number or a natural power, except π in η_w and the real number G (a cast). [bc §6] evaluates
every inequality of this section in exact integer arithmetic on exponents at k = 80000, 80001, 80002, 80003, 100003,
10⁶ + 1 (b, T_j, Q, V are powers of two there).

### 5.2 The structure of the proof

For b = 2ᵏ, k ≥ 80000, and `Setup b w₂ w₃ N₁ M`, with A := {t < M : (b − 1) | n_t² + n_t³}:

1. (§5.3–5.6, `compare10`) for every j ∈ ℕ and θ ∈ ℝ: |Σ_h Δ(h)Z_j(h)| ≤ E_small + E_big;
2. (`eadd10`) E_small + E_big ≤ b⁻²;
3. (D2.1, `chi_compare`) |χ(θ) − χ_mod(θ)| ≤ M·b⁻² for every θ, where χ, χ_mod are the *unnormalised* sums over A;
4. (D7, `inversion10`) |#{t ∈ A : S_t = b/2} − q(b/2)| ≤ M·b⁻²;
5. (D8, `qmod_lower`) q(b/2) ≥ |A|/(4√b);
6. (D2.3, `card_cong_lower`) M ≤ 2b·|A|;
7. (`final_arith`) #{t ∈ A : S_t = b/2} ≥ |A|/(4√b) − 2|A|/b ≥ |A|/(8√b), because 1/(4√b) − 2/b − 1/(8√b)
   = (√b − 16)/(8b) ≥ 0 for b ≥ 256.

Steps 3 (from `chi_sub10` and `compare10`), 1 (from `shells_abs`, `level_mass10`, `big_sum10`) and 7, and the whole
of T₁₀ from 1–7, are **compiled** in `Scratch10/Compose.lean` (no `sorry` there).

### 5.3 Envelopes (used in §5.5 and §5.6)

Let g(a) := `g10 b a` (D4 (iii)), Γ_w(h) := ∏_{j<w} g(digit_j(h)). For h < b^w and a position i < w, the core's `cell`
gives an integer z with bⁱ·h/b^w − z ∈ [a/b, (a + 1)/b), a := digit_{w−1−i}(h) < b. By D4 (i), (iii) the factor of
F̂ or F̂^m at position i has modulus ≤ g(digit_{w−1−i}(h)); the product over i < w, reindexed by j = w − 1 − i
(`Finset.prod_range_reflect`), gives **|F̂_w(h)| ≤ Γ_w(h) and |F̂_w^m(h)| ≤ Γ_w(h)** (`norm_Flow_le`, `norm_FlowM_le`).
With D4: 0 ≤ g ≤ 1 and Σ_{a<b} g(a) ≤ 2(ln b + 4) ≤ G (`hG`), so G ≥ 1.

### 5.4 Transfer

D2.2 with (a, e, c, f) = (257, 84, 707, 232): if |Z_j(h)| ≥ 1/T, T ≥ 1, then h₂ ∈ 𝒜₂(T) and h₃ ∈ 𝒜₃(T), where
𝒜_e(T) := {h < b^{w_e} : `InArc b w_e Q_T V_T h`} (`transfer10`).

### 5.5 Small frequencies (PROOF §7.1 with D6)

*Level mass* (`level_mass10`). For T′ ≥ 1 let 𝒮 := {h : |Z_j(h)| ≥ 1/T′} ⊂ 𝒜₂(T′) × 𝒜₃(T′) (§5.4). By §5.3,
|Δ(h)| ≤ |F̂₂||F̂₃| + |F̂₂^m||F̂₃^m| ≤ 2Γ_{w₂}(h₂)Γ_{w₃}(h₃). The core's `arc_mass_full` (weights `g i a := g10 b a`;
p := p_{T′}, s := s_{T′} satisfy 2Q² ≤ b^p and 2V + 1 ≤ b^s by `Nat.le_pow_clog`; Q_{T′} ≥ 1) gives
Σ_{h∈𝒜_e(T′)} Γ_{w_e}(h) ≤ 2G^{p+s}. Hence (`Finset.sum_product`, `Finset.sum_mul_sum`)

  Σ_{h∈𝒮} |Δ(h)| ≤ 2·(2G^{p+s})² = 8G^{2(p_{T′}+s_{T′})}.

*Summation* (`hsmall` of `hyp10`). The core's `G_pow_le` with a′ = 1, κ₀ = 2, k = 4 needs 2^{2·257+709+4} = 2¹²²⁷ ≤ b and
G^{4(2·84+232)} = G¹⁶⁰⁰ ≤ b, and gives (G^{p_{T′}+s_{T′}−7})⁴ ≤ T′ for every T′ ≥ 1. For T′ = T_{j+1} = (b³2^{j+1})²
this is (G^{p+s−7})² ≤ b³2^{j+1} (both sides ≥ 0), so with natural subtraction (2(p + s) ≤ 2(p + s − 7) + 14, G ≥ 1)

  8G^{2(p+s)}/T_j ≤ 8G¹⁴·b³2^{j+1}/(b⁶4ʲ) = 16G¹⁴/(b³2ʲ),   Σ_{j<J} … ≤ 32G¹⁴/b³ = E_small

(`sum_geometric_two_le`). *G¹⁶⁰⁰ ≤ b:* the crude package's `threshold_nat (hg : 10 ≤ g) (n) (hn : 2 * g * (2 *
Nat.clog 2 g + 3) ≤ n) : (n + 5) ^ (2 * g) ≤ 2 ^ n` at g = 1600 (⌈log₂1600⌉ = 11, 2·1600·25 = 80000 ≤ k) gives
(k + 5)³²⁰⁰ ≤ 2ᵏ; and G = 2(k + 5) ≤ (k + 5)², so G¹⁶⁰⁰ ≤ (k + 5)³²⁰⁰ ≤ b. (⌊log₂ 2ᵏ⌋ = k: `Nat.log_pow`.)
[bc §6: (k + 5)³²⁰⁰ ≤ 2ᵏ first holds between k = 49000 and 50000; (2k + 10)¹⁶⁰⁰ ≤ 2ᵏ already at k = 60000.]

By `shells_abs` (D6) with Lv_j := 8G^{2(p_{T_{j+1}}+s_{T_{j+1}})}: Σ_{h : |Z_j(h)| < 1/T₀} |Δ(h)||Z_j(h)| ≤ E_small.

### 5.6 Large frequencies (PROOF §7.2 with D4, D5)

Let 𝒮₀ := {h : |Z_j(h)| ≥ 1/T₀}, T₀ = b⁶. *Constants:* Q_{T₀} = 2²⁵⁷·b·b⁵⁰⁴ ≤ b⁵⁰⁶ (2²⁵⁷ ≤ b) (`hQ`);
V_{T₀} = 2⁷¹⁰·b²·b¹³⁹² ≤ b¹³⁹⁵ (2⁷¹⁰ ≤ b) (`hV`); 2Q_{T₀}² = 2⁵¹⁵b¹⁰¹⁰ ≤ b¹⁰¹¹, so p₀ := p_{T₀} ≤ 1011 ≤ D (`hp`,
`Nat.clog_le_of_le_pow`); 2V_{T₀} + 1 ≤ 2⁷¹²b¹³⁹⁴ ≤ b¹³⁹⁵, so s₀ := s_{T₀} ≤ 1395 ≤ D (`hs`); 2D = 3000 ≤ b/3 ≤ w_e.

For h ∈ 𝒮₀ and each e ∈ {2, 3} (index dropped: α = h/b^w, w = w_e) §5.4 gives a rational r with denominator ≤ b^{K₁}
and |α − r| ≤ b^{K₂}/b^w (`big_rat`). Split F̂ = Edge·Mid, F̂^m = Edge·Mid^m (`Flow_split`, `FlowM_split`) with
Edge := ∏_{i∈[0,D)∪[w−D,w)} φ_θ(bⁱα), Mid := ∏_{i∈[D,w−D)} φ_θ(bⁱα), Mid^m := ∏_{i∈[D,w−D)} μφ^{(b)}(bⁱα).

*Edge* (`norm_edge_le`). By §5.3 and the symmetry i ↦ w − 1 − i of the edge set,
|Edge| ≤ ∏_{j∈[0,D)∪[w−D,w)} g(digit_j h) ≤ P(h) := ∏_{j∈[w−p₀,w)} g(digit_j h)·∏_{j<s₀} g(digit_j h) (p₀, s₀ ≤ D, g ≤ 1).
All middle factors have modulus ≤ 1, so |F̂|, |F̂^m| ≤ P(h).

*Middle* (`mid_bound10`): **|Mid − Mid^m| ≤ η_w.** Case r b-smooth (dyadic): for i ≥ D ≥ K₁, bⁱr ∈ ℤ (`smooth_stab`
with `hLam : StabIndex b K₁ D`), so with u := bⁱ(α − r), φ_θ(bⁱα) = φ_θ(u) and φ^{(b)}(bⁱα) = φ^{(b)}(u)
(`philow_add_int`, `phi_add_int`), and by D4 (ii) |φ_θ(u) − μφ^{(b)}(u)| ≤ πb|u| ≤ πb·bⁱ·b^{K₂}/b^w ≤ πb^{K₂}/b^D
(i + 1 ≤ w − D). All factors have modulus ≤ 1, so by the core's `norm_prod_sub_prod_le`
|Mid − Mid^m| ≤ π(w − 2D)b^{K₂}/b^D. Case r not b-smooth: cut [D, w − D) into the blocks
[D + k(K₁+2), D + (k+1)(K₁+2)), k < nb := ⌊(w − 2D)/(K₁ + 2)⌋. By `not_smooth_recur` (i₀ := D + k(K₁ + 2)) each block
contains an i with ‖bⁱr‖ ≥ 1/(b + 1); there |bⁱ(α − r)| ≤ b^{i+K₂−w} ≤ b^{K₂−D−1} ≤ b⁻³ (D ≥ K₂ + 2), so
‖bⁱα‖ ≥ 1/(b + 1) − 1/b³ (`distInt_ge_sub`) and by D4 (iv) both |φ_θ(bⁱα)| ≤ 24/25 and |μφ^{(b)}(bⁱα)| ≤ 24/25
(b ≥ 20). So |Mid|, |Mid^m| ≤ (24/25)^{nb} (`prod_le_pow_of_blocks'`), and |Mid − Mid^m| ≤ 2(24/25)^{nb}. In both cases
the bound is ≤ η_w (the sum of the two).

*Sum* (`big_sum10`). Δ = (F̂₂ − F̂₂^m)F̂₃ + F̂₂^m(F̂₃ − F̂₃^m), so for h ∈ 𝒮₀ (⊂ 𝒜₂(T₀) × 𝒜₃(T₀)), with |Z_j| ≤ 1,
|Δ(h)||Z_j(h)| ≤ (η_{w₂} + η_{w₃})·P₂(h₂)P₃(h₃). The core's `arc_mass` (p₀ + s₀ ≤ 2D ≤ w_e) gives
Σ_{h∈𝒜_e(T₀)} P_e(h) ≤ 2G^{p₀+s₀}, hence

  Σ_{h∈𝒮₀} |Δ(h)||Z_j(h)| ≤ (η_{w₂} + η_{w₃})·(2G^{p₀+s₀})² = E_big.

**Proposition 7.3 in raw form (`compare10`):** Σ_h |Δ(h)||Z_j(h)| ≤ E_small + E_big for every j and θ.

### 5.7 E_small + E_big ≤ b⁻² (`eadd10`), and the end

- E_small = 32G¹⁴/b³ ≤ 1/(2b²) ⟸ 64G¹⁴ ≤ b ⟸ G ≥ 2 and G²⁰ ≤ G¹⁶⁰⁰ ≤ b.
- G^{2(p₀+s₀)} ≤ G⁴⁸¹² ≤ (G¹⁶⁰⁰)³·G¹² ≤ b³·b = b⁴.
- η_w ≤ 3/b⁸ for w ≤ b ≤ 3w (`eta10_le`): π(w − 2D)b^{K₂}/b^D ≤ π·b·b¹³⁹⁵/b¹⁵⁰⁰ = π/b¹⁰⁴ ≤ 1/b⁸; and
  nb = ⌊(w − 3000)/508⌋ ≥ 136k because w ≥ b/3 and 2ᵏ ≥ 3(508(136k + 1) + 3000) (true for k ≥ 30:
  2ᵏ = 2⁴⁰·2^{k−40} ≥ 2⁴⁰(k − 39)), so (24/25)^{nb} ≤ ((24/25)¹⁷)^{8k} ≤ 2^{−8k} = b⁻⁸ (`rho_pow`).
- E_big ≤ 4·b⁴·6/b⁸ = 24/b⁴ ≤ 1/(2b²) (b² ≥ 48).

*The binomial window* (`qmod_lower`). N′ = b − 4D = 2m with m = b/2 − 3000 (b even, b ≥ 2¹⁴). For t ∈ A,
0 ≤ S^edge_t ≤ 4D = 6000 ≤ b/2, and b/2 − S^edge_t = m + (3000 − S^edge_t) ∈ [m − 3000, m + 3000]. D8 (c) with
d = 3000 (2d² = 1.8·10⁷ ≤ m): C(2m, b/2 − S^edge_t)/2^{2m} ≥ 1/(4√m) ≥ 1/(4√b). Summing over t ∈ A:
q(b/2) ≥ |A|/(4√b).

*|A| ≥ M/(2b)* (`card_cong_lower`). t ∈ A whenever N₁ + t ≡ 0 (mod b − 1); the core's `count_res_bound` gives
(b − 1)·#{t < M : N₁ + t ≡ 0} ≥ M − (b − 1), so 2b|A| ≥ 2(M − b + 1) ≥ M once M ≥ 2b; and M ≥ b² because
b⁶ ≤ b^{w₂} ≤ b²M² (`s2`; w₂ ≥ b/3 ≥ 6).

With steps 1–7 of §5.2 this proves T₁₀. ∎

## 6. Every lemma, module by module

Conventions. Everything is inside `namespace Conj10`, after `open Finset WeylTop DigitSum`. Every `lean` block below
is copied from `Scratch10/Defs.lean` (the main statements) or `Scratch10/Extra.lean` (helpers) and compiles with
`sorry`. `α` abbreviates `((h : ℝ) / (b : ℝ) ^ w)` in the prose. A statement may be adjusted in form by the formaliser
(binders, casts, an extra easy hypothesis) but not in content; record the final form in the package's `NOTES.md`.
Implicit binders `{b w₂ w₃ D a e c f K₁ K₂ T₀ N₁ M : ℕ} {G Esmall : ℝ} {T : ℕ → ℕ}` are omitted where a `variable`
line declares them.

### 6.1 `Basic` (definitions of §1.3; PROOF §0)

```lean
theorem lowc_succ (b w N : ℕ) :
    lowc b (w + 1) N = (if N % b < b / 2 then 1 else 0) + lowc b w (N / b)
theorem lowc_le (b w N : ℕ) : lowc b w N ≤ w
theorem Scnt_le {b w₂ w₃ N₁ : ℕ} (hw : w₂ + w₃ = b) (t : ℕ) : Scnt b w₂ w₃ N₁ t ≤ b
theorem Sedge_le (b w₂ w₃ D N₁ t : ℕ) : Sedge b w₂ w₃ D N₁ t ≤ 4 * D
```

| name | proof | needs | |
|---|---|---|---|
| `lowc_succ` | split off i = 0, shift the rest (**compiled**, Appendix B) | `Finset.sum_range_succ'`, core `digit_succ` | done |
| `lowc_le`, `Scnt_le` | each summand ≤ 1 | `Finset.sum_le_card_nsmul`, `Finset.card_range` | ★ |
| `Sedge_le` | `lowcE b w D N ≤ card (range D ∪ Ico (w - D) w) ≤ D + D` (no hypothesis on w) | `Finset.card_union_le`, `Nat.card_Ico` | ★ |

### 6.2 `Bridge` (§1; D1)

The six bridge lemmas are in §1.3. Helpers for `I_structure` (compiled in `Extra.lean`):

```lean
theorem len_eq_iff {b : ℕ} (hb : 2 ≤ b) (x w : ℕ) (hw : 1 ≤ w) :
    Niceness.len b x = w ↔ b ^ (w - 1) ≤ x ∧ x < b ^ w
theorem sq_lt_iff_six (n b w : ℕ) : n ^ 2 < b ^ w ↔ n ^ 6 < b ^ (3 * w)
theorem le_sq_iff_six (n b w : ℕ) : b ^ w ≤ n ^ 2 ↔ b ^ (3 * w) ≤ n ^ 6
theorem cube_lt_iff_six (n b w : ℕ) : n ^ 3 < b ^ w ↔ n ^ 6 < b ^ (2 * w)
theorem le_cube_iff_six (n b w : ℕ) : b ^ w ≤ n ^ 3 ↔ b ^ (2 * w) ≤ n ^ 6
/-- D1 (b) -/
theorem lens_iff_six {b : ℕ} (hb : 2 ≤ b) (n w₂ w₃ : ℕ) (h2 : 1 ≤ w₂) (h3 : 1 ≤ w₃) :
    (Niceness.len b (n ^ 2) = w₂ ∧ Niceness.len b (n ^ 3) = w₃) ↔
      b ^ max (3 * w₂ - 3) (2 * w₃ - 2) ≤ n ^ 6 ∧ n ^ 6 < b ^ min (3 * w₂) (2 * w₃)
/-- D1 (c) -/
theorem lens_of_sum {b n : ℕ} (hb : 64 ≤ b) (h5 : b % 5 ≠ 1)
    (h : Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b) :
    Niceness.len b (n ^ 2) = (2 * b + 3) / 5 ∧
      Niceness.len b (n ^ 3) = b - (2 * b + 3) / 5
/-- the least `n` with `x ≤ n⁶` -/
theorem sixth_root_interval (x : ℕ) : ∃ N : ℕ, ∀ n, N ≤ n ↔ x ≤ n ^ 6
/-- D1 (a) (proved in the scratch package: case split on `b % 5`, then `omega`) -/
theorem structure_arith (b : ℕ) (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) :
    max (3 * ((2 * b + 3) / 5) - 3) (2 * (b - (2 * b + 3) / 5) - 2) + 1
        ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) ∧
      3 * ((2 * b + 3) / 5) ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) + 2 ∧
      2 * (b - (2 * b + 3) / 5) ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) + 1 ∧
      b ≤ 3 * ((2 * b + 3) / 5) ∧ b ≤ 3 * (b - (2 * b + 3) / 5) ∧
      (2 * b + 3) / 5 + (b - (2 * b + 3) / 5) = b
```

| name | proof | needs | |
|---|---|---|---|
| `len_eq_iff` | `len b x ≤ w ↔ x < b^w`, `w - 1 < len b x ↔ b^(w-1) ≤ x`, then `omega` | `Nat.digits_length_le_iff`, `Nat.lt_digits_length_iff` | ★ |
| `sq_lt_iff_six` … `le_cube_iff_six` | `n^6 = (n^2)^3 = (n^3)^2`, `b^(3w) = (b^w)^3`, `b^(2w) = (b^w)^2` (`pow_mul`, `ring`), then strict monotonicity of `x ↦ x^3`, `x ↦ x^2` | `Nat.pow_lt_pow_iff_left`, `Nat.pow_le_pow_iff_left` (both take `n ≠ 0`) | ★ |
| `lens_iff_six` | `len_eq_iff` twice, the four lemmas, then `b^max ≤ y ↔ b^x ≤ y ∧ b^x' ≤ y` and `y < b^min ↔ …` by `Nat.pow_le_pow_right` and `le_total` on the exponents; `3*(w₂-1) = 3*w₂-3` by `omega` | `max_le_iff`/`le_total`, `Nat.pow_le_pow_right` | ★★ |
| `lens_of_sum` | D1 (c); n ≠ 0 from `Nat.digits_zero`; the last step is the compiled example in `Extra.lean` (case split on `b % 5`, `omega`) | `len_eq_iff`, `Nat.pow_lt_pow_iff_right` | ★★ |
| `sixth_root_interval` | `N := Nat.find ⟨x, _⟩` (x ≤ x⁶ for x ≥ 1; x = 0 trivial); `→`: `Nat.pow_le_pow_left`; `←`: `Nat.find_min'` | `Nat.find_spec`, `Nat.find_min'`, `Nat.pow_le_pow_left` | ★ |
| `I_structure` | D1 (d): take N₁, N₂ from `sixth_root_interval (b^u)`, `(b^v)`; M := N₂ − N₁; membership by his `mem_lengthRoots (by omega) (by norm_num)`, `lens_of_sum`, `lens_iff_six`; N₂ ≥ 2N₁ − 1 by contradiction with `(2*(N₁-1))^6 = 64*(N₁-1)^6` (`mul_pow`), `64 * b^u ≤ b^(u+1)` (`pow_succ`), `Nat.pow_le_pow_right`; `s2`, `s3` by taking third/second roots with `Nat.pow_le_pow_iff_left` | all of the above, `structure_arith` | ★★ |

Keep every power symbolic (`b ^ u`, never evaluated). `nlinarith` is not needed: each step is a monotonicity lemma.

### 6.3 `Weyl2` (PROOF §4; D3)

```lean
theorem norm_ee_sub_le (u v : ℝ) : ‖ee u - ee v‖ ≤ 2 * Real.pi * |u - v|
theorem distInt_nat_mul_le (n : ℕ) (x : ℝ) : distInt (n * x) ≤ n * distInt x
/-- Abel summation (Lemma 4.3) -/
theorem abel_bound (x y : ℕ → ℂ) (n : ℕ) (X V : ℝ) (hX : ∀ U ≤ n, ‖∑ u ∈ range U, x u‖ ≤ X)
    (hy : ∀ u, ‖y u‖ ≤ 1) (hV : ∑ u ∈ range (n - 1), ‖y (u + 1) - y u‖ ≤ V) :
    ‖∑ u ∈ range n, y u * x u‖ ≤ X * (1 + V)
/-- a `Q`-periodic function is a combination of `Q` additive characters with coefficients `≤ 1` -/
theorem periodic_fourier (Q : ℕ) (hQ : 0 < Q) (f : ℕ → ℂ) (hper : ∀ m, f m = f (m % Q))
    (hf : ∀ m, ‖f m‖ ≤ 1) :
    ∃ c : ℕ → ℂ, (∀ l, ‖c l‖ ≤ 1) ∧
      ∀ m : ℕ, f m = ∑ l ∈ range Q, c l * ee ((l : ℝ) * m / Q)
theorem weyl_three_eq (γ : ℕ → ℝ) (M : ℕ) :
    weyl 3 γ M
      = ∑ m ∈ range M, ee (γ 0 + γ 1 * m + γ 2 * (m : ℝ) ^ 2 + γ 3 * (m : ℝ) ^ 3)
theorem weyl_two_eq (γ : ℕ → ℝ) (c₁ : ℝ) (U : ℕ) :
    weyl 2 (fun i => if i = 1 then c₁ else γ i) U
      = ∑ m ∈ range U, ee (γ 0 + c₁ * m + γ 2 * (m : ℝ) ^ 2)
theorem cube_mod_periodic (z : ℤ) (Q m : ℕ) (hQ : 0 < Q) :
    ee ((z : ℝ) * (m : ℝ) ^ 3 / Q) = ee ((z : ℝ) * ((m % Q : ℕ) : ℝ) ^ 3 / Q)
/-- D3, Steps 2 and 3 -/
theorem strip_cubic (γ : ℕ → ℝ) (M Q₃ : ℕ) (hM : 1 ≤ M) (hQ : 1 ≤ Q₃) :
    ∃ l U : ℕ, l < Q₃ ∧ U ≤ M ∧
      ‖weyl 3 γ M‖ ≤ Q₃ * (1 + 2 * Real.pi * distInt (Q₃ * γ 3) * (M : ℝ) ^ 3) *
        ‖∑ m ∈ range U, ee (γ 0 + (γ 1 + (l : ℝ) / Q₃) * m + γ 2 * (m : ℝ) ^ 2)‖
/-- D3, Step 4 in the form used: a large partial quadratic sum controls `γ₂` -/
theorem quad_top (γ₀ γ₁ γ₂ : ℝ) (U M : ℕ) (hU : U ≤ M) (Y : ℝ)
    (hY : (M : ℝ) ≤ Y * ‖∑ m ∈ range U, ee (γ₀ + γ₁ * m + γ₂ * (m : ℝ) ^ 2)‖) (hM : 1 ≤ M) :
    ∃ Q₂ : ℕ, 1 ≤ Q₂ ∧ (Q₂ : ℝ) ≤ 2 ^ 6 * Y ^ 2 ∧
      distInt (Q₂ * γ₂) ≤ 2 ^ 16 * Y ^ 6 * ((M : ℝ)⁻¹) ^ 2
theorem invTwo : InvTwo 257 84 707 232
```

| name | proof | needs | |
|---|---|---|---|
| `norm_ee_sub_le` | copy of the core's private lemma in `Phi.lean` (15 lines): `ee u - ee v = ee v * (ee (u - v) - 1)` | `Real.norm_exp_I_mul_ofReal_sub_one_le`, `ee_eq`, `norm_ee`, `ee_add` | ★ |
| `distInt_nat_mul_le` | `distInt_le (n * x) (n * round x)`, then `abs_mul` | `distInt_le`, `Nat.abs_cast` | ★ |
| `abel_bound` | (A) of D3; X ≥ 0 from `hX 0` (**compiled**, Appendix B) | `Finset.sum_range_by_parts` (with `smul_eq_mul`), `norm_sub_le`, `norm_sum_le`, `norm_mul` | done |
| `periodic_fourier` | (P) of D3 with `c l := (Q:ℂ)⁻¹ * ∑ v ∈ range Q, f v * ee (-(l:ℝ) * v / Q)`; exchange sums; `sum_ee_div Q hQ ((m:ℤ) - v)`; `(Q:ℤ) ∣ m - v ↔ v = m % Q` for v < Q (**compiled**, Appendix B) | core `sum_ee_div`, `Finset.sum_comm`, `Finset.sum_eq_single`, `Nat.modEq_iff_dvd` | done |
| `weyl_three_eq`, `weyl_two_eq` | unfold `weyl`; `Finset.sum_range_succ` four/three times; `simp` | | ★ |
| `cube_mod_periodic` | `m = Q * (m / Q) + m % Q`; `z * m^3 / Q - z * (m % Q)^3 / Q` is an integer (`(m^3 - r^3) = (m - r) * (m^2 + m r + r^2)`, `Q ∣ m - r`); `ee_add`, `ee_intCast` | `Nat.div_add_mod`, `ee_intCast` | ★★ |
| `strip_cubic` | D3 Steps 2–3. Choose l by `Finset.exists_le_of_sum_le`/`exists_max_image` on `range Q₃`, U by `Finset.exists_max_image (range (M + 1))`; variation bound by `norm_ee_sub_le` and `Finset.sum_range_sub` (telescoping) | `periodic_fourier`, `cube_mod_periodic`, `abel_bound`, `weyl_three_eq` | ★★★ |
| `quad_top` | D3 Step 4: Π > 0 and Y > 0 from `hY` (M ≥ 1), so U ≥ 1; δ₁ := Π/U ≤ 1 (`norm_sum_le`, `norm_ee`); `invTop 2 (by norm_num)` through `weyl_two_eq`; exponents `(6, 2, 16, 6)` from `expo_table` (compiled: the `example` at the end of `Extra.lean`) | `WeylTop.invTop`, `WeylTop.expo_table` | ★★ |
| `invTwo` | D3 Steps 1, 5: `invTop 3`; `strip_cubic`; `quad_top` with `Y := 2^110 * δ⁻¹^37`; then powers of 2 and of δ⁻¹ only (`pow_add`, `mul_pow`, `gcongr`); `distInt_nat_mul_le` twice | all of the above | ★★ |

If telescoping is awkward, `strip_cubic` may be stated with `6 * Real.pi` in place of `2 * Real.pi`; `invTwo`'s
exponents do not change ([bc §4]).

### 6.4 `Local` (PROOF §3; D4)

```lean
noncomputable def flow (b : ℕ) (θ : ℝ) (a : ℕ) : ℂ := if a < b / 2 then ee θ else 1
noncomputable def mu (θ : ℝ) : ℂ := (1 + ee θ) / 2
noncomputable def philow (b : ℕ) (θ t : ℝ) : ℂ :=
  (b : ℂ)⁻¹ * ∑ a ∈ range b, flow b θ a * ee (-(a : ℝ) * t)
/-- the one-digit envelope: the core's envelope in base `b/2` at the digit `⌊a/2⌋` -/
noncomputable def g10 (b a : ℕ) : ℝ := env (b / 2) 0 (a / 2)

theorem philow_eq {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    philow b θ t = phi (b / 2) t * ((ee θ + ee (-((b / 2 : ℕ) : ℝ) * t)) / 2)
theorem phi_eq_half {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (t : ℝ) :
    phi b t = phi (b / 2) t * ((1 + ee (-((b / 2 : ℕ) : ℝ) * t)) / 2)
theorem philow_sub_eq {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    philow b θ t - mu θ * phi b t
      = phi (b / 2) t * ((ee θ - 1) * (1 - ee (-((b / 2 : ℕ) : ℝ) * t)) / 4)
theorem norm_mu_le (θ : ℝ) : ‖mu θ‖ ≤ 1
theorem norm_philow_le {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    ‖philow b θ t‖ ≤ ‖phi (b / 2) t‖
theorem norm_mu_phi_le {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    ‖mu θ * phi b t‖ ≤ ‖phi (b / 2) t‖
theorem norm_philow_le_one {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) : ‖philow b θ t‖ ≤ 1
theorem norm_mu_phi_le_one {b : ℕ} (hb : 0 < b) (θ t : ℝ) : ‖mu θ * phi b t‖ ≤ 1
theorem philow_add_int (b : ℕ) (θ t : ℝ) (z : ℤ) : philow b θ (t + z) = philow b θ t
/-- Lemma 3.3 in the form used -/
theorem norm_philow_sub_le {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    ‖philow b θ t - mu θ * phi b t‖ ≤ Real.pi * b * |t|
/-- Lemma 3.1, envelope -/
theorem norm_phihalf_le_g {b a : ℕ} {t : ℝ} {z : ℤ} (he : 2 ∣ b) (hb : 4 ≤ b) (ha : a < b)
    (h1 : (a : ℝ) / b ≤ t - z) (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖phi (b / 2) t‖ ≤ g10 b a
theorem g10_nonneg (b a : ℕ) : 0 ≤ g10 b a := env_nonneg _ _ _
theorem g10_le_one (b a : ℕ) : g10 b a ≤ 1 := env_le_one _ _ _
theorem sum_range_two_mul (f : ℕ → ℝ) (n : ℕ) :
    ∑ a ∈ range (2 * n), f (a / 2) = 2 * ∑ a ∈ range n, f a
/-- Lemma 3.1, the sum of the envelope -/
theorem sum_g10_le {b : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) :
    ∑ a ∈ range b, g10 b a ≤ 2 * (Real.log b + 4)
/-- Lemma 3.2 with `ρ = 24/25`, from the core in base `b/2` -/
theorem norm_phihalf_le_rho {b : ℕ} {t : ℝ} (he : 2 ∣ b) (hb : 20 ≤ b)
    (ht : 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t) : ‖phi (b / 2) t‖ ≤ 24 / 25
```

| name | proof | needs | |
|---|---|---|---|
| `philow_eq` (**compiled**, Appendix B), `phi_eq_half` (the same with θ = 0) | D4 identity: write `b = b' + b'` (`obtain ⟨b', rfl⟩ := he`, then `b'*2/2`), `Finset.sum_range_add` (or `Finset.range_add`), on the first half `flow = ee θ`, on the second `flow = 1` and `ee (-(b' + a) t) = ee (-b' t) * ee (-a t)`; `(2 b' : ℂ)⁻¹ = b'⁻¹ / 2` | `Finset.sum_range_add`, `ee_add`, `mul_inv` | ★★ |
| `philow_sub_eq` | from the two identities by `ring` (after `unfold mu`) | | ★ |
| `norm_mu_le` | `‖1 + ee θ‖ ≤ 2` | `norm_add_le`, `norm_ee` | ★ |
| `norm_philow_le`, `norm_mu_phi_le` | D4 (i) | `norm_mul`, `norm_add_le`, `norm_ee`, `mul_le_of_le_one_right` | ★ |
| `norm_philow_le_one`, `norm_mu_phi_le_one` | previous and core `norm_phi_le_one` | | ★ |
| `philow_add_int` | termwise: `ee (-(a) * (t + z)) = ee (-(a) * t) * ee (-(a * z : ℤ))` | `ee_add`, `ee_intCast` (as the core's `phi_add_int`) | ★ |
| `norm_philow_sub_le` | D4 (ii): `‖ee θ - 1‖ ≤ 2`, `‖1 - ee (-b' t)‖ ≤ 2π b' |t|` (`norm_ee_sub_le`, restated here or imported from `Weyl2`; to keep `Local` independent of `Weyl2`, restate), `‖phi b' t‖ ≤ 1` | `philow_sub_eq`, `norm_phi_le_one` | ★ |
| `norm_phihalf_le_g` | D4 (iii): `norm_phi_le_env (b := b/2) (a := a/2) (c := 0) (z := z)` after `sub_zero`; the two cell inequalities by `Nat.div_add_mod a 2`, casts, `div_le_div_iff₀` | core `norm_phi_le_env` | ★★ |
| `sum_range_two_mul` | induction on n, `Finset.sum_range_succ` twice, `Nat.mul_add_div` / `omega` for `(2n)/2 = n`, `(2n+1)/2 = n` | | ★ |
| `sum_g10_le` | `b = 2 * (b/2)`, `sum_range_two_mul`, core `sum_env_le (b := b/2) 0`, `Real.log_le_log` | | ★ |
| `norm_phihalf_le_rho` | D4 (iv): core `norm_phi_le_rho (b := b/2)`; the scalar inequality `1/(3 * (b/2)) ≤ 1/(b+1) - 1/b^3` after `(b/2 : ℕ)` is replaced by `b/2` in ℝ (`Nat.cast_div he`): write b = 20 + x and clear denominators (`div_le_div_iff₀`, `nlinarith`/`positivity`) | core `norm_phi_le_rho` | ★★ |

### 6.5 `Expand` (PROOF §2; D2.1)

```lean
/-- `F̂_e(h) = ∏_{i<w} φ_θ(bⁱα)` -/
noncomputable def Flow (b w : ℕ) (θ : ℝ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
/-- `F̂_e^m(h)`: edge positions exact, middle positions `μ φ₁` -/
noncomputable def FlowM (b w D : ℕ) (θ : ℝ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, if i ∈ Ico D (w - D) then mu θ * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
    else philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
/-- `Δ(h₂, h₃)` -/
noncomputable def Delta10 (b w₂ w₃ D : ℕ) (θ : ℝ) (h : ℕ × ℕ) : ℂ :=
  Flow b w₂ θ h.1 * Flow b w₃ θ h.2 - FlowM b w₂ D θ h.1 * FlowM b w₃ D θ h.2
/-- `Z_j(h₂, h₃) = E_{t<M} e(j(n² + n³)/(b − 1) + h₂n²/b^{w₂} + h₃n³/b^{w₃})`, `n = N₁ + t` -/
noncomputable def Z10 (b w₂ w₃ N₁ M j : ℕ) (h : ℕ × ℕ) : ℂ :=
  (M : ℂ)⁻¹ * ∑ t ∈ range M,
    ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1)
      + (h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂
      + (h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃)
/-- `χ(θ)·|A_b|` -/
noncomputable def chi10 (b w₂ w₃ N₁ M : ℕ) (θ : ℝ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁), ee (θ * (Scnt b w₂ w₃ N₁ t : ℝ))
/-- `χ_mod(θ)·|A_b|` -/
noncomputable def chiM10 (b w₂ w₃ D N₁ M : ℕ) (θ : ℝ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁), mu θ ^ (b - 4 * D) * ee (θ * (Sedge b w₂ w₃ D N₁ t : ℝ))

theorem ee_lowc (b w N : ℕ) (θ : ℝ) :
    ee (θ * (lowc b w N : ℝ)) = ∏ i ∈ range w, flow b θ (digit b i N)
/-- Lemma 2.1 for `F_e` -/
theorem lowc_expansion {b w N : ℕ} (hb : 2 ≤ b) (hN : N < b ^ w) (θ : ℝ) :
    ee (θ * (lowc b w N : ℝ))
      = ∑ h ∈ range (b ^ w), Flow b w θ h * ee ((h : ℝ) * N / (b : ℝ) ^ w)
theorem ee_lowcE {w D : ℕ} (hw : 2 * D ≤ w) (b N : ℕ) (θ : ℝ) :
    mu θ ^ (w - 2 * D) * ee (θ * (lowcE b w D N : ℝ))
      = ∏ i ∈ range w, (if i ∈ Ico D (w - D) then mu θ else flow b θ (digit b i N))
/-- Lemma 2.1 for `F_e^m` -/
theorem lowcE_expansion {b w D N : ℕ} (hb : 2 ≤ b) (hw : 2 * D ≤ w) (hN : N < b ^ w) (θ : ℝ) :
    mu θ ^ (w - 2 * D) * ee (θ * (lowcE b w D N : ℝ))
      = ∑ h ∈ range (b ^ w), FlowM b w D θ h * ee ((h : ℝ) * N / (b : ℝ) ^ w)
/-- the congruence as an average of additive characters -/
theorem cong_char {b : ℕ} (hb : 2 ≤ b) (N₁ t : ℕ) :
    ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1),
        ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1))
      = if Cong b N₁ t then 1 else 0
theorem norm_Z10_le_one (b w₂ w₃ N₁ M j : ℕ) (h : ℕ × ℕ) : ‖Z10 b w₂ w₃ N₁ M j h‖ ≤ 1
/-- §2.2–2.3 with the congruence expanded (D2) -/
theorem chi_sub10 {b w₂ w₃ D N₁ M : ℕ} (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (θ : ℝ) :
    chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ
      = ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1), (M : ℂ) *
          ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
            Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h
```

| name | proof | needs | |
|---|---|---|---|
| `ee_lowc` | `θ * ↑(∑ …) = ∑ θ * (if … then 1 else 0)`; `ee_sum`; termwise `ee (θ * 1) = ee θ`, `ee 0 = 1` (as the core's `ee_dsum`) | core `ee_sum` (`Uniform`), `Nat.cast_sum` | ★ |
| `lowc_expansion` | `ee_lowc`, then `digitProd_inversion hb hN (fun _ a => flow b θ a)`; the local transform is `philow` by definition (`rfl` after `unfold Flow philow`) | core `digitProd_inversion` | ★ |
| `ee_lowcE` | split `range w` into edge and middle (`Finset.prod_ite`/`Finset.prod_filter`, the core's `mid_filter`, `edge_filter` are public: `mid_filter (hw) : (range w).filter (· ∈ Ico D (w-D)) = Ico D (w-D)`, `edge_filter`); middle product `mu θ ^ card (Ico D (w - D))`, `Nat.card_Ico`; edge as `ee_lowc` | core `mid_filter`, `edge_filter`, `Finset.prod_const` | ★★ |
| `lowcE_expansion` | `ee_lowcE`, `digitProd_inversion` with `f i a := if i ∈ Ico D (w - D) then mu θ else flow b θ a`; local transform of the constant: `(b:ℂ)⁻¹ * ∑ a, mu θ * ee (…) = mu θ * phi b (…)` (`Finset.mul_sum`) | core `digitProd_inversion` | ★★ |
| `cong_char` | `sum_ee_div (b - 1) _ (X : ℤ)` with `((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1` (`Nat.cast_sub`); `Int.natCast_dvd_natCast`; in the true case `(b-1)⁻¹ * (b-1) = 1` | core `sum_ee_div`, `Nat.cast_sub` | ★ |
| `norm_Z10_le_one` | as the core's `norm_Zc_le_one` (10 lines) | `norm_sum_le`, `norm_ee` | ★ |
| `chi_sub10` | D2.1. Suggested order: (1) for t < M: `ee (θ * Scnt) = ∑ h ∈ R, Flow₂ h.1 * Flow₃ h.2 * (ee (h.1 n²/b^w₂) * ee (h.2 n³/b^w₃))` (`Nat.cast_add`, `mul_add`, `ee_add`, two `lowc_expansion`, `Finset.sum_mul_sum`, `Finset.sum_product'`); same for the model with `pow_add` (`b - 4*D = (w₂ - 2*D) + (w₃ - 2*D)` by `omega`); (2) `∑ t ∈ filter Cong, F t = ∑ t ∈ range M, (if Cong then 1 else 0) * F t` (`Finset.sum_filter`), replace the indicator by `cong_char`; (3) exchange the three finite sums (`Finset.sum_comm`, `Finset.mul_sum`) and recognise `M * Z10` (`mul_inv_cancel₀`, M ≠ 0 from `S.hM`), `ee_add` to merge the three phases | all of the above | ★★★ |

### 6.6 `Transfer` (Lemma 6.1; D2.2)

```lean
/-- the phase of `Z10` as a cubic polynomial in `t` (proved: `push_cast; ring`) -/
theorem phase_poly (β₂ β₃ : ℝ) (N₁ t : ℕ) :
    β₂ * (((N₁ + t) ^ 2 : ℕ) : ℝ) + β₃ * (((N₁ + t) ^ 3 : ℕ) : ℝ)
      = (β₂ * N₁ ^ 2 + β₃ * N₁ ^ 3) + (2 * β₂ * N₁ + 3 * β₃ * N₁ ^ 2) * t
        + (β₂ + 3 * β₃ * N₁) * (t : ℝ) ^ 2 + β₃ * (t : ℝ) ^ 3
/-- `Z10` is a cubic Weyl sum in `t` -/
theorem Z10_eq_weyl {b : ℕ} (hb : 2 ≤ b) (w₂ w₃ N₁ M j : ℕ) (h : ℕ × ℕ) :
    ∃ γ : ℕ → ℝ,
      γ 3 = (j : ℝ) / ((b : ℝ) - 1) + (h.2 : ℝ) / (b : ℝ) ^ w₃ ∧
      γ 2 = ((j : ℝ) / ((b : ℝ) - 1) + (h.1 : ℝ) / (b : ℝ) ^ w₂)
              + 3 * ((j : ℝ) / ((b : ℝ) - 1) + (h.2 : ℝ) / (b : ℝ) ^ w₃) * N₁ ∧
      weyl 3 γ M = (M : ℂ) * Z10 b w₂ w₃ N₁ M j h
/-- D2.2, the rational -/
theorem arc_of_dist {b w Q V j h : ℕ} (hb : 2 ≤ b) (hQ : 1 ≤ Q) (X : ℝ)
    (hX : distInt (Q * ((j : ℝ) / ((b : ℝ) - 1) + (h : ℝ) / (b : ℝ) ^ w)) ≤ X)
    (hV : X ≤ (V : ℝ) / (b : ℝ) ^ w) :
    InArc b w (Q * b) V h
theorem transfer10 {b w₂ w₃ N₁ M a e c f T j : ℕ} {h : ℕ × ℕ} (hW : InvTwo a e c f)
    (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M) (hT : 1 ≤ T)
    (hZ : 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    InArc b w₂ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.1 ∧
      InArc b w₃ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.2
```

| name | proof | needs | |
|---|---|---|---|
| `Z10_eq_weyl` | γ as in D2.2 (a `fun i => if i = 0 then … else if i = 1 then …`); `weyl_three_eq`; termwise `phase_poly` after `j * (n² + n³)/(b-1) = (j/(b-1)) * n² + (j/(b-1)) * n³` (`Nat.cast_add`, `ring`); `M * (M⁻¹ * Σ) = Σ` | `weyl_three_eq`, `phase_poly` | ★★ |
| `arc_of_dist` | `z := round (Q * β)`, `r := ((z * (b - 1) - Q * j : ℤ) : ℚ) / ((Q * (b - 1) : ℕ) : ℚ)`; `r.den ∣ Q * (b - 1)` by core `den_dvd_of_mul_eq` (public, `Smooth`), `≤ Q * b`; `α - r = (Q β - z)/Q` (`field_simp`, b − 1 ≠ 0), `|·| ≤ distInt (Q β)` since Q ≥ 1 (`distInt` unfolds to `|x - round x|`) | core `den_dvd_of_mul_eq`, `Nat.le_of_dvd` | ★★ |
| `transfer10` | D2.2: M ≥ 1 (`S.hM`); `Z10_eq_weyl`; `hW γ M S.hM (1/T) …` (`‖M * Z‖ = M * ‖Z‖`, `one_div_one_div` to turn `(1/T)⁻¹` into `T`); bounds ‖Qβ₃‖ ≤ E/M³, ‖Qβ₂‖ ≤ 7E/M² (`distInt_add_le`, `distInt_neg`, `distInt_nat_mul_le`, `S.hN`); `S.s2`, `S.s3` cast to ℝ give `(M⁻¹)^2 ≤ b^2 / b^w₂`, `(M⁻¹)^3 ≤ b^2 / b^w₃`; `arc_of_dist` with `Q * b ≤ QT b a e 1 T` (monotonicity of `InArc` in Q: restate the witness) and `V = VT b (c+2) f 2 T = 2^(c+3) * b^2 * T^f` | `Z10_eq_weyl`, `arc_of_dist` | ★★ |

### 6.7 `Compare` (PROOF §5–§7; D5, D6) ★★★

```lean
/-- the hypotheses of the comparison -/
structure Hyp10 (b w₂ w₃ D a e c f K₁ K₂ T₀ : ℕ) (G : ℝ) (T : ℕ → ℕ) (Esmall : ℝ) : Prop where
  hb : 20 ≤ b
  heven : 2 ∣ b
  hw2 : 2 * D ≤ w₂
  hw3 : 2 * D ≤ w₃
  hG : 2 * (Real.log b + 4) ≤ G
  hT0 : 1 ≤ T₀
  hQ : QT b a e 1 T₀ ≤ b ^ K₁
  hV : VT b (c + 2) f 2 T₀ ≤ b ^ K₂
  hD : K₂ + 2 ≤ D
  hLam : StabIndex b K₁ D
  hp : pT b a e 1 T₀ ≤ D
  hs : sT b (c + 2) f 2 T₀ ≤ D
  hTmono : StrictMono T
  hT : T 0 = T₀
  hsmall : ∀ J : ℕ, ∑ j ∈ range J,
    8 * G ^ (2 * (pT b a e 1 (T (j + 1)) + sT b (c + 2) f 2 (T (j + 1)))) / (T j : ℝ) ≤ Esmall
/-- the bound for one power at a large frequency: dyadic and non-dyadic case together -/
noncomputable def eta10 (b w D K₁ K₂ : ℕ) : ℝ :=
  Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
    + 2 * (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2))
/-- the error of the comparison on the large frequencies -/
noncomputable def Ebig10 (b w₂ w₃ D a e c f K₁ K₂ T₀ : ℕ) (G : ℝ) : ℝ :=
  4 * G ^ (2 * (pT b a e 1 T₀ + sT b (c + 2) f 2 T₀)) *
    (eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂)

theorem shell_point' (T : ℕ → ℕ) (hpos : ∀ j, 0 < T j) (z : ℝ) (hz : z < 1 / (T 0 : ℝ)) :
    ∀ J, 1 / (T J : ℝ) ≤ z →
      z ≤ ∑ j ∈ range J, (if 1 / (T (j + 1) : ℝ) ≤ z then 1 / (T j : ℝ) else 0)
/-- D6: the small frequencies, abstractly -/
theorem shells_abs {ι : Type*} (S : Finset ι) (Δ z : ι → ℝ) (hΔ : ∀ h, 0 ≤ Δ h)
    (T : ℕ → ℕ) (hT : StrictMono T) (hT0 : 1 ≤ T 0) (Lv : ℕ → ℝ)
    (hlev : ∀ j, ∑ h ∈ S.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ z h), Δ h ≤ Lv j)
    (E : ℝ) (hE : ∀ J, ∑ j ∈ range J, Lv j / (T j : ℝ) ≤ E) :
    ∑ h ∈ S.filter (fun h => z h < 1 / (T 0 : ℝ)), Δ h * z h ≤ E
theorem prod_le_pow_of_blocks' (f : ℕ → ℝ) (ρ : ℝ) (D L : ℕ) (hf0 : ∀ i, 0 ≤ f i)
    (hf1 : ∀ i, f i ≤ 1) (nb : ℕ)
    (hgood : ∀ k < nb, ∃ i, D + k * L ≤ i ∧ i < D + k * L + L ∧ f i ≤ ρ) :
    ∏ i ∈ Ico D (D + nb * L), f i ≤ ρ ^ nb
theorem stabIndex_mono {b K Λ Λ' : ℕ} (h : StabIndex b K Λ) (hΛ : Λ ≤ Λ') :
    StabIndex b K Λ'
theorem norm_Flow_le {b w : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) (θ : ℝ) (h : ℕ) :
    ‖Flow b w θ h‖ ≤ ∏ j ∈ range w, g10 b (digit b j h)
theorem norm_FlowM_le {b w D : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) (θ : ℝ) (h : ℕ) :
    ‖FlowM b w D θ h‖ ≤ ∏ j ∈ range w, g10 b (digit b j h)
theorem Flow_split {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (h : ℕ) :
    Flow b w θ h
      = (∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D), philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
theorem FlowM_split {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (h : ℕ) :
    FlowM b w D θ h
      = (∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D), (mu θ * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
/-- the edge factor of `Flow` and of `FlowM` is the same; its envelope -/
theorem norm_edge_le {b w D p s : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) (hw : 2 * D ≤ w) (hp : p ≤ D)
    (hs : s ≤ D) (θ : ℝ) (h : ℕ) :
    ‖∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))‖
      ≤ (∏ i ∈ Ico (w - p) w, g10 b (digit b i h)) * ∏ i ∈ range s, g10 b (digit b i h)
/-- §7.2 for one power -/
theorem mid_bound10 {b w D K₁ K₂ h : ℕ} (hb : 20 ≤ b) (he : 2 ∣ b) (hw : 2 * D ≤ w)
    (hD : K₂ + 2 ≤ D) (hLam : StabIndex b K₁ D) (θ : ℝ) (r : ℚ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w) :
    ‖∏ i ∈ Ico D (w - D), philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
      - ∏ i ∈ Ico D (w - D), (mu θ * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))‖
      ≤ eta10 b w D K₁ K₂

variable {b w₂ w₃ D a e c f K₁ K₂ T₀ N₁ M : ℕ} {G Esmall : ℝ} {T : ℕ → ℕ}

/-- the two rationals of a large frequency -/
theorem big_rat (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (h : ℕ × ℕ) (hZ : 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.1 : ℝ) / (b : ℝ) ^ w₂ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₂) ∧
      (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.2 : ℝ) / (b : ℝ) ^ w₃ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₃)
theorem level_mass10 (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) (T' : ℕ) (hT' : 1 ≤ T') :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖), ‖Delta10 b w₂ w₃ D θ h‖
      ≤ 8 * G ^ (2 * (pT b a e 1 T' + sT b (c + 2) f 2 T'))
theorem big_sum10 (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
      ≤ Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G
/-- **the raw Proposition 7.3** for one character `j` (proved in `Compose.lean` from the three above) -/
theorem compare10 (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) :
    ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G
/-- Proposition 7.3 for the sums over `A_b` (proved in `Compose.lean`) -/
theorem chi_compare (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (θ : ℝ) :
    ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ‖
      ≤ M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G)
```

| name | proof | model in the core (`Compare.lean`) | |
|---|---|---|---|
| `shell_point'`, `prod_le_pow_of_blocks'` | copy of the private lemmas (20 and 22 lines) | `shell_point`, `prod_le_pow_of_blocks` | ★ |
| `shells_abs` | D6 | `shells` (l.215–275), with `Zc`, `Delta`, `level_mass` replaced by `z`, `Δ`, `hlev`; add the case z ≤ 0 | ★★ |
| `stabIndex_mono` | `(h δ hδ hi).trans (pow_dvd_pow b hΛ)` | | ★ |
| `norm_Flow_le`, `norm_FlowM_le` | §5.3: `norm_prod`, `Finset.prod_le_prod₀`, core `cell hb (hi) h`, `norm_philow_le`/`norm_mu_phi_le` then `norm_phihalf_le_g`; reflect by `Finset.prod_range_reflect` | `norm_Fhat_le` (l.71–77) | ★★ |
| `Flow_split`, `FlowM_split` | `range w = (range D ∪ Ico (w-D) w) ∪ Ico D (w-D)`, disjoint (restate the core's private `range_split`, `disj_split`), `Finset.prod_union`; for `FlowM` evaluate the `if` on each part (`Finset.prod_congr`) | l.110–117, `hfac` in `big_sum` | ★ |
| `norm_edge_le` | §5.6 Edge: as `hedge` in the core's `big_sum` (l.629–659) with `env b θ` replaced by `g10 b` and the cell step by `norm_philow_le`, `norm_phihalf_le_g` | `big_sum` | ★★ |
| `mid_bound10` | §5.6 Middle. `by_cases hs : BSmooth b (r - xJ b 0)` (rewrite `xJ b 0 = 0` by `simp [xJ]` where needed). Smooth: as `mid_smooth` (l.347–425) but simpler (no `A`, no `phi b A` factor): per position `norm_philow_sub_le` at `u`, periodicity, then `norm_prod_sub_prod_le`. Not smooth: as `mid_none` (l.452–535) without the θ-shift: `hgoodpos` uses `distInt_ge_sub` and `norm_phihalf_le_rho`; both products ≤ `(24/25)^nb`; `norm_sub_le` | `mid_smooth`, `mid_none` | ★★★ |
| `big_rat` | `transfer10 hW _ S H.hT0 hZ` gives two `InArc`; unfold: `r.den ≤ QT … ≤ b^K₁` (`H.hQ`), `V/b^w ≤ b^K₂/b^w` (`H.hV`, `div_le_div_of_nonneg_right`) | first lines of `mid_bound` (l.551–554) | ★ |
| `level_mass10` | §5.5: subset of the product of the two arc sets (`Finset.filter_subset`-style, `transfer10`), `‖Δ‖ ≤ 2 Γ₂ Γ₃`, `Finset.sum_product`, `Finset.sum_mul_sum`, `arc_mass_full` twice | `level_mass` (l.137–191) | ★★ |
| `big_sum10` | §5.6 Sum: `Δ = (F₂ − F₂ᵐ) F₃ + F₂ᵐ (F₃ − F₃ᵐ)` (`ring`), `Flow_split`, `FlowM_split`, `norm_edge_le`, `mid_bound10` via `big_rat`, `norm_Z10_le_one`, `arc_mass` twice (`hps : p + s ≤ w` from `H.hp`, `H.hs`, `H.hw2`/`H.hw3`) | `big_sum` (l.604–700) | ★★★ |
| `compare10`, `chi_compare` | compiled in `Scratch10/Compose.lean` (45 and 40 lines): copy | `compare` (l.703–719) | done |

### 6.8 `Invert` (PROOF §8, first half; D7)

```lean
/-- the model's count at `v`: `Σ_{n∈A_b} P(Bin(b − 4D, 1/2) = v − S_edge(n))` -/
noncomputable def qmod10 (b w₂ w₃ D N₁ M v : ℕ) : ℝ :=
  ∑ t ∈ (range M).filter (Cong b N₁),
    if Sedge b w₂ w₃ D N₁ t ≤ v then
      ((b - 4 * D).choose (v - Sedge b w₂ w₃ D N₁ t) : ℝ) / 2 ^ (b - 4 * D) else 0

theorem chi10_coeff {b w₂ w₃ N₁ M : ℕ} (hw : w₂ + w₃ = b) (θ : ℝ) :
    chi10 b w₂ w₃ N₁ M θ = ∑ v ∈ range (b + 1),
      ((((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = v)).card : ℝ) : ℂ)
        * ee (θ * v)
theorem mu_pow (θ : ℝ) (N : ℕ) :
    mu θ ^ N = ∑ y ∈ range (N + 1), (((N.choose y : ℝ) / 2 ^ N : ℝ) : ℂ) * ee (θ * y)
theorem chiM10_coeff {b w₂ w₃ D N₁ M : ℕ} (hD : 4 * D ≤ b) (θ : ℝ) :
    chiM10 b w₂ w₃ D N₁ M θ
      = ∑ v ∈ range (b + 1), (qmod10 b w₂ w₃ D N₁ M v : ℂ) * ee (θ * v)
theorem inversion10 {b w₂ w₃ D N₁ M : ℕ} (hw : w₂ + w₃ = b) (hD : 4 * D ≤ b) (E : ℝ)
    (hE : ∀ θ : ℝ, ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ‖ ≤ E) (s : ℕ) (hs : s ≤ b) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = s)).card : ℝ)
      - qmod10 b w₂ w₃ D N₁ M s| ≤ E
```

| name | proof | needs | |
|---|---|---|---|
| `chi10_coeff` | group the sum over `filter Cong` by the value of `Scnt` (≤ b by `Scnt_le`): `Finset.sum_fiberwise_of_maps_to`, then each fibre is constant: `Finset.sum_const`, `Finset.filter_filter` (as the core's `chi_coeff`) | `Finset.sum_fiberwise_of_maps_to`, `Scnt_le` | ★★ |
| `mu_pow` | `mu θ = (1 + ee θ)/2`; `add_pow`; `ee θ ^ y = ee (θ * y)` (`ee` of a natural multiple: induction with `ee_add`, or the core's `ee_sum` with a constant); `div_pow` | `add_pow`, `Finset.sum_div` | ★★ |
| `chiM10_coeff` | D7: for each t, `mu_pow` with N = b − 4D, multiply by `ee (θ * Sedge)`, `ee_add`; reindex y ↦ v = Sedge + y inside `range (b + 1)` (`Finset.sum_bij'` or: extend the sum over v by zeros with `Finset.sum_ite`/`Nat.choose_eq_zero_of_lt`; `Sedge_le`, `hD`); exchange with the sum over t (`Finset.sum_comm`) | `mu_pow`, `Sedge_le`, `Nat.choose_eq_zero_of_lt` | ★★★ |
| `inversion10` | `coeff_extract (b + 1) (fun v => (c_v : ℂ) - (q v : ℂ)) E (by omega) ?_ s (by omega)`; the hypothesis at k is `hE (k/(b+1))` after `chi10_coeff`, `chiM10_coeff`, `Finset.sum_sub_distrib`, and `ee ((k/(b+1)) * v) = ee (k * v / (b+1))`; conclusion through `Complex.norm_real`, `Real.norm_eq_abs` (`‖((x - y : ℝ) : ℂ)‖ = |x - y|`) | core `coeff_extract` | ★★ |

### 6.9 `Binom` (Lemmas 8.1, 8.2; D8)

```lean
theorem central_sq (m : ℕ) (hm : 1 ≤ m) : 16 ^ m ≤ ((2 * m).choose m) ^ 2 * (4 * m)
theorem choose_ratio (m y : ℕ) (hy : y ^ 2 ≤ m) :
    ((2 * m).choose m : ℤ) * ((m : ℤ) - (y : ℤ) ^ 2) ≤ ((2 * m).choose (m + y) : ℤ) * m
theorem choose_near_central {m x d : ℕ} (hm : 1 ≤ m) (hd : 2 * d ^ 2 ≤ m) (h1 : m ≤ x + d)
    (h2 : x ≤ m + d) : (4 : ℝ) ^ m / (4 * Real.sqrt m) ≤ ((2 * m).choose x : ℝ)
```

| name | proof | needs | |
|---|---|---|---|
| `central_sq` | **compiled** (Appendix B): D8 (a), `Nat.le_induction`; work with `Nat.centralBinom` and convert by `Nat.centralBinom_eq_two_mul_choose`; the step is `nlinarith` on the displayed chain or `Nat.le_of_mul_le_mul_left` after `calc` | `Nat.succ_mul_centralBinom_succ` | ★★ |
| `choose_ratio` | D8 (b): prove `∀ y ≤ m, (c : ℤ) * (m - y^2) ≤ C(2m, m+y) * m` by induction on y; step from `Nat.choose_succ_right_eq (2*m) (m+y)` : `C(2m, m+y+1) * (m+y+1) = C(2m, m+y) * (2m - (m+y))`, cast to ℤ (`2*m - (m+y) = m - y` needs y ≤ m), the identity of D8 (b) by `ring`, cancel by `le_of_mul_le_mul_right` | `Nat.choose_succ_right_eq` | ★★ |
| `choose_near_central` | D8 (c): if x ≥ m put y := x − m, else use `Nat.choose_symm` (`(2m).choose (2m - x) = (2m).choose x`, x ≤ 2m) with y := m − x; y ≤ d so 2y² ≤ m; from `choose_ratio` in ℝ: `C(2m,x) * m ≥ C(2m,m) * (m - y²) ≥ C(2m,m) * m/2`; from `central_sq`: `(C(2m,m) * 2√m)² ≥ (4^m)²` so `C(2m,m) ≥ 4^m/(2√m)` (`Real.sq_sqrt`, `pow_le_pow_left₀`/`abs_le_of_sq_le_sq'`) | `Nat.choose_symm`, `Real.sq_sqrt` | ★★ |

### 6.10 `Params` (PROOF §9)

```lean
/-- `G = 2(⌊log₂ b⌋ + 5)` -/
noncomputable def G10 (b : ℕ) : ℝ := 2 * ((Nat.log 2 b : ℝ) + 5)
/-- the levels `T(j) = (b³·2^j)²`; `T₀ = b⁶` -/
def T10 (b j : ℕ) : ℕ := (b ^ 3 * 2 ^ j) ^ 2

theorem stabIndex_two_pow (k K : ℕ) : StabIndex (2 ^ k) K K
theorem G10_eq {b k : ℕ} (hb : b = 2 ^ k) : G10 b = 2 * ((k : ℝ) + 5)
theorem G10_pow_le {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) : G10 b ^ 1600 ≤ (b : ℝ)
theorem T10_strictMono {b : ℕ} (hb : 1 ≤ b) : StrictMono (T10 b)
theorem hsmall_term {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (j : ℕ) :
    8 * G10 b ^ (2 * (pT b 257 84 1 (T10 b (j + 1)) + sT b (707 + 2) 232 2 (T10 b (j + 1))))
        / (T10 b j : ℝ)
      ≤ 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * (1 / 2 : ℝ) ^ j
theorem hyp10 {b k w₂ w₃ : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    Hyp10 b w₂ w₃ 1500 257 84 707 232 506 1395 (b ^ 6) (G10 b) (T10 b)
      (32 * G10 b ^ 14 / (b : ℝ) ^ 3)
theorem eta10_le {b k w : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hw : w ≤ b) (hw3 : b ≤ 3 * w) :
    eta10 b w 1500 506 1395 ≤ 3 / (b : ℝ) ^ 8
theorem eadd10 {b k w₂ w₃ : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hw : w₂ + w₃ = b)
    (hw2 : b ≤ 3 * w₂) (hw3 : b ≤ 3 * w₃) :
    32 * G10 b ^ 14 / (b : ℝ) ^ 3 + Ebig10 b w₂ w₃ 1500 257 84 707 232 506 1395 (b ^ 6) (G10 b)
      ≤ 1 / (b : ℝ) ^ 2
```

| name | proof | needs | |
|---|---|---|---|
| `stabIndex_two_pow` | D5: `intro δ hδ ⟨i, hi⟩`; `rw [← pow_mul] at hi hδ ⊢`; `(Nat.dvd_prime_pow Nat.prime_two).1 hi` gives δ = 2^v; `Nat.pow_le_pow_iff_right` gives v ≤ k*K; `pow_dvd_pow` | `Nat.dvd_prime_pow`, `Nat.prime_two` | ★ |
| `G10_eq` | `Nat.log_pow (by norm_num) k` | `Nat.log_pow` | ★ |
| `G10_pow_le` | §5.5: `threshold_nat (g := 1600) (by norm_num) k (…)`: the hypothesis `2 * 1600 * (2 * Nat.clog 2 1600 + 3) ≤ k` from `Nat.clog_le_of_le_pow` **after `generalize`** (compiled snippet at the end of `Extra.lean`); cast `(k+5)^3200 ≤ 2^k` to ℝ; `(2 * x)^1600 ≤ x^3200` for x = k + 5 ≥ 2 (`mul_pow`, `pow_le_pow_left₀`, `2^1600 ≤ x^1600`). Alternatively the crude package's `crude_threshold` gives `((Nat.log 2 b : ℝ) + 5)^(2*1600) ≤ b` directly | crude `threshold_nat` or `crude_threshold` | ★★ |
| `T10_strictMono` | `strictMono_nat_of_lt_succ`; `b^3 * 2^j < b^3 * 2^(j+1)`, squares | `Nat.pow_lt_pow_left` | ★ |
| `hsmall_term` | §5.5: core `G_pow_le (a := 257) (e := 84) (c := 709) (f := 232) (a' := 1) (κ₀ := 2) (k := 4)` with `hab : 2^1227 ≤ b` (`Nat.pow_le_pow_right`, k ≥ 1227; do **not** evaluate 2^1227) and `hk := G10_pow_le` (`4 * (2*84+232) = 1600`); square root of `(x^2)^2 ≤ y^2`; then real algebra with `T10 b j = b^6 * 4^j` | core `G_pow_le` | ★★ |
| `hyp10` | field by field as in §5.5–5.6: `hG` from crude `log_le_G`; `hQ`, `hV`, `hp`, `hs` by `Nat.clog_le_of_le_pow` and monotonicity of powers of b with `2^257 ≤ b`, `2^515 ≤ b`, `2^712 ≤ b` (as the crude package's `crude_hQ`, `crude_hV4`, `crude_hp`, `crude_hs`, which are stated for `expA d` and cannot be applied); `hLam` from `stabIndex_two_pow` and `stabIndex_mono`; `hsmall` from `hsmall_term` and `sum_geometric_two_le` (`Finset.mul_sum`) | `hsmall_term` | ★★ |
| `eta10_le`, `eadd10` | §5.7; `rho_pow` (core); `pow_le_pow_of_le_one` for the exponent; `2^k ≥ 2^40 * (k - 39)` from `Nat.lt_two_pow_self` | core `rho_pow` | ★★ |

Keep `Hyp10`/`Ebig10` terms with these numerals out of the context of `linarith`, `nlinarith`, `positivity`
(Appendix A): prove each numerical step as its own lemma about real numbers x, G, b.

### 6.11 `Main`

```lean
theorem card_cong_lower {b w₂ w₃ N₁ M : ℕ} (hb : 64 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    (M : ℝ) ≤ 2 * b * (((range M).filter (Cong b N₁)).card : ℝ)
theorem qmod_lower {b k w₂ w₃ N₁ M : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (4 * Real.sqrt b)
      ≤ qmod10 b w₂ w₃ 1500 N₁ M (b / 2)
/-- the last step in real numbers (proved in `Compose.lean`) -/
theorem final_arith {A C q M b : ℝ} (hb : 256 ≤ b) (hA0 : 0 ≤ A)
    (hinv : |C - q| ≤ M * (1 / b ^ 2)) (hq : A / (4 * Real.sqrt b) ≤ q) (hA : M ≤ 2 * b * A) :
    A / (8 * Real.sqrt b) ≤ C
theorem main10 …      -- §1.3; proved in `Compose.lean` (as `main10'`) from the statements above
theorem conj10_holds : Niceness.conj10      -- proved in `Final.lean` (Appendix B)
```

| name | proof | needs | |
|---|---|---|---|
| `card_cong_lower` | §5.7: `count_res_bound (q := b - 1) _ M (N₁ : ℤ) 0` gives `|(b-1) * cnt - M| ≤ b - 1` for cnt = #{t < M : N₁ + t ≡ 0 [ZMOD b-1]}; that set is inside `filter (Cong b N₁)` (`Int.ModEq`, `Int.natCast_dvd_natCast`, `Dvd.dvd.mul_right`/`dvd_add` on n²(1 + n)); M ≥ 2b from `S.s2`, `S.hw2` (b^6 ≤ b^w₂ ≤ b²M² ⟹ b² ≤ M: `Nat.pow_le_pow_iff_left`) | core `count_res_bound` | ★★ |
| `qmod_lower` | §5.7: each summand of `qmod10 … (b/2)`: `Sedge ≤ 4 * 1500 ≤ b / 2`, so the `if` is true; `b - 4*1500 = 2 * (b/2 - 3000)` (b even); `choose_near_central (m := b/2 - 3000) (d := 3000)`; `4^m / 2^(2m) = 1`; `√m ≤ √b`; then `Finset.sum_le_sum` and `Finset.sum_const` | `choose_near_central`, `Sedge_le`, `Real.sqrt_le_sqrt` | ★★ |
| `final_arith`, `main10`, `conj10_holds` | compiled | | done |

## 7. Milestones

Method as in `LEANC` (`LEANC/README.md`, `BRIEF-C.md`): each leg in its own clone of the package with the package
directory `.lake/packages` linked, one `lake build Conj10.<Module>` at a time, hand-in under
`~/research/leanc/integration.lock`. One leg ≈ 500–900 proved lines.

| id | content | lines | depends on | state |
|---|---|---|---|---|
| S0 | **Skeleton.** Package `conj10` from `scratch-10` (same `lakefile.toml` with the names changed, manifest, toolchain, linked packages). Split `Scratch10/Defs.lean`, `Extra.lean`, `Compose.lean`, `Final.lean`, `Try1.lean`, `Try2.lean` into the 12 modules of §2.2; every statement of §6 present; already proved and to be kept (Appendix B): `conj10_holds`, `main10`, `final_arith`, `compare10`, `chi_compare`, `structure_arith`, `phase_poly`, `philow_eq`, `central_sq`, `abel_bound`, `periodic_fourier`, `lowc_succ`, `countP_digits`, `g10_nonneg`, `g10_le_one`. `lake build` green with `sorry` warnings only; `Check.lean` prints the axioms (with `sorryAx`). | 600 (mostly statements) | — | scratch done |
| T1 | `Weyl2`: `invTwo` (D3) | 400 | S0 | |
| T2 | `Basic`, `Bridge`: the bridge lemmas, `I_structure` (D1) | 510 | S0 | |
| T3 | `Local`, `Expand`: D4, the two expansions, `chi_sub10` (D2.1) | 660 | S0 | |
| T4 | `Transfer`, `Invert`, `Binom`: `transfer10` (D2.2), `inversion10` (D7), D8 | 660 | S0 | |
| T5 | `Compare`: `shells_abs`, `mid_bound10`, `level_mass10`, `big_sum10` (D5, D6) | 750 | S0 | |
| T6 | `Params`, `Main`: `hyp10`, `eadd10`, `card_cong_lower`, `qmod_lower` | 710 | S0 | |
| A | Audit (a fresh agent; `LEANC/BRIEF-AUDIT.md` as the model): clean rebuild, no `sorry`/`axiom`/`native_decide`, `#print axioms conj10_holds` = `propext`, `Classical.choice`, `Quot.sound`; his statement byte-identical to a fresh clone; no name of his redefined or shadowed; README | — | T1–T6 | |

**Order (riskiest first, two builders at a time):** round 1: T1 ∥ T5 (the two legs with the least precedent: the new
inverse theorem, and the long comparison); round 2: T3 ∥ T2; round 3: T4 ∥ T6. After S0 no leg waits for another:
every module compiles against the statements of its imports. If a statement has to change in form, the runner
records it in the package's `NOTES.md` and the director re-runs the dependants' builds.

**Estimate:** S0 (20–30 min, one runner) + 6 legs in 3 rounds (the legs of `LEANC` took 10–40 min each; T5 and T3
are the longest, comparable to `LEANC`'s C1 and C3) + audit: **7 relay legs, about 2–3 hours of wall time** with two
builders, if no leg has to be split. T5 may need a second leg (split at `mid_bound10` | `level_mass10`, `big_sum10`).

## 8. Risks and open choices

### 8.1 Risks, most serious first

1. **`Compare` (T5) is long and index-heavy** (products over two coordinates, reflected digit indices, three
   finite sums). Mitigation: every lemma has a line-numbered model in the audited core (§6.7); the composition
   (`compare10`, `chi_compare`) is already compiled; `arc_mass`/`arc_mass_full` are applied per coordinate, so no
   two-dimensional arc lemma is needed.
2. **`strip_cubic` (T1)** has no model in the existing packages: a finite Fourier expansion of a periodic factor,
   a choice of the best l and of the best partial sum, Abel summation with a telescoping variation bound.
   Mitigation: the two auxiliary lemmas are isolated, tested ([bc §4]) and already proved (`abel_bound`,
   `periodic_fourier`, Appendix B); the statement leaves the constant free
   (2π or 6π). Fall-back: the written proof's route by residue classes (Step 3 of Proposition 4.5), about twice as
   long; `invTwo`'s statement and everything downstream are unaffected (only the exponents inside `Weyl2`).
3. **Large numerals.** `Hyp10 … 1500 257 84 707 232 506 1395 (b ^ 6) …`, `Ebig10 …`, `pT`, `sT` contain 2²⁵⁷, 2⁷¹⁰, and
   the statement has 2^80000. Seen in the scratch package: `linarith`/`nlinarith`/`field_simp` and `omega` fail with
   "maximum recursion depth" when such terms are in the context or the goal (Appendix A). Mitigation: numerical
   steps as separate lemmas over abstract reals/naturals (`final_arith`, `hsmall_term`, `eta10_le`); never evaluate
   a power (`Nat.pow_le_pow_right`, `Nat.pow_le_pow_iff_right`); `generalize` atoms before `omega`. T6 is where this
   bites; the crude package's `Params.lean` (409 lines, same kind of statements) is the model.
4. **`chi_sub10` (T3)**: the exchange of the sums over t, j, h₂, h₃ with three merged phases. Not attempted in Lean
   here. Mitigation: the three-step route of §6.5; the core's `chi_expansion`/`chiJ_expansion` (`Model.lean`) do the
   one-dimensional analogue; [bc §2] confirms the identity numerically.
5. **`I_structure` (T2)** is elementary but fiddly (natural subtraction in exponents, sixth powers, `Nat.find`).
   Mitigation: the helper statements of §6.2 are compiled, the arithmetic core (`structure_arith`) is proved, [bc
   §1b] checks every field at 275 bases.
6. **The mathematics.** The written proof was read by AI agents only. Every step that the design uses was
   re-derived here, and the eight departures are proved in §4; no gap was found. What the design does **not**
   re-prove on paper line by line is what it takes over from the audited Lean packages (`invTop`, the core). A
   mistake in §4–§5 would surface in the corresponding leg as a statement that cannot be proved; the statements of
   the chain are compiled, so such a repair stays local unless it changes a constant in `hyp10`/`eadd10`.
7. **Build time/heartbeats** on eventeo (6 slow cores): the core's `Compare` needed no `maxHeartbeats` change, but
   `gcongr`/`congr 1` on goals with `(b:ℂ)⁻¹ * ∑ …` timed out there (`LEANC/digitsum-crude/NOTES.md`, C4); use
   explicit `mul_le_mul` and `Finset.sum_congr`.

### 8.2 Open choices (the director's)

- **O1. Dependence on his `Lemmas.lean`.** `Bridge` uses `Niceness.mem_lengthRoots` from
  `NicenessConjectures.Lemmas` (his, proved, standard axioms). Default: import it. Alternative: copy its proof
  (18 lines) into `Bridge` under the name `Conj10.mem_lengthRoots'`.
- **O2. The constants.** c = 1/8 and B = 2^80000 are what is shortest. c can be pushed towards √(2/π) only with a
  sharper binomial bound (Wallis) and a smaller error; B towards 2^36369 only by redoing the levels with ratio 2
  and cube roots. Not recommended.
- **O3. All even bases.** T₁₀ uses b = 2ᵏ only in `stabIndex_two_pow`, `G10_eq` and the threshold. For every even b
  with b mod 5 ≠ 1 the same proof works with D depending on b (`stabIndex_log` gives Λ = K₁(⌊log₂ b⌋ + 1)); this
  is a stronger theorem than `conj10` asks (noted in `IDEAS.md`), about 150 lines more in `Params`. Default: not done.
- **O4. Where `norm_ee_sub_le` lives.** It is private in the core. Default: restate it in `Weyl2` and let `Local`
  prove its one use directly from `Real.norm_exp_I_mul_ofReal_sub_one_le` (keeps `Local` independent of `Weyl2`).
- **O5. `InvTwo` as a general theorem.** `invTwo` is of independent use (both top coefficients, degree 3). It could
  later move to `WeylTop` (for every degree, by the same Fourier-and-Abel step); not needed here.

### 8.3 What would change the architecture

- A decision to follow the written Lemma 6.1 (pigeonhole over residue classes) instead of D2: `Setup` would carry
  the class structure (Lemma 1.2), `Expand` and `Transfer` change, `Compare` and everything after it stay.
- A revision of the core that abstracts `Compare` over the frequency type: `Conj10.Compare` would shrink to the
  two-coordinate envelope lemmas; nothing else changes.
- A both-coefficients theorem in `WeylTop`: `Weyl2` disappears; `Transfer` takes its exponents.

### 8.4 Not settled by this blueprint

- No proof of §6 was attempted in Lean beyond those listed as compiled (Appendix B); line estimates are by analogy
  with the core (its `Compare` 770, `Model` 426, `Transfer` 136, crude `Params` 409 lines).
- Whether `strip_cubic` is best proved with the telescoped variation (2π) or term by term (6π).
- Whether `lens_iff_six` is more convenient with `max`/`min` (as stated) or with four separate inequalities.
- The exact form of the `README` of the package (definition of done, item 4) is left to the last runner.

## Appendix A. Names that do not exist in this Mathlib, and pitfalls

Tried and absent (v4.36.0): `Nat.choose_symm_diff` (use `Nat.choose_symm : k ≤ n → n.choose (n - k) = n.choose k`);
`Complex.norm_exp_I_mul_ofReal_sub_one_le` (it is `Real.norm_exp_I_mul_ofReal_sub_one_le : ‖exp (I * x) - 1‖ ≤ ‖x‖`);
`Nat.four_pow_le_two_mul_add_one_mul_central_binom` is deprecated (`…_centralBinom`, stated with `n.centralBinom`).
From `LEANC/BLUEPRINT.md` (still true): `div_le_div_iff` (use `div_le_div_iff₀`); `pow_le_pow_left`,
`pow_le_pow_right` (use `pow_le_pow_left₀`, `pow_le_pow_right₀`); `Finset.prod_le_prod` is the ordered-monoid version
(for reals `Finset.prod_le_prod₀`, `Finset.prod_le_one₀`); `round_neg`; `push_neg` is deprecated (`push Not`);
`Nat.pow_pred_clog_lt_self` takes `b` explicitly and no `1 < b`.

Names checked and used above (logs `names-01.log`, `extra-03.log`, `try1-02.log` in `scratch-10/logs/`), among them:
`Finset.sum_range_by_parts`, `Finset.sum_range_sub`, `Finset.sum_range_succ'`, `Finset.sum_range_add`,
`Finset.sum_product`, `Finset.sum_product'`, `Finset.sum_mul_sum`, `Finset.sum_fiberwise_of_maps_to`,
`Finset.card_eq_sum_card_fiberwise`, `Finset.prod_range_reflect`, `Finset.prod_Ico_consecutive`,
`Finset.prod_Ico_eq_prod_range`, `Finset.prod_le_prod_of_subset_of_le_one₀`, `Finset.exists_max_image`,
`Finset.exists_le_of_sum_le`, `sum_geometric_two_le`, `strictMono_nat_of_lt_succ`, `pow_le_pow_of_le_one`,
`Nat.clog_le_of_le_pow`, `Nat.le_pow_clog`, `Nat.log_pow`, `Nat.lt_two_pow_self`, `Nat.dvd_prime_pow`,
`Nat.digits_def'`, `Nat.digits_length_le_iff`, `Nat.lt_digits_length_iff`, `Nat.getD_digits`, `List.countP_cons`,
`List.countP_append`, `Nat.find_min'`, `Nat.pow_le_pow_iff_left`, `Nat.pow_lt_pow_iff_left`,
`Nat.pow_le_pow_iff_right`, `Nat.pow_lt_pow_iff_right`, `Nat.succ_mul_centralBinom_succ`,
`Nat.centralBinom_eq_two_mul_choose`, `Nat.choose_succ_right_eq`, `Nat.choose_eq_zero_of_lt`, `Nat.le_induction`,
`add_pow`, `Rat.den_dvd`, `Rat.divInt_eq_div`, `Int.natCast_dvd_natCast`, `Complex.norm_real`,
`Complex.norm_natCast`, `Real.mul_self_sqrt`, `Real.sq_sqrt`, `Real.sqrt_le_sqrt`, `abs_le_of_sq_le_sq'`.

Pitfalls met in the scratch package:

- `omega` does not prove the arithmetic of D1 (a), (c) from `b % 5 ≠ 1` directly; split on `b % 5` first (Appendix
  B, `structure_arith`). `omega` accepts `max` and `min`.
- "maximum recursion depth" from `linarith`/`nlinarith`/`field_simp` when `H : Hyp10 … (numerals) …` or
  `hE : … Ebig10 … ≤ …` is in the context: isolate the arithmetic (`final_arith`) or `clear` them. Hypotheses like
  `hk : 80000 ≤ k`, `hb : b = 2 ^ k` are harmless.
- "maximum recursion depth" from `omega` on a goal containing `Nat.clog 2 1600`: `generalize` it first.
- `field_simp; ring` left `↑x * t` against `t * ↑x` inside `ee (…)` under a sum: `generalize` the sums and the
  exponentials before `field_simp` (Appendix B, `philow_eq'`).
- `2 ^ 80000` in `conj10_holds` gives only a linter warning; do not let any tactic evaluate it.
- From `LEANC/digitsum-crude/NOTES.md`: `gcongr`/`congr 1` time out on goals with `(b:ℂ)⁻¹ * ∑ …`; `rw [← abs_of_pos h]`
  rewrites every occurrence; `maxHeartbeats` is per declaration, so split long proofs into lemmas.

## Appendix B. What is compiled in the scratch package, verbatim

`eventeo:~/research/leanc/scratch-10/` (Lean v4.36.0; builds with `nice -n 10 lake build Scratch10.<File>`):
`Scratch10/Defs.lean` (all definitions and the 49 main statements of §1.3 and §6, with `sorry`), `Extra.lean` (37
helper statements of §6 with `sorry`; `structure_arith` and `phase_poly` proved; name checks), `Compose.lean` and
`Final.lean` (no `sorry`), `Try1.lean` and `Try2.lean` (six trial proofs, no `sorry`), `Names.lean`, `Names2.lean`,
`Probe.lean` (name and tactic probes). The proofs below are copied from those files so that they survive the scratch package.

**`conj10_holds` from `main10` and the bridge lemmas** (`Final.lean`; imports `Scratch10.Defs`):

```lean
theorem conj10_holds : Niceness.conj10 := by
  refine ⟨1 / 8, by norm_num, 2 ^ 80000, ?_⟩
  rintro b ⟨k, hk3, hk4, hbk⟩ hB
  have hk : 80000 ≤ k := by
    rw [hbk] at hB
    exact (Nat.pow_le_pow_iff_right (by norm_num)).1 hB
  have hb64 : 64 ≤ b := by
    rw [hbk]
    calc 64 = 2 ^ 6 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hb2 : 2 ≤ b := by omega
  have he : 2 ∣ b := by rw [hbk]; exact dvd_pow_self 2 (by omega)
  have h5 : b % 5 ≠ 1 := by rw [hbk]; exact two_pow_mod_five hk4
  obtain ⟨N₁, M, S, hI, hlen⟩ := I_structure hb64 h5
  -- `A b` as a filter of an interval
  have hIeq : Niceness.I b = Ico N₁ (N₁ + M) := by
    ext n; rw [hI, Finset.mem_Ico]
  have hA : Niceness.A b = (Ico N₁ (N₁ + M)).filter (fun n => (b - 1) ∣ n ^ 2 + n ^ 3) := by
    show (Niceness.I b).filter (Niceness.DigitSumOK b 2 3) = _
    rw [hIeq]
    exact Finset.filter_congr fun n _ => digitSumOK_iff hb2 he
  have hcardA : (Niceness.A b).card = ((range M).filter (Cong b N₁)).card := by
    rw [hA, card_filter_shift]; rfl
  have hcardG : ((Niceness.A b).filter (fun n => Niceness.lowHalfCount b n = b / 2)).card
      = ((range M).filter (fun t => Cong b N₁ t ∧
          Scnt b ((2 * b + 3) / 5) (b - (2 * b + 3) / 5) N₁ t = b / 2)).card := by
    rw [hA, Finset.filter_filter, card_filter_shift]
    congr 1
    refine Finset.filter_congr fun t ht => ?_
    obtain ⟨h2, h3⟩ := hlen t (Finset.mem_range.1 ht)
    rw [lowHalfCount_eq hb2 h2 h3]
    rfl
  rw [hcardA, hcardG]
  have hmain := main10 hk hbk S
  have hsq : 0 < Real.sqrt (b : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast (by omega : 0 < b))
  calc 1 / 8 * (((range M).filter (Cong b N₁)).card : ℝ) / Real.sqrt (b : ℝ)
      = (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt (b : ℝ)) := by
        field_simp
    _ ≤ _ := hmain
```

**`compare10`, `chi_compare`, `final_arith`, `main10` from the statements of §6** (`Compose.lean`, primed names):

```lean
section compare
variable {b w₂ w₃ D a e c f K₁ K₂ T₀ N₁ M : ℕ} {G Esmall : ℝ} {T : ℕ → ℕ}

/-- `compare10` from `shells_abs`, `level_mass10`, `big_sum10` -/
theorem compare10' (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) :
    ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G := by
  classical
  have hTpos : ∀ i, 0 < T i := fun i =>
    lt_of_lt_of_le (by rw [H.hT]; exact H.hT0) (H.hTmono.monotone (Nat.zero_le i))
  have hsmall := shells_abs (range (b ^ w₂) ×ˢ range (b ^ w₃))
    (fun h => ‖Delta10 b w₂ w₃ D θ h‖) (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖)
    (fun h => norm_nonneg _) T H.hTmono (by rw [H.hT]; exact H.hT0)
    (fun i => 8 * G ^ (2 * (pT b a e 1 (T (i + 1)) + sT b (c + 2) f 2 (T (i + 1)))))
    (fun i => level_mass10 hW H S j θ (T (i + 1)) (hTpos (i + 1))) Esmall H.hsmall
  rw [H.hT] at hsmall
  have hbig := big_sum10 hW H S j θ
  calc ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
          ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        refine (norm_sum_le _ _).trans (le_of_eq ?_); simp
    _ = ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ)),
          ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
        + ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
          ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        rw [← Finset.sum_filter_add_sum_filter_not _
          (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ))]
        simp only [not_lt]
    _ ≤ Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G := add_le_add hsmall hbig

/-- `chi_compare` from `chi_sub10` and `compare10` -/
theorem chi_compare' (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (θ : ℝ) :
    ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ‖
      ≤ M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hq : (0 : ℝ) < (b : ℝ) - 1 := by linarith
  rw [chi_sub10 hb2 S H.hw2 H.hw3 θ]
  have hterm : ∀ j ∈ range (b - 1), ‖(M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
        ≤ M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G) := by
    intro j _
    rw [norm_mul, Complex.norm_natCast]
    exact mul_le_mul_of_nonneg_left (compare10 hW H S j θ) (Nat.cast_nonneg _)
  have hnorm : ‖((b : ℂ) - 1)⁻¹‖ = ((b : ℝ) - 1)⁻¹ := by
    have h1 : ((b : ℂ) - 1) = (((b : ℝ) - 1 : ℝ) : ℂ) := by push_cast; ring
    rw [norm_inv, h1, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hq]
  rw [norm_mul, hnorm]
  have hsum := (norm_sum_le (range (b - 1)) (fun j => (M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h)).trans (Finset.sum_le_sum hterm)
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_sub (by omega)] at hsum
  push_cast at hsum
  calc ((b : ℝ) - 1)⁻¹ * ‖∑ j ∈ range (b - 1), (M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ((b : ℝ) - 1)⁻¹ * (((b : ℝ) - 1) * (M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G))) :=
        mul_le_mul_of_nonneg_left hsum (inv_nonneg.2 hq.le)
    _ = M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G) := by
        field_simp

end compare

/-- the last step in real numbers: `C ≥ q − M/b²`, `M ≤ 2bA`, `q ≥ A/(4√b)`, `b ≥ 256` -/
theorem final_arith {A C q M b : ℝ} (hb : 256 ≤ b) (hA0 : 0 ≤ A)
    (hinv : |C - q| ≤ M * (1 / b ^ 2)) (hq : A / (4 * Real.sqrt b) ≤ q) (hA : M ≤ 2 * b * A) :
    A / (8 * Real.sqrt b) ≤ C := by
  have hbpos : (0 : ℝ) < b := by linarith
  have hsq : 0 < Real.sqrt b := Real.sqrt_pos.2 hbpos
  have hss : Real.sqrt b * Real.sqrt b = b := Real.mul_self_sqrt hbpos.le
  have hsq16 : 16 ≤ Real.sqrt b := by
    by_contra hlt
    push Not at hlt
    nlinarith
  have h1 : q - M * (1 / b ^ 2) ≤ C := by
    have := (abs_le.1 hinv).1; linarith
  have h2 : M * (1 / b ^ 2) ≤ 2 * A / b := by
    rw [mul_one_div, div_le_div_iff₀ (by positivity) hbpos]
    nlinarith
  have h3 : A / (8 * Real.sqrt b) ≤ A / (4 * Real.sqrt b) - 2 * A / b := by
    have e : A / (4 * Real.sqrt b) - 2 * A / b - A / (8 * Real.sqrt b)
        = A * (Real.sqrt b - 16) / (8 * b) := by
      field_simp
      nlinarith [hss]
    have : 0 ≤ A * (Real.sqrt b - 16) / (8 * b) :=
      div_nonneg (mul_nonneg hA0 (by linarith)) (by positivity)
    linarith
  linarith

/-- **T₁₀** from `hyp10`, `eadd10`, `chi_compare`, `inversion10`, `qmod_lower`, `card_cong_lower`,
`invTwo` -/
theorem main10' {b k w₂ w₃ N₁ M : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k)
    (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt b)
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = b / 2)).card : ℝ) := by
  have hb14 : 2 ^ 14 ≤ b := by
    rw [hb]; exact Nat.pow_le_pow_right (by norm_num) (by omega)
  have hb' : 16384 ≤ b := by
    have : (2 : ℕ) ^ 14 = 16384 := by norm_num
    omega
  have hbR : (256 : ℝ) ≤ b := by
    have : (256 : ℕ) ≤ b := by omega
    exact_mod_cast this
  have H := hyp10 hk hb S.hw2 S.hw3
  have hE := eadd10 hk hb S.hw S.hw2 S.hw3
  have hcmp : ∀ θ : ℝ, ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ 1500 N₁ M θ‖
      ≤ M * (1 / (b : ℝ) ^ 2) :=
    fun θ => (chi_compare invTwo H S θ).trans (mul_le_mul_of_nonneg_left hE (Nat.cast_nonneg _))
  have hinv := inversion10 S.hw (by omega : 4 * 1500 ≤ b) _ hcmp (b / 2) (Nat.div_le_self _ _)
  have hq := qmod_lower (w₂ := w₂) (w₃ := w₃) (N₁ := N₁) (M := M) hk hb
  have hA := card_cong_lower (by omega : 64 ≤ b) S
  exact final_arith hbR (Nat.cast_nonneg _) hinv hq hA
```

**The arithmetic of D1** (`Extra.lean`):

```lean
/-- D1 (a): `omega` after a case split on `b % 5` (plain `omega` fails: it has no dark/grey shadows) -/
theorem structure_arith (b : ℕ) (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) :
    max (3 * ((2 * b + 3) / 5) - 3) (2 * (b - (2 * b + 3) / 5) - 2) + 1
        ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) ∧
      3 * ((2 * b + 3) / 5) ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) + 2 ∧
      2 * (b - (2 * b + 3) / 5) ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) + 1 ∧
      b ≤ 3 * ((2 * b + 3) / 5) ∧ b ≤ 3 * (b - (2 * b + 3) / 5) ∧
      (2 * b + 3) / 5 + (b - (2 * b + 3) / 5) = b := by
  have h : b % 5 = 0 ∨ b % 5 = 2 ∨ b % 5 = 3 ∨ b % 5 = 4 := by omega
  rcases h with h | h | h | h <;> omega

/-- the last step of D1 (c) -/
example (b l : ℕ) (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) (hl : l ≤ b) (h1 : 3 * l < 2 * (b - l) + 3)
    (h2 : 2 * (b - l) < 3 * l + 2) : l = (2 * b + 3) / 5 := by
  have h : b % 5 = 0 ∨ b % 5 = 2 ∨ b % 5 = 3 ∨ b % 5 = 4 := by omega
  rcases h with h | h | h | h <;> omega
```

**The identity of D4 and the central binomial bound** (`Try1.lean`):

```lean
/-- D4, the identity (trial proof) -/
theorem philow_eq' {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    philow b θ t = phi (b / 2) t * ((ee θ + ee (-((b / 2 : ℕ) : ℝ) * t)) / 2) := by
  obtain ⟨n, rfl⟩ := he
  have hn : 1 ≤ n := by omega
  have h2 : 2 * n / 2 = n := by omega
  rw [h2]
  unfold philow phi
  rw [two_mul, Finset.sum_range_add]
  have hA : ∑ a ∈ range n, flow (n + n) θ a * ee (-(a : ℝ) * t)
      = ee θ * ∑ a ∈ range n, ee (-(a : ℝ) * t) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun a ha => ?_
    have : a < (n + n) / 2 := by have := Finset.mem_range.1 ha; omega
    simp [flow, this]
  have hB : ∑ a ∈ range n, flow (n + n) θ (n + a) * ee (-((n + a : ℕ) : ℝ) * t)
      = ee (-(n : ℝ) * t) * ∑ a ∈ range n, ee (-(a : ℝ) * t) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun a ha => ?_
    have : ¬ (n + a < (n + n) / 2) := by omega
    simp only [flow, this, if_false, one_mul]
    rw [← ee_add]; congr 1; push_cast; ring
  rw [hA, hB]
  have hnC : (n : ℂ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  generalize (∑ a ∈ range n, ee (-(a : ℝ) * t)) = S
  generalize ee (-(n : ℝ) * t) = E
  generalize ee θ = Eθ
  push_cast
  field_simp
  ring

/-- D8 (a) (trial proof) -/
theorem central_sq' (m : ℕ) (hm : 1 ≤ m) : 16 ^ m ≤ ((2 * m).choose m) ^ 2 * (4 * m) := by
  induction m, hm using Nat.le_induction with
  | base => decide
  | succ m hm ih =>
    have h := Nat.succ_mul_centralBinom_succ m
    rw [Nat.centralBinom_eq_two_mul_choose, Nat.centralBinom_eq_two_mul_choose] at h
    set c := (2 * m).choose m with hc
    set c' := (2 * (m + 1)).choose (m + 1) with hc'
    have h1 : (m + 1) * (c' ^ 2 * (4 * (m + 1))) = 4 * ((m + 1) * c') ^ 2 := by ring
    have h2 : 4 * ((m + 1) * c') ^ 2 = 16 * (2 * m + 1) ^ 2 * c ^ 2 := by rw [h]; ring
    have h3 : 16 * (4 * m * (m + 1)) * c ^ 2 ≤ 16 * (2 * m + 1) ^ 2 * c ^ 2 := by
      apply Nat.mul_le_mul_right; nlinarith
    have h4 : (m + 1) * 16 ^ (m + 1) ≤ 16 * (4 * m * (m + 1)) * c ^ 2 := by
      calc (m + 1) * 16 ^ (m + 1) = 16 * (m + 1) * 16 ^ m := by ring
        _ ≤ 16 * (m + 1) * (c ^ 2 * (4 * m)) := Nat.mul_le_mul_left _ ih
        _ = 16 * (4 * m * (m + 1)) * c ^ 2 := by ring
    exact Nat.le_of_mul_le_mul_left (by rw [h1, h2]; exact h4.trans h3) (by omega)
```

**Abel summation, the periodic expansion (D3), and the digit lemma of the bridge** (`Try2.lean`; compiled at the
first attempt):

```lean
/-- Abel summation (trial proof) -/
theorem abel_bound' (x y : ℕ → ℂ) (n : ℕ) (X V : ℝ) (hX : ∀ U ≤ n, ‖∑ u ∈ range U, x u‖ ≤ X)
    (hy : ∀ u, ‖y u‖ ≤ 1) (hV : ∑ u ∈ range (n - 1), ‖y (u + 1) - y u‖ ≤ V) :
    ‖∑ u ∈ range n, y u * x u‖ ≤ X * (1 + V) := by
  have hX0 : 0 ≤ X := by simpa using hX 0 (Nat.zero_le n)
  have h := Finset.sum_range_by_parts y x n
  simp only [smul_eq_mul] at h
  rw [h]
  have h1 : ‖y (n - 1) * ∑ i ∈ range n, x i‖ ≤ X := by
    rw [norm_mul]
    calc ‖y (n - 1)‖ * ‖∑ i ∈ range n, x i‖ ≤ 1 * X :=
          mul_le_mul (hy _) (hX n le_rfl) (norm_nonneg _) zero_le_one
      _ = X := one_mul X
  have h2 : ‖∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖ ≤ X * V := by
    calc ‖∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖
        ≤ ∑ i ∈ range (n - 1), ‖(y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖ := norm_sum_le _ _
      _ ≤ ∑ i ∈ range (n - 1), ‖y (i + 1) - y i‖ * X := by
          refine Finset.sum_le_sum fun i hi => ?_
          rw [norm_mul]
          exact mul_le_mul_of_nonneg_left
            (hX (i + 1) (by have := Finset.mem_range.1 hi; omega)) (norm_nonneg _)
      _ = (∑ i ∈ range (n - 1), ‖y (i + 1) - y i‖) * X := by rw [Finset.sum_mul]
      _ ≤ V * X := mul_le_mul_of_nonneg_right hV hX0
      _ = X * V := mul_comm _ _
  calc ‖y (n - 1) * ∑ i ∈ range n, x i
        - ∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖
      ≤ ‖y (n - 1) * ∑ i ∈ range n, x i‖
        + ‖∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖ := norm_sub_le _ _
    _ ≤ X + X * V := add_le_add h1 h2
    _ = X * (1 + V) := by ring

/-- a `Q`-periodic function as a combination of characters (trial proof) -/
theorem periodic_fourier' (Q : ℕ) (hQ : 0 < Q) (f : ℕ → ℂ) (hper : ∀ m, f m = f (m % Q))
    (hf : ∀ m, ‖f m‖ ≤ 1) :
    ∃ c : ℕ → ℂ, (∀ l, ‖c l‖ ≤ 1) ∧
      ∀ m : ℕ, f m = ∑ l ∈ range Q, c l * ee ((l : ℝ) * m / Q) := by
  have hQC : (Q : ℂ) ≠ 0 := by exact_mod_cast hQ.ne'
  have hQR : (0 : ℝ) < Q := by exact_mod_cast hQ
  refine ⟨fun l => (Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q)), fun l => ?_, fun m => ?_⟩
  · rw [norm_mul, norm_inv, Complex.norm_natCast]
    have hs : ‖∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q))‖ ≤ Q := by
      calc ‖∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q))‖
          ≤ ∑ v ∈ range Q, ‖f v * ee (-((l : ℝ) * v / Q))‖ := norm_sum_le _ _
        _ ≤ ∑ v ∈ range Q, (1 : ℝ) := Finset.sum_le_sum fun v _ => by
            rw [norm_mul, norm_ee, mul_one]; exact hf v
        _ = Q := by simp
    calc (Q : ℝ)⁻¹ * ‖∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q))‖ ≤ (Q : ℝ)⁻¹ * Q :=
          mul_le_mul_of_nonneg_left hs (inv_nonneg.2 hQR.le)
      _ = 1 := inv_mul_cancel₀ hQR.ne'
  · have key : ∀ v ∈ range Q, ∑ l ∈ range Q, ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)
        = if v = m % Q then (Q : ℂ) else 0 := by
      intro v hv
      have hv' := Finset.mem_range.1 hv
      have h1 : ∀ l ∈ range Q, ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)
          = ee ((l : ℝ) * (((m : ℤ) - (v : ℤ) : ℤ) : ℝ) / Q) := by
        intro l _
        rw [← ee_add]; congr 1; push_cast; ring
      rw [Finset.sum_congr rfl h1, sum_ee_div Q hQ ((m : ℤ) - v)]
      have hiff : ((Q : ℤ) ∣ (m : ℤ) - v) ↔ v = m % Q := by
        constructor
        · intro h
          have h2 : v % Q = m % Q := Nat.modEq_iff_dvd.2 h
          rw [Nat.mod_eq_of_lt hv'] at h2; exact h2
        · intro h
          have h2 : v ≡ m [MOD Q] := by
            show v % Q = m % Q
            rw [h, Nat.mod_mod]
          exact Nat.modEq_iff_dvd.1 h2
      simp only [hiff]
    symm
    calc ∑ l ∈ range Q, ((Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q)))
            * ee ((l : ℝ) * m / Q)
        = (Q : ℂ)⁻¹ * ∑ l ∈ range Q, ∑ v ∈ range Q,
            f v * (ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun l _ => ?_
          rw [mul_assoc, Finset.sum_mul]
          congr 1
          refine Finset.sum_congr rfl fun v _ => ?_
          ring
      _ = (Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v *
            ∑ l ∈ range Q, (ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)) := by
          rw [Finset.sum_comm]
          congr 1
          refine Finset.sum_congr rfl fun v _ => ?_
          rw [Finset.mul_sum]
      _ = (Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v * (if v = m % Q then (Q : ℂ) else 0) := by
          congr 1
          refine Finset.sum_congr rfl fun v hv => ?_
          rw [key v hv]
      _ = (Q : ℂ)⁻¹ * (f (m % Q) * Q) := by
          rw [Finset.sum_eq_single (m % Q)]
          · simp
          · intro v _ hne; simp [hne]
          · intro h; exact absurd (Finset.mem_range.2 (Nat.mod_lt m hQ)) h
      _ = f (m % Q) := by field_simp
      _ = f m := (hper m).symm

theorem lowc_succ' (b w N : ℕ) :
    lowc b (w + 1) N = (if N % b < b / 2 then 1 else 0) + lowc b w (N / b) := by
  unfold lowc
  rw [Finset.sum_range_succ', add_comm]
  congr 1
  · simp [digit]
  · refine Finset.sum_congr rfl fun i _ => ?_
    rw [digit_succ]

/-- the bridge's digit lemma (trial proof) -/
theorem countP_digits' {b : ℕ} (hb : 2 ≤ b) (N : ℕ) :
    (Nat.digits b N).countP (fun d => decide (d < b / 2)) = lowc b (Niceness.len b N) N := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp [Niceness.len, lowc]
    · have hd := Nat.digits_def' (by omega : 1 < b) hN
      have ih' := ih (N / b) (Nat.div_lt_self hN (by omega))
      unfold Niceness.len at ih' ⊢
      rw [hd, List.countP_cons, List.length_cons, lowc_succ', ih']
      simp [add_comm]
```

`#print axioms Conj10.main10'` and `#print axioms Conj10.conj10_holds` in the scratch package show
`[propext, sorryAx, Classical.choice, Quot.sound]`: `sorryAx` enters only through the statements of `Defs.lean`.

---
State of this file (2026-12-11): all sections written. Nothing is known to be missing; what is not settled is
listed in §8.4.
