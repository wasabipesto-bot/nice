/-
  Conj7.Main: the assembly. Constants: c₀ = 100, C = 1024, far scale 4/b, φ = 7/8,
  cap = (b-2)/32 pairs.  `conj7_holds : Niceness.conj7`.
-/
import Conj7.Slice
import Conj7.Matching

open Finset

namespace Conj7

/-- Averaging over the slices: at most `2m'` slices lose one pair. -/
theorem avg_bound {ι : Type*} [DecidableEq ι] (S cov : Finset ι) (mf : ι → ℕ) (m' : ℕ)
    (hcov : cov.card ≤ 2 * m') (h1 : ∀ i ∈ S, i ∉ cov → m' ≤ mf i)
    (h2 : ∀ i ∈ S, m' ≤ mf i + 1) (h32 : 32 * m' ≤ S.card) :
    ∑ i ∈ S, (7 / 8 : ℝ) ^ (mf i) ≤ (S.card : ℝ) * (15 / 16 : ℝ) ^ m' := by
  rcases Nat.eq_zero_or_pos m' with h0 | h0
  · subst h0
    simp only [pow_zero, mul_one]
    calc ∑ i ∈ S, (7 / 8 : ℝ) ^ (mf i) ≤ ∑ i ∈ S, (1 : ℝ) :=
          Finset.sum_le_sum (fun i _ => pow_le_one₀ (by norm_num) (by norm_num))
      _ = S.card := by simp
  · set q : ℝ := (7 / 8 : ℝ) ^ (m' - 1) with hq
    have hq0 : 0 ≤ q := by positivity
    have hpow : (7 / 8 : ℝ) ^ m' = 7 / 8 * q := by
      rw [hq, ← pow_succ']; congr 1; omega
    have hterm : ∀ i ∈ S, (7 / 8 : ℝ) ^ (mf i) ≤ 7 / 8 * q + (if i ∈ cov then q else 0) := by
      intro i hi
      by_cases hc : i ∈ cov
      · rw [ite_eq_left_of_eq_true _ _ (eq_true hc)]
        have : (7 / 8 : ℝ) ^ (mf i) ≤ q :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (by have := h2 i hi; omega)
        linarith
      · rw [ite_eq_right_of_eq_false _ _ (eq_false hc), add_zero, ← hpow]
        exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (h1 i hi hc)
    have hsum := Finset.sum_le_sum hterm
    rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, ← Finset.sum_filter,
      Finset.sum_const, nsmul_eq_mul] at hsum
    have hcard : ((S.filter (fun i => i ∈ cov)).card : ℝ) ≤ 2 * m' := by
      have : (S.filter (fun i => i ∈ cov)).card ≤ cov.card :=
        Finset.card_le_card (fun x hx => (Finset.mem_filter.1 hx).2)
      exact_mod_cast this.trans hcov
    have h32R : 32 * (m' : ℝ) ≤ S.card := by exact_mod_cast h32
    have hq15 : q ≤ (15 / 16 : ℝ) ^ (m' - 1) := by
      rw [hq]; exact pow_le_pow_left₀ (by norm_num) (by norm_num) _
    have hpow15 : (15 / 16 : ℝ) ^ m' = 15 / 16 * (15 / 16 : ℝ) ^ (m' - 1) := by
      rw [← pow_succ']; congr 1; omega
    have hS0 : (0 : ℝ) ≤ S.card := Nat.cast_nonneg _
    calc ∑ i ∈ S, (7 / 8 : ℝ) ^ (mf i) ≤ S.card * (7 / 8 * q) + (S.filter (fun i => i ∈ cov)).card * q :=
          hsum
      _ ≤ S.card * (7 / 8 * q) + (2 * m') * q := by gcongr
      _ ≤ S.card * (15 / 16 * q) := by nlinarith
      _ ≤ S.card * (15 / 16 * (15 / 16 : ℝ) ^ (m' - 1)) := by gcongr
      _ = S.card * (15 / 16 : ℝ) ^ m' := by rw [hpow15]

lemma card_NL (b s : ℕ) (hs : 1 ≤ s) (hsb : s < b) : (NL b s).card = b - 2 := by
  have hNL : NL b s = (univ.erase (⟨s - 1, by omega⟩ : Fin b)).erase ⟨b - 1, by omega⟩ := by
    ext k
    simp only [NL, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, ne_eq,
      Fin.ext_iff]
    tauto
  rw [hNL, Finset.card_erase_of_mem, Finset.card_erase_of_mem (Finset.mem_univ _),
    Finset.card_univ, Fintype.card_fin]
  · omega
  · simp [Fin.ext_iff]; omega

/-- The cap on the number of pairs. -/
def cap (b : ℕ) : ℕ := (b - 2) / 32

/-- Theorem 1 (crude form): with a valid matching `L` and `m' = min(|L|, cap b)`,
`|F| ≤ (15/16)^m'`. -/
theorem F_bound (b s c : ℕ) (hb : 100 < b) (hs : 1 ≤ s) (hc : 1 ≤ c) (hsc : s + c = b)
    (θ₁ θ₂ : ℝ) (L : List (Fin b × Fin b)) (hL : Valid (wph b s θ₁ θ₂) L) :
    ‖Niceness.splitFourier b s c θ₁ θ₂‖ ≤ (15 / 16 : ℝ) ^ (min L.length (cap b)) := by
  obtain ⟨n, rfl⟩ : ∃ n, b = n + 1 := ⟨b - 1, by omega⟩
  have hsb : s < n + 1 := by omega
  set w := wph (n + 1) s θ₁ θ₂ with hw
  set m' := min L.length (cap (n + 1)) with hm'
  have htake : (L.take m').length = m' := by
    rw [List.length_take]; omega
  -- each slice
  have hslice : ∀ i ∈ NL (n + 1) s,
      ‖∑ σ ∈ slice i, ee (phaseSum w σ)‖ ≤
        (n.factorial : ℝ) * (7 / 8 : ℝ) ^ (slicePairs L m' i).length := by
    intro i _
    have hVi : Valid w (slicePairs L m' i) :=
      hL.sublist ((List.filter_sublist).trans (List.take_sublist _ _))
    obtain ⟨h2m, ρ, hρ, hρP⟩ := ordering_exists n i (slicePairs L m' i) hVi.1
      (not_mem_flat_slicePairs L m' i)
    have hle : (slicePairs L m' i).length ≤ m' := by
      unfold slicePairs; exact (List.length_filter_le _ _).trans htake.le
    refine slice_bound n (by omega) i ρ hρ w _ h2m (by simp [cap] at hm'; omega) ?_
    intro j
    have hj : (j : ℕ) < (slicePairs L m' i).length := j.2
    obtain ⟨e1, e2⟩ := hρP j hj (by omega) (by omega)
    have hpL : pL h2m j = ⟨2 * j, by omega⟩ := rfl
    have hpR : pR h2m j = ⟨2 * j + 1, by omega⟩ := rfl
    rw [hpL, hpR, e1, e2]
    exact hVi.2 _ (List.getElem_mem hj)
  -- the average
  have hNL := card_NL (n + 1) s hs hsb
  have havg := avg_bound (NL (n + 1) s) (flat (L.take m')).toFinset
    (fun i => (slicePairs L m' i).length) m'
    (by
      refine (List.toFinset_card_le _).trans ?_
      rw [length_flat, htake])
    (fun i _ hi => by
      rw [length_slicePairs_of_not_mem L m' i (fun h => hi (List.mem_toFinset.2 h)), htake])
    (fun i _ => by
      have := length_slicePairs_ge L hL.1 m' i; omega)
    (by rw [hNL]; simp [cap] at hm'; omega)
  rw [splitFourier_eq (n + 1) s c hs hc hsc, card_Pset (n + 1) s hs hsb,
    sum_Pset_split (n + 1) s hs hsb, norm_mul, norm_inv, Complex.norm_natCast]
  simp only [Nat.add_sub_cancel]
  have hNLpos : (0 : ℝ) < (NL (n + 1) s).card := by rw [hNL]; exact_mod_cast (by omega)
  have hfac : (0 : ℝ) < n.factorial := by exact_mod_cast Nat.factorial_pos n
  rw [Nat.cast_mul, inv_mul_le_iff₀ (by positivity)]
  calc ‖∑ i ∈ NL (n + 1) s, ∑ σ ∈ slice i, ee (phaseSum w σ)‖
      ≤ ∑ i ∈ NL (n + 1) s, ‖∑ σ ∈ slice i, ee (phaseSum w σ)‖ := norm_sum_le _ _
    _ ≤ ∑ i ∈ NL (n + 1) s, (n.factorial : ℝ) * (7 / 8 : ℝ) ^ (slicePairs L m' i).length :=
        Finset.sum_le_sum hslice
    _ = (n.factorial : ℝ) * ∑ i ∈ NL (n + 1) s, (7 / 8 : ℝ) ^ (slicePairs L m' i).length := by
        rw [Finset.mul_sum]
    _ ≤ (n.factorial : ℝ) * ((NL (n + 1) s).card * (15 / 16 : ℝ) ^ m') := by gcongr
    _ = _ := by ring

/-- The conjecture's inequality in the form `|F| ≤ exp(-out/C)`, large bases. -/
theorem main_large (b s c : ℕ) (hb : 100 < b) (hs : 1 ≤ s) (hc : 1 ≤ c) (hsc : s + c = b)
    (θ₁ θ₂ : ℝ) : ∃ α : ℝ, ‖Niceness.splitFourier b s c θ₁ θ₂‖ ≤
      Real.exp (-((Niceness.phasesOutside b s c θ₁ θ₂ α (100 / b) : ℕ) : ℝ) / 1024) := by
  have hbR : (100 : ℝ) < b := by exact_mod_cast hb
  obtain ⟨L, hL, α, hα⟩ := matching_exists b (by omega) (wph b s θ₁ θ₂) (100 / b)
    (by gcongr; norm_num)
  refine ⟨α, ?_⟩
  rw [phasesOutside_eq b s c hsc]
  set out := (univ.filter (fun k : Fin b => ¬ Int.fract (wph b s θ₁ θ₂ k - α) ≤ 100 / b)).card
    with hout
  have houtb : out ≤ b := by
    have := Finset.card_le_univ (univ.filter (fun k : Fin b =>
      ¬ Int.fract (wph b s θ₁ θ₂ k - α) ≤ 100 / b))
    rw [Fintype.card_fin] at this
    exact this
  set m' := min L.length (cap b) with hm'
  have h64 : out ≤ 64 * m' := by
    simp only [cap] at hm'
    rcases le_total L.length ((b - 2) / 32) with h | h
    · rw [hm', min_eq_left h]; omega
    · rw [hm', min_eq_right h]; omega
  refine (F_bound b s c hb hs hc hsc θ₁ θ₂ L hL).trans ?_
  have h1 : (15 / 16 : ℝ) ≤ Real.exp (-(1 / 16)) := by
    have := Real.add_one_le_exp (-(1 / 16 : ℝ)); linarith
  calc (15 / 16 : ℝ) ^ m' ≤ Real.exp (-(1 / 16)) ^ m' := by gcongr
    _ = Real.exp (-((m' : ℝ) / 16)) := by
        rw [← Real.exp_nat_mul]; congr 1; ring
    _ ≤ Real.exp (-((out : ℕ) : ℝ) / 1024) := by
        apply Real.exp_le_exp.2
        have : (out : ℝ) ≤ 64 * m' := by exact_mod_cast h64
        linarith

/-- Small bases: the arc has length `≥ 1`, so nothing is outside. -/
theorem outside_small (b s c : ℕ) (hb0 : 0 < b) (hb : b ≤ 100) (hsc : s + c = b)
    (θ₁ θ₂ α : ℝ) : Niceness.phasesOutside b s c θ₁ θ₂ α (100 / b) = 0 := by
  rw [phasesOutside_eq b s c hsc, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro k _
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb0
  have h1 : (1 : ℝ) ≤ 100 / b := by
    rw [le_div_iff₀ hbR]; have : (b : ℝ) ≤ 100 := by exact_mod_cast hb
    linarith
  have := Int.fract_lt_one (wph b s θ₁ θ₂ k - α)
  rw [not_not]; linarith

/-- Every base, in the form `|F| ≤ exp(-out/C)`. -/
theorem main_all (b s c : ℕ) (hb : 2 ≤ b) (hs : 1 ≤ s) (hc : 1 ≤ c) (hsc : s + c = b)
    (θ₁ θ₂ : ℝ) : ∃ α : ℝ, ‖Niceness.splitFourier b s c θ₁ θ₂‖ ≤
      Real.exp (-((Niceness.phasesOutside b s c θ₁ θ₂ α (100 / b) : ℕ) : ℝ) / 1024) := by
  rcases le_or_gt b 100 with h | h
  · refine ⟨0, ?_⟩
    rw [outside_small b s c (by omega) h hsc]
    simp only [Nat.cast_zero, neg_zero, zero_div, Real.exp_zero]
    exact norm_splitFourier_le_one b s c θ₁ θ₂
  · exact main_large b s c h hs hc hsc θ₁ θ₂

theorem conj7_holds : Niceness.conj7 := by
  refine ⟨100, 1024, by norm_num, by norm_num, ?_⟩
  intro b s c hb hsc hs hc δ θ₁ θ₂ hF
  obtain ⟨α, hα⟩ := main_all b s c hb hs hc hsc θ₁ θ₂
  refine ⟨α, ?_⟩
  have hb' : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have h := hF.trans hα
  rw [Real.exp_le_exp] at h
  have : ((Niceness.phasesOutside b s c θ₁ θ₂ α (100 / b) : ℕ) : ℝ) ≤ 1024 * (δ * b) := by
    linarith
  linarith

end Conj7
