import R13M1Kernel
import R10X2Median

/-!
# Round 13, leg M4 (`R13M4Mass`): `sub_mass` (XII5 Lemma 9, the mass of `|P|²` on the subgroup `nℤ`)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Frozen statement M4 of `F12S/DESIGN-ROUND13.md` (`sketch/round13/R13Layer.lean`).

`|Σᵢ e(−znαᵢ/b)|² = Σᵢ Σᵢ' e(zn(αᵢ' − αᵢ)/b)`; summed against `f(zn/b)` each pair is M2's kernel at
`B = b/n = k + 1/n`, `Δ = αᵢ' − αᵢ`: at most `B`, and at most `0` unless some `B·v` is within `1/2` of `Δ`. Then
`|v| < n` (since `|Δ| ≤ m − 1`), so `|k·v − Δ| < 3/2`, i.e. `αᵢ − αᵢ' ≡ 0, ±1 (mod k)`. The model is round 10's
`x2_mass`. Helpers carry the prefix `m4_`.
-/

namespace F12S.R13

open Real Finset F12S F12S.R10
open scoped ComplexConjugate

/-- a period `b/n` within `1/2` of `Δ = a' − a` forces `a − a' ≡ 0, ±1 (mod k)` -/
lemma m4_close {m n k : ℕ} (hnk : n * k = m) (hn : 0 < n) (a a' : ℤ) (ha0 : 0 ≤ a) (ham : a < m)
    (ha0' : 0 ≤ a') (ham' : a' < m) (v : ℤ)
    (hlt : |((m : ℝ) + 1) / n * (v : ℝ) - ((a' - a : ℤ) : ℝ)| < 1 / 2) :
    (a - a') % (k : ℤ) = 0 ∨ (a - a' + 1) % (k : ℤ) = 0 ∨ (a - a' - 1) % (k : ℤ) = 0 := by
  have hnr : (0 : ℝ) < n := by exact_mod_cast hn
  obtain ⟨h1, h2⟩ := abs_lt.mp hlt
  have e : ((m : ℝ) + 1) / n * (v : ℝ) - ((a' - a : ℤ) : ℝ) =
      ((((m : ℤ) + 1) * v - n * (a' - a) : ℤ) : ℝ) / n := by
    push_cast
    field_simp
  rw [e] at h1 h2
  rw [lt_div_iff₀ hnr] at h1
  rw [div_lt_iff₀ hnr] at h2
  have i1 : -(n : ℤ) < 2 * (((m : ℤ) + 1) * v - n * (a' - a)) := by
    have : (-(n : ℝ)) < 2 * (((((m : ℤ) + 1) * v - n * (a' - a) : ℤ)) : ℝ) := by linarith
    exact_mod_cast this
  have i2 : 2 * (((m : ℤ) + 1) * v - n * (a' - a)) < n := by
    have : 2 * (((((m : ℤ) + 1) * v - n * (a' - a) : ℤ)) : ℝ) < n := by linarith
    exact_mod_cast this
  have hm : (m : ℤ) = n * k := by exact_mod_cast hnk.symm
  rw [hm] at i1 i2 ham ham'
  have hnz : (0 : ℤ) < n := by exact_mod_cast hn
  have hv1 : v < n := by
    by_contra hc
    have hc' : (n : ℤ) ≤ v := not_lt.mp hc
    have p1 : 0 ≤ ((n : ℤ) * k + 1) * (v - n) := mul_nonneg (by positivity) (by linarith)
    have p2 : 0 ≤ (n : ℤ) * ((n * k - 1) - (a' - a)) := mul_nonneg hnz.le (by linarith)
    nlinarith
  have hv2 : -(n : ℤ) < v := by
    by_contra hc
    have hc' : v ≤ -(n : ℤ) := not_lt.mp hc
    have p1 : 0 ≤ ((n : ℤ) * k + 1) * (-n - v) := mul_nonneg (by positivity) (by linarith)
    have p2 : 0 ≤ (n : ℤ) * ((n * k - 1) + (a' - a)) := mul_nonneg hnz.le (by linarith)
    nlinarith
  have hW : 2 * (((n : ℤ) * k + 1) * v - n * (a' - a)) = 2 * n * (k * v - (a' - a)) + 2 * v := by ring
  rw [hW] at i1 i2
  have hW1 : (k : ℤ) * v - (a' - a) ≤ 1 := by
    by_contra hc
    have hc' : 2 ≤ (k : ℤ) * v - (a' - a) := by omega
    have p : 0 ≤ (n : ℤ) * ((k : ℤ) * v - (a' - a) - 2) := mul_nonneg hnz.le (by linarith)
    nlinarith
  have hW2 : -1 ≤ (k : ℤ) * v - (a' - a) := by
    by_contra hc
    have hc' : (k : ℤ) * v - (a' - a) ≤ -2 := by omega
    have p : 0 ≤ (n : ℤ) * (-2 - ((k : ℤ) * v - (a' - a))) := mul_nonneg hnz.le (by linarith)
    nlinarith
  rcases (show (k : ℤ) * v - (a' - a) = -1 ∨ (k : ℤ) * v - (a' - a) = 0 ∨ (k : ℤ) * v - (a' - a) = 1 by
    omega) with hw | hw | hw
  · right; left
    exact Int.emod_eq_zero_of_dvd ⟨-v, by linarith⟩
  · left
    exact Int.emod_eq_zero_of_dvd ⟨-v, by linarith⟩
  · right; right
    exact Int.emod_eq_zero_of_dvd ⟨-v, by linarith⟩

/-- M4 `sub_mass` (XII5 Lemma 9, the mass of `|P|²` on the subgroup `nℤ`, `n·k = m`): for residues
`0 ≤ αᵢ < m`, if every `i ∈ I` has at most `C` indices `i' ∈ I` with `αᵢ − αᵢ' ≡ 0, ±1 (mod k)`, then
`Σ_z f(zn/b)·|Σ_{i∈I} e(−zn·αᵢ/b)|² ≤ (b/n)·|I|·C`. From M2 with `B = b/n` -/
theorem sub_mass {m n k : ℕ} (hm : 2 ≤ m) (hnk : n * k = m) (I : Finset ℕ) (α : ℕ → ℤ)
    (hα0 : ∀ i, 0 ≤ α i) (hαm : ∀ i, α i < m) (C : ℝ)
    (hC : ∀ i ∈ I, ((I.filter (fun i' : ℕ =>
        (α i - α i') % (k : ℤ) = 0 ∨ (α i - α i' + 1) % (k : ℤ) = 0 ∨ (α i - α i' - 1) % (k : ℤ) = 0)).card : ℝ) ≤ C)
    (Hs : Finset ℤ) (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (α i : ℝ) / ((m : ℝ) + 1))‖ ^ 2 ≤
      ((m : ℝ) + 1) / n * (I.card * C) := by
  have hn0 : 0 < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h; omega
    · exact h
  have hk0 : 0 < k := by
    rcases Nat.eq_zero_or_pos k with h | h
    · subst h; omega
    · exact h
  have hnr : (0 : ℝ) < n := by exact_mod_cast hn0
  have hb : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hnm : (n : ℝ) ≤ m := by
    have : n ≤ m := hnk ▸ Nat.le_mul_of_pos_right n hk0
    exact_mod_cast this
  have hB : (1 : ℝ) ≤ ((m : ℝ) + 1) / n := by
    rw [le_div_iff₀ hnr]; linarith
  have hB0 : (0 : ℝ) ≤ ((m : ℝ) + 1) / n := by linarith
  have hF : ∀ z : ℤ, (z : ℝ) / (((m : ℝ) + 1) / n) = (z : ℝ) * n / ((m : ℝ) + 1) :=
    fun z => div_div_eq_mul_div _ _ _
  have hHs' : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) / (((m : ℝ) + 1) / n)) = 0 := by
    intro z hz; rw [hF]; exact hHs z hz
  -- the square expanded into the pair kernels
  have hexp : ∀ z : ℤ, ((Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
      ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (α i : ℝ) / ((m : ℝ) + 1))‖ ^ 2 : ℝ) : ℂ) =
      ∑ i ∈ I, ∑ i' ∈ I, (Fmin ((z : ℝ) / (((m : ℝ) + 1) / n)) : ℂ) *
        eX ((z : ℝ) * (((α i' - α i : ℤ) : ℝ) / (((m : ℝ) + 1) / n))) := by
    intro z
    rw [Complex.ofReal_mul, x2_sq_norm, map_sum, Finset.sum_mul_sum, Finset.mul_sum, hF]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun i' _ => ?_)
    rw [x2_eX_conj, x2_eX_add]
    congr 2
    push_cast
    field_simp
    ring
  have hre : ∀ z : ℤ, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
      ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (α i : ℝ) / ((m : ℝ) + 1))‖ ^ 2 =
      ∑ i ∈ I, ∑ i' ∈ I, ((Fmin ((z : ℝ) / (((m : ℝ) + 1) / n)) : ℂ) *
        eX ((z : ℝ) * (((α i' - α i : ℤ) : ℝ) / (((m : ℝ) + 1) / n)))).re := by
    intro z
    have := congrArg Complex.re (hexp z)
    rw [Complex.ofReal_re] at this
    rw [this, Complex.re_sum]
    exact Finset.sum_congr rfl (fun i _ => Complex.re_sum _ _)
  rw [Finset.sum_congr rfl (fun z _ => hre z), Finset.sum_comm]
  -- one row `i`
  have hrow : ∀ i ∈ I, ∑ z ∈ Hs, ∑ i' ∈ I, ((Fmin ((z : ℝ) / (((m : ℝ) + 1) / n)) : ℂ) *
        eX ((z : ℝ) * (((α i' - α i : ℤ) : ℝ) / (((m : ℝ) + 1) / n)))).re ≤ ((m : ℝ) + 1) / n * C := by
    intro i hi
    rw [Finset.sum_comm]
    have hpair : ∀ i' ∈ I, ∑ z ∈ Hs, ((Fmin ((z : ℝ) / (((m : ℝ) + 1) / n)) : ℂ) *
        eX ((z : ℝ) * (((α i' - α i : ℤ) : ℝ) / (((m : ℝ) + 1) / n)))).re ≤
        if ((α i - α i') % (k : ℤ) = 0 ∨ (α i - α i' + 1) % (k : ℤ) = 0 ∨ (α i - α i' - 1) % (k : ℤ) = 0)
        then ((m : ℝ) + 1) / n else 0 := by
      intro i' _
      have hK := sub_kernel hB ((α i' - α i : ℤ) : ℝ) Hs hHs'
      rw [← Complex.re_sum]
      split_ifs with hP
      · exact hK.1
      · apply hK.2
        intro v
        by_contra hc
        exact hP (m4_close hnk hn0 (α i) (α i') (hα0 i) (hαm i) (hα0 i') (hαm i') v (not_le.mp hc))
    calc ∑ i' ∈ I, ∑ z ∈ Hs, ((Fmin ((z : ℝ) / (((m : ℝ) + 1) / n)) : ℂ) *
          eX ((z : ℝ) * (((α i' - α i : ℤ) : ℝ) / (((m : ℝ) + 1) / n)))).re
        ≤ ∑ i' ∈ I, if ((α i - α i') % (k : ℤ) = 0 ∨ (α i - α i' + 1) % (k : ℤ) = 0 ∨
            (α i - α i' - 1) % (k : ℤ) = 0) then ((m : ℝ) + 1) / n else 0 := Finset.sum_le_sum hpair
      _ = ((I.filter (fun i' : ℕ => (α i - α i') % (k : ℤ) = 0 ∨ (α i - α i' + 1) % (k : ℤ) = 0 ∨
            (α i - α i' - 1) % (k : ℤ) = 0)).card : ℝ) * (((m : ℝ) + 1) / n) := by
          rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
      _ ≤ C * (((m : ℝ) + 1) / n) := mul_le_mul_of_nonneg_right (hC i hi) hB0
      _ = ((m : ℝ) + 1) / n * C := mul_comm _ _
  calc ∑ i ∈ I, ∑ z ∈ Hs, ∑ i' ∈ I, ((Fmin ((z : ℝ) / (((m : ℝ) + 1) / n)) : ℂ) *
        eX ((z : ℝ) * (((α i' - α i : ℤ) : ℝ) / (((m : ℝ) + 1) / n)))).re
      ≤ ∑ i ∈ I, ((m : ℝ) + 1) / n * C := Finset.sum_le_sum hrow
    _ = ((m : ℝ) + 1) / n * (I.card * C) := by
        rw [Finset.sum_const, nsmul_eq_mul]; ring

end F12S.R13
