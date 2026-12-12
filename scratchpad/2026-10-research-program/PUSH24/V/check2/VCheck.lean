import Ladder.Transfer3

/-!
# VCheck: independent check of PUSH24/V PROOF.md Lemma 2.3 (and Lemma 2.2, Corollary 2.5)

`Conj10.Setup` without its fields `hw : w₂ + w₃ = b`, `hw2 : b ≤ 3w₂`, `hw3 : b ≤ 3w₃`
(and without `r2`, `r3`, which the arcs do not need). The proofs of `Conj10.transfer10`,
`Ladder.transfer_top3`, `Ladder.arcsJ` are copied verbatim with `S : SetupW`.
Then Lemma 2.2 for a residue `r` and the exponent `w₂ + w₃ − 4D`, and Corollary 2.5,
and finally an instance with `w₂ + w₃ = k * b`.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace VCheck

/-- `Setup` without `hw`, `hw2`, `hw3`, `r2`, `r3` -/
structure SetupW (b w₂ w₃ N₁ M : ℕ) : Prop where
  hM : 1 ≤ M
  hN : N₁ ≤ M + 1
  s2 : b ^ w₂ ≤ b ^ 2 * M ^ 2
  s3 : b ^ w₃ ≤ b ^ 2 * M ^ 3

