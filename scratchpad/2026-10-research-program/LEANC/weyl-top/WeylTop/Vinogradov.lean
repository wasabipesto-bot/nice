import WeylTop.Basic

/-!
# Lemma 1.2 (the Vinogradov-type lemma)
-/

open Finset

namespace WeylTop

/-- The counting bound of Lemma 1.2: if `qβ = z + ν` with `z ∈ ℤ`, `ν ≠ 0`, then at most
`(|ν|H + 2q)(2ε/|ν| + 1)` integers `h ∈ [1, H]` have `‖hβ‖ ≤ ε` (split `[1, H]` into the classes
`h ≡ r + 1 (mod q)`). -/
theorem count_good_le (β ν ε : ℝ) (q H : ℕ) (hq : 1 ≤ q) (z : ℤ) (hqβ : (q : ℝ) * β = z + ν)
    (hν : ν ≠ 0) (hε0 : 0 ≤ ε) (hε : ε ≤ 1 / 2) :
    (((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ) ≤
      (abs ν * H + 2 * q) * (2 * ε / abs ν + 1) := by
  classical
  set G := (Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε) with hG
  set K := (H - 1) / q with hK
  have hq0 : 0 < q := hq
  have key : ∀ r ∈ range q, ((G.filter (fun h => (h - 1) % q = r)).card : ℝ) ≤
      (|ν| * K + 2 * ε + 1) * (2 * ε / |ν| + 1) := by
    intro r _
    refine le_trans ?_ (card_ap_near_int ((r + 1) * β) ν ε hν hε0 K)
    have hcard : (G.filter (fun h => (h - 1) % q = r)).card ≤
        ((range (K + 1)).filter (fun u : ℕ => distInt ((r + 1) * β + u * ν) ≤ ε)).card := by
      apply Finset.card_le_card_of_injOn (fun h => (h - 1) / q)
      · intro h hh
        simp only [hG, Finset.coe_filter, Finset.mem_filter, Finset.mem_Icc, Set.mem_ofPred_eq,
          Finset.mem_range] at hh ⊢
        obtain ⟨⟨⟨h1, h2⟩, hgood⟩, hr⟩ := hh
        set u := (h - 1) / q with hu
        refine ⟨Nat.lt_succ_of_le (Nat.div_le_div_right (by omega)), ?_⟩
        have hdecomp : h = r + 1 + q * u := by
          have := Nat.mod_add_div (h - 1) q
          rw [← hu] at this
          omega
        have hcast : (h : ℝ) = r + 1 + q * u := by exact_mod_cast hdecomp
        have hreal : (h : ℝ) * β = (r + 1) * β + u * ν + (((u : ℤ) * z : ℤ) : ℝ) := by
          rw [hcast]; push_cast; linear_combination (u : ℝ) * hqβ
        rw [hreal, distInt_add_int] at hgood
        exact hgood
      · intro a ha b hb hab
        simp only [hG, Finset.coe_filter, Finset.mem_filter, Finset.mem_Icc, Set.mem_ofPred_eq]
          at ha hb
        simp only at hab
        have e1 := Nat.mod_add_div (a - 1) q
        have e2 := Nat.mod_add_div (b - 1) q
        rw [hab] at e1
        omega
    exact_mod_cast hcard
  have hmaps : ∀ h ∈ G, (h - 1) % q ∈ range q := fun h _ => Finset.mem_range.2 (Nat.mod_lt _ hq0)
  rw [Finset.card_eq_sum_card_fiberwise hmaps]
  push_cast
  have hKq : (K : ℝ) * q ≤ H := by
    exact_mod_cast (Nat.div_mul_le_self (H - 1) q).trans (Nat.sub_le H 1)
  have hpos : 0 ≤ 2 * ε / |ν| + 1 := by positivity
  calc ∑ r ∈ range q, ((G.filter (fun h => (h - 1) % q = r)).card : ℝ)
      ≤ ∑ r ∈ range q, (|ν| * K + 2 * ε + 1) * (2 * ε / |ν| + 1) := Finset.sum_le_sum key
    _ = q * (|ν| * K + 2 * ε + 1) * (2 * ε / |ν| + 1) := by
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_assoc]
    _ ≤ (|ν| * H + 2 * q) * (2 * ε / |ν| + 1) := by
        apply mul_le_mul_of_nonneg_right _ hpos
        nlinarith [mul_le_mul_of_nonneg_left hKq (abs_nonneg ν),
          mul_nonneg (Nat.cast_nonneg q : (0 : ℝ) ≤ q) (by linarith : (0 : ℝ) ≤ 1 - 2 * ε)]

/-- Lemma 1.2. Let `0 < η ≤ 1`, `0 ≤ ε ≤ η/16`, `H ≥ 64/η²`. If at least `ηH` integers `h ∈ [1, H]`
have `‖hβ‖ ≤ ε`, then some integer `1 ≤ q ≤ 8/η` has `‖qβ‖ ≤ 64ε/(η²H)`. -/
theorem vinogradov (β : ℝ) (H : ℕ) (η ε : ℝ) (hη : 0 < η) (hη1 : η ≤ 1) (hε0 : 0 ≤ ε)
    (hε : ε ≤ η / 16) (hH : 64 / η ^ 2 ≤ H)
    (hgood : η * H ≤ (((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ)) :
    ∃ q : ℕ, 1 ≤ q ∧ (q : ℝ) ≤ 8 / η ∧ distInt (q * β) ≤ 64 * ε / (η ^ 2 * H) := by
  have h64 : (64 : ℝ) ≤ η ^ 2 * H := by
    rwa [div_le_iff₀ (by positivity), mul_comm] at hH
  have hH1 : (1 : ℝ) ≤ H := by nlinarith
  set Q₁ := ⌊8 / η⌋₊ with hQ₁
  have h8 : (8 : ℝ) ≤ 8 / η := by rw [le_div_iff₀ hη]; linarith
  have hQ₁1 : 1 ≤ Q₁ := Nat.le_floor (by push_cast; linarith)
  obtain ⟨q, hq1, hqQ, hqd⟩ := dirichlet β Q₁ hQ₁1
  have hqle : (q : ℝ) ≤ 8 / η := (Nat.cast_le.2 hqQ).trans (Nat.floor_le (by positivity))
  have hlt : 8 / η < Q₁ + 1 := Nat.lt_floor_add_one _
  have hν8 : distInt (q * β) < η / 8 := by
    have h' := (div_lt_iff₀ hη).1 hlt
    calc distInt (q * β) ≤ 1 / (Q₁ + 1) := hqd
      _ < η / 8 := by
        rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
        linarith
  refine ⟨q, hq1, hqle, ?_⟩
  set ν := (q : ℝ) * β - round ((q : ℝ) * β) with hν
  have hdist : distInt (q * β) = |ν| := rfl
  have hRHS : 8 * q * ε / (η * H) ≤ 64 * ε / (η ^ 2 * H) := by
    calc 8 * q * ε / (η * H) = (8 * ε / (η * H)) * q := by ring
      _ ≤ (8 * ε / (η * H)) * (8 / η) := by gcongr
      _ = 64 * ε / (η ^ 2 * H) := by field_simp; ring
  by_cases hν0 : ν = 0
  · rw [hdist, hν0, abs_zero]; positivity
  rw [hdist]
  by_contra hcon
  have hlt2 : 8 * q * ε / (η * H) < |ν| := lt_of_le_of_lt hRHS (not_le.1 hcon)
  have hνpos : 0 < |ν| := abs_pos.2 hν0
  have h4 : 4 * q * ε / |ν| < η * H / 2 := by
    rw [div_lt_iff₀ hνpos]
    rw [div_lt_iff₀ (by positivity)] at hlt2
    linarith
  have hcount := count_good_le β ν ε q H hq1 (round ((q : ℝ) * β)) (by rw [hν]; ring) hν0 hε0
    (by linarith)
  have hexp : (|ν| * H + 2 * q) * (2 * ε / |ν| + 1) =
      2 * ε * H + |ν| * H + 4 * q * ε / |ν| + 2 * q := by
    field_simp; ring
  have hb1 : 2 * ε * H ≤ η * H / 8 := by nlinarith
  have hb2 : |ν| * H < η * H / 8 := by
    rw [hdist] at hν8; nlinarith
  have h16 : 16 / η ≤ η * H / 4 := by rw [div_le_iff₀ hη]; nlinarith
  have hb3 : 2 * (q : ℝ) ≤ η * H / 4 := by
    have : 2 * (8 / η) = 16 / η := by ring
    linarith
  linarith

end WeylTop
