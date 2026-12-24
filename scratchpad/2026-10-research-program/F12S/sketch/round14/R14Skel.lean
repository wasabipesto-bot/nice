import R14N2Nec
import R14A4Claim
import R14A2Cost

/-!
# Round 14 design sketch: two consumer legs assembled (`R14Skel`)

SKETCH FILE (`F12S/DESIGN-ROUND14.md` Part 4), not a leg and not part of the round. It checks that the frozen
statements fit each other where a leg uses several of them: N2 (`nec_even14` from R1, R2, R3) and A4 (`claim14`
from round 13's M5 `seg_cert13`, A1b `red_exists`, A3 `nest_sum` and this round's A1, A1c, A2). What is left open
here (the hypotheses `s…` of the examples) is scalar: inequalities between the constants at `m ≥ 3·2^23`,
recomputed exactly in `F12S/design14-work/chain14.py`, and the monotonicity of the table `uk14`. The builders of
N2 and A4 start from these bodies and close the scalar conditions. Part of a Lean check of the assembly of a
written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14.Skel

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- N2 `nec_even14` from R2 `three_centres14`, R3 `two_centres14`, R1 `refl_int41`; `s1`–`s6` are the scalar
conditions (chain14.py, F) -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hH : Odd H) (ht : t % 4 = 2)
    (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (s1 : d = 1 ∨ d = 8 → 12 * ((m : ℤ) + 1) * d * Dint14 d * |t| < (m : ℤ) ^ 2)
    (s2 : d = 1 ∨ d = 8 → 3 * (m / (4 * d * Dint14 d)) + 2 * q * Dint14 d + 6 ≤ E41 m)
    (s3 : d = 3 → 2 * (m / 24) + 4 * q + 6 ≤ E41 m)
    (s4 : ∀ t' : ℤ, (m : ℤ) * |t'| < 192 * ((m : ℤ) + 1) * |t| → |t'| < 444000)
    (s5 : ∀ t' : ℤ, 25 ≤ i → |t'| < 444000 →
      71 * ((3 : ℕ) : ℤ) * |t'| * ((2 : ℕ) : ℤ) * ((Dint14 3 : ℕ) : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (s6 : m / (4 * 3 * Dint14 3) + 4 * 2 * Dint14 3 + 6 ≤ E41 m) :
    d = 3 ∧ i ≤ 24 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 444000 ∧ (m : ℤ) ∣ 2 * Z - t' := by
  rcases hT.row with ⟨hd, h3⟩ | hd
  · exact (three_centres14 hT.i23 hT.hm hd hT.hX h3 hT.len hT.seg.cinj hq hH ht hrel (s1 hd) (s2 hd)).elim
  · subst hd
    have hX : X = 3 * Z := by
      have h := hT.hX
      push_cast at h
      exact h
    obtain ⟨H', t', hH', ht', hrel', hb⟩ :=
      two_centres14 hT.i23 hT.hm hX hT.oddZ hT.len hT.seg.cinj hq hH ht hrel (s3 rfl)
    have hb' := s4 t' hb
    by_cases hi24 : i ≤ 24
    · exact ⟨rfl, hi24, t', ht', hb', ⟨H', by linarith⟩⟩
    · exfalso
      have hi23 := hT.i23
      exact refl_int41 (q := 2) (c₁ := 0) (η := 1) (H := H') (t := t') (by omega) hT.hm
        (Or.inr (Or.inr rfl)) hT.hX (Or.inl rfl) (dvd_zero _) hT.len hT.seg.cinj (by decide) hH' ht'
        (by push_cast; linarith) (s5 t' (by omega) hb') s6

/-- A4 `claim14` from M5 `seg_cert13`, A1 `ubound_r14`, A1b `red_exists`, A1c `sub_r14`, A2 `cost14`,
A3 `nest_sum`; `s0`–`s8` are scalar facts of `m = 3·2^i ≥ 3·2^23` (A0 `t41_ge`, chain14.py) -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi)
    (s0 : 2 ≤ m) (s1 : 1 ≤ T41 m) (s2 : 2 * T41 m + 5 ≤ E41 m) (s3 : (3 * 2 ^ 23 : ℝ) ≤ (m : ℝ))
    (s4 : 4199 / 100000 * (m : ℝ) ≤ (T41 m : ℝ)) (s5 : d = 1 ∨ d = 8 ∨ d = 3)
    (s6 : ∀ k, kfst14 d ≤ k → k ≤ klst14 d →
      (m / (Kg14 d * 2 ^ k)) * (Kg14 d * 2 ^ k) = m ∧ gd14 d ∣ Kg14 d * 2 ^ k)
    (s7 : kfst14 d ≤ klst14 d ∧ klst14 d ≤ 16)
    (s8 : (∀ k, kfst14 d ≤ k → k ≤ klst14 d → uk14 (k + 1) ≤ uk14 k) ∧ 0 ≤ uk14 (klst14 d + 1)) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ := by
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

end F12S.R14.Skel
