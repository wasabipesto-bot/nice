import R9A1Master
import R9C1Fej
import R9C2Alg

/-!
# Round 9, leg L11, part 1: one line mode of TL §3 (`R9C6Phase1`)

`l11_charge`: for a long-test unit `x` outside TL §4's families, the line `(L, n)` with `L ≤ 2`, `|n| ≤ 9`, a
denominator `d ∣ m` and `P` coprime to `d`, the centred Fejér mean of the alias phase with quadratic coefficient
`PX/d` and linear coefficient `(PX/d)(k₀ + 1/m)` is at most `qR L N r |P| d / √d + √d/T` (TL (8)–(10), "Zero in
(9)", `qR` of layer I). Ingredients: Lemma C (`Lumen.Fejer.lemmaC`), C1 `fej_alias`, C2 `elim9`, C3 `zero9`,
C4 `recover`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- Lemma C for `fejQ` with the linear coefficient `γ(k₀ + 1/m)` -/
theorem l11_lemmaC {T d : ℕ} (hT : 1 ≤ T) (hd : 1 ≤ d) {A : ℤ} (hA : Int.gcd A d = 1) (m : ℕ) (k₀ : ℤ) :
    fejQ T ((A : ℝ) / d) ((A : ℝ) / d * ((k₀ : ℝ) + 1 / (m : ℝ))) ≤ 1 / √(d : ℝ) + √(d : ℝ) / T := by
  rw [l1_fejQ_eq, ← nm_tent_Fq (m := m) hT]
  have e : (fun v : ℤ => WeylTop.ee ((A : ℝ) / d * ((v : ℝ) * ((v : ℝ) - 1) / 2) +
      (A : ℝ) / d * ((k₀ : ℝ) + 1 / (m : ℝ)) * v)) =
      fun v => WeylTop.ee (Lumen.Fejer.phase ((A : ℝ) / d) ((A : ℝ) / d * ((k₀ : ℝ) + 1 / (m : ℝ))) 0 v) := by
    funext v; simp only [Lumen.Fejer.phase, add_zero]
  rw [e]
  have hco : IsCoprime A (d : ℤ) := Int.isCoprime_iff_gcd_eq_one.mpr hA
  exact (Lumen.Fejer.lemmaC d T hd hT A hco _ _ _ ⟨0, by simp⟩ 0).trans (Lumen.Fejer.rho_le T d hT hd)

/-- `T = Tw m ≥ 1` and `m·T₀ ≤ M·T` (so `m/T ≤ M/T₀`) -/
theorem l11_T_bounds {m : ℕ} (hm : 1000000000 ≤ m) :
    1 ≤ Tw m ∧ (m : ℝ) * LayerI.C62.T0 ≤ (LayerI.C62.M : ℝ) * (Tw m) := by
  have h1 : m ≤ 20 * Tw m + 60 := by unfold Tw; omega
  have h2 : 1 ≤ Tw m := by unfold Tw; omega
  refine ⟨h2, ?_⟩
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have h1R : (m : ℝ) ≤ 20 * (Tw m : ℝ) + 60 := by exact_mod_cast h1
  unfold LayerI.C62.T0 LayerI.C62.M
  push_cast
  nlinarith

/-- `m ∣ r(i, j)·(i + jR)` -/
theorem l11_rN_dvd (m : ℕ) (R i j : ℤ) : (m : ℤ) ∣ (rN m R i j : ℤ) * (i + j * R) := by
  unfold rN
  set g := Int.gcd (m : ℤ) (i + j * R) with hg
  have hgm : g ∣ m := by
    have := Int.gcd_dvd_left (m : ℤ) (i + j * R)
    exact_mod_cast this
  obtain ⟨b, hb⟩ := Int.gcd_dvd_right (m : ℤ) (i + j * R)
  rcases Nat.eq_zero_or_pos g with hg0 | hgp
  · have h0 := Int.gcd_eq_zero_iff.mp hg0
    have hm0 : m = 0 := by exact_mod_cast h0.1
    subst hm0; simp
  · obtain ⟨m', hm'⟩ := hgm
    have hdiv : m / g = m' := by rw [hm']; exact Nat.mul_div_cancel_left m' hgp
    rw [← hg] at hb
    rw [hdiv, hb]
    refine ⟨b, ?_⟩
    have : (m : ℤ) = (g : ℤ) * m' := by exact_mod_cast hm'
    rw [this]; ring

/-- `r(i, j) ≥ 1` for `m ≥ 1` -/
theorem l11_rN_pos {m : ℕ} (hm : 0 < m) (R i j : ℤ) : 1 ≤ rN m R i j := by
  unfold rN
  have hd : Int.gcd (m : ℤ) (i + j * R) ≤ m := by
    have := Int.gcd_dvd_left (m : ℤ) (i + j * R)
    have h' : Int.gcd (m : ℤ) (i + j * R) ∣ m := by exact_mod_cast this
    exact Nat.le_of_dvd hm h'
  have hd0 : 0 < Int.gcd (m : ℤ) (i + j * R) := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hm.ne')
  exact Nat.div_pos hd hd0

