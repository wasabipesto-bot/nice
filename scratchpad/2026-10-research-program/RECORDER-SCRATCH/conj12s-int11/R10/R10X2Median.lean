import R10Defs
import R10X0Prog
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# Round 10, leg L3: X2 `median_mass` (XII5 Lemmas 4 and 5)

Text: `PUSH24/XII5/PROOF.md` §3, Lemma 4 (median split) and Lemma 5 (mass). The Poisson identity of Lemma 5,
`Σ_h F(h/b) e(−hΔ/b) = b·[b ∣ Δ]`, is proved here from the partition of unity
`F(t − 2) + F(t − 1) + F(t) + F(t + 1) = 1` on `[0, 1)` (the support of `F` is `[−2, 2]`), followed by a
geometric sum. Lemma 5's Cauchy–Schwarz is replaced by `|P||Q| ≤ (|P|² + |Q|²)/2`, which gives the same bound
`b/n₂`. Helpers carry the prefix `x2_`.
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address
open scoped ComplexConjugate

/-! ## `e(t)` -/

theorem x2_eX_add (s t : ℝ) : eX s * eX t = eX (s + t) := by
  unfold eX
  rw [← Complex.exp_add]
  congr 1
  push_cast
  ring

theorem x2_eX_int (n : ℤ) : eX (n : ℝ) = 1 := by
  unfold eX
  have h : (2 * (π : ℂ) * Complex.I * (((n : ℝ)) : ℂ)) = (n : ℂ) * (2 * π * Complex.I) := by
    push_cast
    ring
  rw [h, Complex.exp_int_mul_two_pi_mul_I]

theorem x2_eX_conj (t : ℝ) : conj (eX t) = eX (-t) := by
  unfold eX
  rw [← Complex.exp_conj]
  congr 1
  simp only [map_mul, map_ofNat, Complex.conj_ofReal, Complex.conj_I]
  push_cast
  ring

theorem x2_norm_eX (t : ℝ) : ‖eX t‖ = 1 := by
  unfold eX
  have h : (2 * (π : ℂ) * Complex.I * (t : ℂ)) = ((2 * π * t : ℝ) : ℂ) * Complex.I := by
    push_cast
    ring
  rw [h, Complex.norm_exp_ofReal_mul_I]

theorem x2_sq_norm (z : ℂ) : ((‖z‖ ^ 2 : ℝ) : ℂ) = z * conj z := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]

/-! ## The transform `F` -/

theorem x2_Fmin_nonneg (t : ℝ) : 0 ≤ Fmin t := by
  unfold Fmin
  split_ifs with h
  · have hu := abs_nonneg t
    have hs : Real.sin (π * |t|) = -Real.sin (π * (2 - |t|)) := by
      rw [show π * (2 - |t|) = 2 * π - π * |t| by ring, Real.sin_two_pi_sub]
      ring
    have hl := Real.sin_le (show 0 ≤ π * (2 - |t|) by nlinarith [Real.pi_pos])
    have h2 : -(2 - |t|) ≤ Real.sin (π * |t|) / π := by
      rw [hs, le_div_iff₀ Real.pi_pos]
      nlinarith [Real.pi_pos]
    linarith
  · exact le_refl 0

/-- the partition of unity `Σ_j F(t + j) = 1` on `[0, 1)` -/
theorem x2_pu {t : ℝ} (h0 : 0 ≤ t) (h1 : t < 1) :
    ∑ j ∈ ({-2, -1, 0, 1} : Finset ℤ), Fmin (t + j) = 1 := by
  rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_singleton]
  have c1 : t + ((-2 : ℤ) : ℝ) = t - 2 := by push_cast; ring
  have c2 : t + ((-1 : ℤ) : ℝ) = t - 1 := by push_cast; ring
  have c3 : t + ((0 : ℤ) : ℝ) = t := by push_cast; ring
  have c4 : t + ((1 : ℤ) : ℝ) = t + 1 := by push_cast; ring
  rw [c1, c2, c3, c4]
  have e1 : |t - 2| = 2 - t := by rw [abs_of_neg (by linarith)]; ring
  have e2 : |t - 1| = 1 - t := by rw [abs_of_neg (by linarith)]; ring
  have e3 : |t| = t := abs_of_nonneg h0
  have e4 : |t + 1| = t + 1 := abs_of_pos (by linarith)
  unfold Fmin
  rw [e1, e2, e3, e4, if_pos (show 2 - t ≤ 2 by linarith), if_pos (show 1 - t ≤ 2 by linarith),
    if_pos (show t ≤ 2 by linarith), if_pos (show t + 1 ≤ 2 by linarith)]
  have s1 : Real.sin (π * (2 - t)) = -Real.sin (π * t) := by
    rw [show π * (2 - t) = 2 * π - π * t by ring, Real.sin_two_pi_sub]
  have s2 : Real.sin (π * (1 - t)) = Real.sin (π * t) := by
    rw [show π * (1 - t) = π - π * t by ring, Real.sin_pi_sub]
  have s4 : Real.sin (π * (t + 1)) = -Real.sin (π * t) := by
    rw [show π * (t + 1) = π * t + π by ring, Real.sin_add_pi]
  rw [s1, s2, s4]
  ring

/-- the frequencies `h = r + jB`, `0 ≤ r < B`, `j ∈ {−2, −1, 0, 1}`: the interval `[−2B, 2B)` -/
def x2_H (B : ℕ) : Finset ℤ :=
  ((range B) ×ˢ ({-2, -1, 0, 1} : Finset ℤ)).image (fun p => (p.1 : ℤ) + p.2 * B)

theorem x2_H_inj {B : ℕ} (hB : 0 < B) :
    Set.InjOn (fun p : ℕ × ℤ => (p.1 : ℤ) + p.2 * B)
      ↑((range B) ×ˢ ({-2, -1, 0, 1} : Finset ℤ)) := by
  rintro ⟨r, j⟩ hp ⟨r', j'⟩ hp' he
  simp only [Finset.coe_product, Set.mem_prod, Finset.mem_coe, Finset.mem_range] at hp hp'
  simp only at he
  have hBz : (0 : ℤ) < B := by exact_mod_cast hB
  have hr : (r : ℤ) = ((r : ℤ) + j * B) % B := by
    rw [Int.add_mul_emod_self_right, Int.emod_eq_of_lt (by omega) (by omega)]
  have hr' : (r' : ℤ) = ((r' : ℤ) + j' * B) % B := by
    rw [Int.add_mul_emod_self_right, Int.emod_eq_of_lt (by omega) (by omega)]
  have h1 : (r : ℤ) = r' := by rw [hr, hr', he]
  have h2 : j * (B : ℤ) = j' * B := by omega
  have h3 : j = j' := mul_right_cancel₀ (ne_of_gt hBz) h2
  have h4 : r = r' := by exact_mod_cast h1
  rw [h3, h4]

