import R12G3Quad

/-!
# Round 12, leg L17 (K2 `quad2`): the quadratic bound (8) of ND §4.2

From G3 `quad_bounds` (`R12G3Quad`, builder 1's leg L2, DONE) with `T = H₀`: write `a₀/P = a₁/2^m'` with `a₁` odd
(`m' ≥ 1`), and `a₁·U/2^m' = A/r` in lowest terms. Then `r·β + η_r = M/2^f` with `M` odd and `1 ≤ f ≤ 10`, so
`θ ≥ 1/2^f` (`k2_dist`) and `sin(πθ) ≥ 2θ`. If `r ≥ H₀`: G3 (i′). If `H₀ ≤ r·2^f`: G3 (i), as `25H₀² ≤ 16rP`.
Otherwise G3 (ii), as `2^(2f)·r ≤ 16P`. The three cases of `r·β + η_r` are those of ND §4.2: `U` odd (`f = 1`);
`V` odd with `2^e ∥ U` and `2^m' ∣ U` (`r = 1`, `f = m'`); `V` odd with `m' > e` (`f = e`). Helpers carry the prefix
`k2_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

lemma k2_le_of_sq {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 2 ≤ b ^ 2) : a ≤ b := by
  by_contra hc
  push Not at hc
  have := mul_lt_mul'' hc hc hb hb
  nlinarith

/-- an odd numerator over `2^f` stays `1/2^f` away from the integers -/
lemma k2_dist {M : ℤ} (hM : Odd M) {f : ℕ} (hf : 1 ≤ f) :
    1 / (2 : ℝ) ^ f ≤ |(M : ℝ) / 2 ^ f - round ((M : ℝ) / 2 ^ f)| := by
  obtain ⟨n, hn⟩ : ∃ n : ℤ, n = round ((M : ℝ) / 2 ^ f) := ⟨_, rfl⟩
  rw [← hn]
  have h2 : (0 : ℝ) < 2 ^ f := by positivity
  have hev : Even (n * (2 : ℤ) ^ f) := (Int.even_pow.mpr ⟨even_two, by omega⟩).mul_left n
  obtain ⟨q, hq⟩ := hM.sub_even hev
  have h1 : (1 : ℤ) ≤ |M - n * 2 ^ f| := Int.one_le_abs (by rw [hq]; omega)
  have h1' : (1 : ℝ) ≤ |(M : ℝ) - n * 2 ^ f| := by exact_mod_cast h1
  have e : (M : ℝ) / 2 ^ f - n = ((M : ℝ) - n * 2 ^ f) / 2 ^ f := by field_simp
  rw [e, abs_div, abs_of_pos h2]
  exact div_le_div_of_nonneg_right h1' h2.le

/-- `sin(πθ) ≥ 2θ` on `[0, 1/2]` -/
lemma k2_sin {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 1 / 2) : 2 * θ ≤ Real.sin (π * θ) := by
  have hpi := Real.pi_pos
  have h := Real.mul_le_sin (by positivity : 0 ≤ π * θ) (by nlinarith)
  have e : 2 / π * (π * θ) = 2 * θ := by field_simp
  linarith

lemma k2_castB2 (j : ℤ) : (((j * (j - 1) / 2 : ℤ)) : ℝ) = (j : ℝ) * ((j : ℝ) - 1) / 2 := by
  rw [Int.cast_div (Int.even_mul_pred_self j).two_dvd (by norm_num)]
  push_cast; ring

set_option maxHeartbeats 400000 in
/-- (8) for the reduced data: `‖Σ w_T(κ)·e(ψ(κ))‖ ≤ √P/T` -/
lemma k2_core {T P r f : ℕ} (hT : 1 ≤ T) (hTP : 1600 * T ≤ P) (hr : 1 ≤ r) (hrP : r ≤ P) (hf1 : 1 ≤ f)
    (hf : f ≤ 10) {A : ℤ} (hA : Int.gcd A r = 1) (β γ : ℝ) (ψ : ℤ → ℝ)
    (hψ : ∀ κ : ℤ, ∃ n : ℤ, ψ κ = (A : ℝ) / r * ((κ : ℝ) * ((κ : ℝ) - 1) / 2) + β * κ + γ + n)
    {M : ℤ} (hM : Odd M) (hx : (r : ℝ) * β + (if r % 2 = 0 then 1 / 2 else 0) = M / 2 ^ f) :
    ‖∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ)‖ ≤ √(P : ℝ) / T := by
  obtain ⟨b1, b2, b3, _⟩ := quad_bounds hT hr hA β γ ψ hψ
  have hθ := k2_dist hM hf1
  rw [← hx] at hθ
  have hθhalf := abs_sub_round ((r : ℝ) * β + (if r % 2 = 0 then 1 / 2 else 0))
  generalize |(r : ℝ) * β + (if r % 2 = 0 then 1 / 2 else 0) -
    round ((r : ℝ) * β + (if r % 2 = 0 then 1 / 2 else 0))| = θ at hθ b3 hθhalf
  generalize ‖∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ)‖ = Q at b1 b2 b3 ⊢
  have hTr : (1 : ℝ) ≤ T := by exact_mod_cast hT
  have hT0 : (0 : ℝ) < T := by linarith
  have hr1 : (1 : ℝ) ≤ r := by exact_mod_cast hr
  have hr0 : (0 : ℝ) < r := by linarith
  have hPr : (1600 : ℝ) * T ≤ P := by exact_mod_cast hTP
  have hrPr : (r : ℝ) ≤ P := by exact_mod_cast hrP
  have hG' : (2 : ℝ) ^ f ≤ 1024 := by
    have : (2 : ℝ) ^ f ≤ 2 ^ 10 := pow_le_pow_right₀ (by norm_num) hf
    norm_num at this; exact this
  have hsP : 0 ≤ √(P : ℝ) := Real.sqrt_nonneg _
  have hsr : 0 < √(r : ℝ) := Real.sqrt_pos.mpr hr0
  have hsrr : √(r : ℝ) * √(r : ℝ) = r := Real.mul_self_sqrt hr0.le
  have hsPP : √(P : ℝ) * √(P : ℝ) = P := Real.mul_self_sqrt (by linarith)
  rcases le_or_gt T r with hTr' | hTr'
  · -- `r ≥ T`: G3 (i′)
    have hsle : √(r : ℝ) ≤ √(P : ℝ) := Real.sqrt_le_sqrt hrPr
    exact (b2 hTr').trans (div_le_div_of_nonneg_right hsle hT0.le)
  · have hTr'' : (r : ℝ) < T := by exact_mod_cast hTr'
    rcases le_or_gt (T : ℝ) (r * 2 ^ f) with hc | hc
    · -- G3 (i): `(1 + r²/(4T²))/√r ≤ (5/4)/√r ≤ √P/T`
      have hrT2 : (r : ℝ) ^ 2 ≤ (T : ℝ) ^ 2 := pow_le_pow_left₀ hr0.le hTr''.le 2
      have h' : (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2) ≤ 1 / 4 := by
        rw [div_le_iff₀ (by positivity)]; linarith
      have h1 : 1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2) ≤ 5 / 4 := by linarith
      have e1 : (T : ℝ) * T ≤ T * (r * 2 ^ f) := mul_le_mul_of_nonneg_left hc hT0.le
      have e2 : (T : ℝ) * (r * 2 ^ f) ≤ T * (r * 1024) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hG' hr0.le) hT0.le
      have e3 : (r : ℝ) * (1600 * T) ≤ r * P := mul_le_mul_of_nonneg_left hPr hr0.le
      have h2 : 25 * (T : ℝ) ^ 2 ≤ 16 * r * P := by nlinarith
      have hsq : (5 * (T : ℝ)) ^ 2 ≤ (4 * (√(r : ℝ) * √(P : ℝ))) ^ 2 := by
        have : (4 * (√(r : ℝ) * √(P : ℝ))) ^ 2 = 16 * ((√(r : ℝ) * √(r : ℝ)) * (√(P : ℝ) * √(P : ℝ))) := by
          ring
        rw [this, hsrr, hsPP]; nlinarith
      have h3 := k2_le_of_sq (by positivity) (by positivity) hsq
      calc Q ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) := b1
        _ ≤ (5 / 4) / √(r : ℝ) := div_le_div_of_nonneg_right h1 hsr.le
        _ ≤ √(P : ℝ) / T := by
          rw [div_le_div_iff₀ hsr hT0]
          nlinarith
    · -- G3 (ii): `θ ≥ 1/2^f`, `sin(πθ) ≥ 2θ`
      have hθpos : 0 < θ := lt_of_lt_of_le (by positivity) hθ
      have hs := k2_sin hθpos.le hθhalf
      have hb := b3 hθpos
      have hsin : 2 / (2 : ℝ) ^ f ≤ Real.sin (π * θ) := by
        have : 2 * (1 / (2 : ℝ) ^ f) ≤ 2 * θ := by linarith
        rw [show 2 / (2 : ℝ) ^ f = 2 * (1 / 2 ^ f) by ring]; linarith
      have hsin0 : 0 < 2 / (2 : ℝ) ^ f := by positivity
      have hsin2 : (2 / (2 : ℝ) ^ f) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ hsin0.le hsin 2
      have hr32 : (r : ℝ) ^ (3 / 2 : ℝ) = r * √(r : ℝ) := by
        rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add hr0, Real.rpow_one, Real.sqrt_eq_rpow]
      rw [hr32] at hb
      have hden : (T : ℝ) ^ 2 * (2 / (2 : ℝ) ^ f) ^ 2 ≤ (T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2 :=
        mul_le_mul_of_nonneg_left hsin2 (by positivity)
      have hden0 : 0 < (T : ℝ) ^ 2 * (2 / (2 : ℝ) ^ f) ^ 2 := by positivity
      have hb' : Q ≤ r * √(r : ℝ) / ((T : ℝ) ^ 2 * (2 / (2 : ℝ) ^ f) ^ 2) :=
        hb.trans (div_le_div_of_nonneg_left (by positivity) hden0 hden)
      have hkey : (2 : ℝ) ^ f * √(r : ℝ) ≤ 4 * √(P : ℝ) := by
        have e1 : (2 : ℝ) ^ f * (2 ^ f * r) ≤ 2 ^ f * T :=
          mul_le_mul_of_nonneg_left (by linarith) (by positivity)
        have e2 : (2 : ℝ) ^ f * T ≤ 1024 * T := mul_le_mul_of_nonneg_right hG' hT0.le
        have h16 : (2 : ℝ) ^ f * (2 ^ f * r) ≤ 16 * P := by linarith
        have hsq : ((2 : ℝ) ^ f * √(r : ℝ)) ^ 2 ≤ (4 * √(P : ℝ)) ^ 2 := by
          have : ((2 : ℝ) ^ f * √(r : ℝ)) ^ 2 = 2 ^ f * (2 ^ f * (√(r : ℝ) * √(r : ℝ))) := by ring
          rw [this, hsrr, show (4 * √(P : ℝ)) ^ 2 = 16 * (√(P : ℝ) * √(P : ℝ)) by ring, hsPP]
          exact h16
        exact k2_le_of_sq (by positivity) (by positivity) hsq
      have hfin : (r : ℝ) * √(r : ℝ) * (2 ^ f) ^ 2 ≤ T * (4 * √(P : ℝ)) := by
        calc (r : ℝ) * √(r : ℝ) * (2 ^ f) ^ 2 = (r * 2 ^ f) * (2 ^ f * √(r : ℝ)) := by ring
          _ ≤ T * (4 * √(P : ℝ)) := mul_le_mul hc.le hkey (by positivity) hT0.le
      have h2f : (2 : ℝ) ^ f ≠ 0 := by positivity
      calc Q ≤ r * √(r : ℝ) / ((T : ℝ) ^ 2 * (2 / (2 : ℝ) ^ f) ^ 2) := hb'
        _ = (r * √(r : ℝ) * (2 ^ f) ^ 2) / (4 * (T : ℝ) ^ 2) := by
          rw [div_pow, mul_div_assoc', div_div_eq_mul_div]; ring
        _ ≤ (T * (4 * √(P : ℝ))) / (4 * (T : ℝ) ^ 2) :=
          div_le_div_of_nonneg_right hfin (by positivity)
        _ = √(P : ℝ) / T := by
          rw [div_eq_div_iff (by positivity) (by positivity)]; ring


lemma k2_gcd_odd {A : ℤ} (hA : Odd A) (n : ℕ) : Int.gcd A ((2 ^ n : ℕ) : ℤ) = 1 := by
  obtain ⟨q, hq⟩ := hA
  have h2 : IsCoprime A 2 := ⟨1, -q, by rw [hq]; ring⟩
  have := h2.pow_right (n := n)
  rw [← Int.isCoprime_iff_gcd_eq_one]
  push_cast
  exact this

lemma k2_even_pow {n : ℕ} (hn : 1 ≤ n) : (2 ^ n : ℕ) % 2 = 0 := by
  obtain ⟨g, hg⟩ : ∃ g, n = g + 1 := ⟨n - 1, by omega⟩
  rw [hg, pow_succ]; simp

/-- K2 `quad2` (ND (8), §4.2): over `P = 2^k` with `1600·H₀ ≤ P`, for `Zf j = U·C(j,2) + V·j + c` with `U` odd,
or `V` odd and the 2-part of `U` equal to `2^e`, `2 ≤ e ≤ 10` (from G3) -/
theorem quad2 {k H₀ : ℕ} (hH : 1 ≤ H₀) (hHP : 1600 * H₀ ≤ 2 ^ k) {U V c : ℤ}
    (hUV : Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) :
    ∀ a₀ : ℤ, ¬ ((2 ^ k : ℕ) : ℤ) ∣ a₀ →
      ‖∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀,
          (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) * ((U * (j * (j - 1) / 2) + V * j + c : ℤ) : ℝ) / ((2 ^ k : ℕ) : ℝ))‖ ≤
        (H₀ : ℝ) * √((2 ^ k : ℕ) : ℝ) := by
  intro a₀ ha₀
  have hP16 : 1600 ≤ 2 ^ k := le_trans (by omega) hHP
  have ha0 : a₀ ≠ 0 := fun h => ha₀ (h ▸ dvd_zero _)
  -- `a₀ = 2^t·a₁`, `a₁` odd, `t < k`
  obtain ⟨t, m₀, hm₀, hnat⟩ := Nat.exists_eq_two_pow_mul_odd (Int.natAbs_ne_zero.mpr ha0)
  obtain ⟨a₁, ha₁, hsplit⟩ : ∃ a₁ : ℤ, Odd a₁ ∧ a₀ = 2 ^ t * a₁ := by
    refine ⟨a₀.sign * m₀, ?_, ?_⟩
    · have hmo : Odd (m₀ : ℤ) := by obtain ⟨w, hw⟩ := hm₀; exact ⟨w, by rw [hw]; push_cast; ring⟩
      rcases lt_or_gt_of_ne ha0 with h | h
      · rw [Int.sign_eq_neg_one_of_neg h]; simpa using hmo.neg
      · rw [Int.sign_eq_one_of_pos h]; simpa using hmo
    · have := Int.sign_mul_natAbs a₀
      rw [hnat] at this
      push_cast at this
      linear_combination -this
  have ht : t < k := by
    by_contra hc
    push Not at hc
    apply ha₀
    rw [hsplit]
    push_cast
    exact Dvd.dvd.mul_right (pow_dvd_pow 2 hc) _
  obtain ⟨m', hm'⟩ : ∃ m', k = t + m' := ⟨k - t, by omega⟩
  have hm1 : 1 ≤ m' := by omega
  have hPk : ((2 ^ k : ℕ) : ℝ) = (2 : ℝ) ^ t * 2 ^ m' := by rw [hm', pow_add]; push_cast; ring
  set ψ : ℤ → ℝ := fun j => (a₀ : ℝ) * ((U * (j * (j - 1) / 2) + V * j + c : ℤ) : ℝ) / ((2 ^ k : ℕ) : ℝ)
    with hψdef
  have hψ0 : ∀ j : ℤ, ψ j = (a₁ : ℝ) / 2 ^ m' * (U * ((j : ℝ) * ((j : ℝ) - 1) / 2) + V * j + c) := by
    intro j
    simp only [hψdef]
    rw [hPk, hsplit]
    push_cast
    rw [k2_castB2]
    field_simp
  have hm'k : 2 ^ m' ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)
  -- the bound on the `w_T`-average
  have hQ : ‖∑ κ ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, (wT H₀ κ : ℂ) * eX (ψ κ)‖ ≤ √((2 ^ k : ℕ) : ℝ) / H₀ := by
    rcases hUV with hU | ⟨hV, e, he2, he10, hdiv, hndiv⟩
    · -- `U` odd: `r = 2^m'`, `f = 1`
      refine k2_core (r := 2 ^ m') (f := 1) (A := a₁ * U) (M := 2 * (a₁ * V) + 1) hH hHP Nat.one_le_two_pow hm'k
        le_rfl (by norm_num) (k2_gcd_odd (ha₁.mul hU) m') ((a₁ : ℝ) * V / 2 ^ m') ((a₁ : ℝ) * c / 2 ^ m') ψ
        (fun κ => ⟨0, by rw [hψ0]; push_cast; first | (field_simp; done) | (field_simp; ring)⟩) (by
          rw [Int.odd_iff]; omega) ?_
      rw [if_pos (k2_even_pow hm1)]
      push_cast
      first | (field_simp; done) | (field_simp; ring)
    · obtain ⟨U', hU'⟩ := hdiv
      have hU'o : Odd U' := by
        rcases Int.even_or_odd U' with h | h
        · exfalso; apply hndiv; obtain ⟨w, hw⟩ := h; exact ⟨w, by rw [hU', hw, pow_succ]; ring⟩
        · exact h
      rcases le_or_gt m' e with hme | hme
      · -- `2^m' ∣ U`: `r = 1`, `f = m'`
        obtain ⟨d, hd⟩ : ∃ d, e = m' + d := ⟨e - m', by omega⟩
        refine k2_core (r := 1) (f := m') (A := a₁ * 2 ^ d * U') (M := a₁ * V) hH hHP le_rfl
          (by omega) hm1 (by omega) (by simp) ((a₁ : ℝ) * V / 2 ^ m') ((a₁ : ℝ) * c / 2 ^ m') ψ
          (fun κ => ⟨0, by rw [hψ0, hU', hd, pow_add]; push_cast; first | (field_simp; done) | (field_simp; ring)⟩) (ha₁.mul hV) ?_
        simp
      · -- `r = 2^(m' − e)`, `f = e`
        obtain ⟨d, hd⟩ : ∃ d, m' = e + d := ⟨m' - e, by omega⟩
        obtain ⟨e₁, he₁⟩ : ∃ e₁, e = e₁ + 1 := ⟨e - 1, by omega⟩
        have hd1 : 1 ≤ d := by omega
        refine k2_core (r := 2 ^ d) (f := e) (A := a₁ * U') (M := a₁ * V + 2 ^ e₁) hH hHP Nat.one_le_two_pow
          (le_trans (Nat.pow_le_pow_right (by norm_num) (by omega)) hm'k) (by omega) he10
          (k2_gcd_odd (ha₁.mul hU'o) d) ((a₁ : ℝ) * V / 2 ^ m') ((a₁ : ℝ) * c / 2 ^ m') ψ
          (fun κ => ⟨0, by rw [hψ0, hU', hd, pow_add]; push_cast; first | (field_simp; done) | (field_simp; ring)⟩) ?_ ?_
        · have hev : Even ((2 : ℤ) ^ e₁) := Int.even_pow.mpr ⟨even_two, by omega⟩
          exact (ha₁.mul hV).add_even hev
        · rw [if_pos (k2_even_pow hd1), hd, he₁]
          push_cast
          first | (field_simp; done) | (field_simp; ring)
  -- `tri = H₀²·w_T`
  have hH0 : (0 : ℝ) < H₀ := by exact_mod_cast hH
  have hsum : ∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) *
      ((U * (j * (j - 1) / 2) + V * j + c : ℤ) : ℝ) / ((2 ^ k : ℕ) : ℝ)) =
      ((H₀ : ℝ) ^ 2 : ℂ) * ∑ κ ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, (wT H₀ κ : ℂ) * eX (ψ κ) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    have : tri H₀ 0 j = (H₀ : ℝ) ^ 2 * wT H₀ j := by
      unfold tri wT
      rw [sub_zero]
      field_simp
    rw [this]
    simp only [hψdef]
    push_cast
    ring
  rw [hsum, norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hH0.le]
  calc (H₀ : ℝ) ^ 2 * ‖∑ κ ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, (wT H₀ κ : ℂ) * eX (ψ κ)‖
      ≤ (H₀ : ℝ) ^ 2 * (√((2 ^ k : ℕ) : ℝ) / H₀) := mul_le_mul_of_nonneg_left hQ (by positivity)
    _ = (H₀ : ℝ) * √((2 ^ k : ℕ) : ℝ) := by field_simp

end F12S.R12

#print axioms F12S.R12.quad2
