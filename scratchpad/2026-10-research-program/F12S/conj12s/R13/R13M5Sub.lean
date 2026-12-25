import R13Defs
import R13M3Count
import R13M4Mass

/-!
# Round 13, leg M5a (`R13M5Sub`): `med_sub` (XII5 Lemma 9 for the two factors of the median)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Frozen statement M5a of `F12S/DESIGN-ROUND13.md` (`sketch/round13/R13Layer.lean`).

`|P||Q| ≤ (|P|² + |Q|²)/2`; `|Q(zn)|` is `|Σⱼ e(−zn·bⱼ/b)|` (conjugate); M4 bounds each mass by
`(b/n)·n₂·C` with `C = c_g(1 + (T − 1)g/k)` from M3 (the filter over `I ⊆ range T` is smaller than over `range T`;
`bⱼ` is M3's progression with `ℓ = a₀ = 0`). Then `(b/n)·C/n₂ ≤ 2c_g(g + k/T)·b/m` because `2n₂ ≥ T`. Helpers carry
the prefix `m5a_`.
-/

namespace F12S.R13

open Real Finset F12S F12S.R10
open scoped ComplexConjugate

/-- the scalar step: `(b/n)·c(1 + (T − 1)g/k)/n₂ ≤ 2c(g + k/T)·b/m` for `n·k = m`, `T ≤ 2n₂` -/
lemma m5a_scalar {m n k T n₂ : ℕ} (c g : ℝ) (hc : 0 ≤ c) (hg : 0 ≤ g) (hnk : n * k = m) (hn : 0 < n)
    (hk : 0 < k) (hT : 1 ≤ T) (hn2 : T ≤ 2 * n₂) :
    ((m : ℝ) + 1) / n * (c * (1 + ((T : ℝ) - 1) * g / k)) / n₂ ≤
      2 * c * (g + (k : ℝ) / T) * (((m : ℝ) + 1) / m) := by
  have hnr : (0 : ℝ) < n := by exact_mod_cast hn
  have hkr : (0 : ℝ) < k := by exact_mod_cast hk
  have hTr : (1 : ℝ) ≤ T := by exact_mod_cast hT
  have hn2r : (T : ℝ) ≤ 2 * n₂ := by exact_mod_cast hn2
  have hn₂r : (0 : ℝ) < n₂ := by linarith
  have hm : (m : ℝ) = n * k := by exact_mod_cast hnk.symm
  have hX : 0 ≤ c * ((m : ℝ) + 1) / m := by rw [hm]; positivity
  have e1 : ((m : ℝ) + 1) / n * (c * (1 + ((T : ℝ) - 1) * g / k)) / n₂ =
      c * ((m : ℝ) + 1) / m * ((k + ((T : ℝ) - 1) * g) / n₂) := by
    rw [hm]; field_simp
  have e2 : 2 * c * (g + (k : ℝ) / T) * (((m : ℝ) + 1) / m) =
      c * ((m : ℝ) + 1) / m * (2 * (g * T + k) / T) := by
    rw [hm]; field_simp
  rw [e1, e2]
  apply mul_le_mul_of_nonneg_left _ hX
  rw [div_le_div_iff₀ hn₂r (by linarith)]
  have h1 : 0 ≤ g * T + k := by positivity
  have h2 := mul_le_mul_of_nonneg_left hn2r h1
  nlinarith

/-- M5a `med_sub` (XII5 Lemma 9 for the two factors of the median): for index sets `I`, `J` of card `(T+1)/2`
inside `range T`, along the two progressions of round 10's `median_struct` (`aᵢ = [ℓ + (a₀+i)s]ₘ`,
`bⱼ = [j·s]ₘ`), the mass of `|P|·|Q|` on the subgroup `nℤ` (every frequency `z·n`, the zero frequency included) is
at most `2·c_g·(g + k/T)·b/m`. From M3, M4 and `|P||Q| ≤ (|P|² + |Q|²)/2`. Sign conditions: `Fmin ≥ 0` (round
10's `x2_Fmin_nonneg`), `T ≥ 1`, `k ≥ 1` (from `n·k = m ≥ 2`) -/
theorem med_sub {m n k T : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (hnk : n * k = m) (s ℓ a₀ : ℤ)
    (hg : Int.gcd s (m : ℤ) ∣ k) (I J : Finset ℕ) (hI : I ⊆ Finset.range T) (hJ : J ⊆ Finset.range T)
    (hIc : I.card = (T + 1) / 2) (hJc : J.card = (T + 1) / 2) (Hs : Finset ℤ)
    (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        (‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ *
          ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ j ∈ J, eX (((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖) ≤
      2 * (cg (Int.gcd s (m : ℤ)) : ℝ) * ((Int.gcd s (m : ℤ) : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) := by
  have hn0 : 0 < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h; omega
    · exact h
  have hk0 : 0 < k := by
    rcases Nat.eq_zero_or_pos k with h | h
    · subst h; omega
    · exact h
  have hkm : k ∣ m := Dvd.intro_left n hnk
  have hmz : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
  set n₂ := (T + 1) / 2 with hn₂
  have hn2 : T ≤ 2 * n₂ := by omega
  have hn₂0 : 0 < n₂ := by omega
  have hn₂r : (0 : ℝ) < n₂ := by exact_mod_cast hn₂0
  set g := Int.gcd s (m : ℤ) with hgdef
  set C : ℝ := (cg g : ℝ) * (1 + ((T : ℝ) - 1) * (g : ℝ) / k) with hC
  -- the masses of `|P|²` and `|Q|²`
  have hCI : ∀ i ∈ I, ((I.filter (fun i' : ℕ =>
      ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
      ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
      ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0)).card : ℝ) ≤ C := by
    intro i _
    refine le_trans ?_ (sub_count hm hkm s ℓ a₀ hg i (T := T))
    exact_mod_cast Finset.card_le_card (Finset.filter_subset_filter _ hI)
  have hCJ : ∀ j ∈ J, ((J.filter (fun j' : ℕ =>
      (((j : ℤ) * s) % (m : ℤ) - ((j' : ℤ) * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
      (((j : ℤ) * s) % (m : ℤ) - ((j' : ℤ) * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
      (((j : ℤ) * s) % (m : ℤ) - ((j' : ℤ) * s) % (m : ℤ) - 1) % (k : ℤ) = 0)).card : ℝ) ≤ C := by
    intro j _
    have hc := sub_count hm hkm s 0 0 hg j (T := T)
    simp only [zero_add] at hc
    refine le_trans ?_ hc
    exact_mod_cast Finset.card_le_card (Finset.filter_subset_filter _ hJ)
  have hMP := sub_mass hm hnk I (fun i => (ℓ + (a₀ + i) * s) % (m : ℤ))
    (fun i => Int.emod_nonneg _ hmz.ne') (fun i => Int.emod_lt_of_pos _ hmz) C hCI Hs hHs
  have hMQ := sub_mass hm hnk J (fun j => ((j : ℤ) * s) % (m : ℤ))
    (fun j => Int.emod_nonneg _ hmz.ne') (fun j => Int.emod_lt_of_pos _ hmz) C hCJ Hs hHs
  rw [hIc] at hMP
  rw [hJc] at hMQ
  -- pointwise `|P||Q| ≤ (|P|² + |Q|²)/2`
  have hnorm : ‖(1 / (n₂ : ℂ))‖ = 1 / (n₂ : ℝ) := by
    rw [norm_div, norm_one, Complex.norm_natCast]
  have hpt : ∀ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        (‖(1 / (n₂ : ℂ)) *
            ∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ *
          ‖(1 / (n₂ : ℂ)) *
            ∑ j ∈ J, eX (((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖) ≤
      1 / (n₂ : ℝ) ^ 2 / 2 *
        (Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
            ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ ^ 2 +
          Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
            ‖∑ j ∈ J, eX (-((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ ^ 2) := by
    intro z _
    have hQ : ‖∑ j ∈ J, eX (((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ =
        ‖∑ j ∈ J, eX (-((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ := by
      have hc : ∑ j ∈ J, eX (((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1)) =
          conj (∑ j ∈ J, eX (-((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))) := by
        rw [map_sum]
        refine Finset.sum_congr rfl (fun j _ => ?_)
        rw [x2_eX_conj]
        congr 1
        ring
      rw [hc, Complex.norm_conj]
    rw [norm_mul, norm_mul, hnorm, hQ]
    set P := ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖
    set Q := ‖∑ j ∈ J, eX (-((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖
    set f := Fmin ((z : ℝ) * n / ((m : ℝ) + 1))
    have hf : 0 ≤ f := x2_Fmin_nonneg _
    have h2 := two_mul_le_add_sq P Q
    have h3 : f * (P * Q) ≤ f * ((P ^ 2 + Q ^ 2) / 2) := mul_le_mul_of_nonneg_left (by linarith) hf
    calc f * (1 / (n₂ : ℝ) * P * (1 / (n₂ : ℝ) * Q)) = 1 / (n₂ : ℝ) ^ 2 * (f * (P * Q)) := by ring
      _ ≤ 1 / (n₂ : ℝ) ^ 2 * (f * ((P ^ 2 + Q ^ 2) / 2)) :=
          mul_le_mul_of_nonneg_left h3 (by positivity)
      _ = 1 / (n₂ : ℝ) ^ 2 / 2 * (f * P ^ 2 + f * Q ^ 2) := by ring
  refine le_trans (Finset.sum_le_sum hpt) ?_
  rw [← Finset.mul_sum, Finset.sum_add_distrib]
  have hcg : (0 : ℝ) ≤ cg g := Nat.cast_nonneg _
  calc 1 / (n₂ : ℝ) ^ 2 / 2 *
        (∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
            ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ ^ 2 +
          ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
            ‖∑ j ∈ J, eX (-((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ ^ 2)
      ≤ 1 / (n₂ : ℝ) ^ 2 / 2 *
        (((m : ℝ) + 1) / n * (n₂ * C) + ((m : ℝ) + 1) / n * (n₂ * C)) :=
        mul_le_mul_of_nonneg_left (add_le_add hMP hMQ) (by positivity)
    _ = ((m : ℝ) + 1) / n * C / n₂ := by field_simp; ring
    _ ≤ 2 * (cg g : ℝ) * ((g : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) :=
        m5a_scalar (cg g : ℝ) (g : ℝ) hcg (Nat.cast_nonneg _) hnk hn0 hk0 hT hn2

end F12S.R13
