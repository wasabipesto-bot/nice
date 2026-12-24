import R11Defs
import R10X6LemR

/-!
# Round 11, leg L8 (C1m `tri_mass`), builder 4

T24 §1 ("for A, even and odd frequencies each contribute NH/2") and EB §3, "Proof of the improvement".

First action (design Amendment 1, A.2): `l8_majorant`, the constant of C1m's bound for the perturbed weight,
`3/2 + C(16, 8)/4⁸ < 1.698 = 2·0.849`, in exact rationals.

The proof of `tri_mass`, with `N = 2P`, `G_T(ξ) = Σ_{0 ≤ i < T} e(ξi/N)` (`l8_G`):
- Fejér: the transform of the triangle `(T − |n|)₊` at `ξ` is `G_T(ξ)·conj G_T(ξ)` (`l8_fejer`, from round 10's
  `x6_conv`);
- on one parity class of `ξ` modulo `2P`, `Σ_ξ e(ξm/N) = 0` for `0 < |m| < P` (`l8_par_sum`), hence
  `Σ_ξ |G_T|² = P·T` for `T ≤ P` (`l8_mass0`) and `Σ_ξ |G_T|²·e(ξa/N) = 0` for `T ≤ |a|`, `|a| + T ≤ P`
  (`l8_twist`);
- the triangle: the mass is `P·H = N·H/2` exactly;
- the perturbed weight, `H = 2D`: `G_H = G_D·(1 + u)`, `u = e(ξD/N)`, so the transform is
  `|G_D|²·(|1 + u|² − 1/2)`; with `y = |1 + u|² ≤ 4`, `|y − 1/2| ≤ y − 1/2 + (1 − y/4)⁸` (`l8_envelope`, ported
  from `contrib/lumen/eight-bridge/Pair.lean`, `envelope`, with `y = 4x`); the majorant is the trigonometric
  polynomial `Σ_{k<17} c_k u^(k−8)` (`l8_poly`), whose harmonics `1 ≤ |k − 8| ≤ 8` vanish against `|G_D|²` on a
  parity class as `9D ≤ P`; the constant coefficient is `c_8 = 3/2 + C(16, 8)/4⁸ < 1.698` (`l8_majorant`), and
  `c_8·P·D ≤ .849·N·H/2`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness
open scoped ComplexConjugate

/-- C1m's constant: the mean of the majorant of the perturbed weight, `3/2 + C(16, 8)/4⁸ = 1.696381… < 1.698` -/
theorem l8_majorant : (3 / 2 : ℚ) + (Nat.choose 16 8 : ℚ) / 4 ^ 8 < 1698 / 1000 := by
  have h : Nat.choose 16 8 = 12870 := by decide
  rw [h]
  norm_num

/-! ## `e(t)` -/

lemma l8_eX_add (s t : ℝ) : eX s * eX t = eX (s + t) := by
  unfold eX; rw [← Complex.exp_add]; congr 1; push_cast; ring

lemma l8_eX_int (n : ℤ) : eX (n : ℝ) = 1 := by
  unfold eX
  rw [show (2 * (π : ℂ) * Complex.I * ((n : ℝ) : ℂ)) = n * (2 * π * Complex.I) by push_cast; ring]
  exact Complex.exp_int_mul_two_pi_mul_I n

lemma l8_eX_zero : eX 0 = 1 := by simp [eX]

lemma l8_eX_conj (t : ℝ) : conj (eX t) = eX (-t) := by
  unfold eX
  rw [← Complex.exp_conj]
  congr 1
  simp only [map_mul, map_ofNat, Complex.conj_ofReal, Complex.conj_I]
  push_cast
  ring

lemma l8_norm_eX (t : ℝ) : ‖eX t‖ = 1 := by
  unfold eX
  rw [show (2 * (π : ℂ) * Complex.I * (t : ℂ)) = ((2 * π * t : ℝ) : ℂ) * Complex.I by push_cast; ring,
    Complex.norm_exp_ofReal_mul_I]

