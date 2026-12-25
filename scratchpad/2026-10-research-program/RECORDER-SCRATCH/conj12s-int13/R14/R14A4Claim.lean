import R13M5Cert
import R13A1Red
import R13A3Nest
import R14A1U
import R14A1Red

/-!
# Round 14, leg A4 (`R14A4Claim`): TD §4.1: the Claim

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- the subgroup index divides `m` -/
lemma a4_dvd14 {i m d k : ℕ} (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 3) (hki : k + 3 ≤ i) :
    Kg14 d * 2 ^ k ∣ m ∧ gd14 d ∣ Kg14 d * 2 ^ k := by
  rw [hm]
  rcases hd with rfl | rfl | rfl
  · exact ⟨Nat.mul_dvd_mul_left 3 (pow_dvd_pow 2 (by omega)), one_dvd _⟩
  · refine ⟨?_, ?_⟩
    · show 24 * 2 ^ k ∣ 3 * 2 ^ i
      rw [show 24 * 2 ^ k = 3 * 2 ^ (k + 3) by ring]
      exact Nat.mul_dvd_mul_left 3 (pow_dvd_pow 2 hki)
    · show 4 ∣ 24 * 2 ^ k
      exact Dvd.dvd.mul_right (by norm_num) _
  · exact ⟨Nat.mul_dvd_mul_left 3 (pow_dvd_pow 2 (by omega)), Dvd.intro _ rfl⟩

/-- A4 `claim14` (TD §4.1, the Claim): some frequency `1 ≤ h < 2m` has `|U(h)| ≥ γ = u_{k₀}`. From round 13's
`seg_cert13` (M5), `red_exists` (A1b), `nest_sum` (A3) and A1, A1c, A2 with the subgroups
`S k = {h : m/(K·2^k) | h}`, `k₀ ≤ k ≤ last`; the body is in `R14Skel.lean` with its scalar conditions open -/
theorem claim14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ := by
  -- the scalar conditions s0–s8 of the skeleton
  have hi23 := hT.i23
  have hm := hT.hm
  have s5 : d = 1 ∨ d = 8 ∨ d = 3 := by rcases hT.row with ⟨h1, _⟩ | h1 <;> omega
  have hmbig : 3 * 2 ^ 23 ≤ m := by
    rw [hm]; exact Nat.mul_le_mul_left 3 (Nat.pow_le_pow_right (by norm_num) hi23)
  have hmbig' : 25165824 ≤ m := by norm_num at hmbig; exact hmbig
  have s0 : 2 ≤ m := by omega
  have s4 : 4199 / 100000 * (m : ℝ) ≤ (T41 m : ℝ) := t41_ge (m := m) (by omega)
  have hmR : (25165824 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have s3 : (3 * 2 ^ 23 : ℝ) ≤ (m : ℝ) := by
    rw [show (3 * 2 ^ 23 : ℝ) = 25165824 by norm_num]; exact hmR
  have s1 : 1 ≤ T41 m := by
    have : (1 : ℝ) ≤ (T41 m : ℝ) := by linarith
    exact_mod_cast this
  have s2 : 2 * T41 m + 5 ≤ E41 m := by
    have := s1
    unfold T41 at this ⊢
    omega
  have s7 : kfst14 d ≤ klst14 d ∧ klst14 d ≤ 16 := by
    unfold kfst14 klst14; constructor <;> split_ifs <;> omega
  have hk8 : 8 ≤ kfst14 d := by unfold kfst14; split_ifs <;> omega
  have s6 : ∀ k, kfst14 d ≤ k → k ≤ klst14 d →
      (m / (Kg14 d * 2 ^ k)) * (Kg14 d * 2 ^ k) = m ∧ gd14 d ∣ Kg14 d * 2 ^ k := by
    intro k hk hk'
    have hdv := a4_dvd14 (k := k) hm s5 (by have := s7.2; omega)
    exact ⟨Nat.div_mul_cancel hdv.1, hdv.2⟩
  have s8 : (∀ k, kfst14 d ≤ k → k ≤ klst14 d → uk14 (k + 1) ≤ uk14 k) ∧ 0 ≤ uk14 (klst14 d + 1) := by
    refine ⟨fun k hk hk' => F12S.R14.a2_uk_mono k (by omega) (by have := s7.2; omega), ?_⟩
    exact F12S.R14.a2_uk_nonneg _ (by unfold klst14; split_ifs <;> omega) (by have := s7.2; omega)
  -- the body of `R14Skel.lean`
  by_contra hcon
  push Not at hcon
  have hlen := hT.len
  obtain ⟨w, hw, hmass, hcert, hsub⟩ :=
    seg_cert13 s0 hT.x1 hT.xm hT.eps hT.seg s1 s2 (k₀ := lo + (T41 m : ℤ) - 1) (by omega) (by omega)
  have key := nest_sum (Finset.Icc 1 (2 * m - 1))
    (fun h : ℕ => 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h)
    (fun h : ℕ => ‖Ucub m (Fq m X 0 1 c₀) (T41 m) (lo + (T41 m : ℤ) - 1) h‖)
    (fun h _ => mul_nonneg (mul_nonneg (by norm_num) (x2_Fmin_nonneg _)) (hw h).1)
    (fun (k : ℕ) (h : ℕ) => (m / (Kg14 d * 2 ^ k)) ∣ h) (kfst14 d) (klst14 d) s7.1 uk14
    (fun k => 2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) + (Kg14 d : ℝ) * 2 ^ k / (T41 m : ℝ)) *
      (((m : ℝ) + 1) / m))
    (2 * ((m : ℝ) + 1) / (T41 m : ℝ)) s8.1 s8.2
    (fun h hh => le_of_lt (hcon _ h (Finset.mem_Icc.mp hh).1 (Finset.mem_Icc.mp hh).2))
    (fun k hk hk' h _ hout => by
      obtain ⟨r, a, hr, ha, hrel⟩ := red_exists (m := m) (by omega) X h
      have hrel' : (h : ℤ) * ((d : ℤ) * Z) * r = a * m := by rw [← hT.hX]; exact hrel
      have hr2 := sub_r14 hT.i23 hT.hm s5 hT.oddZ hr ha hrel' (by have := s7.2; omega) hout
      exact le_of_lt (ubound_r14 hT _ hr ha hrel (k := k + 1) (by omega) (by omega) hr2))
    (fun k hk hk' => by
      have h4 := hsub (m / (Kg14 d * 2 ^ k)) (Kg14 d * 2 ^ k) (s6 k hk hk').1
        (by rw [hT.gx]; exact (s6 k hk hk').2)
      rw [hT.gx] at h4
      push_cast at h4
      exact h4)
    hmass
  have hc := cost14 s5 s3 s4
  have e : ∑ h ∈ Finset.Icc 1 (2 * m - 1),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X 0 1 c₀) (T41 m) (lo + (T41 m : ℤ) - 1) h‖ * w h =
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h *
          ‖Ucub m (Fq m X 0 1 c₀) (T41 m) (lo + (T41 m : ℤ) - 1) h‖ :=
    Finset.sum_congr rfl (fun h _ => by ring)
  rw [e] at hcert
  linarith

end F12S.R14
