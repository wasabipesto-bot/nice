import R11W1Tab
import R10O1Class

/-!
# Round 11, leg L13: O1 `odd_class8` (EB §1 to "either I or II") (`R11O1Class`)

Text: `contrib/lumen/eight-bridge/PROOF.md` §1 on `contrib/lumen/cofactor-eight/PROOF.md` §1. The port of round
10's O1 (`R10O1Class`, `m = 4P`) to `m = 8P`. An odd digit `x` of base `b = 8P + 1` with an end `≥ E8 P` has a
window (`Lumen.Address.low/high`), so `P ∤ x` (the square period, `Window.g_bound`). With `T = ⌊(E − 5)/2⌋`
(`.29968P ≤ T ≤ P`, `10b ≤ 267T`), X2's median weights and X1's certificate give
`1/2 ≤ Σ_{0<|h|<2m} W(h/b)|U(h)||V(h)| + 8/b³`.
- At `P ∤ h`: `|U(h)| ≤ √m/T` (X3 with `r ≥ P > T`); with `b/T < 26.7` and `√m ≥ 4000`, `2b√m/T² + 8/b³ < .357`.
- At `h = ±jP`, `1 ≤ j ≤ 15`: `Σ_j 2W(jP/b) ≤ Σ_j w_j = 7.508` (W1, `R11W1Tab`).
- So some `|U(jP)| ≥ .019` (`.357 + 7.508·.019 = .499652 < .5`), and X3 (ii) with `r = 8/gcd(8, j) ∈ {1, 2, 4, 8}`,
  `e₀ = 1` gives `θ = |τ|/m`, `τ` odd, `τ² ≤ 26.7²·1191/3.14² < 300²` (`l13_tau`): case II at `j = 8`, case I
  otherwise (`gcd(q, A)` divided out, `l13_reduce`).
Reused from `R10O1Class`: `o1_F_nonneg`, `o1_F_zero`, `o1_F_even`, `o1_U_norm_neg`, `o1_V_le`, `o1_L3`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-! ## The frequencies `P ∤ h` -/

lemma l13_r_bounds {P x n : ℕ} (hP : P.Prime) (hx : ¬ P ∣ x) (hn : ¬ P ∣ n) :
    P ≤ 8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) ∧
    8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) ≤ 8 * P := by
  have hP0 := hP.pos
  have hg0 : 0 < Nat.gcd (8 * P) n := Nat.gcd_pos_of_pos_left _ (by omega)
  have hℓg : 8 * P / Nat.gcd (8 * P) n * Nat.gcd (8 * P) n = 8 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hPg : ¬ P ∣ Nat.gcd (8 * P) n := fun h => hn (h.trans (Nat.gcd_dvd_right _ _))
  have hPℓ : P ∣ 8 * P / Nat.gcd (8 * P) n := by
    have : P ∣ 8 * P / Nat.gcd (8 * P) n * Nat.gcd (8 * P) n := by rw [hℓg]; exact dvd_mul_left P 8
    rcases (Nat.Prime.dvd_mul hP).mp this with h | h
    · exact h
    · exact absurd h hPg
  have hℓ0 : 0 < 8 * P / Nat.gcd (8 * P) n := by
    rcases Nat.eq_zero_or_pos (8 * P / Nat.gcd (8 * P) n) with h | h
    · rw [h, zero_mul] at hℓg; omega
    · exact h
  have he0 : 0 < Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) := Nat.gcd_pos_of_pos_left _ hℓ0
  have hre : 8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) *
      Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) = 8 * P / Nat.gcd (8 * P) n :=
    Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hPe : ¬ P ∣ Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) :=
    fun h => hx (hP.dvd_of_dvd_pow (h.trans (Nat.gcd_dvd_right _ _)))
  have hPr : P ∣ 8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) := by
    have : P ∣ 8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) *
        Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) := by rw [hre]; exact hPℓ
    rcases (Nat.Prime.dvd_mul hP).mp this with h | h
    · exact h
    · exact absurd h hPe
  have hr0 : 0 < 8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) :=
    Nat.div_pos (Nat.le_of_dvd hℓ0 (Nat.gcd_dvd_left _ _)) he0
  exact ⟨Nat.le_of_dvd hr0 hPr, (Nat.div_le_self _ _).trans (Nat.div_le_self _ _)⟩

