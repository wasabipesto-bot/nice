import R10X3Gauss
import R10X1Cert
import R10X2Median

/-!
# Round 10, leg L12: O1 `odd_class` (FB §2) (`R10O1Class`)

Text: `contrib/lumen/four-bridge/PROOF.md` §2 on `contrib/lumen/cofactor-four/PROOF.md` §§1, 3. An odd digit `x`
of base `b = 4P + 1` with an end `≥ Eodd P` has a window (`Lumen.Address.low/high`), so `P ∤ x` (the square period,
`Window.g_bound`). With `T = ⌊(E − 5)/2⌋` (`3P ≤ 20T + 1560`, `20T ≤ 3P`), X2's median weights and X1's certificate
give `1/2 ≤ Σ_{0<|h|<2m} W(h/b)|U(h)||V(h)| + 8/b³`.
- At `P ∤ h`: `|U(h)| ≤ √m/T` (X3 with `r ≥ P > T`), cost `≤ (√m/T)(2b/T)`; with `b/T < 26.7` and `√m ≥ 4000`,
  `2b√m/T² + 8/b³ < .357` (the text's chain `2b√m/T² ≤ 2·26.7²/4000`).
- At `h = ±jP`, `1 ≤ j ≤ 7`: `Σ_j 2W(jP/b) < 3.51` (`o1_Fsum`: the sines cancel in pairs `j, 8 − j` up to `2π/b`).
- So some `|U(jP)| ≥ 1/25` (`.357 + 3.51/25 < .5`), and X3 (ii) with `r ∈ {1, 2, 4}`, `e₀ = 1` gives
  `θ = |τ|/m`, `τ` odd, `τ² ≤ 26.7²·200/3.14² < 121²` (`o1_tau`): case II at `j = 4`, case I otherwise
  (`gcd(q, A)` divided out, `o1_reduce`).

X1 (`cert1`) and X2 (`median_mass`) enter as hypotheses of their frozen types (`o1_X1`, `o1_X2`), rule 6:
`odd_class_of`; `odd_class` (as frozen) discharges them with `cert1` (L2, DONE) and `median_mass` (L3, DONE).
X3 (`lemma8`) is imported (leg L4, DONE).
-/

namespace F12S.R10

open Real Finset F12S WeylTop

/-! ## The frozen types of X1 and X2 -/

/-- the type of X1 `cert1`, verbatim -/
def o1_X1 : Prop :=
  ∀ {m x E : ℕ} {ε A lo hi : ℤ}, 2 ≤ m → Lumen.Address.Window m x E ε A lo hi → ∀ {T : ℕ}, 1 ≤ T →
    ∀ {k₀ : ℤ}, lo ≤ k₀ - T + 1 → k₀ + T - 1 ≤ hi →
    ∀ (S : Finset ℤ), (∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5) → ∀ (v : ℤ → ℝ), (∀ a, 0 ≤ v a) →
    ∑ a ∈ S, v a ≤ 1 →
    (∑ a ∈ S, v a) / 2 ≤
      (∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖) + 8 / ((m : ℝ) + 1) ^ 3

/-- the type of X2 `median_mass`, verbatim -/
def o1_X2 : Prop :=
  ∀ {m x E : ℕ} {ε A lo hi : ℤ}, 2 ≤ m → 1 ≤ x → x < m → (ε = 1 ∨ ε = -1) →
    Lumen.Address.Window m x E ε A lo hi → ∀ {T : ℕ}, 1 ≤ T → ∀ {a₀ : ℤ},
    A ≤ a₀ - T + 1 → a₀ + T - 1 ≤ A + E - 5 →
    ∃ (S : Finset ℤ) (v : ℤ → ℝ), (∀ a ∈ S, a₀ - T + 1 ≤ a ∧ a ≤ a₀ + T - 1) ∧ (∀ a, 0 ≤ v a) ∧
      ∑ a ∈ S, v a = 1 ∧
      ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v h‖ ≤ 2 * ((m : ℝ) + 1) / T

/-! ## `F`, `U`, `V` -/

lemma o1_F_nonneg (t : ℝ) : 0 ≤ Fmin t := by
  unfold Fmin
  split_ifs with h
  · have hpi := Real.pi_pos
    have h1 : Real.sin (π * |t|) = - Real.sin (π * (2 - |t|)) := by
      rw [← Real.sin_two_pi_sub]; congr 1; ring
    have h2 := Real.sin_le (by nlinarith : 0 ≤ π * (2 - |t|))
    have hs : -(2 - |t|) * π ≤ Real.sin (π * |t|) := by
      rw [h1]; linarith [show -(2 - |t|) * π = -(π * (2 - |t|)) by ring]
    have : -(2 - |t|) ≤ Real.sin (π * |t|) / π := by
      rw [le_div_iff₀ hpi]; exact hs
    linarith
  · exact le_refl 0

lemma o1_F_zero {t : ℝ} (ht : 2 < |t|) : Fmin t = 0 := by
  unfold Fmin
  rw [if_neg (by linarith)]

lemma o1_F_even (t : ℝ) : Fmin (-t) = Fmin t := by
  unfold Fmin
  rw [abs_neg]

lemma o1_F_pos {t : ℝ} (h0 : 0 ≤ t) (h2 : t ≤ 2) : Fmin t = (2 - t + Real.sin (π * t) / π) / 4 := by
  unfold Fmin
  rw [abs_of_nonneg h0, if_pos h2]

lemma o1_U_neg (m x T : ℕ) (k₀ h : ℤ) : Ucube m x T k₀ (-h) = starRingEnd ℂ (Ucube m x T k₀ h) := by
  unfold Ucube
  rw [map_sum]
  refine sum_congr rfl (fun κ _ => ?_)
  rw [map_mul, Complex.conj_ofReal, x3_eX, x3_eX]
  congr 1
  have := ee_mul_conj 0 (((h : ℤ) : ℝ) * (Lumen.Address.phase m x (k₀ + κ) / m))
  rw [F12.ee_zero, one_mul] at this
  rw [this]
  congr 1
  push_cast
  ring

lemma o1_U_norm_neg (m x T : ℕ) (k₀ h : ℤ) : ‖Ucube m x T k₀ (-h)‖ = ‖Ucube m x T k₀ h‖ := by
  rw [o1_U_neg, Complex.norm_conj]

lemma o1_V_le (m x : ℕ) (ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a) (h : ℤ) :
    ‖Vsq m x ε S v h‖ ≤ ∑ a ∈ S, v a := by
  unfold Vsq
  refine (norm_sum_le _ _).trans (le_of_eq ?_)
  refine sum_congr rfl (fun a _ => ?_)
  rw [norm_mul, x3_eX, norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hv a)]