theorem x2_Fmin_out {B : ℕ} (hB : 0 < B) (h : ℤ) (hh : h ∉ x2_H B) : Fmin ((h : ℝ) / B) = 0 := by
  have hBr : (0 : ℝ) < B := by exact_mod_cast hB
  have hBz : (0 : ℤ) < B := by exact_mod_cast hB
  by_cases hlo : -(2 * (B : ℤ)) ≤ h ∧ h < 2 * B
  · exfalso
    apply hh
    unfold x2_H
    rw [Finset.mem_image]
    have hq1 : -2 ≤ h / (B : ℤ) := (Int.le_ediv_iff_mul_le hBz).mpr (by linarith [hlo.1])
    have hq2 : h / (B : ℤ) < 2 := (Int.ediv_lt_iff_lt_mul hBz).mpr (by linarith [hlo.2])
    have hr0 : 0 ≤ h % (B : ℤ) := Int.emod_nonneg _ (ne_of_gt hBz)
    have hr1 : h % (B : ℤ) < B := Int.emod_lt_of_pos _ hBz
    have hd := Int.emod_def h (B : ℤ)
    refine ⟨((h % (B : ℤ)).toNat, h / (B : ℤ)), ?_, ?_⟩
    · simp only [Finset.mem_product, Finset.mem_range, Finset.mem_insert, Finset.mem_singleton]
      generalize h / (B : ℤ) = q at hq1 hq2
      constructor
      · omega
      · omega
    · simp only
      rw [Int.toNat_of_nonneg hr0]
      linarith [mul_comm (B : ℤ) (h / (B : ℤ))]
  · unfold Fmin
    rcases not_and_or.mp hlo with h1 | h1
    · rw [if_neg]
      intro habs
      have h2 : (h : ℝ) < -(2 * B) := by exact_mod_cast (show h < -(2 * (B : ℤ)) by omega)
      have h3 : (h : ℝ) / B < -2 := by rw [div_lt_iff₀ hBr]; linarith
      have := neg_abs_le ((h : ℝ) / B)
      linarith
    · rcases eq_or_lt_of_le (not_lt.mp h1) with h2 | h2
      · have h3 : (h : ℝ) / B = 2 := by
          rw [← h2]
          push_cast
          field_simp
        rw [h3]
        norm_num [show π * 2 = 2 * π by ring]
      · rw [if_neg]
        intro habs
        have h4 : (2 * B : ℝ) < h := by exact_mod_cast h2
        have h5 : 2 < (h : ℝ) / B := by rw [lt_div_iff₀ hBr]; linarith
        have := le_abs_self ((h : ℝ) / B)
        linarith

/-! ## The Poisson identity `Σ_h F(h/b) e(−hΔ/b) = b·[Δ = 0]` for `|Δ| < b` -/

theorem x2_geom {B : ℕ} (hB : 0 < B) (Δ : ℤ) (hΔ : |Δ| < B) :
    ∑ r ∈ range B, eX (-((r : ℝ) * Δ) / B) = if Δ = 0 then (B : ℂ) else 0 := by
  have hBr : (0 : ℝ) < B := by exact_mod_cast hB
  split_ifs with hΔ0
  · subst hΔ0
    simp [eX]
  · have hpow : ∀ r : ℕ, eX (-((r : ℝ) * Δ) / B) = eX (-(Δ : ℝ) / B) ^ r := by
      intro r
      unfold eX
      rw [← Complex.exp_nat_mul]
      congr 1
      push_cast
      ring
    have hζB : eX (-(Δ : ℝ) / B) ^ B = 1 := by
      rw [← hpow B]
      have h : -((B : ℝ) * Δ) / B = ((-Δ : ℤ) : ℝ) := by
        push_cast
        field_simp
      rw [h, x2_eX_int]
    have hζ : eX (-(Δ : ℝ) / B) ≠ 1 := by
      intro h1
      unfold eX at h1
      obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.mp h1
      have h2 : (2 * (π : ℂ) * Complex.I) ≠ 0 := by
        simp [Real.pi_ne_zero, Complex.I_ne_zero]
      have h3 : ((-(Δ : ℝ) / B : ℝ) : ℂ) = ((n : ℝ) : ℂ) := by
        apply mul_left_cancel₀ h2
        rw [hn]
        push_cast
        ring
      have h4 : -(Δ : ℝ) / B = n := Complex.ofReal_injective h3
      have h5 : -(Δ : ℝ) = n * B := by
        rw [← h4]
        field_simp
      have h6 : -Δ = n * (B : ℤ) := by exact_mod_cast h5
      rw [abs_lt] at hΔ
      rcases lt_trichotomy n 0 with hn0 | hn0 | hn0
      · have : n * (B : ℤ) ≤ -B := by nlinarith
        omega
      · subst hn0
        simp at h6
        exact hΔ0 h6
      · have : (B : ℤ) ≤ n * B := by nlinarith
        omega
    rw [Finset.sum_congr rfl (fun r _ => hpow r), geom_sum_eq hζ, hζB]
    simp