lemma l8_eX_nat_mul (n : ℕ) (z : ℝ) : eX ((n : ℝ) * z) = eX z ^ n := by
  unfold eX; rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring

lemma l8_eX_eq_one {t : ℝ} (h : eX t = 1) : ∃ n : ℤ, t = n := by
  unfold eX at h
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.mp h
  refine ⟨n, ?_⟩
  have h2 : (2 * (π : ℂ) * Complex.I) ≠ 0 := by
    have : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    simp [this, Complex.I_ne_zero]
  have h3 : ((t : ℝ) : ℂ) = ((n : ℝ) : ℂ) := by
    apply mul_left_cancel₀ h2
    rw [hn]
    push_cast
    ring
  exact_mod_cast h3

/-! ## One parity class of frequencies modulo `2P` -/

lemma l8_parset (P e : ℕ) :
    (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2) =
      (Finset.range P).image (fun k => 2 * k + e % 2) := by
  ext ξ
  simp only [mem_filter, mem_range, mem_image]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨ξ / 2, by omega, by omega⟩
  · rintro ⟨k, hk, rfl⟩
    constructor <;> omega

lemma l8_parcard (P e : ℕ) : ((Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2)).card = P := by
  rw [l8_parset, Finset.card_image_of_injective _
    (fun a b (h : 2 * a + e % 2 = 2 * b + e % 2) => by omega), Finset.card_range]

/-- on one parity class, `Σ_ξ e(ξm/2P) = 0` for `0 < |m| < P` -/
lemma l8_par_sum {P : ℕ} (hP : 1 ≤ P) (e : ℕ) (m : ℤ) (hm0 : m ≠ 0) (hmP : |m| < P) :
    ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
      eX ((ξ : ℝ) * (m : ℝ) / (2 * (P : ℝ))) = 0 := by
  have hPr : (0 : ℝ) < P := by exact_mod_cast hP
  have hPne : (P : ℝ) ≠ 0 := hPr.ne'
  rw [l8_parset, Finset.sum_image (fun a _ b _ (h : 2 * a + e % 2 = 2 * b + e % 2) => by omega)]
  have hr : ∀ k : ℕ, eX (((2 * k + e % 2 : ℕ) : ℝ) * (m : ℝ) / (2 * (P : ℝ))) =
      eX (((e % 2 : ℕ) : ℝ) * (m : ℝ) / (2 * (P : ℝ))) * eX ((m : ℝ) / P) ^ k := by
    intro k
    rw [← l8_eX_nat_mul, l8_eX_add]
    congr 1
    push_cast
    field_simp
    ring
  rw [Finset.sum_congr rfl (fun k _ => hr k), ← Finset.mul_sum]
  have hne : eX ((m : ℝ) / P) ≠ 1 := by
    intro h1
    obtain ⟨n, hn⟩ := l8_eX_eq_one h1
    have h4 : (m : ℝ) = n * P := by rw [div_eq_iff hPne] at hn; linarith
    have h5 : m = n * (P : ℤ) := by exact_mod_cast h4
    rw [abs_lt] at hmP
    rcases lt_trichotomy n 0 with hn' | hn' | hn'
    · have : n * (P : ℤ) ≤ -(P : ℤ) := by nlinarith
      linarith [hmP.1]
    · rw [hn', zero_mul] at h5
      exact hm0 h5
    · have : (P : ℤ) ≤ n * (P : ℤ) := by nlinarith
      linarith [hmP.2]
  rw [geom_sum_eq hne, ← l8_eX_nat_mul,
    show ((P : ℕ) : ℝ) * ((m : ℝ) / P) = ((m : ℤ) : ℝ) by field_simp, l8_eX_int]
  simp

/-! ## The triangle: Fejér's identity and its mass on a parity class -/

/-- `G_T(ξ) = Σ_{0 ≤ i < T} e(ξi/2P)` -/
noncomputable def l8_G (P T ξ : ℕ) : ℂ := ∑ i ∈ Ico (0 : ℤ) T, eX ((ξ : ℝ) * (i : ℝ) / (2 * (P : ℝ)))

lemma l8_fejer (P T ξ : ℕ) :
    ∑ n ∈ Icc (-(T : ℤ)) T, (triW T 0 n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) =
      l8_G P T ξ * conj (l8_G P T ξ) := by
  have h := F12S.R10.x6_conv T 0 (fun n : ℤ => eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))))
  simp only [zero_sub, zero_add] at h
  have h' : ∑ n ∈ Icc (-(T : ℤ)) T, (triW T 0 n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) =
      ∑ i ∈ Ico (0 : ℤ) T, ∑ j ∈ Ico (0 : ℤ) T, eX (-((ξ : ℝ) * ((i - j : ℤ) : ℝ)) / (2 * (P : ℝ))) := h
  rw [h', Finset.sum_comm]
  unfold l8_G
  rw [map_sum, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => ?_))
  rw [l8_eX_conj, l8_eX_add]
  congr 1
  push_cast
  ring