/-! ## The frequencies `P ∤ h` -/

lemma o1_r_bounds {P x n : ℕ} (hP : P.Prime) (hx : ¬ P ∣ x) (hn : ¬ P ∣ n) :
    P ≤ 4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) ∧
    4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) ≤ 4 * P := by
  have hP0 := hP.pos
  have hg0 : 0 < Nat.gcd (4 * P) n := Nat.gcd_pos_of_pos_left _ (by omega)
  have hℓg : 4 * P / Nat.gcd (4 * P) n * Nat.gcd (4 * P) n = 4 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hPg : ¬ P ∣ Nat.gcd (4 * P) n := fun h => hn (h.trans (Nat.gcd_dvd_right _ _))
  have hPℓ : P ∣ 4 * P / Nat.gcd (4 * P) n := by
    have : P ∣ 4 * P / Nat.gcd (4 * P) n * Nat.gcd (4 * P) n := by rw [hℓg]; exact dvd_mul_left P 4
    rcases (Nat.Prime.dvd_mul hP).mp this with h | h
    · exact h
    · exact absurd h hPg
  have hℓ0 : 0 < 4 * P / Nat.gcd (4 * P) n := by
    rcases Nat.eq_zero_or_pos (4 * P / Nat.gcd (4 * P) n) with h | h
    · rw [h, zero_mul] at hℓg; omega
    · exact h
  have he0 : 0 < Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) := Nat.gcd_pos_of_pos_left _ hℓ0
  have hre : 4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) *
      Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) = 4 * P / Nat.gcd (4 * P) n :=
    Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hPe : ¬ P ∣ Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) :=
    fun h => hx (hP.dvd_of_dvd_pow (h.trans (Nat.gcd_dvd_right _ _)))
  have hPr : P ∣ 4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) := by
    have : P ∣ 4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) *
        Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) := by rw [hre]; exact hPℓ
    rcases (Nat.Prime.dvd_mul hP).mp this with h | h
    · exact h
    · exact absurd h hPe
  have hr0 : 0 < 4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) :=
    Nat.div_pos (Nat.le_of_dvd hℓ0 (Nat.gcd_dvd_left _ _)) he0
  exact ⟨Nat.le_of_dvd hr0 hPr, (Nat.div_le_self _ _).trans (Nat.div_le_self _ _)⟩

/-- `|U(h)| ≤ √m/T` at `P ∤ h` (X3 (i) with `r ≥ P ≥ T`) -/
lemma o1_U_le {P x T : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hx : ¬ P ∣ x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ h : ℤ) (h0 : h ≠ 0) (hlo : -2 * ((4 * P : ℕ) : ℤ) < h) (hhi : h < 2 * ((4 * P : ℕ) : ℤ))
    (hPh : ¬ (P : ℤ) ∣ h) :
    ‖Ucube (4 * P) x T k₀ h‖ ≤ √((4 * P : ℕ) : ℝ) / T := by
  have key : ∀ n : ℕ, 1 ≤ n → n ≤ 2 * (4 * P) - 1 → ¬ P ∣ n →
      ‖Ucube (4 * P) x T k₀ n‖ ≤ √((4 * P : ℕ) : ℝ) / T := by
    intro n hn1 hn2 hPn
    obtain ⟨-, L2, -, -⟩ := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT k₀ hn1 hn2
    obtain ⟨hr1, hr2⟩ := o1_r_bounds (n := n) hP hx hPn
    refine (L2 (hTP.trans hr1)).trans ?_
    have hr2' : ((4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) : ℕ) : ℝ) ≤
        ((4 * P : ℕ) : ℝ) := by exact_mod_cast hr2
    gcongr
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg h
  · exact key n (by omega) (by push_cast at hhi; omega) (fun hd => hPh (Int.natCast_dvd_natCast.mpr hd))
  · rw [o1_U_norm_neg]
    exact key n (by omega) (by push_cast at hlo; omega)
      (fun hd => hPh (Int.dvd_neg.mpr (Int.natCast_dvd_natCast.mpr hd)))

