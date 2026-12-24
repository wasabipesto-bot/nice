import R10X6LemR

/-!
# Round 10, leg L11, part 2 (`R10E4Count`): a good pair from Lemma R (F §2.4)

I(α * (t * (t - 1) / 2) + β * t + γ) % Phe main term of Lemma R beats `(√P + 8)·T₁T₂T₃`, there is a pair `(t, p)` inside both supports with
`Q(t) ≡ c + p·s (mod P)`, positive third weight, and `2 ≤ Q(t) mod P ≤ P − 3`: the four bad residues carry at
most eight pairs (a quadratic has at most two roots on a range shorter than `P`, the progression one), each of
weight at most `T₁T₂T₃`. Helpers carry the prefix `e4_`.
-/

namespace F12S.R10

open Real Finset

/-- the periodised third weight of Lemma R, verbatim -/
noncomputable def e4_w3 (M T : ℕ) (y₀ y : ℤ) : ℝ :=
  ∑ y' ∈ Finset.Icc (y₀ - T) (y₀ + T),
    if (y' - y) % (M : ℤ) = 0 then max 0 ((T : ℝ) - |((y' - y₀ : ℤ) : ℝ)|) else 0

lemma e4_w3_eq {M : ℕ} (T : ℕ) (y₀ y : ℤ) : e4_w3 M T y₀ y = x6_W M T y₀ (y : ZMod M) := by
  simp only [e4_w3, x6_W, x6_tri, x6_cond, Int.cast_sub]

lemma e4_w3_nonneg {M : ℕ} (T : ℕ) (y₀ y : ℤ) : 0 ≤ e4_w3 M T y₀ y := by
  unfold e4_w3
  refine Finset.sum_nonneg (fun y' _ => ?_)
  split_ifs
  · exact le_max_left _ _
  · exact le_rfl

lemma e4_W_le {M : ℕ} [NeZero M] (T : ℕ) (hT : T ≤ M) (y₀ : ℤ) (z : ZMod M) : x6_W M T y₀ z ≤ T := by
  have hMpos : (0 : ℝ) < M := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne M)
  have h1 : ‖(x6_W M T y₀ z : ℂ)‖ ≤ T := by
    rw [x6_Wexp, norm_mul]
    have hn : ‖(1 : ℂ) / M‖ = 1 / M := by simp
    rw [hn]
    calc 1 / (M : ℝ) * ‖∑ r : ZMod M, ZMod.stdAddChar (-(r * z)) * x6_K M T y₀ r‖
        ≤ 1 / M * ∑ r : ZMod M, ‖x6_K M T y₀ r‖ := by
          gcongr
          refine (norm_sum_le _ _).trans (le_of_eq (Finset.sum_congr rfl (fun r _ => ?_)))
          rw [norm_mul, x6_norm, one_mul]
      _ = T := by rw [x6_l1 T hT y₀]; field_simp
  rw [Complex.norm_real, Real.norm_eq_abs] at h1
  exact (le_abs_self _).trans h1

lemma e4_w3_le {M : ℕ} [NeZero M] (T : ℕ) (hT : T ≤ M) (y₀ y : ℤ) : e4_w3 M T y₀ y ≤ T := by
  rw [e4_w3_eq]; exact e4_W_le T hT y₀ _

lemma e4_tri_le (T : ℕ) (c₀ t : ℤ) : x6_tri T c₀ t ≤ T := by
  unfold x6_tri
  exact max_le (Nat.cast_nonneg _) (by linarith [abs_nonneg ((t - c₀ : ℤ) : ℝ)])

lemma e4_tri_nonneg (T : ℕ) (c₀ t : ℤ) : 0 ≤ x6_tri T c₀ t := le_max_left _ _

