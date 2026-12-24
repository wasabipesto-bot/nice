import R10Defs
import R10X3Gauss
import R10X1Cert
import R10X2Median
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# Round 10, leg L8: E1 `even_class` (F §2 to (3), FB §1)

An even digit `x = 2y` of base `4P + 1` with an end `≥ Eeven P` gives the windows of XII5 (`Window.high`/`low`),
`T = ⌊(E − 5)/2⌋` (so `P/4 < T < P`). The certificate (1) (X1) with the median weights (X2) and XII5 Lemma 8 (X3):
- at `P ∤ h`, `r ≥ P > T` so `|U(h)| ≤ √m/T`, total cost `≤ 2b√m/T² + 8/b³ < .15`;
- the fourteen `h = ±jP` (`1 ≤ j ≤ 7`) carry `2W ≤ 1`, `|V| ≤ 1`; if all `|U(jP)| < .05` the right side of (1) is
  `< .15 + .35 < 1/2`, a contradiction;
- so some `|U(jP)| = D_T(jy³/(2P)) ≥ .05` (`r = 1`), whence `‖jy³/(2P)‖ ≤ √20/(3.14T)` and `jy³ = 2Pn + t₀`,
  `t₀² < 169`; divide by `gcd(n, j)`.

(Constants: this proof uses the cruder `√m` in place of the text's `√P` at `P ∤ h`; the margin `.128 + .35 + .001 < .5`
still holds, so the statement is the frozen one.)

X1 (`cert1`) and X2 (`median_mass`) enter as explicit hypotheses `e1_X1`, `e1_X2` (their frozen types) in
`even_class_of`; X3 (`lemma8`) is imported. Legs L2, L3, L4 are DONE, so `even_class` (the frozen E1) is
discharged at the end from `cert1` and `median_mass`.
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

set_option maxRecDepth 100000

/-- the frozen type of X1 `cert1` (discharged by leg L2) -/
abbrev e1_X1 : Prop := ∀ {m x E : ℕ} {ε A lo hi : ℤ}, 2 ≤ m → Window m x E ε A lo hi → ∀ {T : ℕ}, 1 ≤ T →
    ∀ {k₀ : ℤ}, lo ≤ k₀ - T + 1 → k₀ + T - 1 ≤ hi →
    ∀ (S : Finset ℤ), (∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5) → ∀ (v : ℤ → ℝ), (∀ a, 0 ≤ v a) →
    ∑ a ∈ S, v a ≤ 1 →
    (∑ a ∈ S, v a) / 2 ≤
      (∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖) + 8 / ((m : ℝ) + 1) ^ 3

/-- the frozen type of X2 `median_mass` (discharged by leg L3) -/
abbrev e1_X2 : Prop := ∀ {m x E : ℕ} {ε A lo hi : ℤ}, 2 ≤ m → 1 ≤ x → x < m → (ε = 1 ∨ ε = -1) →
    Window m x E ε A lo hi → ∀ {T : ℕ}, 1 ≤ T → ∀ {a₀ : ℤ}, A ≤ a₀ - T + 1 → a₀ + T - 1 ≤ A + E - 5 →
    ∃ (S : Finset ℤ) (v : ℤ → ℝ), (∀ a ∈ S, a₀ - T + 1 ≤ a ∧ a ≤ a₀ + T - 1) ∧ (∀ a, 0 ≤ v a) ∧
      ∑ a ∈ S, v a = 1 ∧
      ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v h‖ ≤ 2 * ((m : ℝ) + 1) / T

/-! ## Scalar facts -/

theorem e1_Fmin_nonneg (t : ℝ) : 0 ≤ Fmin t := by
  unfold Fmin
  split_ifs with h
  · have hπ := Real.pi_pos
    have ht0 := abs_nonneg t
    have h1 : Real.sin (π * |t|) = - Real.sin (π * (2 - |t|)) := by
      rw [show π * (2 - |t|) = 2 * π - π * |t| by ring, Real.sin_two_pi_sub]
      ring
    have h2 : Real.sin (π * (2 - |t|)) ≤ π * (2 - |t|) := Real.sin_le (by nlinarith)
    have h3 : -(2 - |t|) ≤ Real.sin (π * |t|) / π := by
      rw [le_div_iff₀ hπ]
      nlinarith
    apply div_nonneg _ (by norm_num)
    linarith
  · exact le_refl _

theorem e1_Fmin_le (t : ℝ) : Fmin t ≤ 1 / 2 := by
  unfold Fmin
  split_ifs with h
  · have hπ := Real.pi_pos
    have h2 : Real.sin (π * |t|) ≤ π * |t| := Real.sin_le (by positivity)
    have h3 : Real.sin (π * |t|) / π ≤ |t| := by
      rw [div_le_iff₀ hπ]
      linarith
    rw [div_le_iff₀ (by norm_num)]
    linarith
  · norm_num