lemma l8_expand (P T ξ : ℕ) (a : ℤ) :
    l8_G P T ξ * conj (l8_G P T ξ) * eX ((ξ : ℝ) * (a : ℝ) / (2 * (P : ℝ))) =
      ∑ i ∈ Ico (0 : ℤ) T, ∑ j ∈ Ico (0 : ℤ) T, eX ((ξ : ℝ) * ((i - j + a : ℤ) : ℝ) / (2 * (P : ℝ))) := by
  unfold l8_G
  rw [map_sum, Finset.sum_mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  rw [l8_eX_conj, l8_eX_add, l8_eX_add]
  congr 1
  push_cast
  ring

/-- a shifted harmonic vanishes against `|G_T|²` on a parity class -/
lemma l8_twist {P : ℕ} (hP : 1 ≤ P) (T e : ℕ) (a : ℤ) (h1 : (T : ℤ) ≤ |a|) (h2 : |a| + T ≤ P) :
    ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
      l8_G P T ξ * conj (l8_G P T ξ) * eX ((ξ : ℝ) * (a : ℝ) / (2 * (P : ℝ))) = 0 := by
  simp_rw [l8_expand]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero (fun i hi => ?_)
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero (fun j hj => ?_)
  simp only [mem_Ico] at hi hj
  apply l8_par_sum hP e
  · intro h0
    rcases abs_cases a with ⟨ha, _⟩ | ⟨ha, _⟩ <;> rw [ha] at h1 h2 <;> omega
  · rw [abs_lt]
    rcases abs_cases a with ⟨ha, _⟩ | ⟨ha, _⟩ <;> rw [ha] at h1 h2 <;> constructor <;> omega

/-- the mass of `|G_T|²` on a parity class is `P·T` for `T ≤ P` -/
lemma l8_mass0 {P : ℕ} (hP : 1 ≤ P) (T e : ℕ) (hT : T ≤ P) :
    ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
      l8_G P T ξ * conj (l8_G P T ξ) = (P : ℂ) * T := by
  have h0 : ∀ ξ : ℕ, l8_G P T ξ * conj (l8_G P T ξ) =
      l8_G P T ξ * conj (l8_G P T ξ) * eX ((ξ : ℝ) * ((0 : ℤ) : ℝ) / (2 * (P : ℝ))) := by
    intro ξ
    simp [l8_eX_zero]
  rw [Finset.sum_congr rfl (fun ξ _ => (h0 ξ).trans (l8_expand P T ξ 0)), Finset.sum_comm]
  have hi : ∀ i ∈ Ico (0 : ℤ) T, ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
      ∑ j ∈ Ico (0 : ℤ) T, eX ((ξ : ℝ) * ((i - j + 0 : ℤ) : ℝ) / (2 * (P : ℝ))) = (P : ℂ) := by
    intro i hi
    rw [Finset.sum_comm, Finset.sum_eq_single i]
    · simp [l8_eX_zero, l8_parcard]
    · intro j hj hji
      simp only [mem_Ico] at hi hj
      apply l8_par_sum hP e
      · omega
      · rw [abs_lt]; constructor <;> omega
    · intro h
      exact absurd hi h
  rw [Finset.sum_congr rfl hi, Finset.sum_const, F12S.R10.x6_cardIco, nsmul_eq_mul, mul_comm]

/-! ## The perturbed weight -/

lemma l8_G_double (P D ξ : ℕ) :
    l8_G P (2 * D) ξ = l8_G P D ξ * (1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))) := by
  unfold l8_G
  have hs : Ico (0 : ℤ) ((2 * D : ℕ) : ℤ) = Ico 0 (D : ℤ) ∪ Ico (D : ℤ) (D + D) := by
    ext x
    simp only [mem_Ico, mem_union]
    push_cast
    omega
  have hsh := Finset.sum_Ico_add' (fun x : ℤ => eX ((ξ : ℝ) * (x : ℝ) / (2 * (P : ℝ)))) 0 (D : ℤ) (D : ℤ)
  simp only [zero_add] at hsh
  rw [hs, Finset.sum_union (Finset.Ico_disjoint_Ico_consecutive _ _ _), ← hsh, mul_add, mul_one,
    Finset.sum_mul]
  congr 1
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [l8_eX_add]
  congr 1
  push_cast
  ring

