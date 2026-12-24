import R9C6Phase6
import R9C6Phase7

/-!
# Round 9, leg L11, part 8: the alias sum of one line mode `k ≤ 32` against layer I's `inner62` (`R9C6Phase8`)

For `|j| ≤ R₀` C5 `tent_shift` (explicit hypothesis until `R9C5Tent` is DONE) turns `H·H` into `inner62`'s
`H₁·H₁ + (1 + .53kL)/M`; for `|j| > R₀` both arguments are at least `|j| − 32L − 1` and the tail is
`2/(3π⁴a²(R₀ − 32L − 1)³)`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- the frozen type of C5 `tent_shift` (`R9Layer`), as a proposition -/
def l11_C5Type : Prop :=
  ∀ {m k L : ℕ}, 1000000000 ≤ m → ∀ t : ℝ,
    Hs aTL (t - (k * L : ℝ) / m) * Hs aTL ((k * L : ℝ) - t + (k * L : ℝ) / m) ≤
      LayerI.H1 t * LayerI.H1 ((k * L : ℝ) - t) + (1 + 53 / 100 * (k : ℝ) * L) / 1000000000

/-- the summand over `j` of the line mode `k` (exported definition) -/
noncomputable def l11_G (m L N r u k : ℕ) (j : ℤ) : ℝ :=
  if k = 0 ∧ j = 0 then 0 else
    Hs aTL (((j * ((r / Nat.gcd k r : ℕ) : ℤ) + ((k * u % r / Nat.gcd k r : ℕ) : ℤ) : ℤ) : ℝ) /
        ((r / Nat.gcd k r : ℕ) : ℝ) - (k * L : ℝ) / m) *
      Hs aTL ((k * L : ℝ) - (((j * ((r / Nat.gcd k r : ℕ) : ℤ) + ((k * u % r / Nat.gcd k r : ℕ) : ℤ) : ℤ) : ℝ) /
        ((r / Nat.gcd k r : ℕ) : ℝ)) + (k * L : ℝ) / m) *
      (LayerI.C62.qR L N r (j * ((r / Nat.gcd k r : ℕ) : ℤ) + ((k * u % r / Nat.gcd k r : ℕ) : ℤ)).natAbs
          (r / Nat.gcd k r) / √((r / Nat.gcd k r : ℕ) : ℝ))

theorem l11_aTL_pos : 0 < aTL := by unfold aTL; norm_num

theorem l11_G_nonneg (m L N r u k : ℕ) (j : ℤ) : 0 ≤ l11_G m L N r u k j := by
  unfold l11_G
  split_ifs
  · exact le_rfl
  · have h1 := nm_Hs_nonneg l11_aTL_pos.le
    have hq := (l11_qR_bounds L N r ((j * ((r / Nat.gcd k r : ℕ) : ℤ) + ((k * u % r / Nat.gcd k r : ℕ) : ℤ)).natAbs)
      (r / Nat.gcd k r)).1
    apply mul_nonneg (mul_nonneg (h1 _) (h1 _)) (div_nonneg hq (Real.sqrt_nonneg _))