theorem e1_Fmin_zero {t : ℝ} (h : 2 < |t|) : Fmin t = 0 := by
  unfold Fmin
  rw [if_neg (by linarith)]

theorem e1_norm_eX (t : ℝ) : ‖eX t‖ = 1 := by
  unfold eX
  rw [Complex.norm_exp]
  simp

theorem e1_V_le (m x : ℕ) (ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a) (h : ℤ) :
    ‖Vsq m x ε S v h‖ ≤ ∑ a ∈ S, v a := by
  unfold Vsq
  refine (norm_sum_le _ _).trans (le_of_eq (Finset.sum_congr rfl fun a _ => ?_))
  rw [norm_mul, e1_norm_eX, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hv a)]

theorem e1_U_neg (m x T : ℕ) (k₀ h : ℤ) : ‖Ucube m x T k₀ (-h)‖ = ‖Ucube m x T k₀ h‖ := by
  have : Ucube m x T k₀ (-h) = (starRingEnd ℂ) (Ucube m x T k₀ h) := by
    unfold Ucube
    rw [map_sum]
    refine Finset.sum_congr rfl fun κ _ => ?_
    rw [map_mul, Complex.conj_ofReal]
    congr 1
    unfold eX
    rw [← Complex.exp_conj]
    congr 1
    simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, map_ofNat]
    push_cast
    ring
  rw [this, Complex.norm_conj]

/-- `D_T(z) ≥ 1/20` forces `‖z‖² ≤ 20/(3.14 T)²` (the two-step sine bound of F §1) -/
theorem e1_near {T : ℕ} (hT : 1000000 ≤ T) (z : ℝ) (hs : Real.sin (π * z) ≠ 0) (hD : 1 / 20 ≤ DT T z) :
    (z - round z) ^ 2 ≤ 20 / (3.14 ^ 2 * (T : ℝ) ^ 2) := by
  have hT' : (1000000 : ℝ) ≤ T := by exact_mod_cast hT
  have hTpos : (0 : ℝ) < T := by linarith
  have hπ := Real.pi_pos
  have hπ1 := Real.pi_gt_d4
  have hπ2 := Real.pi_lt_d2
  obtain ⟨θ, hθ⟩ : ∃ θ, θ = |z - round z| := ⟨_, rfl⟩
  have hθ0 : 0 ≤ θ := hθ ▸ abs_nonneg _
  have hθ1 : θ ≤ 1 / 2 := hθ ▸ abs_sub_round z
  have ha : Real.sin (π * θ) ^ 2 = Real.sin (π * (z - round z)) ^ 2 := by
    rw [hθ]
    rcases abs_choice (z - round z) with h | h
    · rw [h]
    · rw [h, mul_neg, Real.sin_neg, neg_sq]
  have hsq : Real.sin (π * z) ^ 2 = Real.sin (π * θ) ^ 2 := by
    have hc := Real.sin_sq_add_cos_sq ((round z : ℝ) * π)
    rw [Real.sin_int_mul_pi] at hc
    rw [ha, show π * z = π * (z - round z) + (round z : ℝ) * π by ring, Real.sin_add, Real.sin_int_mul_pi]
    linear_combination (Real.sin (π * (z - round z))) ^ 2 * hc
  have hspos : 0 < Real.sin (π * z) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hs))
  have hDT : DT T z ≤ 1 / ((T : ℝ) ^ 2 * Real.sin (π * z) ^ 2) := by
    unfold DT
    rw [if_neg hs, div_pow, mul_pow]
    gcongr
    exact Real.sin_sq_le_one _
  have h20 : (T : ℝ) ^ 2 * Real.sin (π * z) ^ 2 ≤ 20 := by
    have h := hD.trans hDT
    rw [div_le_div_iff₀ (by norm_num) (by positivity)] at h
    linarith
  rw [hsq] at h20 hspos
  have hπθ : π * θ ≤ π / 2 := by
    have := mul_le_mul_of_nonneg_left hθ1 hπ.le
    linarith
  have hJ : 2 / π * (π * θ) ≤ Real.sin (π * θ) := Real.mul_le_sin (by positivity) hπθ
  have hJ' : 2 * θ ≤ Real.sin (π * θ) := by
    have he : 2 / π * (π * θ) = 2 * θ := by field_simp
    linarith
  have hT2 : (1000000 : ℝ) ^ 2 ≤ (T : ℝ) ^ 2 := pow_le_pow_left₀ (by norm_num) hT' 2
  have hθs : (T : ℝ) ^ 2 * (2 * θ) ^ 2 ≤ 20 := by
    have h1 : (2 * θ) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ (by positivity) hJ' 2
    have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg (T : ℝ))
    linarith
  have hθsmall : θ < 1 / 1000 := by
    by_contra hc
    push Not at hc
    have h1 : (2 * (1 / 1000) : ℝ) ^ 2 ≤ (2 * θ) ^ 2 := pow_le_pow_left₀ (by norm_num) (by linarith) 2
    have h2 := mul_le_mul hT2 h1 (by norm_num) (sq_nonneg _)
    norm_num at h2
    linarith
  have hθpos : 0 < θ := by
    rcases hθ0.lt_or_eq with h | h
    · exact h
    · exfalso
      rw [← h, mul_zero, Real.sin_zero] at hspos
      norm_num at hspos
  set y := π * θ with hy
  have hy0 : 0 < y := by positivity
  have hy1 : y < 0.00315 := by
    have h1 := mul_lt_mul_of_pos_right hπ2 hθpos
    have h2 : (3.15 : ℝ) * θ < 3.15 * (1 / 1000) := mul_lt_mul_of_pos_left hθsmall (by norm_num)
    rw [hy]
    norm_num at h2 ⊢
    linarith
  have hy2 : 3.1415 * θ ≤ y := mul_le_mul_of_nonneg_right hπ1.le hθ0
  have hcube := Real.sin_gt_sub_cube hy0
  have hyy : y ^ 2 ≤ 0.00315 ^ 2 := pow_le_pow_left₀ hy0.le hy1.le 2
  have hy3 : y ^ 3 ≤ y * 0.00315 ^ 2 := by
    have := mul_le_mul_of_nonneg_left hyy hy0.le
    have e : y ^ 3 = y * y ^ 2 := by ring
    linarith
  have hs314 : 3.14 * θ ≤ Real.sin y := by
    norm_num at hy3 hy2 ⊢
    linarith
  have hfin : (T : ℝ) ^ 2 * (3.14 * θ) ^ 2 ≤ 20 := by
    have h1 : (3.14 * θ) ^ 2 ≤ Real.sin y ^ 2 := pow_le_pow_left₀ (by positivity) hs314 2
    have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg (T : ℝ))
    linarith
  rw [show (z - round z) ^ 2 = θ ^ 2 by rw [hθ, sq_abs], le_div_iff₀ (by positivity)]
  have e : θ ^ 2 * (3.14 ^ 2 * (T : ℝ) ^ 2) = (T : ℝ) ^ 2 * (3.14 * θ) ^ 2 := by ring
  linarith

