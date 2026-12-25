import R13M5Cert
import R13A1U
import R13A1Red
import R13A3Nest

/-!
# Round 13, leg A4: `claim13` (NB §2, the Claim) (`R13A4Claim`)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12. The statement is the frozen one of `sketch/round13/R13Layer.lean`, verbatim.

The body is the one of `sketch/round13/R13Skel.lean` (from M5 `seg_cert13`, A1 `ubound_r`, A1b `red_exists`,
A1c `sub_r`, A2 `cost13`, A3 `nest_sum`), with its scalar conditions `s0`–`s8` proved here: `m ≥ 9·2^21` from
`Tst`, `T ≥ .04439·m` from round 12's `c4_T`, `K·2^k | m`, `gd d | K·2^k`, the table `uk` decreasing and
positive (A2's `a2_uk_mono`, `a2_uk_nonneg`). Helpers carry the prefix `a4_`.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- the subgroup index divides `m` -/
lemma a4_dvd {i m d k : ℕ} (hm : m = 9 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 9) (hki : k + 3 ≤ i) :
    Kgrid d * 2 ^ k ∣ m ∧ gd d ∣ Kgrid d * 2 ^ k := by
  rw [hm]
  rcases hd with rfl | rfl | rfl
  · exact ⟨Nat.mul_dvd_mul_left 9 (pow_dvd_pow 2 (by omega)), one_dvd _⟩
  · refine ⟨?_, ?_⟩
    · show 72 * 2 ^ k ∣ 9 * 2 ^ i
      rw [show 72 * 2 ^ k = 9 * 2 ^ (k + 3) by ring]
      exact Nat.mul_dvd_mul_left 9 (pow_dvd_pow 2 hki)
    · show 4 ∣ 72 * 2 ^ k
      exact Dvd.dvd.mul_right (by norm_num) _
  · exact ⟨Nat.mul_dvd_mul_left 9 (pow_dvd_pow 2 (by omega)), Dvd.intro _ rfl⟩

/-- A4 `claim13` (NB §2, the Claim): some frequency `1 ≤ h < 2m` has `|U(h)| ≥ γ = u_{k₀}`. From M5, A1, A1b,
A1c, A2, A3 with the subgroups `S k = {h : m/(K·2^k) | h}`, `k₀ ≤ k ≤ last` -/
theorem claim13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ := by
  -- the scalar conditions s0–s8 of the skeleton
  have hi21 := hT.i21
  have hm := hT.hm
  have s5 : d = 1 ∨ d = 8 ∨ d = 9 := by rcases hT.row with ⟨h1, _⟩ | ⟨h1, _⟩ <;> omega
  have hmbig : 9 * 2 ^ 21 ≤ m := by
    rw [hm]; exact Nat.mul_le_mul_left 9 (Nat.pow_le_pow_right (by norm_num) hi21)
  have hmbig' : 18874368 ≤ m := by norm_num at hmbig; exact hmbig
  have s0 : 2 ≤ m := by omega
  have s4 : 4439 / 100000 * (m : ℝ) ≤ (T39 m : ℝ) := c4_T (m := m) (by omega)
  have hmR : (18874368 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have s3 : (9 * 2 ^ 21 : ℝ) ≤ (m : ℝ) := by
    rw [show (9 * 2 ^ 21 : ℝ) = 18874368 by norm_num]; exact hmR
  have s1 : 1 ≤ T39 m := by
    have : (1 : ℝ) ≤ (T39 m : ℝ) := by linarith
    exact_mod_cast this
  have s2 : 2 * T39 m + 5 ≤ E39 m := by
    have := s1
    unfold T39 at this ⊢
    omega
  have s7 : kfst d ≤ klst d ∧ klst d ≤ 17 := by
    unfold kfst klst; constructor <;> split_ifs <;> omega
  have hk9 : 9 ≤ kfst d := by unfold kfst; split_ifs <;> omega
  have s6 : ∀ k, kfst d ≤ k → k ≤ klst d →
      (m / (Kgrid d * 2 ^ k)) * (Kgrid d * 2 ^ k) = m ∧ gd d ∣ Kgrid d * 2 ^ k := by
    intro k hk hk'
    have hdv := a4_dvd (k := k) hm s5 (by have := s7.2; omega)
    exact ⟨Nat.div_mul_cancel hdv.1, hdv.2⟩
  have s8 : (∀ k, kfst d ≤ k → k ≤ klst d → uk (k + 1) ≤ uk k) ∧ 0 ≤ uk (klst d + 1) := by
    refine ⟨fun k hk hk' => a2_uk_mono k (by omega) (by have := s7.2; omega), ?_⟩
    exact a2_uk_nonneg _ (by unfold klst; split_ifs <;> omega) (by have := s7.2; omega)
  -- the body of `R13Skel.lean`
  by_contra hcon
  push Not at hcon
  have hlen := hT.len
  obtain ⟨w, hw, hmass, hcert, hsub⟩ :=
    seg_cert13 s0 hT.x1 hT.xm hT.eps hT.seg s1 s2 (k₀ := lo + (T39 m : ℤ) - 1) (by omega) (by omega)
  have key := nest_sum (Finset.Icc 1 (2 * m - 1))
    (fun h : ℕ => 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h)
    (fun h : ℕ => ‖Ucub m (Fq m X 0 1 c₀) (T39 m) (lo + (T39 m : ℤ) - 1) h‖)
    (fun h _ => mul_nonneg (mul_nonneg (by norm_num) (x2_Fmin_nonneg _)) (hw h).1)
    (fun (k : ℕ) (h : ℕ) => (m / (Kgrid d * 2 ^ k)) ∣ h) (kfst d) (klst d) s7.1 uk
    (fun k => 2 * (cg (gd d) : ℝ) * ((gd d : ℝ) + (Kgrid d : ℝ) * 2 ^ k / (T39 m : ℝ)) *
      (((m : ℝ) + 1) / m))
    (2 * ((m : ℝ) + 1) / (T39 m : ℝ)) s8.1 s8.2
    (fun h hh => le_of_lt (hcon _ h (Finset.mem_Icc.mp hh).1 (Finset.mem_Icc.mp hh).2))
    (fun k hk hk' h _ hout => by
      obtain ⟨r, a, hr, ha, hrel⟩ := red_exists (m := m) (by omega) X h
      have hrel' : (h : ℤ) * ((d : ℤ) * Z) * r = a * m := by rw [← hT.hX]; exact hrel
      have hr2 := sub_r hT.i21 hT.hm s5 hT.oddZ hr ha hrel' (by have := s7.2; omega) hout
      exact le_of_lt (ubound_r hT _ hr ha hrel (k := k + 1) (by omega) (by omega) hr2))
    (fun k hk hk' => by
      have h4 := hsub (m / (Kgrid d * 2 ^ k)) (Kgrid d * 2 ^ k) (s6 k hk hk').1
        (by rw [hT.gx]; exact (s6 k hk hk').2)
      rw [hT.gx] at h4
      push_cast at h4
      exact h4)
    hmass
  have hc := cost13 s5 s3 s4
  have e : ∑ h ∈ Finset.Icc 1 (2 * m - 1),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X 0 1 c₀) (T39 m) (lo + (T39 m : ℤ) - 1) h‖ * w h =
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h *
          ‖Ucub m (Fq m X 0 1 c₀) (T39 m) (lo + (T39 m : ℤ) - 1) h‖ :=
    Finset.sum_congr rfl (fun h _ => by ring)
  rw [e] at hcert
  linarith

end F12S.R13