/-- the transform of `A_{2D} − A_D/2` is `|G_D|²·(|1 + u|² − 1/2)` -/
lemma l8_pert_eq (P D ξ : ℕ) :
    ∑ n ∈ Icc (-((2 * D : ℕ) : ℤ)) ((2 * D : ℕ) : ℤ),
        (triA (2 * D) true n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) =
      l8_G P D ξ * conj (l8_G P D ξ) *
        ((1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))) * conj (1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ))))
          - 1 / 2) := by
  have hD : (2 * D) / 2 = D := by omega
  have hA : ∀ n : ℤ, (triA (2 * D) true n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) =
      (triW (2 * D) 0 n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) -
        (triW D 0 n : ℂ) / 2 * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) := by
    intro n
    rw [triA, if_pos rfl, hD]
    push_cast
    ring
  have h1 : Icc (-(D : ℤ)) D ⊆ Icc (-((2 * D : ℕ) : ℤ)) ((2 * D : ℕ) : ℤ) := by
    intro n hn
    simp only [mem_Icc] at hn ⊢
    push_cast
    omega
  have hz : ∀ n ∈ Icc (-((2 * D : ℕ) : ℤ)) ((2 * D : ℕ) : ℤ), n ∉ Icc (-(D : ℤ)) D →
      (triW D 0 n : ℂ) / 2 * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) = 0 := by
    intro n _ hn
    have hn' : (D : ℤ) < |n| := by
      simp only [mem_Icc, not_and_or, not_le] at hn
      rcases hn with hn | hn
      · rw [abs_of_neg (by omega)]; omega
      · rw [abs_of_pos (by omega)]; omega
    have hc : ((D : ℕ) : ℝ) ≤ |(n : ℝ)| := by
      rw [← Int.cast_abs]
      exact_mod_cast hn'.le
    have : triW D 0 n = 0 := by
      unfold triW
      rw [sub_zero]
      exact max_eq_left (by linarith)
    rw [this]
    simp
  have hsub : ∑ n ∈ Icc (-((2 * D : ℕ) : ℤ)) ((2 * D : ℕ) : ℤ),
      (triW D 0 n : ℂ) / 2 * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) =
      (∑ n ∈ Icc (-(D : ℤ)) D, (triW D 0 n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))) / 2 := by
    rw [← Finset.sum_subset h1 hz, Finset.sum_div]
    exact Finset.sum_congr rfl (fun n _ => by ring)
  rw [Finset.sum_congr rfl (fun n _ => hA n), Finset.sum_sub_distrib, l8_fejer, hsub, l8_fejer,
    l8_G_double, map_mul]
  ring

