import DigitSumCore.Generic
import DigitSumExact.Lambda

/-!
# The parameters of Theorem T and the `CoreHyp` instance (BLUEPRINT-T §2.1, §2.2; stage S1,
milestone T1)

`G = ln b + 4` (a real number), levels `T_j = (b^m·2^j)^k`, `E_small = 2^(k+1)·b·G^c₀/b^m` with
`c₀ = 2a′ + κ₀ + 3`. The sub-lemmas `low_term`, `low_br1`, `low_br2`, `low_br3` of §3.3 are left to
the leg (informal in the blueprint).
-/

open Finset WeylTop Polynomial

namespace DigitSum

/-- the parameters of Theorem T (stages 1 and 2) -/
structure LowParams where
  (k₂ m K₁ K₂ Y D W : ℕ)

noncomputable def lowParams (e f k b a' κ₀ A : ℕ) : LowParams :=
  let k₂ := (k + 1) / Nat.log 2 b + 1
  let m := a' + κ₀ + 2 * A + 3 + k₂
  let K₁ := e * k * m + a' + 1
  let K₂ := f * k * m + κ₀ + 1
  let Y := (k - 1) * m + a' + κ₀ + 2 * A + 4
  let D := ⌈lam b * K₁⌉₊ + 2 * K₁ + K₂ + A + Y + 2
  { k₂ := k₂, m := m, K₁ := K₁, K₂ := K₂, Y := Y, D := D,
    W := 2 * D + 17 * (K₁ + 2) * Y * (Nat.log 2 b + 1) }

/-- the levels `T_j = (b^m·2^j)^k` -/
def lowT (b k m j : ℕ) : ℕ := (b ^ m * 2 ^ j) ^ k

/-! ## Consequences of `(K_k)` (§2.2) -/

/-- `1 ≤ G` for every natural `b` -/
theorem G_one_le (b : ℕ) : (1 : ℝ) ≤ Real.log b + 4 := by
  have := Real.log_natCast_nonneg b; linarith

/-- `4 ≤ G` for every natural `b` -/
theorem G_four_le (b : ℕ) : (4 : ℝ) ≤ Real.log b + 4 := by
  have := Real.log_natCast_nonneg b; linarith

/-- `G^g ≤ b` from `(K_k)`. -/
theorem G_le {k g b : ℕ} (hk : 2 ≤ k)
    (hK : (Real.log b + 4) ^ (k * g) ≤ (b : ℝ) ^ (k - 1)) :
    (Real.log b + 4) ^ g ≤ (b : ℝ) := by
  have hG0 : (0 : ℝ) ≤ Real.log b + 4 := by linarith [G_one_le b]
  have hb1 : (1 : ℝ) ≤ b := by
    rcases Nat.eq_zero_or_pos b with h | h
    · exfalso
      have hpos : (0 : ℝ) < (Real.log b + 4) ^ (k * g) := pow_pos (by linarith [G_one_le b]) _
      have hz : (b : ℝ) ^ (k - 1) = 0 := by rw [h, Nat.cast_zero, zero_pow (by omega)]
      linarith
    · exact_mod_cast h
  have h1 : ((Real.log b + 4) ^ g) ^ k ≤ (b : ℝ) ^ k := by
    rw [← pow_mul, mul_comm]
    exact hK.trans (pow_le_pow_right₀ hb1 (by omega))
  exact (pow_le_pow_iff_left₀ (pow_nonneg hG0 _) (Nat.cast_nonneg _) (by omega)).mp h1

/-- `b > 1024` from `(K_k)` with `g ≥ 5`. -/
theorem b_ge {k g b : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ g)
    (hK : (Real.log b + 4) ^ (k * g) ≤ (b : ℝ) ^ (k - 1)) : 1024 < b := by
  have h1 : (1024 : ℝ) ^ (k - 1) < 4 ^ (k * g) := by
    calc (1024 : ℝ) ^ (k - 1) < 1024 ^ k := pow_lt_pow_right₀ (by norm_num) (by omega)
      _ = 4 ^ (5 * k) := by rw [pow_mul]; norm_num
      _ ≤ 4 ^ (k * g) := pow_le_pow_right₀ (by norm_num) (by nlinarith)
  have h2 : (4 : ℝ) ^ (k * g) ≤ (Real.log b + 4) ^ (k * g) :=
    pow_le_pow_left₀ (by norm_num) (G_four_le b) _
  have h3 : (1024 : ℝ) < b :=
    lt_of_pow_lt_pow_left₀ (k - 1) (Nat.cast_nonneg _) (h1.trans_le (h2.trans hK))
  exact_mod_cast h3

/-- `G^c₀ ≤ b^(a′+κ₀+1)` from `G^g ≤ b`, `g ≥ 3`. -/
theorem G_c0_le {g b a' κ₀ : ℕ} (hg : 3 ≤ g) (hG : (Real.log b + 4) ^ g ≤ (b : ℝ)) :
    (Real.log b + 4) ^ (2 * a' + κ₀ + 3) ≤ (b : ℝ) ^ (a' + κ₀ + 1) := by
  have hG1 := G_one_le b
  calc (Real.log b + 4) ^ (2 * a' + κ₀ + 3) ≤ (Real.log b + 4) ^ (g * (a' + κ₀ + 1)) :=
        pow_le_pow_right₀ hG1 (by nlinarith)
    _ = ((Real.log b + 4) ^ g) ^ (a' + κ₀ + 1) := pow_mul _ _ _
    _ ≤ (b : ℝ) ^ (a' + κ₀ + 1) := pow_le_pow_left₀ (pow_nonneg (by linarith) _) hG _

/-- `2^(k+1) ≤ b^k₂`. -/
theorem two_pow_le {k b : ℕ} (hb : 2 ≤ b) : 2 ^ (k + 1) ≤ b ^ ((k + 1) / Nat.log 2 b + 1) := by
  have hL : 0 < Nat.log 2 b := Nat.log_pos (by norm_num) hb
  calc 2 ^ (k + 1) ≤ 2 ^ (Nat.log 2 b * ((k + 1) / Nat.log 2 b + 1)) :=
        Nat.pow_le_pow_right two_pos (Nat.lt_mul_div_succ (k + 1) hL).le
    _ = (2 ^ Nat.log 2 b) ^ ((k + 1) / Nat.log 2 b + 1) := pow_mul _ _ _
    _ ≤ b ^ ((k + 1) / Nat.log 2 b + 1) := Nat.pow_le_pow_left (Nat.pow_log_le_self 2 (by omega)) _

/-- `b^n < T^g` with `n = p_T + s_T − c₀` (in ℕ; the inequality inside the proof of
`DigitSum.G_pow_le`). -/
theorem bn_lt {b a e c f a' κ₀ T : ℕ} (hb : 2 ≤ b) (hab : 2 ^ (2 * a + c + 4) ≤ b) (hT : 1 ≤ T)
    (hn : 0 < pT b a e a' T + sT b c f κ₀ T - (2 * a' + κ₀ + 3)) :
    b ^ (pT b a e a' T + sT b c f κ₀ T - (2 * a' + κ₀ + 3)) < T ^ (2 * e + f) := by
  set p := pT b a e a' T with hpdef
  set s := sT b c f κ₀ T with hsdef
  set n := p + s - (2 * a' + κ₀ + 3) with hndef
  have hQ : 1 ≤ QT b a e a' T :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)) (pow_pos hT _)
  have hV : 1 ≤ VT b c f κ₀ T :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)) (pow_pos hT _)
  have hp' : b ^ (p - 1) < 2 * QT b a e a' T ^ 2 := by
    have h2 : 1 < 2 * QT b a e a' T ^ 2 := by
      have := Nat.one_le_pow 2 _ hQ; omega
    have := Nat.pow_pred_clog_lt_self b h2
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hs' : b ^ (s - 1) < 2 * VT b c f κ₀ T + 1 := by
    have := Nat.pow_pred_clog_lt_self b (by omega : 1 < 2 * VT b c f κ₀ T + 1)
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hmul : b ^ (p - 1) * b ^ (s - 1)
      < (2 * QT b a e a' T ^ 2) * (2 * VT b c f κ₀ T + 1) := Nat.mul_lt_mul'' hp' hs'
  have h8 : (2 * QT b a e a' T ^ 2) * (2 * VT b c f κ₀ T + 1)
      ≤ 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T ^ (2 * e + f) := by
    have := Nat.mul_le_mul_left (2 * QT b a e a' T ^ 2)
      (show 2 * VT b c f κ₀ T + 1 ≤ 4 * VT b c f κ₀ T by omega)
    refine this.trans (le_of_eq ?_)
    unfold QT VT; ring
  have h9 : 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T ^ (2 * e + f)
      ≤ b ^ (2 * a' + κ₀ + 1) * T ^ (2 * e + f) := by
    calc 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T ^ (2 * e + f)
        ≤ b * b ^ (2 * a' + κ₀) * T ^ (2 * e + f) := by gcongr
      _ = _ := by ring
  have hexp : b ^ (n + (2 * a' + κ₀ + 1)) ≤ b ^ (p - 1) * b ^ (s - 1) := by
    rw [← pow_add]; exact Nat.pow_le_pow_right (by omega) (by omega)
  have h := lt_of_le_of_lt hexp (lt_of_lt_of_le hmul (h8.trans h9))
  have h' : b ^ (2 * a' + κ₀ + 1) * b ^ n < b ^ (2 * a' + κ₀ + 1) * T ^ (2 * e + f) := by
    rw [← pow_add, Nat.add_comm (2 * a' + κ₀ + 1) n]; exact h
  exact Nat.lt_of_mul_lt_mul_left h'

/-- `G^(p_T+s_T) ≤ G^c₀·X^(k−1)` for `T = X^k` (§1.2). -/
theorem G_pow_low {b a e c f a' κ₀ k X : ℕ} (hb : 2 ≤ b) (hk : 2 ≤ k)
    (hab : 2 ^ (2 * a + c + 4) ≤ b)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1)) (hX : 1 ≤ X) :
    (Real.log b + 4) ^ (pT b a e a' (X ^ k) + sT b c f κ₀ (X ^ k))
      ≤ (Real.log b + 4) ^ (2 * a' + κ₀ + 3) * (X : ℝ) ^ (k - 1) := by
  set G := Real.log b + 4 with hGdef
  have hG1 : 1 ≤ G := G_one_le b
  set n := pT b a e a' (X ^ k) + sT b c f κ₀ (X ^ k) - (2 * a' + κ₀ + 3) with hndef
  have hsplit : G ^ (pT b a e a' (X ^ k) + sT b c f κ₀ (X ^ k)) ≤ G ^ (2 * a' + κ₀ + 3) * G ^ n := by
    rw [← pow_add]; exact pow_le_pow_right₀ hG1 (by omega)
  have hXR : (1 : ℝ) ≤ X := by exact_mod_cast hX
  have hGn : G ^ n ≤ (X : ℝ) ^ (k - 1) := by
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · rw [h0, pow_zero]; exact one_le_pow₀ hXR
    have hbn := bn_lt (κ₀ := κ₀) (a' := a') (e := e) (f := f) hb hab (Nat.one_le_pow _ _ hX) hpos
    rw [← hndef] at hbn
    have hbnR : (b : ℝ) ^ n < ((X : ℝ) ^ k) ^ (2 * e + f) := by exact_mod_cast hbn
    have hlt : (G ^ n) ^ (k * (2 * e + f)) < ((X : ℝ) ^ (k - 1)) ^ (k * (2 * e + f)) := by
      calc (G ^ n) ^ (k * (2 * e + f)) = (G ^ (k * (2 * e + f))) ^ n := by
            rw [← pow_mul, ← pow_mul, mul_comm]
        _ ≤ ((b : ℝ) ^ (k - 1)) ^ n := pow_le_pow_left₀ (pow_nonneg (by linarith) _) hK n
        _ = ((b : ℝ) ^ n) ^ (k - 1) := by rw [← pow_mul, ← pow_mul, mul_comm]
        _ < (((X : ℝ) ^ k) ^ (2 * e + f)) ^ (k - 1) :=
            pow_lt_pow_left₀ hbnR (by positivity) (by omega)
        _ = ((X : ℝ) ^ (k - 1)) ^ (k * (2 * e + f)) := by
            simp only [← pow_mul]; congr 1; ring
    exact (lt_of_pow_lt_pow_left₀ _ (by positivity) hlt).le
  exact hsplit.trans (mul_le_mul_of_nonneg_left hGn (pow_nonneg (by linarith) _))

/-- `Σ_{j<J} 2^(−j) ≤ 2`. -/
theorem geom (J : ℕ) : ∑ j ∈ range J, (1 / 2 : ℝ) ^ j ≤ 2 := sum_geometric_two_le J

/-- one shell of `hsmall` (§1.2): `≤ 2^k·b·G^c₀/b^m · 2^(−j)` -/
theorem low_term {b a e c f a' κ₀ k m : ℕ} (hb : 2 ≤ b) (hk : 2 ≤ k)
    (hab : 2 ^ (2 * a + c + 4) ≤ b)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1)) (j : ℕ) :
    2 * (b : ℝ) * (Real.log b + 4) ^ (pT b a e a' (lowT b k m (j + 1))
        + sT b c f κ₀ (lowT b k m (j + 1))) / (lowT b k m j : ℝ)
      ≤ 2 ^ k * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3) / (b : ℝ) ^ m
          * (1 / 2 : ℝ) ^ j := by
  have hX : 1 ≤ b ^ m * 2 ^ (j + 1) := Nat.mul_pos (pow_pos (by omega) _) (by positivity)
  have h := G_pow_low (κ₀ := κ₀) (a' := a') hb hk hab hK hX
  have hT1 : lowT b k m (j + 1) = (b ^ m * 2 ^ (j + 1)) ^ k := rfl
  rw [hT1]
  set G := Real.log b + 4 with hGdef
  have hG0 : 0 ≤ G := by linarith [G_one_le b]
  obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  have hk' : k' + 1 - 1 = k' := by omega
  rw [hk'] at h
  set Gc := G ^ (2 * a' + κ₀ + 3)
  have hTj : (lowT b (k' + 1) m j : ℝ) = ((b : ℝ) ^ m * 2 ^ j) ^ (k' + 1) := by
    unfold lowT; push_cast; ring
  have hXc : ((b ^ m * 2 ^ (j + 1) : ℕ) : ℝ) = ((b : ℝ) ^ m * 2 ^ j) * 2 := by
    push_cast; ring
  rw [hXc] at h
  rw [hTj]
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hY : (0 : ℝ) < (b : ℝ) ^ m * 2 ^ j := by positivity
  set Y := (b : ℝ) ^ m * 2 ^ j with hYdef
  calc 2 * (b : ℝ) * G ^ (pT b a e a' ((b ^ m * 2 ^ (j + 1)) ^ (k' + 1))
          + sT b c f κ₀ ((b ^ m * 2 ^ (j + 1)) ^ (k' + 1))) / Y ^ (k' + 1)
      ≤ 2 * (b : ℝ) * (Gc * (Y * 2) ^ k') / Y ^ (k' + 1) := by gcongr
    _ = 2 ^ (k' + 1) * (b : ℝ) * Gc / Y := by
        rw [mul_pow, pow_succ]; field_simp; ring
    _ = 2 ^ (k' + 1) * (b : ℝ) * Gc / (b : ℝ) ^ m * (1 / 2 : ℝ) ^ j := by
        rw [hYdef, one_div_pow]; field_simp

/-! ## The level `T₀ = b^(km)` (fields `hQ`, `hV`, `hp`, `hs`) -/

theorem low_hQ {b a e a' k m : ℕ} (ha : 2 ^ a ≤ b) :
    QT b a e a' (b ^ (k * m)) ≤ b ^ (e * k * m + a' + 1) := by
  unfold QT
  rw [← pow_mul]
  calc 2 ^ a * b ^ a' * b ^ (k * m * e) ≤ b * b ^ a' * b ^ (k * m * e) := by gcongr
    _ = b ^ (e * k * m + a' + 1) := by ring

theorem low_hV4 {b c f κ₀ k m : ℕ} (hc : 2 ^ (c + 3) ≤ b) :
    4 * VT b c f κ₀ (b ^ (k * m)) ≤ b ^ (f * k * m + κ₀ + 1) := by
  unfold VT
  rw [← pow_mul]
  calc 4 * (2 ^ (c + 1) * b ^ κ₀ * b ^ (k * m * f))
      = 2 ^ (c + 3) * b ^ κ₀ * b ^ (k * m * f) := by ring
    _ ≤ b * b ^ κ₀ * b ^ (k * m * f) := by gcongr
    _ = b ^ (f * k * m + κ₀ + 1) := by ring

/-- `p₀ ≤ 2K₁ − 1` -/
theorem low_hp {b a e a' k m : ℕ} (hb : 2 ≤ b) (ha : 2 ^ (2 * a + 1) ≤ b) :
    pT b a e a' (b ^ (k * m)) + 1 ≤ 2 * (e * k * m + a' + 1) := by
  have h : pT b a e a' (b ^ (k * m)) ≤ 2 * (e * k * m + a') + 1 := by
    unfold pT
    rw [Nat.clog_le_iff_le_pow (by omega)]
    unfold QT
    rw [← pow_mul]
    calc 2 * (2 ^ a * b ^ a' * b ^ (k * m * e)) ^ 2
        = 2 ^ (2 * a + 1) * b ^ (2 * (e * k * m + a')) := by ring
      _ ≤ b * b ^ (2 * (e * k * m + a')) := by gcongr
      _ = b ^ (2 * (e * k * m + a') + 1) := by ring
  omega

/-- `s₀ ≤ K₂` -/
theorem low_hs {b c f κ₀ k m : ℕ} (hb : 2 ≤ b) (hc : 2 ^ (c + 3) ≤ b) :
    sT b c f κ₀ (b ^ (k * m)) ≤ f * k * m + κ₀ + 1 := by
  unfold sT
  rw [Nat.clog_le_iff_le_pow (by omega)]
  have h := low_hV4 (f := f) (κ₀ := κ₀) (k := k) (m := m) hc
  have hV : 0 < VT b c f κ₀ (b ^ (k * m)) := by
    unfold VT
    exact Nat.mul_pos (Nat.mul_pos (by positivity) (pow_pos (by omega) _))
      (pow_pos (pow_pos (by omega) _) _)
  omega

theorem lowT_mono (b k m : ℕ) (hb : 1 ≤ b) (hk : 1 ≤ k) : StrictMono (lowT b k m) := by
  refine strictMono_nat_of_lt_succ fun j => ?_
  unfold lowT
  have h0 : 0 < b ^ m * 2 ^ j := Nat.mul_pos (pow_pos (by omega) _) (by positivity)
  have : b ^ m * 2 ^ j < b ^ m * 2 ^ (j + 1) := by rw [pow_succ, ← mul_assoc]; omega
  exact Nat.pow_lt_pow_left this (by omega)

theorem lowT_zero (b k m : ℕ) : lowT b k m 0 = b ^ (k * m) := by
  unfold lowT; rw [pow_zero, mul_one, ← pow_mul, mul_comm]

/-! ## The instance and the error -/

theorem low_coreHyp {a e c f k b a' κ₀ A w : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ 2 * e + f)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * a + c + 4) ≤ b) (hA : 1 ≤ A) (hw : (lowParams e f k b a' κ₀ A).W ≤ w) :
    CoreHyp b w (lowParams e f k b a' κ₀ A).D a e c f a' κ₀ (lowParams e f k b a' κ₀ A).K₁
      (lowParams e f k b a' κ₀ A).K₂ ⌈lam b * (lowParams e f k b a' κ₀ A).K₁⌉₊
      (b ^ (k * (lowParams e f k b a' κ₀ A).m)) (Real.log b + 4)
      (lowT b k (lowParams e f k b a' κ₀ A).m)
      (2 ^ (k + 1) * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3)
        / (b : ℝ) ^ (lowParams e f k b a' κ₀ A).m) := by
  set P := lowParams e f k b a' κ₀ A with hP
  have hK1 : P.K₁ = e * k * P.m + a' + 1 := rfl
  have hK2 : P.K₂ = f * k * P.m + κ₀ + 1 := rfl
  have hD : P.D = ⌈lam b * P.K₁⌉₊ + 2 * P.K₁ + P.K₂ + A + P.Y + 2 := rfl
  have hW : P.W = 2 * P.D + 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) := rfl
  have hb1024 := b_ge hk hg hK
  have hb2' : 2 ≤ b := by omega
  have ha : 2 ^ a ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  have ha1 : 2 ^ (2 * a + 1) ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  have hc3 : 2 ^ (c + 3) ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  have hp := low_hp (e := e) (a' := a') (k := k) (m := P.m) hb2' ha1
  have hs := low_hs (f := f) (κ₀ := κ₀) (k := k) (m := P.m) hb2' hc3
  have hV4 := low_hV4 (f := f) (κ₀ := κ₀) (k := k) (m := P.m) hc3
  rw [← hK1] at hp
  rw [← hK2] at hs hV4
  refine ⟨by omega, by omega, le_rfl, Nat.one_le_pow _ _ (by omega), ?_, by omega, by omega,
    stabIndex_lam hb2' _, by omega, by omega, by omega, lowT_mono b k P.m (by omega) (by omega),
    lowT_zero b k P.m, ?_⟩
  · rw [hK1]; exact low_hQ ha
  · intro J
    set Ec := 2 ^ k * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3) / (b : ℝ) ^ P.m with hEc
    have hEc0 : 0 ≤ Ec := by
      rw [hEc]; have := G_one_le b; positivity
    calc _ ≤ ∑ j ∈ range J, Ec * (1 / 2 : ℝ) ^ j :=
          Finset.sum_le_sum fun j _ => low_term hb2' hk hb2 hK j
      _ = Ec * ∑ j ∈ range J, (1 / 2 : ℝ) ^ j := by rw [Finset.mul_sum]
      _ ≤ Ec * 2 := by gcongr; exact geom J
      _ = _ := by rw [hEc]; ring

set_option maxHeartbeats 400000 in
theorem low_Eadd {a e c f k b a' κ₀ A w : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ 2 * e + f)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * a + c + 4) ≤ b) (hA : 1 ≤ A) (hw : (lowParams e f k b a' κ₀ A).W ≤ w)
    (hwA : w ≤ b ^ A) :
    2 ^ (k + 1) * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3)
        / (b : ℝ) ^ (lowParams e f k b a' κ₀ A).m
      + Ebig b w (lowParams e f k b a' κ₀ A).D a e c f a' κ₀ (lowParams e f k b a' κ₀ A).K₁
          (lowParams e f k b a' κ₀ A).K₂ (b ^ (k * (lowParams e f k b a' κ₀ A).m)) (Real.log b + 4)
      ≤ 2 / (b : ℝ) ^ (2 * A + 1) := by
  set P := lowParams e f k b a' κ₀ A with hP
  have hk₂ : P.k₂ = (k + 1) / Nat.log 2 b + 1 := rfl
  have hm : P.m = a' + κ₀ + 2 * A + 3 + P.k₂ := rfl
  have hK1 : P.K₁ = e * k * P.m + a' + 1 := rfl
  have hK2 : P.K₂ = f * k * P.m + κ₀ + 1 := rfl
  have hY : P.Y = (k - 1) * P.m + a' + κ₀ + 2 * A + 4 := rfl
  have hD : P.D = ⌈lam b * P.K₁⌉₊ + 2 * P.K₁ + P.K₂ + A + P.Y + 2 := rfl
  have hW : P.W = 2 * P.D + 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) := rfl
  have hb1024 := b_ge hk hg hK
  have hb2' : 2 ≤ b := by omega
  have ha1 : 2 ^ (2 * a + 1) ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  have hc3 : 2 ^ (c + 3) ≤ b := (Nat.pow_le_pow_right (by norm_num) (by omega)).trans hb2
  set G := Real.log b + 4 with hGdef
  have hG1 : 1 ≤ G := G_one_le b
  set B : ℝ := (b : ℝ) with hB_def
  have hB0 : (0 : ℝ) < B := by rw [hB_def]; exact_mod_cast (by omega : 0 < b)
  have hB1 : (1 : ℝ) ≤ B := by rw [hB_def]; exact_mod_cast (by omega : 1 ≤ b)
  have hB8 : (8 : ℝ) ≤ B := by rw [hB_def]; exact_mod_cast (by omega : 8 ≤ b)
  have hGg : G ^ (2 * e + f) ≤ B := G_le hk hK
  have hGc : G ^ (2 * a' + κ₀ + 3) ≤ B ^ (a' + κ₀ + 1) := G_c0_le (by omega) hGg
  -- E_small ≤ b^(−(2A+1))
  have hEs : 2 ^ (k + 1) * B * G ^ (2 * a' + κ₀ + 3) / B ^ P.m ≤ 1 / B ^ (2 * A + 1) := by
    have h2 : (2 : ℝ) ^ (k + 1) ≤ B ^ P.k₂ := by
      rw [hk₂, hB_def]; exact_mod_cast two_pow_le hb2'
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    calc 2 ^ (k + 1) * B * G ^ (2 * a' + κ₀ + 3) * B ^ (2 * A + 1)
        ≤ B ^ P.k₂ * B * B ^ (a' + κ₀ + 1) * B ^ (2 * A + 1) := by gcongr
      _ = 1 * B ^ P.m := by rw [hm]; ring
  -- the weight `G^(p₀+s₀) ≤ b^(a′+κ₀+1)·b^((k−1)m)`
  have hp := low_hp (e := e) (a' := a') (k := k) (m := P.m) hb2' ha1
  have hs := low_hs (f := f) (κ₀ := κ₀) (k := k) (m := P.m) hb2' hc3
  have hring : (2 * e + f) * k * P.m = 2 * (e * k * P.m) + f * k * P.m := by ring
  have hps : pT b a e a' (b ^ (k * P.m)) + sT b c f κ₀ (b ^ (k * P.m))
      ≤ 2 * a' + κ₀ + 3 + (2 * e + f) * k * P.m := by
    rw [hring]; omega
  have hGps : G ^ (pT b a e a' (b ^ (k * P.m)) + sT b c f κ₀ (b ^ (k * P.m)))
      ≤ B ^ (a' + κ₀ + 1) * (B ^ (k - 1)) ^ P.m := by
    calc _ ≤ G ^ (2 * a' + κ₀ + 3 + (2 * e + f) * k * P.m) := pow_le_pow_right₀ hG1 hps
      _ = G ^ (2 * a' + κ₀ + 3) * (G ^ (k * (2 * e + f))) ^ P.m := by
          rw [pow_add, ← pow_mul]; ring_nf
      _ ≤ B ^ (a' + κ₀ + 1) * (B ^ (k - 1)) ^ P.m := by
          gcongr
  -- facts on `N′ = w − 2D`
  set N := w - 2 * P.D with hN_def
  have hNW : 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) ≤ N := by omega
  have hY1 : 1 ≤ P.Y := by omega
  have hq : 17 * (P.Y * (Nat.log 2 b + 1)) ≤ N / (P.K₁ + 2) := by
    rw [Nat.le_div_iff_mul_le (by omega)]
    calc 17 * (P.Y * (Nat.log 2 b + 1)) * (P.K₁ + 2)
        = 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) := by ring
      _ ≤ N := hNW
  have hN2 : P.K₁ + 2 + P.Y ≤ N := by
    have h1 : P.K₁ + 2 + P.Y ≤ 17 * (P.K₁ + 2) * P.Y * (Nat.log 2 b + 1) := by
      have key : ∀ x y z : ℕ, 1 ≤ x → 1 ≤ y → 1 ≤ z → x + y ≤ 17 * x * y * z := by
        intro x y z hx hy hz
        have h1 : x ≤ x * y := Nat.le_mul_of_pos_right x hy
        have h2 : y ≤ x * y := Nat.le_mul_of_pos_left y hx
        have h3 : x * y ≤ x * y * z := Nat.le_mul_of_pos_right _ hz
        have h4 : 17 * x * y * z = 17 * (x * y * z) := by ring
        omega
      exact key _ _ _ (by omega) hY1 (by omega)
    exact h1.trans hNW
  have hNA : (N : ℝ) ≤ B ^ A := by
    rw [hB_def]; exact_mod_cast (Nat.sub_le _ _).trans hwA
  -- term (i)
  have t1 : 2 * Real.pi * (N : ℝ) * B ^ P.K₂ / B ^ P.D ≤ 1 / B ^ P.Y := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have h8 : 2 * Real.pi * (N : ℝ) ≤ B * B ^ A := by
      have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg _
      nlinarith [Real.pi_le_four, Real.pi_pos, pow_pos hB0 A]
    calc 2 * Real.pi * (N : ℝ) * B ^ P.K₂ * B ^ P.Y ≤ B * B ^ A * B ^ P.K₂ * B ^ P.Y := by
          gcongr
      _ = B ^ (A + 1 + P.K₂ + P.Y) := by ring
      _ ≤ B ^ P.D := pow_le_pow_right₀ hB1 (by omega)
      _ = 1 * B ^ P.D := (one_mul _).symm
  -- term (ii)
  have t2 : (24 / 25 : ℝ) ^ (N / (P.K₁ + 2)) ≤ 1 / B ^ P.Y := by
    have hL : B ≤ (2 : ℝ) ^ (Nat.log 2 b + 1) := by
      rw [hB_def]; exact_mod_cast (Nat.lt_pow_succ_log_self (by norm_num : 1 < 2) b).le
    calc (24 / 25 : ℝ) ^ (N / (P.K₁ + 2)) ≤ (24 / 25 : ℝ) ^ (17 * (P.Y * (Nat.log 2 b + 1))) :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) hq
      _ = ((24 / 25 : ℝ) ^ 17) ^ (P.Y * (Nat.log 2 b + 1)) := pow_mul _ _ _
      _ ≤ (1 / 2 : ℝ) ^ (P.Y * (Nat.log 2 b + 1)) :=
          pow_le_pow_left₀ (by norm_num) rho_pow _
      _ = 1 / ((2 : ℝ) ^ (Nat.log 2 b + 1)) ^ P.Y := by
          rw [one_div_pow, ← pow_mul, mul_comm (Nat.log 2 b + 1)]
      _ ≤ 1 / B ^ P.Y := by
          gcongr
  -- term (iii)
  have t3 : B ^ (P.K₁ + 2) / B ^ N ≤ 1 / B ^ P.Y := by
    rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul, ← pow_add]
    exact pow_le_pow_right₀ hB1 hN2
  have hE : Ebig b w P.D a e c f a' κ₀ P.K₁ P.K₂ (b ^ (k * P.m)) G
      ≤ 2 * (B ^ (a' + κ₀ + 1) * (B ^ (k - 1)) ^ P.m)
          * (1 / B ^ P.Y + 1 / B ^ P.Y + 1 / B ^ P.Y) := by
    unfold Ebig
    gcongr
  have hsplit : B ^ P.Y = B ^ (a' + κ₀ + 1) * (B ^ (k - 1)) ^ P.m * B ^ (2 * A + 3) := by
    rw [hY, ← pow_mul]; ring
  have h6 : 2 * (B ^ (a' + κ₀ + 1) * (B ^ (k - 1)) ^ P.m)
      * (1 / B ^ P.Y + 1 / B ^ P.Y + 1 / B ^ P.Y) = 6 / B ^ (2 * A + 3) := by
    rw [hsplit]; field_simp; ring
  rw [h6] at hE
  have hfin : 6 / B ^ (2 * A + 3) ≤ 1 / B ^ (2 * A + 1) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have e3 : B ^ (2 * A + 3) = B ^ (2 * A + 1) * (B * B) := by ring
    rw [e3]
    have hX : 0 < B ^ (2 * A + 1) := by positivity
    have h66 : (6 : ℝ) ≤ B * B := by nlinarith
    rw [one_mul, mul_comm (6 : ℝ)]
    exact mul_le_mul_of_nonneg_left h66 hX.le
  have h2 : 2 / B ^ (2 * A + 1) = 1 / B ^ (2 * A + 1) + 1 / B ^ (2 * A + 1) := by ring
  rw [h2]
  linarith

end DigitSum
