import R10X4Sq

/-!
# Round 10, leg L7b: X5b `sq_mass_par` (four-bridge §3 (2), the parity saving)

The proof is X5's (builder E's `x5_gen` in `R10X4Sq`, a general weight `φ` with `Σ_k φ(y + kb) ≤ κ`) with the
weight `φ(h) = F(h/b)·γ(h)`, `γ(h) = 1/√2` for even `h` and `1` for odd `h`. Since `m` is even, `b = m + 1` is odd and
`h = y + kb` has the parity of `y + k` (`x5b_g_par`). On the four nonzero terms of `Σ_k F(t + k)`,
`F(v − 2) + F(v) = F(v − 1) + F(v + 1) = 1/2` (`v = {t}`), and `γ` takes one value on each pair, so
`Σ_k F(t + k)·γ(y + k) = (1 + 1/√2)/2` exactly (`x5b_F_par`).
-/

namespace F12S.R10

open Real Finset F12S

/-- the parity weight `γ(h)` -/
noncomputable def x5b_g (z : ℤ) : ℝ := if Even z then 1 / √2 else 1

lemma x5b_g_nonneg (z : ℤ) : 0 ≤ x5b_g z := by
  unfold x5b_g; split_ifs <;> positivity

lemma x5b_g_two (z : ℤ) : x5b_g (z - 2) = x5b_g z := by
  have hiff : Even (z - 2) ↔ Even z := by
    have h1 := Int.even_add_one (n := z - 2)
    have h2 := Int.even_add_one (n := z - 2 + 1)
    rw [show z - 2 + 1 + 1 = z by ring] at h2
    tauto
  unfold x5b_g
  by_cases hz : Even z
  · rw [if_pos hz, if_pos (hiff.2 hz)]
  · rw [if_neg hz, if_neg (fun h => hz (hiff.1 h))]

