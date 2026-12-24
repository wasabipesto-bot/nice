import R11C1Mass

/-!
# Round 11, leg L9 (C1 `count2P`), builder 4

T24 §1 Lemma with EB §3's polynomial `Q(n) = A·n² + B·n + C` (`P ∤ A`, `A + B` odd) and perturbed weight.

The proof runs on `ZMod (2P)` with round 10's generic tools of `R10X6LemR` (`x6_core`, `x6_inv`, `x6_swap`,
`x6_l1`, `x6_Wexp`, `x6_S2form`, `x6_conv`, `x6_sum_tri`), which hold for any modulus:
- the frequency `u = 0` is the main term, with the mass `Σ_n A(n) = κ·H²` (`l9_mass`);
- the frequency `u = P`: `e(P·Q(n)/2P) = (−1)^(n + C)`, and the transform of a triangle of even width at the
  frequency `P` vanishes (`l9_GP`, `l9_alt`);
- `u ≠ 0, P`: the complete sum `Σ_y e((u·Q(y) − ξy)/2P)` has modulus `2√P` on the parity class of `u` and `0`
  on the other (`l9_gauss`, by differencing: `2uAd ≡ 0` exactly at `d ∈ {0, P}`), so the incomplete sum is at
  most `(2√P/2P)·Σ_{ξ ≡ u (2)} |Â(ξ)| ≤ κ′·√P·H` by C1m `tri_mass` (`l9_S1gen`, `l9_S1`);
- the `p`-sum has `ℓ¹`-mass `2P·S·R` over the frequencies (`l9_S2`, round 10's `x6_S2` with `s` a unit of
  `ZMod (2P)` in place of a prime modulus).
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness
open scoped ComplexConjugate

/-! ## Characters of `ZMod (2P)` -/

lemma l9_e_int (P : ℕ) [NeZero (2 * P)] (m : ℤ) :
    ZMod.stdAddChar ((m : ZMod (2 * P))) = eX ((m : ℝ) / (2 * (P : ℝ))) := by
  rw [ZMod.stdAddChar_coe]
  unfold eX
  congr 1
  push_cast
  ring

lemma l9_e_val (P : ℕ) [NeZero (2 * P)] (ξ : ZMod (2 * P)) (t : ℤ) :
    ZMod.stdAddChar (ξ * (t : ZMod (2 * P))) = eX ((ξ.val : ℝ) * (t : ℝ) / (2 * (P : ℝ))) := by
  have h : ξ * (t : ZMod (2 * P)) = (((ξ.val : ℤ) * t : ℤ) : ZMod (2 * P)) := by
    push_cast
    rw [ZMod.natCast_zmod_val]
  rw [h, l9_e_int]
  push_cast
  ring_nf

lemma l9_eX_half : eX (1 / 2) = -1 := by
  unfold eX
  rw [show (2 * (π : ℂ) * Complex.I * ((1 / 2 : ℝ) : ℂ)) = π * Complex.I by push_cast; ring]
  exact Complex.exp_pi_mul_I

/-- `e(P·m/2P) = ±1` by the parity of `m` -/
lemma l9_chi (P : ℕ) [NeZero (2 * P)] (hP : 1 ≤ P) (m : ℤ) :
    ZMod.stdAddChar ((((P : ℤ) * m : ℤ)) : ZMod (2 * P)) = if Even m then 1 else -1 := by
  rw [l9_e_int]
  have hPr : (P : ℝ) ≠ 0 := by
    have : (0 : ℝ) < P := by exact_mod_cast hP
    exact this.ne'
  rcases Int.even_or_odd' m with ⟨k, hk | hk⟩
  · rw [if_pos ⟨k, by omega⟩, hk,
      show (((P : ℤ) * (2 * k) : ℤ) : ℝ) / (2 * (P : ℝ)) = ((k : ℤ) : ℝ) by push_cast; field_simp]
    exact l8_eX_int k
  · rw [if_neg (by rw [Int.not_even_iff_odd]; exact ⟨k, hk⟩), hk,
      show (((P : ℤ) * (2 * k + 1) : ℤ) : ℝ) / (2 * (P : ℝ)) = ((k : ℤ) : ℝ) + 1 / 2 by
        push_cast; field_simp,
      ← l8_eX_add, l8_eX_int, l9_eX_half, one_mul]

/-! ## Sums over `ZMod (2P)`, over `Ico`, and the reflection -/

lemma l9_zsum (P : ℕ) [NeZero (2 * P)] (F : ℕ → ℝ) :
    ∑ ξ : ZMod (2 * P), F ξ.val = ∑ k ∈ Finset.range (2 * P), F k := by
  apply Finset.sum_nbij' (fun ξ : ZMod (2 * P) => ξ.val) (fun k => (k : ZMod (2 * P)))
  · intro ξ _
    simp [ZMod.val_lt]
  · intro k _
    simp
  · intro ξ _
    simp [ZMod.natCast_zmod_val]
  · intro k hk
    rw [mem_range] at hk
    exact ZMod.val_cast_of_lt hk
  · intro ξ _
    rfl

lemma l9_Ico_range (T : ℕ) (f : ℤ → ℂ) : ∑ i ∈ Ico (0 : ℤ) T, f i = ∑ k ∈ Finset.range T, f k := by
  symm
  apply Finset.sum_nbij' (fun k : ℕ => (k : ℤ)) (fun i : ℤ => i.toNat)
  · intro k hk
    rw [mem_range] at hk
    rw [mem_Ico]
    omega
  · intro i hi
    rw [mem_Ico] at hi
    rw [mem_range]
    omega
  · intro k _
    simp
  · intro i hi
    rw [mem_Ico] at hi
    exact Int.toNat_of_nonneg hi.1
  · intro k _
    rfl