/-- `|U(h)| ≤ √m/T` at `P ∤ h` (X3 (i) with `r ≥ P ≥ T`) -/
lemma l13_U_le {P x T : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hx : ¬ P ∣ x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ h : ℤ) (h0 : h ≠ 0) (hlo : -2 * ((8 * P : ℕ) : ℤ) < h) (hhi : h < 2 * ((8 * P : ℕ) : ℤ))
    (hPh : ¬ (P : ℤ) ∣ h) :
    ‖Ucube (8 * P) x T k₀ h‖ ≤ √((8 * P : ℕ) : ℝ) / T := by
  have key : ∀ n : ℕ, 1 ≤ n → n ≤ 2 * (8 * P) - 1 → ¬ P ∣ n →
      ‖Ucube (8 * P) x T k₀ n‖ ≤ √((8 * P : ℕ) : ℝ) / T := by
    intro n hn1 hn2 hPn
    obtain ⟨-, L2, -, -⟩ := lemma8 (m := 8 * P) (x := x) (T := T) (by omega) hx1 hT k₀ hn1 hn2
    obtain ⟨hr1, hr2⟩ := l13_r_bounds (n := n) hP hx hPn
    refine (L2 (hTP.trans hr1)).trans ?_
    have hr2' : ((8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) : ℕ) : ℝ) ≤
        ((8 * P : ℕ) : ℝ) := by exact_mod_cast hr2
    gcongr
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg h
  · exact key n (by omega) (by push_cast at hhi; omega) (fun hd => hPh (Int.natCast_dvd_natCast.mpr hd))
  · rw [o1_U_norm_neg]
    exact key n (by omega) (by push_cast at hlo; omega)
      (fun hd => hPh (Int.dvd_neg.mpr (Int.natCast_dvd_natCast.mpr hd)))

/-- the cost at `P ∤ h` is at most `(√m/T)·(2b/T)` -/
lemma l13_part1 {P x T : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hx : ¬ P ∣ x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) {C : ℝ}
    (hmass : ∑' h : ℤ, Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v h‖ ≤ C)
    (H : Finset ℤ) (hH : ∀ h ∈ H, h ≠ 0 ∧ -2 * ((8 * P : ℕ) : ℤ) < h ∧ h < 2 * ((8 * P : ℕ) : ℤ)) :
    ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h),
        Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
      ≤ √((8 * P : ℕ) : ℝ) / T * C := by
  have hsum : Summable (fun h : ℤ => Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v h‖) := by
    apply summable_of_ne_finset_zero
      (s := Finset.Icc (-(2 * ((8 * P : ℕ) : ℤ) + 2)) (2 * ((8 * P : ℕ) : ℤ) + 2))
    intro h hh
    have hz : 2 * ((8 * P : ℕ) : ℤ) + 2 < |h| := by
      rw [Finset.mem_Icc, not_and_or, not_le, not_le] at hh
      rw [lt_abs]
      rcases hh with h1 | h1
      · right; linarith
      · left; exact h1
    have hzR : 2 * ((8 * P : ℕ) : ℝ) + 2 < |(h : ℝ)| := by exact_mod_cast hz
    have hb : (0 : ℝ) < ((8 * P : ℕ) : ℝ) + 1 := by positivity
    rw [o1_F_zero, zero_mul]
    rw [abs_div, abs_of_pos hb, lt_div_iff₀ hb]
    linarith
  have hT0 : (0 : ℝ) ≤ √((8 * P : ℕ) : ℝ) / T := by positivity
  calc _ ≤ ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h), √((8 * P : ℕ) : ℝ) / T *
          (Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v h‖) := by
        apply sum_le_sum
        intro h hh
        rw [mem_filter] at hh
        obtain ⟨h0, hlo, hhi⟩ := hH h hh.1
        have hU := l13_U_le hP hP2 hx1 hx hT hTP k₀ h h0 hlo hhi hh.2
        have hF := o1_F_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
        have hVn := norm_nonneg (Vsq (8 * P) x ε S v h)
        calc Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
            = ‖Ucube (8 * P) x T k₀ h‖ * (Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v h‖) := by
              ring
          _ ≤ _ := mul_le_mul_of_nonneg_right hU (mul_nonneg hF hVn)
    _ = √((8 * P : ℕ) : ℝ) / T * ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h),
          Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v h‖ := by rw [mul_sum]
    _ ≤ √((8 * P : ℕ) : ℝ) / T * ∑' h : ℤ, Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v h‖ := by
        apply mul_le_mul_of_nonneg_left _ hT0
        exact hsum.sum_le_tsum _ (fun i _ => mul_nonneg (o1_F_nonneg _) (norm_nonneg _))
    _ ≤ √((8 * P : ℕ) : ℝ) / T * C := mul_le_mul_of_nonneg_left hmass hT0

/-! ## The frequencies `h = ±jP`, `1 ≤ j ≤ 15`: `Σ 2W(jP/b) ≤ Σ w_j = 7.508` (W1) -/

/-- the sum of the weight table (EB §1: 7.508) -/
lemma l13_wsum : ∑ j ∈ Finset.Icc (1 : ℕ) 15, wtab j = 7508 / 1000 := by decide +kernel