theorem transfer10W {b w₂ w₃ N₁ M a e c f T j : ℕ} {h : ℕ × ℕ} (hW : InvTwo a e c f)
    (hb : 2 ≤ b) (S : SetupW b w₂ w₃ N₁ M) (hT : 1 ≤ T)
    (hZ : 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    InArc b w₂ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.1 ∧
      InArc b w₃ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.2 := by
  have hM := S.hM
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hM1 : (1 : ℝ) ≤ M := by exact_mod_cast hM
  have hTpos : (0 : ℝ) < T := by exact_mod_cast hT
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  obtain ⟨γ, hγ3, hγ2, hw⟩ := Z10_eq_weyl hb w₂ w₃ N₁ M j h
  have hnorm : 1 / (T : ℝ) * M ≤ ‖weyl 3 γ M‖ := by
    rw [hw, norm_mul, Complex.norm_natCast, mul_comm]
    exact mul_le_mul_of_nonneg_left hZ hMpos.le
  obtain ⟨Q, hQ1, hQle, hd3, hd2⟩ := hW γ M hM (1 / (T : ℝ)) (one_div_pos.2 hTpos)
    (by rw [div_le_one hTpos]; exact_mod_cast hT) hnorm
  rw [one_div, inv_inv] at hQle hd3 hd2
  set E : ℝ := 2 ^ c * (T : ℝ) ^ f with hE
  have hE0 : 0 ≤ E := by positivity
  set x : ℝ := (M : ℝ)⁻¹ with hx
  have hx0 : 0 ≤ x := by positivity
  have hxM : x * M = 1 := inv_mul_cancel₀ hMpos.ne'
  have hQT : Q * b ≤ QT b a e 1 T := by
    have h' : ((Q * b : ℕ) : ℝ) ≤ ((QT b a e 1 T : ℕ) : ℝ) := by
      calc ((Q * b : ℕ) : ℝ) = (Q : ℝ) * b := by push_cast; ring
        _ ≤ 2 ^ a * (T : ℝ) ^ e * b := mul_le_mul_of_nonneg_right hQle hbpos.le
        _ = ((QT b a e 1 T : ℕ) : ℝ) := by unfold QT; push_cast; ring
    exact_mod_cast h'
  have hV : ((VT b (c + 2) f 2 T : ℕ) : ℝ) = 8 * (E * (b : ℝ) ^ 2) := by
    unfold VT; rw [hE]; push_cast; ring
  have hEb : 0 ≤ E * (b : ℝ) ^ 2 := by positivity
  have hN : (N₁ : ℝ) ≤ 2 * M := by
    have : (N₁ : ℝ) ≤ M + 1 := by exact_mod_cast S.hN
    linarith
  have hA3 : InArc b w₃ (Q * b) (VT b (c + 2) f 2 T) h.2 := by
    rw [hγ3] at hd3
    refine arc_of_dist hb hQ1 (E * x ^ 3) hd3 ?_
    rw [le_div_iff₀ (pow_pos hbpos _), hV]
    have hs3 : (b : ℝ) ^ w₃ ≤ (b : ℝ) ^ 2 * (M : ℝ) ^ 3 := by exact_mod_cast S.s3
    calc E * x ^ 3 * (b : ℝ) ^ w₃ ≤ E * x ^ 3 * ((b : ℝ) ^ 2 * (M : ℝ) ^ 3) := by gcongr
      _ = E * (b : ℝ) ^ 2 * (x * M) ^ 3 := by ring
      _ = E * (b : ℝ) ^ 2 := by rw [hxM]; ring
      _ ≤ 8 * (E * (b : ℝ) ^ 2) := by linarith
  have hA2 : InArc b w₂ (Q * b) (VT b (c + 2) f 2 T) h.1 := by
    have hsplit : (Q : ℝ) * ((j : ℝ) / ((b : ℝ) - 1) + (h.1 : ℝ) / (b : ℝ) ^ w₂)
        = Q * γ 2 + -(((3 * N₁ : ℕ) : ℝ) * (Q * γ 3)) := by
      rw [hγ2, hγ3]; push_cast; ring
    have hd : distInt ((Q : ℝ) * ((j : ℝ) / ((b : ℝ) - 1) + (h.1 : ℝ) / (b : ℝ) ^ w₂))
        ≤ 7 * E * x ^ 2 := by
      rw [hsplit]
      have h1 := distInt_add_le (Q * γ 2) (-(((3 * N₁ : ℕ) : ℝ) * (Q * γ 3)))
      rw [distInt_neg] at h1
      have h2 := distInt_nat_mul_le (3 * N₁) (Q * γ 3)
      have h3 : ((3 * N₁ : ℕ) : ℝ) * (E * x ^ 3) ≤ 6 * E * x ^ 2 := by
        calc ((3 * N₁ : ℕ) : ℝ) * (E * x ^ 3) = 3 * (N₁ : ℝ) * (E * x ^ 3) := by push_cast; ring
          _ ≤ 3 * (2 * M) * (E * x ^ 3) := by gcongr
          _ = 6 * E * x ^ 2 * (x * M) := by ring
          _ = 6 * E * x ^ 2 := by rw [hxM, mul_one]
      have h4 : ((3 * N₁ : ℕ) : ℝ) * distInt (Q * γ 3) ≤ ((3 * N₁ : ℕ) : ℝ) * (E * x ^ 3) :=
        mul_le_mul_of_nonneg_left hd3 (by positivity)
      linarith
    refine arc_of_dist hb hQ1 (7 * E * x ^ 2) hd ?_
    rw [le_div_iff₀ (pow_pos hbpos _), hV]
    have hs2 : (b : ℝ) ^ w₂ ≤ (b : ℝ) ^ 2 * (M : ℝ) ^ 2 := by exact_mod_cast S.s2
    calc 7 * E * x ^ 2 * (b : ℝ) ^ w₂ ≤ 7 * E * x ^ 2 * ((b : ℝ) ^ 2 * (M : ℝ) ^ 2) := by gcongr
      _ = 7 * (E * (b : ℝ) ^ 2) * (x * M) ^ 2 := by ring
      _ = 7 * (E * (b : ℝ) ^ 2) := by rw [hxM]; ring
      _ ≤ 8 * (E * (b : ℝ) ^ 2) := by linarith
  exact ⟨inArc_mono hQT hA2, inArc_mono hQT hA3⟩

theorem transfer_top3W {b w₂ w₃ N₁ M T j : ℕ} {h : ℕ × ℕ} (hb : 2 ≤ b)
    (S : SetupW b w₂ w₃ N₁ M) (hT : 1 ≤ T)
    (hZ : 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    InArc b w₃ (QT b 31 10 1 T) (VT b 73 26 2 T) h.2 := by
  have hM := S.hM
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hTpos : (0 : ℝ) < T := by exact_mod_cast hT
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  obtain ⟨γ, hγ3, hγ2, hw⟩ := Z10_eq_weyl hb w₂ w₃ N₁ M j h
  have hnorm : 1 / (T : ℝ) * M ≤ ‖weyl 3 γ M‖ := by
    rw [hw, norm_mul, Complex.norm_natCast, mul_comm]
    exact mul_le_mul_of_nonneg_left hZ hMpos.le
  obtain ⟨Q, hQ1, hQle, hd3⟩ := invTop 3 (by norm_num) γ M hM (1 / (T : ℝ))
    (one_div_pos.2 hTpos) (by rw [div_le_one hTpos]; exact_mod_cast hT) hnorm
  rw [Ladder.expo3.1, Ladder.expo3.2.1] at hQle
  rw [Ladder.expo3.2.2.1, Ladder.expo3.2.2.2] at hd3
  rw [one_div, inv_inv] at hQle hd3
  set x : ℝ := (M : ℝ)⁻¹ with hx
  have hxM : x * M = 1 := inv_mul_cancel₀ hMpos.ne'
  have hQT : Q * b ≤ QT b 31 10 1 T := by
    have h' : ((Q * b : ℕ) : ℝ) ≤ ((QT b 31 10 1 T : ℕ) : ℝ) := by
      calc ((Q * b : ℕ) : ℝ) = (Q : ℝ) * b := by push_cast; ring
        _ ≤ 2 ^ 31 * (T : ℝ) ^ 10 * b := mul_le_mul_of_nonneg_right hQle hbpos.le
        _ = ((QT b 31 10 1 T : ℕ) : ℝ) := by unfold QT; push_cast; ring
    exact_mod_cast h'
  have hV : ((VT b 73 26 2 T : ℕ) : ℝ) = 2 ^ 74 * (T : ℝ) ^ 26 * (b : ℝ) ^ 2 := by
    unfold VT; push_cast; ring
  rw [hγ3] at hd3
  refine inArc_mono hQT (arc_of_dist hb hQ1 (2 ^ 74 * (T : ℝ) ^ 26 * x ^ 3) hd3 ?_)
  rw [le_div_iff₀ (pow_pos hbpos _), hV]
  have hs3 : (b : ℝ) ^ w₃ ≤ (b : ℝ) ^ 2 * (M : ℝ) ^ 3 := by exact_mod_cast S.s3
  have hx0 : 0 ≤ x := by positivity
  calc 2 ^ 74 * (T : ℝ) ^ 26 * x ^ 3 * (b : ℝ) ^ w₃
      ≤ 2 ^ 74 * (T : ℝ) ^ 26 * x ^ 3 * ((b : ℝ) ^ 2 * (M : ℝ) ^ 3) := by gcongr
    _ = 2 ^ 74 * (T : ℝ) ^ 26 * (b : ℝ) ^ 2 * (x * M) ^ 3 := by ring
    _ = 2 ^ 74 * (T : ℝ) ^ 26 * (b : ℝ) ^ 2 := by rw [hxM]; ring

/-- PROOF.md Lemma 2.3, with no hypothesis on `w₂ + w₃` -/
theorem arcsW {b w₂ w₃ N₁ M : ℕ} (hb : 2 ≤ b) (S : SetupW b w₂ w₃ N₁ M) :
    Arcs b w₂ w₃ N₁ M (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2) := by
  have hb0 : 0 < b := by omega
  refine ⟨fun T hT => ?_, fun T hT => ?_, fun T j h hT hZ => ?_⟩
  · exact Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos hb0 _)) (pow_pos hT _)
  · exact Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos hb0 _)) (pow_pos hT _)
  · exact ⟨(transfer10W invTwo hb S hT hZ).1, transfer_top3W hb S hT hZ⟩

