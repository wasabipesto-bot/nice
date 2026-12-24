import R12Defs
import R10X6LemR

/-!
# Round 12, leg L16 (K1 `count2`): the count of ND §4.3, first paragraph, for any modulus

**The frozen statement `count2` is false at `P = 1`**: then `¬ (P : ℤ) ∣ a₀` never holds, `h8` is vacuous, `Bq` is
arbitrary, and with `Bq < 0` the conclusion `|cnt − H₀²·Mm/P| ≤ Bq·S·R` fails (`k1_count2_false`, with
`P = H₀ = S = R = 1`, `Bq = −1`). For `P ≥ 2`, `h8` at `a₀ = 1` gives `Bq ≥ 0`. The corrected statement `count2'`
adds the hypothesis `0 ≤ Bq` and is proved here.

The proof is round 10's `R10X6LemR` (`x6_core`, `x6_l1`, `x6_Wexp`, `x6_S2form`, `x6_sum_tri`) with the step `s` a
unit of `ZMod P` in place of a prime modulus (as round 11's `l9_S2`). Helpers carry the prefix `k1_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10
open scoped ComplexConjugate

lemma k1_reidx {M : ℕ} [NeZero M] (T : ℕ) (c₀ : ℤ) (r s s' : ZMod M) (hs : s * s' = 1) :
    ∑ u : ZMod M, ‖x6_K M T c₀ (-((r + u) * s))‖ = ∑ v : ZMod M, ‖x6_K M T c₀ v‖ := by
  refine Fintype.sum_bijective (fun u => -((r + u) * s)) ?_ _ _ (fun u => rfl)
  rw [← Finite.injective_iff_bijective]
  intro u u' h
  have h' : (r + u) * s = (r + u') * s := neg_inj.mp h
  have h'' : r + u = r + u' := by
    have := congrArg (· * s') h'
    simpa only [mul_assoc, hs, mul_one] using this
  exact add_left_cancel h''

lemma k1_S2 {M : ℕ} [NeZero M] (T₂ T₃ : ℕ) (h2 : T₂ ≤ M) (h3 : T₃ ≤ M) (p₀ y₀ : ℤ)
    (c s s' : ZMod M) (hs : s * s' = 1) :
    ∑ u : ZMod M, ‖∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂), (x6_tri T₂ p₀ p : ℂ) *
        (x6_W M T₃ y₀ (c + (p : ZMod M) * s) : ℂ) * ZMod.stdAddChar (-(u * (c + (p : ZMod M) * s)))‖ ≤
      (M : ℝ) * T₂ * T₃ := by
  have hMpos : (0 : ℝ) < M := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne M)
  have hform : ∀ u : ZMod M, ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂), (x6_tri T₂ p₀ p : ℂ) *
        (x6_W M T₃ y₀ (c + (p : ZMod M) * s) : ℂ) * ZMod.stdAddChar (-(u * (c + (p : ZMod M) * s))) =
      (1 / M) * ∑ r : ZMod M, x6_K M T₃ y₀ r * ZMod.stdAddChar (-((r + u) * c)) *
        x6_K M T₂ p₀ (-((r + u) * s)) :=
    fun u => x6_S2form (Icc (p₀ - T₂) (p₀ + T₂)) (fun p => (x6_tri T₂ p₀ p : ℂ)) (x6_K M T₃ y₀)
      (fun z => (x6_W M T₃ y₀ z : ℂ)) (fun z => x6_Wexp T₃ y₀ z) c s u
  have hn : ‖(1 : ℂ) / M‖ = 1 / M := by simp
  calc _ = ∑ u : ZMod M, ‖(1 / M : ℂ) * ∑ r : ZMod M, x6_K M T₃ y₀ r *
          ZMod.stdAddChar (-((r + u) * c)) * x6_K M T₂ p₀ (-((r + u) * s))‖ :=
        Finset.sum_congr rfl (fun u _ => by rw [hform u])
    _ ≤ ∑ u : ZMod M, 1 / (M : ℝ) * ∑ r : ZMod M,
          ‖x6_K M T₃ y₀ r‖ * ‖x6_K M T₂ p₀ (-((r + u) * s))‖ := by
        refine Finset.sum_le_sum (fun u _ => ?_)
        rw [norm_mul, hn]
        gcongr
        refine (norm_sum_le _ _).trans (le_of_eq (Finset.sum_congr rfl (fun r _ => ?_)))
        rw [norm_mul, norm_mul, x6_norm, mul_one]
    _ = 1 / (M : ℝ) * ∑ r : ZMod M, ‖x6_K M T₃ y₀ r‖ *
          ∑ u : ZMod M, ‖x6_K M T₂ p₀ (-((r + u) * s))‖ := by
        rw [← Finset.mul_sum, Finset.sum_comm]
        congr 1
        refine Finset.sum_congr rfl (fun r _ => ?_)
        rw [Finset.mul_sum]
    _ = 1 / (M : ℝ) * ∑ r : ZMod M, ‖x6_K M T₃ y₀ r‖ * ((M : ℝ) * T₂) := by
        congr 1
        refine Finset.sum_congr rfl (fun r _ => ?_)
        rw [k1_reidx T₂ p₀ r s s' hs, x6_l1 T₂ h2 p₀]
    _ = 1 / (M : ℝ) * (((M : ℝ) * T₃) * ((M : ℝ) * T₂)) := by
        rw [← Finset.sum_mul, x6_l1 T₃ h3 y₀]
    _ = (M : ℝ) * T₂ * T₃ := by
        field_simp

lemma k1_e_val {P : ℕ} [NeZero P] (u : ZMod P) (n : ℤ) :
    ZMod.stdAddChar (u * (n : ZMod P)) = eX (((u.val : ℤ) : ℝ) * (n : ℝ) / P) := by
  have h : u * (n : ZMod P) = (((u.val : ℤ) * n : ℤ) : ZMod P) := by
    push_cast
    rw [ZMod.natCast_zmod_val]
  rw [h, ZMod.stdAddChar_coe]
  unfold eX
  congr 1
  push_cast
  ring

lemma k1_per (P R : ℕ) (z₀ y : ℤ) : triP P R z₀ y = x6_W P R z₀ (y : ZMod P) := by
  unfold triP x6_W
  refine Finset.sum_congr rfl (fun z' _ => ?_)
  have hiff : (z' - y) % (P : ℤ) = 0 ↔ (z' : ZMod P) - (y : ZMod P) = 0 := by
    rw [x6_cond, Int.cast_sub]
  by_cases h : (z' - y) % (P : ℤ) = 0
  · rw [if_pos h, if_pos (hiff.mp h)]
    rfl
  · rw [if_neg h, if_neg (fun h' => h (hiff.mpr h'))]

/-- a triangle sum over the open interval equals the closed one (the ends weigh zero) -/
lemma k1_sum_Ioo (T : ℕ) (c : ℤ) (f : ℤ → ℂ) :
    ∑ x ∈ Ioo (c - T) (c + T), (tri T c x : ℂ) * f x = ∑ x ∈ Icc (c - T) (c + T), (x6_tri T c x : ℂ) * f x := by
  refine Finset.sum_subset Finset.Ioo_subset_Icc_self (fun x hx hx' => ?_)
  rw [mem_Icc] at hx
  rw [mem_Ioo] at hx'
  have hT : |((x - c : ℤ) : ℝ)| = T := by
    rcases (show x = c - T ∨ x = c + T by omega) with h | h
    · rw [h, show c - T - c = -(T : ℤ) by ring]; push_cast; rw [abs_neg, abs_of_nonneg (by positivity)]
    · rw [h, show c + T - c = (T : ℤ) by ring]; push_cast; rw [abs_of_nonneg (by positivity)]
  unfold tri
  rw [hT, sub_self, max_self]
  simp

/-- K1, corrected: `count2` with the hypothesis `0 ≤ Bq` (see the header) -/
theorem count2' {P H₀ S R : ℕ} (hP : 1 ≤ P) (hH : 1 ≤ H₀) (hS : 1 ≤ S) (hSP : S ≤ P) (hR : 1 ≤ R) (hRP : R ≤ P)
    {s : ℤ} (hs : IsCoprime s (P : ℤ)) (Zf : ℤ → ℤ) (u₀ z₀ h₀ : ℤ) {Bq : ℝ}
    (h8 : ∀ a₀ : ℤ, ¬ (P : ℤ) ∣ a₀ →
      ‖∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) * (Zf j : ℝ) / P)‖ ≤ Bq) (hBq : 0 ≤ Bq) :
    let Mm : ℝ := ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S), tri S h₀ h * triP P R z₀ (u₀ + h * s)
    let cnt : ℝ := ∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S),
      if (Zf j - (u₀ + h * s)) % (P : ℤ) = 0 then tri H₀ 0 j * tri S h₀ h * triP P R z₀ (u₀ + h * s) else 0
    |cnt - (H₀ : ℝ) ^ 2 * Mm / P| ≤ Bq * S * R := by
  dsimp only
  haveI : NeZero P := ⟨by omega⟩
  have hPr : (0 : ℝ) < P := by exact_mod_cast hP
  -- `s` is a unit modulo `P`
  obtain ⟨a, b, hab⟩ := hs
  have hss : (s : ZMod P) * (a : ZMod P) = 1 := by
    have h1 : ((a * s + b * P : ℤ) : ZMod P) = 1 := by rw [hab]; simp
    push_cast at h1
    rw [ZMod.natCast_self, mul_zero, add_zero] at h1
    rw [mul_comm]; exact h1
  have hA : ∑ j ∈ Ioo (-(H₀ : ℤ)) H₀, (tri H₀ 0 j : ℂ) = (((H₀ : ℝ) ^ 2 : ℝ) : ℂ) := by
    have e := k1_sum_Ioo H₀ 0 (fun _ => 1)
    simp only [mul_one, zero_sub, zero_add] at e
    rw [e, ← Complex.ofReal_sum]
    have := x6_sum_tri H₀ 0
    simp only [zero_sub, zero_add] at this
    rw [this]
  have h1 : ∀ u : ZMod P, u ≠ 0 → ‖∑ j ∈ Ioo (-(H₀ : ℤ)) H₀, (tri H₀ 0 j : ℂ) *
      ZMod.stdAddChar (u * ((Zf j : ℤ) : ZMod P))‖ ≤ Bq := by
    intro u hu
    have hnd : ¬ (P : ℤ) ∣ ((u.val : ℕ) : ℤ) := by
      intro hd
      have hd' : P ∣ u.val := Int.natCast_dvd_natCast.mp hd
      have hv : u.val = 0 := Nat.eq_zero_of_dvd_of_lt hd' (ZMod.val_lt u)
      exact hu ((ZMod.val_eq_zero u).mp hv)
    rw [Finset.sum_congr rfl (fun j _ => by rw [k1_e_val])]
    exact h8 _ hnd
  have h2 : ∑ u : ZMod P, ‖∑ h ∈ Ioo (h₀ - S) (h₀ + S), ((tri S h₀ h : ℂ) *
      (x6_W P R z₀ ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)) : ℂ)) *
      ZMod.stdAddChar (-(u * ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P))))‖ ≤ (P : ℝ) * S * R := by
    have e : ∀ u : ZMod P, ∑ h ∈ Ioo (h₀ - S) (h₀ + S), ((tri S h₀ h : ℂ) *
        (x6_W P R z₀ ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)) : ℂ)) *
        ZMod.stdAddChar (-(u * ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)))) =
        ∑ h ∈ Icc (h₀ - S) (h₀ + S), (x6_tri S h₀ h : ℂ) *
        (x6_W P R z₀ ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)) : ℂ) *
        ZMod.stdAddChar (-(u * ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)))) := by
      intro u
      have := k1_sum_Ioo S h₀ (fun h => (x6_W P R z₀ ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)) : ℂ) *
        ZMod.stdAddChar (-(u * ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)))))
      simp only [← mul_assoc] at this
      exact this
    rw [Finset.sum_congr rfl (fun u _ => by rw [e u])]
    exact k1_S2 S R hSP hRP h₀ z₀ (u₀ : ZMod P) (s : ZMod P) (a : ZMod P) hss
  have key := x6_core (Ioo (-(H₀ : ℤ)) H₀) (Ioo (h₀ - S) (h₀ + S)) (fun j => (tri H₀ 0 j : ℂ))
    (fun h => (tri S h₀ h : ℂ) * (x6_W P R z₀ ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)) : ℂ))
    (fun j => ((Zf j : ℤ) : ZMod P)) (fun h => (u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P))
    ((H₀ : ℝ) ^ 2) Bq ((P : ℝ) * S * R) hBq hA h1 h2
  have e1 : ∀ j h : ℤ, (((if (Zf j - (u₀ + h * s)) % (P : ℤ) = 0 then
      tri H₀ 0 j * tri S h₀ h * triP P R z₀ (u₀ + h * s) else 0 : ℝ)) : ℂ) =
      (tri H₀ 0 j : ℂ) * ((tri S h₀ h : ℂ) *
        (x6_W P R z₀ ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)) : ℂ)) *
        (if ((Zf j : ℤ) : ZMod P) - ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)) = 0 then (1 : ℂ) else 0) := by
    intro j h
    have hiff : (Zf j - (u₀ + h * s)) % (P : ℤ) = 0 ↔
        ((Zf j : ℤ) : ZMod P) - ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)) = 0 := by
      rw [x6_cond]
      push_cast
      rfl
    by_cases hc : (Zf j - (u₀ + h * s)) % (P : ℤ) = 0
    · rw [if_pos hc, if_pos (hiff.mp hc), k1_per]
      push_cast
      ring
    · rw [if_neg hc, if_neg (fun h' => hc (hiff.mpr h'))]
      simp
  have e2 : ∀ h : ℤ, tri S h₀ h * triP P R z₀ (u₀ + h * s) =
      tri S h₀ h * x6_W P R z₀ ((u₀ : ZMod P) + (h : ZMod P) * (s : ZMod P)) := by
    intro h
    rw [k1_per]
    push_cast
    rfl
  rw [← Real.norm_eq_abs, ← Complex.norm_real]
  refine le_of_eq_of_le ?_ (key.trans (le_of_eq ?_))
  · congr 1
    rw [Complex.ofReal_sub, Complex.ofReal_sum]
    congr 1
    · refine Finset.sum_congr rfl (fun j _ => ?_)
      rw [Complex.ofReal_sum]
      exact Finset.sum_congr rfl (fun h _ => e1 j h)
    · rw [Finset.sum_congr rfl (fun h _ => e2 h)]
      push_cast
      ring
  · field_simp

