import R8Defs
import R8STest

/-!
# Round 8, track N, leg N3: M1 `master_SL`, its averaging core (`R8NMaster`, builder A)

`master_SL` (sketch `R8Layer.lean`) is SL (6) averaged with Fejér weights, then bounded by Lemma C mode by mode.
This file proves the pieces that do not depend on the expansion of SL (6):
- `nm_exists_R`: the unit `R` with `R·x² ≡ g (mod m)`;
- `nm_tent_const`: the Fejér weights sum to one;
- `nm_avg`: an absolutely convergent vanishing family, once averaged, bounds its constant term by the sum of the
  other averaged terms (the inequality of `master_SL`, for an abstract index);
- `nm_alias_abs`: the alias sums are sums of non-negative terms (with T1 `alias_sum` as an explicit hypothesis).
The expansion of SL (6) as a triple series (address `j`, alias `s`, cell `i`) and the vanishing (6) itself are the
remaining goals (`NOTES-A.md`, Track N).
-/

set_option linter.unusedVariables false

namespace F12S.R8

open Real Finset F12S F12S.R6

/-- the unit of `master_SL`: `R·x² ≡ gcd(m, x²) (mod m)` (Bézout) -/
theorem nm_exists_R (m x : ℕ) : ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] := by
  refine ⟨Int.gcdA ((x : ℤ) ^ 2) m, ?_⟩
  have h := Int.gcd_eq_gcd_ab ((x : ℤ) ^ 2) (m : ℤ)
  have hg : (Int.gcd ((x : ℤ) ^ 2) (m : ℤ) : ℤ) = (gN m x : ℤ) := by
    have : Int.gcd ((x : ℤ) ^ 2) (m : ℤ) = Nat.gcd (x ^ 2) m := by
      rw [show ((x : ℤ) ^ 2) = ((x ^ 2 : ℕ) : ℤ) by push_cast; ring]; exact Int.gcd_natCast_natCast _ _
    rw [this, gN, Nat.gcd_comm]
  rw [hg] at h
  apply Int.ModEq.symm
  rw [Int.modEq_iff_dvd]
  exact ⟨-Int.gcdB ((x : ℤ) ^ 2) m, by linear_combination -h⟩

/-- the Fejér weights of half-width `T ≥ 1` sum to one -/
theorem nm_tent_const {T : ℕ} (hT : 1 ≤ T) (z : ℤ) (c : ℂ) : Lumen.Fejer.tent T z (fun _ => c) = c := by
  rw [Lumen.Fejer.tent_identity]
  simp only [sum_const, card_range, nsmul_eq_mul]
  have hT0 : (T : ℂ) ≠ 0 := by exact_mod_cast (by omega : T ≠ 0)
  field_simp