/-- `|y − 1/2| ≤ y − 1/2 + (1 − y/4)⁸` for `y ≤ 4` (ported from `contrib/lumen/eight-bridge/Pair.lean`,
`envelope`, at `y = 4x`) -/
lemma l8_envelope (y : ℝ) (hy : y ≤ 4) : |y - 1 / 2| ≤ y - 1 / 2 + (1 - y / 4) ^ 8 := by
  have h := one_add_mul_sub_le_pow (show (-1 : ℝ) ≤ 1 - y / 4 by linarith) 8
  have h' : 1 - 2 * y ≤ (1 - y / 4) ^ 8 := by push_cast at h; linarith
  exact abs_le.mpr ⟨by linarith, by linarith [show (0 : ℝ) ≤ (1 - y / 4) ^ 8 by positivity]⟩

lemma l8_pert_bound (P D ξ : ℕ) :
    ‖l8_G P D ξ * conj (l8_G P D ξ) *
        ((1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))) * conj (1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ))))
          - 1 / 2)‖ ≤
      ‖l8_G P D ξ‖ ^ 2 * (‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 - 1 / 2 +
        (1 - ‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 / 4) ^ 8) := by
  set u := eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ))) with hu
  have hy : ‖1 + u‖ ^ 2 ≤ 4 := by
    have h1 : ‖1 + u‖ ≤ 2 := by
      calc ‖1 + u‖ ≤ ‖(1 : ℂ)‖ + ‖u‖ := norm_add_le _ _
        _ = 2 := by rw [hu, l8_norm_eX]; norm_num
    nlinarith [norm_nonneg (1 + u)]
  have e1 : l8_G P D ξ * conj (l8_G P D ξ) * ((1 + u) * conj (1 + u) - 1 / 2) =
      ((‖l8_G P D ξ‖ ^ 2 * (‖1 + u‖ ^ 2 - 1 / 2) : ℝ) : ℂ) := by
    rw [Complex.mul_conj', Complex.mul_conj']
    push_cast
    ring
  rw [e1, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_of_nonneg (sq_nonneg _)]
  exact mul_le_mul_of_nonneg_left (l8_envelope _ hy) (sq_nonneg _)

/-- the coefficients of the majorant `y − 1/2 + (1 − y/4)⁸`, `y = (1 + u)(1 + ū)`, as `Σ_k c_k u^(k − 8)` -/
noncomputable def l8_c : ℕ → ℝ
  | 0 => 1 / 65536
  | 1 => -16 / 65536
  | 2 => 120 / 65536
  | 3 => -560 / 65536
  | 4 => 1820 / 65536
  | 5 => -4368 / 65536
  | 6 => 8008 / 65536
  | 7 => 1 - 11440 / 65536
  | 8 => 3 / 2 + 12870 / 65536
  | 9 => 1 - 11440 / 65536
  | 10 => 8008 / 65536
  | 11 => -4368 / 65536
  | 12 => 1820 / 65536
  | 13 => -560 / 65536
  | 14 => 120 / 65536
  | 15 => -16 / 65536
  | 16 => 1 / 65536
  | _ => 0

lemma l8_poly (u v : ℂ) (huv : u * v = 1) :
    (1 + u) * (1 + v) - 1 / 2 + (1 - (1 + u) * (1 + v) / 4) ^ 8 =
      ∑ k ∈ Finset.range 17, ((l8_c k : ℝ) : ℂ) * (u ^ k * v ^ 8) := by
  have hu : u ≠ 0 := left_ne_zero_of_mul_eq_one huv
  have hv : v = u⁻¹ := eq_inv_of_mul_eq_one_right huv
  subst hv
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, l8_c]
  push_cast
  field_simp
  ring