/-! ## Frequencies -/

/-- at `P ∤ k`, the denominator `r` of XII5 Lemma 8 is a multiple of `P`, so `|U(k)| ≤ √m/T` -/
theorem e1_nondiv {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hPx : ¬ P ∣ x) (hT1 : 1 ≤ T) (hTP : T < P)
    (k₀ : ℤ) {k : ℕ} (hk1 : 1 ≤ k) (hk2 : k ≤ 2 * (4 * P) - 1) (hPk : ¬ P ∣ k) :
    ‖Ucube (4 * P) x T k₀ k‖ ≤ √((4 * P : ℕ) : ℝ) / T := by
  have hP2 := hP.two_le
  have h8 := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT1 k₀ (h := k) hk1 hk2
  dsimp only at h8
  obtain ⟨-, h2, -, -⟩ := h8
  set g := Nat.gcd (4 * P) k with hg
  set ℓ := 4 * P / g with hℓ
  set e := Nat.gcd ℓ (x ^ 3) with he
  set r := ℓ / e with hr
  have hℓg : ℓ * g = 4 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hre : r * e = ℓ := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hPℓ : P ∣ ℓ := by
    have : P ∣ ℓ * g := hℓg ▸ dvd_mul_left P 4
    rcases (Nat.Prime.dvd_mul hP).mp this with h | h
    · exact h
    · exact absurd (h.trans (Nat.gcd_dvd_right _ _)) hPk
  have hPe : ¬ P ∣ e := fun h => hPx (hP.dvd_of_dvd_pow (h.trans (Nat.gcd_dvd_right _ _)))
  have hPr : P ∣ r := by
    have : P ∣ r * e := hre ▸ hPℓ
    rcases (Nat.Prime.dvd_mul hP).mp this with h | h
    · exact h
    · exact absurd h hPe
  have hℓpos : 0 < ℓ := by
    rcases Nat.eq_zero_or_pos ℓ with h | h
    · rw [h, zero_mul] at hℓg; omega
    · exact h
  have hrpos : 0 < r := by
    rcases Nat.eq_zero_or_pos r with h | h
    · rw [h, zero_mul] at hre; omega
    · exact h
  have hgpos : 0 < g := Nat.gcd_pos_of_pos_left _ (by omega)
  have hepos : 0 < e := Nat.gcd_pos_of_pos_left _ hℓpos
  have hrP : P ≤ r := Nat.le_of_dvd hrpos hPr
  have hrm : r ≤ 4 * P := by
    calc r ≤ r * e := Nat.le_mul_of_pos_right _ hepos
      _ = ℓ := hre
      _ ≤ ℓ * g := Nat.le_mul_of_pos_right _ hgpos
      _ = 4 * P := hℓg
  refine (h2 (by omega)).trans ?_
  gcongr

