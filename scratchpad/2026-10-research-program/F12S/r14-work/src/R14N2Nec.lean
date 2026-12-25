import R14R3Two

/-!
# Round 14, leg N2 (`R14N2Nec`): TD §4.2, assembled

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- `E = ⌈.084m⌉ ≥ .084m` -/
lemma n2_E14 (m : ℕ) : 84 * m ≤ E41 m * 1000 := by
  show 84 * m ≤ (84 * m + 1000 - 1) / 1000 * 1000
  omega

lemma n2_big14 {i : ℕ} (k : ℕ) (hk : k ≤ i) : 3 * 2 ^ k ≤ 3 * 2 ^ i :=
  Nat.mul_le_mul_left 3 (Nat.pow_le_pow_right (by norm_num) hk)

/-- N2 `nec_even14` (TD §4.2, assembled): the even alternative is impossible for `d = 1, 8` (R2), and for
`d = 3` it gives TD (6), which is impossible for `i ≥ 25` (R1 with `q = 2`, `D = 2`). The scalar conditions of R1,
R2, R3 at `m ≥ 3·2^23` are in `chain14.py` (F); the body is in `R14Skel.lean` with them open -/
theorem nec_even14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hq2 : q < 4 * d * Rev14 d)
    (hH : Odd H) (ht : t % 4 = 2) (htb : |t| < Beven14 d) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    d = 3 ∧ i ≤ 24 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 444000 ∧ (m : ℤ) ∣ 2 * Z - t' := by
  have hi23 := hT.i23
  have hm := hT.hm
  have hbig : 25165824 ≤ m := by
    have := n2_big14 23 hi23
    norm_num at this
    omega
  have hE := n2_E14 m
  have hmz : (25165824 : ℤ) ≤ m := by exact_mod_cast hbig
  rcases hT.row with ⟨hd, h3⟩ | hd
  · exfalso
    have hRev : Rev14 d = 384 := by rcases hd with rfl | rfl <;> rfl
    have hBe : Beven14 d = 6300 := by rcases hd with rfl | rfl <;> rfl
    rw [hRev] at hq2
    rw [hBe] at htb
    have hdD : (d : ℤ) * (Dint14 d : ℤ) ≤ 24 := by
      rcases hd with rfl | rfl
      · rw [show Dint14 1 = 12 from rfl]; norm_num
      · rw [show Dint14 8 = 3 from rfl]; norm_num
    have hdD0 : (0 : ℤ) ≤ (d : ℤ) * (Dint14 d : ℤ) := by positivity
    have s1 : 12 * ((m : ℤ) + 1) * d * Dint14 d * |t| < (m : ℤ) ^ 2 := by
      have hdt : (d : ℤ) * (Dint14 d : ℤ) * |t| ≤ 24 * 6299 := by
        have ha := abs_nonneg t
        have ht' : |t| ≤ 6299 := by omega
        calc (d : ℤ) * (Dint14 d : ℤ) * |t| ≤ 24 * |t| := mul_le_mul_of_nonneg_right hdD ha
          _ ≤ 24 * 6299 := by linarith
      have hpos : (0 : ℤ) ≤ 12 * ((m : ℤ) + 1) := by positivity
      have h1 : 12 * ((m : ℤ) + 1) * d * Dint14 d * |t| ≤ 12 * ((m : ℤ) + 1) * (24 * 6299) := by
        calc 12 * ((m : ℤ) + 1) * d * Dint14 d * |t| = 12 * ((m : ℤ) + 1) * ((d : ℤ) * (Dint14 d : ℤ) * |t|) := by ring
          _ ≤ 12 * ((m : ℤ) + 1) * (24 * 6299) := mul_le_mul_of_nonneg_left hdt hpos
      nlinarith
    have s2 : 3 * (m / (4 * d * Dint14 d)) + 2 * q * Dint14 d + 6 ≤ E41 m := by
      rcases hd with rfl | rfl
      · rw [show Dint14 1 = 12 from rfl]; omega
      · rw [show Dint14 8 = 3 from rfl]; omega
    exact three_centres14 hi23 hm hd hT.hX h3 hT.len hT.seg.cinj hq hH ht hrel s1 s2
  · subst hd
    have hX : X = 3 * Z := by
      have h := hT.hX
      push_cast at h
      exact h
    have hBe : Beven14 3 = 2310 := rfl
    have hRev : Rev14 3 = 128 := rfl
    rw [hBe] at htb
    rw [hRev] at hq2
    have s3 : 2 * (m / 24) + 4 * q + 6 ≤ E41 m := by omega
    obtain ⟨H', t', hH', ht', hrel', hb⟩ :=
      two_centres14 hi23 hm hX hT.oddZ hT.len hT.seg.cinj hq hH ht hrel s3
    have hb' : |t'| < 444000 := by
      by_contra hc
      have hc' : (444000 : ℤ) ≤ |t'| := not_lt.mp hc
      have k1 : (m : ℤ) * 444000 ≤ (m : ℤ) * |t'| := mul_le_mul_of_nonneg_left hc' (by positivity)
      have k2 : 192 * ((m : ℤ) + 1) * |t| ≤ 192 * ((m : ℤ) + 1) * 2309 :=
        mul_le_mul_of_nonneg_left (by omega) (by positivity)
      linarith
    by_cases hi24 : i ≤ 24
    · exact ⟨rfl, hi24, t', ht', hb', ⟨H', by linarith⟩⟩
    · exfalso
      have hbig25 : 3 * 2 ^ 25 ≤ m := by rw [hm]; exact n2_big14 25 (by omega)
      have hD : Dint14 3 = 2 := rfl
      have s5 : 71 * ((3 : ℕ) : ℤ) * |t'| * ((2 : ℕ) : ℤ) * ((Dint14 3 : ℕ) : ℤ) ^ 2 ≤ 10 * (m : ℤ) := by
        rw [hD]
        have : (3 * 2 ^ 25 : ℤ) ≤ m := by exact_mod_cast hbig25
        push_cast
        norm_num at this ⊢
        linarith
      have s6 : m / (4 * 3 * Dint14 3) + 4 * 2 * Dint14 3 + 6 ≤ E41 m := by
        rw [hD]
        omega
      exact refl_int41 (q := 2) (c₁ := 0) (η := 1) (H := H') (t := t') (by omega) hm
        (Or.inr (Or.inr rfl)) hT.hX (Or.inl rfl) (dvd_zero _) hT.len hT.seg.cinj (by decide) hH' ht'
        (by push_cast; linarith) s5 s6

end F12S.R14