lemma e4_tri_pos {T : ℕ} {c₀ t : ℤ} (h : 0 < x6_tri T c₀ t) : |t - c₀| < T := by
  unfold x6_tri at h
  have h' : 0 < (T : ℝ) - |((t - c₀ : ℤ) : ℝ)| := by
    rcases max_cases 0 ((T : ℝ) - |((t - c₀ : ℤ) : ℝ)|) with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith
  have : (|t - c₀| : ℝ) < T := by push_cast at h' ⊢; linarith
  exact_mod_cast this

/-- a quadratic has at most two roots modulo `P` on a range shorter than `P` -/
lemma e4_roots {P : ℕ} (hP : P.Prime) {α β γ : ℤ} (hα : ¬ (P : ℤ) ∣ α) {T : ℕ} (hT : 2 * T < P)
    (t₀ z : ℤ) :
    ((Icc (t₀ - T) (t₀ + T)).filter
      (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = z)).card ≤ 2 := by
  have hPz : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
  have key : ∀ t t' : ℤ, t₀ - T ≤ t → t ≤ t₀ + T → t₀ - T ≤ t' → t' ≤ t₀ + T → t ≠ t' →
      (α * (t * (t - 1) / 2) + β * t + γ) % P = (α * (t' * (t' - 1) / 2) + β * t' + γ) % P →
      (P : ℤ) ∣ α * (t + t' - 1) + 2 * β := by
    intro t t' ht ht' hu hu' hne heq
    have hd : (P : ℤ) ∣ (α * (t * (t - 1) / 2) + β * t + γ) - (α * (t' * (t' - 1) / 2) + β * t' + γ) :=
      (show Int.ModEq (P : ℤ) _ _ from heq).symm.dvd
    have h2t : t * (t - 1) / 2 * 2 = t * (t - 1) :=
      Int.ediv_mul_cancel (even_iff_two_dvd.mp (Int.even_mul_pred_self t))
    have h2t' : t' * (t' - 1) / 2 * 2 = t' * (t' - 1) :=
      Int.ediv_mul_cancel (even_iff_two_dvd.mp (Int.even_mul_pred_self t'))
    have e2 : 2 * ((α * (t * (t - 1) / 2) + β * t + γ) - (α * (t' * (t' - 1) / 2) + β * t' + γ)) =
        (t - t') * (α * (t + t' - 1) + 2 * β) := by
      linear_combination α * h2t - α * h2t'
    have hd2 : (P : ℤ) ∣ (t - t') * (α * (t + t' - 1) + 2 * β) := e2 ▸ dvd_mul_of_dvd_right hd 2
    rcases hPz.dvd_or_dvd hd2 with h | h
    · exfalso
      have := Int.eq_zero_of_abs_lt_dvd h (by rw [abs_lt]; constructor <;> omega)
      omega
    · exact h
  by_contra hc
  push_neg at hc
  obtain ⟨t1, h1, t2, h2, t3, h3, h12, h13, h23⟩ := Finset.two_lt_card.mp hc
  simp only [mem_filter, mem_Icc] at h1 h2 h3
  have k1 := key t1 t2 h1.1.1 h1.1.2 h2.1.1 h2.1.2 h12 (h1.2.trans h2.2.symm)
  have k2 := key t1 t3 h1.1.1 h1.1.2 h3.1.1 h3.1.2 h13 (h1.2.trans h3.2.symm)
  have h4 : (P : ℤ) ∣ α * (t2 - t3) := by
    have := dvd_sub k1 k2
    convert this using 1; ring
  rcases hPz.dvd_or_dvd h4 with h | h
  · exact hα h
  · have := Int.eq_zero_of_abs_lt_dvd h (by rw [abs_lt]; constructor <;> omega)
    exact h23 (by omega)

/-- the progression `c + p·s` hits a residue at most once on a range shorter than `P` -/
lemma e4_puniq {P : ℕ} (hP : P.Prime) {s : ℤ} (hs : ¬ (P : ℤ) ∣ s) {T : ℕ} (hT : 2 * T < P)
    (p₀ w c : ℤ) :
    ((Icc (p₀ - T) (p₀ + T)).filter (fun p => (w - c - p * s) % P = 0)).card ≤ 1 := by
  have hPz : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
  rw [Finset.card_le_one]
  intro p hp p' hp'
  simp only [mem_filter, mem_Icc] at hp hp'
  have h1 : (P : ℤ) ∣ w - c - p * s := Int.dvd_of_emod_eq_zero hp.2
  have h2 : (P : ℤ) ∣ w - c - p' * s := Int.dvd_of_emod_eq_zero hp'.2
  have h3 : (P : ℤ) ∣ (p' - p) * s := by
    have := dvd_sub h1 h2
    convert this using 1; ring
  rcases hPz.dvd_or_dvd h3 with h | h
  · have := Int.eq_zero_of_abs_lt_dvd h (by rw [abs_lt]; constructor <;> omega)
    omega
  · exact absurd h hs

/-- the bad residues `0, 1, P − 2, P − 1` carry at most eight values of `t` -/
lemma e4_bad {P : ℕ} (hP : P.Prime) {α β γ : ℤ} (hα : ¬ (P : ℤ) ∣ α) {T : ℕ} (hT : 2 * T < P) (t₀ : ℤ) :
    ((Icc (t₀ - T) (t₀ + T)).filter (fun t => ¬ (2 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P ∧
      (α * (t * (t - 1) / 2) + β * t + γ) % P ≤ P - 3))).card ≤ 8 := by
  have hP' : (0 : ℤ) < P := by exact_mod_cast hP.pos
  have r0 := e4_roots (β := β) (γ := γ) hP hα hT t₀ 0
  have r1 := e4_roots (β := β) (γ := γ) hP hα hT t₀ 1
  have r2 := e4_roots (β := β) (γ := γ) hP hα hT t₀ (P - 2)
  have r3 := e4_roots (β := β) (γ := γ) hP hα hT t₀ (P - 1)
  have hsub : (Icc (t₀ - T) (t₀ + T)).filter (fun t => ¬ (2 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P ∧ (α * (t * (t - 1) / 2) + β * t + γ) % P ≤ P - 3)) ⊆
      (((Icc (t₀ - T) (t₀ + T)).filter (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = 0) ∪
        (Icc (t₀ - T) (t₀ + T)).filter (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = 1)) ∪
        (Icc (t₀ - T) (t₀ + T)).filter (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = P - 2)) ∪
        (Icc (t₀ - T) (t₀ + T)).filter (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = P - 1) := by
    intro t ht
    simp only [mem_filter, mem_union, mem_Icc] at ht ⊢
    have h0 : 0 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P := Int.emod_nonneg _ hP'.ne'
    have h1 : (α * (t * (t - 1) / 2) + β * t + γ) % P < P := Int.emod_lt_of_pos _ hP'
    omega
  refine (Finset.card_le_card hsub).trans ?_
  refine (Finset.card_union_le _ _).trans ?_
  have a1 := Finset.card_union_le ((Icc (t₀ - T) (t₀ + T)).filter (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = 0) ∪
        (Icc (t₀ - T) (t₀ + T)).filter (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = 1))
    ((Icc (t₀ - T) (t₀ + T)).filter (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = P - 2))
  have a2 := Finset.card_union_le ((Icc (t₀ - T) (t₀ + T)).filter (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = 0))
        ((Icc (t₀ - T) (t₀ + T)).filter (fun t => (α * (t * (t - 1) / 2) + β * t + γ) % P = 1))
  omega

/-- a good pair from Lemma R -/
theorem e4_pair {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) {α β γ s c : ℤ} (hα : ¬ (P : ℤ) ∣ α)
    (hs : ¬ (P : ℤ) ∣ s) {T₁ T₂ T₃ : ℕ} (h1 : 1 ≤ T₁) (h1' : 2 * T₁ < P) (h2 : 1 ≤ T₂) (h2' : 2 * T₂ < P)
    (h3 : 1 ≤ T₃) (h3' : T₃ ≤ P) (t₀ p₀ y₀ : ℤ)
    (hmain : (√(P : ℝ) + 8) * T₁ * T₂ * T₃ < ((T₁ : ℝ) ^ 2 / P) *
      ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂), x6_tri T₂ p₀ p * e4_w3 P T₃ y₀ (c + p * s)) :
    ∃ t p : ℤ, |t - t₀| < T₁ ∧ |p - p₀| < T₂ ∧
      0 < e4_w3 P T₃ y₀ (α * (t * (t - 1) / 2) + β * t + γ) ∧
      (α * (t * (t - 1) / 2) + β * t + γ - c - p * s) % P = 0 ∧
      2 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P ∧ (α * (t * (t - 1) / 2) + β * t + γ) % P ≤ P - 3 := by
  haveI : NeZero P := ⟨hP.ne_zero⟩
  have key : |(∑ t ∈ Icc (t₀ - T₁) (t₀ + T₁), ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂),
        if (α * (t * (t - 1) / 2) + β * t + γ - c - p * s) % (P : ℤ) = 0 then
          x6_tri T₁ t₀ t * x6_tri T₂ p₀ p * e4_w3 P T₃ y₀ (α * (t * (t - 1) / 2) + β * t + γ) else 0) -
      ((T₁ : ℝ) ^ 2 / P) * ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂), x6_tri T₂ p₀ p * e4_w3 P T₃ y₀ (c + p * s)| ≤
      √(P : ℝ) * T₁ * T₂ * T₃ :=
    lemmaR hP hP2 hα hs h1 (by omega) h2 (by omega) h3 h3' t₀ p₀ y₀
  by_contra hno
  push_neg at hno
  set K : ℝ := (T₁ : ℝ) * T₂ * T₃ with hK
  have hK0 : 0 ≤ K := by positivity
  -- each term is at most `K` on a bad `t` with a matching `p`, and `0` otherwise
  have hterm : ∀ t ∈ Icc (t₀ - T₁) (t₀ + T₁), ∀ p ∈ Icc (p₀ - T₂) (p₀ + T₂),
      (if (α * (t * (t - 1) / 2) + β * t + γ - c - p * s) % (P : ℤ) = 0 then
          x6_tri T₁ t₀ t * x6_tri T₂ p₀ p * e4_w3 P T₃ y₀ (α * (t * (t - 1) / 2) + β * t + γ) else 0) ≤
      if ¬ (2 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P ∧ (α * (t * (t - 1) / 2) + β * t + γ) % P ≤ P - 3)
      then (if (α * (t * (t - 1) / 2) + β * t + γ - c - p * s) % (P : ℤ) = 0 then K else 0) else 0 := by
    intro t _ p _
    have w1 := e4_tri_nonneg T₁ t₀ t
    have w2 := e4_tri_nonneg T₂ p₀ p
    have w3 := e4_w3_nonneg (M := P) T₃ y₀ (α * (t * (t - 1) / 2) + β * t + γ)
    have u1 := e4_tri_le T₁ t₀ t
    have u2 := e4_tri_le T₂ p₀ p
    have u3 := e4_w3_le (M := P) T₃ h3' y₀ (α * (t * (t - 1) / 2) + β * t + γ)
    have hprod : x6_tri T₁ t₀ t * x6_tri T₂ p₀ p * e4_w3 P T₃ y₀ (α * (t * (t - 1) / 2) + β * t + γ) ≤ K := by
      rw [hK]
      exact mul_le_mul (mul_le_mul u1 u2 w2 (Nat.cast_nonneg _)) u3 w3 (by positivity)
    have hprod0 : 0 ≤ x6_tri T₁ t₀ t * x6_tri T₂ p₀ p * e4_w3 P T₃ y₀ (α * (t * (t - 1) / 2) + β * t + γ) :=
      mul_nonneg (mul_nonneg w1 w2) w3
    by_cases hc : (α * (t * (t - 1) / 2) + β * t + γ - c - p * s) % (P : ℤ) = 0
    · rw [if_pos hc]
      by_cases hb : ¬ (2 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P ∧
          (α * (t * (t - 1) / 2) + β * t + γ) % P ≤ P - 3)
      · rw [if_pos hb, if_pos hc]; exact hprod
      · rw [if_neg hb]
        push_neg at hb
        -- a good residue: some weight vanishes
        by_contra hpos
        push_neg at hpos
        have hp1 : 0 < x6_tri T₁ t₀ t := by
          rcases w1.lt_or_eq with h | h
          · exact h
          · rw [← h] at hpos; simp at hpos
        have hp2 : 0 < x6_tri T₂ p₀ p := by
          rcases w2.lt_or_eq with h | h
          · exact h
          · rw [← h] at hpos; simp at hpos
        have hp3 : 0 < e4_w3 P T₃ y₀ (α * (t * (t - 1) / 2) + β * t + γ) := by
          rcases w3.lt_or_eq with h | h
          · exact h
          · rw [← h] at hpos; simp at hpos
        have := hno t p (e4_tri_pos hp1) (e4_tri_pos hp2) hp3 hc hb.1
        omega
    · rw [if_neg hc]
      split_ifs <;> simp [hK0]
  have hcount : (∑ t ∈ Icc (t₀ - T₁) (t₀ + T₁), ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂),
        if (α * (t * (t - 1) / 2) + β * t + γ - c - p * s) % (P : ℤ) = 0 then
          x6_tri T₁ t₀ t * x6_tri T₂ p₀ p * e4_w3 P T₃ y₀ (α * (t * (t - 1) / 2) + β * t + γ) else 0) ≤
      8 * K := by
    calc _ ≤ ∑ t ∈ Icc (t₀ - T₁) (t₀ + T₁), ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂),
          (if ¬ (2 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P ∧
            (α * (t * (t - 1) / 2) + β * t + γ) % P ≤ P - 3)
          then (if (α * (t * (t - 1) / 2) + β * t + γ - c - p * s) % (P : ℤ) = 0 then K else 0) else 0) :=
          Finset.sum_le_sum (fun t ht => Finset.sum_le_sum (fun p hp => hterm t ht p hp))
      _ ≤ ∑ t ∈ Icc (t₀ - T₁) (t₀ + T₁),
          (if ¬ (2 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P ∧
            (α * (t * (t - 1) / 2) + β * t + γ) % P ≤ P - 3) then K else 0) := by
          refine Finset.sum_le_sum (fun t _ => ?_)
          by_cases hb : (2 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P ∧
            (α * (t * (t - 1) / 2) + β * t + γ) % P ≤ P - 3)
          · simp [hb]
          · simp only [hb, not_false_eq_true, if_true]
            rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
            have := e4_puniq hP hs h2' p₀ (α * (t * (t - 1) / 2) + β * t + γ) c
            have h' : ((((Icc (p₀ - T₂) (p₀ + T₂)).filter
                (fun p => (α * (t * (t - 1) / 2) + β * t + γ - c - p * s) % (P : ℤ) = 0)).card : ℕ) : ℝ) ≤ 1 := by
              exact_mod_cast this
            nlinarith
      _ = K * (((Icc (t₀ - T₁) (t₀ + T₁)).filter (fun t => ¬ (2 ≤ (α * (t * (t - 1) / 2) + β * t + γ) % P ∧
            (α * (t * (t - 1) / 2) + β * t + γ) % P ≤ P - 3))).card : ℝ) := by
          rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_comm]
      _ ≤ K * 8 := by
          gcongr
          exact_mod_cast e4_bad hP hα h1' t₀
      _ = 8 * K := by ring
  have hk := (abs_le.mp key).1
  have : (√(P : ℝ) + 8) * T₁ * T₂ * T₃ = √(P : ℝ) * T₁ * T₂ * T₃ + 8 * K := by rw [hK]; ring
  linarith

end F12S.R10