/-- the majorant summed over a parity class: only the constant coefficient survives -/
lemma l8_Bsum {P D : ℕ} (hP : 1 ≤ P) (h9 : 9 * D ≤ P) (e : ℕ) :
    ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
      ‖l8_G P D ξ‖ ^ 2 * (‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 - 1 / 2 +
        (1 - ‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 / 4) ^ 8) = l8_c 8 * P * D := by
  have hpt : ∀ ξ : ℕ, ((‖l8_G P D ξ‖ ^ 2 * (‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 - 1 / 2 +
        (1 - ‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 / 4) ^ 8) : ℝ) : ℂ) =
      ∑ k ∈ Finset.range 17, ((l8_c k : ℝ) : ℂ) * (l8_G P D ξ * conj (l8_G P D ξ) *
        eX ((ξ : ℝ) * ((((k : ℤ) - 8) * D : ℤ) : ℝ) / (2 * (P : ℝ)))) := by
    intro ξ
    set u := eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ))) with hu
    have huu : u * conj u = 1 := by
      rw [Complex.mul_conj', hu, l8_norm_eX]
      simp
    have hpow : ∀ k : ℕ, eX ((ξ : ℝ) * ((((k : ℤ) - 8) * D : ℤ) : ℝ) / (2 * (P : ℝ))) = u ^ k * conj u ^ 8 := by
      intro k
      rw [hu, l8_eX_conj, ← l8_eX_nat_mul, ← l8_eX_nat_mul, l8_eX_add]
      congr 1
      push_cast
      ring
    simp_rw [hpow]
    have hfac : ∑ k ∈ Finset.range 17, ((l8_c k : ℝ) : ℂ) * (l8_G P D ξ * conj (l8_G P D ξ) *
        (u ^ k * conj u ^ 8)) = l8_G P D ξ * conj (l8_G P D ξ) *
          ∑ k ∈ Finset.range 17, ((l8_c k : ℝ) : ℂ) * (u ^ k * conj u ^ 8) := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun k _ => by ring)
    have e1 : (1 + u) * (1 + conj u) = ((‖1 + u‖ : ℝ) : ℂ) ^ 2 := by
      rw [← Complex.mul_conj', map_add, map_one]
    rw [hfac, ← l8_poly u (conj u) huu, e1, Complex.mul_conj']
    push_cast
    ring
  have hsum : ((∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
      ‖l8_G P D ξ‖ ^ 2 * (‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 - 1 / 2 +
        (1 - ‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 / 4) ^ 8) : ℝ) : ℂ) =
      ((l8_c 8 * P * D : ℝ) : ℂ) := by
    rw [Complex.ofReal_sum, Finset.sum_congr rfl (fun ξ _ => hpt ξ), Finset.sum_comm,
      Finset.sum_eq_single 8]
    · simp only [Nat.cast_ofNat, sub_self, zero_mul, Int.cast_zero, mul_zero, zero_div, l8_eX_zero,
        mul_one]
      rw [← Finset.mul_sum, l8_mass0 hP D e (by omega)]
      push_cast
      ring
    · intro k hk hk8
      have hk' : k < 17 := mem_range.mp hk
      have hj1 : 1 ≤ |(k : ℤ) - 8| := by
        rcases abs_cases ((k : ℤ) - 8) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> omega
      have hj8 : |(k : ℤ) - 8| ≤ 8 := by
        rcases abs_cases ((k : ℤ) - 8) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> omega
      have ha : |((k : ℤ) - 8) * D| = |(k : ℤ) - 8| * D := by
        rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ D)]
      have h9' : 9 * (D : ℤ) ≤ P := by exact_mod_cast h9
      have hD0 : (0 : ℤ) ≤ D := by positivity
      have h1 : (D : ℤ) ≤ |((k : ℤ) - 8) * D| := by rw [ha]; nlinarith
      have h2 : |((k : ℤ) - 8) * D| + D ≤ P := by rw [ha]; nlinarith
      rw [← Finset.mul_sum, l8_twist hP D e _ h1 h2, mul_zero]
    · intro h
      simp at h
  exact_mod_cast hsum

