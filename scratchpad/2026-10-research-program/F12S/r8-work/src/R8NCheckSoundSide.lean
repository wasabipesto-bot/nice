import R8Defs
import R8NCheck
import R6Check69SoundB

/-!
# Round 8, track N, leg N5: soundness of the NB checker, part `side` (builder H)

The decoding `decN : RowNc → RowNB` (round 6's `decDirs`, `decH`, `Dq` reused), the field `side` from
`sideOKN`, and the certificates of `Z₀` from `certOKN` (in the form the other pieces use).
-/

namespace F12S.R8.NC

open F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 Real Finset

/-- the frozen `RowNB` an encoded row stands for (`pp` the shared prime-power list) -/
def decN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) : RowNB where
  g := r.g
  d := r.d
  w := (r.wn : ℚ) / r.wd
  h := (r.hn : ℚ) / r.hd
  S := (r.S : ℚ) / Dq
  b₀ := (r.b0 : ℚ) / Dq
  mu := (r.mu : ℚ) / Dq
  dirs := decDirs r.Cpk 0 r.dirs
  θ := (r.th : ℚ) / Dq
  H := decH pp r.H
  ub := [(r.lossUb : ℚ) / Dq, (r.axisUb : ℚ) / Dq, (r.tailUb : ℚ) / Dq]

theorem Z0N_eqN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) : Z0N r = (decN pp r).Z₀ := by
  unfold Z0N RowNB.Z₀ decN MN; simp only [eDv]

theorem qv_pair (a b : ℕ) : qv (a, b) = (a : ℚ) / b := rfl

/-- `side` from the Boolean check, with the positivity facts the other pieces use -/
theorem side_soundN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) (h : sideOKN r = true) :
    (decN pp r).side ∧ 0 < r.wd ∧ 0 < r.hd ∧ 0 < r.hn ∧ r.b0 < r.S ∧ 0 < r.mu ∧ 8192 < Z0N r := by
  unfold sideOKN at h
  simp only [Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq] at h
  obtain ⟨⟨⟨hwd, hhd⟩, hhn, hhw⟩, ⟨h3, h4⟩, ⟨hmu, hbS⟩, hZ, hS2, hb2⟩ := h
  have p1 : (0 : ℕ) < 1 := one_pos
  have pM : (0 : ℕ) < MN := by unfold MN; norm_num
  have pw : 0 < (wqN r).2 := hwd
  have ph : 0 < (hqN r).2 := hhd
  have vw : qv (wqN r) = (decN pp r).w := rfl
  have vh : qv (hqN r) = (decN pp r).h := rfl
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, hwd, hhd, hhn, hbS, hmu, hZ⟩
  · show (0 : ℚ) < (r.hn : ℚ) / r.hd
    have : (0 : ℚ) < r.hn := by exact_mod_cast hhn
    have : (0 : ℚ) < r.hd := by exact_mod_cast hhd
    positivity
  · have := (qle_iff ph pw).1 hhw
    rwa [vh, vw] at this
  · have := (qlt_iff (qadd_pos pw ph) pM).1 h3
    rw [qv_add pw ph, vw, vh] at this
    have e : qv (Nat.mul r.g 1599995, MN) = r.g * (1599995 / 16000000) := by
      unfold qv; simp only [eM, Nat.cast_mul, MN]; push_cast; ring
    rw [e] at this
    show (decN pp r).w + (decN pp r).h < ((decN pp r).g : ℚ) * (1 / 10 - 5 / 16000000)
    have e3 : (1 : ℚ) / 10 - 5 / 16000000 = 1599995 / 16000000 := by norm_num
    rw [e3]; exact this
  · have := (qlt_iff (qadd_pos pw ph) p1).1 h4
    rw [qv_add pw ph, vw, vh] at this
    have e : qv (1, 1) = 1 := by unfold qv; simp
    rwa [e] at this
  · show (0 : ℚ) < (r.mu : ℚ) / Dq
    have : (0 : ℚ) < r.mu := by exact_mod_cast hmu
    exact div_pos this Dq_pos
  · show (r.b0 : ℚ) / Dq < (r.S : ℚ) / Dq
    have : (r.b0 : ℚ) < r.S := by exact_mod_cast hbS
    exact div_lt_div_of_pos_right this Dq_pos
  · show 2 * INB ^ 2 < (decN pp r).Z₀
    rw [← Z0N_eqN]; unfold INB; omega
  · show Real.sqrt ((decN pp r).Z₀ : ℝ) / (16000000 / 20 - 3) ≤ ((((r.S : ℚ) / Dq : ℚ)) : ℝ)
    rw [← Z0N_eqN, cast_qD]
    have Dp : (0 : ℝ) < (D : ℕ) := D_pos
    have key := (Nat.cast_le (α := ℝ)).2 hS2
    simp only [eM, T0N] at key
    push_cast at key
    rw [div_le_div_iff₀ (by norm_num) Dp]
    have hT : (16000000 / 20 - 3 : ℝ) = 799997 := by norm_num
    rw [hT]
    have h0 : (0 : ℝ) ≤ (r.S : ℝ) * 799997 := by positivity
    have hsq : Real.sqrt (Z0N r : ℝ) * (D : ℕ) = Real.sqrt ((Z0N r : ℝ) * ((D : ℕ) * (D : ℕ))) := by
      rw [Real.sqrt_mul (by positivity), Real.sqrt_mul_self Dp.le]
    rw [hsq, Real.sqrt_le_left (by positivity)]
    nlinarith [key]
  · show 1 / (4 * Real.sqrt (16000000 / 20 - 3)) ≤ ((((r.b0 : ℚ) / Dq : ℚ)) : ℝ)
    rw [cast_qD]
    have Dp : (0 : ℝ) < (D : ℕ) := D_pos
    have hT : (16000000 / 20 - 3 : ℝ) = 799997 := by norm_num
    rw [hT]
    apply inv_four_sqrt_le (by norm_num) (by positivity)
    have key := (Nat.cast_le (α := ℝ)).2 hb2
    simp only [eM, T0N] at key
    push_cast at key
    rw [div_pow, show (16 : ℝ) * ((r.b0 : ℝ) ^ 2 / ((D : ℕ) : ℝ) ^ 2) * 799997 =
        (16 * ((r.b0 : ℝ) * r.b0) * 799997) / (((D : ℕ) : ℝ) * (D : ℕ)) by ring,
      le_div_iff₀ (by positivity)]
    linarith

