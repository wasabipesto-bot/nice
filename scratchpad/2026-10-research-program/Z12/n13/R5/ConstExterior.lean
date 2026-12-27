import Fam.ConstTransfer
import LowComplete
import Components

/-!
# N13-R5 (ours): place 2 for bases whose whole components are at least 2^1024

The start at depth 1152 from one odd whole component q^e ≥ 2^1024 (`inventory_start_const`), and
copies of `independent_bound_of`, `exterior_of`, `exterior_bound_of`, `exteriorSite_of` with the
transfer hypothesis (`TransferRate b N`, 0 < N, 1000·b ≤ N) replaced by (every whole component
≥ 2^1024, 120000 ≤ s, 2^s ≤ b); the first comparison is `high_first_const`.
-/
noncomputable section
namespace Niceness.Audit.Low
open Finset Completion C3 Exterior

/-- The low start at depth 1152 from one odd whole component q^e ≥ 2^1024 (`e = v_q(b)`):
scale ⌊q^⌈e/3⌉/4⌋ for q ≠ 3 (bound by the contributed `start`), ⌊3^⌊(e+1)/3⌋/4⌋ for q = 3. -/
theorem inventory_start_const {b q : ℕ} (hb : 2^1080 ≤ b) (hq : q ∈ b.primeFactors) (hq2 : q ≠ 2)
    (hK : 2^1024 ≤ q ^ b.factorization q) (t : Joint.Target b) (hev : t = none ∨ Even b) :
    |normalized (Joint.inventory b t) 1152 - 1| ≤ 1/100 := by
  obtain ⟨hpp, hqd, hb0⟩ := Nat.mem_primeFactors.mp hq
  obtain ⟨e, he⟩ : ∃ e, e = b.factorization q := ⟨_, rfl⟩
  rw [← he] at hK
  have hbp : 0 < b := Nat.pos_of_ne_zero hb0
  have hd : q^e ∣ b := by rw [he]; exact Nat.ordProj_dvd b q
  have he1 : 1 ≤ e := by rw [he]; exact hpp.factorization_pos_of_dvd hb0 hqd
  have hqe : q^e ≤ b := Nat.le_of_dvd hbp hd
  obtain ⟨j, hsc, hj⟩ : ∃ j, PPScale q e j ∧ 1000*(2*1152+10)^2 ≤ q^j/4 := by
    by_cases h3 : q = 3
    · subst h3
      have he65 : 65 ≤ e := by
        by_contra h
        have h1 : (3:ℕ)^e ≤ 3^64 := Nat.pow_le_pow_right (by norm_num) (by omega)
        have h2 : (3:ℕ)^64 < 2^1024 :=
          lt_of_lt_of_le (by norm_num : (3:ℕ)^64 < 2^128) (Nat.pow_le_pow_right (by norm_num) (by norm_num))
        exact absurd (lt_of_le_of_lt (hK.trans h1) h2) (lt_irrefl _)
      refine ⟨(e+1)/3, ppScale_three (by omega), ?_⟩
      calc 1000*(2*1152+10)^2 ≤ 3^22/4 := by decide
        _ ≤ 3^((e+1)/3)/4 := Nat.div_le_div_right (Nat.pow_le_pow_right (by norm_num) (by omega))
    · exact ⟨(e+2)/3, ppScale_of hpp hq2 h3 he1,
        Lumen.LinearGuard.start hpp ((Nat.pow_le_pow_right (by norm_num) (by norm_num)).trans hK)⟩
  exact inventory_start_of (lowScale_comp hsc hd hbp)
    ((Nat.div_le_self _ _).trans ((Nat.pow_le_pow_right hpp.pos hsc.le).trans hqe)) hj t hev