/-! ## Lemma 2.2 for a residue `r` and the exponent `w₂ + w₃ − 4D` -/

/-- `n² + n³ ≡ r (mod b − 1)` for `n = N₁ + t` -/
def CongR (b N₁ r t : ℕ) : Prop :=
  ((b - 1 : ℕ) : ℤ) ∣ (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℤ) - (r : ℤ)

instance (b N₁ r : ℕ) : DecidablePred (CongR b N₁ r) := fun _ =>
  inferInstanceAs (Decidable (_ ∣ _))

noncomputable def chiR (b w₂ w₃ N₁ M r : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (CongR b N₁ r),
    pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)

noncomputable def chiMR (b w₂ w₃ D N₁ M r : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (CongR b N₁ r), lmean b f ^ (w₂ + w₃ - 4 * D) *
    (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3))

theorem cong_charR {b : ℕ} (hb : 2 ≤ b) (N₁ r t : ℕ) :
    ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1),
        ee ((j : ℝ) * ((((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) - (r : ℝ)) / ((b : ℝ) - 1))
      = if CongR b N₁ r t then 1 else 0 := by
  have hq : 0 < b - 1 := by omega
  have h := sum_ee_div (b - 1) hq ((((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℤ) - (r : ℤ))
  have hc : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
  have hcC : ((b - 1 : ℕ) : ℂ) = (b : ℂ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
  simp only [Int.cast_sub, Int.cast_natCast, hc] at h
  rw [h]
  have hne : (b : ℂ) - 1 ≠ 0 := by
    rw [← hcC]; exact_mod_cast (by omega : b - 1 ≠ 0)
  by_cases hd : CongR b N₁ r t
  · have hd' := hd
    unfold CongR at hd'
    simp only [hd', hd, ↓reduceIte, hcC]
    exact inv_mul_cancel₀ hne
  · have hd' := hd
    unfold CongR at hd'
    simp only [hd', hd, ↓reduceIte, mul_zero]

theorem ee_combine (A R B C : ℝ) :
    ee (A - R) * (ee B * ee C) = ee (-R) * ee (A + B + C) := by
  rw [← ee_add, ← ee_add, ← ee_add]; congr 1; ring

/-- PROOF.md Lemma 2.2 (residue `r`, exponent `w₂ + w₃ − 4D`; no `hw`) -/
theorem chi_subR {b w₂ w₃ D N₁ M r : ℕ} (hb : 2 ≤ b) (hM : 1 ≤ M)
    (r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂) (r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (f : ℕ → ℂ) :
    chiR b w₂ w₃ N₁ M r f - chiMR b w₂ w₃ D N₁ M r f
      = ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1), ee (-((j : ℝ) * (r : ℝ) / ((b : ℝ) - 1))) *
          ((M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
            DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h) := by
  have hM0 : (M : ℂ) ≠ 0 := by exact_mod_cast (by omega : M ≠ 0)
  have key : ∀ t ∈ range M, pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)
      - lmean b f ^ (w₂ + w₃ - 4 * D) *
          (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3))
      = ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), DeltaL b w₂ w₃ D f h *
          (ee ((h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂)
            * ee ((h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃)) := by
    intro t ht
    have ht' := Finset.mem_range.1 ht
    have hB : lmean b f ^ (w₂ + w₃ - 4 * D) *
          (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3))
        = (lmean b f ^ (w₂ - 2 * D) * pdigE b w₂ D f ((N₁ + t) ^ 2))
          * (lmean b f ^ (w₃ - 2 * D) * pdigE b w₃ D f ((N₁ + t) ^ 3)) := by
      rw [show w₂ + w₃ - 4 * D = (w₂ - 2 * D) + (w₃ - 2 * D) by omega, pow_add]
      ring
    rw [hB, pdig_expansion hb (r2 t ht') f, pdig_expansion hb (r3 t ht') f,
      pdigE_expansion hb h2 (r2 t ht') f, pdigE_expansion hb h3 (r3 t ht') f,
      Finset.sum_mul_sum, Finset.sum_mul_sum, ← Finset.sum_sub_distrib, Finset.sum_product]
    refine Finset.sum_congr rfl fun h₁ _ => ?_
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun h₂ _ => ?_
    simp only [DeltaL]
    ring
  have step : ∀ t ∈ range M, (if CongR b N₁ r t then
      pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)
      - lmean b f ^ (w₂ + w₃ - 4 * D) *
          (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3)) else 0)
      = ∑ j ∈ range (b - 1), ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
          ((b : ℂ) - 1)⁻¹ * (ee (-((j : ℝ) * (r : ℝ) / ((b : ℝ) - 1))) * (DeltaL b w₂ w₃ D f h *
            ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1)
              + (h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂
              + (h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃))) := by
    intro t ht
    generalize hX : pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)
      - lmean b f ^ (w₂ + w₃ - 4 * D) *
          (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3)) = X
    have hk := key t ht
    rw [hX] at hk
    rw [← mul_one X, ← mul_zero X, ← mul_ite, ← cong_charR hb N₁ r t,
      hk, mul_comm, mul_assoc, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun h _ => ?_
    have hsplit : ee ((j : ℝ) * ((((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) - (r : ℝ)) / ((b : ℝ) - 1))
        * (ee ((h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂)
            * ee ((h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃))
        = ee (-((j : ℝ) * (r : ℝ) / ((b : ℝ) - 1)))
          * ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1)
              + (h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂
              + (h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃) := by
      rw [← ee_add, ← ee_add, ← ee_add]; congr 1; ring
    calc ((b : ℂ) - 1)⁻¹ * (ee ((j : ℝ) * ((((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) - (r : ℝ))
            / ((b : ℝ) - 1)) * (DeltaL b w₂ w₃ D f h *
          (ee ((h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂)
            * ee ((h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃))))
        = ((b : ℂ) - 1)⁻¹ * DeltaL b w₂ w₃ D f h *
          (ee ((j : ℝ) * ((((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) - (r : ℝ)) / ((b : ℝ) - 1))
            * (ee ((h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂)
              * ee ((h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃))) := by ring
      _ = _ := by rw [hsplit]; ring
  unfold chiR chiMR
  rw [← Finset.sum_sub_distrib, Finset.sum_filter, Finset.sum_congr rfl step, Finset.sum_comm,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_comm]
  simp only [Finset.mul_sum]
  refine Finset.sum_congr rfl fun h _ => ?_
  unfold Z10
  simp only [Finset.mul_sum]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [mul_left_comm (M : ℂ) (DeltaL b w₂ w₃ D f h), mul_inv_cancel_left₀ hM0]

/-- PROOF.md Corollary 2.5: the comparison for the residue `r`, any `w₂, w₃` -/
theorem chi_compareR {b w₂ w₃ D K₁ K₂ T₀ N₁ M r : ℕ} {Q₂ V₂ Q₃ V₃ : ℕ → ℕ} {G ρ Esmall : ℝ}
    {T : ℕ → ℕ} {f : ℕ → ℂ} {g : ℕ → ℝ}
    (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (hM : 1 ≤ M)
    (r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂) (r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃) :
    ‖chiR b w₂ w₃ N₁ M r f - chiMR b w₂ w₃ D N₁ M r f‖
      ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hq : (0 : ℝ) < (b : ℝ) - 1 := by linarith
  rw [chi_subR hb2 hM r2 r3 H.hw2 H.hw3 f]
  have hterm : ∀ j ∈ range (b - 1), ‖ee (-((j : ℝ) * (r : ℝ) / ((b : ℝ) - 1))) *
      ((M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h)‖
        ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ) := by
    intro j _
    rw [norm_mul, norm_ee, one_mul, norm_mul, Complex.norm_natCast]
    exact mul_le_mul_of_nonneg_left (compareL A L H j) (Nat.cast_nonneg _)
  have hnorm : ‖((b : ℂ) - 1)⁻¹‖ = ((b : ℝ) - 1)⁻¹ := by
    have h1 : ((b : ℂ) - 1) = (((b : ℝ) - 1 : ℝ) : ℂ) := by push_cast; ring
    rw [norm_inv, h1, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hq]
  rw [norm_mul, hnorm]
  have hsum := (norm_sum_le (range (b - 1)) (fun j =>
      ee (-((j : ℝ) * (r : ℝ) / ((b : ℝ) - 1))) * ((M : ℂ) *
      ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h))).trans (Finset.sum_le_sum hterm)
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_sub (by omega)] at hsum
  push_cast at hsum
  calc ((b : ℝ) - 1)⁻¹ * ‖∑ j ∈ range (b - 1), ee (-((j : ℝ) * (r : ℝ) / ((b : ℝ) - 1))) *
        ((M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
          DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h)‖
      ≤ ((b : ℝ) - 1)⁻¹ * (((b : ℝ) - 1) *
          (M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ))) :=
        mul_le_mul_of_nonneg_left hsum (inv_nonneg.2 hq.le)
    _ = M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ) := by
        field_simp

/-- The composite as PROOF.md uses it: total length `w₂ + w₃ = k * b`, the arcs from
`SetupW` (Lemma 2.3), `compareL` (Theorem 2.4), Lemma 2.2 / Corollary 2.5 for residue `r`. -/
theorem fixed_base_comparison {b k w₂ w₃ D K₁ K₂ T₀ N₁ M r : ℕ} {G ρ Esmall : ℝ}
    {T : ℕ → ℕ} {f : ℕ → ℂ} {g : ℕ → ℝ}
    (hlen : w₂ + w₃ = k * b) (S : SetupW b w₂ w₃ N₁ M)
    (r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂) (r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃)
    (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1)
      (VT b 73 26 2) G T Esmall) :
    ‖chiR b w₂ w₃ N₁ M r f - chiMR b w₂ w₃ D N₁ M r f‖
      ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ (QT b 257 84 1) (VT b (707 + 2) 232 2)
        (QT b 31 10 1) (VT b 73 26 2) G ρ) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  exact chi_compareR (arcsW hb2 S) L H S.hM r2 r3

end VCheck

#print axioms VCheck.arcsW
#print axioms VCheck.chi_subR
#print axioms VCheck.chi_compareR
#print axioms VCheck.fixed_base_comparison