theorem x2_K {B : ℕ} (hB : 0 < B) (Δ : ℤ) (hΔ : |Δ| < B) :
    ∑ h ∈ x2_H B, (Fmin ((h : ℝ) / B) : ℂ) * eX (-((h : ℝ) * Δ) / B) =
      if Δ = 0 then (B : ℂ) else 0 := by
  have hBr : (0 : ℝ) < B := by exact_mod_cast hB
  unfold x2_H
  rw [Finset.sum_image (x2_H_inj hB), Finset.sum_product, ← x2_geom hB Δ hΔ]
  refine Finset.sum_congr rfl (fun r hr => ?_)
  have hr' : r < B := Finset.mem_range.mp hr
  have hterm : ∀ j : ℤ, (Fmin (((((r : ℤ) + j * B : ℤ)) : ℝ) / B) : ℂ) *
      eX (-(((((r : ℤ) + j * B : ℤ)) : ℝ) * Δ) / B) =
      eX (-((r : ℝ) * Δ) / B) * (Fmin ((r : ℝ) / B + j) : ℂ) := by
    intro j
    have h1 : ((((r : ℤ) + j * B : ℤ)) : ℝ) / B = (r : ℝ) / B + j := by
      push_cast
      field_simp
    have h2 : eX (-(((((r : ℤ) + j * B : ℤ)) : ℝ) * Δ) / B) = eX (-((r : ℝ) * Δ) / B) := by
      have h3 : -(((((r : ℤ) + j * B : ℤ)) : ℝ) * Δ) / B = -((r : ℝ) * Δ) / B + ((-(j * Δ) : ℤ) : ℝ) := by
        push_cast
        field_simp
        ring
      rw [h3, ← x2_eX_add, x2_eX_int, mul_one]
    rw [h1, h2, mul_comm]
  rw [Finset.sum_congr rfl (fun j _ => hterm j), ← Finset.mul_sum]
  have hpu := x2_pu (t := (r : ℝ) / B) (by positivity)
    (by rw [div_lt_one hBr]; exact_mod_cast hr')
  have hpu' : ∑ j ∈ ({-2, -1, 0, 1} : Finset ℤ), (Fmin ((r : ℝ) / B + j) : ℂ) = 1 := by
    rw [← Complex.ofReal_sum, hpu]
    simp
  rw [hpu', mul_one]

/-- Lemma 5's identity: `Σ_h F(h/b)|Σ_{i∈I} e(−hα_i/b)|² = |I|·b` for distinct `α_i ∈ [0, b)` -/
theorem x2_mass {B : ℕ} (hB : 0 < B) (I : Finset ℕ) (α : ℕ → ℤ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα0 : ∀ i, 0 ≤ α i) (hαB : ∀ i, α i < B) :
    ∑ h ∈ x2_H B, Fmin ((h : ℝ) / B) * ‖∑ i ∈ I, eX (-((h : ℝ) * α i) / B)‖ ^ 2 = I.card * B := by
  apply Complex.ofReal_injective
  push_cast
  have hexp : ∀ h : ℤ, (Fmin ((h : ℝ) / B) : ℂ) * ((‖∑ i ∈ I, eX (-((h : ℝ) * α i) / B)‖ ^ 2 : ℝ) : ℂ) =
      ∑ i ∈ I, ∑ i' ∈ I, (Fmin ((h : ℝ) / B) : ℂ) * eX (-((h : ℝ) * ((α i - α i' : ℤ) : ℝ)) / B) := by
    intro h
    rw [x2_sq_norm, map_sum, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun i' _ => ?_)
    rw [x2_eX_conj, x2_eX_add]
    congr 2
    push_cast
    ring
  have hexp' : ∀ h : ℤ, (Fmin ((h : ℝ) / B) : ℂ) * ((‖∑ i ∈ I, eX (-((h : ℝ) * α i) / B)‖ : ℂ)) ^ 2 =
      ∑ i ∈ I, ∑ i' ∈ I, (Fmin ((h : ℝ) / B) : ℂ) * eX (-((h : ℝ) * ((α i - α i' : ℤ) : ℝ)) / B) := by
    intro h
    rw [← hexp h]
    push_cast
    ring
  rw [Finset.sum_congr rfl (fun h _ => hexp' h), Finset.sum_comm]
  have hrow : ∀ i ∈ I, ∑ h ∈ x2_H B, ∑ i' ∈ I,
      (Fmin ((h : ℝ) / B) : ℂ) * eX (-((h : ℝ) * ((α i - α i' : ℤ) : ℝ)) / B) = (B : ℂ) := by
    intro i hi
    rw [Finset.sum_comm]
    have hK : ∀ i' ∈ I, ∑ h ∈ x2_H B,
        (Fmin ((h : ℝ) / B) : ℂ) * eX (-((h : ℝ) * ((α i - α i' : ℤ) : ℝ)) / B) =
        if i' = i then (B : ℂ) else 0 := by
      intro i' hi'
      have hd : |α i - α i'| < B := by
        rw [abs_lt]
        constructor
        · linarith [hα0 i, hαB i']
        · linarith [hα0 i', hαB i]
      rw [x2_K hB _ hd]
      by_cases hii : i' = i
      · subst hii
        simp
      · rw [if_neg hii, if_neg]
        intro h0
        exact hii (hα i' hi' i hi (by linarith))
    rw [Finset.sum_congr rfl hK, Finset.sum_ite_eq' I i (fun _ => (B : ℂ)), if_pos hi]
  rw [Finset.sum_congr rfl hrow, Finset.sum_const, nsmul_eq_mul]

/-! ## Digits lie in `[0, m]` -/

theorem x2_digit_range (m : ℕ) (u : ℝ) : 0 ≤ digit m u ∧ digit m u ≤ m := by
  unfold digit
  have h0 := Int.fract_nonneg u
  have h1 := Int.fract_lt_one u
  have hb : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  constructor
  · exact Int.floor_nonneg.mpr (by positivity)
  · have h2 : ((m : ℝ) + 1) * Int.fract u < (((m + 1 : ℤ)) : ℝ) := by
      push_cast
      nlinarith
    have := Int.floor_lt.mpr h2
    omega

/-! ## Weights from a law on `I × J` -/

theorem x2_fiber (I J : Finset ℕ) (a₀ : ℤ) (n : ℕ) (φ : ℤ → ℂ) :
    ∑ a ∈ (I ×ˢ J).image (fun p => a₀ + (p.1 : ℤ) - p.2),
      ((((I ×ˢ J).filter (fun p => a₀ + (p.1 : ℤ) - p.2 = a)).card : ℝ) / (n : ℝ) ^ 2 : ℝ) * φ a =
    ∑ p ∈ I ×ˢ J, ((1 / (n : ℝ) ^ 2 : ℝ) : ℂ) * φ (a₀ + (p.1 : ℤ) - p.2) := by
  rw [← Finset.sum_fiberwise_of_maps_to' (s := I ×ˢ J) (g := fun p => a₀ + (p.1 : ℤ) - p.2)
    (fun p hp => Finset.mem_image_of_mem _ hp) (fun a => ((1 / (n : ℝ) ^ 2 : ℝ) : ℂ) * φ a)]
  refine Finset.sum_congr rfl (fun a _ => ?_)
  rw [Finset.sum_const, nsmul_eq_mul]
  push_cast
  ring

theorem x2_fiber_mass (I J : Finset ℕ) (a₀ : ℤ) (n : ℕ) (hn : 0 < n) (hI : I.card = n) (hJ : J.card = n) :
    ∑ a ∈ (I ×ˢ J).image (fun p => a₀ + (p.1 : ℤ) - p.2),
      (((I ×ˢ J).filter (fun p => a₀ + (p.1 : ℤ) - p.2 = a)).card : ℝ) / (n : ℝ) ^ 2 = 1 := by
  have h := x2_fiber I J a₀ n (fun _ => 1)
  simp only [mul_one, Finset.sum_const, Finset.card_product, hI, hJ, nsmul_eq_mul] at h
  rw [← Complex.ofReal_sum, show ((n * n : ℕ) : ℂ) * ((1 / (n : ℝ) ^ 2 : ℝ) : ℂ) =
      ((((n * n : ℕ) : ℝ) * (1 / (n : ℝ) ^ 2) : ℝ) : ℂ) by push_cast; ring] at h
  rw [Complex.ofReal_injective h]
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  push_cast
  field_simp

/-! ## `|V(h)| = n₂⁻²|P(h)||Q(h)|` on the split -/

theorem x2_eX_shift {X Y : ℝ} (z : ℤ) (h : X = Y + z) : eX X = eX Y := by
  rw [h, ← x2_eX_add, x2_eX_int, mul_one]


theorem x2_V_eq {m x : ℕ} {ε : ℤ} (I J : Finset ℕ) (a₀ A₀ δ : ℤ) (n : ℕ) (α β : ℕ → ℤ)
    (hlab : ∀ i ∈ I, ∀ j ∈ J, ∃ k : ℤ,
      square m x ε (a₀ + i - j) = A₀ + (α i - β j + δ * m) + ((m : ℤ) + 1) * k) (h : ℤ) :
    Vsq m x ε ((I ×ˢ J).image (fun p => a₀ + (p.1 : ℤ) - p.2))
        (fun a => (((I ×ˢ J).filter (fun p => a₀ + (p.1 : ℤ) - p.2 = a)).card : ℝ) / (n : ℝ) ^ 2) h =
      ((1 / (n : ℝ) ^ 2 : ℝ) : ℂ) * eX (-((h : ℝ) * ((A₀ + δ * m : ℤ) : ℝ)) / ((m : ℝ) + 1)) *
        ((∑ i ∈ I, eX (-((h : ℝ) * α i) / ((m + 1 : ℕ) : ℝ))) *
          conj (∑ j ∈ J, eX (-((h : ℝ) * β j) / ((m + 1 : ℕ) : ℝ)))) := by
  have hb : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  set c : ℂ := ((1 / (n : ℝ) ^ 2 : ℝ) : ℂ) with hc
  set ω : ℂ := eX (-((h : ℝ) * ((A₀ + δ * m : ℤ) : ℝ)) / ((m : ℝ) + 1)) with hω
  set ea : ℕ → ℂ := fun i => eX (-((h : ℝ) * α i) / ((m + 1 : ℕ) : ℝ)) with hea
  set eb : ℕ → ℂ := fun j => eX (-((h : ℝ) * β j) / ((m + 1 : ℕ) : ℝ)) with heb
  have hterm : ∀ p ∈ I ×ˢ J, c * eX (-(h : ℝ) * (square m x ε (a₀ + (p.1 : ℤ) - p.2) : ℝ) / ((m : ℝ) + 1)) =
      c * (ω * ea p.1 * conj (eb p.2)) := by
    intro p hp
    obtain ⟨hp1, hp2⟩ := Finset.mem_product.mp hp
    obtain ⟨k, hk⟩ := hlab p.1 hp1 p.2 hp2
    rw [hk]
    congr 1
    simp only [hω, hea, heb]
    rw [x2_eX_conj, x2_eX_add, x2_eX_add]
    apply x2_eX_shift (-(h * k))
    push_cast
    field_simp
    ring
  unfold Vsq
  rw [x2_fiber, Finset.sum_congr rfl hterm, Finset.sum_product, map_sum, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  ring

theorem x2_V_bound {m x : ℕ} {ε : ℤ} (I J : Finset ℕ) (a₀ A₀ δ : ℤ) (n : ℕ) (α β : ℕ → ℤ)
    (hlab : ∀ i ∈ I, ∀ j ∈ J, ∃ k : ℤ,
      square m x ε (a₀ + i - j) = A₀ + (α i - β j + δ * m) + ((m : ℤ) + 1) * k) (h : ℤ) :
    ‖Vsq m x ε ((I ×ˢ J).image (fun p => a₀ + (p.1 : ℤ) - p.2))
        (fun a => (((I ×ˢ J).filter (fun p => a₀ + (p.1 : ℤ) - p.2 = a)).card : ℝ) / (n : ℝ) ^ 2) h‖ ≤
      (1 / (n : ℝ) ^ 2) * ((‖∑ i ∈ I, eX (-((h : ℝ) * α i) / ((m + 1 : ℕ) : ℝ))‖ ^ 2 +
        ‖∑ j ∈ J, eX (-((h : ℝ) * β j) / ((m + 1 : ℕ) : ℝ))‖ ^ 2) / 2) := by
  rw [x2_V_eq I J a₀ A₀ δ n α β hlab h, norm_mul, norm_mul, norm_mul, Complex.norm_conj, x2_norm_eX,
    Complex.norm_of_nonneg (by positivity)]
  set P := ‖∑ i ∈ I, eX (-((h : ℝ) * α i) / ((m + 1 : ℕ) : ℝ))‖
  set Q := ‖∑ j ∈ J, eX (-((h : ℝ) * β j) / ((m + 1 : ℕ) : ℝ))‖
  have h3 : P * Q ≤ (P ^ 2 + Q ^ 2) / 2 := by nlinarith [sq_nonneg (P - Q)]
  have h2 : (0 : ℝ) ≤ 1 / (n : ℝ) ^ 2 := by positivity
  calc 1 / (n : ℝ) ^ 2 * 1 * (P * Q) ≤ 1 / (n : ℝ) ^ 2 * 1 * ((P ^ 2 + Q ^ 2) / 2) :=
        mul_le_mul_of_nonneg_left h3 (by positivity)
    _ = _ := by ring

/-! ## Lemma 4 (median split) with threshold sets -/

theorem x2_cnt_step (T : ℕ) (α : ℕ → ℤ) (hα : ∀ i ∈ range T, ∀ i' ∈ range T, α i = α i' → i = i') (c : ℤ) :
    ((range T).filter (fun i => α i < c + 1)).card ≤ ((range T).filter (fun i => α i < c)).card + 1 := by
  have hsub : (range T).filter (fun i => α i < c + 1) ⊆
      (range T).filter (fun i => α i < c) ∪ (range T).filter (fun i => α i = c) := by
    intro i hi
    rw [Finset.mem_filter] at hi
    rw [Finset.mem_union, Finset.mem_filter, Finset.mem_filter]
    rcases lt_or_eq_of_le (Int.lt_add_one_iff.mp hi.2) with h | h
    · exact Or.inl ⟨hi.1, h⟩
    · exact Or.inr ⟨hi.1, h⟩
  have h1 : ((range T).filter (fun i => α i = c)).card ≤ 1 := by
    rw [Finset.card_le_one]
    intro a ha b hb
    rw [Finset.mem_filter] at ha hb
    exact hα a ha.1 b hb.1 (ha.2.trans hb.2.symm)
  calc _ ≤ _ := Finset.card_le_card hsub
    _ ≤ _ := Finset.card_union_le _ _
    _ ≤ _ := by omega

theorem x2_ivt (F : ℤ → ℕ) (hF : ∀ c, F (c + 1) ≤ F c + 1) (lo : ℤ) (k : ℕ) (hlo : F lo ≤ k) (t : ℕ) :
    k ≤ F (lo + t) → ∃ c, lo ≤ c ∧ c ≤ lo + t ∧ F c = k := by
  induction t with
  | zero =>
    intro h
    simp only [Nat.cast_zero, add_zero] at h
    exact ⟨lo, le_refl _, by simp, by omega⟩
  | succ t ih =>
    intro h
    by_cases h' : k ≤ F (lo + t)
    · obtain ⟨c, h1, h2, h3⟩ := ih h'
      exact ⟨c, h1, by push_cast; omega, h3⟩
    · have e : lo + ((t + 1 : ℕ) : ℤ) = lo + t + 1 := by push_cast; ring
      rw [e] at h
      have := hF (lo + t)
      exact ⟨lo + t + 1, by omega, by push_cast; omega, by omega⟩

theorem x2_cnt_compl (T : ℕ) (α : ℕ → ℤ) (θ : ℤ) :
    ((range T).filter (fun i => θ ≤ α i)).card = T - ((range T).filter (fun i => α i < θ)).card := by
  have h := Finset.card_filter_add_card_filter_not (s := range T) (fun i => α i < θ)
  rw [Finset.card_range] at h
  have e : (range T).filter (fun i => ¬ α i < θ) = (range T).filter (fun i => θ ≤ α i) :=
    Finset.filter_congr (fun i _ => not_lt)
  rw [e] at h
  omega

theorem x2_split2 {T n m : ℕ} (hn1 : 1 ≤ n) (hn2 : 2 * n ≤ T + 1) (α β : ℕ → ℤ)
    (hαi : ∀ i ∈ range T, ∀ i' ∈ range T, α i = α i' → i = i')
    (hβi : ∀ j ∈ range T, ∀ j' ∈ range T, β j = β j' → j = j')
    (hα0 : ∀ i, 0 ≤ α i) (hαm : ∀ i, α i < m) (hβ0 : ∀ j, 0 ≤ β j) (hβm : ∀ j, β j < m) :
    ∃ (θa θb : ℤ) (top : Bool),
      ((range T).filter (fun i => if top then θa ≤ α i else α i < θa)).card = n ∧
      ((range T).filter (fun j => if top then β j < θb else θb ≤ β j)).card = n ∧
      ∀ i ∈ (range T).filter (fun i => if top then θa ≤ α i else α i < θa),
      ∀ j ∈ (range T).filter (fun j => if top then β j < θb else θb ≤ β j),
        0 ≤ α i - β j + (if top then 0 else 1) * (m : ℤ) ∧
          α i - β j + (if top then 0 else 1) * (m : ℤ) < m := by
  classical
  set f : ℤ → ℕ := fun c => ((range T).filter (fun i => α i < c)).card with hf
  set g : ℤ → ℕ := fun c => ((range T).filter (fun j => β j < c)).card with hg
  have hfs : ∀ c, f (c + 1) ≤ f c + 1 := x2_cnt_step T α hαi
  have hgs : ∀ c, g (c + 1) ≤ g c + 1 := x2_cnt_step T β hβi
  have hf0 : f 0 = 0 := by
    simp only [hf]
    rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro i _
    exact not_lt.mpr (hα0 i)
  have hg0 : g 0 = 0 := by
    simp only [hg]
    rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro i _
    exact not_lt.mpr (hβ0 i)
  have hfm : f m = T := by
    simp only [hf]
    rw [Finset.filter_true_of_mem (fun i _ => hαm i), Finset.card_range]
  have hgm : g m = T := by
    simp only [hg]
    rw [Finset.filter_true_of_mem (fun i _ => hβm i), Finset.card_range]
  have hex : ∃ c : ℕ, n ≤ f c := ⟨m, by rw [hfm]; omega⟩
  set c := Nat.find hex with hcdef
  have hc : n ≤ f c := Nat.find_spec hex
  have hcm : c ≤ m := Nat.find_min' hex (by rw [hfm]; omega)
  have hc0 : c ≠ 0 := by
    intro h0
    rw [h0, Nat.cast_zero, hf0] at hc
    omega
  have hmin : ¬ n ≤ f ((c - 1 : ℕ) : ℤ) := Nat.find_min hex (by omega)
  have hcc : ((c - 1 : ℕ) : ℤ) + 1 = (c : ℤ) := by omega
  have hfc : f c = n := by
    have := hfs ((c - 1 : ℕ) : ℤ)
    rw [hcc] at this
    omega
  by_cases hgc : g c ≤ T - n
  · obtain ⟨θb, h1, h2, h3⟩ := x2_ivt g hgs c (T - n) hgc (m - c)
      (by rw [show (c : ℤ) + ((m - c : ℕ) : ℤ) = m by omega, hgm]; omega)
    refine ⟨c, θb, false, ?_, ?_, ?_⟩
    · simp only [Bool.false_eq_true, ↓reduceIte]
      exact hfc
    · simp only [Bool.false_eq_true, ↓reduceIte]
      rw [x2_cnt_compl]
      have : g θb = T - n := h3
      simp only [hg] at this
      omega
    · intro i hi j hj
      simp only [Bool.false_eq_true, ↓reduceIte, Finset.mem_filter] at hi hj ⊢
      have := hβm j
      have := hα0 i
      constructor <;> linarith [hi.2, hj.2]
  · have hlo : f ((c - 1 : ℕ) : ℤ) ≤ T - n := by omega
    obtain ⟨θa, h1, h2, h3⟩ := x2_ivt f hfs ((c - 1 : ℕ) : ℤ) (T - n) hlo (m - (c - 1))
      (by rw [show ((c - 1 : ℕ) : ℤ) + ((m - (c - 1) : ℕ) : ℤ) = m by omega, hfm]; omega)
    obtain ⟨θb, h4, h5, h6⟩ := x2_ivt g hgs 0 n (by rw [hg0]; omega) c (by rw [zero_add]; omega)
    refine ⟨θa, θb, true, ?_, ?_, ?_⟩
    · simp only [↓reduceIte]
      rw [x2_cnt_compl]
      have : f θa = T - n := h3
      simp only [hf] at this
      omega
    · simp only [↓reduceIte]
      exact h6
    · intro i hi j hj
      simp only [↓reduceIte, Finset.mem_filter] at hi hj ⊢
      have := hαm i
      have := hβ0 j
      constructor <;> omega

/-! ## The labels: injectivity on the window and the shifted progression on `I × J` -/

theorem x2_inj {m x E : ℕ} {ε A lo hi : ℤ} (hm : 2 ≤ m) (hW : Window m x E ε A lo hi) {T : ℕ} {a₀ : ℤ}
    (hA : A ≤ a₀ - T + 1) (hA' : a₀ + T - 1 ≤ A + E - 5) {A₀ ℓ : ℤ}
    (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)]) :
    (∀ i ∈ range T, ∀ i' ∈ range T, (ℓ + (a₀ + i) * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) =
        (ℓ + (a₀ + i') * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) → i = i') ∧
    (∀ j ∈ range T, ∀ j' ∈ range T, ((j : ℤ) * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) =
        ((j' : ℤ) * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) → j = j') := by
  set s : ℤ := ((x ^ 2 % m : ℕ) : ℤ) with hs
  have hαinj : ∀ i ∈ range T, ∀ i' ∈ range T,
      (ℓ + (a₀ + i) * s) % (m : ℤ) = (ℓ + (a₀ + i') * s) % (m : ℤ) → i = i' := by
    intro i hi i' hi' he
    rw [Finset.mem_range] at hi hi'
    have h1 := hprog (a₀ + i)
    have h2 := hprog (a₀ + i')
    have h3 : square m x ε (a₀ + i) ≡ square m x ε (a₀ + i') [ZMOD ((m : ℤ) + 1)] := by
      refine h1.trans ?_
      rw [he]
      exact h2.symm
    have r1 := x2_digit_range m ((x : ℝ) ^ 2 * (ε + (m : ℝ) * (a₀ + i : ℤ)) / (m : ℝ) ^ 2)
    have r2 := x2_digit_range m ((x : ℝ) ^ 2 * (ε + (m : ℝ) * (a₀ + i' : ℤ)) / (m : ℝ) ^ 2)
    have h4 : square m x ε (a₀ + i) = square m x ε (a₀ + i') := by
      unfold Int.ModEq at h3
      unfold square at h3 ⊢
      rw [Int.emod_eq_of_lt r1.1 (by omega), Int.emod_eq_of_lt r2.1 (by omega)] at h3
      exact h3
    have h5 := hW.inj _ _ (by omega) (by omega) (by omega) (by omega) h4
    omega
  refine ⟨hαinj, ?_⟩
  intro j hj j' hj' he
  apply hαinj j hj j' hj'
  have h1 : (j : ℤ) * s ≡ (j' : ℤ) * s [ZMOD (m : ℤ)] := he
  have h2 := Int.ModEq.add_left (ℓ + a₀ * s) h1
  unfold Int.ModEq at h2
  rw [show ℓ + (a₀ + j) * s = ℓ + a₀ * s + j * s by ring,
    show ℓ + (a₀ + j') * s = ℓ + a₀ * s + j' * s by ring]
  exact h2

theorem x2_lab {m x : ℕ} {ε : ℤ} (hm : 2 ≤ m) {A₀ ℓ a₀ δ : ℤ}
    (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    (i j : ℕ)
    (hR : 0 ≤ (ℓ + (a₀ + i) * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) - ((j : ℤ) * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) +
        δ * m ∧
      (ℓ + (a₀ + i) * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) - ((j : ℤ) * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) +
        δ * m < m) :
    ∃ k : ℤ, square m x ε (a₀ + i - j) =
      A₀ + ((ℓ + (a₀ + i) * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) - ((j : ℤ) * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) +
        δ * m) + ((m : ℤ) + 1) * k := by
  set s : ℤ := ((x ^ 2 % m : ℕ) : ℤ) with hs
  have h1 : (ℓ + (a₀ + i - j) * s) % (m : ℤ) =
      (ℓ + (a₀ + i) * s) % (m : ℤ) - ((j : ℤ) * s) % (m : ℤ) + δ * m := by
    have h2 : ((ℓ + (a₀ + i) * s) % (m : ℤ) - ((j : ℤ) * s) % (m : ℤ) + δ * m) % (m : ℤ) =
        (ℓ + (a₀ + i) * s) % (m : ℤ) - ((j : ℤ) * s) % (m : ℤ) + δ * m := Int.emod_eq_of_lt hR.1 hR.2
    rw [← h2]
    show (ℓ + (a₀ + i - j) * s) ≡ ((ℓ + (a₀ + i) * s) % (m : ℤ) - ((j : ℤ) * s) % (m : ℤ) + δ * m)
      [ZMOD (m : ℤ)]
    refine Int.modEq_iff_dvd.mpr ⟨-((ℓ + (a₀ + i) * s) / m) + ((j : ℤ) * s) / m + δ, ?_⟩
    rw [Int.emod_def (ℓ + (a₀ + i) * s), Int.emod_def ((j : ℤ) * s)]
    ring
  obtain ⟨k, hk⟩ := (hprog (a₀ + i - j)).dvd
  refine ⟨-k, ?_⟩
  rw [h1] at hk
  linear_combination -hk

/-! ## The common core: the law of `a₀ + i − j` on `I × J` -/

theorem x2_core {m x T n : ℕ} {ε : ℤ} (hm : 2 ≤ m) (hT : 1 ≤ T) (hn1 : 1 ≤ n) (hTn : T ≤ 2 * n)
    (I J : Finset ℕ) (hI : I ⊆ range T) (hJ : J ⊆ range T) (hIc : I.card = n) (hJc : J.card = n)
    (a₀ A₀ δ : ℤ) (α β : ℕ → ℤ)
    (hαI : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hβJ : ∀ j ∈ J, ∀ j' ∈ J, β j = β j' → j = j')
    (hα0 : ∀ i, 0 ≤ α i) (hαm : ∀ i, α i < m) (hβ0 : ∀ j, 0 ≤ β j) (hβm : ∀ j, β j < m)
    (hlab : ∀ i ∈ I, ∀ j ∈ J, ∃ k : ℤ,
      square m x ε (a₀ + i - j) = A₀ + (α i - β j + δ * m) + ((m : ℤ) + 1) * k) :
    (∀ a, 0 ≤ (fun a => (((I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) / (n : ℝ) ^ 2) a) ∧
    ∑ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1),
      (fun a => (((I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) / (n : ℝ) ^ 2) a = 1 ∧
    ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε (Finset.Icc (a₀ - T + 1) (a₀ + T - 1))
      (fun a => (((I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) / (n : ℝ) ^ 2) h‖ ≤
      2 * ((m : ℝ) + 1) / T ∧
    ∀ h : ℤ, ‖Vsq m x ε (Finset.Icc (a₀ - T + 1) (a₀ + T - 1))
      (fun a => (((I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) / (n : ℝ) ^ 2) h‖ =
        ‖(1 / (n : ℂ)) * ∑ i ∈ I, eX (-(h : ℝ) * (α i : ℝ) / ((m : ℝ) + 1))‖ *
        ‖(1 / (n : ℂ)) * ∑ j ∈ J, eX ((h : ℝ) * (β j : ℝ) / ((m : ℝ) + 1))‖ := by
  classical
  have hsub : (I ×ˢ J).image (fun p => a₀ + (p.1 : ℤ) - p.2) ⊆ Finset.Icc (a₀ - T + 1) (a₀ + T - 1) := by
    intro a ha
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨hp1, hp2⟩ := Finset.mem_product.mp hp
    have := Finset.mem_range.mp (hI hp1)
    have := Finset.mem_range.mp (hJ hp2)
    rw [Finset.mem_Icc]
    constructor <;> omega
  have hvz : ∀ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1), a ∉ (I ×ˢ J).image (fun p => a₀ + (p.1 : ℤ) - p.2) →
      (((I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) / (n : ℝ) ^ 2 = 0 := by
    intro a _ ha
    have he : (I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a) = ∅ :=
      Finset.filter_eq_empty_iff.mpr (fun p hp he => ha (Finset.mem_image.mpr ⟨p, hp, he⟩))
    rw [he, Finset.card_empty]
    simp
  have hVS : ∀ h : ℤ, Vsq m x ε (Finset.Icc (a₀ - T + 1) (a₀ + T - 1))
      (fun a => (((I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) / (n : ℝ) ^ 2) h =
      Vsq m x ε ((I ×ˢ J).image (fun p => a₀ + (p.1 : ℤ) - p.2))
      (fun a => (((I ×ˢ J).filter (fun p => a₀ + (p.1 : ℤ) - p.2 = a)).card : ℝ) / (n : ℝ) ^ 2) h := by
    intro h
    unfold Vsq
    refine (Finset.sum_subset hsub (fun a ha hna => ?_)).symm
    simp only
    rw [hvz a ha hna]
    simp
  refine ⟨fun a => by positivity, ?_, ?_, ?_⟩
  · simp only
    rw [← Finset.sum_subset hsub (fun a ha hna => hvz a ha hna)]
    exact x2_fiber_mass I J a₀ n (by omega) hIc hJc
  · simp only [hVS]
    have hB : 0 < m + 1 := by omega
    have hb : (m : ℝ) + 1 = ((m + 1 : ℕ) : ℝ) := by push_cast; ring
    rw [hb, tsum_eq_sum (s := x2_H (m + 1)) (fun h hh => by rw [x2_Fmin_out hB h hh, zero_mul])]
    have hmα := x2_mass hB I α hαI hα0 (fun i => by push_cast; linarith [hαm i])
    have hmβ := x2_mass hB J β hβJ hβ0 (fun j => by push_cast; linarith [hβm j])
    rw [hIc] at hmα
    rw [hJc] at hmβ
    have hnr : (0 : ℝ) < n := by exact_mod_cast hn1
    have hTr : (0 : ℝ) < T := by exact_mod_cast hT
    have hTn' : (T : ℝ) ≤ 2 * n := by exact_mod_cast hTn
    have hBr : (0 : ℝ) < ((m + 1 : ℕ) : ℝ) := by exact_mod_cast hB
    calc _ ≤ ∑ h ∈ x2_H (m + 1), Fmin ((h : ℝ) / ((m + 1 : ℕ) : ℝ)) *
          ((1 / (n : ℝ) ^ 2) * ((‖∑ i ∈ I, eX (-((h : ℝ) * α i) / ((m + 1 : ℕ) : ℝ))‖ ^ 2 +
            ‖∑ j ∈ J, eX (-((h : ℝ) * β j) / ((m + 1 : ℕ) : ℝ))‖ ^ 2) / 2)) := by
          refine Finset.sum_le_sum (fun h _ => mul_le_mul_of_nonneg_left ?_ (x2_Fmin_nonneg _))
          exact x2_V_bound I J a₀ A₀ δ n α β hlab h
      _ = (1 / (n : ℝ) ^ 2) / 2 *
          ((∑ h ∈ x2_H (m + 1), Fmin ((h : ℝ) / ((m + 1 : ℕ) : ℝ)) *
            ‖∑ i ∈ I, eX (-((h : ℝ) * α i) / ((m + 1 : ℕ) : ℝ))‖ ^ 2) +
          (∑ h ∈ x2_H (m + 1), Fmin ((h : ℝ) / ((m + 1 : ℕ) : ℝ)) *
            ‖∑ j ∈ J, eX (-((h : ℝ) * β j) / ((m + 1 : ℕ) : ℝ))‖ ^ 2)) := by
          rw [← Finset.sum_add_distrib, Finset.mul_sum]
          refine Finset.sum_congr rfl (fun h _ => ?_)
          ring
      _ = ((m + 1 : ℕ) : ℝ) / n := by
          rw [hmα, hmβ]
          field_simp
          ring
      _ ≤ 2 * ((m + 1 : ℕ) : ℝ) / T := by
          rw [div_le_div_iff₀ hnr hTr]
          nlinarith
  · intro h
    rw [hVS h, x2_V_eq I J a₀ A₀ δ n α β hlab h, norm_mul, norm_mul, norm_mul, Complex.norm_conj, x2_norm_eX,
      Complex.norm_of_nonneg (by positivity), norm_mul, norm_mul]
    have hn' : ‖(1 / (n : ℂ))‖ = 1 / (n : ℝ) := by
      rw [norm_div, norm_one, Complex.norm_natCast]
    have hPa : ∑ i ∈ I, eX (-((h : ℝ) * α i) / ((m + 1 : ℕ) : ℝ)) =
        ∑ i ∈ I, eX (-(h : ℝ) * (α i : ℝ) / ((m : ℝ) + 1)) := by
      refine Finset.sum_congr rfl (fun i _ => ?_)
      congr 1
      push_cast
      ring
    have hPb : ‖∑ j ∈ J, eX ((h : ℝ) * (β j : ℝ) / ((m : ℝ) + 1))‖ =
        ‖∑ j ∈ J, eX (-((h : ℝ) * β j) / ((m + 1 : ℕ) : ℝ))‖ := by
      have hc : ∑ j ∈ J, eX ((h : ℝ) * (β j : ℝ) / ((m : ℝ) + 1)) =
          conj (∑ j ∈ J, eX (-((h : ℝ) * β j) / ((m + 1 : ℕ) : ℝ))) := by
        rw [map_sum]
        refine Finset.sum_congr rfl (fun j _ => ?_)
        rw [x2_eX_conj]
        congr 1
        push_cast
        ring
      rw [hc, Complex.norm_conj]
    rw [hn', hPa, hPb]
    set P := ‖∑ i ∈ I, eX (-(h : ℝ) * (α i : ℝ) / ((m : ℝ) + 1))‖ with hP
    set Q := ‖∑ j ∈ J, eX (-((h : ℝ) * β j) / ((m + 1 : ℕ) : ℝ))‖ with hQ
    ring

/-! ## X2b `median_struct` (Amendment 1) and X2 `median_mass` -/

/-- X2b `median_struct` (XII5 Lemma 4 made explicit; for O2's subcase `|s|ₘ < 100`): the median weights are the law
of `a₀ + i − j` on `I × J`. `I` is a threshold set of `aᵢ = [ℓ + (a₀ + i)s]ₘ` (its `n₂` largest when `top`, its `n₂`
smallest otherwise) and `J` the complementary threshold set of `bⱼ = [js]ₘ`, so `|V(h)| = |P(h)|·|Q(h)|`. The mass
bound of X2 holds for these weights. -/
theorem median_struct {m x E : ℕ} {ε A lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hε : ε = 1 ∨ ε = -1) (hW : Window m x E ε A lo hi) {T : ℕ} (hT : 1 ≤ T) {a₀ : ℤ}
    (hA : A ≤ a₀ - T + 1) (hA' : a₀ + T - 1 ≤ A + E - 5) {A₀ ℓ : ℤ}
    (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)]) :
    let s : ℤ := ((x ^ 2 % m : ℕ) : ℤ)
    let n₂ : ℕ := (T + 1) / 2
    let ai : ℕ → ℤ := fun i => (ℓ + (a₀ + i) * s) % (m : ℤ)
    let bj : ℕ → ℤ := fun j => ((j : ℤ) * s) % (m : ℤ)
    ∃ (I J : Finset ℕ) (θa θb : ℤ) (top : Bool),
      I.card = n₂ ∧ J.card = n₂ ∧
      I = (Finset.range T).filter (fun i => if top then θa ≤ ai i else ai i < θa) ∧
      J = (Finset.range T).filter (fun j => if top then bj j < θb else θb ≤ bj j) ∧
      let S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1)
      let v : ℤ → ℝ := fun a => (((I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) / (n₂ : ℝ) ^ 2
      (∀ a, 0 ≤ v a) ∧ ∑ a ∈ S, v a = 1 ∧
      ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v h‖ ≤ 2 * ((m : ℝ) + 1) / T ∧
      ∀ h : ℤ, ‖Vsq m x ε S v h‖ =
        ‖(1 / (n₂ : ℂ)) * ∑ i ∈ I, eX (-(h : ℝ) * (ai i : ℝ) / ((m : ℝ) + 1))‖ *
        ‖(1 / (n₂ : ℂ)) * ∑ j ∈ J, eX ((h : ℝ) * (bj j : ℝ) / ((m : ℝ) + 1))‖ := by
  intro s n₂ ai bj
  classical
  have hmz : (0 : ℤ) < m := by omega
  have hα0 : ∀ i, 0 ≤ ai i := fun i => Int.emod_nonneg _ (ne_of_gt hmz)
  have hαm : ∀ i, ai i < m := fun i => Int.emod_lt_of_pos _ hmz
  have hβ0 : ∀ j, 0 ≤ bj j := fun j => Int.emod_nonneg _ (ne_of_gt hmz)
  have hβm : ∀ j, bj j < m := fun j => Int.emod_lt_of_pos _ hmz
  obtain ⟨hαinj, hβinj⟩ := x2_inj hm hW hA hA' hprog
  have hn1 : 1 ≤ n₂ := by omega
  have hn2 : 2 * n₂ ≤ T + 1 := by omega
  obtain ⟨θa, θb, top, hIc, hJc, hIJ⟩ := x2_split2 hn1 hn2 ai bj hαinj hβinj hα0 hαm hβ0 hβm
  refine ⟨_, _, θa, θb, top, hIc, hJc, rfl, rfl, ?_⟩
  intro S v
  exact x2_core hm hT hn1 (by omega) _ _ (Finset.filter_subset _ _) (Finset.filter_subset _ _) hIc hJc
    a₀ A₀ (if top then 0 else 1) ai bj
    (fun i hi i' hi' he => hαinj i (Finset.filter_subset _ _ hi) i' (Finset.filter_subset _ _ hi') he)
    (fun j hj j' hj' he => hβinj j (Finset.filter_subset _ _ hj) j' (Finset.filter_subset _ _ hj') he)
    hα0 hαm hβ0 hβm (fun i hi j hj => x2_lab hm hprog i j (hIJ i hi j hj))

/-- X2 `median_mass` (XII5 Lemmas 4, 5): on any `2T − 1` consecutive addresses of the window there are median
weights (uniform law of `k_c + i − j` on `I × J`) of mass one with `Σ_h F(h/b)|V(h)| ≤ 2b/T` -/
theorem median_mass {m x E : ℕ} {ε A lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hε : ε = 1 ∨ ε = -1)
    (hW : Window m x E ε A lo hi) {T : ℕ} (hT : 1 ≤ T) {a₀ : ℤ}
    (hA : A ≤ a₀ - T + 1) (hA' : a₀ + T - 1 ≤ A + E - 5) :
    ∃ (S : Finset ℤ) (v : ℤ → ℝ), (∀ a ∈ S, a₀ - T + 1 ≤ a ∧ a ≤ a₀ + T - 1) ∧ (∀ a, 0 ≤ v a) ∧
      ∑ a ∈ S, v a = 1 ∧
      ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v h‖ ≤ 2 * ((m : ℝ) + 1) / T := by
  obtain ⟨A₀, ℓ, hprog⟩ := sq_prog hm hx1 hxm hε
  obtain ⟨I, J, θa, θb, top, _, _, _, _, h1, h2, h3, _⟩ :=
    median_struct hm hx1 hxm hε hW hT hA hA' hprog
  exact ⟨_, _, fun a ha => Finset.mem_Icc.mp ha, h1, h2, h3⟩

end F12S.R10