/-- at `k = jP`, `1 ≤ j ≤ 7`, and `x` even, `r = 1` and `|U| = D_T(k x³/m²)` -/
theorem e1_div {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hev : Even x) (hT1 : 1 ≤ T) (k₀ : ℤ) {j : ℕ}
    (hj1 : 1 ≤ j) (hj7 : j ≤ 7) :
    ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ =
      DT T (((j * P : ℕ) : ℝ) * (x : ℝ) ^ 3 / ((4 * P : ℕ) : ℝ) ^ 2) := by
  have hP2 := hP.two_le
  have hk1 : 1 ≤ j * P := by nlinarith
  have hk2 : j * P ≤ 2 * (4 * P) - 1 := by
    have : j * P ≤ 7 * P := Nat.mul_le_mul_right _ hj7
    omega
  have h8 := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT1 k₀ (h := j * P) hk1 hk2
  dsimp only at h8
  obtain ⟨-, -, -, h4⟩ := h8
  apply h4
  set g := Nat.gcd (4 * P) (j * P) with hg
  set ℓ := 4 * P / g with hℓ
  have hℓg : ℓ * g = 4 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hPg : P ∣ g := Nat.dvd_gcd (dvd_mul_left P 4) (dvd_mul_left P j)
  obtain ⟨c, hc⟩ := hPg
  have hℓc : ℓ * c = 4 := by
    apply Nat.eq_of_mul_eq_mul_right hP.pos
    rw [← hℓg, hc]
    ring
  have hℓpos : 0 < ℓ := by
    rcases Nat.eq_zero_or_pos ℓ with h | h
    · rw [h, zero_mul] at hℓc; omega
    · exact h
  have h4x : 4 ∣ x ^ 3 := by
    obtain ⟨y, hy⟩ := hev
    exact ⟨2 * y ^ 3, by rw [hy]; ring⟩
  have hℓx : ℓ ∣ x ^ 3 := (Dvd.intro c hℓc).trans h4x
  rw [Nat.gcd_eq_left hℓx, Nat.div_self hℓpos]

/-! ## The class (3) -/