/-- the frozen `count2` is false: at `P = H₀ = S = R = 1` the hypothesis `h8` is vacuous and `Bq = −1` -/
theorem k1_count2_false :
    ¬ (∀ {P H₀ S R : ℕ} (hP : 1 ≤ P) (hH : 1 ≤ H₀) (hS : 1 ≤ S) (hSP : S ≤ P) (hR : 1 ≤ R) (hRP : R ≤ P)
        {s : ℤ} (hs : IsCoprime s (P : ℤ)) (Zf : ℤ → ℤ) (u₀ z₀ h₀ : ℤ) {Bq : ℝ}
        (h8 : ∀ a₀ : ℤ, ¬ (P : ℤ) ∣ a₀ →
          ‖∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) * (Zf j : ℝ) / P)‖ ≤ Bq),
        let Mm : ℝ := ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S), tri S h₀ h * triP P R z₀ (u₀ + h * s)
        let cnt : ℝ := ∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S),
          if (Zf j - (u₀ + h * s)) % (P : ℤ) = 0 then tri H₀ 0 j * tri S h₀ h * triP P R z₀ (u₀ + h * s) else 0
        |cnt - (H₀ : ℝ) ^ 2 * Mm / P| ≤ Bq * S * R) := by
  intro h
  have := h (P := 1) (H₀ := 1) (S := 1) (R := 1) le_rfl le_rfl le_rfl le_rfl le_rfl le_rfl (s := 1)
    isCoprime_one_left (fun _ => 0) 0 0 0 (Bq := -1) (fun a₀ ha => absurd (by simp) ha)
  dsimp only at this
  exact absurd this (not_le.mpr (lt_of_lt_of_le (by norm_num) (abs_nonneg _)))

end F12S.R12

#print axioms F12S.R12.count2'
#print axioms F12S.R12.k1_count2_false