/-- C1m `tri_mass` (T24 §1 "even and odd frequencies each contribute NH/2"; EB §3 "Proof of the improvement"):
the absolute Fourier mass of the weight in `n` on EACH parity class of frequencies modulo `N = 2P` is at most
`κ′·N·H/2`, `κ′ = 1` for the triangle `A_H` (`H` even, `H ≤ P`) and `.849` for `A_H − A_{H/2}/2`
(`4 ∣ H`, `9·(H/2) ≤ P`) -/
theorem tri_mass {P H : ℕ} (hP1 : 1 ≤ P) (hH1 : 1 ≤ H) (hHP : H ≤ P) (hHe : Even H) (pert : Bool)
    (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) (e : ℕ) :
    ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
        ‖∑ n ∈ Finset.Icc (-(H : ℤ)) H, (triA H pert n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ ≤
      (if pert then (849 / 1000 : ℝ) else 1) * (2 * (P : ℝ)) * H / 2 := by
  cases pert with
  | false =>
    simp only [Bool.false_eq_true, ↓reduceIte]
    have hA : ∀ (ξ : ℕ) (n : ℤ), (triA H false n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) =
        (triW H 0 n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) := by
      intro ξ n
      simp [triA]
    have hn : ∀ ξ : ℕ, ‖∑ n ∈ Finset.Icc (-(H : ℤ)) H,
        (triA H false n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ = ‖l8_G P H ξ‖ ^ 2 := by
      intro ξ
      rw [Finset.sum_congr rfl (fun n _ => hA ξ n), l8_fejer, norm_mul, Complex.norm_conj]
      ring
    have hs : ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2), ‖l8_G P H ξ‖ ^ 2 =
        (P : ℝ) * H := by
      have h := l8_mass0 hP1 H e hHP
      have h' : ((∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2), ‖l8_G P H ξ‖ ^ 2 : ℝ) : ℂ) =
          (((P : ℝ) * H : ℝ) : ℂ) := by
        push_cast
        rw [← h]
        exact Finset.sum_congr rfl (fun ξ _ => (Complex.mul_conj' _).symm)
      exact_mod_cast h'
    rw [Finset.sum_congr rfl (fun ξ _ => hn ξ), hs]
    linarith
  | true =>
    simp only [↓reduceIte]
    obtain ⟨h4, h9⟩ := hpert rfl
    obtain ⟨D, rfl⟩ : ∃ D, H = 2 * D := ⟨H / 2, by omega⟩
    have h9D : 9 * D ≤ P := by omega
    have hm : ((3 / 2 + (Nat.choose 16 8 : ℚ) / 4 ^ 8 : ℚ) : ℝ) < ((1698 / 1000 : ℚ) : ℝ) :=
      Rat.cast_lt.mpr l8_majorant
    have hch : ((Nat.choose 16 8 : ℕ) : ℝ) = 12870 := by
      exact_mod_cast (by decide : Nat.choose 16 8 = 12870)
    push_cast at hm
    rw [hch] at hm
    have hc8 : l8_c 8 = 3 / 2 + 12870 / 65536 := rfl
    have hPD : (0 : ℝ) ≤ (P : ℝ) * D := by positivity
    calc ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
          ‖∑ n ∈ Finset.Icc (-((2 * D : ℕ) : ℤ)) ((2 * D : ℕ) : ℤ),
            (triA (2 * D) true n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖
        = ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
            ‖l8_G P D ξ * conj (l8_G P D ξ) *
              ((1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))) *
                conj (1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))) - 1 / 2)‖ :=
          Finset.sum_congr rfl (fun ξ _ => by rw [l8_pert_eq])
      _ ≤ ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = e % 2),
            ‖l8_G P D ξ‖ ^ 2 * (‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 - 1 / 2 +
              (1 - ‖1 + eX ((ξ : ℝ) * (D : ℝ) / (2 * (P : ℝ)))‖ ^ 2 / 4) ^ 8) :=
          Finset.sum_le_sum (fun ξ _ => l8_pert_bound P D ξ)
      _ = l8_c 8 * P * D := l8_Bsum hP1 h9D e
      _ ≤ 849 / 1000 * (2 * (P : ℝ)) * ((2 * D : ℕ) : ℝ) / 2 := by
          rw [hc8]
          push_cast
          nlinarith

end F12S.R11
