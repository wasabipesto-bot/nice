import DigitSumCore.Compare

/-!
# Dyadic arcs: transfer and the mass of a level (BLUEPRINT-T §1.6; stage S3, milestone D1)

`transfer_dy` is Lemma 5.1′ (keeps the `Q` of Theorem A: class `i = ⌊log₂ Q⌋`); `level_mass_dy`
bounds the envelope mass of `{h : |Z(h)| ≥ 1/T}` by `massD` (one `arc_mass_full` per class);
`massD_le` is the exponent count of §1.6 for `T = X^k`.

`range_split`, `disj_split`, `gJ`, `prod_gJ` are private in `DigitSumCore/Compare` and copied here
verbatim (statements and proofs) for the proof of `level_mass_dy`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- the denominators of the dyadic class `i` -/
def QD (b a' i : ℕ) : ℕ := 2 ^ (i + 1) * b ^ a'
/-- the radius of the dyadic class `i` at level `T` -/
def VD (b c f κ₀ T i : ℕ) : ℕ := VT b c f κ₀ T / 2 ^ i + 1
/-- the envelope mass of all classes at level `T` -/
noncomputable def massD (b a e c f a' κ₀ T : ℕ) : ℝ :=
  ∑ i ∈ range (Nat.log 2 (2 ^ a * T ^ e) + 1),
    2 * (b : ℝ) * (Real.log b + 4) ^
      (Nat.clog b (2 * QD b a' i ^ 2) + Nat.clog b (2 * VD b c f κ₀ T i + 1))

/-! ## Copies of private helpers of `DigitSumCore/Compare` -/

private theorem range_split {w D : ℕ} (hw : 2 * D ≤ w) :
    range w = (range D ∪ Ico (w - D) w) ∪ Ico D (w - D) := by
  ext i; simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico]; omega

private theorem disj_split {w D : ℕ} : Disjoint (range D ∪ Ico (w - D) w) (Ico D (w - D)) := by
  rw [Finset.disjoint_left]; intro i hi hi'
  simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi hi'; omega

/-- the envelope weights of `F̂_{θ,J}`, indexed by the digit index of `h` -/
private noncomputable def gJ (b w D : ℕ) (θ : ℝ) (J : ℕ) (j a : ℕ) : ℝ :=
  if w - 1 - j ∈ Ico D (w - D) then env b (xJ b J : ℝ) a else env b θ a

private theorem prod_gJ {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (J h : ℕ) :
    (∏ i ∈ range D ∪ Ico (w - D) w, env b θ (digit b (w - 1 - i) h)) *
          ∏ i ∈ Ico D (w - D), env b (xJ b J : ℝ) (digit b (w - 1 - i) h)
      = ∏ j ∈ range w, gJ b w D θ J j (digit b j h) := by
  rw [← Finset.prod_range_reflect (fun j => gJ b w D θ J j (digit b j h)) w,
    range_split hw, Finset.prod_union disj_split]
  congr 1
  · refine Finset.prod_congr rfl fun i hi => ?_
    have hi' : w - 1 - (w - 1 - i) = i ∧ i ∉ Ico D (w - D) := by
      simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi ⊢; omega
    simp only [gJ, hi'.1, hi'.2, ↓reduceIte]
  · refine Finset.prod_congr rfl fun i hi => ?_
    have hi' : w - 1 - (w - 1 - i) = i := by simp only [Finset.mem_Ico] at hi; omega
    simp only [gJ, hi', hi, ↓reduceIte]

/-! ## Copies of private helpers of `DigitSumCore/Transfer` -/

/-- if `q·n` is an integer (`0 < n`) then `den q ≤ n` -/
private theorem den_le_of_mul_eq {q : ℚ} {n : ℕ} (hn : 0 < n) {z : ℤ} (h : q * n = z) :
    q.den ≤ n := by
  have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have hq : q = (z : ℚ) / ((n : ℤ) : ℚ) := by
    rw [Int.cast_natCast, eq_div_iff hn']; exact h
  have hd := Rat.den_dvd z n
  rw [Rat.divInt_eq_div, ← hq] at hd
  exact Nat.le_of_dvd hn (by exact_mod_cast hd)

/-- the values of `P` on the interval as a real polynomial in `t` (Taylor shift by `m₁`) -/
private theorem pval_eq_sum {b w d a' κ₀ M : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (PD : PolyData b w d a' κ₀ P m₁ M) {t : ℕ} (ht : t < M) :
    (pval P m₁ t : ℝ) =
      ∑ i ∈ range (d + 1), (((taylor m₁ P).coeff i : ℤ) : ℝ) * (t : ℝ) ^ i := by
  have h0 : ((pval P m₁ t : ℕ) : ℤ) = P.eval (m₁ + t) := Int.toNat_of_nonneg (PD.range t ht).1
  have h1 : P.eval (m₁ + t) =
      ∑ i ∈ range (d + 1), (taylor m₁ P).coeff i * (t : ℤ) ^ i := by
    rw [add_comm, ← taylor_eval, eval_eq_sum_range, natDegree_taylor, PD.deg]
  rw [← Int.cast_natCast, h0, h1]
  push_cast
  rfl

/-! ## Lemma 5.1′ and the mass of a level -/

/-- Lemma 5.1′ (BLUEPRINT-T §1.6). -/
theorem transfer_dy {b w d a e c f a' κ₀ M T h : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hA : InvTop d a e c f) (hd : 1 ≤ d) (hb : 2 ≤ b) (PD : PolyData b w d a' κ₀ P m₁ M)
    (hT : 1 ≤ T) (hh : h < b ^ w) (hZ : 1 / (T : ℝ) ≤ ‖Zc b w P m₁ M h‖) :
    ∃ i, i ≤ Nat.log 2 (2 ^ a * T ^ e) ∧ InArc b w (QD b a' i) (VD b c f κ₀ T i) h := by
  -- the proof of `transfer` (`Core/Transfer`), keeping `Q` and its dyadic class `i = ⌊log₂ Q⌋`
  have hTpos : (0 : ℝ) < T := by exact_mod_cast hT
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hM : 1 ≤ M := by
    rcases Nat.eq_zero_or_pos M with h0 | h0
    · exfalso
      subst h0
      have hz0 : Zc b w P m₁ 0 h = 0 := by simp [Zc]
      rw [hz0, norm_zero] at hZ
      linarith [one_div_pos.2 hTpos]
    · exact h0
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  set γ : ℕ → ℝ := fun i => (h : ℝ) / (b : ℝ) ^ w * (((taylor m₁ P).coeff i : ℤ) : ℝ) with hγ
  have hweyl : weyl d γ M = (M : ℂ) * Zc b w P m₁ M h := by
    unfold weyl Zc
    rw [← mul_assoc, mul_inv_cancel₀ (by exact_mod_cast hMpos.ne'), one_mul]
    refine Finset.sum_congr rfl (fun t ht => ?_)
    congr 1
    rw [pval_eq_sum PD (mem_range.1 ht), Finset.mul_sum, Finset.sum_div]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    simp only [hγ]
    ring
  have hnorm : 1 / (T : ℝ) * M ≤ ‖weyl d γ M‖ := by
    rw [hweyl, norm_mul, Complex.norm_natCast, mul_comm]
    exact mul_le_mul_of_nonneg_left hZ hMpos.le
  obtain ⟨Q, hQ1, hQle, hdist⟩ := hA γ M hM (1 / (T : ℝ)) (one_div_pos.2 hTpos)
    (by rw [div_le_one hTpos]; exact_mod_cast hT) hnorm
  rw [one_div, inv_inv] at hQle hdist
  have hcd : (taylor m₁ P).coeff d = P.leadingCoeff := by
    rw [← PD.deg, ← natDegree_taylor P m₁]
    show (taylor m₁ P).leadingCoeff = P.leadingCoeff
    exact leadingCoeff_taylor m₁ P
  set ℓ : ℤ := P.leadingCoeff with hℓ
  have hγd : γ d = (h : ℝ) / (b : ℝ) ^ w * (ℓ : ℝ) := by simp only [hγ, hcd]
  rw [hγd] at hdist
  obtain ⟨L, hL⟩ : ∃ L : ℕ, (L : ℤ) = ℓ := ⟨ℓ.toNat, Int.toNat_of_nonneg PD.lead_pos.le⟩
  have hL1 : 1 ≤ L := by have := PD.lead_pos; omega
  have hLr : (L : ℝ) = (ℓ : ℝ) := by rw [← hL, Int.cast_natCast]
  have hLpos : (0 : ℝ) < L := by exact_mod_cast hL1
  have hQpos : (0 : ℝ) < Q := by exact_mod_cast hQ1
  -- the dyadic class of `Q`
  have hQn : Q ≤ 2 ^ a * T ^ e := by exact_mod_cast hQle
  have hi2 : 2 ^ Nat.log 2 Q ≤ Q := Nat.pow_log_le_self 2 (by omega)
  have hQi : Q < 2 ^ (Nat.log 2 Q + 1) := Nat.lt_pow_succ_log_self (by norm_num) Q
  refine ⟨Nat.log 2 Q, Nat.log_mono_right hQn, ?_⟩
  set i := Nat.log 2 Q with hi
  -- the rational
  set X : ℝ := (Q : ℝ) * ((h : ℝ) / (b : ℝ) ^ w * (ℓ : ℝ)) with hX
  set z : ℤ := round X with hz
  have hn : 0 < Q * L := Nat.mul_pos hQ1 hL1
  refine ⟨(z : ℚ) / ((Q * L : ℕ) : ℚ), ?_, ?_⟩
  · -- the denominator
    have hden := den_le_of_mul_eq hn (z := z)
      (div_mul_cancel₀ _ (by exact_mod_cast hn.ne'))
    have hLn : L ≤ b ^ a' := by
      have : (L : ℤ) ≤ ((b ^ a' : ℕ) : ℤ) := by rw [hL]; push_cast; exact PD.lead_le
      exact_mod_cast this
    calc _ ≤ Q * L := hden
      _ ≤ 2 ^ (i + 1) * b ^ a' := Nat.mul_le_mul hQi.le hLn
      _ = QD b a' i := rfl
  · -- the distance
    have hBw : (0 : ℝ) < (b : ℝ) ^ w := pow_pos hbpos w
    have hr : (((z : ℚ) / ((Q * L : ℕ) : ℚ) : ℚ) : ℝ) = (z : ℝ) / ((Q : ℝ) * (ℓ : ℝ)) := by
      push_cast; rw [hLr]
    rw [hr]
    have hQL : (0 : ℝ) < (Q : ℝ) * (ℓ : ℝ) := by rw [← hLr]; positivity
    have heq : (h : ℝ) / (b : ℝ) ^ w - (z : ℝ) / ((Q : ℝ) * (ℓ : ℝ)) =
        (X - z) / ((Q : ℝ) * (ℓ : ℝ)) := by
      have hℓ0 : (ℓ : ℝ) ≠ 0 := by rw [← hLr]; exact hLpos.ne'
      rw [hX]; field_simp
    rw [heq, abs_div, abs_of_pos hQL]
    have hdX : |X - z| = distInt X := rfl
    rw [hdX, div_le_div_iff₀ hQL hBw]
    have hS : (b : ℝ) ^ w ≤ 2 * (ℓ : ℝ) * (M : ℝ) ^ d * (b : ℝ) ^ κ₀ := by
      exact_mod_cast PD.size
    have hMd : ((M : ℝ)⁻¹) ^ d * (M : ℝ) ^ d = 1 := by
      rw [inv_pow, inv_mul_cancel₀ (pow_ne_zero _ hMpos.ne')]
    have hℓpos : (0 : ℝ) < ℓ := by rw [← hLr]; exact hLpos
    have hE0 : 0 ≤ 2 ^ c * (T : ℝ) ^ f * ((M : ℝ)⁻¹) ^ d := by positivity
    -- `V_T ≤ V_{T,i}·2^i ≤ V_{T,i}·Q`
    have hVn : VT b c f κ₀ T ≤ VD b c f κ₀ T i * Q := by
      have h1 := Nat.lt_div_mul_add (a := VT b c f κ₀ T) (pow_pos (two_pos : 0 < 2) i)
      calc VT b c f κ₀ T ≤ (VT b c f κ₀ T / 2 ^ i + 1) * 2 ^ i := by
            rw [add_mul, one_mul]; exact h1.le
        _ ≤ (VT b c f κ₀ T / 2 ^ i + 1) * Q := Nat.mul_le_mul_left _ hi2
        _ = VD b c f κ₀ T i * Q := rfl
    have hVR : (VT b c f κ₀ T : ℝ) ≤ (VD b c f κ₀ T i : ℝ) * Q := by exact_mod_cast hVn
    calc distInt X * (b : ℝ) ^ w
        ≤ (2 ^ c * (T : ℝ) ^ f * ((M : ℝ)⁻¹) ^ d) * (b : ℝ) ^ w :=
          mul_le_mul_of_nonneg_right hdist hBw.le
      _ ≤ (2 ^ c * (T : ℝ) ^ f * ((M : ℝ)⁻¹) ^ d) * (2 * (ℓ : ℝ) * (M : ℝ) ^ d * (b : ℝ) ^ κ₀) :=
          mul_le_mul_of_nonneg_left hS hE0
      _ = 2 ^ (c + 1) * (b : ℝ) ^ κ₀ * (T : ℝ) ^ f * (ℓ : ℝ) * (((M : ℝ)⁻¹) ^ d * (M : ℝ) ^ d) := by
          ring
      _ = (VT b c f κ₀ T : ℝ) * (ℓ : ℝ) := by rw [hMd]; unfold VT; push_cast; ring
      _ ≤ ((VD b c f κ₀ T i : ℝ) * Q) * (ℓ : ℝ) := mul_le_mul_of_nonneg_right hVR hℓpos.le
      _ = (VD b c f κ₀ T i : ℝ) * ((Q : ℝ) * (ℓ : ℝ)) := by ring

/-- the mass of `Δ` on a set of frequencies lying on the arcs `(Q, V)` (the body of the core's
`level_mass` with `G = ln b + 4` and the level set replaced by `S`) -/
theorem arc_class_mass {b w D Q V : ℕ} (hb2 : 2 ≤ b) (hw : 2 * D ≤ w) (θ : ℝ) (hQ : 1 ≤ Q)
    (S : Finset ℕ) (hS : ∀ h ∈ S, h < b ^ w ∧ InArc b w Q V h) :
    ∑ h ∈ S, ‖Delta b w D θ h‖
      ≤ 2 * b * (Real.log b + 4) ^ (Nat.clog b (2 * Q ^ 2) + Nat.clog b (2 * V + 1)) := by
  classical
  set G := Real.log b + 4 with hGdef
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (by omega : 1 ≤ b)
  have hG1 : 1 ≤ G := by have := Real.log_nonneg hb1; linarith
  have hp : 2 * Q ^ 2 ≤ b ^ Nat.clog b (2 * Q ^ 2) := Nat.le_pow_clog (by omega) _
  have hs : 2 * V + 1 ≤ b ^ Nat.clog b (2 * V + 1) := Nat.le_pow_clog (by omega) _
  set X := 2 * G ^ (Nat.clog b (2 * Q ^ 2) + Nat.clog b (2 * V + 1)) with hX
  have hmass : ∀ g : ℕ → ℕ → ℝ, (∀ i a, 0 ≤ g i a) → (∀ i a, g i a ≤ 1) →
      (∀ i, ∑ a ∈ range b, g i a ≤ G) → ∑ h ∈ S, ∏ j ∈ range w, g j (digit b j h) ≤ X := by
    intro g hg0 hg1 hgG
    refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg ?_ fun h _ _ =>
      Finset.prod_nonneg fun j _ => hg0 _ _) (arc_mass_full hb2 hQ hp hs G hG1 g hg0 hg1 hgG)
    intro h hh
    rw [Finset.mem_filter]
    exact ⟨Finset.mem_range.2 (hS h hh).1, (hS h hh).2⟩
  have henvG : ∀ c : ℝ, ∑ a ∈ range b, env b c a ≤ G := fun c => sum_env_le hb2 c
  have hDel : ∀ h, ‖Delta b w D θ h‖ ≤ ∏ j ∈ range w, env b θ (digit b j h)
      + ∑ J ∈ range (b - 1), ∏ j ∈ range w, gJ b w D θ J j (digit b j h) := by
    intro h
    unfold Delta
    refine (norm_sub_le _ _).trans (add_le_add ?_
      ((norm_sum_le _ _).trans (Finset.sum_le_sum fun J _ => ?_)))
    · rw [← Finset.prod_range_reflect (fun j => env b θ (digit b j h)) w]
      exact norm_Fhat_le hb2 θ h
    · rw [← prod_gJ hw]; exact norm_FhatJ_le hb2 hw θ J h
  have hgJ : ∀ J, ∑ h ∈ S, ∏ j ∈ range w, gJ b w D θ J j (digit b j h) ≤ X := by
    intro J
    refine hmass _ (fun i a => ?_) (fun i a => ?_) (fun i => ?_)
    · unfold gJ; split_ifs <;> exact env_nonneg _ _ _
    · unfold gJ; split_ifs <;> exact env_le_one _ _ _
    · by_cases hc : w - 1 - i ∈ Ico D (w - D) <;> simp only [gJ, hc, ↓reduceIte, henvG]
  calc ∑ h ∈ S, ‖Delta b w D θ h‖
      ≤ ∑ h ∈ S, (∏ j ∈ range w, env b θ (digit b j h)
          + ∑ J ∈ range (b - 1), ∏ j ∈ range w, gJ b w D θ J j (digit b j h)) :=
        Finset.sum_le_sum fun h _ => hDel h
    _ = ∑ h ∈ S, ∏ j ∈ range w, env b θ (digit b j h)
          + ∑ J ∈ range (b - 1), ∑ h ∈ S, ∏ j ∈ range w, gJ b w D θ J j (digit b j h) := by
        rw [Finset.sum_add_distrib, Finset.sum_comm]
    _ ≤ X + ∑ J ∈ range (b - 1), X :=
        add_le_add (hmass (fun _ a => env b θ a) (fun _ _ => env_nonneg _ _ _)
          (fun _ _ => env_le_one _ _ _) (fun _ => henvG θ)) (Finset.sum_le_sum fun J _ => hgJ J)
    _ = 2 * b * G ^ (Nat.clog b (2 * Q ^ 2) + Nat.clog b (2 * V + 1)) := by
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_sub (by omega), hX]
        push_cast; ring

/-- The mass of a level (BLUEPRINT-T §1.6). -/
theorem level_mass_dy {b w D d a e c f a' κ₀ M : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hA : InvTop d a e c f) (hd : 1 ≤ d) (hb : 10 ≤ b) (hw : 2 * D ≤ w)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) (T' : ℕ) (hT' : 1 ≤ T') :
    ∑ h ∈ (range (b ^ w)).filter (fun h => 1 / (T' : ℝ) ≤ ‖Zc b w P m₁ M h‖),
        ‖Delta b w D θ h‖ ≤ massD b a e c f a' κ₀ T' := by
  classical
  have hb2 : 2 ≤ b := by omega
  set S := (range (b ^ w)).filter (fun h => 1 / (T' : ℝ) ≤ ‖Zc b w P m₁ M h‖) with hSdef
  set I := Nat.log 2 (2 ^ a * T' ^ e) with hI
  have hcls : ∀ h ∈ S, ∃ i, i ≤ I ∧ InArc b w (QD b a' i) (VD b c f κ₀ T' i) h := by
    intro h hh
    rw [hSdef, Finset.mem_filter] at hh
    exact transfer_dy hA hd hb2 PD hT' (Finset.mem_range.1 hh.1) hh.2
  -- a class for each frequency of the level
  let cls : ℕ → ℕ := fun h => if hh : h ∈ S then Classical.choose (hcls h hh) else 0
  have hcls_spec : ∀ h ∈ S, cls h ≤ I ∧
      InArc b w (QD b a' (cls h)) (VD b c f κ₀ T' (cls h)) h := by
    intro h hh
    simp only [cls, hh, ↓reduceDIte]
    exact Classical.choose_spec (hcls h hh)
  have hmaps : ∀ h ∈ S, cls h ∈ range (I + 1) := fun h hh =>
    Finset.mem_range.2 (Nat.lt_succ_of_le (hcls_spec h hh).1)
  rw [← Finset.sum_fiberwise_of_maps_to hmaps]
  unfold massD
  rw [← hI]
  refine Finset.sum_le_sum fun i _ => ?_
  refine arc_class_mass hb2 hw θ (Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)) _ ?_
  intro h hh
  rw [Finset.mem_filter] at hh
  have hS := hh.1
  rw [hSdef, Finset.mem_filter] at hS
  refine ⟨Finset.mem_range.1 hS.1, ?_⟩
  have := (hcls_spec h hh.1).2
  rwa [hh.2] at this

/-- the exponent of a class in natural numbers (§1.6): with
`n_i = p_i + s_i − (2a′ + κ₀ + 3)`, `b^(n_i) < T^(e+f)` -/
theorem bn_lt_dy {b a e c f a' κ₀ T i : ℕ} (hb : 2 ≤ b) (hT : 1 ≤ T)
    (hac : a ≤ c + 1) (hef : e ≤ f) (hb5 : 5 * 2 ^ (a + c + 4) ≤ b)
    (hi : i ≤ Nat.log 2 (2 ^ a * T ^ e))
    (hn : 0 < Nat.clog b (2 * QD b a' i ^ 2) + Nat.clog b (2 * VD b c f κ₀ T i + 1)
      - (2 * a' + κ₀ + 3)) :
    b ^ (Nat.clog b (2 * QD b a' i ^ 2) + Nat.clog b (2 * VD b c f κ₀ T i + 1)
      - (2 * a' + κ₀ + 3)) < T ^ (e + f) := by
  set p := Nat.clog b (2 * QD b a' i ^ 2) with hpdef
  set s := Nat.clog b (2 * VD b c f κ₀ T i + 1) with hsdef
  set n := p + s - (2 * a' + κ₀ + 3) with hndef
  set x := VT b c f κ₀ T / 2 ^ i with hx
  have hT1 : 1 ≤ T ^ e := Nat.one_le_pow _ _ hT
  -- `2^i ≤ 2^a T^e ≤ V_T`
  have h2i : 2 ^ i ≤ 2 ^ a * T ^ e :=
    (Nat.pow_le_pow_right (by norm_num) hi).trans
      (Nat.pow_log_le_self 2 (Nat.mul_pos (pow_pos two_pos _) hT1).ne')
  have hVT : 2 ^ a * T ^ e ≤ VT b c f κ₀ T := by
    unfold VT
    have h1 : 2 ^ a ≤ 2 ^ (c + 1) := Nat.pow_le_pow_right (by norm_num) hac
    have h2 : T ^ e ≤ T ^ f := Nat.pow_le_pow_right hT hef
    have h3 : 1 ≤ b ^ κ₀ := Nat.one_le_pow _ _ (by omega)
    calc 2 ^ a * T ^ e = 2 ^ a * 1 * T ^ e := by ring
      _ ≤ 2 ^ (c + 1) * b ^ κ₀ * T ^ f := by gcongr
  have hx1 : 1 ≤ x := by
    rw [hx, Nat.one_le_div_iff (pow_pos two_pos _)]; exact h2i.trans hVT
  have hxi : x * 2 ^ i ≤ VT b c f κ₀ T := Nat.div_mul_le_self _ _
  have hQ : 1 ≤ QD b a' i := Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)
  have hp' : b ^ (p - 1) < 2 * QD b a' i ^ 2 := by
    have h2 : 1 < 2 * QD b a' i ^ 2 := by
      have := Nat.one_le_pow 2 _ hQ; omega
    have := Nat.pow_pred_clog_lt_self b h2
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hs' : b ^ (s - 1) < 2 * VD b c f κ₀ T i + 1 := by
    have := Nat.pow_pred_clog_lt_self b (by unfold VD; omega : 1 < 2 * VD b c f κ₀ T i + 1)
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hmul : b ^ (p - 1) * b ^ (s - 1)
      < (2 * QD b a' i ^ 2) * (2 * VD b c f κ₀ T i + 1) := Nat.mul_lt_mul'' hp' hs'
  have h8 : (2 * QD b a' i ^ 2) * (2 * VD b c f κ₀ T i + 1)
      ≤ 5 * 2 ^ (i + 3) * b ^ (2 * a') * VT b c f κ₀ T := by
    have h5 : 2 * VD b c f κ₀ T i + 1 ≤ 5 * x := by unfold VD; rw [← hx]; omega
    calc (2 * QD b a' i ^ 2) * (2 * VD b c f κ₀ T i + 1)
        ≤ (2 * QD b a' i ^ 2) * (5 * x) := Nat.mul_le_mul_left _ h5
      _ = 5 * 2 ^ (i + 3) * b ^ (2 * a') * (x * 2 ^ i) := by unfold QD; ring
      _ ≤ 5 * 2 ^ (i + 3) * b ^ (2 * a') * VT b c f κ₀ T := Nat.mul_le_mul_left _ hxi
  have h9 : 5 * 2 ^ (i + 3) * b ^ (2 * a') * VT b c f κ₀ T
      ≤ b ^ (2 * a' + κ₀ + 1) * T ^ (e + f) := by
    calc 5 * 2 ^ (i + 3) * b ^ (2 * a') * VT b c f κ₀ T
        = 5 * 2 ^ (c + 4) * b ^ (2 * a' + κ₀) * T ^ f * 2 ^ i := by unfold VT; ring
      _ ≤ 5 * 2 ^ (c + 4) * b ^ (2 * a' + κ₀) * T ^ f * (2 ^ a * T ^ e) :=
          Nat.mul_le_mul_left _ h2i
      _ = (5 * 2 ^ (a + c + 4)) * b ^ (2 * a' + κ₀) * T ^ (e + f) := by ring
      _ ≤ b * b ^ (2 * a' + κ₀) * T ^ (e + f) := by gcongr
      _ = b ^ (2 * a' + κ₀ + 1) * T ^ (e + f) := by ring
  have hexp : b ^ (n + (2 * a' + κ₀ + 1)) ≤ b ^ (p - 1) * b ^ (s - 1) := by
    rw [← pow_add]; exact Nat.pow_le_pow_right (by omega) (by omega)
  have h := lt_of_le_of_lt hexp (lt_of_lt_of_le hmul (h8.trans h9))
  have h' : b ^ (2 * a' + κ₀ + 1) * b ^ n < b ^ (2 * a' + κ₀ + 1) * T ^ (e + f) := by
    rw [← pow_add, Nat.add_comm (2 * a' + κ₀ + 1) n]; exact h
  exact Nat.lt_of_mul_lt_mul_left h'

/-- one class: `G^(p_i+s_i) ≤ G^c₀·X^(k−1)` for `T = X^k` (§1.6, pattern of `G_pow_low`) -/
theorem class_pow_le {b a e c f a' κ₀ k X i : ℕ} (hb : 2 ≤ b) (hk : 2 ≤ k) (hX : 1 ≤ X)
    (hK : (Real.log b + 4) ^ (k * (e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hac : a ≤ c + 1) (hef : e ≤ f) (hb5 : 5 * 2 ^ (a + c + 4) ≤ b)
    (hi : i ≤ Nat.log 2 (2 ^ a * (X ^ k) ^ e)) :
    (Real.log b + 4) ^ (Nat.clog b (2 * QD b a' i ^ 2) + Nat.clog b (2 * VD b c f κ₀ (X ^ k) i + 1))
      ≤ (Real.log b + 4) ^ (2 * a' + κ₀ + 3) * (X : ℝ) ^ (k - 1) := by
  set G := Real.log b + 4 with hGdef
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (by omega : 1 ≤ b)
  have hG1 : 1 ≤ G := by have := Real.log_nonneg hb1; linarith
  set N := Nat.clog b (2 * QD b a' i ^ 2) + Nat.clog b (2 * VD b c f κ₀ (X ^ k) i + 1) with hN
  set n := N - (2 * a' + κ₀ + 3) with hndef
  have hsplit : G ^ N ≤ G ^ (2 * a' + κ₀ + 3) * G ^ n := by
    rw [← pow_add]; exact pow_le_pow_right₀ hG1 (by omega)
  have hXR : (1 : ℝ) ≤ X := by exact_mod_cast hX
  have hGn : G ^ n ≤ (X : ℝ) ^ (k - 1) := by
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · rw [h0, pow_zero]; exact one_le_pow₀ hXR
    have hbn := bn_lt_dy (a' := a') (κ₀ := κ₀) hb (Nat.one_le_pow _ _ hX) hac hef hb5 hi hpos
    rw [← hN, ← hndef] at hbn
    have hbnR : (b : ℝ) ^ n < ((X : ℝ) ^ k) ^ (e + f) := by exact_mod_cast hbn
    have hlt : (G ^ n) ^ (k * (e + f)) < ((X : ℝ) ^ (k - 1)) ^ (k * (e + f)) := by
      calc (G ^ n) ^ (k * (e + f)) = (G ^ (k * (e + f))) ^ n := by
            rw [← pow_mul, ← pow_mul, mul_comm]
        _ ≤ ((b : ℝ) ^ (k - 1)) ^ n := pow_le_pow_left₀ (pow_nonneg (by linarith) _) hK n
        _ = ((b : ℝ) ^ n) ^ (k - 1) := by rw [← pow_mul, ← pow_mul, mul_comm]
        _ < (((X : ℝ) ^ k) ^ (e + f)) ^ (k - 1) :=
            pow_lt_pow_left₀ hbnR (by positivity) (by omega)
        _ = ((X : ℝ) ^ (k - 1)) ^ (k * (e + f)) := by
            simp only [← pow_mul]; congr 1; ring
    exact (lt_of_pow_lt_pow_left₀ _ (by positivity) hlt).le
  exact hsplit.trans (mul_le_mul_of_nonneg_left hGn (pow_nonneg (by linarith) _))

/-- The exponent of a class (BLUEPRINT-T §1.6 "The exponent", §3.3 `massD_le`): for `T = X^k`,
each class contributes at most `2b·G^c₀·X^(k−1)`. -/
theorem massD_le {b a e c f a' κ₀ k X : ℕ} (hb : 2 ≤ b) (hk : 2 ≤ k) (hX : 1 ≤ X)
    (hK : (Real.log b + 4) ^ (k * (e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hac : a ≤ c + 1) (hef : e ≤ f) (hb5 : 5 * 2 ^ (a + c + 4) ≤ b) :
    massD b a e c f a' κ₀ (X ^ k)
      ≤ ((Nat.log 2 (2 ^ a * (X ^ k) ^ e) + 1 : ℕ) : ℝ)
        * (2 * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3) * (X : ℝ) ^ (k - 1)) := by
  unfold massD
  refine le_trans (Finset.sum_le_sum (g := fun _ => 2 * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3)
      * (X : ℝ) ^ (k - 1)) fun i hi => ?_) (le_of_eq ?_)
  swap
  · rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hi' : i ≤ Nat.log 2 (2 ^ a * (X ^ k) ^ e) := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
  have h2b : (0 : ℝ) ≤ 2 * b := by positivity
  calc 2 * (b : ℝ) * (Real.log b + 4) ^ (Nat.clog b (2 * QD b a' i ^ 2)
          + Nat.clog b (2 * VD b c f κ₀ (X ^ k) i + 1))
      ≤ 2 * (b : ℝ) * ((Real.log b + 4) ^ (2 * a' + κ₀ + 3) * (X : ℝ) ^ (k - 1)) :=
        mul_le_mul_of_nonneg_left (class_pow_le hb hk hX hK hac hef hb5 hi') h2b
    _ = _ := by ring

end DigitSum