/-- the cost at `P ∤ h` is at most `(√m/T)·(2b/T)` -/
lemma o1_part1 {P x T : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hx : ¬ P ∣ x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) {C : ℝ}
    (hmass : ∑' h : ℤ, Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v h‖ ≤ C)
    (H : Finset ℤ) (hH : ∀ h ∈ H, h ≠ 0 ∧ -2 * ((4 * P : ℕ) : ℤ) < h ∧ h < 2 * ((4 * P : ℕ) : ℤ)) :
    ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h),
        Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
      ≤ √((4 * P : ℕ) : ℝ) / T * C := by
  have hsum : Summable (fun h : ℤ => Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v h‖) := by
    apply summable_of_ne_finset_zero
      (s := Finset.Icc (-(2 * ((4 * P : ℕ) : ℤ) + 2)) (2 * ((4 * P : ℕ) : ℤ) + 2))
    intro h hh
    have hz : 2 * ((4 * P : ℕ) : ℤ) + 2 < |h| := by
      rw [Finset.mem_Icc, not_and_or, not_le, not_le] at hh
      rw [lt_abs]
      rcases hh with h1 | h1
      · right; linarith
      · left; exact h1
    have hzR : 2 * ((4 * P : ℕ) : ℝ) + 2 < |(h : ℝ)| := by exact_mod_cast hz
    have hb : (0 : ℝ) < ((4 * P : ℕ) : ℝ) + 1 := by positivity
    rw [o1_F_zero, zero_mul]
    rw [abs_div, abs_of_pos hb, lt_div_iff₀ hb]
    linarith
  have hT0 : (0 : ℝ) ≤ √((4 * P : ℕ) : ℝ) / T := by positivity
  calc _ ≤ ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h), √((4 * P : ℕ) : ℝ) / T *
          (Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v h‖) := by
        apply sum_le_sum
        intro h hh
        rw [mem_filter] at hh
        obtain ⟨h0, hlo, hhi⟩ := hH h hh.1
        have hU := o1_U_le hP hP4 hx1 hx hT hTP k₀ h h0 hlo hhi hh.2
        have hF := o1_F_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
        have hVn := norm_nonneg (Vsq (4 * P) x ε S v h)
        calc Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
            = ‖Ucube (4 * P) x T k₀ h‖ * (Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v h‖) := by
              ring
          _ ≤ _ := mul_le_mul_of_nonneg_right hU (mul_nonneg hF hVn)
    _ = √((4 * P : ℕ) : ℝ) / T * ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h),
          Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v h‖ := by rw [mul_sum]
    _ ≤ √((4 * P : ℕ) : ℝ) / T * ∑' h : ℤ, Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v h‖ := by
        apply mul_le_mul_of_nonneg_left _ hT0
        exact hsum.sum_le_tsum _ (fun i _ => mul_nonneg (o1_F_nonneg _) (norm_nonneg _))
    _ ≤ √((4 * P : ℕ) : ℝ) / T * C := mul_le_mul_of_nonneg_left hmass hT0

/-! ## The frequencies `h = ±jP`: `Σ_{j=1}^{7} 2W(jP/b) ≤ 3.5 + 7/b` -/

lemma o1_pair (c j k : ℝ) (hjk : j + k = 8) (hc : 8 * c ≤ 2) :
    Real.sin (π * (j * c)) / π + Real.sin (π * (k * c)) / π ≤ 2 - 8 * c := by
  have hpi := Real.pi_pos
  have e : Real.sin (π * (k * c)) = - Real.sin (π * (j * c) + π * (2 - 8 * c)) := by
    rw [← Real.sin_two_pi_sub]
    congr 1
    have : k = 8 - j := by linarith
    rw [this]; ring
  have h := Real.abs_sin_sub_sin_le (π * (j * c)) (π * (j * c) + π * (2 - 8 * c))
  rw [show π * (j * c) - (π * (j * c) + π * (2 - 8 * c)) = -(π * (2 - 8 * c)) by ring, abs_neg,
    abs_of_nonneg (show (0 : ℝ) ≤ π * (2 - 8 * c) by nlinarith)] at h
  rw [← add_div, div_le_iff₀ hpi, e]
  have := (abs_le.mp h).2
  linarith [show (2 - 8 * c) * π = π * (2 - 8 * c) by ring]

lemma o1_four (c : ℝ) (hc : 4 * c ≤ 1) : Real.sin (π * (4 * c)) / π ≤ 1 - 4 * c := by
  have hpi := Real.pi_pos
  have e : Real.sin (π * (4 * c)) = Real.sin (π * (1 - 4 * c)) := by
    rw [← Real.sin_pi_sub]; congr 1; ring
  have h := Real.sin_le (by nlinarith : 0 ≤ π * (1 - 4 * c))
  rw [div_le_iff₀ hpi, e]
  linarith [show (1 - 4 * c) * π = π * (1 - 4 * c) by ring]

/-- the fourteen frequencies `±jP` -/
def o1_J : Finset ℤ := {-7, -6, -5, -4, -3, -2, -1, 1, 2, 3, 4, 5, 6, 7}

lemma o1_Fk {c : ℝ} (hc0 : 0 ≤ c) (hc : 4 * c ≤ 1) (k : ℝ) (hk0 : 0 ≤ k) (hk : k ≤ 7) :
    Fmin (k * c) = (2 - k * c + Real.sin (π * (k * c)) / π) / 4 :=
  o1_F_pos (mul_nonneg hk0 hc0) (by nlinarith)

lemma o1_Fsum_c {c : ℝ} (hc0 : 0 ≤ c) (hc : 4 * c ≤ 1) :
    ∑ j ∈ o1_J, Fmin ((j : ℝ) * c) ≤ 7 / 2 + 7 * (1 - 4 * c) := by
  simp only [o1_J]
  rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_singleton]
  simp only [Int.cast_neg, Int.cast_ofNat, Int.cast_one, neg_mul, o1_F_even]
  rw [o1_Fk hc0 hc 1 (by norm_num) (by norm_num), o1_Fk hc0 hc 2 (by norm_num) (by norm_num),
    o1_Fk hc0 hc 3 (by norm_num) (by norm_num), o1_Fk hc0 hc 4 (by norm_num) (by norm_num),
    o1_Fk hc0 hc 5 (by norm_num) (by norm_num), o1_Fk hc0 hc 6 (by norm_num) (by norm_num),
    o1_Fk hc0 hc 7 (by norm_num) (by norm_num)]
  have h17 := o1_pair c 1 7 (by norm_num) (by linarith)
  have h26 := o1_pair c 2 6 (by norm_num) (by linarith)
  have h35 := o1_pair c 3 5 (by norm_num) (by linarith)
  have h4 := o1_four c hc
  linarith

