import R13Layer

/-!
# Round 13 design sketch, part 4: two consumer legs assembled (`R13Skel`)

SKETCH FILE (`F12S/DESIGN-ROUND13.md` Part 4), not a leg and not part of the round. It checks that the frozen
statements of `R13Layer` fit each other where a leg uses several of them: N2 (`nec_even` from R1, R2, R3) and
A4 (`claim13` from M5, A1, A1b, A1c, A2, A3). What is left open here (hypotheses `s…` of the examples, and
`sorry` where marked) is scalar: inequalities between the constants at `m ≥ 9·2^21`, recomputed exactly in
`F12S/design13-work/chain13.py`, and the monotonicity of the table `uk`. A Lean check of the assembly of a
written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R13.Skel

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- N2 `nec_even` from R2 `three_centres`, R3 `two_centres`, R1 `refl_int13`; `s1`–`s6` are the scalar
conditions (chain13.py: A5, A6, A7) -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hH : Odd H) (ht : t % 4 = 2)
    (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (s1 : d = 1 ∨ d = 8 → 324 * ((m : ℤ) + 1) * d * |t| < (m : ℤ) ^ 2)
    (s2 : d = 1 ∨ d = 8 → 3 * (m / (36 * d)) + 18 * q + 6 ≤ E39 m)
    (s3 : d = 9 → 3 * (m / 36) + 2 * q + 6 ≤ E39 m)
    (s4 : ∀ t' : ℤ, (m : ℤ) * |t'| < 72 * ((m : ℤ) + 1) * |t| → |t'| < 1261000)
    (s5 : ∀ t' : ℤ, 27 ≤ i → |t'| < 1261000 →
      71 * ((9 : ℕ) : ℤ) * |t'| * ((2 : ℕ) : ℤ) * ((Dint 9 : ℕ) : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (s6 : m / (4 * 9 * Dint 9) + 4 * 2 * Dint 9 + 6 ≤ E39 m) :
    d = 9 ∧ i ≤ 26 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 1261000 ∧ (m : ℤ) ∣ 2 * Z - t' := by
  rcases hT.row with ⟨hd, h3⟩ | ⟨hd, h3⟩
  · exact (three_centres hT.i21 hT.hm hd hT.hX h3 hT.len hT.seg.cinj hq hH ht hrel (s1 hd) (s2 hd)).elim
  · subst hd
    have hX : X = 9 * Z := by
      have h := hT.hX
      push_cast at h
      exact h
    obtain ⟨H', t', hH', ht', hrel', hb⟩ :=
      two_centres hT.i21 hT.hm hX hT.oddZ hT.len hT.seg.cinj hq hH ht hrel (s3 rfl)
    have hb' := s4 t' hb
    by_cases hi26 : i ≤ 26
    · exact ⟨rfl, hi26, t', ht', hb', ⟨H', by linarith⟩⟩
    · exfalso
      have hi21 := hT.i21
      exact refl_int13 (q := 2) (c₁ := 0) (η := 1) (H := H') (t := t') (by omega) hT.hm
        (Or.inr (Or.inr rfl)) hT.hX (Or.inl rfl) (dvd_zero _) hT.len hT.seg.cinj (by decide) hH' ht'
        (by push_cast; linarith) (s5 t' (by omega) hb') s6

/-- A4 `claim13` from M5 `seg_cert13`, A1 `ubound_r`, A1b `red_exists`, A1c `sub_r`, A2 `cost13`,
A3 `nest_sum`; `s1`–`s7` are scalar facts of `m = 9·2^i ≥ 9·2^21` (round 12's `c4_T`, chain13.py) -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi)
    (s0 : 2 ≤ m) (s1 : 1 ≤ T39 m) (s2 : 2 * T39 m + 5 ≤ E39 m) (s3 : (9 * 2 ^ 21 : ℝ) ≤ (m : ℝ))
    (s4 : 4439 / 100000 * (m : ℝ) ≤ (T39 m : ℝ)) (s5 : d = 1 ∨ d = 8 ∨ d = 9)
    (s6 : ∀ k, kfst d ≤ k → k ≤ klst d →
      (m / (Kgrid d * 2 ^ k)) * (Kgrid d * 2 ^ k) = m ∧ gd d ∣ Kgrid d * 2 ^ k)
    (s7 : kfst d ≤ klst d ∧ klst d ≤ 17)
    (s8 : (∀ k, kfst d ≤ k → k ≤ klst d → uk (k + 1) ≤ uk k) ∧ 0 ≤ uk (klst d + 1)) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ := by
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

end F12S.R13.Skel