lemma x5b_g_pair (z : ℤ) : x5b_g z + x5b_g (z - 1) = 1 + 1 / √2 := by
  have hiff := Int.even_add_one (n := z - 1)
  rw [sub_add_cancel] at hiff
  unfold x5b_g
  by_cases hz : Even z
  · have h' : ¬ Even (z - 1) := hiff.1 hz
    rw [if_pos hz, if_neg h']; try ring
  · have h' : Even (z - 1) := by
      by_contra hc; exact hz (hiff.2 hc)
    rw [if_neg hz, if_pos h']; try ring

/-- for even `m`, `y + k(m + 1)` has the parity of `y + k` -/
lemma x5b_g_par {m : ℤ} (hm : Even m) (y k : ℤ) : x5b_g (y + k * (m + 1)) = x5b_g (y + k) := by
  have hiff : Even (y + k * (m + 1)) ↔ Even (y + k) := by
    rw [show y + k * (m + 1) = (y + k) + k * m by ring, Int.even_add]
    have : Even (k * m) := hm.mul_left k
    tauto
  unfold x5b_g
  by_cases hz : Even (y + k)
  · rw [if_pos hz, if_pos (hiff.2 hz)]
  · rw [if_neg hz, if_neg (fun h => hz (hiff.1 h))]

/-- `Σ_k F(t + k)·γ(y + k) = (1 + 1/√2)/2` -/
lemma x5b_F_par (t : ℝ) (y : ℤ) :
    Summable (fun k : ℤ => Fmin (t + k) * x5b_g (y + k)) ∧
      ∑' k : ℤ, Fmin (t + k) * x5b_g (y + k) = (1 + 1 / √2) / 2 := by
  have hf0 : 0 ≤ t - ⌊t⌋ := by have := Int.floor_le t; linarith
  have hf1 : t - ⌊t⌋ < 1 := by have := Int.lt_floor_add_one t; linarith
  have hz : ∀ k : ℤ, k ∉ ({-⌊t⌋ - 2, -⌊t⌋ - 1, -⌊t⌋, -⌊t⌋ + 1} : Finset ℤ) →
      Fmin (t + k) * x5b_g (y + k) = 0 := by
    intro k hk
    rw [x5_F_zero, zero_mul]
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
    have : k ≤ -⌊t⌋ - 3 ∨ -⌊t⌋ + 2 ≤ k := by omega
    rcases this with h | h
    · have h' : (k : ℝ) ≤ -⌊t⌋ - 3 := by exact_mod_cast h
      rw [abs_of_neg (by linarith)]; linarith
    · have h' : (-⌊t⌋ + 2 : ℝ) ≤ k := by exact_mod_cast h
      rw [abs_of_pos (by linarith)]; linarith
  refine ⟨summable_of_ne_finset_zero hz, ?_⟩
  rw [tsum_eq_sum hz]
  rw [Finset.sum_insert (by simp only [Finset.mem_insert, Finset.mem_singleton]; omega),
    Finset.sum_insert (by simp only [Finset.mem_insert, Finset.mem_singleton]; omega),
    Finset.sum_insert (by simp only [Finset.mem_singleton]; omega), Finset.sum_singleton]
  obtain ⟨e1, e2, e3, e4⟩ := x5_F_vals (t - ⌊t⌋) hf0 hf1
  rw [show t + ((-⌊t⌋ - 2 : ℤ) : ℝ) = t - ⌊t⌋ - 2 by push_cast; ring,
    show t + ((-⌊t⌋ - 1 : ℤ) : ℝ) = t - ⌊t⌋ - 1 by push_cast; ring,
    show t + ((-⌊t⌋ : ℤ) : ℝ) = t - ⌊t⌋ by push_cast; ring,
    show t + ((-⌊t⌋ + 1 : ℤ) : ℝ) = t - ⌊t⌋ + 1 by push_cast; ring, e1, e2, e3, e4]
  have g1 : x5b_g (y + (-⌊t⌋ - 2)) = x5b_g (y - ⌊t⌋) := by
    rw [show y + (-⌊t⌋ - 2) = (y - ⌊t⌋) - 2 by ring, x5b_g_two]
  have g2 : x5b_g (y + (-⌊t⌋ + 1)) = x5b_g (y - ⌊t⌋ - 1) := by
    rw [← x5b_g_two (y + (-⌊t⌋ + 1)), show y + (-⌊t⌋ + 1) - 2 = y - ⌊t⌋ - 1 by ring]
  have g3 : x5b_g (y + (-⌊t⌋ - 1)) = x5b_g (y - ⌊t⌋ - 1) := by
    rw [show y + (-⌊t⌋ - 1) = y - ⌊t⌋ - 1 by ring]
  have g4 : x5b_g (y + -⌊t⌋) = x5b_g (y - ⌊t⌋) := by
    rw [show y + -⌊t⌋ = y - ⌊t⌋ by ring]
  rw [g1, g2, g3, g4]
  linear_combination (1 / 2 : ℝ) * x5b_g_pair (y - ⌊t⌋)

/-- X5b `sq_mass_par` (FB §3 (2), the parity saving): for even `m` (so `b` is odd), weighting `h` by
`γ(h) = 1/√2` (even `h`) or `1` (odd `h`) costs `((1 + 1/√2)/2)·L·m/T`. -/
theorem sq_mass_par {m T s : ℕ} (hm : 2 ≤ m) (hmE : Even m) (hT : 1 ≤ T) (hTm : T ≤ m) (hs : Nat.Coprime s m)
    (c : ℝ → ℂ) (L : ℝ)
    (hL : ∀ t : ℝ, Summable (fun u : ℤ => ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖) ∧
      ∑' u : ℤ, ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ L) :
    ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) * (if Even h then 1 / √2 else 1) *
      ∑' i : ℤ, ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m) ≤
      (1 + 1 / √2) / 2 * L * m / T := by
  have hb0 : (m : ℝ) + 1 ≠ 0 := by positivity
  have hmE' : Even (m : ℤ) := by
    obtain ⟨r, hr⟩ := hmE
    exact ⟨(r : ℤ), by rw [hr]; push_cast; ring⟩
  have h := x5_gen hm hT hTm hs c L hL (fun h : ℤ => Fmin ((h : ℝ) / ((m : ℝ) + 1)) * x5b_g h)
    (fun h => mul_nonneg (x5_F_nonneg _) (x5b_g_nonneg h)) ((1 + 1 / √2) / 2) (by
      intro y
      have e : ∀ k : ℤ, Fmin ((((y + k * ((m : ℤ) + 1)) : ℤ) : ℝ) / ((m : ℝ) + 1)) *
          x5b_g (y + k * ((m : ℤ) + 1)) = Fmin ((y : ℝ) / ((m : ℝ) + 1) + k) * x5b_g (y + k) := by
        intro k
        rw [x5b_g_par hmE' y k]
        congr 2
        push_cast
        rw [add_div, mul_div_assoc, div_self hb0, mul_one]
      simp only [e]
      exact ⟨(x5b_F_par _ y).1, (x5b_F_par _ y).2.le⟩)
  exact h

end F12S.R10