/-- the text's `Σ_{1≤j≤7} 2W(jP/b) < 3.51` -/
lemma o1_Fsum {P : ℕ} (hP4 : 4000000 ≤ P) :
    ∑ j ∈ o1_J, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) ≤ 351 / 100 := by
  have hb : (0 : ℝ) < ((4 * P : ℕ) : ℝ) + 1 := by positivity
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have e : ∀ j : ℤ, ((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1) =
      (j : ℝ) * ((P : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) := by
    intro j; push_cast; ring
  simp_rw [e]
  have hc0 : 0 ≤ (P : ℝ) / (((4 * P : ℕ) : ℝ) + 1) := by positivity
  have hc1 : 4 * ((P : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) ≤ 1 := by
    rw [← mul_div_assoc, div_le_one hb]; push_cast; linarith
  have hδ : 1 - 4 * ((P : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) ≤ 1 / 1000 := by
    have : 1 - 4 * ((P : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) = 1 / (((4 * P : ℕ) : ℝ) + 1) := by
      field_simp; push_cast; ring
    rw [this, div_le_div_iff₀ hb (by norm_num)]
    push_cast; linarith
  have := o1_Fsum_c hc0 hc1
  linarith

/-- the cost at `h = ±jP` is at most `3.51/25` when every `|U(jP)| < 1/25` -/
lemma o1_part2 {P x T : ℕ} (hP4 : 4000000 ≤ P) (k₀ ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a)
    (hV1 : ∑ a ∈ S, v a = 1)
    (hsmall : ∀ j : ℕ, 1 ≤ j → j ≤ 7 → ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ < 1 / 25)
    (H : Finset ℤ) (hH : ∀ h ∈ H, h ≠ 0 ∧ -2 * ((4 * P : ℕ) : ℤ) < h ∧ h < 2 * ((4 * P : ℕ) : ℤ)) :
    ∑ h ∈ H.filter (fun h => (P : ℤ) ∣ h),
        Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
      ≤ 1 / 25 * (351 / 100) := by
  have hP0 : (0 : ℤ) < P := by exact_mod_cast (show 0 < P by omega)
  -- every such `h` is `jP` with `j ∈ o1_J`
  have hJ : ∀ h ∈ H.filter (fun h => (P : ℤ) ∣ h), ∃ j ∈ o1_J, j * (P : ℤ) = h := by
    intro h hh
    rw [mem_filter] at hh
    obtain ⟨h0, hlo, hhi⟩ := hH h hh.1
    obtain ⟨c, rfl⟩ := hh.2
    push_cast at hlo hhi
    have hc0 : c ≠ 0 := by rintro rfl; simp at h0
    have hc1 : -8 < c := by
      by_contra hc; push_neg at hc; nlinarith
    have hc2 : c < 8 := by
      by_contra hc; push_neg at hc; nlinarith
    refine ⟨c, ?_, by ring⟩
    simp only [o1_J, Finset.mem_insert, Finset.mem_singleton]
    omega
  have hsub : H.filter (fun h => (P : ℤ) ∣ h) ⊆ o1_J.image (fun j => j * (P : ℤ)) := by
    intro h hh
    obtain ⟨j, hj, rfl⟩ := hJ h hh
    exact Finset.mem_image_of_mem _ hj
  have hinj : Set.InjOn (fun j : ℤ => j * (P : ℤ)) o1_J := by
    intro a _ b _ hab
    exact mul_right_cancel₀ hP0.ne' hab
  -- `|U(jP)| < 1/25` for every `j ∈ o1_J`
  have hUJ : ∀ h ∈ H.filter (fun h => (P : ℤ) ∣ h), ‖Ucube (4 * P) x T k₀ h‖ ≤ 1 / 25 := by
    intro h hh
    obtain ⟨j, hj, rfl⟩ := hJ h hh
    simp only [o1_J, Finset.mem_insert, Finset.mem_singleton] at hj
    obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg j
    · have := hsmall n (by omega) (by omega)
      push_cast at this
      exact this.le
    · have := hsmall n (by omega) (by omega)
      push_cast at this
      rw [neg_mul, o1_U_norm_neg]
      exact this.le
  calc _ ≤ ∑ h ∈ H.filter (fun h => (P : ℤ) ∣ h), 1 / 25 * Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) := by
        apply sum_le_sum
        intro h hh
        have hF := o1_F_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
        have hV := o1_V_le (4 * P) x ε S v hv h
        rw [hV1] at hV
        have hU := hUJ h hh
        have hUn := norm_nonneg (Ucube (4 * P) x T k₀ h)
        have hVn := norm_nonneg (Vsq (4 * P) x ε S v h)
        calc Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
            ≤ Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * (1 / 25) * 1 :=
              mul_le_mul (mul_le_mul_of_nonneg_left hU hF) hV hVn (mul_nonneg hF (by norm_num))
          _ = _ := by ring
    _ ≤ ∑ h ∈ o1_J.image (fun j => j * (P : ℤ)), 1 / 25 * Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) :=
        sum_le_sum_of_subset_of_nonneg hsub (fun h _ _ => mul_nonneg (by norm_num) (o1_F_nonneg _))
    _ = ∑ j ∈ o1_J, 1 / 25 * Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) :=
        Finset.sum_image hinj
    _ = 1 / 25 * ∑ j ∈ o1_J, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) := by rw [mul_sum]
    _ ≤ 1 / 25 * (351 / 100) := by
        have := o1_Fsum hP4
        linarith

/-! ## The scalar inequality (the round's tightest: `2b√m/T² + 8/b³ < .357`) -/

/-- FB §2: `2b√m/T² ≤ 2·26.7²/4000`, so the median cost with the edges is `< .357`, and
`.357 + 3.51/25 < .5` -/
lemma o1_scalar {P T : ℕ} (hP4 : 4000000 ≤ P) (hTb : 10 * (4 * P + 1) ≤ 267 * T) :
    √((4 * P : ℕ) : ℝ) / T * (2 * (((4 * P : ℕ) : ℝ) + 1) / T) + 8 / (((4 * P : ℕ) : ℝ) + 1) ^ 3 < 357 / 1000 ∧
    (357 : ℝ) / 1000 + 1 / 25 * (351 / 100) < 1 / 2 := by
  refine ⟨?_, by norm_num⟩
  set m : ℝ := ((4 * P : ℕ) : ℝ) with hm
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hmge : (16000000 : ℝ) ≤ m := by
    rw [hm]; push_cast; linarith
  have hT : (10 : ℝ) * (m + 1) ≤ 267 * T := by
    rw [hm]; exact_mod_cast hTb
  have hTpos : (0 : ℝ) < T := by linarith
  have hs : √m * √m = m := Real.mul_self_sqrt (by linarith)
  have hs0 : (0 : ℝ) ≤ √m := Real.sqrt_nonneg m
  have hs4 : (4000 : ℝ) ≤ √m := by
    have := Real.sqrt_le_sqrt (show (4000 : ℝ) ^ 2 ≤ m by nlinarith)
    rwa [Real.sqrt_sq (by norm_num)] at this
  have hb0 : (0 : ℝ) < m + 1 := by linarith
  -- `b² ≤ 26.7² T²`
  have hb2 : (m + 1) ^ 2 ≤ 71289 / 100 * (T : ℝ) ^ 2 := by
    have := mul_le_mul hT hT (by positivity) (by positivity)
    nlinarith
  -- `2b√m/T² ≤ 2·26.7²·√m/b`
  have e1 : √m / T * (2 * (m + 1) / T) = 2 * √m * (m + 1) / (T : ℝ) ^ 2 := by
    field_simp
  have h1 : √m / T * (2 * (m + 1) / T) ≤ 142578 / 100 * (√m / (m + 1)) := by
    rw [e1, show 142578 / 100 * (√m / (m + 1)) = 142578 / 100 * √m / (m + 1) by ring,
      div_le_div_iff₀ (by positivity) hb0]
    nlinarith [mul_le_mul_of_nonneg_left hb2 hs0]
  -- `√m/b ≤ 1/4000`
  have h2 : √m / (m + 1) ≤ 1 / 4000 := by
    rw [div_le_div_iff₀ hb0 (by norm_num)]
    nlinarith
  have h3 : 8 / (m + 1) ^ 3 ≤ 1 / 1000000 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    have := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 16000000) (show (16000000 : ℝ) ≤ m + 1 by linarith) 3
    norm_num at this
    linarith
  linarith

