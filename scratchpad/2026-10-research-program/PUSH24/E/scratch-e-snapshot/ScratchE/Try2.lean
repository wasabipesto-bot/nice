import ScratchE.Roots

/-! # scratch-e: test proofs, second batch (parameters, the model mean, E1 summed over patterns) -/

set_option linter.unusedVariables false

open Finset

namespace Edge

theorem big_ell2 (l : ℕ) (hl : 100 ≤ l) : 10 ^ 9 * (l + 1) ^ 2 ≤ 2 ^ l := by
  induction l, hl using Nat.le_induction with
  | base => norm_num
  | succ l hl ih =>
    rw [pow_succ 2 l]
    nlinarith

theorem card_midE (lamv kapv s m : ℕ) :
    (midE lamv kapv s m).card
      = (2 * m - kapv - 2 + 1 - (s + 2 * lamv)) + (3 * m - kapv - 2 + 1 - (s + 2 * lamv)) := by
  unfold midE
  rw [card_union_of_disjoint]
  · simp only [card_product, card_singleton, Nat.card_Icc, one_mul]
  · rw [disjoint_left]
    intro p hp hq
    simp only [mem_product, mem_singleton] at hp hq
    omega

set_option maxRecDepth 20000 in
theorem paramsL' {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    3 * lamL b + kapL b + 2 ≤ Conj6.LL b ∧ (midL b).card ≤ b ∧
      b ≤ (midL b).card + 6 * lamL b + 2 * kapL b + 12 ∧
      12 * lamL b + 4 * kapL b + 25 ≤ 4000 * (Nat.log 2 b + 1) ^ 2 ∧
      (∀ p ∈ midL b, (p.1 = 2 ∧ p.2 < 2 * Conj6.LL b - 1) ∨ (p.1 = 3 ∧ p.2 < 3 * Conj6.LL b - 2)) := by
  have hb0 : b ≠ 0 := by
    have : 0 < 2 ^ 100 := by positivity
    omega
  have hl : 100 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by norm_num) hb
  have h1 := (big_ell2 _ hl).trans (Nat.pow_log_le_self 2 hb0)
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  have hlam : lamL b = 322 * (Nat.log 2 b + 1) ^ 2 + 1076 * (Nat.log 2 b + 1) := by
    unfold lamL lamE KL; ring
  have hkap : kapL b = 156 * (Nat.log 2 b + 1) + 521 := by unfold kapL kapE KL; ring
  have hq : 101 * (Nat.log 2 b + 1) ≤ (Nat.log 2 b + 1) ^ 2 := by nlinarith
  unfold midL
  rw [card_midE]
  simp only [midE, mem_union, mem_product, mem_singleton, mem_Icc]
  rw [hlam, hkap]
  unfold Conj6.LL
  generalize (Nat.log 2 b + 1) ^ 2 = q at *
  generalize Nat.log 2 b = l at *
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  rintro ⟨e, t⟩ hp
  simp only at hp ⊢
  omega