/-- the certificates of `Z₀` -/
structure CertN (r : RowNc) : Prop where
  iZ : (1 : ℝ) / Real.sqrt (Z0N r : ℝ) ≤ (r.iZ : ℝ) / (D : ℕ)
  A1 : ((Z0N r : ℝ)) ^ (-(1 / 4 : ℝ)) ≤ (r.A1 : ℝ) / (D : ℕ)
  V3 : ((64 : ℝ) ^ 3 / (4 * (Z0N r : ℝ) ^ 2)) ^ (1 / 6 : ℝ) ≤ (r.V3 : ℝ) / (D : ℕ)
  lZ : Real.logb 2 (Z0N r : ℝ) ≤ (r.lZ : ℝ) / 256

theorem cert_soundN (r : RowNc) (hZ : 0 < Z0N r) (h : certOKN r (Z0N r) = true) : CertN r := by
  unfold certOKN at h
  simp only [Bool.and_eq_true, Nat.ble_eq] at h
  obtain ⟨⟨hi, ha⟩, hv, hl⟩ := h
  have Dp : (0 : ℝ) < (D : ℕ) := D_pos
  have hZp : (0 : ℝ) < (Z0N r : ℝ) := by exact_mod_cast hZ
  refine ⟨?_, ?_, ?_, ?_⟩
  · apply inv_sqrt_le hZp Dp (by positivity)
    have k := (Nat.cast_le (α := ℝ)).2 hi
    simp only [eM] at k; push_cast at k; linarith
  · apply rpow_neg_quarter_le hZp Dp (by positivity)
    have k := (Nat.cast_le (α := ℝ)).2 ha
    simp only [eM, eP] at k; push_cast at k; linarith
  · apply rpow_sixth_le (by positivity) (by positivity)
    have k := (Nat.cast_le (α := ℝ)).2 hv
    simp only [eM, eP] at k; push_cast at k
    rw [div_pow, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [k]
  · have := logUpOK_sound 256 (Z0N r) 1 r.lZ (by norm_num) hZ one_pos hl
    simpa using this

end F12S.R8.NC