/-! ## One active frequency gives case I or II -/

/-- X3 (ii) with its `let`s named -/
lemma o1_L3 {m x T : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hT : 1 ≤ T) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h)
    (hh2 : h ≤ 2 * m - 1) {p e₀ r : ℕ} (hp : p = h / Nat.gcd m h) (he : e₀ = Nat.gcd (m / Nat.gcd m h) (x ^ 3))
    (hr : r = m / Nat.gcd m h / e₀) :
    0 < |(p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) -
        round ((p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ))| →
    ‖Ucube m x T k₀ h‖ ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π *
      |(p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) -
        round ((p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ))|) ^ 2) := by
  subst hp he hr
  exact (lemma8 hm hx1 hT k₀ hh1 hh2).2.2.1

set_option maxHeartbeats 800000 in
/-- FB §2: `|U(jP)| ≥ 1/25` forces `pX + [2 | r]·2P = 4P·n + τ` with `τ` odd, `|τ| ≤ 121` -/
lemma o1_tau {P x T r p : ℕ} (hP4 : 4000000 ≤ P) (hT : 1 ≤ T) (hT20 : 3 * P ≤ 20 * T + 1560)
    (hr1 : 1 ≤ r) (hr4 : r ≤ 4) (hp : Odd p) (hx : Odd x) {U y : ℝ} (hU : 1 / 25 ≤ U)
    (hy : y = (p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ))
    (L3 : 0 < |y - round y| → U ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * |y - round y|) ^ 2)) :
    ∃ n τ : ℤ, Odd τ ∧ |τ| ≤ 121 ∧
      (p : ℤ) * (x : ℤ) ^ 3 + (if r % 2 = 0 then 2 * (P : ℤ) else 0) = 4 * P * n + τ := by
  have hpi := Real.pi_pos
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hP0 : (0 : ℝ) < P := by linarith
  obtain ⟨n, hn⟩ : ∃ n : ℤ, n = round y := ⟨_, rfl⟩
  rw [← hn] at L3
  obtain ⟨τ, hτ⟩ : ∃ τ : ℤ, τ = (p : ℤ) * (x : ℤ) ^ 3 + (if r % 2 = 0 then 2 * (P : ℤ) else 0) - 4 * P * n :=
    ⟨_, rfl⟩
  have hτR : (τ : ℝ) = 4 * P * (y - n) := by
    rw [hτ, hy]
    push_cast
    split_ifs <;> field_simp <;> ring
  -- `τ` is odd
  have hτodd : Odd τ := by
    obtain ⟨a, ha⟩ := hp
    obtain ⟨c, hc⟩ := hx
    rw [hτ, ha, hc]
    push_cast
    split_ifs
    · exact ⟨8 * a * c ^ 3 + 12 * a * c ^ 2 + 6 * a * c + a + 4 * c ^ 3 + 6 * c ^ 2 + 3 * c + P - 2 * P * n,
        by ring⟩
    · exact ⟨8 * a * c ^ 3 + 12 * a * c ^ 2 + 6 * a * c + a + 4 * c ^ 3 + 6 * c ^ 2 + 3 * c - 2 * P * n,
        by ring⟩
  have hτ0 : τ ≠ 0 := by
    rintro h0; rw [h0] at hτodd; exact (by norm_num : ¬ Odd (0 : ℤ)) hτodd
  have hτR0 : (τ : ℝ) ≠ 0 := by exact_mod_cast hτ0
  have hθ : |y - n| = |(τ : ℝ)| / (4 * P) := by
    rw [show y - n = (τ : ℝ) / (4 * P) by rw [hτR]; field_simp, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 4 * P)]
  have hθ0 : 0 < |y - n| := by rw [hθ]; exact div_pos (abs_pos.mpr hτR0) (by positivity)
  have hθ2 : |y - n| ≤ 1 / 2 := by rw [hn]; exact abs_sub_round y
  obtain ⟨θ, hθdef⟩ : ∃ θ : ℝ, θ = |y - n| := ⟨_, rfl⟩
  rw [← hθdef] at L3 hθ hθ0 hθ2
  have hL := L3 hθ0
  have hsin0 : 0 < Real.sin (π * θ) :=
    Real.sin_pos_of_pos_of_lt_pi (mul_pos hpi hθ0) (by nlinarith)
  have hS := pow_pos hsin0 2
  have hTR : (1 : ℝ) ≤ T := by exact_mod_cast hT
  have hTge : (599922 : ℝ) ≤ T := by
    have : 599922 ≤ T := by omega
    exact_mod_cast this
  -- `r^{3/2} ≤ 8`
  have hr32 : (r : ℝ) ^ (3 / 2 : ℝ) ≤ 8 := by
    rw [x3_rpow]
    have hr4R : (r : ℝ) ≤ 4 := by exact_mod_cast hr4
    have hsq : √(r : ℝ) ≤ 2 := by
      have := Real.sqrt_le_sqrt hr4R
      rwa [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)] at this
    calc (r : ℝ) * √(r : ℝ) ≤ 4 * 2 := mul_le_mul hr4R hsq (Real.sqrt_nonneg _) (by norm_num)
      _ = 8 := by norm_num
  -- `T²·sin²(πθ) ≤ 200`
  have hkey : (T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2 ≤ 200 := by
    have h1 := hU.trans hL
    rw [le_div_iff₀ (mul_pos (by positivity) hS)] at h1
    linarith
  -- first `sin(πθ) ≥ 2θ`, so `θT ≤ 8` and `θ ≤ 1/50000`
  have hj : 2 * θ ≤ Real.sin (π * θ) := by
    have h1 := Real.mul_le_sin (by positivity : 0 ≤ π * θ) (by nlinarith : π * θ ≤ π / 2)
    have e : 2 / π * (π * θ) = 2 * θ := by field_simp [hpi.ne']
    linarith
  have hθT : (θ * T) ^ 2 ≤ 50 := by
    have h1 : (2 * θ) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ (by positivity) hj 2
    have h2 := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℝ) ≤ (T : ℝ) ^ 2)
    linarith [show (θ * T) ^ 2 = (T : ℝ) ^ 2 * (2 * θ) ^ 2 / 4 by ring]
  have hθT8 : θ * T ≤ 8 := by
    by_contra hc
    push_neg at hc
    have := pow_lt_pow_left₀ hc (by norm_num) (by norm_num : (2 : ℕ) ≠ 0)
    norm_num at this
    linarith
  have hθs : θ ≤ 1 / 50000 := by
    have := mul_le_mul_of_nonneg_left hTge hθ0.le
    linarith
  -- then `sin(πθ) ≥ 3.14θ`
  have hpθ : 0 < π * θ := mul_pos hpi hθ0
  have hpt : π * θ ≤ 1 / 10000 := by
    have : π * θ ≤ 4 * θ := mul_le_mul_of_nonneg_right (by linarith [Real.pi_le_four]) hθ0.le
    linarith
  have hx2 : (π * θ) ^ 2 ≤ 1 / 100000000 := by
    have := pow_le_pow_left₀ hpθ.le hpt 2
    norm_num at this
    linarith
  have hcube : (π * θ) ^ 3 / 6 ≤ (π * θ) * (1 / 100000000) := by
    have e : (π * θ) ^ 3 = (π * θ) * (π * θ) ^ 2 := by ring
    rw [e]
    nlinarith [mul_le_mul_of_nonneg_left hx2 hpθ.le, mul_nonneg hpθ.le (sq_nonneg (π * θ))]
  have hsg := Real.sin_gt_sub_cube hpθ
  have hpi1 : (31415 / 10000 : ℝ) < π := by have := Real.pi_gt_d4; norm_num at this ⊢; linarith
  have hpi2 : π < (31416 / 10000 : ℝ) := by have := Real.pi_lt_d4; norm_num at this ⊢; linarith
  have hπθ : 31415 / 10000 * θ ≤ π * θ := mul_le_mul_of_nonneg_right hpi1.le hθ0.le
  have hπθ' : π * θ ≤ 31416 / 10000 * θ := mul_le_mul_of_nonneg_right hpi2.le hθ0.le
  have h314 : 314 / 100 * θ ≤ Real.sin (π * θ) := by linarith
  -- `τ² = (4Pθ)² ≤ 26.7²·200/3.14² < 121²`
  have h4P : 4 * (P : ℝ) ≤ 267 / 10 * T := by
    have : 10 * (4 * P) ≤ 267 * T := by omega
    have : (10 : ℝ) * (4 * P) ≤ 267 * T := by exact_mod_cast this
    linarith
  have hτθ : |(τ : ℝ)| = 4 * P * θ := by
    rw [hθ]; field_simp
  have hT314 : 24649 / 2500 * (θ * T) ^ 2 ≤ 200 := by
    have h1 : (314 / 100 * θ) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ (by positivity) h314 2
    have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg (T : ℝ))
    linarith [show 24649 / 2500 * (θ * T) ^ 2 = (T : ℝ) ^ 2 * (314 / 100 * θ) ^ 2 by ring]
  have hτ2 : (τ : ℝ) ^ 2 < 121 ^ 2 := by
    have e : (τ : ℝ) ^ 2 = (4 * P * θ) ^ 2 := by rw [← hτθ, sq_abs]
    rw [e]
    have h1 : (4 * P * θ) ^ 2 ≤ (267 / 10 * T * θ) ^ 2 :=
      pow_le_pow_left₀ (by positivity) (mul_le_mul_of_nonneg_right h4P hθ0.le) 2
    have k1 : (267 / 10 * T * θ) ^ 2 = 71289 / 100 * (θ * T) ^ 2 := by ring
    rw [k1] at h1
    norm_num
    linarith
  have hτ2' : τ ^ 2 < 121 ^ 2 := by
    have h' : ((τ ^ 2 : ℤ) : ℝ) < ((121 ^ 2 : ℤ) : ℝ) := by push_cast; linarith
    exact Int.cast_lt.mp h'
  refine ⟨n, τ, hτodd, (abs_lt_of_sq_lt_sq hτ2' (by norm_num)).le, ?_⟩
  rw [hτ]; ring

/-- dividing out `gcd(q, A)` for prime `q` -/
lemma o1_reduce {P q : ℕ} (hq : q = 3 ∨ q = 5 ∨ q = 7) {A₀ τ X : ℤ} (hA : Odd A₀) (hτ : Odd τ)
    (hτ1 : |τ| ≤ 121) (h : (q : ℤ) * X = 2 * P * A₀ + τ) :
    ∃ (q' : ℕ) (A τ' : ℤ), (q' = 1 ∨ q' = 3 ∨ q' = 5 ∨ q' = 7) ∧ Odd A ∧ Int.gcd A q' = 1 ∧ Odd τ' ∧
      |τ'| ≤ 121 ∧ (q' : ℤ) * X = 2 * P * A + τ' := by
  have hqp : q.Prime := by rcases hq with rfl | rfl | rfl <;> norm_num
  by_cases hd : (q : ℤ) ∣ A₀
  · obtain ⟨A, rfl⟩ := hd
    have hτq : τ = q * (X - 2 * P * A) := by linear_combination -h
    refine ⟨1, A, X - 2 * P * A, Or.inl rfl, ?_, by simp, ?_, ?_, by push_cast; ring⟩
    · exact (Int.odd_mul.mp hA).2
    · rw [hτq] at hτ; exact (Int.odd_mul.mp hτ).2
    · have hq1 : (1 : ℤ) ≤ q := by exact_mod_cast hqp.one_lt.le
      rw [hτq, abs_mul] at hτ1
      have : |(X - 2 * P * A)| ≤ |(q : ℤ)| * |(X - 2 * P * A)| := by
        rw [abs_of_pos (by omega : (0 : ℤ) < q)]
        nlinarith [abs_nonneg (X - 2 * P * A)]
      linarith
  · refine ⟨q, A₀, τ, Or.inr hq, hA, ?_, hτ, hτ1, h⟩
    have hc : Nat.Coprime q A₀.natAbs := (Nat.Prime.coprime_iff_not_dvd hqp).mpr
      (fun h' => hd (Int.natCast_dvd.mpr h'))
    rw [Int.gcd_comm]
    show Nat.gcd (q : ℤ).natAbs A₀.natAbs = 1
    simpa using hc