theorem mu_near' {b g : ℕ} (hb : 2 ≤ b) (hg : g ≤ b) :
    -1 ≤ (b : ℝ) * (1 - 1 / (b : ℝ)) ^ g - b * Real.exp (-1) ∧
      (b : ℝ) * (1 - 1 / (b : ℝ)) ^ g - b * Real.exp (-1) ≤ (b : ℝ) - g := by
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hb0 : (0 : ℝ) < b := by linarith
  have hgR : (g : ℝ) ≤ b := by exact_mod_cast hg
  have hg0 : (0 : ℝ) ≤ g := Nat.cast_nonneg g
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = 1 / (b : ℝ) := ⟨_, rfl⟩
  rw [← hu]
  have hbu : (b : ℝ) * u = 1 := by rw [hu]; field_simp
  have hu0 : 0 < u := by rw [hu]; positivity
  have hu1 : u ≤ 1 / 2 := by rw [hu]; exact one_div_le_one_div_of_le (by norm_num) hbR
  have h1u : 0 < 1 - u := by linarith
  have he1 : Real.exp (-1) ≤ 1 := Real.exp_le_one_iff.2 (by norm_num)
  have he0 : 0 < Real.exp (-1) := Real.exp_pos _
  constructor
  · -- `(1-u)^(b-1) ≥ exp(-1)`
    have hb1 : (0 : ℝ) < (b : ℝ) - 1 := by linarith
    have h1 : (1 - u)⁻¹ ≤ Real.exp (1 / ((b : ℝ) - 1)) := by
      have h := Real.add_one_le_exp (1 / ((b : ℝ) - 1))
      have e : (1 - u)⁻¹ = 1 / ((b : ℝ) - 1) + 1 := by
        rw [hu]; field_simp; ring
      rw [e]; exact h
    have h2 : Real.exp (-(1 / ((b : ℝ) - 1))) ≤ 1 - u := by
      rw [Real.exp_neg]
      exact inv_le_of_inv_le₀ h1u h1
    have hkey : Real.exp (-1) ≤ (1 - u) ^ (b - 1) := by
      have hc : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by
        rw [Nat.cast_sub (by omega)]; simp
      calc Real.exp (-1) = (Real.exp (-(1 / ((b : ℝ) - 1)))) ^ (b - 1) := by
            rw [← Real.exp_nat_mul, hc]; congr 1; field_simp
        _ ≤ (1 - u) ^ (b - 1) := pow_le_pow_left₀ (Real.exp_pos _).le h2 _
    have hgb : (1 - u) ^ b ≤ (1 - u) ^ g := pow_le_pow_of_le_one h1u.le (by linarith) hg
    have hbb : (1 - u) ^ b = (1 - u) * (1 - u) ^ (b - 1) := by
      rw [← pow_succ']; congr 1; omega
    have h3 : (b : ℝ) * ((1 - u) * (1 - u) ^ (b - 1)) ≥ ((b : ℝ) - 1) * Real.exp (-1) := by
      have : (b : ℝ) * (1 - u) = (b : ℝ) - 1 := by rw [mul_sub, hbu, mul_one]
      rw [← mul_assoc, this]
      exact mul_le_mul_of_nonneg_left hkey hb1.le
    have h4 : (b : ℝ) * (1 - u) ^ b ≤ (b : ℝ) * (1 - u) ^ g := mul_le_mul_of_nonneg_left hgb hb0.le
    rw [hbb] at h4
    nlinarith
  · have h1 : 1 - u ≤ Real.exp (-u) := Real.one_sub_le_exp_neg u
    have h2 : (1 - u) ^ g ≤ Real.exp (-((g : ℝ) * u)) := by
      calc (1 - u) ^ g ≤ (Real.exp (-u)) ^ g := pow_le_pow_left₀ h1u.le h1 g
        _ = Real.exp (-((g : ℝ) * u)) := by rw [← Real.exp_nat_mul]; congr 1; ring
    have hgu : (g : ℝ) * u ≤ 1 := by nlinarith
    have hgu0 : 0 ≤ (g : ℝ) * u := mul_nonneg hg0 hu0.le
    have h4 := Real.one_sub_le_exp_neg (1 - (g : ℝ) * u)
    have h5 : Real.exp (-1) = Real.exp (-((g : ℝ) * u)) * Real.exp (-(1 - (g : ℝ) * u)) := by
      rw [← Real.exp_add]; congr 1; ring
    have h6 : Real.exp (-((g : ℝ) * u)) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
    have h7 : 0 < Real.exp (-((g : ℝ) * u)) := Real.exp_pos _
    have h3 : Real.exp (-((g : ℝ) * u)) - Real.exp (-1) ≤ 1 - (g : ℝ) * u := by
      rw [h5]; nlinarith
    have h8 : (b : ℝ) * (1 - u) ^ g ≤ (b : ℝ) * Real.exp (-((g : ℝ) * u)) :=
      mul_le_mul_of_nonneg_left h2 hb0.le
    have h9 : (b : ℝ) * (1 - (g : ℝ) * u) = (b : ℝ) - g := by
      rw [mul_sub, mul_one, ← mul_assoc, mul_comm (b : ℝ) (g : ℝ), mul_assoc, hbu, mul_one]
    nlinarith

theorem count_in_set' {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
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

end Edge