lemma l13_Fsum {P : ℕ} (hP2 : 2000000 ≤ P) :
    ∑ n ∈ Finset.Icc (1 : ℕ) 15, (Fmin ((((n : ℤ) * P : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) +
      Fmin (((-((n : ℤ) * P) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1))) ≤ 7508 / 1000 := by
  have key : ∀ n ∈ Finset.Icc (1 : ℕ) 15, Fmin ((((n : ℤ) * P : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) +
      Fmin (((-((n : ℤ) * P) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) ≤ ((wtab n : ℚ) : ℝ) := by
    intro n hn
    rw [Finset.mem_Icc] at hn
    have e1 : ((((n : ℤ) * P : ℤ)) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) = (n : ℝ) * P / (8 * (P : ℝ) + 1) := by
      push_cast; ring
    have e2 : (((-((n : ℤ) * P)) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) = -((n : ℝ) * P / (8 * (P : ℝ) + 1)) := by
      push_cast; ring
    rw [e1, e2, o1_F_even]
    have := wtab_bound hP2 hn.1 hn.2
    linarith
  calc _ ≤ ∑ n ∈ Finset.Icc (1 : ℕ) 15, ((wtab n : ℚ) : ℝ) := sum_le_sum key
    _ = ((∑ n ∈ Finset.Icc (1 : ℕ) 15, wtab n : ℚ) : ℝ) := by rw [Rat.cast_sum]
    _ = 7508 / 1000 := by rw [l13_wsum]; norm_num

/-- the cost at `h = ±jP` is at most `.019·7.508` when every `|U(jP)| < .019` -/
lemma l13_part2 {P x T : ℕ} (hP2 : 2000000 ≤ P) (k₀ ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a)
    (hV1 : ∑ a ∈ S, v a = 1)
    (hsmall : ∀ j : ℕ, 1 ≤ j → j ≤ 15 → ‖Ucube (8 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ < 19 / 1000)
    (H : Finset ℤ) (hH : ∀ h ∈ H, h ≠ 0 ∧ -2 * ((8 * P : ℕ) : ℤ) < h ∧ h < 2 * ((8 * P : ℕ) : ℤ)) :
    ∑ h ∈ H.filter (fun h => (P : ℤ) ∣ h),
        Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
      ≤ 19 / 1000 * (7508 / 1000) := by
  have hP0 : (0 : ℤ) < P := by exact_mod_cast (show 0 < P by omega)
  set A := (Finset.Icc (1 : ℕ) 15).image (fun n : ℕ => (n : ℤ) * P) with hAdef
  set B := (Finset.Icc (1 : ℕ) 15).image (fun n : ℕ => -((n : ℤ) * P)) with hBdef
  -- every such `h` is `cP` with `0 < |c| ≤ 15`, and `|U(h)| < .019`
  have hJ : ∀ h ∈ H.filter (fun h => (P : ℤ) ∣ h), ∃ c : ℤ, h = (P : ℤ) * c ∧ c ≠ 0 ∧ -15 ≤ c ∧ c ≤ 15 := by
    intro h hh
    rw [mem_filter] at hh
    obtain ⟨h0, hlo, hhi⟩ := hH h hh.1
    obtain ⟨c, rfl⟩ := hh.2
    push_cast at hlo hhi
    have hc0 : c ≠ 0 := by rintro rfl; simp at h0
    have hc1 : -16 < c := by
      by_contra hc; push_neg at hc; nlinarith
    have hc2 : c < 16 := by
      by_contra hc; push_neg at hc; nlinarith
    exact ⟨c, rfl, hc0, by omega, by omega⟩
  have hsub : H.filter (fun h => (P : ℤ) ∣ h) ⊆ A ∪ B := by
    intro h hh
    obtain ⟨c, rfl, hc0, hc1, hc2⟩ := hJ h hh
    rw [Finset.mem_union]
    rcases lt_or_gt_of_ne hc0 with hn | hp
    · right
      rw [hBdef, Finset.mem_image]
      refine ⟨(-c).toNat, Finset.mem_Icc.2 ⟨by omega, by omega⟩, ?_⟩
      rw [Int.toNat_of_nonneg (by omega)]; ring
    · left
      rw [hAdef, Finset.mem_image]
      refine ⟨c.toNat, Finset.mem_Icc.2 ⟨by omega, by omega⟩, ?_⟩
      rw [Int.toNat_of_nonneg (by omega)]; ring
  have hdisj : Disjoint A B := by
    rw [Finset.disjoint_left]
    intro h hA hB
    rw [hAdef, Finset.mem_image] at hA
    rw [hBdef, Finset.mem_image] at hB
    obtain ⟨n, hn, rfl⟩ := hA
    obtain ⟨n', hn', he⟩ := hB
    rw [Finset.mem_Icc] at hn hn'
    have h1 : (1 : ℤ) ≤ n := by exact_mod_cast hn.1
    have h2 : (1 : ℤ) ≤ n' := by exact_mod_cast hn'.1
    nlinarith
  have hinjA : Set.InjOn (fun n : ℕ => (n : ℤ) * P) (Finset.Icc (1 : ℕ) 15) := by
    intro a _ b _ hab
    have := mul_right_cancel₀ hP0.ne' hab
    exact_mod_cast this
  have hinjB : Set.InjOn (fun n : ℕ => -((n : ℤ) * P)) (Finset.Icc (1 : ℕ) 15) := by
    intro a _ b _ hab
    have hab' : (a : ℤ) * P = (b : ℤ) * P := neg_inj.mp hab
    have := mul_right_cancel₀ hP0.ne' hab'
    exact_mod_cast this
  have hUJ : ∀ h ∈ H.filter (fun h => (P : ℤ) ∣ h), ‖Ucube (8 * P) x T k₀ h‖ ≤ 19 / 1000 := by
    intro h hh
    obtain ⟨c, rfl, hc0, hc1, hc2⟩ := hJ h hh
    rcases lt_or_gt_of_ne hc0 with hn | hp
    · have := hsmall (-c).toNat (by omega) (by omega)
      have e : (((-c).toNat * P : ℕ) : ℤ) = -((P : ℤ) * c) := by
        push_cast; rw [Int.toNat_of_nonneg (by omega)]; ring
      rw [e, o1_U_norm_neg] at this
      exact this.le
    · have := hsmall c.toNat (by omega) (by omega)
      have e : ((c.toNat * P : ℕ) : ℤ) = (P : ℤ) * c := by
        push_cast; rw [Int.toNat_of_nonneg (by omega)]; ring
      rw [e] at this
      exact this.le
  have hFn : ∀ h : ℤ, 0 ≤ 19 / 1000 * Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) :=
    fun h => mul_nonneg (by norm_num) (o1_F_nonneg _)
  calc _ ≤ ∑ h ∈ H.filter (fun h => (P : ℤ) ∣ h), 19 / 1000 * Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) := by
        apply sum_le_sum
        intro h hh
        have hF := o1_F_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
        have hV := o1_V_le (8 * P) x ε S v hv h
        rw [hV1] at hV
        have hU := hUJ h hh
        have hVn := norm_nonneg (Vsq (8 * P) x ε S v h)
        calc Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
            ≤ Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (19 / 1000) * 1 :=
              mul_le_mul (mul_le_mul_of_nonneg_left hU hF) hV hVn (mul_nonneg hF (by norm_num))
          _ = _ := by ring
    _ ≤ ∑ h ∈ A ∪ B, 19 / 1000 * Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) :=
        sum_le_sum_of_subset_of_nonneg hsub (fun h _ _ => hFn h)
    _ = ∑ h ∈ A, 19 / 1000 * Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) +
          ∑ h ∈ B, 19 / 1000 * Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) := Finset.sum_union hdisj
    _ = 19 / 1000 * ∑ n ∈ Finset.Icc (1 : ℕ) 15, (Fmin ((((n : ℤ) * P : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) +
          Fmin (((-((n : ℤ) * P) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1))) := by
        rw [hAdef, hBdef, Finset.sum_image hinjA, Finset.sum_image hinjB, ← Finset.sum_add_distrib, mul_sum]
        refine sum_congr rfl (fun n _ => ?_)
        ring
    _ ≤ 19 / 1000 * (7508 / 1000) := by
        have := l13_Fsum hP2
        linarith

/-! ## The scalar inequality (`2b√m/T² + 8/b³ < .357`, `.357 + 7.508·.019 < .5`) -/

lemma l13_scalar {P T : ℕ} (hP2 : 2000000 ≤ P) (hTb : 10 * (8 * P + 1) ≤ 267 * T) :
    √((8 * P : ℕ) : ℝ) / T * (2 * (((8 * P : ℕ) : ℝ) + 1) / T) + 8 / (((8 * P : ℕ) : ℝ) + 1) ^ 3 < 357 / 1000 ∧
    (357 : ℝ) / 1000 + 19 / 1000 * (7508 / 1000) < 1 / 2 := by
  refine ⟨?_, by norm_num⟩
  set m : ℝ := ((8 * P : ℕ) : ℝ) with hm
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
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
  have hb2 : (m + 1) ^ 2 ≤ 71289 / 100 * (T : ℝ) ^ 2 := by
    have := mul_le_mul hT hT (by positivity) (by positivity)
    nlinarith
  have e1 : √m / T * (2 * (m + 1) / T) = 2 * √m * (m + 1) / (T : ℝ) ^ 2 := by
    field_simp
  have h1 : √m / T * (2 * (m + 1) / T) ≤ 142578 / 100 * (√m / (m + 1)) := by
    rw [e1, show 142578 / 100 * (√m / (m + 1)) = 142578 / 100 * √m / (m + 1) by ring,
      div_le_div_iff₀ (by positivity) hb0]
    nlinarith [mul_le_mul_of_nonneg_left hb2 hs0]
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

set_option maxHeartbeats 800000 in
/-- EB §1: `|U(jP)| ≥ .019` forces `pX + [2 | r]·4P = 8P·n + τ` with `τ` odd, `|τ| ≤ 300` -/
lemma l13_tau {P x T r p : ℕ} (hP2 : 2000000 ≤ P) (hT : 1 ≤ T) (hT1 : 29968 * P ≤ 100000 * T)
    (hTb : 10 * (8 * P + 1) ≤ 267 * T)
    (hr1 : 1 ≤ r) (hr8 : r ≤ 8) (hp : Odd p) (hx : Odd x) {U y : ℝ} (hU : 19 / 1000 ≤ U)
    (hy : y = (p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ))
    (L3 : 0 < |y - round y| → U ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * |y - round y|) ^ 2)) :
    ∃ n τ : ℤ, Odd τ ∧ |τ| ≤ 300 ∧
      (p : ℤ) * (x : ℤ) ^ 3 + (if r % 2 = 0 then 4 * (P : ℤ) else 0) = 8 * P * n + τ := by
  have hpi := Real.pi_pos
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hP0 : (0 : ℝ) < P := by linarith
  obtain ⟨n, hn⟩ : ∃ n : ℤ, n = round y := ⟨_, rfl⟩
  rw [← hn] at L3
  obtain ⟨τ, hτ⟩ : ∃ τ : ℤ, τ = (p : ℤ) * (x : ℤ) ^ 3 + (if r % 2 = 0 then 4 * (P : ℤ) else 0) - 8 * P * n :=
    ⟨_, rfl⟩
  have hτR : (τ : ℝ) = 8 * P * (y - n) := by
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
    · exact ⟨8 * a * c ^ 3 + 12 * a * c ^ 2 + 6 * a * c + a + 4 * c ^ 3 + 6 * c ^ 2 + 3 * c + 2 * P - 4 * P * n,
        by ring⟩
    · exact ⟨8 * a * c ^ 3 + 12 * a * c ^ 2 + 6 * a * c + a + 4 * c ^ 3 + 6 * c ^ 2 + 3 * c - 4 * P * n,
        by ring⟩
  have hτ0 : τ ≠ 0 := by
    rintro h0; rw [h0] at hτodd; exact (by norm_num : ¬ Odd (0 : ℤ)) hτodd
  have hτR0 : (τ : ℝ) ≠ 0 := by exact_mod_cast hτ0
  have hθ : |y - n| = |(τ : ℝ)| / (8 * P) := by
    rw [show y - n = (τ : ℝ) / (8 * P) by rw [hτR]; field_simp, abs_div,
      abs_of_pos (by positivity : (0 : ℝ) < 8 * P)]
  have hθ0 : 0 < |y - n| := by rw [hθ]; exact div_pos (abs_pos.mpr hτR0) (by positivity)
  have hθ2 : |y - n| ≤ 1 / 2 := by rw [hn]; exact abs_sub_round y
  obtain ⟨θ, hθdef⟩ : ∃ θ : ℝ, θ = |y - n| := ⟨_, rfl⟩
  rw [← hθdef] at L3 hθ hθ0 hθ2
  have hL := L3 hθ0
  have hsin0 : 0 < Real.sin (π * θ) :=
    Real.sin_pos_of_pos_of_lt_pi (mul_pos hpi hθ0) (by nlinarith)
  have hS := pow_pos hsin0 2
  have hTR : (1 : ℝ) ≤ T := by exact_mod_cast hT
  have hTge : (599360 : ℝ) ≤ T := by
    have : 599360 ≤ T := by omega
    exact_mod_cast this
  -- `r^{3/2} ≤ 8·2.8285`
  have hr32 : (r : ℝ) ^ (3 / 2 : ℝ) ≤ 8 * (28285 / 10000) := by
    rw [x3_rpow]
    have hr8R : (r : ℝ) ≤ 8 := by exact_mod_cast hr8
    have hsq : √(r : ℝ) ≤ 28285 / 10000 := by
      have := Real.sqrt_le_sqrt (show (r : ℝ) ≤ (28285 / 10000) ^ 2 by norm_num; linarith)
      rwa [Real.sqrt_sq (by norm_num)] at this
    exact mul_le_mul hr8R hsq (Real.sqrt_nonneg _) (by norm_num)
  -- `T²·sin²(πθ) ≤ 1191`
  have hkey : (T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2 ≤ 1191 := by
    have h1 := hU.trans hL
    rw [le_div_iff₀ (mul_pos (by positivity) hS)] at h1
    nlinarith
  -- first `sin(πθ) ≥ 2θ`, so `θT ≤ 18` and `θ ≤ 1/30000`
  have hj : 2 * θ ≤ Real.sin (π * θ) := by
    have h1 := Real.mul_le_sin (by positivity : 0 ≤ π * θ) (by nlinarith : π * θ ≤ π / 2)
    have e : 2 / π * (π * θ) = 2 * θ := by field_simp [hpi.ne']
    linarith
  have hθT : (θ * T) ^ 2 ≤ 1191 / 4 := by
    have h1 : (2 * θ) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ (by positivity) hj 2
    have h2 := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℝ) ≤ (T : ℝ) ^ 2)
    linarith [show (θ * T) ^ 2 = (T : ℝ) ^ 2 * (2 * θ) ^ 2 / 4 by ring]
  have hθT8 : θ * T ≤ 18 := by
    by_contra hc
    push_neg at hc
    have := pow_lt_pow_left₀ hc (by norm_num) (by norm_num : (2 : ℕ) ≠ 0)
    norm_num at this
    linarith
  have hθs : θ ≤ 1 / 30000 := by
    have := mul_le_mul_of_nonneg_left hTge hθ0.le
    linarith
  -- then `sin(πθ) ≥ 3.14θ`
  have hpθ : 0 < π * θ := mul_pos hpi hθ0
  have hpt : π * θ ≤ 1 / 7500 := by
    have : π * θ ≤ 4 * θ := mul_le_mul_of_nonneg_right (by linarith [Real.pi_le_four]) hθ0.le
    linarith
  have hx2 : (π * θ) ^ 2 ≤ 1 / 50000000 := by
    have := pow_le_pow_left₀ hpθ.le hpt 2
    norm_num at this
    linarith
  have hcube : (π * θ) ^ 3 / 6 ≤ (π * θ) * (1 / 50000000) := by
    have e : (π * θ) ^ 3 = (π * θ) * (π * θ) ^ 2 := by ring
    rw [e]
    nlinarith [mul_le_mul_of_nonneg_left hx2 hpθ.le, mul_nonneg hpθ.le (sq_nonneg (π * θ))]
  have hsg := Real.sin_gt_sub_cube hpθ
  have hpi1 : (31415 / 10000 : ℝ) < π := by have := Real.pi_gt_d4; norm_num at this ⊢; linarith
  have hpi2 : π < (31416 / 10000 : ℝ) := by have := Real.pi_lt_d4; norm_num at this ⊢; linarith
  have hπθ : 31415 / 10000 * θ ≤ π * θ := mul_le_mul_of_nonneg_right hpi1.le hθ0.le
  have hπθ' : π * θ ≤ 31416 / 10000 * θ := mul_le_mul_of_nonneg_right hpi2.le hθ0.le
  have h314 : 314 / 100 * θ ≤ Real.sin (π * θ) := by linarith
  -- `τ² = (8Pθ)² ≤ 26.7²·1191/3.14² < 300²`
  have h8P : 8 * (P : ℝ) ≤ 267 / 10 * T := by
    have : 10 * (8 * P) ≤ 267 * T := by omega
    have : (10 : ℝ) * (8 * P) ≤ 267 * T := by exact_mod_cast this
    linarith
  have hτθ : |(τ : ℝ)| = 8 * P * θ := by
    rw [hθ]; field_simp
  have hT314 : 24649 / 2500 * (θ * T) ^ 2 ≤ 1191 := by
    have h1 : (314 / 100 * θ) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ (by positivity) h314 2
    have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg (T : ℝ))
    linarith [show 24649 / 2500 * (θ * T) ^ 2 = (T : ℝ) ^ 2 * (314 / 100 * θ) ^ 2 by ring]
  have hτ2 : (τ : ℝ) ^ 2 < 300 ^ 2 := by
    have e : (τ : ℝ) ^ 2 = (8 * P * θ) ^ 2 := by rw [← hτθ, sq_abs]
    rw [e]
    have h1 : (8 * P * θ) ^ 2 ≤ (267 / 10 * T * θ) ^ 2 :=
      pow_le_pow_left₀ (by positivity) (mul_le_mul_of_nonneg_right h8P hθ0.le) 2
    have k1 : (267 / 10 * T * θ) ^ 2 = 71289 / 100 * (θ * T) ^ 2 := by ring
    rw [k1] at h1
    norm_num
    linarith
  have hτ2' : τ ^ 2 < 300 ^ 2 := by
    have h' : ((τ ^ 2 : ℤ) : ℝ) < ((300 ^ 2 : ℤ) : ℝ) := by push_cast; linarith
    exact Int.cast_lt.mp h'
  refine ⟨n, τ, hτodd, (abs_lt_of_sq_lt_sq hτ2' (by norm_num)).le, ?_⟩
  rw [hτ]; ring

/-- dividing out `gcd(q, A)` (EB: "In I reduce by the odd gcd") -/
lemma l13_reduce {P q : ℕ} (hq : Odd q) (hq15 : q ≤ 15) {A₀ τ X : ℤ} (hA : Odd A₀) (hτ : Odd τ)
    (hτ1 : |τ| ≤ 300) (h : (q : ℤ) * X = 4 * P * A₀ + τ) :
    ∃ (q' : ℕ) (A τ' : ℤ), Odd q' ∧ q' ≤ 15 ∧ Odd A ∧ Int.gcd A q' = 1 ∧ Odd τ' ∧
      |τ'| ≤ 300 ∧ (q' : ℤ) * X = 4 * P * A + τ' := by
  obtain ⟨k, hk⟩ := hq
  have hq0 : (q : ℤ) ≠ 0 := by rw [hk]; push_cast; omega
  obtain ⟨g, A', n', hg0, hco, hA', hn'⟩ :=
    Int.exists_gcd_one' (m := A₀) (n := (q : ℤ)) (Int.gcd_pos_of_ne_zero_right _ hq0)
  have hgZ : (1 : ℤ) ≤ g := by exact_mod_cast hg0
  have hqZ : (q : ℤ) = 2 * k + 1 := by rw [hk]; push_cast; ring
  have hn0 : 0 < n' := by
    by_contra hc; push_neg at hc
    have : n' * (g : ℤ) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hc (by omega)
    have hk0 : (0 : ℤ) ≤ k := by positivity
    linarith
  have hnq : n' ≤ q := by
    rw [hn']; nlinarith
  have hoddn : Odd n' := (Int.odd_mul.1 (show Odd (n' * (g : ℤ)) by rw [← hn', hqZ]; exact ⟨k, rfl⟩)).1
  have hoddA : Odd A' := (Int.odd_mul.1 (show Odd (A' * (g : ℤ)) by rw [← hA']; exact hA)).1
  -- `τ = g·τ'`
  have hτg : τ = (n' * X - 4 * P * A') * g := by
    rw [hA', hn'] at h; linear_combination -h
  have hoddτ : Odd (n' * X - 4 * P * A') := (Int.odd_mul.1 (show Odd ((n' * X - 4 * P * A') * g) by
    rw [← hτg]; exact hτ)).1
  have habs : |n' * X - 4 * P * A'| ≤ 300 := by
    rw [hτg, abs_mul, abs_of_pos (by omega : (0 : ℤ) < g)] at hτ1
    nlinarith [abs_nonneg (n' * X - 4 * P * A')]
  refine ⟨n'.toNat, A', n' * X - 4 * P * A', ?_, ?_, hoddA, ?_, hoddτ, habs, ?_⟩
  · obtain ⟨c, hc⟩ := hoddn
    exact Nat.odd_iff.2 (by omega)
  · omega
  · rw [Int.toNat_of_nonneg hn0.le]; exact hco
  · rw [Int.toNat_of_nonneg hn0.le]; ring

/-- `|U(jP)| ≥ .019` for some `1 ≤ j ≤ 15` gives case I or case II -/
lemma l13_jcase {P x T : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 1 ≤ T)
    (hT1 : 29968 * P ≤ 100000 * T) (hTb : 10 * (8 * P + 1) ≤ 267 * T) (k₀ : ℤ) {j : ℕ} (hj1 : 1 ≤ j)
    (hj15 : j ≤ 15) (hU : 19 / 1000 ≤ ‖Ucube (8 * P) x T k₀ ((j * P : ℕ) : ℤ)‖) :
    (∃ (q : ℕ) (A τ : ℤ), Odd q ∧ q ≤ 15 ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 300 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 300 ∧ (x : ℤ) ^ 3 = 8 * P * A + τ) := by
  have hP0 := hP.pos
  have hxo : Odd x := Nat.not_even_iff_odd.mp hod
  have hjP : j * P ≤ 15 * P := Nat.mul_le_mul_right P hj15
  have hjP1 : 1 ≤ j * P := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have hg : Nat.gcd (8 * P) (j * P) = Nat.gcd 8 j * P := Nat.gcd_mul_right 8 P j
  have hc8 : Nat.Coprime 8 (x ^ 3) := by
    have h2 : Nat.Coprime 2 x := (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr
      (fun hd => hod (even_iff_two_dvd.mpr hd))
    have := Nat.Coprime.pow 3 3 h2
    simpa using this
  have hpeq : j / Nat.gcd 8 j = j * P / Nat.gcd (8 * P) (j * P) := by
    rw [hg, Nat.mul_div_mul_right _ _ hP0]
  have heeq : 1 = Nat.gcd (8 * P / Nat.gcd (8 * P) (j * P)) (x ^ 3) := by
    rw [hg, Nat.mul_div_mul_right _ _ hP0]
    exact Eq.symm (Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left 8 j)) hc8)
  have hreq : 8 / Nat.gcd 8 j = 8 * P / Nat.gcd (8 * P) (j * P) / 1 := by
    rw [Nat.div_one, hg, Nat.mul_div_mul_right _ _ hP0]
  have L3 := o1_L3 (m := 8 * P) (x := x) (T := T) (h := j * P) (by omega) hx1 hT k₀ hjP1 (by omega)
    hpeq heeq hreq
  have hfacts : (8 / Nat.gcd 8 j = 1 ∧ j / Nat.gcd 8 j = 1) ∨
      ((8 / Nat.gcd 8 j = 2 ∨ 8 / Nat.gcd 8 j = 4 ∨ 8 / Nat.gcd 8 j = 8) ∧
        (j / Nat.gcd 8 j) % 2 = 1 ∧ j / Nat.gcd 8 j ≤ 15) := by
    interval_cases j <;> decide
  generalize 8 / Nat.gcd 8 j = r at L3 hfacts
  generalize j / Nat.gcd 8 j = p at L3 hfacts
  rcases hfacts with ⟨rfl, rfl⟩ | ⟨hr, hp, hp15⟩
  · obtain ⟨n, τ, hτo, hτ1, he⟩ := l13_tau hP2 hT hT1 hTb le_rfl (by norm_num) (by decide) hxo hU rfl L3
    right
    refine ⟨n, τ, hτo, hτ1, ?_⟩
    norm_num at he
    linear_combination he
  · have hr18 : 1 ≤ r ∧ r ≤ 8 := by omega
    have hpo : Odd p := Nat.odd_iff.2 hp
    obtain ⟨n, τ, hτo, hτ1, he⟩ := l13_tau hP2 hT hT1 hTb hr18.1 hr18.2 hpo hxo hU rfl L3
    have hr2 : r % 2 = 0 := by omega
    rw [if_pos hr2] at he
    have hA : Odd (2 * n - 1) := ⟨n - 1, by ring⟩
    have he' : (p : ℤ) * (x : ℤ) ^ 3 = 4 * P * (2 * n - 1) + τ := by linear_combination he
    left
    exact l13_reduce hpo hp15 hA hτo hτ1 he'

/-! ## Assembly -/

lemma l13_finish {P x E T : ℕ} {ε A lo hi k₀ a₀ : ℤ} (hP : P.Prime)
    (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hod : ¬ Even x) (hε : ε = 1 ∨ ε = -1)
    (W : Lumen.Address.Window (8 * P) x E ε A lo hi) (hE13 : 13 ≤ E) (hT : 1 ≤ T)
    (hT1 : 29968 * P ≤ 100000 * T) (hTb : 10 * (8 * P + 1) ≤ 267 * T) (hTP : T ≤ P)
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) (ha : A ≤ a₀ - T + 1) (ha' : a₀ + T - 1 ≤ A + E - 5) :
    (∃ (q : ℕ) (A τ : ℤ), Odd q ∧ q ≤ 15 ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 300 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 300 ∧ (x : ℤ) ^ 3 = 8 * P * A + τ) := by
  by_contra hno
  have hsmall : ∀ j : ℕ, 1 ≤ j → j ≤ 15 → ‖Ucube (8 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ < 19 / 1000 := by
    intro j h1 h15
    by_contra hc
    push_neg at hc
    exact hno (l13_jcase hP hP2 hx1 hod hT hT1 hTb k₀ h1 h15 hc)
  have hP0 := hP.pos
  have hm : 2 ≤ 8 * P := by omega
  -- `P ∤ x` by the square period
  have hPx : ¬ P ∣ x := by
    intro hPx
    have hg := W.g_bound (by omega)
    have hPg : P ∣ gN (8 * P) x := Nat.dvd_gcd (dvd_mul_left P 8) (dvd_pow hPx (by norm_num))
    have hg0 : 0 < gN (8 * P) x := Nat.gcd_pos_of_pos_left _ (by omega)
    have h1 := Nat.le_of_dvd hg0 hPg
    have h2 : P * (E - 4) ≤ 8 * P := le_trans (Nat.mul_le_mul_right _ h1) hg
    have h3 : 9 * P ≤ P * (E - 4) := by
      have : 9 ≤ E - 4 := by omega
      calc 9 * P = P * 9 := by ring
        _ ≤ P * (E - 4) := Nat.mul_le_mul_left P this
    omega
  obtain ⟨S, v, hSs, hv, hV1, hmass⟩ := median_mass hm hx1 hxm hε W hT ha ha'
  have hS : ∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5 := fun a h =>
    ⟨by linarith [(hSs a h).1], by linarith [(hSs a h).2]⟩
  have hc := cert1 hm W hT hlo hhi S hS v hv hV1.le
  rw [hV1] at hc
  have hH : ∀ h ∈ (Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0),
      h ≠ 0 ∧ -2 * ((8 * P : ℕ) : ℤ) < h ∧ h < 2 * ((8 * P : ℕ) : ℤ) := by
    intro h hh
    rw [mem_filter, mem_Ioo] at hh
    exact ⟨hh.2, hh.1.1, hh.1.2⟩
  rw [← Finset.sum_filter_add_sum_filter_not _ (fun h => (P : ℤ) ∣ h)] at hc
  have h1 := l13_part1 hP hP2 hx1 hPx hT hTP k₀ ε S v hmass _ hH
  have h2 := l13_part2 hP2 k₀ ε S v hv hV1 hsmall _ hH
  obtain ⟨h3, h4⟩ := l13_scalar hP2 hTb
  linarith

/-- O1 `odd_class8` (EB §1 to "either I or II"): an odd digit with an end `≥ E8 P` lies in case I or case II -/
theorem odd_class8 {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hod : ¬ Even x)
    (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    (∃ (q : ℕ) (A τ : ℤ), Odd q ∧ q ≤ 15 ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 300 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 300 ∧ (x : ℤ) ^ 3 = 8 * P * A + τ) := by
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  set E := E8 P with hEdef
  have hE13 : 13 ≤ E := by omega
  have hT1 : 29968 * P ≤ 100000 * ((E - 5) / 2) := by omega
  have hTb : 10 * (8 * P + 1) ≤ 267 * ((E - 5) / 2) := by omega
  have hTP : (E - 5) / 2 ≤ P := by omega
  have hT : 1 ≤ (E - 5) / 2 := by omega
  have hm : 2 ≤ 8 * P := by omega
  rcases hend with hJ | hK
  · have W := Lumen.Address.low hm hx1 hxm hJ
    exact l13_finish hP hP2 hx1 hxm hod (Or.inr rfl) W hE13 hT hT1 hTb hTP
      (k₀ := -(((E - 5) / 2 : ℕ) : ℤ)) (a₀ := (((E - 5) / 2 : ℕ) : ℤ) + 2)
      (by omega) (by omega) (by omega) (by omega)
  · have W := Lumen.Address.high hm hx1 hxm (by omega) hK
    exact l13_finish hP hP2 hx1 hxm hod (Or.inl rfl) W hE13 hT hT1 hTb hTP
      (k₀ := (((E - 5) / 2 : ℕ) : ℤ) + 1) (a₀ := (((E - 5) / 2 : ℕ) : ℤ))
      (by omega) (by omega) (by omega) (by omega)

end F12S.R11