/-- the scalar inequality `2b√m/T² ≤ .14` with `u = √m ≥ 4000`, `m < 16T` -/
theorem e1_numeric {u T : ℝ} (hu0 : 0 ≤ u) (hu2 : 16000000 ≤ u ^ 2) (hT : 0 < T) (hT16 : u ^ 2 < 16 * T) :
    (u / T) * (2 * (u ^ 2 + 1) / T) ≤ 14 / 100 := by
  have hu4 : 4000 ≤ u := by
    by_contra hc
    push Not at hc
    have := mul_lt_mul'' hc hc hu0 hu0
    nlinarith
  have hT2 : u ^ 4 < 256 * T ^ 2 := by
    have h2 : (u ^ 2) ^ 2 < (16 * T) ^ 2 := pow_lt_pow_left₀ hT16 (by positivity) two_ne_zero
    have e1 : (u ^ 2) ^ 2 = u ^ 4 := by ring
    have e2 : (16 * T) ^ 2 = 256 * T ^ 2 := by ring
    linarith
  have h1 : 4000 * u ^ 3 ≤ u ^ 4 := by
    have := mul_le_mul_of_nonneg_right hu4 (pow_nonneg hu0 3)
    have e : u * u ^ 3 = u ^ 4 := by ring
    linarith
  have h2 : 16000000 * u ≤ u ^ 3 := by
    have := mul_le_mul_of_nonneg_left hu2 hu0
    have e : u * u ^ 2 = u ^ 3 := by ring
    linarith
  rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) (by norm_num)]
  have e : u * (2 * (u ^ 2 + 1)) * 100 = 200 * u ^ 3 + 200 * u := by ring
  have e' : 14 * (T * T) = 14 * T ^ 2 := by ring
  rw [e, e']
  linarith

/-- E1 against the frozen types of X1 and X2, for a window with its cube interval -/
theorem e1_core (hX1 : e1_X1) (hX2 : e1_X2) {P x T : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x)
    (hxm : x < 4 * P) (hev : Even x) (hTdef : T = (Eeven P - 5) / 2) {ε A lo hi k₀ : ℤ}
    (hε : ε = 1 ∨ ε = -1) (hW : Window (4 * P) x (Eeven P) ε A lo hi)
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) :
    ∃ (q : ℕ) (a t : ℤ), 1 ≤ q ∧ q ≤ 7 ∧ t ≠ 0 ∧ |t| ≤ 12 ∧ Int.gcd a q = 1 ∧
      (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t := by
  have hE : Eeven P = (P + 1) / 2 + 140 := rfl
  have hT1 : 1 ≤ T := by omega
  have hT6 : 1000000 ≤ T := by omega
  have hTP : T < P := by omega
  have h4T : P < 4 * T := by omega
  have h2T : 2 * T ≤ Eeven P - 5 := by omega
  -- `P ∤ x` by the square period
  have hPx : ¬ P ∣ x := by
    intro hd
    have hg := hW.g_bound (by omega : 0 < 4 * P)
    have h1 : P ∣ gN (4 * P) x := by
      unfold gN
      exact Nat.dvd_gcd (dvd_mul_left P 4) (dvd_pow hd two_ne_zero)
    have h2 : 0 < gN (4 * P) x := by
      unfold gN
      exact Nat.gcd_pos_of_pos_left _ (by omega)
    have h3 := Nat.le_of_dvd h2 h1
    have h5 : 5 ≤ Eeven P - 4 := by omega
    have h6 : P * 5 ≤ gN (4 * P) x * (Eeven P - 4) := Nat.mul_le_mul h3 h5
    omega
  -- the median weights and the certificate
  have hA : A ≤ (A + T - 1) - T + 1 := by omega
  have hA' : (A + T - 1) + T - 1 ≤ A + (Eeven P : ℤ) - 5 := by omega
  obtain ⟨S, v, hSr, hv, hsum, hmed⟩ := hX2 (by omega : 2 ≤ 4 * P) hx1 hxm hε hW hT1 hA hA'
  have hcert := hX1 (by omega : 2 ≤ 4 * P) hW hT1 hlo hhi S
    (fun a ha => ⟨by have := (hSr a ha).1; omega, by have := (hSr a ha).2; omega⟩) v hv hsum.le
  rw [hsum] at hcert
  -- the even digit `x = 2y`
  obtain ⟨y, hy⟩ := hev
  have hx2 : x / 2 = y := by omega
  have hxy : x = 2 * y := by omega
  have hPy : ¬ P ∣ y := fun h => hPx (hxy ▸ dvd_mul_of_dvd_right h 2)
  by_cases hj : ∃ j : ℕ, 1 ≤ j ∧ j ≤ 7 ∧ (1 / 20 : ℝ) ≤ ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖
  · obtain ⟨j, hj1, hj7, hU⟩ := hj
    rw [e1_div hP hx1 ⟨y, hy⟩ hT1 k₀ hj1 hj7] at hU
    set z : ℝ := ((j * P : ℕ) : ℝ) * (x : ℝ) ^ 3 / ((4 * P : ℕ) : ℝ) ^ 2 with hzdef
    have hPpos : (0 : ℝ) < P := by exact_mod_cast hP.pos
    have hz : z = (j : ℝ) * (y : ℝ) ^ 3 / (2 * P) := by
      rw [hzdef, hxy]
      push_cast
      field_simp
      ring
    have hJP : ¬ (P : ℤ) ∣ (j : ℤ) * (y : ℤ) ^ 3 := by
      have hPi : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
      intro h
      rcases hPi.dvd_or_dvd h with h | h
      · have := Int.le_of_dvd (by omega) h
        omega
      · exact hPy (Int.natCast_dvd_natCast.mp (hPi.dvd_of_dvd_pow h))
    have hs : Real.sin (π * z) ≠ 0 := by
      intro h0
      obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp h0
      have hzn : z = n := by
        have := Real.pi_pos
        field_simp at hn
        linarith
      rw [hz, div_eq_iff (by positivity)] at hzn
      apply hJP
      refine ⟨2 * n, ?_⟩
      exact_mod_cast (show ((j : ℝ) * (y : ℝ) ^ 3) = (P : ℝ) * (2 * n) by linarith)
    have hnear := e1_near hT6 z hs hU
    set n : ℤ := round z with hn
    set t₀ : ℤ := (j : ℤ) * (y : ℤ) ^ 3 - 2 * P * n with ht₀
    have ht₀r : (t₀ : ℝ) = 2 * P * (z - n) := by
      rw [ht₀, hz]
      push_cast
      field_simp
    have ht₀0 : t₀ ≠ 0 := by
      intro h0
      apply hs
      have : z = n := by
        have h1 : (t₀ : ℝ) = 0 := by exact_mod_cast h0
        rw [ht₀r] at h1
        have : (2 * P : ℝ) ≠ 0 := by positivity
        have := (mul_eq_zero.mp h1).resolve_left this
        linarith
      rw [this, mul_comm]
      exact Real.sin_int_mul_pi n
    have ht₀sq : (t₀ : ℝ) ^ 2 < 169 := by
      have hT0 : (0 : ℝ) < T := by exact_mod_cast (show 0 < T by omega)
      have h4T' : (P : ℝ) < 4 * T := by exact_mod_cast h4T
      have hPT : (P : ℝ) ^ 2 < 16 * (T : ℝ) ^ 2 := by
        have := pow_lt_pow_left₀ h4T' (by positivity) (two_ne_zero)
        linarith [show (4 * (T : ℝ)) ^ 2 = 16 * (T : ℝ) ^ 2 by ring]
      have e : (t₀ : ℝ) ^ 2 = 4 * ((P : ℝ) ^ 2 * (z - n) ^ 2) := by rw [ht₀r]; ring
      have h1 : (z - n) ^ 2 * (3.14 ^ 2 * (T : ℝ) ^ 2) ≤ 20 := by
        rw [le_div_iff₀ (by positivity)] at hnear
        exact hnear
      have h2 := mul_le_mul_of_nonneg_right hPT.le (sq_nonneg (z - n))
      have e2 : (z - n) ^ 2 * (3.14 ^ 2 * (T : ℝ) ^ 2) = 9.8596 * ((T : ℝ) ^ 2 * (z - n) ^ 2) := by ring
      have e3 : 16 * (T : ℝ) ^ 2 * (z - n) ^ 2 = 16 * ((T : ℝ) ^ 2 * (z - n) ^ 2) := by ring
      rw [e]
      linarith
    have ht₀12 : |t₀| ≤ 12 := by
      have h1 : t₀ ^ 2 < 169 := by exact_mod_cast ht₀sq
      by_contra hc
      push Not at hc
      have : (13 : ℤ) ^ 2 ≤ |t₀| ^ 2 := by
        have := pow_le_pow_left₀ (by norm_num) (show (13 : ℤ) ≤ |t₀| by omega) 2
        exact this
      rw [sq_abs] at this
      omega
    -- divide out `gcd(n, j)`
    set J : ℤ := (j : ℤ) with hJ
    have hJ0 : J ≠ 0 := by omega
    set g : ℕ := Int.gcd n J with hg
    have hg0 : 0 < g := Int.gcd_pos_of_ne_zero_right n hJ0
    have hgN : (g : ℤ) ∣ n := by first | exact Int.gcd_dvd_left | exact Int.gcd_dvd_left _ _
    have hgJ : (g : ℤ) ∣ J := by first | exact Int.gcd_dvd_right | exact Int.gcd_dvd_right _ _
    obtain ⟨a, ha⟩ := hgN
    obtain ⟨Q, hQ⟩ := hgJ
    have hg0' : (g : ℤ) ≠ 0 := by exact_mod_cast hg0.ne'
    have hgpos : (0 : ℤ) < g := by exact_mod_cast hg0
    have haN : a = n / g := by rw [ha, Int.mul_ediv_cancel_left _ hg0']
    have hQJ : Q = J / g := by rw [hQ, Int.mul_ediv_cancel_left _ hg0']
    have hcop : Int.gcd a Q = 1 := by
      rw [haN, hQJ]
      exact Int.gcd_div_gcd_div_gcd hg0
    have hQpos : 0 < Q := by
      have : (0 : ℤ) < (g : ℤ) * Q := by rw [← hQ]; omega
      exact pos_of_mul_pos_right this hgpos.le
    have hQ7 : Q ≤ 7 := by
      have : Q ≤ (g : ℤ) * Q := le_mul_of_one_le_left hQpos.le (by omega)
      omega
    set t : ℤ := Q * (y : ℤ) ^ 3 - 2 * P * a with ht
    have ht₀g : t₀ = (g : ℤ) * t := by
      rw [ht₀, ht, hQ, ha]
      ring
    have ht0 : t ≠ 0 := by
      intro h
      rw [h, mul_zero] at ht₀g
      exact ht₀0 ht₀g
    have ht12 : |t| ≤ 12 := by
      have : |t₀| = (g : ℤ) * |t| := by rw [ht₀g, abs_mul, abs_of_pos hgpos]
      have h1 : |t| ≤ (g : ℤ) * |t| := le_mul_of_one_le_left (abs_nonneg _) (by omega)
      omega
    refine ⟨Q.toNat, a, t, by omega, by omega, ht0, ht12, ?_, ?_⟩
    · rw [Int.toNat_of_nonneg hQpos.le]
      exact hcop
    · rw [Int.toNat_of_nonneg hQpos.le, hx2, ht]
      ring
  · exfalso
    have hsmall : ∀ j : ℕ, 1 ≤ j → j ≤ 7 → ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ < 1 / 20 :=
      fun j h1 h7 => lt_of_not_ge (fun h => hj ⟨j, h1, h7, h⟩)
    set m : ℕ := 4 * P with hm
    set b : ℝ := (m : ℝ) + 1 with hb
    have hm0 : (16000000 : ℝ) ≤ (m : ℝ) := by
      rw [hm]; push_cast
      have : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
      linarith
    have hbpos : 0 < b := by rw [hb]; linarith
    have hT0 : (0 : ℝ) < T := by exact_mod_cast (show 0 < T by omega)
    set u : ℝ := √(m : ℝ) with hu
    have hu0 : 0 ≤ u := Real.sqrt_nonneg _
    have hu2 : u ^ 2 = m := Real.sq_sqrt (by linarith)
    set f : ℤ → ℝ := fun h => Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖ with hf
    have hf0 : ∀ h, 0 ≤ f h := fun h => mul_nonneg (e1_Fmin_nonneg _) (norm_nonneg _)
    set Hs : Finset ℤ := (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0) with hHs
    -- termwise bound
    have hterm : ∀ h ∈ Hs, Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤
        (u / T) * f h + (if (P : ℤ) ∣ h then 1 / 40 else 0) := by
      intro h hh
      rw [hHs, Finset.mem_filter, Finset.mem_Ioo] at hh
      obtain ⟨⟨hh1, hh2⟩, hh0⟩ := hh
      set k := h.natAbs with hk
      have hke := Int.natAbs_eq h
      rw [← hk] at hke
      have hUk : ‖Ucube m x T k₀ h‖ = ‖Ucube m x T k₀ k‖ := by
        rcases hke with e | e
        · rw [← e]
        · rw [e, e1_U_neg]
      have hk1 : 1 ≤ k := by rcases hke with e | e <;> omega
      have hk2 : k ≤ 2 * (4 * P) - 1 := by rcases hke with e | e <;> omega
      have hdvd : (P : ℤ) ∣ h ↔ P ∣ k := by
        rw [hk]
        first | exact Int.natCast_dvd | exact Int.ofNat_dvd_left
      have hF0 := e1_Fmin_nonneg ((h : ℝ) / b)
      have hV0 := norm_nonneg (Vsq m x ε S v h)
      have hfh : f h = Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖ := rfl
      by_cases hPh : (P : ℤ) ∣ h
      · rw [if_pos hPh]
        obtain ⟨j, hjk⟩ := hdvd.mp hPh
        have hj1 : 1 ≤ j := by
          rcases Nat.eq_zero_or_pos j with h0 | h0
          · rw [h0, mul_zero] at hjk; omega
          · exact h0
        have hj7 : j ≤ 7 := by
          by_contra hc
          have : P * 8 ≤ P * j := Nat.mul_le_mul_left _ (by omega)
          omega
        have hU : ‖Ucube m x T k₀ h‖ < 1 / 20 := by
          rw [hUk, hjk, mul_comm]
          exact hsmall j hj1 hj7
        have hV1 : ‖Vsq m x ε S v h‖ ≤ 1 := (e1_V_le m x ε S v hv h).trans (le_of_eq hsum)
        have hF1 := e1_Fmin_le ((h : ℝ) / b)
        have hprod : Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤ 1 / 2 * (1 / 20) * 1 :=
          mul_le_mul (mul_le_mul hF1 hU.le (norm_nonneg _) (by norm_num)) hV1 hV0 (by norm_num)
        have : 0 ≤ (u / T) * f h := mul_nonneg (div_nonneg hu0 hT0.le) (hf0 h)
        linarith
      · rw [if_neg hPh, add_zero]
        have hU : ‖Ucube m x T k₀ h‖ ≤ u / T := by
          rw [hUk]
          exact e1_nondiv hP hx1 hPx hT1 hTP k₀ hk1 hk2 (fun hd => hPh (hdvd.mpr hd))
        rw [hfh]
        have h1 := mul_le_mul_of_nonneg_left hU hF0
        have h2 := mul_le_mul_of_nonneg_right h1 hV0
        linarith [show Fmin ((h : ℝ) / b) * (u / T) * ‖Vsq m x ε S v h‖ =
          u / T * (Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖) by ring]
    -- summability of `f` (finite support) and the median mass
    have hfs : Summable f := by
      apply summable_of_ne_finset_zero (s := Finset.Icc (-(3 * (m : ℤ))) (3 * m))
      intro h hns
      rw [Finset.mem_Icc] at hns
      have hh : (3 * (m : ℤ) + 1) ≤ |h| := by
        rw [le_abs]
        by_contra hc
        push Not at hc
        omega
      have hh' : (3 * (m : ℝ) + 1) ≤ |(h : ℝ)| := by
        rw [← Int.cast_abs]
        exact_mod_cast hh
      have : 2 < |(h : ℝ) / b| := by
        rw [abs_div, abs_of_pos hbpos, lt_div_iff₀ hbpos, hb]
        linarith
      simp only [hf, e1_Fmin_zero this, zero_mul]
    have hsumf : ∑ h ∈ Hs, f h ≤ 2 * b / T := by
      have h1 : ∑ h ∈ Hs, f h ≤ ∑' h, f h := by
        first
          | exact hfs.sum_le_tsum Hs (fun h _ => hf0 h)
          | exact sum_le_tsum Hs (fun h _ => hf0 h) hfs
      exact h1.trans hmed
    -- the count of multiples of `P`
    have hcard : ((Hs.filter (fun h => (P : ℤ) ∣ h)).card : ℝ) ≤ 14 := by
      have hsub : Hs.filter (fun h => (P : ℤ) ∣ h) ⊆
          ((Finset.Icc (-7 : ℤ) 7).erase 0).image (fun c => (P : ℤ) * c) := by
        intro h hh
        rw [Finset.mem_filter, hHs, Finset.mem_filter, Finset.mem_Ioo] at hh
        obtain ⟨⟨⟨hh1, hh2⟩, hh0⟩, ⟨c, hc⟩⟩ := hh
        rw [Finset.mem_image]
        refine ⟨c, ?_, hc.symm⟩
        have hPpos : (0 : ℤ) < P := by exact_mod_cast hP.pos
        rw [Finset.mem_erase, Finset.mem_Icc]
        refine ⟨?_, ?_, ?_⟩
        · rintro rfl
          rw [mul_zero] at hc
          exact hh0 hc
        · by_contra hcon
          push Not at hcon
          have : (P : ℤ) * c ≤ (P : ℤ) * (-8) := by
            apply mul_le_mul_of_nonneg_left (by omega) hPpos.le
          rw [hm] at hh1
          push_cast at hh1
          omega
        · by_contra hcon
          push Not at hcon
          have : (P : ℤ) * 8 ≤ (P : ℤ) * c := by
            apply mul_le_mul_of_nonneg_left (by omega) hPpos.le
          rw [hm] at hh2
          push_cast at hh2
          omega
      have h1 := (Finset.card_le_card hsub).trans Finset.card_image_le
      have h2 : ((Finset.Icc (-7 : ℤ) 7).erase 0).card = 14 := by decide
      rw [h2] at h1
      exact_mod_cast h1
    -- assemble
    have hS1 : ∑ h ∈ Hs, Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤
        (u / T) * (2 * b / T) + 14 / 40 := by
      refine (Finset.sum_le_sum hterm).trans ?_
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
      have h1 := mul_le_mul_of_nonneg_left hsumf (div_nonneg hu0 hT0.le)
      have h2 := mul_le_mul_of_nonneg_right hcard (show (0 : ℝ) ≤ 1 / 40 by norm_num)
      linarith
    -- the scalar inequality `2b√m/T² + 8/b³ < .15`
    have hmT : (m : ℝ) < 16 * T := by
      rw [hm]; push_cast
      have : (P : ℝ) < 4 * T := by exact_mod_cast h4T
      linarith
    have hmain : (u / T) * (2 * b / T) ≤ 14 / 100 := by
      rw [hb, ← hu2]
      exact e1_numeric hu0 (by rw [hu2]; exact hm0) hT0 (by rw [hu2]; exact hmT)
    have hb3 : 8 / b ^ 3 ≤ 1 / 1000 := by
      have h20 : (20 : ℝ) ≤ b := by rw [hb]; linarith
      have : (20 : ℝ) ^ 3 ≤ b ^ 3 := pow_le_pow_left₀ (by norm_num) h20 3
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]
      linarith
    have hc' : (1 : ℝ) / 2 ≤ (u / T) * (2 * b / T) + 14 / 40 + 8 / b ^ 3 := by
      linarith
    linarith

/-- E1 `even_class` against the frozen types of X1 (`cert1`) and X2 (`median_mass`) -/
theorem even_class_of (hX1 : e1_X1) (hX2 : e1_X2) {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x)
    (hxm : x < 4 * P) (hev : Even x)
    (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) :
    ∃ (q : ℕ) (a t : ℤ), 1 ≤ q ∧ q ≤ 7 ∧ t ≠ 0 ∧ |t| ≤ 12 ∧ Int.gcd a q = 1 ∧
      (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t := by
  have hE : Eeven P = (P + 1) / 2 + 140 := rfl
  obtain ⟨T, hTdef⟩ : ∃ T, T = (Eeven P - 5) / 2 := ⟨_, rfl⟩
  rcases hend with hJ | hK
  · have hW := Lumen.Address.low (by omega : 2 ≤ 4 * P) hx1 hxm hJ
    exact e1_core hX1 hX2 hP hP4 hx1 hxm hev hTdef (k₀ := -(T : ℤ)) (Or.inr rfl) hW (by omega) (by omega)
  · have hW := Lumen.Address.high (by omega : 2 ≤ 4 * P) hx1 hxm (by omega) hK
    exact e1_core hX1 hX2 hP hP4 hx1 hxm hev hTdef (k₀ := (T : ℤ) + 1) (Or.inl rfl) hW (by omega) (by omega)

/-- E1 `even_class` (F §2 to (3)): an even digit with an end `≥ Eeven P` has `qY = 2Pa + t`, `Y = (x/2)³`,
`1 ≤ q ≤ 7`, `0 < |t| ≤ 12`, `gcd(a, q) = 1` -/
theorem even_class {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hev : Even x)
    (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) :
    ∃ (q : ℕ) (a t : ℤ), 1 ≤ q ∧ q ≤ 7 ∧ t ≠ 0 ∧ |t| ≤ 12 ∧ Int.gcd a q = 1 ∧
      (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t :=
  even_class_of cert1 median_mass hP hP4 hx1 hxm hev hend

end F12S.R10