/-- `m ∣ H(x − Z)` gives `HZ m x Z ≤ H` -/
theorem l11_HZ_le {m x H : ℕ} (hm : 0 < m) {Z : ℤ} (hH : 0 < H) (hdiv : (m : ℤ) ∣ (H : ℤ) * ((x : ℤ) - Z)) :
    HZ m x Z ≤ H := by
  unfold HZ
  set g := Int.gcd (m : ℤ) ((x : ℤ) - Z) with hg
  have hgpos : 0 < g := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hm.ne')
  have hgm : g ∣ m := by
    have := Int.gcd_dvd_left (m : ℤ) ((x : ℤ) - Z)
    exact_mod_cast this
  obtain ⟨m', hm'⟩ := hgm
  obtain ⟨z', hz'⟩ := Int.gcd_dvd_right (m : ℤ) ((x : ℤ) - Z)
  have hc := Int.gcd_div_gcd_div_gcd (i := (m : ℤ)) (j := (x : ℤ) - Z) hgpos
  have hmz : (m : ℤ) = (g : ℤ) * m' := by exact_mod_cast hm'
  have hgz : ((g : ℕ) : ℤ) ≠ 0 := by exact_mod_cast hgpos.ne'
  have e1 : (m : ℤ) / (g : ℤ) = m' := by rw [hmz]; exact Int.mul_ediv_cancel_left _ hgz
  have e2 : ((x : ℤ) - Z) / (g : ℤ) = z' := by rw [hz']; exact Int.mul_ediv_cancel_left _ hgz
  rw [← hg, e1, e2] at hc
  have hdiv' : (m' : ℤ) ∣ (H : ℤ) * z' := by
    rw [hmz, hz'] at hdiv
    have : (g : ℤ) * m' ∣ (g : ℤ) * ((H : ℤ) * z') := by
      convert hdiv using 1; ring
    exact (mul_dvd_mul_iff_left hgz).mp this
  have hcop : IsCoprime (m' : ℤ) z' := Int.isCoprime_iff_gcd_eq_one.mpr hc
  have h3 : (m' : ℤ) ∣ (H : ℤ) := hcop.dvd_of_dvd_mul_right hdiv'
  have h4 : m' ∣ H := by exact_mod_cast h3
  have hdv : m / g = m' := by rw [hm']; exact Nat.mul_div_cancel_left m' hgpos
  rw [hdv]
  exact Nat.le_of_dvd hH h4

/-- the zero of (9) under `¬ Small4` forces the full-cost exception `excB` (TL "Zero in (9)", `recover`, §4) -/
theorem l11_zero_excluded {m x : ℕ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) (hS : ¬ Small4 m x)
    {r : ℕ} (hr1 : 1 ≤ r) {L : ℕ} {n t y : ℤ} (hL1 : 1 ≤ L) (hL2 : L ≤ 2) (hn : n ≠ 0) (hcop : Int.gcd L n = 1)
    (hN9 : n.natAbs ≤ 9) (hy : y ≠ 0) (hdiv : (m : ℤ) ∣ r * ((L : ℤ) * (x : ℤ) ^ 2 + n))
    (ht : t ≡ y * (x : ℤ) ^ 3 [ZMOD (m : ℤ)]) (h0 : (L : ℤ) ^ 3 * t ^ 2 + n ^ 3 * y ^ 2 = 0) :
    LayerI.C62.excB L n.natAbs (Nat.lcm r y.natAbs) = true := by
  obtain ⟨hL, c, hc1, hnc, htc⟩ := zero9 hL1 hL2 hn hcop hy h0
  subst hL
  have hm0 : 0 < m := by omega
  have hN : n.natAbs = c ^ 2 := by rw [hnc]; simp [Int.natAbs_neg, Int.natAbs_pow]
  have hc3 : c ≤ 3 := by
    rw [hN] at hN9; nlinarith
  have hxco : IsCoprime (x : ℤ) (m : ℤ) := Nat.isCoprime_iff_coprime.mpr hco
  have hH0 : 0 < Nat.lcm r y.natAbs := Nat.lcm_pos hr1 (Int.natAbs_pos.mpr hy)
  -- the digit `Z` with `t = Z³y` and `n = −Z²`
  obtain ⟨Z, hZc, hZt⟩ : ∃ Z : ℤ, (Z = c ∨ Z = -(c : ℤ)) ∧ t = Z ^ 3 * y := by
    rcases htc with h | h
    · exact ⟨c, Or.inl rfl, by rw [h]⟩
    · exact ⟨-(c : ℤ), Or.inr rfl, by rw [h]; ring⟩
  have hZ2 : Z ^ 2 = (c : ℤ) ^ 2 := by rcases hZc with h | h <;> rw [h]; ring
  have h1 : (m : ℤ) ∣ r * ((x : ℤ) ^ 2 - Z ^ 2) := by
    convert hdiv using 1; rw [hZ2, hnc]; push_cast; ring
  have h2 : (m : ℤ) ∣ y * ((x : ℤ) ^ 3 - Z ^ 3) := by
    have := (Int.modEq_iff_dvd.mp ht)
    convert this using 1; rw [hZt]; ring
  have hrec := recover hxco h1 h2
  have hHZ := l11_HZ_le hm0 hH0 hrec
  by_contra hex
  apply hS
  interval_cases c
  · -- c = 1: H ≤ 24
    have hle : Nat.lcm r y.natAbs ≤ 24 := by
      by_contra h; apply hex; rw [hN]; simp [LayerI.C62.excB]; omega
    left
    refine ⟨Z, ?_, hHZ.trans hle⟩
    rcases hZc with h | h <;> simp [h]
  · -- c = 2: H ≤ 8
    have hle : Nat.lcm r y.natAbs ≤ 8 := by
      by_contra h; apply hex; rw [hN]; simp [LayerI.C62.excB]; omega
    right
    refine ⟨Z, ?_, hHZ.trans hle⟩
    rcases hZc with h | h <;> simp [h]
  · -- c = 3: N = 9 is always an exception
    exfalso; apply hex; rw [hN]; simp [LayerI.C62.excB]

end F12S.R9