lemma l9_refl (K : ℕ) (w : ℤ → ℝ) (hw : ∀ n, w (-n) = w n) (t : ℝ) :
    ∑ n ∈ Icc (-(K : ℤ)) K, (w n : ℂ) * eX (t * (n : ℝ)) =
      ∑ n ∈ Icc (-(K : ℤ)) K, (w n : ℂ) * eX (-(t * (n : ℝ))) := by
  apply Finset.sum_nbij' (fun n : ℤ => -n) (fun n : ℤ => -n)
  · intro n hn
    rw [mem_Icc] at hn ⊢
    omega
  · intro n hn
    rw [mem_Icc] at hn ⊢
    omega
  · intro n _
    simp
  · intro n _
    simp
  · intro n _
    rw [hw]
    push_cast
    ring_nf

lemma l9_triA_neg (H : ℕ) (pert : Bool) (n : ℤ) : triA H pert (-n) = triA H pert n := by
  cases pert <;> simp [triA, triW, abs_neg]

/-- restricting a triangle of half-width `T` from `[−K, K]` to `[−T, T]` -/
lemma l9_restrict (T K : ℕ) (hTK : T ≤ K) (F : ℤ → ℂ) :
    ∑ n ∈ Icc (-(K : ℤ)) K, (triW T 0 n : ℂ) * F n = ∑ n ∈ Icc (-(T : ℤ)) T, (triW T 0 n : ℂ) * F n := by
  have h1 : Icc (-(T : ℤ)) T ⊆ Icc (-(K : ℤ)) K := by
    intro n hn
    simp only [mem_Icc] at hn ⊢
    omega
  have hz : ∀ n ∈ Icc (-(K : ℤ)) K, n ∉ Icc (-(T : ℤ)) T → (triW T 0 n : ℂ) * F n = 0 := by
    intro n _ hn
    have hn' : (T : ℤ) < |n| := by
      simp only [mem_Icc, not_and_or, not_le] at hn
      rcases hn with hn | hn
      · rw [abs_of_neg (by omega)]; omega
      · rw [abs_of_pos (by omega)]; omega
    have hc : ((T : ℕ) : ℝ) ≤ |(n : ℝ)| := by
      rw [← Int.cast_abs]
      exact_mod_cast hn'.le
    have : triW T 0 n = 0 := by
      unfold triW
      rw [sub_zero]
      exact max_eq_left (by linarith)
    rw [this]
    simp
  exact (Finset.sum_subset h1 hz).symm

/-! ## The mass of the weight in `n` -/

lemma l9_tri_sum (T : ℕ) : ∑ n ∈ Icc (-(T : ℤ)) T, (triW T 0 n : ℂ) = ((T : ℝ) ^ 2 : ℝ) := by
  have h := x6_sum_tri T 0
  simp only [zero_sub, zero_add] at h
  rw [← Complex.ofReal_sum]
  exact congrArg (fun x : ℝ => (x : ℂ)) h

lemma l9_mass (H : ℕ) (pert : Bool) (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) :
    ∑ n ∈ Icc (-(H : ℤ)) H, (triA H pert n : ℂ) = (((if pert then (7 / 8 : ℝ) else 1) * (H : ℝ) ^ 2 : ℝ) : ℂ) := by
  cases pert with
  | false =>
    simp only [Bool.false_eq_true, ↓reduceIte, one_mul]
    rw [← l9_tri_sum H]
    refine Finset.sum_congr rfl (fun n _ => ?_)
    simp [triA]
  | true =>
    simp only [↓reduceIte]
    obtain ⟨h4, _⟩ := hpert rfl
    obtain ⟨D, rfl⟩ : ∃ D, H = 2 * D := ⟨H / 2, by omega⟩
    have hD : (2 * D) / 2 = D := by omega
    have hA : ∀ n : ℤ, (triA (2 * D) true n : ℂ) = (triW (2 * D) 0 n : ℂ) * 1 - (triW D 0 n : ℂ) * (1 / 2) := by
      intro n
      rw [triA, if_pos rfl, hD]
      push_cast
      ring
    rw [Finset.sum_congr rfl (fun n _ => hA n), Finset.sum_sub_distrib]
    have hr := l9_restrict D (2 * D) (by omega) (fun _ => (1 / 2 : ℂ))
    rw [hr, ← Finset.sum_mul, ← Finset.sum_mul, l9_tri_sum, l9_tri_sum]
    push_cast
    ring

/-! ## The frequency `P`: the alternating transform of a triangle of even width -/

lemma l9_GP {P : ℕ} (hP : 1 ≤ P) (T : ℕ) (hT : Even T) : l8_G P T P = 0 := by
  have hPr : (P : ℝ) ≠ 0 := by
    have : (0 : ℝ) < P := by exact_mod_cast hP
    exact this.ne'
  unfold l8_G
  rw [l9_Ico_range]
  have h : ∀ k : ℕ, eX ((P : ℝ) * (((k : ℤ) : ℝ)) / (2 * (P : ℝ))) = (-1 : ℂ) ^ k := by
    intro k
    rw [show (P : ℝ) * (((k : ℤ) : ℝ)) / (2 * (P : ℝ)) = (k : ℝ) * (1 / 2) by push_cast; field_simp,
      l8_eX_nat_mul, l9_eX_half]
  simp_rw [h]
  rw [neg_one_geom_sum, if_pos hT]

