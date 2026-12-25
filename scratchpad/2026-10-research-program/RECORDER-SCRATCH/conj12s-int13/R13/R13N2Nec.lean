import R13R3Two
import R13Defs

/-!
# Round 13, leg N2: `nec_even` (NB §3, assembled)

The body of the design's skeleton (`sketch/round13/R13Skel.lean`, first example) with its six scalar conditions
closed here: R2 `three_centres` for `d = 1, 8` (size and room from `|t| < 6000`, `q < 1536d`, `m ≥ 9·2^21`), R3
`two_centres` for `d = 9` (room from `q < 36864`; `|t′| < 1261000` from `|t| < 17500`), and for `i ≥ 27` R1
`refl_int13` with `q = 2`, `D = 2` (size `5112·|t′| ≤ 10m` from `m ≥ 9·2^27`). Helpers carry the prefix `n2_`.
Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- `E = ⌈.0888m⌉ ≥ .0888m` (round 12's `f1_E`) -/
lemma n2_E (m : ℕ) : 111 * m ≤ E39 m * 1250 := by
  show 111 * m ≤ (111 * m + 1250 - 1) / 1250 * 1250
  omega

lemma n2_big {i : ℕ} (k : ℕ) (hk : k ≤ i) : 9 * 2 ^ k ≤ 9 * 2 ^ i :=
  Nat.mul_le_mul_left 9 (Nat.pow_le_pow_right (by norm_num) hk)

/-- N2 `nec_even` (NB §3, assembled) -/
theorem nec_even {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hq2 : q < 4 * d * Rev d)
    (hH : Odd H) (ht : t % 4 = 2) (htb : |t| < Beven d) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    d = 9 ∧ i ≤ 26 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 1261000 ∧ (m : ℤ) ∣ 2 * Z - t' := by
  have hi21 := hT.i21
  have hm := hT.hm
  have hbig : 18874368 ≤ m := by
    have := n2_big 21 hi21
    norm_num at this
    omega
  have hE := n2_E m
  have hmz : (18874368 : ℤ) ≤ m := by exact_mod_cast hbig
  rcases hT.row with ⟨hd, h3⟩ | ⟨hd, h3⟩
  · exfalso
    have hd8 : d ≤ 8 := by omega
    have hRev : Rev d = 384 := by rcases hd with rfl | rfl <;> rfl
    have hBe : Beven d = 6000 := by rcases hd with rfl | rfl <;> rfl
    rw [hRev] at hq2
    rw [hBe] at htb
    have s1 : 324 * ((m : ℤ) + 1) * d * |t| < (m : ℤ) ^ 2 := by
      have hdt : (d : ℤ) * |t| ≤ 47992 := by
        have ha := abs_nonneg t
        have hd8' : (d : ℤ) ≤ 8 := by exact_mod_cast hd8
        nlinarith
      have hpos : (0 : ℤ) ≤ 324 * ((m : ℤ) + 1) := by positivity
      have h1 : 324 * ((m : ℤ) + 1) * d * |t| ≤ 324 * ((m : ℤ) + 1) * 47992 := by
        calc 324 * ((m : ℤ) + 1) * d * |t| = 324 * ((m : ℤ) + 1) * ((d : ℤ) * |t|) := by ring
          _ ≤ 324 * ((m : ℤ) + 1) * 47992 := mul_le_mul_of_nonneg_left hdt hpos
      nlinarith
    have s2 : 3 * (m / (36 * d)) + 18 * q + 6 ≤ E39 m := by
      rcases hd with rfl | rfl <;> omega
    exact three_centres hi21 hm hd hT.hX h3 hT.len hT.seg.cinj hq hH ht hrel s1 s2
  · subst hd
    have hX : X = 9 * Z := by
      have h := hT.hX
      push_cast at h
      exact h
    have hBe : Beven 9 = 17500 := rfl
    have hRev : Rev 9 = 1024 := rfl
    rw [hBe] at htb
    rw [hRev] at hq2
    have s3 : 3 * (m / 36) + 2 * q + 6 ≤ E39 m := by omega
    obtain ⟨H', t', hH', ht', hrel', hb⟩ :=
      two_centres hi21 hm hX hT.oddZ hT.len hT.seg.cinj hq hH ht hrel s3
    have hb' : |t'| < 1261000 := by
      by_contra hc
      have hc' : (1261000 : ℤ) ≤ |t'| := not_lt.mp hc
      have k1 : (m : ℤ) * 1261000 ≤ (m : ℤ) * |t'| := mul_le_mul_of_nonneg_left hc' (by positivity)
      have k2 : 72 * ((m : ℤ) + 1) * |t| ≤ 72 * ((m : ℤ) + 1) * 17499 :=
        mul_le_mul_of_nonneg_left (by omega) (by positivity)
      linarith
    by_cases hi26 : i ≤ 26
    · exact ⟨rfl, hi26, t', ht', hb', ⟨H', by linarith⟩⟩
    · exfalso
      have hbig27 : 9 * 2 ^ 27 ≤ m := by rw [hm]; exact n2_big 27 (by omega)
      have hD : Dint 9 = 2 := rfl
      have s5 : 71 * ((9 : ℕ) : ℤ) * |t'| * ((2 : ℕ) : ℤ) * ((Dint 9 : ℕ) : ℤ) ^ 2 ≤ 10 * (m : ℤ) := by
        rw [hD]
        have : (9 * 2 ^ 27 : ℤ) ≤ m := by exact_mod_cast hbig27
        push_cast
        norm_num at this ⊢
        linarith
      have s6 : m / (4 * 9 * Dint 9) + 4 * 2 * Dint 9 + 6 ≤ E39 m := by
        rw [hD]
        omega
      exact refl_int13 (q := 2) (c₁ := 0) (η := 1) (H := H') (t := t') (by omega) hm
        (Or.inr (Or.inr rfl)) hT.hX (Or.inl rfl) (dvd_zero _) hT.len hT.seg.cinj (by decide) hH' ht'
        (by push_cast; linarith) s5 s6

end F12S.R13
