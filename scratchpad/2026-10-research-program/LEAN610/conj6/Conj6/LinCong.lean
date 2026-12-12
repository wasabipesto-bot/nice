import Mathlib

/-!
# `Conj6.LinCong`: linear congruences and gcds (BLUEPRINT-6 §4 D4.6, §5.3; PROOF Lemma 5.2 in the form used)

Milestone S4.
-/

set_option linter.unusedVariables false

open Finset

namespace Conj6

/-- two solutions of `M ∣ u + a v` differ by a multiple of `M / gcd(v, M)` -/
theorem lin_cong_diff {M : ℕ} (hM : 0 < M) {u v : ℤ} {a₁ a₂ : ℤ} (h₁ : (M : ℤ) ∣ u + a₁ * v)
    (h₂ : (M : ℤ) ∣ u + a₂ * v) : ((M / Int.gcd v M : ℕ) : ℤ) ∣ a₁ - a₂ := by
  have hg : 0 < Int.gcd v M := Int.gcd_pos_of_ne_zero_right _ (by exact_mod_cast hM.ne')
  have hgM : Int.gcd v M ∣ M := by
    have := Int.gcd_dvd_right v (M : ℤ)
    exact_mod_cast this
  have hcast : ((M / Int.gcd v M : ℕ) : ℤ) = (M : ℤ) / (Int.gcd v M : ℤ) := by
    exact Int.natCast_div M _
  rw [hcast]
  have hcop : IsCoprime ((M : ℤ) / (Int.gcd v M : ℤ)) (v / (Int.gcd v M : ℤ)) := by
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_comm]
    exact Int.gcd_div_gcd_div_gcd hg
  have hv : v = v / (Int.gcd v M : ℤ) * (Int.gcd v M : ℤ) :=
    (Int.ediv_mul_cancel (Int.gcd_dvd_left v (M : ℤ))).symm
  have hMz : (M : ℤ) = (M : ℤ) / (Int.gcd v M : ℤ) * (Int.gcd v M : ℤ) :=
    (Int.ediv_mul_cancel (Int.gcd_dvd_right v (M : ℤ))).symm
  have hd : (M : ℤ) ∣ (a₁ - a₂) * v := by
    have := dvd_sub h₁ h₂
    have e : u + a₁ * v - (u + a₂ * v) = (a₁ - a₂) * v := by ring
    rwa [e] at this
  have hd2 : (M : ℤ) / (Int.gcd v M : ℤ) * (Int.gcd v M : ℤ) ∣
      ((a₁ - a₂) * (v / (Int.gcd v M : ℤ))) * (Int.gcd v M : ℤ) := by
    rw [← hMz, mul_assoc, ← hv]; exact hd
  have hd' := Int.dvd_of_mul_dvd_mul_right
    (Nat.cast_ne_zero.mpr hg.ne' : ((Int.gcd v M : ℕ) : ℤ) ≠ 0) hd2
  exact hcop.dvd_of_dvd_mul_right hd'

/-- the number of solutions `a < M` of `M ∣ u + a v` -/
theorem card_lin_cong_le (M : ℕ) (hM : 0 < M) (u v : ℤ) :
    ((range M).filter (fun a : ℕ => (M : ℤ) ∣ u + a * v)).card ≤ Int.gcd v M ∧
      ((range M).filter (fun a : ℕ => (M : ℤ) ∣ u + a * v)).card ≤ Int.gcd u M := by
  set S := (range M).filter (fun a : ℕ => (M : ℤ) ∣ u + a * v) with hS
  have hg : 0 < Int.gcd v M := Int.gcd_pos_of_ne_zero_right _ (by exact_mod_cast hM.ne')
  have hgM : Int.gcd v M ∣ M := by
    have := Int.gcd_dvd_right v (M : ℤ)
    exact_mod_cast this
  set g := Int.gcd v M with hgdef
  set M' := M / g with hM'def
  have hMeq : M = M' * g := (Nat.div_mul_cancel hgM).symm
  have hM'pos : 0 < M' := Nat.div_pos (Nat.le_of_dvd hM hgM) hg
  have first : S.card ≤ g := by
    have := Finset.card_le_card_of_injOn (fun a => a / M') (s := S) (t := range g)
      (by
        intro a ha
        rw [hS, Finset.mem_coe, Finset.mem_filter, Finset.mem_range] at ha
        rw [Finset.mem_coe, Finset.mem_range, Nat.div_lt_iff_lt_mul hM'pos]
        rw [hMeq] at ha; linarith [ha.1])
      (by
        intro a₁ ha₁ a₂ ha₂ heq
        rw [hS, Finset.mem_coe, Finset.mem_filter] at ha₁ ha₂
        have hdiff := lin_cong_diff hM ha₁.2 ha₂.2
        rw [← hM'def] at hdiff
        have hmod : a₂ % M' = a₁ % M' := (Nat.modEq_iff_dvd.mpr hdiff)
        simp only at heq
        rw [← Nat.div_add_mod a₁ M', ← Nat.div_add_mod a₂ M', heq, hmod])
    simpa using this
  refine ⟨first, ?_⟩
  rcases S.eq_empty_or_nonempty with h | ⟨a₀, ha₀⟩
  · rw [h]; simp
  rw [hS, Finset.mem_filter] at ha₀
  have hgu : (g : ℤ) ∣ u := by
    have h1 : (g : ℤ) ∣ u + a₀ * v :=
      dvd_trans (by exact_mod_cast hgM) ha₀.2
    have h2 : (g : ℤ) ∣ a₀ * v := dvd_mul_of_dvd_right (Int.gcd_dvd_left v (M : ℤ)) _
    have := dvd_sub h1 h2
    simpa using this
  have hdvd : g ∣ Int.gcd u M := by
    have := Int.dvd_coe_gcd hgu (by exact_mod_cast hgM : (g : ℤ) ∣ (M : ℤ))
    exact_mod_cast this
  exact first.trans (Nat.le_of_dvd (Int.gcd_pos_of_ne_zero_right _ (by exact_mod_cast hM.ne')) hdvd)

theorem int_gcd_mul_le {x : ℕ} (hx : 0 < x) (y : ℤ) (m : ℕ) :
    Int.gcd ((x : ℤ) * y) m ≤ x * Int.gcd y m := by
  rcases Nat.eq_zero_or_pos (Int.gcd y m) with h0 | hpos
  · rw [Int.gcd_eq_zero_iff] at h0
    rw [h0.1, h0.2]; simp
  have hd : Int.gcd ((x : ℤ) * y) m ∣ x * Int.gcd y m := by
    have h1 : ((Int.gcd ((x : ℤ) * y) m : ℕ) : ℤ) ∣ (x : ℤ) * y := Int.gcd_dvd_left _ _
    have h2 : ((Int.gcd ((x : ℤ) * y) m : ℕ) : ℤ) ∣ (x : ℤ) * (m : ℤ) :=
      dvd_mul_of_dvd_right (Int.gcd_dvd_right _ _) _
    have h3 := Int.dvd_coe_gcd h1 h2
    rw [Int.gcd_mul_left, Int.natAbs_natCast] at h3
    exact_mod_cast h3
  exact Nat.le_of_dvd (Nat.mul_pos hx hpos) hd

theorem gcd_pow_le_of_not_dvd {b : ℕ} (hb : 2 ≤ b) {N : ℤ} (h : ¬ (b : ℤ) ∣ N) (k : ℕ) :
    Int.gcd N ((b ^ k : ℕ) : ℤ) ≤ (b / 2) ^ k := by
  rw [Int.gcd_eq_natAbs, Int.natAbs_natCast]
  set n := N.natAbs
  set g := Nat.gcd n b with hgdef
  have hgpos : 0 < g := Nat.gcd_pos_of_pos_right _ (by omega)
  have hdvd : ∀ k : ℕ, Nat.gcd n (b ^ k) ∣ g ^ k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ, pow_succ]
      exact (Nat.gcd_mul_right_dvd_mul_gcd n (b ^ k) b).trans (Nat.mul_dvd_mul_right ih g)
  have hgb : g ≤ b / 2 := by
    obtain ⟨q, hq⟩ : g ∣ b := Nat.gcd_dvd_right n b
    have hq2 : 2 ≤ q := by
      rcases Nat.lt_or_ge q 2 with hq' | hq'
      · interval_cases q
        · omega
        · exfalso; apply h
          have : b ∣ n := by
            rw [hq, mul_one]; exact Nat.gcd_dvd_left n b
          exact Int.natCast_dvd.mpr this
      · exact hq'
    rw [Nat.le_div_iff_mul_le (by norm_num)]
    rw [hq]; exact Nat.mul_le_mul_left g hq2
  exact (Nat.le_of_dvd (pow_pos hgpos k) (hdvd k)).trans (Nat.pow_le_pow_left hgb k)

/-- the number of prefixes `a < b ^ lam` with `a ≡ -1 (mod b)` -/
theorem card_prefix {b lam : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ lam) :
    ((range (b ^ lam)).filter (fun a => a % b = b - 1)).card = b ^ (lam - 1) := by
  have hP : b ^ lam = b * b ^ (lam - 1) := by
    rw [← pow_succ']; congr 1; omega
  set P := b ^ (lam - 1)
  have himg : (range (b ^ lam)).filter (fun a => a % b = b - 1) =
      (range P).image (fun q => b * q + (b - 1)) := by
    ext a
    rw [Finset.mem_filter, Finset.mem_range, Finset.mem_image, hP]
    constructor
    · rintro ⟨ha, hm⟩
      refine ⟨a / b, ?_, ?_⟩
      · rw [Finset.mem_range, Nat.div_lt_iff_lt_mul (by omega), mul_comm]; exact ha
      · have := Nat.div_add_mod a b
        rw [hm] at this; exact this
    · rintro ⟨q, hq, rfl⟩
      rw [Finset.mem_range] at hq
      constructor
      · have : b * (q + 1) ≤ b * P := Nat.mul_le_mul_left b hq
        rw [mul_add] at this; omega
      · rw [Nat.mul_add_mod]; exact Nat.mod_eq_of_lt (by omega)
  rw [himg, Finset.card_image_of_injective, Finset.card_range]
  intro q₁ q₂ h
  simp only at h
  have : b * q₁ = b * q₂ := by omega
  exact Nat.eq_of_mul_eq_mul_left (by omega) this

end Conj6