/-- at the frequency `P` the transform of the weight vanishes (both widths even) -/
lemma l9_transP {P H : ℕ} (hP : 1 ≤ P) (hHe : Even H) (pert : Bool)
    (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) :
    ∑ n ∈ Icc (-(H : ℤ)) H, (triA H pert n : ℂ) * eX (-(((P : ℕ) : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) = 0 := by
  cases pert with
  | false =>
    have hA : ∀ n : ℤ, (triA H false n : ℂ) * eX (-(((P : ℕ) : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) =
        (triW H 0 n : ℂ) * eX (-(((P : ℕ) : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) := by
      intro n
      simp [triA]
    rw [Finset.sum_congr rfl (fun n _ => hA n), l8_fejer, l9_GP hP H hHe]
    simp
  | true =>
    obtain ⟨h4, _⟩ := hpert rfl
    obtain ⟨D, rfl⟩ : ∃ D, H = 2 * D := ⟨H / 2, by omega⟩
    have hDe : Even D := ⟨D / 2, by omega⟩
    rw [l8_pert_eq, l9_GP hP D hDe]
    simp

/-- `e(P·Q(n)/2P) = (±1)·e(−P·n/2P)`, the sign that of `(−1)^C` -/
lemma l9_chiQ {P : ℕ} [NeZero (2 * P)] (hP : 1 ≤ P) {A B Cc : ℤ} (hAB : Odd (A + B)) (n : ℤ) :
    ZMod.stdAddChar ((P : ZMod (2 * P)) * ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P))) =
      (if Even Cc then (1 : ℂ) else -1) * eX (-(((P : ℕ) : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) := by
  have e1 : (P : ZMod (2 * P)) * ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P)) =
      (((P : ℤ) * (A * n ^ 2 + B * n + Cc) : ℤ) : ZMod (2 * P)) := by push_cast; ring
  have e2 : eX (-(((P : ℕ) : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) =
      ZMod.stdAddChar ((((P : ℤ) * (-n) : ℤ)) : ZMod (2 * P)) := by
    rw [l9_e_int]
    push_cast
    ring_nf
  rw [e1, e2, l9_chi P hP, l9_chi P hP]
  obtain ⟨w, hw⟩ := Int.even_mul_pred_self n
  have hq : A * n ^ 2 + B * n + Cc = 2 * (A * w) + ((A + B) * n + Cc) := by linear_combination A * hw
  have hE : ¬ Even (A + B) := Int.not_even_iff_odd.mpr hAB
  have hEQ : Even (A * n ^ 2 + B * n + Cc) ↔ (Even n ↔ Even Cc) := by
    have h2 : Even (2 * (A * w)) := even_two_mul _
    have h3 : Even ((A + B) * n) ↔ Even n := by
      rw [Int.even_mul]
      constructor
      · rintro (h | h)
        · exact absurd h hE
        · exact h
      · exact Or.inr
    rw [hq, Int.even_add, Int.even_add, h3]
    exact ⟨fun h => h.mp h2, fun h => ⟨fun _ => h, fun _ => h2⟩⟩
  have hneg : Even (-n) ↔ Even n := even_neg
  by_cases hn : Even n <;> by_cases hc : Even Cc
  · rw [if_pos (hEQ.mpr (iff_of_true hn hc)), if_pos hc, if_pos (hneg.mpr hn)]
    norm_num
  · rw [if_neg (fun h => hc ((hEQ.mp h).mp hn)), if_neg hc, if_pos (hneg.mpr hn)]
    norm_num
  · rw [if_neg (fun h => hn ((hEQ.mp h).mpr hc)), if_pos hc, if_neg (fun h => hn (hneg.mp h))]
    norm_num
  · rw [if_pos (hEQ.mpr (iff_of_false hn hc)), if_neg hc, if_neg (fun h => hn (hneg.mp h))]
    norm_num

/-! ## The complete sum modulo `2P` (differencing) -/

lemma l9_Lzero {P : ℕ} (hP : P.Prime) [NeZero (2 * P)] {A : ℤ} (hA : ¬ (P : ℤ) ∣ A) (u : ZMod (2 * P))
    (hu0 : u ≠ 0) (huP : u ≠ (P : ZMod (2 * P))) (d : ZMod (2 * P)) :
    2 * u * (A : ZMod (2 * P)) * d = 0 ↔ d = 0 ∨ d = (P : ZMod (2 * P)) := by
  have hPP : (2 * (P : ZMod (2 * P))) = 0 := by
    have : ((2 * P : ℕ) : ZMod (2 * P)) = 0 := ZMod.natCast_self _
    push_cast at this
    exact this
  constructor
  · intro h
    have hU : u = ((u.val : ℤ) : ZMod (2 * P)) := by simp [ZMod.natCast_zmod_val]
    have hD : d = ((d.val : ℤ) : ZMod (2 * P)) := by simp [ZMod.natCast_zmod_val]
    have h' : ((2 * (u.val : ℤ) * A * (d.val : ℤ) : ℤ) : ZMod (2 * P)) = 0 := by
      rw [hU, hD] at h
      push_cast at h ⊢
      exact h
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h'
    obtain ⟨k, hk⟩ := h'
    have hk' : (u.val : ℤ) * A * (d.val : ℤ) = (P : ℤ) * k := by push_cast at hk; linarith
    have hdvd : (P : ℤ) ∣ (u.val : ℤ) * A * (d.val : ℤ) := ⟨k, hk'⟩
    have hPrime : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
    have hult : u.val < 2 * P := ZMod.val_lt u
    have hdlt : d.val < 2 * P := ZMod.val_lt d
    rcases hPrime.dvd_or_dvd hdvd with h1 | h1
    · rcases hPrime.dvd_or_dvd h1 with h2 | h2
      · exfalso
        obtain ⟨j, hj⟩ := h2
        have hj0 : 0 ≤ j := by
          by_contra hneg
          push_neg at hneg
          have : (P : ℤ) * j < 0 := mul_neg_of_pos_of_neg (by exact_mod_cast hP.pos) hneg
          omega
        have hj2 : j < 2 := by
          by_contra hge
          push_neg at hge
          have : (P : ℤ) * 2 ≤ (P : ℤ) * j := mul_le_mul_of_nonneg_left hge (by positivity)
          omega
        interval_cases j
        · have : u.val = 0 := by omega
          exact hu0 ((ZMod.val_eq_zero u).mp this)
        · have : u.val = P := by omega
          apply huP
          rw [← ZMod.natCast_zmod_val u, this]
      · exact absurd h2 hA
    · obtain ⟨j, hj⟩ := h1
      have hj0 : 0 ≤ j := by
        by_contra hneg
        push_neg at hneg
        have : (P : ℤ) * j < 0 := mul_neg_of_pos_of_neg (by exact_mod_cast hP.pos) hneg
        omega
      have hj2 : j < 2 := by
        by_contra hge
        push_neg at hge
        have : (P : ℤ) * 2 ≤ (P : ℤ) * j := mul_le_mul_of_nonneg_left hge (by positivity)
        omega
      interval_cases j
      · left
        have : d.val = 0 := by omega
        exact (ZMod.val_eq_zero d).mp this
      · right
        have : d.val = P := by omega
        rw [← ZMod.natCast_zmod_val d, this]
  · rintro (h | h)
    · rw [h, mul_zero]
    · rw [h, show 2 * u * (A : ZMod (2 * P)) * (P : ZMod (2 * P)) = u * A * (2 * (P : ZMod (2 * P))) by ring,
        hPP, mul_zero]

lemma l9_gauss {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) [NeZero (2 * P)] {A B Cc : ℤ}
    (hA : ¬ (P : ℤ) ∣ A) (hAB : Odd (A + B)) (u ξ : ZMod (2 * P)) (hu0 : u ≠ 0)
    (huP : u ≠ (P : ZMod (2 * P))) :
    ‖∑ y : ZMod (2 * P), ZMod.stdAddChar (u * ((A : ZMod (2 * P)) * y ^ 2 + (B : ZMod (2 * P)) * y + (Cc : ZMod (2 * P)))) *
        ZMod.stdAddChar (-(ξ * y))‖ ≤ if ξ.val % 2 = u.val % 2 then 2 * √(P : ℝ) else 0 := by
  have hP1 : 1 ≤ P := hP.one_lt.le
  let f : ZMod (2 * P) → ZMod (2 * P) := fun y => u * ((A : ZMod (2 * P)) * y ^ 2 + (B : ZMod (2 * P)) * y + (Cc : ZMod (2 * P))) + -(ξ * y)
  let L : ZMod (2 * P) → ZMod (2 * P) := fun d => 2 * u * (A : ZMod (2 * P)) * d
  let R : ZMod (2 * P) → ZMod (2 * P) := fun d => u * ((A : ZMod (2 * P)) * d ^ 2 + (B : ZMod (2 * P)) * d) - ξ * d
  have hf : ∀ z d, f (z + d) = f z + (L d * z + R d) := by
    intro z d
    simp only [f, L, R]
    ring
  have hR0 : R 0 = 0 := by simp [R]
  have hsum : ∑ y : ZMod (2 * P), ZMod.stdAddChar (u * ((A : ZMod (2 * P)) * y ^ 2 + (B : ZMod (2 * P)) * y + (Cc : ZMod (2 * P)))) *
      ZMod.stdAddChar (-(ξ * y)) = ∑ z : ZMod (2 * P), ZMod.stdAddChar (f z) := by
    refine Finset.sum_congr rfl (fun y _ => ?_)
    rw [← AddChar.map_add_eq_mul]
  rw [hsum]
  have hsq : (∑ z : ZMod (2 * P), ZMod.stdAddChar (f z)) * conj (∑ z : ZMod (2 * P), ZMod.stdAddChar (f z)) =
      ∑ d : ZMod (2 * P), ZMod.stdAddChar (R d) * (if L d = 0 then ((2 * P : ℕ) : ℂ) else 0) := by
    rw [map_sum, Finset.sum_mul_sum, Finset.sum_comm]
    have h1 : ∀ z' : ZMod (2 * P), ∑ z : ZMod (2 * P), ZMod.stdAddChar (f z) * conj (ZMod.stdAddChar (f z')) =
        ∑ d : ZMod (2 * P), ZMod.stdAddChar (R d) * ZMod.stdAddChar (z' * L d) := by
      intro z'
      conv_lhs => rw [← Equiv.sum_comp (Equiv.addLeft z')]
      refine Finset.sum_congr rfl (fun d _ => ?_)
      show ZMod.stdAddChar (f (z' + d)) * conj (ZMod.stdAddChar (f z')) = _
      rw [← AddChar.map_neg_eq_conj, ← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul, hf]
      congr 1; ring
    simp_rw [h1]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum, x6_orth]
  -- only `d = 0` and `d = P` survive
  have hP0 : (0 : ZMod (2 * P)) ≠ (P : ZMod (2 * P)) := by
    intro h
    have : ((P : ZMod (2 * P))).val = P := ZMod.val_cast_of_lt (by omega)
    rw [← h, ZMod.val_zero] at this
    omega
  have hsq2 : ∑ d : ZMod (2 * P), ZMod.stdAddChar (R d) * (if L d = 0 then ((2 * P : ℕ) : ℂ) else 0) =
      ((2 * P : ℕ) : ℂ) * (1 + ZMod.stdAddChar (R (P : ZMod (2 * P)))) := by
    rw [Finset.sum_eq_add_of_mem 0 (P : ZMod (2 * P)) (mem_univ _) (mem_univ _) hP0]
    · have hL0 : L 0 = 0 := by simp [L]
      have hLP : L (P : ZMod (2 * P)) = 0 := (l9_Lzero hP hA u hu0 huP _).mpr (Or.inr rfl)
      rw [if_pos hL0, if_pos hLP, hR0, AddChar.map_zero_eq_one]
      ring
    · intro d _ hd
      rw [if_neg (fun h => by
        rcases (l9_Lzero hP hA u hu0 huP d).mp h with h' | h'
        · exact hd.1 h'
        · exact hd.2 h'), mul_zero]
  -- the value of `e(R(P))`: `+1` on the parity class of `u`, `−1` on the other
  have hodd : Odd (A * P + B) := by
    have hPo : Odd (P : ℤ) := by exact_mod_cast hP.odd_of_ne_two hP2
    obtain ⟨a, ha⟩ := hPo
    obtain ⟨b, hb⟩ := hAB
    exact ⟨A * a + b, by rw [ha]; linear_combination hb⟩
  have hRP : ZMod.stdAddChar (R (P : ZMod (2 * P))) = if ξ.val % 2 = u.val % 2 then 1 else -1 := by
    have e : R (P : ZMod (2 * P)) =
        ((((P : ℤ) * ((u.val : ℤ) * (A * P + B) - (ξ.val : ℤ)) : ℤ)) : ZMod (2 * P)) := by
      simp only [R]
      push_cast
      rw [ZMod.natCast_zmod_val, ZMod.natCast_zmod_val]
      ring
    rw [e, l9_chi P hP1]
    have hpar : Even ((u.val : ℤ) * (A * P + B) - (ξ.val : ℤ)) ↔ ξ.val % 2 = u.val % 2 := by
      have hE : ¬ Even (A * P + B) := Int.not_even_iff_odd.mpr hodd
      rw [Int.even_sub, Int.even_mul]
      simp only [hE, or_false, Int.even_coe_nat, Nat.even_iff]
      omega
    by_cases h : ξ.val % 2 = u.val % 2
    · rw [if_pos (hpar.mpr h), if_pos h]
    · rw [if_neg (fun h' => h (hpar.mp h')), if_neg h]
  rw [hsq2, hRP, Complex.mul_conj'] at hsq
  by_cases h : ξ.val % 2 = u.val % 2
  · rw [if_pos h] at hsq ⊢
    have h4 : ‖∑ z : ZMod (2 * P), ZMod.stdAddChar (f z)‖ ^ 2 = (2 * √(P : ℝ)) ^ 2 := by
      have : (((‖∑ z : ZMod (2 * P), ZMod.stdAddChar (f z)‖ ^ 2 : ℝ)) : ℂ) = ((4 * (P : ℝ) : ℝ) : ℂ) := by
        push_cast
        rw [hsq]
        have : ((2 * P : ℕ) : ℂ) = 2 * (P : ℂ) := by push_cast; ring
        rw [this]
        ring
      have h' : ‖∑ z : ZMod (2 * P), ZMod.stdAddChar (f z)‖ ^ 2 = 4 * (P : ℝ) := by exact_mod_cast this
      rw [h', mul_pow, Real.sq_sqrt (Nat.cast_nonneg _)]
      ring
    rw [← Real.sqrt_sq (norm_nonneg _), h4, Real.sqrt_sq (by positivity)]
  · rw [if_neg h] at hsq ⊢
    have h0 : ‖∑ z : ZMod (2 * P), ZMod.stdAddChar (f z)‖ ^ 2 = 0 := by
      have : (((‖∑ z : ZMod (2 * P), ZMod.stdAddChar (f z)‖ ^ 2 : ℝ)) : ℂ) = ((0 : ℝ) : ℂ) := by
        push_cast
        rw [hsq]
        ring
      exact_mod_cast this
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h0
    rw [this]

/-! ## The `n`-sum at a nonzero frequency -/

lemma l9_S1gen {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) [NeZero (2 * P)] {A B Cc : ℤ}
    (hA : ¬ (P : ℤ) ∣ A) (hAB : Odd (A + B)) (K : ℕ) (w : ℤ → ℝ) (hw : ∀ n, w (-n) = w n)
    (u : ZMod (2 * P)) (hu0 : u ≠ 0) (huP : u ≠ (P : ZMod (2 * P))) :
    ‖∑ n ∈ Icc (-(K : ℤ)) K, (w n : ℂ) *
        ZMod.stdAddChar (u * ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P)))‖ ≤
      2 * √(P : ℝ) / (2 * P) * ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = u.val % 2),
        ‖∑ n ∈ Icc (-(K : ℤ)) K, (w n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ := by
  have hP1 : 1 ≤ P := hP.one_lt.le
  have hPr : (0 : ℝ) < P := by exact_mod_cast hP1
  have hinv : ∀ n : ℤ, ZMod.stdAddChar (u * ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P))) =
      (1 / ((2 * P : ℕ) : ℂ)) * ∑ ξ : ZMod (2 * P), (∑ y : ZMod (2 * P),
        ZMod.stdAddChar (u * ((A : ZMod (2 * P)) * y ^ 2 + (B : ZMod (2 * P)) * y + (Cc : ZMod (2 * P)))) * ZMod.stdAddChar (-(ξ * y))) *
          ZMod.stdAddChar (ξ * (n : ZMod (2 * P))) := by
    intro n
    rw [show ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P)) =
        (A : ZMod (2 * P)) * (n : ZMod (2 * P)) ^ 2 + (B : ZMod (2 * P)) * (n : ZMod (2 * P)) +
          (Cc : ZMod (2 * P)) by push_cast; ring]
    exact x6_inv (fun z => ZMod.stdAddChar (u * ((A : ZMod (2 * P)) * z ^ 2 + (B : ZMod (2 * P)) * z + (Cc : ZMod (2 * P))))) _
  simp_rw [hinv]
  rw [x6_swap, norm_mul]
  have hn : ‖(1 : ℂ) / ((2 * P : ℕ) : ℂ)‖ = 1 / (2 * (P : ℝ)) := by
    rw [norm_div, norm_one]
    push_cast
    rw [Complex.norm_mul, Complex.norm_ofNat, Complex.norm_natCast]
  rw [hn]
  have hpt : ∀ ξ : ZMod (2 * P), ‖(∑ y : ZMod (2 * P),
        ZMod.stdAddChar (u * ((A : ZMod (2 * P)) * y ^ 2 + (B : ZMod (2 * P)) * y + (Cc : ZMod (2 * P)))) * ZMod.stdAddChar (-(ξ * y))) *
        ∑ t ∈ Icc (-(K : ℤ)) K, (w t : ℂ) * ZMod.stdAddChar (ξ * (t : ZMod (2 * P)))‖ ≤
      (fun k : ℕ => if k % 2 = u.val % 2 then 2 * √(P : ℝ) *
        ‖∑ n ∈ Icc (-(K : ℤ)) K, (w n : ℂ) * eX (-((k : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ else 0) ξ.val := by
    intro ξ
    rw [norm_mul]
    have e : ∑ t ∈ Icc (-(K : ℤ)) K, (w t : ℂ) * ZMod.stdAddChar (ξ * (t : ZMod (2 * P))) =
        ∑ n ∈ Icc (-(K : ℤ)) K, (w n : ℂ) * eX (-((ξ.val : ℝ) * (n : ℝ)) / (2 * (P : ℝ))) := by
      have e1 : ∀ t : ℤ, ZMod.stdAddChar (ξ * (t : ZMod (2 * P))) =
          eX (((ξ.val : ℝ) / (2 * (P : ℝ))) * (t : ℝ)) := by
        intro t
        rw [l9_e_val]
        ring_nf
      simp_rw [e1]
      rw [l9_refl K w hw]
      refine Finset.sum_congr rfl (fun n _ => ?_)
      ring_nf
    rw [e]
    have hg := l9_gauss hP hP2 (Cc := Cc) hA hAB u ξ hu0 huP
    simp only
    split_ifs with h
    · rw [if_pos h] at hg
      exact mul_le_mul_of_nonneg_right hg (norm_nonneg _)
    · rw [if_neg h] at hg
      have : ‖∑ y : ZMod (2 * P), ZMod.stdAddChar (u * ((A : ZMod (2 * P)) * y ^ 2 + (B : ZMod (2 * P)) * y + (Cc : ZMod (2 * P)))) *
          ZMod.stdAddChar (-(ξ * y))‖ = 0 := le_antisymm hg (norm_nonneg _)
      rw [this, zero_mul]
  calc 1 / (2 * (P : ℝ)) * ‖∑ ξ : ZMod (2 * P), _‖
      ≤ 1 / (2 * (P : ℝ)) * ∑ ξ : ZMod (2 * P), (fun k : ℕ => if k % 2 = u.val % 2 then 2 * √(P : ℝ) *
          ‖∑ n ∈ Icc (-(K : ℤ)) K, (w n : ℂ) * eX (-((k : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ else 0) ξ.val := by
        gcongr
        exact (norm_sum_le _ _).trans (Finset.sum_le_sum (fun ξ _ => hpt ξ))
    _ = 1 / (2 * (P : ℝ)) * ∑ k ∈ Finset.range (2 * P), (if k % 2 = u.val % 2 then 2 * √(P : ℝ) *
          ‖∑ n ∈ Icc (-(K : ℤ)) K, (w n : ℂ) * eX (-((k : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ else 0) := by
        congr 1
        exact l9_zsum P (fun k : ℕ => if k % 2 = u.val % 2 then 2 * √(P : ℝ) *
          ‖∑ n ∈ Icc (-(K : ℤ)) K, (w n : ℂ) * eX (-((k : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ else 0)
    _ = _ := by
        rw [← Finset.sum_filter, ← Finset.mul_sum]
        ring

lemma l9_S1 {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) [NeZero (2 * P)] {A B Cc : ℤ}
    (hA : ¬ (P : ℤ) ∣ A) (hAB : Odd (A + B)) {H : ℕ} (hH1 : 1 ≤ H) (hHP : H ≤ P) (hHe : Even H)
    (pert : Bool) (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) (u : ZMod (2 * P)) (hu0 : u ≠ 0) :
    ‖∑ n ∈ Icc (-(H : ℤ)) H, (triA H pert n : ℂ) *
        ZMod.stdAddChar (u * ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P)))‖ ≤
      (if pert then (849 / 1000 : ℝ) else 1) * √(P : ℝ) * H := by
  have hP1 : 1 ≤ P := hP.one_lt.le
  have hPr : (0 : ℝ) < P := by exact_mod_cast hP1
  have hk : (0 : ℝ) ≤ (if pert then (849 / 1000 : ℝ) else 1) := by split_ifs <;> norm_num
  by_cases huP : u = (P : ZMod (2 * P))
  · rw [huP]
    have e : ∀ n : ℤ, (triA H pert n : ℂ) *
        ZMod.stdAddChar ((P : ZMod (2 * P)) * ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P))) =
        (if Even Cc then (1 : ℂ) else -1) *
          ((triA H pert n : ℂ) * eX (-(((P : ℕ) : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))) := by
      intro n
      rw [l9_chiQ hP1 hAB]
      ring
    rw [Finset.sum_congr rfl (fun n _ => e n), ← Finset.mul_sum, l9_transP hP1 hHe pert hpert, mul_zero,
      norm_zero]
    positivity
  · calc _ ≤ 2 * √(P : ℝ) / (2 * P) * ∑ ξ ∈ (Finset.range (2 * P)).filter (fun ξ => ξ % 2 = u.val % 2),
          ‖∑ n ∈ Icc (-(H : ℤ)) H, (triA H pert n : ℂ) * eX (-((ξ : ℝ) * (n : ℝ)) / (2 * (P : ℝ)))‖ :=
          l9_S1gen hP hP2 hA hAB H (triA H pert) (l9_triA_neg H pert) u hu0 huP
      _ ≤ 2 * √(P : ℝ) / (2 * P) * ((if pert then (849 / 1000 : ℝ) else 1) * (2 * (P : ℝ)) * H / 2) := by
          gcongr
          exact tri_mass hP1 hH1 hHP hHe pert hpert (u.val)
      _ = _ := by
          field_simp

/-! ## The `p`-sum: `ℓ¹` over the frequencies, `s` a unit of `ZMod M` -/

lemma l9_reidx {M : ℕ} [NeZero M] (T : ℕ) (c₀ : ℤ) (r s s' : ZMod M) (hs : s * s' = 1) :
    ∑ u : ZMod M, ‖x6_K M T c₀ (-((r + u) * s))‖ = ∑ v : ZMod M, ‖x6_K M T c₀ v‖ := by
  refine Fintype.sum_bijective (fun u => -((r + u) * s)) ?_ _ _ (fun u => rfl)
  rw [← Finite.injective_iff_bijective]
  intro u u' h
  have h' : (r + u) * s = (r + u') * s := neg_inj.mp h
  have h'' : r + u = r + u' := by
    have := congrArg (· * s') h'
    simpa only [mul_assoc, hs, mul_one] using this
  exact add_left_cancel h''

lemma l9_S2 {M : ℕ} [NeZero M] (T₂ T₃ : ℕ) (h2 : T₂ ≤ M) (h3 : T₃ ≤ M) (p₀ y₀ : ℤ)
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
        rw [l9_reidx T₂ p₀ r s s' hs, x6_l1 T₂ h2 p₀]
    _ = 1 / (M : ℝ) * (((M : ℝ) * T₃) * ((M : ℝ) * T₂)) := by
        rw [← Finset.sum_mul, x6_l1 T₃ h3 y₀]
    _ = (M : ℝ) * T₂ * T₃ := by
        field_simp

/-! ## Assembly -/

lemma l9_per (P R : ℕ) (z₀ y : ℤ) : triPer (2 * P) R z₀ y = x6_W (2 * P) R z₀ (y : ZMod (2 * P)) := by
  unfold triPer x6_W
  refine Finset.sum_congr rfl (fun z' _ => ?_)
  have hiff : (z' - y) % ((2 * P : ℕ) : ℤ) = 0 ↔ (z' : ZMod (2 * P)) - (y : ZMod (2 * P)) = 0 := by
    rw [x6_cond, Int.cast_sub]
  by_cases h : (z' - y) % ((2 * P : ℕ) : ℤ) = 0
  · rw [if_pos h, if_pos (hiff.mp h)]
    rfl
  · rw [if_neg h, if_neg (fun h' => h (hiff.mpr h'))]

/-- C1 `count2P` (T24 §1 Lemma with EB §3's polynomial and perturbed weight): for `Q(n) = A·n² + B·n + C` with
`P ∤ A` and `A + B` odd (so `Q(n) ≡ n + C (mod 2)`), a step `s` prime to `2P`, `H` even, `H, S, R ≤ P`: the count of
`Q(n) ≡ c + p·s (mod 2P)` with the weights `A(n)·B(p)·C(Q(n))` differs from `κ·(H²/N)·Σ_p B(p)·C(c + ps)` by at
most `κ′·√P·H·S·R`; `(κ, κ′) = (1, 1)` for the triangle and `(7/8, .849)` for the perturbed weight -/
theorem count2P {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) {A B Cc s c : ℤ} (hA : ¬ (P : ℤ) ∣ A) (hAB : Odd (A + B))
    (hs : ¬ (P : ℤ) ∣ s) (hs2 : Odd s) {H S R : ℕ} (hH1 : 1 ≤ H) (hHP : H ≤ P) (hHe : Even H)
    (hS1 : 1 ≤ S) (hSP : S ≤ P) (hR1 : 1 ≤ R) (hRP : R ≤ P) (pert : Bool)
    (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) (p₀ z₀ : ℤ) :
    let N : ℕ := 2 * P
    let Q : ℤ → ℤ := fun n => A * n ^ 2 + B * n + Cc
    |(∑ n ∈ Finset.Icc (-(H : ℤ)) H, ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S),
        if (Q n - c - p * s) % (N : ℤ) = 0 then triA H pert n * triW S p₀ p * triPer N R z₀ (Q n) else 0) -
      (if pert then (7 / 8 : ℝ) else 1) * ((H : ℝ) ^ 2 / N) *
        ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S), triW S p₀ p * triPer N R z₀ (c + p * s)| ≤
      (if pert then (849 / 1000 : ℝ) else 1) * √(P : ℝ) * H * S * R := by
  dsimp only
  haveI : NeZero (2 * P) := ⟨by have := hP.two_le; omega⟩
  have hP1 : 1 ≤ P := hP.one_lt.le
  have hPr : (0 : ℝ) < P := by exact_mod_cast hP1
  -- `s` is a unit modulo `2P`
  have hcop : IsCoprime s ((2 * P : ℕ) : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_eq_natAbs]
    show Nat.Coprime s.natAbs (2 * P)
    apply Nat.Coprime.mul_right
    · exact Nat.coprime_two_right.mpr (Int.natAbs_odd.mpr hs2)
    · exact Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hP).mpr
        (fun h => hs (Int.natCast_dvd.mpr h)))
  have hss : (s : ZMod (2 * P)) * (s : ZMod (2 * P))⁻¹ = 1 := ZMod.intCast_mul_inv_eq_one hcop
  obtain ⟨κ, hκ⟩ : ∃ κ : ℝ, κ = if pert then (7 / 8 : ℝ) else 1 := ⟨_, rfl⟩
  obtain ⟨κ', hκ'⟩ : ∃ κ' : ℝ, κ' = if pert then (849 / 1000 : ℝ) else 1 := ⟨_, rfl⟩
  have hκ'0 : 0 ≤ κ' := by rw [hκ']; split_ifs <;> norm_num
  rw [← hκ, ← hκ']
  have hmass : ∑ n ∈ Icc (-(H : ℤ)) H, (triA H pert n : ℂ) = ((κ * (H : ℝ) ^ 2 : ℝ) : ℂ) := by
    rw [hκ]
    exact l9_mass (P := P) H pert hpert
  have h1 : ∀ u : ZMod (2 * P), u ≠ 0 → ‖∑ n ∈ Icc (-(H : ℤ)) H, (triA H pert n : ℂ) *
      ZMod.stdAddChar (u * ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P)))‖ ≤ κ' * √(P : ℝ) * H := by
    intro u hu
    rw [hκ']
    exact l9_S1 hP hP2 hA hAB hH1 hHP hHe pert hpert u hu
  have htri : ∀ p : ℤ, triW S p₀ p = x6_tri S p₀ p := fun p => rfl
  have key := x6_core (Icc (-(H : ℤ)) H) (Icc (p₀ - S) (p₀ + S)) (fun n => (triA H pert n : ℂ))
    (fun p => (x6_tri S p₀ p : ℂ) *
      (x6_W (2 * P) R z₀ ((c : ZMod (2 * P)) + (p : ZMod (2 * P)) * (s : ZMod (2 * P))) : ℂ))
    (fun n => ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P)))
    (fun p => (c : ZMod (2 * P)) + (p : ZMod (2 * P)) * (s : ZMod (2 * P)))
    (κ * (H : ℝ) ^ 2) (κ' * √(P : ℝ) * H) (((2 * P : ℕ) : ℝ) * S * R) (by positivity) hmass h1
    (l9_S2 S R (by omega) (by omega) p₀ z₀ (c : ZMod (2 * P)) (s : ZMod (2 * P)) _ hss)
  have e1 : ∀ n p : ℤ, (((if (A * n ^ 2 + B * n + Cc - c - p * s) % ((2 * P : ℕ) : ℤ) = 0 then
      triA H pert n * triW S p₀ p * triPer (2 * P) R z₀ (A * n ^ 2 + B * n + Cc) else 0 : ℝ)) : ℂ) =
      (triA H pert n : ℂ) * ((x6_tri S p₀ p : ℂ) *
        (x6_W (2 * P) R z₀ ((c : ZMod (2 * P)) + (p : ZMod (2 * P)) * (s : ZMod (2 * P))) : ℂ)) *
        (if ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P)) -
            ((c : ZMod (2 * P)) + (p : ZMod (2 * P)) * (s : ZMod (2 * P))) = 0 then (1 : ℂ) else 0) := by
    intro n p
    have hiff : (A * n ^ 2 + B * n + Cc - c - p * s) % ((2 * P : ℕ) : ℤ) = 0 ↔
        ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P)) -
          ((c : ZMod (2 * P)) + (p : ZMod (2 * P)) * (s : ZMod (2 * P))) = 0 := by
      rw [x6_cond]
      push_cast
      constructor <;> intro h <;> linear_combination h
    by_cases hc : (A * n ^ 2 + B * n + Cc - c - p * s) % ((2 * P : ℕ) : ℤ) = 0
    · have hz := hiff.mp hc
      have hq : ((A * n ^ 2 + B * n + Cc : ℤ) : ZMod (2 * P)) =
          (c : ZMod (2 * P)) + (p : ZMod (2 * P)) * (s : ZMod (2 * P)) := sub_eq_zero.mp hz
      rw [if_pos hc, if_pos hz, l9_per, hq, htri]
      push_cast
      ring
    · rw [if_neg hc, if_neg (fun h => hc (hiff.mpr h))]
      simp
  have e2 : ∀ p : ℤ, triW S p₀ p * triPer (2 * P) R z₀ (c + p * s) =
      x6_tri S p₀ p * x6_W (2 * P) R z₀ ((c : ZMod (2 * P)) + (p : ZMod (2 * P)) * (s : ZMod (2 * P))) := by
    intro p
    rw [l9_per, htri]
    push_cast
    rfl
  rw [← Real.norm_eq_abs, ← Complex.norm_real]
  refine le_of_eq_of_le ?_ (key.trans (le_of_eq ?_))
  · congr 1
    rw [Complex.ofReal_sub, Complex.ofReal_sum]
    congr 1
    · refine Finset.sum_congr rfl (fun n _ => ?_)
      rw [Complex.ofReal_sum]
      exact Finset.sum_congr rfl (fun p _ => e1 n p)
    · rw [Finset.sum_congr rfl (fun p _ => e2 p)]
      push_cast
      ring
  · field_simp

end F12S.R11