/-- `|U(jP)| ≥ 1/25` for some `1 ≤ j ≤ 7` gives case I or case II -/
lemma o1_jcase {P x T : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 1 ≤ T)
    (hT20 : 3 * P ≤ 20 * T + 1560) (k₀ : ℤ) {j : ℕ} (hj1 : 1 ≤ j) (hj7 : j ≤ 7)
    (hU : 1 / 25 ≤ ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖) :
    (∃ (q : ℕ) (A τ : ℤ), (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 121 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 121 ∧ (x : ℤ) ^ 3 = 4 * P * A + τ) := by
  have hP0 := hP.pos
  have hxo : Odd x := Nat.not_even_iff_odd.mp hod
  have hjP : j * P ≤ 7 * P := Nat.mul_le_mul_right P hj7
  have hjP1 : 1 ≤ j * P := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have hg : Nat.gcd (4 * P) (j * P) = Nat.gcd 4 j * P := Nat.gcd_mul_right 4 P j
  have hc4 : Nat.Coprime 4 (x ^ 3) := by
    have h2 : Nat.Coprime 2 x := (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr
      (fun hd => hod (even_iff_two_dvd.mpr hd))
    have := Nat.Coprime.pow 2 3 h2
    simpa using this
  have hpeq : j / Nat.gcd 4 j = j * P / Nat.gcd (4 * P) (j * P) := by
    rw [hg, Nat.mul_div_mul_right _ _ hP0]
  have heeq : 1 = Nat.gcd (4 * P / Nat.gcd (4 * P) (j * P)) (x ^ 3) := by
    rw [hg, Nat.mul_div_mul_right _ _ hP0]
    exact Eq.symm (Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left 4 j)) hc4)
  have hreq : 4 / Nat.gcd 4 j = 4 * P / Nat.gcd (4 * P) (j * P) / 1 := by
    rw [Nat.div_one, hg, Nat.mul_div_mul_right _ _ hP0]
  have L3 := o1_L3 (m := 4 * P) (x := x) (T := T) (h := j * P) (by omega) hx1 hT k₀ hjP1 (by omega)
    hpeq heeq hreq
  have hfacts : (4 / Nat.gcd 4 j = 1 ∧ j / Nat.gcd 4 j = 1) ∨
      ((4 / Nat.gcd 4 j = 2 ∨ 4 / Nat.gcd 4 j = 4) ∧
        (j / Nat.gcd 4 j = 1 ∨ j / Nat.gcd 4 j = 3 ∨ j / Nat.gcd 4 j = 5 ∨ j / Nat.gcd 4 j = 7)) := by
    interval_cases j <;> decide
  generalize 4 / Nat.gcd 4 j = r at L3 hfacts
  generalize j / Nat.gcd 4 j = p at L3 hfacts
  rcases hfacts with ⟨rfl, rfl⟩ | ⟨hr, hp⟩
  · obtain ⟨n, τ, hτo, hτ1, he⟩ := o1_tau hP4 hT hT20 le_rfl (by norm_num) (by decide) hxo hU rfl L3
    right
    refine ⟨n, τ, hτo, hτ1, ?_⟩
    norm_num at he
    linear_combination he
  · have hr14 : 1 ≤ r ∧ r ≤ 4 := by omega
    have hpo : Odd p := by
      rcases hp with h | h | h | h <;> (rw [h]; decide)
    obtain ⟨n, τ, hτo, hτ1, he⟩ := o1_tau hP4 hT hT20 hr14.1 hr14.2 hpo hxo hU rfl L3
    have hr2 : r % 2 = 0 := by omega
    rw [if_pos hr2] at he
    have hA : Odd (2 * n - 1) := ⟨n - 1, by ring⟩
    have he' : (p : ℤ) * (x : ℤ) ^ 3 = 2 * P * (2 * n - 1) + τ := by linear_combination he
    left
    rcases hp with rfl | hp3
    · exact ⟨1, 2 * n - 1, τ, Or.inl rfl, hA, by simp, hτo, hτ1, he'⟩
    · exact o1_reduce hp3 hA hτo hτ1 he'

