import R7Check69M9
import R7Defs
import R6Check69SoundD

/-!
# Round 7, leg 4: soundness of the row checker at `Mc`, part A (builder F)

Ports of builder D's `R6Check69SoundA` (N1, N2, certificates of `Z₀`: `n12_sound` → `n12M_sound`) and
`R6Check69SoundB` (N7: `elimOne_sound`, `n7_sound` → `elimOneM_sound`, `n7M_sound`) to the cost bound `Mc ≥ 16·10⁶`
(`SideOK` stays at `16·10⁶`, D's `side_sound` is used unchanged), and the assembly of N6 (`Row.lines`, which does not
depend on `M`) from D's `lineOK_sound`. Targets: the `M` predicates of `R7Defs` on D's `decode`.
-/

set_option linter.unusedVariables false

namespace F12S.R7.C9

open F12S.R6 F12S.R6.Enc F12S.R6.C69 Real Finset

theorem Z0M_eq (Mc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (r : Row69) : Z0M Mc r = Row.Z₀M Mc (decode pp r) := by
  unfold Z0M Row.Z₀M decode; simp only [eDv, eHiN_eq]

/-- the facts `n12OKM Mc` gives (D's `N12` at `Mc`) -/
structure N12M (Mc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (r : Row69) : Prop where
  side : Row.sideM Mc (decode pp r)
  consts : Row.constsM Mc (decode pp r)
  pos : 0 < r.wd ∧ 0 < r.hd ∧ 0 < r.pd ∧ 0 < r.cd ∧ 0 < r.fd ∧ 0 < r.Q ∧ 0 < r.hn ∧ 0 < r.cn ∧ 0 < r.d ∧ 0 < r.t
  b0S : r.b0 < r.S
  Z0big : 2048 < Z0M Mc r
  iZ : (1 : ℝ) / Real.sqrt (Z0M Mc r : ℝ) ≤ (r.iZ : ℝ) / (D : ℕ)
  A1 : ((Z0M Mc r : ℝ)) ^ (-(1 / 4 : ℝ)) ≤ (r.A1 : ℝ) / (D : ℕ)
  V3 : ((32 : ℝ) ^ 3 / (4 * (Z0M Mc r : ℝ) ^ 2)) ^ (1 / 6 : ℝ) ≤ (r.V3 : ℝ) / (D : ℕ)
  lZ : Real.logb 2 (Z0M Mc r : ℝ) ≤ (r.lZ : ℝ) / 256

theorem n12M_sound (Mc : ℕ) (hMc : 16000000 ≤ Mc) (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (h : n12OKM Mc r = true) :
    N12M Mc pp r := by
  unfold n12OKM at h
  simp only [Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq, forceN_eq] at h
  obtain ⟨⟨hs, hmu, hbS⟩, ⟨hZ, hc⟩, hS2, hb2⟩ := h
  obtain ⟨hSide, hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := side_sound r hs
  unfold certOK at hc
  simp only [Bool.and_eq_true, Nat.ble_eq] at hc
  obtain ⟨⟨hi, ha⟩, hv, hl⟩ := hc
  have Dp : (0 : ℝ) < (D : ℕ) := D_pos
  have hZr : (2048 : ℝ) < (Z0M Mc r : ℝ) := by exact_mod_cast hZ
  have hZp : (0 : ℝ) < (Z0M Mc r : ℝ) := by linarith
  -- f Mc − 1 as a real number (`2 < f·16·10⁶` from `SideOK`, and `16·10⁶ ≤ Mc`)
  have hfd' : (0 : ℝ) < r.fd := by exact_mod_cast hfd
  have hf2 : (2 : ℚ) < (r.fn : ℚ) / r.fd * 16000000 := hSide.1
  have h2q : (2 : ℚ) * r.fd < (r.fn : ℚ) * 16000000 := by
    rw [div_mul_eq_mul_div, lt_div_iff₀ (by exact_mod_cast hfd)] at hf2; linarith
  have h2n : 2 * r.fd < r.fn * 16000000 := by exact_mod_cast h2q
  have h2M : 2 * r.fd < r.fn * Mc := by
    have := Nat.mul_le_mul_left r.fn hMc; omega
  have hle : r.fd ≤ r.fn * Mc := by omega
  have hTe : (((r.fn : ℚ) / r.fd : ℚ) : ℝ) * (Mc : ℝ) - 1 = ((r.fn : ℝ) * Mc - r.fd) / r.fd := by
    push_cast; field_simp
  have hTp : (0 : ℝ) < ((r.fn : ℝ) * Mc - r.fd) / r.fd := by
    have h2 : (2 : ℝ) * r.fd < (r.fn : ℝ) * Mc := by exact_mod_cast h2M
    apply div_pos _ hfd'; linarith
  have hsub : (((r.fn * Mc - r.fd : ℕ)) : ℝ) = (r.fn : ℝ) * Mc - r.fd := by
    rw [Nat.cast_sub hle]; push_cast; ring
  refine ⟨⟨hSide, ?_, ?_, ?_⟩, ⟨?_, ?_⟩, ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩, hbS, hZ, ?_, ?_, ?_, ?_⟩
  · show (0 : ℚ) < (r.mu : ℚ) / Dq
    have : (0 : ℚ) < r.mu := by exact_mod_cast hmu
    exact div_pos this Dq_pos
  · show (r.b0 : ℚ) / Dq < (r.S : ℚ) / Dq
    have : (r.b0 : ℚ) < r.S := by exact_mod_cast hbS
    exact div_lt_div_of_pos_right this Dq_pos
  · show 2 * I₀ ^ 2 < Row.Z₀M Mc (decode pp r)
    rw [← Z0M_eq]; unfold I₀; omega
  -- N2, first: √(Mc/e₋)/(f Mc − 1) ≤ S
  · show Real.sqrt ((Mc : ℝ) / (eLo r.d r.Q r.t : ℝ)) / (((((r.fn : ℚ) / r.fd : ℚ)) : ℝ) * (Mc : ℝ) - 1) ≤
      ((((r.S : ℚ) / Dq : ℚ)) : ℝ)
    rw [hTe, cast_qD]
    have heLo : (0 : ℝ) < (eLo r.d r.Q r.t : ℝ) := by
      have : 0 < eLo r.d r.Q r.t := Nat.lcm_pos hd0 (Nat.gcd_pos_of_pos_left _ hQ)
      exact_mod_cast this
    apply sqrt_div_le' heLo hTp (by positivity) (by positivity)
    have key := (Nat.cast_le (α := ℝ)).2 hS2
    simp only [eM, eS, eLoN_eq] at key
    push_cast [Nat.cast_sub hle] at key
    have e : (eLo r.d r.Q r.t : ℝ) * ((r.S : ℝ) / (D : ℕ) * (((r.fn : ℝ) * Mc - r.fd) / r.fd)) ^ 2 =
        ((eLo r.d r.Q r.t : ℝ) * ((r.S : ℝ) * ((r.fn : ℝ) * Mc - r.fd) * ((r.S : ℝ) * ((r.fn : ℝ) * Mc - r.fd)))) /
          ((((D : ℕ) : ℝ) * r.fd) * (((D : ℕ) : ℝ) * r.fd)) := by
      field_simp
    rw [e, le_div_iff₀ (by positivity)]
    linarith
  -- N2, second: 1/(4√(f Mc − 1)) ≤ b₀
  · show 1 / (4 * Real.sqrt ((((r.fn : ℚ) / r.fd : ℚ) : ℝ) * (Mc : ℝ) - 1)) ≤ ((((r.b0 : ℚ) / Dq : ℚ)) : ℝ)
    rw [hTe, cast_qD]
    apply inv_four_sqrt_le hTp (by positivity)
    have key := (Nat.cast_le (α := ℝ)).2 hb2
    simp only [eM, eS] at key
    push_cast [Nat.cast_sub hle] at key
    have e : 16 * ((r.b0 : ℝ) / (D : ℕ)) ^ 2 * (((r.fn : ℝ) * Mc - r.fd) / r.fd) =
        (16 * ((r.b0 : ℝ) * r.b0) * ((r.fn : ℝ) * Mc - r.fd)) / ((((D : ℕ) : ℝ) * (D : ℕ)) * r.fd) := by
      field_simp
    rw [e, le_div_iff₀ (by positivity)]
    linarith
  -- the certificates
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
  · have := logUpOK_sound 256 (Z0M Mc r) 1 r.lZ (by norm_num) (by omega) one_pos hl
    simpa using this

/-! ## N7 at `Mc` -/

theorem n7AuxM_sound (Mc : ℕ) (r : Row69) (ep : ℕ) (l : List Dir69) (h : n7AuxM Mc r ep l = true) :
    ∀ (j : ℕ) (e : Dir69), l[j]? = some e → elimOneM Mc r ep e.L (Int.ofNat e.N) e.cap = true ∧
      elimOneM Mc r ep e.L (Int.negSucc (Nat.sub e.N 1)) e.cap = true := by
  induction l with
  | nil => simp
  | cons a l ih =>
    intro j e hj
    simp only [n7AuxM, Bool.and_eq_true] at h
    cases j with
    | zero => simp at hj; subst hj; exact h.1
    | succ j => exact ih h.2 j e (by simpa using hj)

theorem elimOneM_sound (Mc : ℕ) (r : Row69) (L : ℕ) (n : ℤ) (cap : ℕ)
    (h : elimOneM Mc r (eHiN r.g r.d r.Q r.t) L n cap = true) :
    (L, n) ∈ r.surv ∨
    ((L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2 ≠ 0 ∧
      eHi r.g r.d r.Q r.t * cap * ((L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2).natAbs
        < Mc) := by
  unfold elimOneM at h
  simp only [Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq] at h
  rcases h with h | ⟨h1, h2⟩
  · exact Or.inl (memSurv_sound _ _ _ h)
  · right
    have e : Int.add (Int.mul (Int.ofNat (Nat.mul (Nat.pow L 3) (Nat.mul r.t r.t))) 1)
        (Int.mul (Int.mul (Int.ofNat r.g) (Int.mul n (Int.mul n n))) (Int.ofNat (Nat.mul r.Q r.Q))) =
        (L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2 := by
      simp only [Int.add_def, Int.mul_def, eM, eP, Int.ofNat_eq_coe]; push_cast; ring
    rw [e] at h1 h2
    refine ⟨fun h0 => ?_, ?_⟩
    · have h0' : ((L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2).natAbs = 0 := by rw [h0]; rfl
      rw [h0'] at h1; simp at h1
    rw [← eHiN_eq]; simp only [eM] at h2; exact h2

theorem n7M_sound (Mc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hd : dirsEq r.dirs (primAll 32) = true)
    (h : n7OKM Mc r = true) : Row.elimM Mc (decode pp r) r.surv := by
  unfold n7OKM at h
  rw [forceN_eq] at h
  have hl := n7AuxM_sound Mc r _ r.dirs h
  intro D hD
  obtain ⟨j, e, hj, hL, hN, hL1, -, hN1, -, -, -, -, hcap⟩ := find_dec pp r hd D hD
  obtain ⟨h1, h2⟩ := hl j e hj
  have hc : Row.cap (decode pp r) D = e.cap := hcap
  show D ∈ r.surv ∨ _
  rw [hc]
  obtain ⟨L, n⟩ := D
  simp only at hL hN
  subst hL
  rcases Int.natAbs_eq n with hn | hn
  · have := elimOneM_sound Mc r e.L n e.cap (by rw [hn, ← hN]; exact h1)
    simpa [decode] using this
  · have := elimOneM_sound Mc r e.L n e.cap (by
      rw [hn, ← hN]
      have : Int.negSucc (Nat.sub e.N 1) = -((e.N : ℕ) : ℤ) := by
        simp only [eS]; rw [Int.negSucc_eq]; push_cast; rw [Nat.cast_sub (by omega)]; push_cast; ring
      rw [this] at h2; exact h2)
    simpa [decode] using this

end F12S.R7.C9
