import Edge.EquiK
import Edge.Bonf

/-! # Edge.Occupancy: the moment lemma and the law of large numbers on a fibre (BLUEPRINT-E §1.4, §5.7)

Proved (scratch `Try2`, `Try3`, `Try4`, `Try8`, `Final`) and `binom_moment` (M3, runner EB). -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-- E1 summed over the `#U ^ #J` patterns with values in `U` -/
theorem count_in_set {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b j ρ σ s T n₀ G) {J : Finset (ℕ × ℕ)} (hJG : J ⊆ G) (hJ : J.card ≤ j)
    {U : Finset ℕ} (hU : U ⊆ range b) :
    |(((range (b ^ T)).filter (fun x => ∀ p ∈ J, dg b p (n₀ + x * b ^ s) ∈ U)).card : ℝ)
        - (b : ℝ) ^ T * ((U.card : ℝ) / b) ^ J.card|
      ≤ (b : ℝ) ^ T * ((U.card : ℝ) / b) ^ J.card * (2 / (b : ℝ) ^ ρ) := by
  classical
  obtain ⟨hpos, hT, hn₀⟩ := hG
  have hbpos : (0 : ℝ) < b := by
    have : 0 < b := lt_of_lt_of_le (by positivity) hb
    exact_mod_cast this
  set W : Finset (J → ℕ) := Fintype.piFinset (fun _ : J => U) with hW
  have hWcard : W.card = U.card ^ J.card := by
    rw [hW, Fintype.card_piFinset]; simp
  set ext : (J → ℕ) → ℕ × ℕ → ℕ := fun w p => if h : p ∈ J then w ⟨p, h⟩ else 0 with hext
  have hfib : ((range (b ^ T)).filter (fun x => ∀ p ∈ J, dg b p (n₀ + x * b ^ s) ∈ U)).card
      = ∑ w ∈ W, ((range (b ^ T)).filter
          (fun x => ∀ p ∈ J, (n₀ + x * b ^ s) ^ p.1 / b ^ p.2 % b = ext w p)).card := by
    rw [Finset.card_eq_sum_card_fiberwise
      (f := fun x => (fun p : J => dg b p.1 (n₀ + x * b ^ s))) (t := W)]
    · refine sum_congr rfl (fun w hw => ?_)
      congr 1
      ext x
      simp only [mem_filter, mem_range]
      constructor
      · rintro ⟨⟨hx, _⟩, hf⟩
        refine ⟨hx, fun p hp => ?_⟩
        simp only [hext, dif_pos hp, ← hf]; rfl
      · rintro ⟨hx, hf⟩
        refine ⟨⟨hx, fun p hp => ?_⟩, ?_⟩
        · have := hf p hp
          simp only [hext, dif_pos hp] at this
          unfold dg; rw [this]
          exact Fintype.mem_piFinset.1 hw ⟨p, hp⟩
        · funext p
          have := hf p.1 p.2
          simp only [hext, dif_pos p.2] at this
          unfold dg; exact this
    · intro x hx
      have hx' := Finset.mem_coe.1 hx
      exact Finset.mem_coe.2 (Fintype.mem_piFinset.2 (fun p => (mem_filter.1 hx').2 p.1 p.2))
  have hE : ∀ w ∈ W, |(((range (b ^ T)).filter
        (fun x => ∀ p ∈ J, (n₀ + x * b ^ s) ^ p.1 / b ^ p.2 % b = ext w p)).card : ℝ)
      - (b : ℝ) ^ T / (b : ℝ) ^ J.card| ≤ 2 * (b : ℝ) ^ T / (b : ℝ) ^ (J.card + ρ) := by
    intro w hw
    refine E1 hb j ρ σ J hJ (fun p hp => (hpos p (hJG hp)).1) (fun p hp => (hpos p (hJG hp)).2.1)
      (fun p hp => (hpos p (hJG hp)).2.2.1) (fun p hp => (hpos p (hJG hp)).2.2.2.1)
      (fun p hp => (hpos p (hJG hp)).2.2.2.2) hT hn₀ (ext w) (fun p hp => ?_)
    simp only [hext, dif_pos hp]
    exact mem_range.1 (hU (Fintype.mem_piFinset.1 hw ⟨p, hp⟩))
  rw [hfib]
  push_cast
  have e1 : (b : ℝ) ^ T * ((U.card : ℝ) / b) ^ J.card
      = ∑ w ∈ W, (b : ℝ) ^ T / (b : ℝ) ^ J.card := by
    rw [sum_const, hWcard, nsmul_eq_mul]; push_cast; rw [div_pow]; ring
  have e2 : (b : ℝ) ^ T * ((U.card : ℝ) / b) ^ J.card * (2 / (b : ℝ) ^ ρ)
      = ∑ w ∈ W, 2 * (b : ℝ) ^ T / (b : ℝ) ^ (J.card + ρ) := by
    rw [sum_const, hWcard, nsmul_eq_mul]; push_cast; rw [div_pow, pow_add]; field_simp
  rw [e2, e1, ← sum_sub_distrib]
  exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum hE)

/-- **the moment lemma** (E-D2): the number of `x` whose middle digits avoid the set `U` of values -/
theorem count_avoid {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) (hρ : 1 ≤ ρ) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b j ρ σ s T n₀ G) {U : Finset ℕ} (hU : U ⊆ range b) {K : ℕ} (hK : K ≤ j) :
    |(((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ)
        - (b : ℝ) ^ T * (1 - (U.card : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (2 / (b : ℝ) ^ ρ * (1 + (U.card : ℝ) / b) ^ G.card
          + 3 * (G.card.choose K : ℝ) * ((U.card : ℝ) / b) ^ K) := by
  classical
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hb2R : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r = (U.card : ℝ) / b := ⟨_, rfl⟩
  rw [← hr]
  have hr0 : 0 ≤ r := by rw [hr]; positivity
  have hr1 : r ≤ 1 := by
    rw [hr, div_le_one hbpos]
    have := card_le_card hU
    rw [card_range] at this
    exact_mod_cast this
  obtain ⟨ε, hε⟩ : ∃ ε : ℝ, ε = 2 / (b : ℝ) ^ ρ := ⟨_, rfl⟩
  rw [← hε]
  have hε0 : 0 ≤ ε := by rw [hε]; positivity
  have hε1 : ε ≤ 1 := by
    rw [hε, div_le_one (by positivity)]
    calc (2 : ℝ) ≤ b := hb2R
      _ = (b : ℝ) ^ 1 := (pow_one _).symm
      _ ≤ (b : ℝ) ^ ρ := pow_le_pow_right₀ (by linarith) hρ
  obtain ⟨X, hX⟩ : ∃ X : ℝ, X = (b : ℝ) ^ T := ⟨_, rfl⟩
  rw [← hX]
  have hX0 : 0 ≤ X := by rw [hX]; positivity
  obtain ⟨a, ha⟩ : ∃ a : ℕ → ℕ × ℕ → ℝ,
      a = fun x p => if dg b p (n₀ + x * b ^ s) ∈ U then (1 : ℝ) else 0 := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N : Finset (ℕ × ℕ) → ℝ, N = fun J =>
      (((range (b ^ T)).filter (fun x => ∀ p ∈ J, dg b p (n₀ + x * b ^ s) ∈ U)).card : ℝ) := ⟨_, rfl⟩
  have ha01 : ∀ x p, 0 ≤ a x p ∧ a x p ≤ 1 := by
    intro x p; rw [ha]; dsimp only; split_ifs <;> norm_num
  have hN' : ∀ J, ∑ x ∈ range (b ^ T), ∏ p ∈ J, a x p = N J := by
    intro J
    rw [ha, hN]
    simp only [prod_boole, card_filter, Nat.cast_sum, Nat.cast_ite, Nat.cast_one, Nat.cast_zero]
  have hA : (((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ)
      = ∑ x ∈ range (b ^ T), ∏ p ∈ G, (1 - a x p) := by
    rw [card_filter, Nat.cast_sum]
    refine sum_congr rfl (fun x _ => ?_)
    by_cases h : ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U
    · rw [ite_cond_eq_true _ _ (eq_true h), Nat.cast_one]
      symm; apply prod_eq_one; intro p hp
      rw [ha]; simp [h p hp]
    · rw [ite_cond_eq_false _ _ (eq_false h), Nat.cast_zero]
      push Not at h
      obtain ⟨p, hp, hpU⟩ := h
      symm; apply prod_eq_zero hp
      rw [ha]; simp [hpU]
  rw [hA]
  -- Bonferroni on the fibre, summed over `x`
  have h45 : |∑ x ∈ range (b ^ T), ∏ p ∈ G, (1 - a x p)
      - ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * N J|
      ≤ ∑ J ∈ G.powersetCard K, N J := by
    have e1 : ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * N J
        = ∑ x ∈ range (b ^ T), ∑ J ∈ G.powerset.filter (fun J => J.card < K),
            (-1 : ℝ) ^ J.card * ∏ p ∈ J, a x p := by
      rw [sum_comm]
      refine sum_congr rfl (fun J _ => ?_)
      rw [← mul_sum, hN']
    have e2 : ∑ J ∈ G.powersetCard K, N J
        = ∑ x ∈ range (b ^ T), ∑ J ∈ G.powersetCard K, ∏ p ∈ J, a x p := by
      rw [sum_comm]
      exact sum_congr rfl (fun J _ => (hN' J).symm)
    rw [e1, e2, ← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum (fun x _ => ?_))
    exact prod_one_sub_bonf G (a x) (fun p _ => (ha01 x p).1) (fun p _ => (ha01 x p).2) K
  -- Bonferroni for the model
  have h6 : |(1 - r) ^ G.card
      - ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * r ^ J.card|
      ≤ (G.card.choose K : ℝ) * r ^ K := by
    have h := prod_one_sub_bonf G (fun _ => r) (fun _ _ => hr0) (fun _ _ => hr1) K
    simp only [prod_const] at h
    refine h.trans (le_of_eq ?_)
    rw [sum_congr rfl (fun J hJ => by rw [(mem_powersetCard.1 hJ).2]), sum_const, card_powersetCard,
      nsmul_eq_mul]
  -- E1 on every set of at most `K` positions
  have h7 : ∀ J ∈ G.powerset, J.card ≤ K → |N J - X * r ^ J.card| ≤ X * r ^ J.card * ε := by
    intro J hJ hJK
    rw [hN, hX, hr, hε]
    exact count_in_set hb hG (mem_powerset.1 hJ) (hJK.trans hK) hU
  have hS : |∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * N J
      - X * ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * r ^ J.card|
      ≤ X * ε * (1 + r) ^ G.card := by
    rw [mul_sum, ← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    have hle : ∀ J ∈ G.powerset.filter (fun J => J.card < K),
        |(-1 : ℝ) ^ J.card * N J - X * ((-1 : ℝ) ^ J.card * r ^ J.card)| ≤ X * ε * r ^ J.card := by
      intro J hJ
      obtain ⟨hJ1, hJ2⟩ := mem_filter.1 hJ
      have e : (-1 : ℝ) ^ J.card * N J - X * ((-1 : ℝ) ^ J.card * r ^ J.card)
          = (-1 : ℝ) ^ J.card * (N J - X * r ^ J.card) := by ring
      rw [e, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
      refine (h7 J hJ1 hJ2.le).trans (le_of_eq (by ring))
    refine (sum_le_sum hle).trans ?_
    rw [← mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (mul_nonneg hX0 hε0)
    calc ∑ J ∈ G.powerset.filter (fun J => J.card < K), r ^ J.card
        ≤ ∑ J ∈ G.powerset, r ^ J.card :=
          sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun J _ _ => pow_nonneg hr0 _)
      _ = (1 + r) ^ G.card := by
          have := Finset.sum_pow_mul_eq_add_pow r (1 : ℝ) G
          simp only [one_pow, mul_one] at this
          rw [this, add_comm]
  have hK2 : ∑ J ∈ G.powersetCard K, N J ≤ 2 * ((G.card.choose K : ℝ) * (X * r ^ K)) := by
    have hle : ∀ J ∈ G.powersetCard K, N J ≤ 2 * (X * r ^ K) := by
      intro J hJ
      obtain ⟨hJ1, hJ2⟩ := mem_powersetCard.1 hJ
      have h := (abs_le.1 (h7 J (mem_powerset.2 hJ1) hJ2.le)).2
      rw [hJ2] at h
      have hXr : 0 ≤ X * r ^ K := mul_nonneg hX0 (pow_nonneg hr0 _)
      nlinarith
    refine (sum_le_sum hle).trans (le_of_eq ?_)
    rw [sum_const, card_powersetCard, nsmul_eq_mul]; ring
  have h6X : |X * (1 - r) ^ G.card
      - X * ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * r ^ J.card|
      ≤ X * ((G.card.choose K : ℝ) * r ^ K) := by
    rw [← mul_sub, abs_mul, abs_of_nonneg hX0]
    exact mul_le_mul_of_nonneg_left h6 hX0
  have a1 := abs_le.1 h45
  have a2 := abs_le.1 hS
  have a3 := abs_le.1 h6X
  rw [abs_le]
  constructor <;> nlinarith [a1.1, a1.2, a2.1, a2.2, a3.1, a3.2, hK2]

/-- binomial moments of the number of missing values, every order `q` (E2 for `A = {0}`) -/
theorem binom_moment {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) (hρ : 1 ≤ ρ) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b j ρ σ s T n₀ G) {K : ℕ} (hK : K ≤ j) (q : ℕ) :
    |∑ x ∈ range (b ^ T), ((missing b G (n₀ + x * b ^ s)).choose q : ℝ)
        - (b : ℝ) ^ T * (b.choose q : ℝ) * (1 - (q : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (b.choose q : ℝ) * (2 / (b : ℝ) ^ ρ * (1 + (q : ℝ) / b) ^ G.card
          + 3 * (G.card.choose K : ℝ) * ((q : ℝ) / b) ^ K) := by
  classical
  have hcount : ∀ x, ((missing b G (n₀ + x * b ^ s)).choose q : ℝ)
      = ∑ U ∈ (range b).powersetCard q,
          (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U then (1 : ℝ) else 0) := by
    intro x
    unfold missing
    rw [Conj6.powersetCard_filter_card, card_filter, Nat.cast_sum]
    refine sum_congr rfl (fun U _ => ?_)
    have hiff : (∀ v ∈ U, ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ≠ v)
        ↔ (∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U) :=
      ⟨fun h p hp hU => h _ hU p hp rfl, fun h v hv p hp e => h p hp (e ▸ hv)⟩
    by_cases h : ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U
    · rw [if_pos (hiff.2 h), if_pos h, Nat.cast_one]
    · rw [if_neg (fun h2 => h (hiff.1 h2)), if_neg h, Nat.cast_zero]
  have hsum : ∑ x ∈ range (b ^ T), ((missing b G (n₀ + x * b ^ s)).choose q : ℝ)
      = ∑ U ∈ (range b).powersetCard q,
          (((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ) := by
    rw [sum_congr rfl (fun x _ => hcount x), sum_comm]
    refine sum_congr rfl (fun U _ => ?_)
    rw [card_filter, Nat.cast_sum]
    refine sum_congr rfl (fun x _ => ?_)
    split_ifs <;> simp
  have hmodel : (b : ℝ) ^ T * (b.choose q : ℝ) * (1 - (q : ℝ) / b) ^ G.card
      = ∑ U ∈ (range b).powersetCard q, (b : ℝ) ^ T * (1 - (q : ℝ) / b) ^ G.card := by
    rw [sum_const, card_powersetCard, card_range, nsmul_eq_mul]; ring
  have herr : (b : ℝ) ^ T * (b.choose q : ℝ) * (2 / (b : ℝ) ^ ρ * (1 + (q : ℝ) / b) ^ G.card
          + 3 * (G.card.choose K : ℝ) * ((q : ℝ) / b) ^ K)
      = ∑ U ∈ (range b).powersetCard q, (b : ℝ) ^ T * (2 / (b : ℝ) ^ ρ * (1 + (q : ℝ) / b) ^ G.card
          + 3 * (G.card.choose K : ℝ) * ((q : ℝ) / b) ^ K) := by
    rw [sum_const, card_powersetCard, card_range, nsmul_eq_mul]; ring
  rw [hsum, hmodel, herr, ← sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun U hU => ?_)
  obtain ⟨hUs, hUc⟩ := mem_powersetCard.1 hU
  have h := count_avoid hb hρ hG hUs hK
  rw [hUc] at h
  exact h

theorem one_add_pow_le {b g q : ℕ} (hb : 2 ≤ b) (hg : g ≤ b) (hq : q ≤ 2) :
    (1 + (q : ℝ) / b) ^ g ≤ 9 := by
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hq0 : (0 : ℝ) ≤ (q : ℝ) / b := by positivity
  have h1 : 1 + (q : ℝ) / b ≤ Real.exp ((q : ℝ) / b) := by
    have := Real.add_one_le_exp ((q : ℝ) / b); linarith
  have h2 : (1 + (q : ℝ) / b) ^ g ≤ Real.exp ((g : ℝ) * ((q : ℝ) / b)) := by
    calc (1 + (q : ℝ) / b) ^ g ≤ (Real.exp ((q : ℝ) / b)) ^ g :=
          pow_le_pow_left₀ (by positivity) h1 g
      _ = Real.exp ((g : ℝ) * ((q : ℝ) / b)) := by rw [← Real.exp_nat_mul]
  have h3 : (g : ℝ) * ((q : ℝ) / b) ≤ 2 := by
    have hgR : (g : ℝ) ≤ b := by exact_mod_cast hg
    have hqR : (q : ℝ) ≤ 2 := by exact_mod_cast hq
    have hg0 : (0 : ℝ) ≤ g := Nat.cast_nonneg g
    have hqb : (q : ℝ) / b ≤ 2 / b := div_le_div_of_nonneg_right hqR hbpos.le
    calc (g : ℝ) * ((q : ℝ) / b) ≤ (b : ℝ) * (2 / b) := mul_le_mul hgR hqb hq0 hbpos.le
      _ = 2 := by field_simp
  have h4 : Real.exp 2 ≤ 9 := by
    have h := Real.exp_one_lt_d9
    have e : Real.exp 2 = Real.exp 1 * Real.exp 1 := by rw [← Real.exp_add]; norm_num
    rw [e]; nlinarith [Real.exp_pos 1]
  exact h2.trans ((Real.exp_le_exp.2 h3).trans h4)

/-- the tail: `3 · C(g, K) (q/b)^K ≤ 1/(2 b²)` for `q ≤ 2`, `g ≤ b`, `K = KL b` -/
theorem tail_small {b g q : ℕ} (hb : 2 ^ 100 ≤ b) (hg : g ≤ b) (hq : q ≤ 2) :
    3 * (g.choose (KL b) : ℝ) * ((q : ℝ) / b) ^ KL b ≤ 1 / (2 * (b : ℝ) ^ 2) := by
  have hb1 : 1 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  obtain ⟨n, hn, hn'⟩ : ∃ n, KL b = 3 + n ∧ n = 2 * (Nat.log 2 b + 1) + 3 :=
    ⟨2 * (Nat.log 2 b + 1) + 3, by unfold KL; omega, rfl⟩
  generalize KL b = K at *
  have h1 : (g.choose K : ℝ) ≤ (g : ℝ) ^ K / (K.factorial : ℝ) := Nat.choose_le_pow_div K g
  have hqR : (q : ℝ) ≤ 2 := by exact_mod_cast hq
  have h2 : ((q : ℝ) / b) ^ K ≤ (2 / (b : ℝ)) ^ K :=
    pow_le_pow_left₀ (by positivity) (div_le_div_of_nonneg_right hqR hbpos.le) K
  have hgb : ((g : ℝ) / b) ^ K ≤ 1 :=
    pow_le_one₀ (by positivity) ((div_le_one hbpos).2 (by exact_mod_cast hg))
  have hfpos : (0 : ℝ) < (K.factorial : ℝ) := by exact_mod_cast K.factorial_pos
  have h3 : (g.choose K : ℝ) * ((q : ℝ) / b) ^ K ≤ (2 : ℝ) ^ K / (K.factorial : ℝ) := by
    calc (g.choose K : ℝ) * ((q : ℝ) / b) ^ K
        ≤ (g : ℝ) ^ K / (K.factorial : ℝ) * (2 / (b : ℝ)) ^ K :=
          mul_le_mul h1 h2 (by positivity) (by positivity)
      _ = ((g : ℝ) / b) ^ K * ((2 : ℝ) ^ K / (K.factorial : ℝ)) := by
          rw [div_pow, div_pow]; field_simp
      _ ≤ 1 * ((2 : ℝ) ^ K / (K.factorial : ℝ)) :=
          mul_le_mul_of_nonneg_right hgb (by positivity)
      _ = (2 : ℝ) ^ K / (K.factorial : ℝ) := one_mul _
  have h4 : 6 * 4 ^ n ≤ K.factorial := by
    rw [hn]; exact Nat.factorial_mul_pow_le_factorial (m := 3) (n := n)
  have h4R : (6 : ℝ) * 4 ^ n ≤ (K.factorial : ℝ) := by exact_mod_cast h4
  have h5 : 8 * b ^ 2 ≤ 2 ^ n := by
    have hlog : b < 2 ^ (Nat.log 2 b + 1) := Nat.lt_pow_succ_log_self (by norm_num) b
    rw [hn', pow_add, mul_comm 2 (Nat.log 2 b + 1), pow_mul]
    have : b ^ 2 ≤ (2 ^ (Nat.log 2 b + 1)) ^ 2 := Nat.pow_le_pow_left hlog.le 2
    omega
  have h5R : (8 : ℝ) * (b : ℝ) ^ 2 ≤ 2 ^ n := by exact_mod_cast h5
  have h6 : (2 : ℝ) ^ K / (K.factorial : ℝ) ≤ 4 / 3 / 2 ^ n := by
    rw [div_le_div_iff₀ hfpos (by positivity)]
    have e : (2 : ℝ) ^ K * 2 ^ n = 8 * 4 ^ n := by
      rw [hn, pow_add, show (4 : ℝ) = 2 * 2 by norm_num, mul_pow]; ring
    rw [e]; linarith
  have h7 : (4 : ℝ) / 3 / 2 ^ n ≤ 1 / (6 * (b : ℝ) ^ 2) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have h8 : 3 * (g.choose K : ℝ) * ((q : ℝ) / b) ^ K ≤ 3 * (1 / (6 * (b : ℝ) ^ 2)) := by
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (h3.trans (h6.trans h7)) (by norm_num)
  refine h8.trans (le_of_eq ?_)
  field_simp; ring

/-- with `j = KL b`, `ρ = 2`: an avoid-count for one or two values is within `19 X / b²` of the model -/
theorem avoid_small {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) {U : Finset ℕ} (hU : U ⊆ range b)
    (hq : U.card ≤ 2) :
    |(((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ)
        - (b : ℝ) ^ T * (1 - (U.card : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (19 / (b : ℝ) ^ 2) := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have h := count_avoid hb (by norm_num) hG hU (K := KL b) le_rfl
  have h1 := one_add_pow_le hb2 hGb hq
  have h2 := tail_small hb hGb hq
  refine h.trans ?_
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  obtain ⟨y, hy⟩ : ∃ y : ℝ, y = 1 / (b : ℝ) ^ 2 := ⟨_, rfl⟩
  have hy0 : 0 ≤ y := by rw [hy]; positivity
  have e1 : (2 : ℝ) / (b : ℝ) ^ 2 = 2 * y := by rw [hy]; ring
  have e2 : (1 : ℝ) / (2 * (b : ℝ) ^ 2) = 1 / 2 * y := by rw [hy]; ring
  have e3 : (19 : ℝ) / (b : ℝ) ^ 2 = 19 * y := by rw [hy]; ring
  rw [e2] at h2
  rw [e1, e3]
  have h3 : 2 * y * (1 + (U.card : ℝ) / b) ^ G.card ≤ 2 * y * 9 :=
    mul_le_mul_of_nonneg_left h1 (by positivity)
  linarith

/-- the missing-value count as a sum of indicators (auxiliary) -/
theorem missing_eq_sum (b : ℕ) (G : Finset (ℕ × ℕ)) (n : ℕ) :
    (missing b G n : ℝ) = ∑ v ∈ range b, (if ∀ p ∈ G, dg b p n ≠ v then (1 : ℝ) else 0) := by
  unfold missing
  rw [card_filter, Nat.cast_sum]
  refine sum_congr rfl (fun v _ => ?_)
  split_ifs <;> simp

/-- first moment of the number of missing values on a fibre -/
theorem moment1 {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    |∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ)
        - (b : ℝ) ^ T * (b * (1 - 1 / (b : ℝ)) ^ G.card)|
      ≤ (b : ℝ) ^ T * (19 / b) := by
  classical
  have hbpos : (0 : ℝ) < b := by
    exact_mod_cast (show 0 < b from lt_of_lt_of_le (by positivity) hb)
  have hA : ∀ v ∈ range b,
      |∑ x ∈ range (b ^ T), (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ≠ v then (1 : ℝ) else 0)
          - (b : ℝ) ^ T * (1 - 1 / (b : ℝ)) ^ G.card| ≤ (b : ℝ) ^ T * (19 / (b : ℝ) ^ 2) := by
    intro v hv
    have h := avoid_small hb hG hGb (U := {v}) (singleton_subset_iff.2 hv) (by simp)
    have e : (((range (b ^ T)).filter
          (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v} : Finset ℕ))).card : ℝ)
        = ∑ x ∈ range (b ^ T), (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ≠ v then (1 : ℝ) else 0) := by
      rw [card_filter, Nat.cast_sum]
      refine sum_congr rfl (fun x _ => ?_)
      simp only [mem_singleton]
      split_ifs <;> simp
    rw [e, card_singleton, Nat.cast_one] at h
    exact h
  simp_rw [missing_eq_sum]
  rw [sum_comm]
  have e : (b : ℝ) ^ T * (b * (1 - 1 / (b : ℝ)) ^ G.card)
      = ∑ v ∈ range b, (b : ℝ) ^ T * (1 - 1 / (b : ℝ)) ^ G.card := by
    rw [sum_const, card_range, nsmul_eq_mul]; ring
  rw [e, ← sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  refine (sum_le_sum hA).trans (le_of_eq ?_)
  rw [sum_const, card_range, nsmul_eq_mul]
  field_simp

/-- second moment (the sum of squares) of the number of missing values on a fibre -/
theorem moment2 {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    ∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ) ^ 2
      ≤ (b : ℝ) ^ T * (b * (1 - 1 / (b : ℝ)) ^ G.card + 19 / b
          + (b : ℝ) ^ 2 * (1 - 2 / (b : ℝ)) ^ G.card + 19) := by
  classical
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hb2R : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  obtain ⟨X, hX⟩ : ∃ X : ℝ, X = (b : ℝ) ^ T := ⟨_, rfl⟩
  have hX0 : 0 ≤ X := by rw [hX]; positivity
  obtain ⟨η, hη⟩ : ∃ η : ℝ, η = 19 / (b : ℝ) ^ 2 := ⟨_, rfl⟩
  have hη0 : 0 ≤ η := by rw [hη]; positivity
  obtain ⟨c₁, hc₁⟩ : ∃ c : ℝ, c = (1 - 1 / (b : ℝ)) ^ G.card + η := ⟨_, rfl⟩
  obtain ⟨c₂, hc₂⟩ : ∃ c : ℝ, c = (1 - 2 / (b : ℝ)) ^ G.card + η := ⟨_, rfl⟩
  have h1b : (0 : ℝ) ≤ 1 - 1 / (b : ℝ) := by
    rw [sub_nonneg, div_le_one hbpos]; linarith
  have h2b : (0 : ℝ) ≤ 1 - 2 / (b : ℝ) := by
    rw [sub_nonneg, div_le_one hbpos]; exact hb2R
  have hc₁0 : 0 ≤ c₁ := by rw [hc₁]; positivity
  have hc₂0 : 0 ≤ c₂ := by rw [hc₂]; positivity
  -- the square as a double sum of indicators of avoid-events
  have hsq : ∀ n, (missing b G n : ℝ) ^ 2 = ∑ v ∈ range b, ∑ w ∈ range b,
      (if ∀ p ∈ G, dg b p n ∉ ({v, w} : Finset ℕ) then (1 : ℝ) else 0) := by
    intro n
    rw [missing_eq_sum, sq, sum_mul_sum]
    refine sum_congr rfl (fun v _ => sum_congr rfl (fun w _ => ?_))
    have hiff : (∀ p ∈ G, dg b p n ∉ ({v, w} : Finset ℕ))
        ↔ (∀ p ∈ G, dg b p n ≠ v) ∧ (∀ p ∈ G, dg b p n ≠ w) := by
      simp only [mem_insert, mem_singleton, not_or]
      exact ⟨fun h => ⟨fun p hp => (h p hp).1, fun p hp => (h p hp).2⟩,
        fun h p hp => ⟨h.1 p hp, h.2 p hp⟩⟩
    rw [if_congr hiff rfl rfl]
    by_cases h1 : ∀ p ∈ G, dg b p n ≠ v
    · by_cases h2 : ∀ p ∈ G, dg b p n ≠ w
      · rw [if_pos h1, if_pos h2, if_pos ⟨h1, h2⟩]; norm_num
      · rw [if_pos h1, if_neg h2, if_neg (fun h => h2 h.2)]; norm_num
    · rw [if_neg h1, if_neg (show ¬((∀ p ∈ G, dg b p n ≠ v) ∧ (∀ p ∈ G, dg b p n ≠ w)) from
        fun h => h1 h.1)]
      norm_num
  -- each avoid-count
  have hA : ∀ v ∈ range b, ∀ w ∈ range b,
      ∑ x ∈ range (b ^ T),
          (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v, w} : Finset ℕ) then (1 : ℝ) else 0)
        ≤ (if v = w then X * c₁ else 0) + X * c₂ := by
    intro v hv w hw
    have hU : ({v, w} : Finset ℕ) ⊆ range b := by
      intro u hu
      rw [mem_insert, mem_singleton] at hu
      rcases hu with rfl | rfl <;> assumption
    have hcard : ({v, w} : Finset ℕ).card ≤ 2 := card_le_two
    have h := (abs_le.1 (avoid_small hb hG hGb hU hcard)).2
    have e : (((range (b ^ T)).filter
          (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v, w} : Finset ℕ))).card : ℝ)
        = ∑ x ∈ range (b ^ T),
            (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v, w} : Finset ℕ) then (1 : ℝ) else 0) := by
      rw [card_filter, Nat.cast_sum]
      refine sum_congr rfl (fun x _ => ?_)
      split_ifs <;> simp
    rw [e, ← hX, ← hη] at h
    by_cases hvw : v = w
    · subst hvw
      rw [if_pos rfl]
      have hc : (({v, v} : Finset ℕ).card : ℝ) = 1 := by simp
      rw [hc] at h
      have : X * c₂ ≥ 0 := mul_nonneg hX0 hc₂0
      rw [hc₁]; linarith
    · rw [if_neg hvw, zero_add]
      have hc : (({v, w} : Finset ℕ).card : ℝ) = 2 := by rw [card_pair hvw]; norm_num
      rw [hc] at h
      rw [hc₂]; linarith
  simp_rw [hsq]
  rw [sum_comm]
  have hstep : ∀ v ∈ range b, ∑ x ∈ range (b ^ T), ∑ w ∈ range b,
      (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v, w} : Finset ℕ) then (1 : ℝ) else 0)
        ≤ X * c₁ + b * (X * c₂) := by
    intro v hv
    rw [sum_comm]
    refine (sum_le_sum (hA v hv)).trans (le_of_eq ?_)
    rw [sum_add_distrib, sum_ite_eq, if_pos hv, sum_const, card_range, nsmul_eq_mul]
  refine (sum_le_sum hstep).trans (le_of_eq ?_)
  rw [sum_const, card_range, nsmul_eq_mul, hc₁, hc₂, hη, hX]
  field_simp
  ring

/-- **the variance bound on a fibre** -/
theorem fibre_var {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    ∑ x ∈ range (b ^ T),
        ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2
      ≤ 3 / 2 * b * (b : ℝ) ^ T := by
  have hb116 : (116 : ℝ) ≤ b := by
    exact_mod_cast (le_trans (by norm_num) hb : 116 ≤ b)
  have hbpos : (0 : ℝ) < b := by linarith
  have m1 := moment1 hb hG hGb
  have m2 := moment2 hb hG hGb
  have h1b : (0 : ℝ) ≤ 1 - 1 / (b : ℝ) := by
    rw [sub_nonneg, div_le_one hbpos]; linarith
  have h2b : (0 : ℝ) ≤ 1 - 2 / (b : ℝ) := by
    rw [sub_nonneg, div_le_one hbpos]; linarith
  have hπ21 : (1 - 2 / (b : ℝ)) ^ G.card ≤ ((1 - 1 / (b : ℝ)) ^ G.card) ^ 2 := by
    have hle : 1 - 2 / (b : ℝ) ≤ (1 - 1 / (b : ℝ)) ^ 2 := by
      have e : (1 - 1 / (b : ℝ)) ^ 2 = 1 - 2 / (b : ℝ) + (1 / (b : ℝ)) ^ 2 := by ring
      rw [e]; nlinarith [sq_nonneg (1 / (b : ℝ))]
    calc (1 - 2 / (b : ℝ)) ^ G.card ≤ ((1 - 1 / (b : ℝ)) ^ 2) ^ G.card :=
          pow_le_pow_left₀ h2b hle _
      _ = ((1 - 1 / (b : ℝ)) ^ G.card) ^ 2 := by rw [← pow_mul, ← pow_mul, mul_comm]
  have hπ₁1 : (1 - 1 / (b : ℝ)) ^ G.card ≤ 1 :=
    pow_le_one₀ h1b (by have : (0 : ℝ) ≤ 1 / (b : ℝ) := by positivity
                        linarith)
  obtain ⟨π₁, hπ₁⟩ : ∃ π₁ : ℝ, π₁ = (1 - 1 / (b : ℝ)) ^ G.card := ⟨_, rfl⟩
  obtain ⟨π₂, hπ₂⟩ : ∃ π₂ : ℝ, π₂ = (1 - 2 / (b : ℝ)) ^ G.card := ⟨_, rfl⟩
  obtain ⟨X, hX⟩ : ∃ X : ℝ, X = (b : ℝ) ^ T := ⟨_, rfl⟩
  rw [← hπ₁, ← hX] at m1
  rw [← hπ₁, ← hπ₂, ← hX] at m2
  rw [← hπ₁, ← hπ₂] at hπ21
  rw [← hπ₁] at hπ₁1
  rw [← hπ₁, ← hX]
  have hπ₁0 : 0 ≤ π₁ := by rw [hπ₁]; positivity
  have hX0 : 0 ≤ X := by rw [hX]; positivity
  obtain ⟨S1, hS1⟩ : ∃ S1 : ℝ,
      S1 = ∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ) := ⟨_, rfl⟩
  obtain ⟨S2, hS2⟩ : ∃ S2 : ℝ,
      S2 = ∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ) ^ 2 := ⟨_, rfl⟩
  rw [← hS1] at m1
  rw [← hS2] at m2
  have e : ∑ x ∈ range (b ^ T), ((missing b G (n₀ + x * b ^ s) : ℝ) - b * π₁) ^ 2
      = S2 - 2 * (b * π₁) * S1 + X * (b * π₁) ^ 2 := by
    have hx : ∀ x : ℕ, ((missing b G (n₀ + x * b ^ s) : ℝ) - b * π₁) ^ 2
        = (missing b G (n₀ + x * b ^ s) : ℝ) ^ 2
          - 2 * (b * π₁) * (missing b G (n₀ + x * b ^ s) : ℝ) + (b * π₁) ^ 2 := fun x => by ring
    simp_rw [hx]
    rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, sum_const, card_range, nsmul_eq_mul, hS1, hS2, hX]
    push_cast; ring
  rw [e]
  obtain ⟨μ, hμ⟩ : ∃ μ : ℝ, μ = b * π₁ := ⟨_, rfl⟩
  rw [← hμ] at m1 m2 ⊢
  have hμ0 : 0 ≤ μ := by rw [hμ]; positivity
  have hμb : μ ≤ b := by rw [hμ]; exact mul_le_of_le_one_right hbpos.le hπ₁1
  have a1 := (abs_le.1 m1).1
  have hS1lo : X * μ - X * (19 / b) ≤ S1 := by linarith
  have h2 : 2 * μ * (X * μ - X * (19 / b)) ≤ 2 * μ * S1 :=
    mul_le_mul_of_nonneg_left hS1lo (by positivity)
  have h19 : (19 : ℝ) / b ≤ 1 := by rw [div_le_one hbpos]; linarith
  have hμdiv : μ * (19 / (b : ℝ)) = 19 * π₁ := by rw [hμ]; field_simp
  have hbπ : (b : ℝ) ^ 2 * π₂ ≤ μ ^ 2 := by
    rw [hμ, mul_pow]; exact mul_le_mul_of_nonneg_left hπ21 (by positivity)
  have hbr : μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19 - μ ^ 2 + 2 * (19 * π₁) ≤ 3 / 2 * b := by
    linarith
  have hfin : S2 - 2 * μ * S1 + X * μ ^ 2
      ≤ X * (μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19 - μ ^ 2 + 2 * (19 * π₁)) := by
    have e3 : X * (μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19 - μ ^ 2 + 2 * (19 * π₁))
        = X * (μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19) - 2 * μ * (X * μ - X * (19 / b)) + X * μ ^ 2 := by
      rw [← hμdiv]; ring
    rw [e3]; linarith
  calc S2 - 2 * μ * S1 + X * μ ^ 2
      ≤ X * (μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19 - μ ^ 2 + 2 * (19 * π₁)) := hfin
    _ ≤ X * (3 / 2 * b) := mul_le_mul_of_nonneg_left hbr hX0
    _ = 3 / 2 * b * X := by ring

/-- **the law of large numbers on a fibre** (Chebyshev) -/
theorem fibre_lln {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) {t : ℝ} (ht : 0 < t) :
    (((range (b ^ T)).filter (fun x => t * Real.sqrt b
        < |(missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card|)).card : ℝ)
      ≤ 3 / 2 / t ^ 2 * (b : ℝ) ^ T := by
  classical
  have hv := fibre_var hb hG hGb
  have hbpos : (0 : ℝ) < b := by
    exact_mod_cast (show 0 < b from lt_of_lt_of_le (by positivity) hb)
  obtain ⟨F, hF⟩ : ∃ F : Finset ℕ, F = (range (b ^ T)).filter (fun x => t * Real.sqrt b
      < |(missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card|) := ⟨_, rfl⟩
  rw [← hF]
  have h1 : (F.card : ℝ) * (t ^ 2 * b)
      ≤ ∑ x ∈ F, ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2 := by
    rw [← nsmul_eq_mul]
    apply Finset.card_nsmul_le_sum
    intro x hx
    rw [hF, mem_filter] at hx
    have h3 : 0 ≤ t * Real.sqrt b := by positivity
    have h4 := pow_le_pow_left₀ h3 hx.2.le 2
    rw [sq_abs, mul_pow, Real.sq_sqrt hbpos.le] at h4
    exact h4
  have h2 : ∑ x ∈ F, ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2
      ≤ ∑ x ∈ range (b ^ T),
          ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2 :=
    Finset.sum_le_sum_of_subset_of_nonneg (by rw [hF]; exact filter_subset _ _)
      (fun x _ _ => sq_nonneg _)
  have h3 := h1.trans (h2.trans hv)
  have h4 : (F.card : ℝ) * t ^ 2 * b ≤ 3 / 2 * (b : ℝ) ^ T * b := by
    have e1 : (F.card : ℝ) * t ^ 2 * b = F.card * (t ^ 2 * b) := by ring
    have e2 : 3 / 2 * (b : ℝ) ^ T * b = 3 / 2 * b * (b : ℝ) ^ T := by ring
    rw [e1, e2]; exact h3
  have h5 := le_of_mul_le_mul_right h4 hbpos
  rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  exact h5

end Edge