/-- the averaging core of `master_SL`: if `Σ_i F i v = 0` (absolutely or not) for every `|v| < T`, the Fejér
average of the term `i₀` is `C₀`, and every other averaged term is at most `B i` with `B` summable, then
`C₀ ≤ Σ_{i ≠ i₀} B i` -/
theorem nm_avg {ι : Type*} [DecidableEq ι] {T : ℕ} (hT : 1 ≤ T) (F : ι → ℤ → ℂ)
    (hvan : ∀ v : ℤ, |v| < T → HasSum (fun i => F i v) 0)
    (i₀ : ι) (C₀ : ℝ) (h₀ : Lumen.Fejer.tent T 0 (F i₀) = (C₀ : ℂ))
    (B : ι → ℝ) (hB : ∀ i, i ≠ i₀ → ‖Lumen.Fejer.tent T 0 (F i)‖ ≤ B i) (hBs : Summable B) :
    C₀ ≤ ∑' i, if i = i₀ then 0 else B i := by
  set G : ι → ℂ := fun i => Lumen.Fejer.tent T 0 (F i) with hGdef
  have hG : HasSum G 0 := by
    have : HasSum G (∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        ((((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) * 0) := by
      simp only [hGdef, Lumen.Fejer.tent]
      apply hasSum_sum
      intro k hk
      rw [mem_Icc] at hk
      have := hvan (0 + k) (by rw [zero_add]; exact abs_lt.mpr ⟨by omega, by omega⟩)
      exact this.mul_left _
    simpa using this
  set G' : ι → ℂ := fun i => if i = i₀ then 0 else G i with hG'def
  have hG' : HasSum G' (-(C₀ : ℂ)) := by
    have h1 := hG.update i₀ 0
    have e : Function.update G i₀ 0 = G' := by
      funext i; simp only [Function.update_apply, hG'def]
    rw [e, show G i₀ = (C₀ : ℂ) from h₀] at h1
    simpa using h1
  set B' : ι → ℝ := fun i => if i = i₀ then 0 else B i with hB'def
  have hB's : Summable B' := by
    have := hBs.update i₀ 0
    have e : Function.update B i₀ 0 = B' := by
      funext i; simp only [Function.update_apply, hB'def]
    rwa [e] at this
  have hle : ∀ i, ‖G' i‖ ≤ B' i := by
    intro i
    simp only [hG'def, hB'def]
    split_ifs with h
    · simp
    · exact hB i h
  have hns : Summable (fun i => ‖G' i‖) := Summable.of_nonneg_of_le (fun i => norm_nonneg _) hle hB's
  have h2 : ‖∑' i, G' i‖ ≤ ∑' i, ‖G' i‖ := norm_tsum_le_tsum_norm hns
  have h3 : ∑' i, ‖G' i‖ ≤ ∑' i, B' i := hns.tsum_le_tsum hle hB's
  have h4 : ∑' i, G' i = -(C₀ : ℂ) := hG'.tsum_eq
  rw [h4, norm_neg, Complex.norm_real, Real.norm_eq_abs] at h2
  have := le_abs_self C₀
  linarith

/-- `H ≥ 0` for `a ≥ 0` -/
theorem nm_Hs_nonneg {a : ℝ} (ha : 0 ≤ a) (ξ : ℝ) : 0 ≤ Hs a ξ := by
  unfold Hs; positivity

/-- the alias sums are sums of non-negative terms, so their absolute values sum to `Y_i` (T1 as a hypothesis) -/
theorem nm_alias_abs
    (hT1 : ∀ (g : ℕ), 1 ≤ g → ∀ {a : ℝ}, 0 < a → a < 1 / 2 → ∀ (β : ℝ) (i : ℤ),
      HasSum (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) (Ycoef a i))
    (g : ℕ) (hg : 1 ≤ g) {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) (β : ℝ) (i : ℤ) :
    HasSum (fun s : ℤ => |Hs a (β + s / g) * Hs a (i - β - s / g) / g|) (Ycoef a i) := by
  have h := hT1 g hg ha ha2 β i
  convert h using 1
  funext s
  apply abs_of_nonneg
  apply div_nonneg (mul_nonneg (nm_Hs_nonneg ha.le _) (nm_Hs_nonneg ha.le _))
  exact_mod_cast (Nat.zero_le g)

theorem nm_Hs_zero (a : ℝ) : Hs a 0 = a := by simp [Hs, sincR]

theorem nm_Hs_neg (a t : ℝ) : Hs a (-t) = Hs a t := by
  unfold Hs sincR
  by_cases ht : a * t = 0
  · have : a * -t = 0 := by rw [mul_neg, ht, neg_zero]
    rw [if_pos ht, if_pos this]
  · have : ¬ a * -t = 0 := by rw [mul_neg, neg_eq_zero]; exact ht
    rw [if_neg ht, if_neg this, mul_neg, mul_neg, Real.sin_neg, neg_div_neg_eq]

/-- the Fejér weights shift: an average at `0` of `v ↦ c·f(k₀ + v)` is `c` times the average at `k₀` -/
theorem nm_tent_shift (T : ℕ) (k₀ : ℤ) (c : ℂ) (f : ℤ → ℂ) :
    Lumen.Fejer.tent T 0 (fun v => c * f (k₀ + v)) = c * Lumen.Fejer.tent T k₀ f := by
  unfold Lumen.Fejer.tent
  rw [mul_sum]
  apply sum_congr rfl
  intro v _
  rw [zero_add]; ring

/-- the Fejér average of a linear phase is `fejK` -/
theorem nm_tent_fejK {T : ℕ} (hT : 1 ≤ T) (θ : ℝ) :
    ‖Lumen.Fejer.tent T 0 (fun v => WeylTop.ee ((v : ℝ) * θ))‖ = fejK T θ := by
  unfold Lumen.Fejer.tent fejK
  congr 1
  have hI : Icc (1 - (T : ℤ)) ((T : ℤ) - 1) = Ioo (-(T : ℤ)) T := by
    ext v; simp only [mem_Icc, mem_Ioo]; omega
  rw [hI, mul_sum]
  apply sum_congr rfl
  intro v _
  have hT0 : ((T : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (by omega : T ≠ 0)
  simp only [WeylTop.ee, zero_add]
  push_cast
  have e : ((|v| : ℤ) : ℂ) = ((|(v : ℝ)| : ℝ) : ℂ) := by rw [← Int.cast_abs]; norm_cast
  rw [e]
  field_simp

/-- `fejK ≤ 1` -/
theorem nm_fejK_le_one {T : ℕ} (hT : 1 ≤ T) (θ : ℝ) : fejK T θ ≤ 1 := by
  rw [← nm_tent_fejK hT θ]
  unfold Lumen.Fejer.tent
  calc ‖∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
        WeylTop.ee (((0 + k : ℤ) : ℝ) * θ)‖
      ≤ ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ‖((((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
        WeylTop.ee (((0 + k : ℤ) : ℝ) * θ)‖ := norm_sum_le _ _
    _ = ‖Lumen.Fejer.tent T 0 (fun _ => (1 : ℂ))‖ := by
      rw [nm_tent_const hT 0 1, norm_one]
      have h1 := nm_tent_const hT 0 (1 : ℂ)
      unfold Lumen.Fejer.tent at h1
      have h2 : ∀ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ‖((((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
          WeylTop.ee (((0 + k : ℤ) : ℝ) * θ)‖ = (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) := by
        intro k hk
        rw [mem_Icc] at hk
        rw [norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs]
        apply abs_of_nonneg
        apply div_nonneg _ (by positivity)
        have : |(k : ℝ)| ≤ (T : ℝ) - 1 := by
          rw [abs_le]; constructor
          · have : (1 - (T : ℤ) : ℝ) ≤ k := by exact_mod_cast hk.1
            push_cast at this; linarith
          · have : (k : ℝ) ≤ ((T : ℤ) - 1 : ℤ) := by exact_mod_cast hk.2
            push_cast at this; linarith
        linarith
      rw [sum_congr rfl h2]
      have h3 : ((∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) : ℝ) : ℂ) = 1 := by
        rw [← h1]; push_cast; simp
      exact_mod_cast h3
    _ = 1 := by rw [nm_tent_const hT 0 1, norm_one]

theorem nm_tent_mul (T : ℕ) (z : ℤ) (c : ℂ) (f : ℤ → ℂ) :
    Lumen.Fejer.tent T z (fun v => c * f v) = c * Lumen.Fejer.tent T z f := by
  unfold Lumen.Fejer.tent
  rw [mul_sum]
  apply sum_congr rfl
  intro v _
  ring

/-- the reduced denominator of `(i + jR)X/m` -/
theorem nm_red (m : ℕ) (hm : 0 < m) (X R i j : ℤ) :
    Lumen.Projection.red m ((i + j * R) * X) = rN (m / Nat.gcd m X.natAbs) R i j := by
  have := F12S.R8.S.red_eq_rN m hm 1 X R i j
  simpa using this

/-- the term `((i, j), s)` of the expansion of SL (6) at the cube position `k`: address coefficient `cU j`, alias
weight `H(ξ)/g·H(i − ξ)` with `ξ = jR/m + s/g`, phase `ξ·(F(k) − c₁) + i·(F(k)/m + c₂)` with the cube phase
`F(k) = X·C(k, 2) + Xk/m + X/m²` -/
noncomputable def nmTerm (m g : ℕ) (X : ℝ) (R : ℤ) (a c₁ c₂ : ℝ) (cU : ℤ → ℂ) (k : ℤ)
    (ι : (ℤ × ℤ) × ℤ) : ℂ :=
  cU ι.1.2 * ((Hs a ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g) / g *
      Hs a ((ι.1.1 : ℝ) - ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g)) : ℝ) : ℂ) *
    WeylTop.ee (((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g) *
        (X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + X * k / m + X / (m : ℝ) ^ 2 - c₁) +
      (ι.1.1 : ℝ) * ((X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + X * k / m + X / (m : ℝ) ^ 2) / m + c₂))

/-- `ee` of an integer plus `y` -/
theorem nm_ee_int_add (n : ℤ) (y : ℝ) : WeylTop.ee ((n : ℝ) + y) = WeylTop.ee y := by
  rw [WeylTop.ee_add, WeylTop.ee_intCast, one_mul]

set_option maxHeartbeats 1000000 in
/-- the bound of one averaged mode of the expansion -/
theorem nm_mode_bound {m g T : ℕ} (hm : 0 < m) (hg : 1 ≤ g) (hT : 1 ≤ T) {Xz : ℤ} (hgX : (g : ℤ) ∣ Xz)
    {a : ℝ} (R k₀ : ℤ) (c₁ c₂ : ℝ) (cU : ℤ → ℂ) (ι : (ℤ × ℤ) × ℤ) :
    ‖Lumen.Fejer.tent T 0 (fun v => nmTerm m g Xz R a c₁ c₂ cU (k₀ + v) ι)‖ ≤
      ‖cU ι.1.2‖ * |Hs a ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g) / g *
        Hs a ((ι.1.1 : ℝ) - ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g))| *
      (if ι.1 = 0 then fejK T (ι.2 * ((Xz : ℝ) / (g * m)))
        else Lumen.Fejer.rho T (rN (m / Nat.gcd m Xz.natAbs) R ι.1.1 ι.1.2)) := by
  obtain ⟨⟨i, j⟩, s⟩ := ι
  obtain ⟨t, ht⟩ := hgX
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm
  have hgR : (0 : ℝ) < g := by exact_mod_cast (by omega : 0 < g)
  have hXt : (Xz : ℝ) = g * t := by rw [ht]; push_cast; ring
  set ξ : ℝ := (j : ℝ) * R / m + (s : ℝ) / g with hξ
  set c : ℂ := cU j * ((Hs a ξ / g * Hs a ((i : ℝ) - ξ) : ℝ) : ℂ) with hc
  have hcn : ‖c‖ = ‖cU j‖ * |Hs a ξ / g * Hs a ((i : ℝ) - ξ)| := by
    rw [hc, norm_mul, Complex.norm_real, Real.norm_eq_abs]
  simp only
  split_ifs with h0
  · -- (0, 0, s): a linear phase
    obtain ⟨rfl, rfl⟩ : i = 0 ∧ j = 0 := by simpa [Prod.ext_iff] using h0
    set K : ℝ := ξ * ((Xz : ℝ) * k₀ / m + Xz / (m : ℝ) ^ 2 - c₁) with hK
    have hterm : ∀ v : ℤ, nmTerm m g Xz R a c₁ c₂ cU (k₀ + v) ((0, 0), s) =
        (c * WeylTop.ee K) * WeylTop.ee ((v : ℝ) * (s * ((Xz : ℝ) / (g * m)))) := by
      intro v
      obtain ⟨u, hu⟩ := Int.even_mul_pred_self (k₀ + v)
      have hu' : (((k₀ + v : ℤ) : ℝ) * (((k₀ + v : ℤ) : ℝ) - 1)) = 2 * u := by
        have : (((k₀ + v) * (k₀ + v - 1) : ℤ) : ℝ) = ((u + u : ℤ) : ℝ) := by exact_mod_cast hu
        push_cast at this ⊢; linarith
      unfold nmTerm
      simp only [Int.cast_zero, zero_mul, zero_div, zero_add, zero_sub, add_zero]
      rw [mul_assoc c, ← WeylTop.ee_add]
      have hph : (s : ℝ) / g * ((Xz : ℝ) * (((k₀ + v : ℤ) : ℝ) * (((k₀ + v : ℤ) : ℝ) - 1) / 2) +
          Xz * ((k₀ + v : ℤ) : ℝ) / m + Xz / (m : ℝ) ^ 2 - c₁) =
          ((s * t * u : ℤ) : ℝ) + (K + (v : ℝ) * (s * ((Xz : ℝ) / (g * m)))) := by
        rw [hu', hK, hξ, hXt]
        push_cast
        field_simp
        ring
      rw [hph, nm_ee_int_add]
      simp only [hc, hξ, Int.cast_zero, zero_mul, zero_div, zero_add, zero_sub]
    have hmu := nm_tent_mul T 0 (c * WeylTop.ee K) (fun v : ℤ => WeylTop.ee ((v : ℝ) * (s * ((Xz : ℝ) / (g * m)))))
    rw [funext hterm, hmu, norm_mul, norm_mul, WeylTop.norm_ee, mul_one, hcn]
    rw [show (fun v : ℤ => WeylTop.ee ((v : ℝ) * (s * ((Xz : ℝ) / (g * m))))) =
        (fun v : ℤ => WeylTop.ee ((v : ℝ) * ((s : ℝ) * ((Xz : ℝ) / (g * m))))) from rfl]
    rw [nm_tent_fejK hT]
  · -- (i, j) ≠ 0: Lemma C
    set θ : ℝ := ξ * Xz + (i : ℝ) * Xz / m with hθ
    set β' : ℝ := ξ * Xz / m + (i : ℝ) * Xz / (m : ℝ) ^ 2 with hβ'
    set γ' : ℝ := ξ * (Xz / (m : ℝ) ^ 2 - c₁) + (i : ℝ) * (Xz / (m : ℝ) ^ 3 + c₂) with hγ'
    have hterm : ∀ v : ℤ, nmTerm m g Xz R a c₁ c₂ cU (k₀ + v) ((i, j), s) =
        c * WeylTop.ee (Lumen.Fejer.phase θ β' γ' (k₀ + v)) := by
      intro v
      unfold nmTerm Lumen.Fejer.phase
      simp only [hc, hξ, hθ, hβ', hγ']
      congr 2
      field_simp
      ring
    have hsh := nm_tent_shift T k₀ c (fun z => WeylTop.ee (Lumen.Fejer.phase θ β' γ' z))
    rw [funext hterm, hsh, norm_mul, hcn]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    obtain ⟨hr, _, _⟩ := Lumen.Projection.reduce hm ((i + j * R) * Xz)
    obtain ⟨a', ha', hθ'⟩ := Lumen.Projection.reduced_phase hm ((i + j * R) * Xz)
    rw [← nm_red m hm Xz R i j]
    apply Lumen.Fejer.lemmaC _ T hr hT a' ha'
    refine ⟨s * t, ?_⟩
    rw [← hθ', hθ, hξ]
    push_cast
    rw [hXt]
    field_simp
    ring

theorem nm_rho_nonneg (T r : ℕ) : 0 ≤ Lumen.Fejer.rho T r := by
  unfold Lumen.Fejer.rho; split_ifs <;> positivity

theorem nm_fejK_nonneg (T : ℕ) (θ : ℝ) : 0 ≤ fejK T θ := by unfold fejK; positivity

set_option maxHeartbeats 1000000 in
/-- M1 from the expansion of SL (6): the Fejér average of the vanishing triple series (`hExp`), bounded mode by
mode (`nm_mode_bound`) and regrouped by the alias sums (T1). T1, T3, T4 enter as explicit hypotheses (rule 3,
builder B's leg N1) -/
theorem master_of_expansion
    (hT1 : ∀ (g : ℕ), 1 ≤ g → ∀ {a : ℝ}, 0 < a → a < 1 / 2 → ∀ (β : ℝ) (i : ℤ),
      HasSum (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) (Ycoef a i))
    (hT3 : ∀ {a : ℝ}, 0 < a → a < 1 / 2 → HasSum (Ycoef a) 1)
    (hT4 : ∀ {w h : ℝ}, 0 < h → EvenW (fun j => |coef w h j|))
    {m g T : ℕ} (hm : 0 < m) (hg : 1 ≤ g) (hT : 1 ≤ T) {Xz : ℤ} (hgX : (g : ℤ) ∣ Xz)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w)
    (R k₀ : ℤ) (c₁ c₂ : ℝ) (cU : ℤ → ℂ) (hcU : ∀ j, ‖cU j‖ = |coef w h j|) (hcU0 : cU 0 = w)
    (hρ : ∀ i j : ℤ, Lumen.Fejer.rho T (rN (m / Nat.gcd m Xz.natAbs) R i j) ≤ 2)
    (hExp : ∀ v : ℤ, |v| < T → HasSum (nmTerm m g Xz R aNB c₁ c₂ cU (k₀ + v)) 0) :
    w * aNB ^ 2 / g ≤
      (∑' s : ℤ, if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * ((Xz : ℝ) / (g * m)))) +
      ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
        wtG (fun j => |coef w h j|) (Ycoef aNB) ij *
          Lumen.Fejer.rho T (rN (m / Nat.gcd m Xz.natAbs) R ij.1 ij.2) := by
  have ha : 0 < aNB := by unfold aNB; norm_num
  have ha2 : aNB < 1 / 2 := by unfold aNB; norm_num
  have hgR : (0 : ℝ) < g := by exact_mod_cast (by omega : 0 < g)
  have hw0 : 0 ≤ w := by linarith
  set Z := m / Nat.gcd m Xz.natAbs with hZ
  set β : ℝ := (Xz : ℝ) / (g * m) with hβ
  obtain ⟨HH, hHH⟩ : ∃ HH : (ℤ × ℤ) × ℤ → ℝ, HH = fun ι => Hs aNB ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g) / g *
      Hs aNB ((ι.1.1 : ℝ) - ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g)) := ⟨_, rfl⟩
  have hHH0 : ∀ ι, 0 ≤ HH ι := by
    intro ι; rw [hHH]; exact mul_nonneg (div_nonneg (nm_Hs_nonneg ha.le _) hgR.le) (nm_Hs_nonneg ha.le _)
  have hal : ∀ i j : ℤ, HasSum (fun s : ℤ => HH ((i, j), s)) (Ycoef aNB i) := by
    intro i j
    have := hT1 g hg ha ha2 ((j : ℝ) * R / m) i
    convert this using 1
    funext s
    rw [hHH]
    simp only
    rw [show (i : ℝ) - ((j : ℝ) * R / m + (s : ℝ) / g) = i - (j : ℝ) * R / m - s / g by ring]
    ring
  have hY0 : ∀ i, 0 ≤ Ycoef aNB i := fun i => (hal i 0).nonneg (fun s => hHH0 _)
  have hYs : Summable (Ycoef aNB) := (hT3 ha ha2).summable
  have hxw := hT4 (w := w) hh
  have hc0 : coef w h 0 = w := by simp [coef]
  -- the bound of each averaged mode
  obtain ⟨B, hB⟩ : ∃ B : (ℤ × ℤ) × ℤ → ℝ, B = fun ι => |coef w h ι.1.2| * HH ι *
      (if ι.1 = 0 then fejK T (ι.2 * β) else Lumen.Fejer.rho T (rN Z R ι.1.1 ι.1.2)) := ⟨_, rfl⟩
  have hB0 : ∀ ι, 0 ≤ B ι := by
    intro ι; rw [hB]; simp only
    apply mul_nonneg (mul_nonneg (abs_nonneg _) (hHH0 ι))
    split_ifs
    · exact nm_fejK_nonneg _ _
    · exact nm_rho_nonneg _ _
  have hBD : ∀ ι, B ι ≤ 2 * (|coef w h ι.1.2| * HH ι) := by
    intro ι; rw [hB]; simp only
    have h1 : 0 ≤ |coef w h ι.1.2| * HH ι := mul_nonneg (abs_nonneg _) (hHH0 ι)
    have h2 : (if ι.1 = 0 then fejK T (ι.2 * β) else Lumen.Fejer.rho T (rN Z R ι.1.1 ι.1.2)) ≤ 2 := by
      split_ifs
      · linarith [nm_fejK_le_one hT ((ι.2 : ℝ) * β)]
      · exact hρ _ _
    nlinarith
  obtain ⟨D, hD⟩ : ∃ D : (ℤ × ℤ) × ℤ → ℝ, D = fun ι => 2 * (|coef w h ι.1.2| * HH ι) := ⟨_, rfl⟩
  have hD0 : 0 ≤ D := by
    intro ι; rw [hD]; exact mul_nonneg (by norm_num) (mul_nonneg (abs_nonneg _) (hHH0 ι))
  have hDin : ∀ p : ℤ × ℤ, HasSum (fun s => D (p, s)) (2 * (|coef w h p.2| * Ycoef aNB p.1)) := by
    intro p
    have := ((hal p.1 p.2).mul_left (|coef w h p.2|)).mul_left 2
    rw [hD]; exact this
  have hDout : Summable (fun p : ℤ × ℤ => ∑' s, D (p, s)) := by
    have e : (fun p : ℤ × ℤ => ∑' s, D (p, s)) = fun p => 2 * (Ycoef aNB p.1 * |coef w h p.2|) := by
      funext p; rw [(hDin p).tsum_eq]; ring
    rw [e]
    exact (Summable.mul_of_nonneg hYs hxw.2.2.1 (fun i => hY0 i) (fun j => hxw.1 j)).mul_left 2
  have hDs : Summable D := (summable_prod_of_nonneg hD0).mpr ⟨fun p => (hDin p).summable, hDout⟩
  have hBD' : ∀ ι, B ι ≤ D ι := by intro ι; rw [hD]; exact hBD ι
  have hBs : Summable B := Summable.of_nonneg_of_le hB0 hBD' hDs
  -- the average
  have havg := nm_avg hT (fun ι v => nmTerm m g Xz R aNB c₁ c₂ cU (k₀ + v) ι) hExp ((0, 0), 0)
    (w * aNB ^ 2 / g) ?h0 B ?hBb hBs
  case h0 =>
    have e : (fun v => nmTerm m g Xz R aNB c₁ c₂ cU (k₀ + v) ((0, 0), 0)) = fun _ => ((w * aNB ^ 2 / g : ℝ) : ℂ) := by
      funext v
      unfold nmTerm
      simp only [Int.cast_zero, zero_mul, zero_div, zero_add, add_zero, sub_zero, nm_Hs_zero]
      have : WeylTop.ee 0 = 1 := by simpa using WeylTop.ee_intCast 0
      rw [this, hcU0]
      push_cast
      ring
    rw [e, nm_tent_const hT]
  case hBb =>
    intro ι _
    refine le_of_le_of_eq (nm_mode_bound hm hg hT hgX R k₀ c₁ c₂ cU ι) ?_
    rw [hcU, hB, hHH]
    simp only
    rw [abs_of_nonneg (mul_nonneg (div_nonneg (nm_Hs_nonneg ha.le _) hgR.le) (nm_Hs_nonneg ha.le _))]
  -- regroup
  set B' : (ℤ × ℤ) × ℤ → ℝ := fun ι => if ι = ((0, 0), 0) then 0 else B ι with hB'
  have hB'0 : ∀ ι, 0 ≤ B' ι := by intro ι; simp only [hB']; split_ifs; exact le_rfl; exact hB0 ι
  have hB'le : ∀ ι, B' ι ≤ B ι := by intro ι; simp only [hB']; split_ifs; exact hB0 ι; exact le_rfl
  have hB's : Summable B' := Summable.of_nonneg_of_le hB'0 hB'le hBs
  have hin : ∀ p, Summable (fun s => B' (p, s)) := fun p =>
    Summable.of_nonneg_of_le (fun s => hB'0 _) (fun s => (hB'le _).trans (hBD' _)) (hDin p).summable
  rw [hB's.tsum_prod' hin] at havg
  have hG : Summable (fun p => ∑' s, B' (p, s)) := hB's.prod
  rw [hG.tsum_eq_add_tsum_ite (0 : ℤ × ℤ)] at havg
  have e0 : ∑' s, B' ((0 : ℤ × ℤ), s) =
      ∑' s : ℤ, if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * ((Xz : ℝ) / (g * m))) := by
    apply tsum_congr
    intro s
    simp only [hB', hB, hHH]
    by_cases hs : s = 0
    · subst hs; simp [Prod.mk_zero_zero]
    · have hne : ((0 : ℤ × ℤ), s) ≠ ((0, 0), 0) := by simp [hs]
      rw [if_neg hne, if_neg hs]
      simp only [if_true, Prod.fst_zero, Prod.snd_zero, Int.cast_zero, zero_mul, zero_div, zero_add,
        zero_sub, nm_Hs_neg, hc0, abs_of_nonneg hw0]
      ring
  have e1 : ∀ p : ℤ × ℤ, p ≠ 0 → ∑' s, B' (p, s) =
      wtG (fun j => |coef w h j|) (Ycoef aNB) p * Lumen.Fejer.rho T (rN Z R p.1 p.2) := by
    intro p hp
    have : (fun s => B' (p, s)) = fun s => (|coef w h p.2| * Lumen.Fejer.rho T (rN Z R p.1 p.2)) * HH (p, s) := by
      funext s
      have hne : (p, s) ≠ ((0, 0), 0) := by
        intro h; apply hp; exact congrArg Prod.fst h
      simp only [hB', if_neg hne, hB, if_neg hp]
      ring
    rw [this, tsum_mul_left, (hal p.1 p.2).tsum_eq]
    simp only [wtG]
    ring
  rw [e0] at havg
  have e2 : (∑' p : ℤ × ℤ, if p = 0 then 0 else ∑' s, B' (p, s)) =
      ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
        wtG (fun j => |coef w h j|) (Ycoef aNB) ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) := by
    apply tsum_congr
    intro p
    split_ifs with hp
    · rfl
    · exact e1 p hp
  rw [e2] at havg
  exact havg

/-- the centred Fejér mean of the phase `γ·C(k, 2) + γ·k/m` at `k = k₀ + v` (the `F` of round 9's request,
verbatim) -/
noncomputable def nmFq (m T : ℕ) (k₀ : ℤ) (γ : ℝ) : ℝ :=
  ‖(1 / ((T : ℂ) ^ 2)) * ∑ v ∈ Finset.Ioo (-(T : ℤ)) T,
      (((T : ℤ) - |v| : ℤ) : ℂ) *
        Complex.exp (2 * π * Complex.I * (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + γ * (k₀ + 1 / (m : ℝ)) * v))‖

theorem nm_tent_Fq {m T : ℕ} (hT : 1 ≤ T) (k₀ : ℤ) (γ : ℝ) :
    ‖Lumen.Fejer.tent T 0 (fun v => WeylTop.ee (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) +
      γ * (k₀ + 1 / (m : ℝ)) * v))‖ = nmFq m T k₀ γ := by
  unfold Lumen.Fejer.tent nmFq
  congr 1
  have hI : Icc (1 - (T : ℤ)) ((T : ℤ) - 1) = Ioo (-(T : ℤ)) T := by
    ext v; simp only [mem_Icc, mem_Ioo]; omega
  rw [hI, mul_sum]
  apply sum_congr rfl
  intro v _
  have hT0 : ((T : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (by omega : T ≠ 0)
  simp only [WeylTop.ee, zero_add]
  push_cast
  have e : ((|v| : ℤ) : ℂ) = ((|(v : ℝ)| : ℝ) : ℂ) := by rw [← Int.cast_abs]; norm_cast
  rw [e]
  field_simp

theorem nm_Fq_le_one {m T : ℕ} (hT : 1 ≤ T) (k₀ : ℤ) (γ : ℝ) : nmFq m T k₀ γ ≤ 1 := by
  rw [← nm_tent_Fq hT k₀ γ]
  have h := nm_fejK_le_one hT 0
  rw [← nm_tent_fejK hT 0] at h
  unfold Lumen.Fejer.tent at h ⊢
  refine (norm_sum_le _ _).trans ?_
  have hw : ∀ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), 0 ≤ (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) := by
    intro k hk
    rw [mem_Icc] at hk
    apply div_nonneg _ (by positivity)
    have : |(k : ℝ)| ≤ (T : ℝ) - 1 := by
      rw [abs_le]; constructor
      · have : (1 - (T : ℤ) : ℝ) ≤ k := by exact_mod_cast hk.1
        push_cast at this; linarith
      · have : (k : ℝ) ≤ ((T : ℤ) - 1 : ℤ) := by exact_mod_cast hk.2
        push_cast at this; linarith
    linarith
  have h1 := nm_tent_const hT 0 (1 : ℂ)
  unfold Lumen.Fejer.tent at h1
  have hs : ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) = 1 := by
    have : ((∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) : ℝ) : ℂ) = 1 := by
      rw [← h1]; push_cast; simp
    exact_mod_cast this
  rw [← hs]
  apply le_of_eq
  apply sum_congr rfl
  intro k hk
  rw [norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hw k hk)]

set_option maxHeartbeats 1000000 in
/-- one averaged mode, exactly: `‖cU j‖·H(ξ)/g·H(i − ξ)·F((ξ + i/m)·X)` -/
theorem nm_mode_alias {m g T : ℕ} (hT : 1 ≤ T) {Xz : ℤ} {a : ℝ} (R k₀ : ℤ) (c₁ c₂ : ℝ) (cU : ℤ → ℂ)
    (ι : (ℤ × ℤ) × ℤ) :
    ‖Lumen.Fejer.tent T 0 (fun v => nmTerm m g Xz R a c₁ c₂ cU (k₀ + v) ι)‖ =
      ‖cU ι.1.2‖ * |Hs a ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g) / g *
        Hs a ((ι.1.1 : ℝ) - ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g))| *
      nmFq m T k₀ (((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g + (ι.1.1 : ℝ) / m) * Xz) := by
  obtain ⟨⟨i, j⟩, s⟩ := ι
  set ξ : ℝ := (j : ℝ) * R / m + (s : ℝ) / g with hξ
  set γ : ℝ := (ξ + (i : ℝ) / m) * Xz with hγ
  set c : ℂ := cU j * ((Hs a ξ / g * Hs a ((i : ℝ) - ξ) : ℝ) : ℂ) with hc
  set K : ℝ := ξ * ((Xz : ℝ) * ((k₀ : ℝ) * ((k₀ : ℝ) - 1) / 2) + Xz * k₀ / m + Xz / (m : ℝ) ^ 2 - c₁) +
    (i : ℝ) * (((Xz : ℝ) * ((k₀ : ℝ) * ((k₀ : ℝ) - 1) / 2) + Xz * k₀ / m + Xz / (m : ℝ) ^ 2) / m + c₂) with hK
  have hterm : ∀ v : ℤ, nmTerm m g Xz R a c₁ c₂ cU (k₀ + v) ((i, j), s) =
      (c * WeylTop.ee K) * WeylTop.ee (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + γ * (k₀ + 1 / (m : ℝ)) * v) := by
    intro v
    unfold nmTerm
    rw [mul_assoc c, ← WeylTop.ee_add]
    simp only [hc, hK, hγ, hξ]
    congr 2
    push_cast
    ring
  have hmu := nm_tent_mul T 0 (c * WeylTop.ee K)
    (fun v : ℤ => WeylTop.ee (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + γ * (k₀ + 1 / (m : ℝ)) * v))
  rw [funext hterm, hmu, norm_mul, norm_mul, WeylTop.norm_ee, mul_one, nm_tent_Fq hT]
  rw [hc, norm_mul, Complex.norm_real, Real.norm_eq_abs]

set_option maxHeartbeats 1000000 in
/-- round 9's `master_alias` stage from the expansion of SL (6): the Fejér average of the vanishing triple series,
each mode kept with its own alias (no Lemma C, no aggregation); generic tent radius `0 < a < 1/2`, `1 ≤ g`.
T1, T3, T4 enter as explicit hypotheses (builder B's leg N1) -/
theorem alias_of_expansion
    (hT1 : ∀ (g : ℕ), 1 ≤ g → ∀ {a : ℝ}, 0 < a → a < 1 / 2 → ∀ (β : ℝ) (i : ℤ),
      HasSum (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) (Ycoef a i))
    (hT3 : ∀ {a : ℝ}, 0 < a → a < 1 / 2 → HasSum (Ycoef a) 1)
    (hT4 : ∀ {w h : ℝ}, 0 < h → EvenW (fun j => |coef w h j|))
    {m g T : ℕ} (hg : 1 ≤ g) (hT : 1 ≤ T) {Xz : ℤ} {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w)
    (R k₀ : ℤ) (c₁ c₂ : ℝ) (cU : ℤ → ℂ) (hcU : ∀ j, ‖cU j‖ = |coef w h j|) (hcU0 : cU 0 = w)
    (hExp : ∀ v : ℤ, |v| < T → HasSum (nmTerm m g Xz R a c₁ c₂ cU (k₀ + v)) 0) :
    w * a ^ 2 / g ≤
      (∑' s : ℤ, if s = 0 then 0 else w * Hs a (s / g) * Hs a (-(s / g)) / g * nmFq m T k₀ (s / g * (Xz : ℝ))) +
      ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
        ∑' s : ℤ,
          |coef w h ij.2| * Hs a (ij.2 * R / m + s / g) * Hs a (ij.1 - (ij.2 * R / m + s / g)) / g *
            nmFq m T k₀ ((ij.2 * R / m + s / g + ij.1 / m) * (Xz : ℝ)) := by
  have hgR : (0 : ℝ) < g := by exact_mod_cast (by omega : 0 < g)
  have hw0 : 0 ≤ w := by linarith
  obtain ⟨HH, hHH⟩ : ∃ HH : (ℤ × ℤ) × ℤ → ℝ, HH = fun ι => Hs a ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g) / g *
      Hs a ((ι.1.1 : ℝ) - ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g)) := ⟨_, rfl⟩
  have hHH0 : ∀ ι, 0 ≤ HH ι := by
    intro ι; rw [hHH]; exact mul_nonneg (div_nonneg (nm_Hs_nonneg ha.le _) hgR.le) (nm_Hs_nonneg ha.le _)
  have hal : ∀ i j : ℤ, HasSum (fun s : ℤ => HH ((i, j), s)) (Ycoef a i) := by
    intro i j
    have := hT1 g hg ha ha2 ((j : ℝ) * R / m) i
    convert this using 1
    funext s
    rw [hHH]
    simp only
    rw [show (i : ℝ) - ((j : ℝ) * R / m + (s : ℝ) / g) = i - (j : ℝ) * R / m - s / g by ring]
    ring
  have hY0 : ∀ i, 0 ≤ Ycoef a i := fun i => (hal i 0).nonneg (fun s => hHH0 _)
  have hYs : Summable (Ycoef a) := (hT3 ha ha2).summable
  have hxw := hT4 (w := w) hh
  have hc0 : coef w h 0 = w := by simp [coef]
  obtain ⟨Γ, hΓ⟩ : ∃ Γ : (ℤ × ℤ) × ℤ → ℝ, Γ = fun ι =>
      ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g + (ι.1.1 : ℝ) / m) * Xz := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B : (ℤ × ℤ) × ℤ → ℝ, B = fun ι => |coef w h ι.1.2| * HH ι * nmFq m T k₀ (Γ ι) :=
    ⟨_, rfl⟩
  have hB0 : ∀ ι, 0 ≤ B ι := by
    intro ι; rw [hB]
    exact mul_nonneg (mul_nonneg (abs_nonneg _) (hHH0 ι)) (by unfold nmFq; positivity)
  obtain ⟨D, hD⟩ : ∃ D : (ℤ × ℤ) × ℤ → ℝ, D = fun ι => |coef w h ι.1.2| * HH ι := ⟨_, rfl⟩
  have hD0 : 0 ≤ D := by intro ι; rw [hD]; exact mul_nonneg (abs_nonneg _) (hHH0 ι)
  have hBD : ∀ ι, B ι ≤ D ι := by
    intro ι; rw [hB, hD]
    have := nm_Fq_le_one (m := m) hT k₀ (Γ ι)
    have h1 : 0 ≤ |coef w h ι.1.2| * HH ι := mul_nonneg (abs_nonneg _) (hHH0 ι)
    calc |coef w h ι.1.2| * HH ι * nmFq m T k₀ (Γ ι) ≤ |coef w h ι.1.2| * HH ι * 1 :=
          mul_le_mul_of_nonneg_left this h1
      _ = _ := mul_one _
  have hDin : ∀ p : ℤ × ℤ, HasSum (fun s => D (p, s)) (|coef w h p.2| * Ycoef a p.1) := by
    intro p
    have := (hal p.1 p.2).mul_left (|coef w h p.2|)
    rw [hD]; exact this
  have hDout : Summable (fun p : ℤ × ℤ => ∑' s, D (p, s)) := by
    have e : (fun p : ℤ × ℤ => ∑' s, D (p, s)) = fun p => Ycoef a p.1 * |coef w h p.2| := by
      funext p; rw [(hDin p).tsum_eq]; ring
    rw [e]
    have h0f : (0 : ℤ → ℝ) ≤ Ycoef a := fun i => hY0 i
    have h0g : (0 : ℤ → ℝ) ≤ (fun j => |coef w h j|) := fun j => hxw.1 j
    exact Summable.mul_of_nonneg (f := Ycoef a) (g := fun j => |coef w h j|) hYs hxw.2.2.1 h0f h0g
  have hDs : Summable D := (summable_prod_of_nonneg hD0).mpr ⟨fun p => (hDin p).summable, hDout⟩
  have hBs : Summable B := Summable.of_nonneg_of_le hB0 hBD hDs
  have havg := nm_avg hT (fun ι v => nmTerm m g Xz R a c₁ c₂ cU (k₀ + v) ι) hExp ((0, 0), 0)
    (w * a ^ 2 / g) ?h0 B ?hBb hBs
  case h0 =>
    have e : (fun v => nmTerm m g Xz R a c₁ c₂ cU (k₀ + v) ((0, 0), 0)) = fun _ => ((w * a ^ 2 / g : ℝ) : ℂ) := by
      funext v
      unfold nmTerm
      simp only [Int.cast_zero, zero_mul, zero_div, zero_add, add_zero, sub_zero, nm_Hs_zero]
      have : WeylTop.ee 0 = 1 := by simpa using WeylTop.ee_intCast 0
      rw [this, hcU0]
      push_cast
      ring
    rw [e, nm_tent_const hT]
  case hBb =>
    intro ι _
    rw [nm_mode_alias hT R k₀ c₁ c₂ cU ι, hcU, hB, hHH, hΓ]
    simp only
    rw [abs_of_nonneg (mul_nonneg (div_nonneg (nm_Hs_nonneg ha.le _) hgR.le) (nm_Hs_nonneg ha.le _))]
  set B' : (ℤ × ℤ) × ℤ → ℝ := fun ι => if ι = ((0, 0), 0) then 0 else B ι with hB'
  have hB'0 : ∀ ι, 0 ≤ B' ι := by intro ι; simp only [hB']; split_ifs; exact le_rfl; exact hB0 ι
  have hB'le : ∀ ι, B' ι ≤ B ι := by intro ι; simp only [hB']; split_ifs; exact hB0 ι; exact le_rfl
  have hB's : Summable B' := Summable.of_nonneg_of_le hB'0 hB'le hBs
  have hin : ∀ p, Summable (fun s => B' (p, s)) := fun p =>
    Summable.of_nonneg_of_le (fun s => hB'0 _) (fun s => (hB'le _).trans (hBD _)) (hDin p).summable
  rw [hB's.tsum_prod' hin] at havg
  have hG : Summable (fun p => ∑' s, B' (p, s)) := hB's.prod
  rw [hG.tsum_eq_add_tsum_ite (0 : ℤ × ℤ)] at havg
  have e0 : ∑' s, B' ((0 : ℤ × ℤ), s) =
      ∑' s : ℤ, if s = 0 then 0 else w * Hs a (s / g) * Hs a (-(s / g)) / g * nmFq m T k₀ (s / g * (Xz : ℝ)) := by
    apply tsum_congr
    intro s
    simp only [hB', hB, hHH, hΓ]
    by_cases hs : s = 0
    · subst hs; simp [Prod.mk_zero_zero]
    · have hne : ((0 : ℤ × ℤ), s) ≠ ((0, 0), 0) := by simp [hs]
      rw [if_neg hne, if_neg hs]
      simp only [Prod.fst_zero, Prod.snd_zero, Int.cast_zero, zero_mul, zero_div, zero_add, add_zero,
        zero_sub, hc0, abs_of_nonneg hw0]
      ring
  have e1 : ∀ p : ℤ × ℤ, p ≠ 0 → ∑' s, B' (p, s) =
      ∑' s : ℤ, |coef w h p.2| * Hs a (p.2 * R / m + s / g) * Hs a (p.1 - (p.2 * R / m + s / g)) / g *
        nmFq m T k₀ ((p.2 * R / m + s / g + p.1 / m) * (Xz : ℝ)) := by
    intro p hp
    apply tsum_congr
    intro s
    have hne : (p, s) ≠ ((0, 0), 0) := by
      intro h; apply hp; exact congrArg Prod.fst h
    simp only [hB', if_neg hne, hB, hHH, hΓ]
    ring
  rw [e0] at havg
  have e2 : (∑' p : ℤ × ℤ, if p = 0 then 0 else ∑' s, B' (p, s)) =
      ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
        ∑' s : ℤ, |coef w h ij.2| * Hs a (ij.2 * R / m + s / g) * Hs a (ij.1 - (ij.2 * R / m + s / g)) / g *
          nmFq m T k₀ ((ij.2 * R / m + s / g + ij.1 / m) * (Xz : ℝ)) := by
    apply tsum_congr
    intro p
    split_ifs with hp
    · rfl
    · exact e1 p hp
  rw [e2] at havg
  exact havg

/-! ## The remaining goal, and M1 / round 9's `master_alias` against it -/

/-- the expansion of SL (6) along the centred Fejér window of a long digit, as an absolutely convergent vanishing
triple series (SL §2: twisted periodisation of the tent and the tent times `e(ξz)` by `lemmaF_i`, the trapezoid by
round 6's series, vanishing by `Long` and the square/cube windows). The remaining goal of leg N3 -/
def NMExpansion : Prop :=
  ∀ {m x : ℕ}, 16000000 ≤ m → 1 ≤ x → x < m → 1 ≤ gN m x → Long (m + 1) x →
    ∀ {a : ℝ}, 0 < a → 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a →
    ∀ {w h : ℝ}, 0 < h → h ≤ w → w + h < 1 → w + h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000) →
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      ∃ (k₀ : ℤ) (c₁ c₂ : ℝ) (cU : ℤ → ℂ), (∀ j, ‖cU j‖ = |coef w h j|) ∧ cU 0 = w ∧
        ∀ v : ℤ, |v| < ((((m + 9) / 10 - 5) / 2 : ℕ) : ℤ) →
          HasSum (nmTerm m (gN m x) (((x : ℤ) ^ 3 : ℤ) : ℝ) R a c₁ c₂ cU (k₀ + v)) 0

theorem nm_T_facts {m : ℕ} (hm : 16000000 ≤ m) :
    1 ≤ ((m + 9) / 10 - 5) / 2 ∧ m ≤ (((m + 9) / 10 - 5) / 2) * (((m + 9) / 10 - 5) / 2) := by
  set T := ((m + 9) / 10 - 5) / 2 with hT
  have h1 : 4000 ≤ T := by omega
  have h2 : m ≤ 20 * T + 200 := by omega
  refine ⟨by omega, ?_⟩
  nlinarith

theorem nm_rho_le_two {m T Z : ℕ} (hTm : m ≤ T * T) (hT : 1 ≤ T) (hZ : 0 < Z) (hZm : Z ≤ m) (R i j : ℤ) :
    Lumen.Fejer.rho T (rN Z R i j) ≤ 2 := by
  have hd : Int.gcd (Z : ℤ) (i + j * R) ≤ Z := by
    have := Int.gcd_dvd_left (Z : ℤ) (i + j * R)
    have h' : Int.gcd (Z : ℤ) (i + j * R) ∣ Z := by exact_mod_cast this
    exact Nat.le_of_dvd hZ h'
  have hd0 : 0 < Int.gcd (Z : ℤ) (i + j * R) := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hZ.ne')
  have hr1 : 1 ≤ rN Z R i j := by unfold rN; exact Nat.div_pos hd hd0
  have hrm : rN Z R i j ≤ m := (Nat.div_le_self _ _).trans hZm
  set r := rN Z R i j
  have hrR : (1 : ℝ) ≤ r := by exact_mod_cast hr1
  have hTR : (1 : ℝ) ≤ T := by exact_mod_cast hT
  have h1 := Lumen.Fejer.rho_le T r (by omega) (by omega)
  have hs1 : 1 ≤ Real.sqrt r := by rw [Real.one_le_sqrt]; exact hrR
  have hinv : 1 / Real.sqrt r ≤ 1 := by rw [div_le_one (by linarith)]; exact hs1
  have hsq : Real.sqrt r ≤ T := by
    rw [Real.sqrt_le_left (by linarith)]
    have : (r : ℝ) ≤ (T : ℝ) * T := by exact_mod_cast hrm.trans hTm
    nlinarith
  have h2 : Real.sqrt r / T ≤ 1 := by rw [div_le_one (by linarith)]; exact hsq
  linarith

set_option maxHeartbeats 1000000 in
/-- round 9's `master_alias` (the requested type, `F12S/design9-work/R9ReqN.lean`), with the expansion and group T
as explicit hypotheses -/
theorem master_alias_H (hE : NMExpansion)
    (hT1 : ∀ (g : ℕ), 1 ≤ g → ∀ {a : ℝ}, 0 < a → a < 1 / 2 → ∀ (β : ℝ) (i : ℤ),
      HasSum (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) (Ycoef a i))
    (hT3 : ∀ {a : ℝ}, 0 < a → a < 1 / 2 → HasSum (Ycoef a) 1)
    (hT4 : ∀ {w h : ℝ}, 0 < h → EvenW (fun j => |coef w h j|))
    {m x : ℕ} (hm : 16000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 ≤ gN m x)
    (hL : Long (m + 1) x) {a : ℝ} (ha : 0 < a) (ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1)
    (harc : w + h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000)) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧ ∃ k₀ : ℤ,
      let g : ℝ := gN m x
      let T : ℕ := ((m + 9) / 10 - 5) / 2
      let X : ℝ := (x : ℝ) ^ 3
      let F : ℝ → ℝ := fun γ => ‖(1 / ((T : ℂ) ^ 2)) * ∑ v ∈ Finset.Ioo (-(T : ℤ)) T,
          (((T : ℤ) - |v| : ℤ) : ℂ) *
            Complex.exp (2 * π * Complex.I * (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + γ * (k₀ + 1 / (m : ℝ)) * v))‖
      w * a ^ 2 / g ≤
        (∑' s : ℤ, if s = 0 then 0 else w * Hs a (s / g) * Hs a (-(s / g)) / g * F (s / g * X)) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          ∑' s : ℤ,
            |coef w h ij.2| * Hs a (ij.2 * R / m + s / g) * Hs a (ij.1 - (ij.2 * R / m + s / g)) / g *
              F ((ij.2 * R / m + s / g + ij.1 / m) * X) := by
  have hmR : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hpos : 0 < 1 / ((m : ℝ) + 1) := by positivity
  have ha2' : a < 1 / 2 := by linarith
  obtain ⟨R, hR, k₀, c₁, c₂, cU, hcU, hcU0, hExp⟩ := hE hm hx1 hxm hg hL ha ha2 hh hhw hw1 harc
  refine ⟨R, hR, k₀, ?_⟩
  intro g T X F
  have hT := (nm_T_facts hm).1
  have := alias_of_expansion hT1 hT3 hT4 (m := m) (g := gN m x) (T := T) hg hT ha ha2' hh hhw R k₀ c₁ c₂ cU
    hcU hcU0 (fun v hv => hExp v (by exact_mod_cast hv))
  have hX : (((x : ℤ) ^ 3 : ℤ) : ℝ) = (x : ℝ) ^ 3 := by push_cast; ring
  simp only [hX] at this
  exact this

set_option maxHeartbeats 1000000 in
/-- M1 `master_SL` (frozen type) with the expansion and group T as explicit hypotheses; `Adm m` is not used -/
theorem master_SL_H (hE : NMExpansion)
    (hT1 : ∀ (g : ℕ), 1 ≤ g → ∀ {a : ℝ}, 0 < a → a < 1 / 2 → ∀ (β : ℝ) (i : ℤ),
      HasSum (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) (Ycoef a i))
    (hT3 : ∀ {a : ℝ}, 0 < a → a < 1 / 2 → HasSum (Ycoef a) 1)
    (hT4 : ∀ {w h : ℝ}, 0 < h → EvenW (fun j => |coef w h j|))
    {m x : ℕ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x)
    (hL : Long (m + 1) x) {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1)
    (harc : w + h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000)) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      let g : ℝ := gN m x
      let T : ℕ := ((m + 9) / 10 - 5) / 2
      let β : ℝ := (x : ℝ) ^ 3 / ((gN m x : ℝ) * m)
      let Z : ℕ := m / dN m x
      w * aNB ^ 2 / g ≤
        (∑' s : ℤ, if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * β)) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          wtG (fun j => |coef w h j|) (Ycoef aNB) ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) := by
  have hm0 : 0 < m := by omega
  have ha : 0 < aNB := by unfold aNB; norm_num
  have ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - aNB := by
    unfold aNB
    have hmr : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
    have : (16000000 : ℝ) ≤ (m : ℝ) + 1 := by linarith
    rw [show (1 : ℝ) / 2 - (1 / 2 - 1 / 16000000) = 1 / 16000000 by norm_num]
    exact one_div_le_one_div_of_le (by norm_num) this
  obtain ⟨R, hR, k₀, c₁, c₂, cU, hcU, hcU0, hExp⟩ := hE hm hx1 hxm hg.le hL ha ha2 hh hhw hw1 harc
  refine ⟨R, hR, ?_⟩
  intro g T β Z
  obtain ⟨hT, hTm⟩ := nm_T_facts hm
  have hgX : ((gN m x : ℕ) : ℤ) ∣ (x : ℤ) ^ 3 := by
    have h1 : gN m x ∣ x ^ 3 := (Nat.gcd_dvd_right m (x ^ 2)).trans (pow_dvd_pow x (by norm_num))
    exact_mod_cast h1
  have hnat : ((x : ℤ) ^ 3).natAbs = x ^ 3 := by rw [Int.natAbs_pow, Int.natAbs_natCast]
  have hZ0 : 0 < m / Nat.gcd m ((x : ℤ) ^ 3).natAbs := by
    apply Nat.div_pos (Nat.le_of_dvd hm0 (Nat.gcd_dvd_left _ _)) (Nat.gcd_pos_of_pos_left _ hm0)
  have hρ : ∀ i j : ℤ, Lumen.Fejer.rho T (rN (m / Nat.gcd m ((x : ℤ) ^ 3).natAbs) R i j) ≤ 2 :=
    fun i j => nm_rho_le_two hTm hT hZ0 (Nat.div_le_self _ _) R i j
  have := master_of_expansion hT1 hT3 hT4 (m := m) (g := gN m x) (T := T) hm0 (by omega) hT hgX hh hhw
    R k₀ c₁ c₂ cU hcU hcU0 hρ (fun v hv => hExp v (by exact_mod_cast hv))
  have hX : (((x : ℤ) ^ 3 : ℤ) : ℝ) = (x : ℝ) ^ 3 := by push_cast; ring
  simp only [hX, hnat] at this
  exact this

end F12S.R8