/-- `|j| ≤ R₀`: `G ≤ inner62` at `i = j + R₀` (C5) -/
theorem l11_G_le_inner (hC5 : l11_C5Type) {m : ℕ} (hm : 1000000000 ≤ m) (L N r u k i : ℕ) :
    l11_G m L N r u k ((i : ℤ) - LayerI.C62.Rr L) ≤ LayerI.C62.inner62 L N r u k i := by
  unfold l11_G LayerI.C62.inner62 LayerI.C62.Pz
  by_cases h : k = 0 ∧ i = LayerI.C62.Rr L
  · have h' : k = 0 ∧ (i : ℤ) - LayerI.C62.Rr L = 0 := ⟨h.1, by rw [h.2]; ring⟩
    simp only [if_pos h', if_pos h, le_refl]
  · have h' : ¬ (k = 0 ∧ (i : ℤ) - LayerI.C62.Rr L = 0) := by
      rintro ⟨h1, h2⟩; exact h ⟨h1, by omega⟩
    rw [if_neg h', if_neg h]
    set t : ℝ := (((((i : ℤ) - LayerI.C62.Rr L) * ((r / Nat.gcd k r : ℕ) : ℤ) +
      ((k * u % r / Nat.gcd k r : ℕ) : ℤ) : ℤ) : ℝ) / ((r / Nat.gcd k r : ℕ) : ℝ)) with ht
    have hq := (l11_qR_bounds L N r ((((i : ℤ) - LayerI.C62.Rr L) * ((r / Nat.gcd k r : ℕ) : ℤ) +
      ((k * u % r / Nat.gcd k r : ℕ) : ℤ)).natAbs) (r / Nat.gcd k r)).1
    have hC := hC5 (k := k) (L := L) hm t
    have hM : ((LayerI.C62.M : ℕ) : ℝ) = 1000000000 := by unfold LayerI.C62.M; norm_num
    rw [hM]
    exact mul_le_mul_of_nonneg_right hC (div_nonneg hq (Real.sqrt_nonneg _))

/-- `|j| > 32L + 1`: `G ≤ 1/(π⁴a²(|j| − 32L − 1)⁴)` -/
theorem l11_G_tail {m : ℕ} (hm : 1000000000 ≤ m) (L N r u k : ℕ) (hk : k ≤ 32) (hL2 : L ≤ 2) (hr : 1 ≤ r)
    (j : ℤ) (hj : ((32 * L + 1 : ℕ) : ℝ) < (|j| : ℝ)) :
    l11_G m L N r u k j ≤ 1 / (π ^ 4 * aTL ^ 2) * (1 / ((|j| : ℝ) - ((32 * L + 1 : ℕ) : ℝ)) ^ 4) := by
  have ha := l11_aTL_pos
  set c : ℝ := ((32 * L + 1 : ℕ) : ℝ) with hc
  set y : ℝ := (|j| : ℝ) - c with hy
  have hy0 : 0 < y := by rw [hy]; linarith
  have hR : 0 ≤ 1 / (π ^ 4 * aTL ^ 2) * (1 / y ^ 4) := by positivity
  unfold l11_G
  split_ifs with h0
  · exact hR
  set e := Nat.gcd k r with he
  set d := r / e with hd
  set v₀ := k * u % r / e with hv
  have hepos : 0 < e := Nat.gcd_pos_of_pos_right k (by omega)
  have hd1 : 1 ≤ d := Nat.div_pos (Nat.gcd_le_right _ (by omega)) hepos
  have hvd : v₀ < d := by
    have h1 : e ∣ k * u % r := (Nat.dvd_mod_iff (Nat.gcd_dvd_right k r)).mpr ((Nat.gcd_dvd_left k r).mul_right u)
    have h2 : k * u % r < r := Nat.mod_lt _ (by omega)
    exact Nat.div_lt_div_of_lt_of_dvd (Nat.gcd_dvd_right k r) h2
  have hdR : (1 : ℝ) ≤ d := by exact_mod_cast hd1
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  set w : ℝ := (v₀ : ℝ) / d - (k * L : ℝ) / m with hw
  have hw1 : |w| < 1 := by
    have h1 : 0 ≤ (v₀ : ℝ) / d := by positivity
    have h2 : (v₀ : ℝ) / d < 1 := by
      rw [div_lt_one (by linarith)]; exact_mod_cast hvd
    have h3 : 0 ≤ (k * L : ℝ) / m := by positivity
    have h4 : (k * L : ℝ) / m < 1 := by
      have hkL : (k * L : ℝ) ≤ 64 := by
        have : k * L ≤ 64 := by nlinarith
        exact_mod_cast this
      rw [div_lt_one (by linarith)]; linarith
    rw [abs_lt]; constructor <;> linarith
  have e1 : (((j * (d : ℤ) + (v₀ : ℤ) : ℤ) : ℝ) / (d : ℝ)) - (k * L : ℝ) / m = (j : ℝ) + w := by
    rw [hw]; push_cast; field_simp; ring
  have e2 : (k * L : ℝ) - (((j * (d : ℤ) + (v₀ : ℤ) : ℤ) : ℝ) / (d : ℝ)) + (k * L : ℝ) / m =
      (k * L : ℝ) - ((j : ℝ) + w) := by
    rw [hw]; push_cast; field_simp; ring
  rw [e1, e2]
  have b1 : y ≤ |(j : ℝ) + w| := by
    have h := abs_sub_abs_le_abs_sub (j : ℝ) (-w)
    rw [sub_neg_eq_add, abs_neg] at h
    have hc1 : (1 : ℝ) ≤ c := by rw [hc]; push_cast; linarith [(Nat.cast_nonneg L : (0 : ℝ) ≤ L)]
    linarith
  have b2 : y ≤ |(k * L : ℝ) - ((j : ℝ) + w)| := by
    have h := abs_sub_abs_le_abs_sub ((j : ℝ) + w) (k * L : ℝ)
    rw [abs_sub_comm] at h
    have h' := abs_sub_abs_le_abs_sub (j : ℝ) (-w)
    rw [sub_neg_eq_add, abs_neg] at h'
    have hkL : |(k * L : ℝ)| ≤ 32 * L := by
      rw [abs_of_nonneg (by positivity)]
      have : (k : ℝ) ≤ 32 := by exact_mod_cast hk
      nlinarith [(Nat.cast_nonneg L : (0 : ℝ) ≤ L)]
    have hcE : c = 32 * (L : ℝ) + 1 := by rw [hc]; push_cast; ring
    linarith
  have hq := l11_qR_bounds L N r ((j * (d : ℤ) + (v₀ : ℤ)).natAbs) d
  have hsd : 1 ≤ √(d : ℝ) := by rw [Real.one_le_sqrt]; exact hdR
  have hqd : LayerI.C62.qR L N r ((j * (d : ℤ) + (v₀ : ℤ)).natAbs) d / √(d : ℝ) ≤ 1 := by
    rw [div_le_one (by linarith)]; linarith [hq.2]
  have hH1 := l11_Hs_le_of ha hy0 b1
  have hH2 := l11_Hs_le_of ha hy0 b2
  have hn1 := nm_Hs_nonneg ha.le ((j : ℝ) + w)
  have hn2 := nm_Hs_nonneg ha.le ((k * L : ℝ) - ((j : ℝ) + w))
  have hqn : 0 ≤ LayerI.C62.qR L N r ((j * (d : ℤ) + (v₀ : ℤ)).natAbs) d / √(d : ℝ) :=
    div_nonneg hq.1 (Real.sqrt_nonneg _)
  calc Hs aTL ((j : ℝ) + w) * Hs aTL ((k * L : ℝ) - ((j : ℝ) + w)) *
        (LayerI.C62.qR L N r ((j * (d : ℤ) + (v₀ : ℤ)).natAbs) d / √(d : ℝ))
      ≤ Hs aTL ((j : ℝ) + w) * Hs aTL ((k * L : ℝ) - ((j : ℝ) + w)) * 1 :=
        mul_le_mul_of_nonneg_left hqd (mul_nonneg hn1 hn2)
    _ ≤ (1 / (π ^ 2 * aTL * y ^ 2)) * (1 / (π ^ 2 * aTL * y ^ 2)) := by
        rw [mul_one]; exact mul_le_mul hH1 hH2 hn2 (by positivity)
    _ = 1 / (π ^ 4 * aTL ^ 2) * (1 / y ^ 4) := by field_simp

end F12S.R9