/-- `independent_bound_of` with the transfer hypothesis replaced by (every whole component
≥ 2^1024, 120000 ≤ s, 2^s ≤ b); the first comparison is `high_first_const`. -/
theorem independent_bound_const {b g s : ℕ} (hb : 512 ≤ b)
    (hc : ∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q)
    (hs : 120000 ≤ s) (hsb : 2^s ≤ b)
    (hcut : 1152 ≤ g) (hr : 8*g ≤ b) {t : Joint.Target b} (ht : t = none ∨ Even b)
    (hl : |normalized (Joint.inventory b t) 1152 - 1| ≤ 1/100)
    (h : HighLaw g 1152 t) :
    |mixed (Joint.inventory b t) g g - (A b).card| ≤ ((A b).card:ℝ)/10 := by
  let ν := Joint.inventory b t
  let a : ℝ := (A b).card
  have hsize : size ν = b := Joint.inventory_sum t ht
  have ha : 0 ≤ a := Nat.cast_nonneg _
  have hh : |high ν g - a| ≤ a/20 := h ν le_rfl (by omega)
  have hh' : high ν g ≤ 2*a := by linarith [(abs_le.mp hh).2]
  have hl' : normalized ν 1152 ≤ 11/10 := by linarith [(abs_le.mp hl).2]
  have h₁ : |mixed ν g g - mixed ν g 1152| ≤ 2*a/1000 :=
    high_first_const (inventory_bound t) hsize hc hs hsb hcut hr hh'
  have h₂ : |mixed ν g 1152 - normalized ν 1152 * a| ≤ (11/10)*(a/20) :=
    (low_first (by omega) ht h).trans (mul_le_mul_of_nonneg_right hl' (by positivity))
  have h₃ : |normalized ν 1152 * a - a| ≤ (1/100)*a := by
    rw [← sub_one_mul,abs_mul,abs_of_nonneg ha]
    exact mul_le_mul_of_nonneg_right hl ha
  change |mixed ν g g - a| ≤ a/10
  exact (abs_sub_le _ (mixed ν g 1152) _).trans
    ((add_le_add h₁ ((abs_sub_le _ (normalized ν 1152 * a) _).trans
      (add_le_add h₂ h₃))).trans (by linarith))

/-- `exterior_of` with the transfer hypothesis replaced as in `independent_bound_const`. -/
theorem exterior_const {Φ : BaseFamily} {b s : ℕ} {p : Joint.Params} (h₀ : 0 ≤ p.η)
    (h₁ : p.η ≤ 1/20) (hf : b ∈ Φ) (hb : 512 ≤ b)
    (hc : ∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q)
    (hs : 120000 ≤ s) (hsb : 2^s ≤ b)
    (hcut : 1152 ≤ Joint.guard p b) {t : Joint.Target b} (ht : t = none ∨ Even b)
    (hl : |normalized (Joint.inventory b t) 1152 - 1| ≤ 1/100)
    (h : HighLaw (Joint.guard p b) 1152 t) :
    5 * |(∑ n ∈ A b, Joint.assignments p b n t) -
      Joint.expectedInjections b (Joint.exteriorSize p b)| ≤
      Joint.expectedInjections b (Joint.exteriorSize p b) := by
  let g := Joint.guard p b
  let ν := Joint.inventory b t
  have hr : 8*g ≤ b := (guard_room h₀ h₁ hb).1
  have hsize : size ν = b := Joint.inventory_sum t ht
  have hm : 0 < mass b b (4*g) := mass_pos (by omega) (by omega)
  have hi := independent_bound_const hb hc hs hsb hcut hr ht hl h
  have heq : independent ν g g = mixed ν g g * mass b b (4*g) := by
    rw [mixed,hsize,show 2*g+2*g=4*g by omega,div_mul_cancel₀ _ hm.ne']
  have hr' : Joint.expectedInjections b (Joint.exteriorSize p b) =
      (A b).card * mass b b (4*g) := rfl
  have hpred : 0 ≤ Joint.expectedInjections b (Joint.exteriorSize p b) := by rw [hr']; positivity
  have hdiff : |independent ν g g - Joint.expectedInjections b (Joint.exteriorSize p b)| ≤
      Joint.expectedInjections b (Joint.exteriorSize p b) / 10 := by
    rw [heq,hr',← sub_mul,abs_mul,abs_of_pos hm, mul_div_right_comm]
    exact mul_le_mul_of_nonneg_right hi hm.le
  have htot := (abs_sub_le _ (independent ν g g) _).trans
    (add_le_add (decouple_relative h₀ h₁ hf hb t) hdiff)
  linarith

/-- `exterior_bound_of` with the transfer hypothesis replaced as in `independent_bound_const`. -/
theorem exterior_bound_const {Φ : BaseFamily} {b s : ℕ} {p : Joint.Params} (h₀ : 0 ≤ p.η)
    (h₁ : p.η ≤ 1/20) (hf : b ∈ Φ)
    (hc : ∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q)
    (hs : 120000 ≤ s) (hsb : 2^s ≤ b)
    (hcut : 3840 ≤ Joint.guard p b) (t : Joint.Target b) (ht : t = none ∨ Even b)
    (hl : |normalized (Joint.inventory b t) 1152 - 1| ≤ 1/100) :
    5 * |(∑ n ∈ A b, Joint.assignments p b n t) -
      Joint.expectedInjections b (Joint.exteriorSize p b)| ≤
      Joint.expectedInjections b (Joint.exteriorSize p b) := by
  have hb := large_base hsb hs
  obtain ⟨hr,_⟩ := guard_room h₀ h₁ (by omega : 512 ≤ b)
  exact exterior_const h₀ h₁ hf (by omega) hc hs hsb (by omega) ht hl
    (high_law hf hsb hs hcut (by omega) hr t ht)

/-- Place 2 for a family whose large bases have every whole component ≥ 2^1024 and an odd prime
factor: the body of `exteriorSite_of` with `exterior_bound_const` and `inventory_start_const`. -/
theorem exteriorSite_const {Φ : BaseFamily}
    (hK : ∃ B₀ : ℕ, ∀ b ∈ Φ, B₀ ≤ b → ∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q)
    (hodd : ∃ B₁ : ℕ, ∀ b ∈ Φ, B₁ ≤ b → ∃ q ∈ b.primeFactors, q ≠ 2) :
    ExteriorSite Φ := by
  unfold ExteriorSite
  intro p h₀ h₁
  obtain ⟨B₀, hB₀⟩ := hK
  obtain ⟨B₁, hB₁⟩ := hodd
  obtain ⟨K,hKη⟩ := exists_nat_gt (3840 / (3*p.η))
  refine ⟨max (max B₀ B₁) (max (2^120000) (5*K)), ?_⟩
  intro b hf hb t ht
  obtain ⟨hb₀₁, hb'⟩ := max_le_iff.mp hb
  obtain ⟨hb₀, hb₀'⟩ := max_le_iff.mp hb₀₁
  obtain ⟨hb₁,hb₂⟩ := max_le_iff.mp hb'
  have hc := hB₀ b hf hb₀
  obtain ⟨q, hq, hq2⟩ := hB₁ b hf hb₀'
  have hb₃ : 2 ≤ b := Joint.family_two_le hf
  have hs : 120000 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by decide) hb₁
  have hsb : 2^(Nat.log 2 b) ≤ b := Nat.pow_log_le_self 2 (by omega)
  have h1080 : 2^1080 ≤ b := (Nat.pow_le_pow_right (by norm_num) (by norm_num)).trans hb₁
  have hkl : K ≤ rootLen b := by unfold rootLen; omega
  have hcut : 3840 ≤ Joint.guard p b := by
    apply Nat.le_floor
    have h' := (div_lt_iff₀ (by positivity : 0 < 3*p.η)).mp hKη
    rw [mul_comm] at h'
    exact le_trans (by exact_mod_cast h'.le : ((3840:ℕ):ℝ) ≤ 3*p.η*K)
      (mul_le_mul_of_nonneg_left (by exact_mod_cast hkl) (by positivity))
  exact exterior_bound_const h₀.le h₁ hf hc hs hsb hcut t ht
    (inventory_start_const h1080 hq hq2 (hc q hq) t ht)

end Niceness.Audit.Low