/-! ## Assembly -/

lemma o1_finish (hX1 : o1_X1) (hX2 : o1_X2) {P x E T : ℕ} {ε A lo hi k₀ a₀ : ℤ} (hP : P.Prime)
    (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hod : ¬ Even x) (hε : ε = 1 ∨ ε = -1)
    (W : Lumen.Address.Window (4 * P) x E ε A lo hi) (hE9 : 9 ≤ E) (hT : 1 ≤ T) (hT20 : 3 * P ≤ 20 * T + 1560)
    (hTP : 20 * T ≤ 3 * P)
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) (ha : A ≤ a₀ - T + 1) (ha' : a₀ + T - 1 ≤ A + E - 5) :
    (∃ (q : ℕ) (A τ : ℤ), (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 121 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 121 ∧ (x : ℤ) ^ 3 = 4 * P * A + τ) := by
  by_contra hno
  have hsmall : ∀ j : ℕ, 1 ≤ j → j ≤ 7 → ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ < 1 / 25 := by
    intro j h1 h7
    by_contra hc
    push_neg at hc
    exact hno (o1_jcase hP hP4 hx1 hod hT hT20 k₀ h1 h7 hc)
  have hP0 := hP.pos
  have hm : 2 ≤ 4 * P := by omega
  -- `P ∤ x` by the square period
  have hPx : ¬ P ∣ x := by
    intro hPx
    have hg := W.g_bound (by omega)
    have hPg : P ∣ gN (4 * P) x := Nat.dvd_gcd (dvd_mul_left P 4) (dvd_pow hPx (by norm_num))
    have hg0 : 0 < gN (4 * P) x := Nat.gcd_pos_of_pos_left _ (by omega)
    have h1 := Nat.le_of_dvd hg0 hPg
    have h2 : P * (E - 4) ≤ 4 * P := le_trans (Nat.mul_le_mul_right _ h1) hg
    have h3 : 5 * P ≤ P * (E - 4) := by
      have : 5 ≤ E - 4 := by omega
      calc 5 * P = P * 5 := by ring
        _ ≤ P * (E - 4) := Nat.mul_le_mul_left P this
    omega
  obtain ⟨S, v, hSs, hv, hV1, hmass⟩ := hX2 hm hx1 hxm hε W hT ha ha'
  have hS : ∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5 := fun a h =>
    ⟨by linarith [(hSs a h).1], by linarith [(hSs a h).2]⟩
  have hc := hX1 hm W hT hlo hhi S hS v hv hV1.le
  rw [hV1] at hc
  have hH : ∀ h ∈ (Finset.Ioo (-2 * ((4 * P : ℕ) : ℤ)) (2 * ((4 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0),
      h ≠ 0 ∧ -2 * ((4 * P : ℕ) : ℤ) < h ∧ h < 2 * ((4 * P : ℕ) : ℤ) := by
    intro h hh
    rw [mem_filter, mem_Ioo] at hh
    exact ⟨hh.2, hh.1.1, hh.1.2⟩
  rw [← Finset.sum_filter_add_sum_filter_not _ (fun h => (P : ℤ) ∣ h)] at hc
  have hTP' : T ≤ P := by omega
  have h1 := o1_part1 hP hP4 hx1 hPx hT hTP' k₀ ε S v hmass _ hH
  have h2 := o1_part2 hP4 k₀ ε S v hv hV1 hsmall _ hH
  have hTb : 10 * (4 * P + 1) ≤ 267 * T := by omega
  obtain ⟨h3, h4⟩ := o1_scalar hP4 hTb
  linarith

/-- O1 `odd_class` with X1 and X2 as hypotheses of their frozen types (rule 6) -/
theorem odd_class_of (hX1 : o1_X1) (hX2 : o1_X2) {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x)
    (hxm : x < 4 * P) (hod : ¬ Even x)
    (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) :
    (∃ (q : ℕ) (A τ : ℤ), (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 121 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 121 ∧ (x : ℤ) ^ 3 = 4 * P * A + τ) := by
  have hE : Eodd P = (3 * P + 10 - 1) / 10 - 150 := rfl
  set E := Eodd P with hEdef
  have hE9 : 9 ≤ E := by omega
  have hT20 : 3 * P ≤ 20 * ((E - 5) / 2) + 1560 := by omega
  have hTP : 20 * ((E - 5) / 2) ≤ 3 * P := by omega
  have hT : 1 ≤ (E - 5) / 2 := by omega
  have hm : 2 ≤ 4 * P := by omega
  rcases hend with hJ | hK
  · have W := Lumen.Address.low hm hx1 hxm hJ
    exact o1_finish hX1 hX2 hP hP4 hx1 hxm hod (Or.inr rfl) W hE9 hT hT20 hTP
      (k₀ := -(((E - 5) / 2 : ℕ) : ℤ)) (a₀ := (((E - 5) / 2 : ℕ) : ℤ) + 2)
      (by omega) (by omega) (by omega) (by omega)
  · have W := Lumen.Address.high hm hx1 hxm (by omega) hK
    exact o1_finish hX1 hX2 hP hP4 hx1 hxm hod (Or.inl rfl) W hE9 hT hT20 hTP
      (k₀ := (((E - 5) / 2 : ℕ) : ℤ) + 1) (a₀ := (((E - 5) / 2 : ℕ) : ℤ))
      (by omega) (by omega) (by omega) (by omega)

/-- O1 `odd_class` (FB §2): an odd digit with an end `≥ Eodd P` is in case I (`qX = 2PA + τ`, `q ∈ {1,3,5,7}`,
`A` odd, `gcd(q, A) = 1`) or case II (`X = 4PA + τ`), `τ` odd, `0 < |τ| ≤ 121` -/
theorem odd_class {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hod : ¬ Even x)
    (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) :
    (∃ (q : ℕ) (A τ : ℤ), (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 121 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 121 ∧ (x : ℤ) ^ 3 = 4 * P * A + τ) :=
  odd_class_of
    (by
      intro m x E ε A lo hi hm hW T hT k₀ hlo hhi S hS v hv hV1
      exact cert1 hm hW hT hlo hhi S hS v hv hV1)
    (by
      intro m x E ε A lo hi hm hx1 hxm hε hW T hT a₀ hA hA'
      exact median_mass hm hx1 hxm hε hW hT hA hA')
    hP hP4 hx1 hxm hod hend

end F12S.R10
