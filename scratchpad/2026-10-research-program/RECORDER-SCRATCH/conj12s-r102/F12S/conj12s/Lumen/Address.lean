import F12S.C70.Bridge

/- Contributor: Lumen, model GPT-6. XII15 §2, a signed form of Lemma A. -/
namespace Lumen.Address
open F12S

noncomputable def digit (m : ℕ) (u : ℝ) : ℤ :=
  ⌊((m : ℝ) + 1) * Int.fract u⌋

noncomputable def square (m x : ℕ) (ε a : ℤ) : ℤ :=
  digit m ((x : ℝ)^2 * (ε + (m : ℝ)*a) / (m : ℝ)^2)

noncomputable def shifted (m x : ℕ) (ε : ℤ) (F : ℝ) : ℝ :=
  Int.fract (Int.fract (F / m) + ε * (x : ℝ)^2 / m)

def M (m x : ℕ) : ℕ := m / gN m x

/-- Keep the same base-b digit when z is shifted by -t/m.
    The two endpoint conditions are asymmetric. -/
theorem shift {m : ℕ} (hm : 0 < m) (z u t : ℝ)
    (hz : 0 ≤ z) (hz' : z < 1)
    (h : Int.fract (((m : ℝ)+1) * z) = u + t)
    (h₀ : 1 / ((m : ℝ)+1) ≤ u) (h₁ : u < 1 - 1 / ((m : ℝ)+1)) :
    digit m (z - t/m) = ⌊((m : ℝ)+1)*z⌋ := by
  let D := ⌊((m : ℝ)+1)*z⌋
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hb : 0 < (m : ℝ)+1 := by positivity
  have hu := Int.fract_nonneg (((m : ℝ)+1)*z)
  have hv := Int.fract_lt_one (((m : ℝ)+1)*z)
  rw [h] at hu hv
  have hl := (div_le_iff₀ hb).mp h₀
  have hr := (div_lt_iff₀ hb).mp (show 1 / ((m : ℝ)+1) < 1-u by linarith)
  have ht₀ : t/m ≤ u := (div_le_iff₀ hm').mpr (by linarith)
  have ht₁ : u - 1 < t/m := (lt_div_iff₀ hm').mpr (by linarith)
  have he : ((m : ℝ)+1)*(z-t/m) = (D : ℝ) + (u-t/m) := by
    change ((m : ℝ)+1)*z - (D : ℝ) = u + t at h
    have hc : (m : ℝ) * (t / m) = t := by field_simp
    linarith
  have hd : (0 : ℝ) ≤ D := by
    have hh : 0 ≤ D := Int.floor_nonneg.mpr (mul_nonneg hb.le hz)
    exact_mod_cast hh
  have hd' : D < (m : ℤ) + 1 := by
    apply Int.floor_lt.mpr
    push_cast
    nlinarith
  have hd'' : (D : ℝ) ≤ m := by exact_mod_cast (show D ≤ (m : ℤ) by omega)
  have hi : Int.fract (z-t/m) = z-t/m := by
    apply Int.fract_eq_self.mpr
    constructor
    · apply nonneg_of_mul_nonneg_right _ hb
      linarith
    · apply (mul_lt_mul_iff_right₀ hb).mp
      linarith
  unfold digit
  rw [hi]
  apply Int.floor_eq_iff.mpr
  change (D : ℝ) ≤ _ ∧ _ < (D : ℝ) + 1
  constructor <;> linarith


theorem gM {m : ℕ} (x : ℕ) : gN m x * M m x = m :=
  Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)

theorem inverse (m x : ℕ) : ∃ R : ℤ, R * (x : ℤ)^2 ≡ gN m x [ZMOD (m : ℤ)] := by
  refine ⟨((x : ℤ)^2).gcdA m, Int.modEq_iff_dvd.mpr ⟨((x : ℤ)^2).gcdB m, ?_⟩⟩
  have he := Int.gcd_eq_gcd_ab ((x : ℤ)^2) m
  have hg : ((x : ℤ)^2).gcd m = gN m x := by
    rw [Int.gcd_eq_natAbs, Int.natAbs_pow, Int.natAbs_natCast, Int.natAbs_natCast]
    exact Nat.gcd_comm _ _
  rw [hg] at he
  linarith

theorem period_dvd (m x : ℕ) (u : ℤ) (hu : (M m x : ℤ) ∣ u) :
    (m : ℤ) ∣ u * (x : ℤ)^2 := by
  obtain ⟨k, hk⟩ := hu
  obtain ⟨p, hp⟩ := (Nat.gcd_dvd_right m (x^2))
  have hp' : (x : ℤ)^2 = (gN m x : ℤ)*p := by exact_mod_cast hp
  have hm : (gN m x : ℤ) * M m x = m := by exact_mod_cast gM (m := m) x
  refine ⟨k*p, ?_⟩
  rw [hk, hp']
  linear_combination k * (p : ℤ) * hm

theorem transfer {m x : ℕ} {R j a : ℤ}
    (hr : R * (x : ℤ)^2 ≡ gN m x [ZMOD (m : ℤ)])
    (ha : a ≡ R*j [ZMOD (M m x : ℤ)]) :
    (m : ℤ) ∣ a * (x : ℤ)^2 - (gN m x : ℤ) * j := by
  have h := period_dvd m x _ (Int.modEq_iff_dvd.mp ha)
  have h' := dvd_mul_of_dvd_left (Int.modEq_iff_dvd.mp hr) j
  convert dvd_neg.mpr (dvd_add h h') using 1
  ring

theorem lemmaA {m x : ℕ} (hm : 0 < m) (ε a j : ℤ) (F t : ℝ)
    (ha : (m : ℤ) ∣ a * (x : ℤ)^2 - (gN m x : ℤ) * j)
    (he : F - ε * (x : ℝ)^2 / m = t + gN m x * (j : ℝ))
    (ht : -shifted m x ε F ≤ t) (ht' : t < 1 - shifted m x ε F)
    (h₀ : 1 / ((m : ℝ)+1) ≤ shifted m x ε F)
    (h₁ : shifted m x ε F < 1 - 1 / ((m : ℝ)+1)) :
    digit m (F / m) = square m x ε a := by
  let z := Int.fract (F/m)
  let u := shifted m x ε F
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hz : (m : ℝ)*z = F - m*(⌊F/m⌋ : ℝ) := by
    unfold z Int.fract
    field_simp
  have h : Int.fract (((m : ℝ)+1)*z) = u + t := by
    refine Int.fract_eq_iff.mpr ⟨by unfold u; linarith, by unfold u; linarith,
      ⟨(gN m x : ℤ)*j - m * ⌊F/m⌋ + ⌊z + ε * (x : ℝ)^2 / m⌋, ?_⟩⟩
    push_cast
    change ((m : ℝ)+1)*z - ((z + ε*(x : ℝ)^2/m - _) + t) = _
    linarith
  have hs := shift hm z u t (Int.fract_nonneg _) (Int.fract_lt_one _) h h₀ h₁
  obtain ⟨c,hc⟩ := ha
  have hc' : (a : ℝ) * (x : ℝ)^2 - gN m x * (j : ℝ) = m * (c : ℝ) := by
    exact_mod_cast hc
  have hq : (x : ℝ)^2 * (ε + (m : ℝ)*a) / (m : ℝ)^2 =
      z - t/m + ((⌊F/m⌋ + c : ℤ) : ℝ) := by
    push_cast
    field_simp
    field_simp at he
    linear_combination (m : ℝ)*hc' - he - (m : ℝ)*hz
  unfold square
  rw [hq]
  simpa only [digit, Int.fract_add_intCast] using hs.symm


/-- Distance to the integer lattice expressed by an explicit witness. -/
theorem corollaryA {m x : ℕ} (hm : 0 < m) (ε a j : ℤ) (F t : ℝ)
    (ha : (m : ℤ) ∣ a * (x : ℤ)^2 - (gN m x : ℤ) * j)
    (he : F - ε * (x : ℝ)^2 / m = t + gN m x * (j : ℝ))
    (hne : digit m (F / m) ≠ square m x ε a) :
    ∃ i : ℤ, |shifted m x ε F + t/2 - (i : ℝ)| ≤ |t|/2 + 1 / ((m : ℝ)+1) := by
  have h₀ : 0 ≤ shifted m x ε F := Int.fract_nonneg _
  have h₁ : shifted m x ε F < 1 := Int.fract_lt_one _
  have hp : 0 < 1 / ((m : ℝ)+1) := by positivity
  have ht := le_abs_self t
  have ht' := neg_le_abs t
  by_cases lo : shifted m x ε F + t/2 ≤ |t|/2 + 1 / ((m : ℝ)+1)
  · exact ⟨0, by rw [Int.cast_zero, abs_le]; constructor <;> linarith⟩
  by_cases hi : 1 - (shifted m x ε F + t/2) ≤ |t|/2 + 1 / ((m : ℝ)+1)
  · exact ⟨1, by rw [Int.cast_one, abs_le]; constructor <;> linarith⟩
  exact (hne (lemmaA hm ε a j F t ha he (by linarith) (by linarith)
    (by linarith) (by linarith))).elim

#print axioms inverse
#print axioms transfer
#print axioms lemmaA
#print axioms corollaryA
end Lumen.Address
