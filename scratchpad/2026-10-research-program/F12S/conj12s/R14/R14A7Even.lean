import R14Defs
import R12C0Cube
import R12C4Even
import R14A0T
import R14A6Theta

/-!
# Round 14, leg A7 (`R14A7Even`): TD §4.1: even `r`

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- the divisors of `3·2^i` below `512` are at most `384` -/
lemma a7_rev {i m r : ℕ} (hm : m = 3 * 2 ^ i) (hr : r ∣ m) (hr1 : 1 ≤ r) (hr2 : r < 512) : r ≤ 384 := by
  obtain ⟨j, r', hr', rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd (n := r) (by omega) 2 (by norm_num)
  have hcop : Nat.Coprime r' (2 ^ i) :=
    Nat.Coprime.pow_right i (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr hr'))
  have hr'3 : r' ∣ 3 := by
    have h1 : r' ∣ 3 * 2 ^ i := (Dvd.intro_left _ rfl).trans (hm ▸ hr)
    exact hcop.dvd_of_dvd_mul_right h1
  have hr'le : r' ≤ 3 := Nat.le_of_dvd (by norm_num) hr'3
  have hr'1 : 1 ≤ r' := by
    rcases Nat.eq_zero_or_pos r' with h0 | h0
    · rw [h0] at hr1; omega
    · exact h0
  have hj : j ≤ 8 := by
    by_contra hj
    have h1 : 2 ^ 9 ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : 2 ^ j ≤ 2 ^ j * r' := Nat.le_mul_of_pos_right _ hr'1
    omega
  clear hr hcop hr' hm hr1
  revert hr'3 hr2
  interval_cases j <;> interval_cases r' <;> decide

/-- A7 `inv_even14` (TD §3 and the last lines of §4.1): for even `r` (`r ≤ 384`, resp. `128`), `q = 2N < 4dr`,
`qZ = mH + t`, `H` odd, `t ≡ 2 (mod 4)`, `|t| < 6300` (`d = 1, 8`), `< 2310` (`d = 3`). From `cube_bounds` (third
bound, `θ = ‖NZ/m + 1/2‖ > 0`) and A6a with `R = r ≤ Rev14 d` -/
theorem inv_even14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hr2 : r < 2 ^ kfst14 d) (heven : r % 2 = 0) (hcop : Nat.Coprime N r)
    (hrel : h * d * r = N * m)
    (hU : uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖) :
    ∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev14 d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven14 d ∧
      (q : ℤ) * Z = (m : ℤ) * H + t := by
  have hi23 := hT.i23
  have hm := hT.hm
  have hX := hT.hX
  have hZodd := hT.oddZ
  have hmbig : 3 * 2 ^ 23 ≤ m := by
    rw [hm]; exact Nat.mul_le_mul_left 3 (Nat.pow_le_pow_right (by norm_num) hi23)
  have hmbig' : 25165824 ≤ m := by norm_num at hmbig; exact hmbig
  have hm0 : 0 < m := by omega
  have hmZ : (m : ℤ) = 3 * 2 ^ i := by exact_mod_cast hm
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by rcases hT.row with ⟨h1, _⟩ | h1 <;> omega
  -- `r | m`, and `r | 2^i` for `d = 3`
  have hrm : r ∣ m := hcop.symm.dvd_of_dvd_mul_left ⟨h * d, by rw [← hrel]; ring⟩
  -- `r ≤ Rev14 d`
  have hrRev : r ≤ Rev14 d := by
    rcases hT.row with ⟨hd18, _⟩ | hd3
    · have hk : kfst14 d = 9 := by unfold kfst14; split_ifs <;> omega
      have hRev : Rev14 d = 384 := by unfold Rev14; split_ifs <;> omega
      rw [hk] at hr2
      rw [hRev]
      exact a7_rev hm hrm hr1 (by norm_num at hr2; exact hr2)
    · subst hd3
      have h1 : h * r * 3 = N * 2 ^ i * 3 := by rw [hm] at hrel; linarith
      have h2 : h * r = N * 2 ^ i := Nat.eq_of_mul_eq_mul_right (by norm_num) h1
      have h3 : r ∣ 2 ^ i := hcop.symm.dvd_of_dvd_mul_left ⟨h, by rw [← h2]; ring⟩
      obtain ⟨j, hj, rfl⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp h3
      have hk : kfst14 3 = 8 := rfl
      rw [hk] at hr2
      have hj7 : j ≤ 7 := by
        by_contra hc
        have : 2 ^ 8 ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
        omega
      show 2 ^ j ≤ 128
      calc 2 ^ j ≤ 2 ^ 7 := Nat.pow_le_pow_right (by norm_num) hj7
        _ = 128 := by norm_num
  -- `Z` prime to `r`, `N` prime to `r`
  have hZr : IsCoprime Z (r : ℤ) := by
    rcases hT.row with ⟨_, h3⟩ | hd3
    · have hc9 : IsCoprime ((9 : ℤ) * 2 ^ i) Z := c4_cop3 hZodd h3 i
      have hc : IsCoprime ((m : ℤ)) Z := by
        rw [hmZ]; exact hc9.of_isCoprime_of_dvd_left ⟨3, by ring⟩
      exact hc.symm.of_isCoprime_of_dvd_right (Int.natCast_dvd_natCast.mpr hrm)
    · subst hd3
      have h1 : h * r * 3 = N * 2 ^ i * 3 := by rw [hm] at hrel; linarith
      have h2 : h * r = N * 2 ^ i := Nat.eq_of_mul_eq_mul_right (by norm_num) h1
      have h3 : r ∣ 2 ^ i := hcop.symm.dvd_of_dvd_mul_left ⟨h, by rw [← h2]; ring⟩
      have h3' : (r : ℤ) ∣ (2 : ℤ) ^ i := by exact_mod_cast Int.natCast_dvd_natCast.mpr h3
      exact (c4_cop2 hZodd i).symm.of_isCoprime_of_dvd_right h3'
  have hNr : IsCoprime (N : ℤ) (r : ℤ) := Nat.isCoprime_iff_coprime.mpr hcop
  have hA : Int.gcd ((N : ℤ) * Z) r = 1 := Int.isCoprime_iff_gcd_eq_one.mp (hNr.mul_left hZr)
  have hrelA : (h : ℤ) * X * r = ((N : ℤ) * Z) * m := by
    rw [hX, show (h : ℤ) * ((d : ℤ) * Z) * r = ((h * d * r : ℕ) : ℤ) * Z by push_cast; ring, hrel]
    push_cast; ring
  -- `N` odd
  have hNodd : Odd (N : ℤ) := by
    have hN2 : ¬ 2 ∣ N := by
      intro h2
      have h2r : 2 ∣ r := Nat.dvd_of_mod_eq_zero heven
      have := Nat.dvd_gcd h2 h2r
      rw [Nat.Coprime.gcd_eq_one hcop] at this
      omega
    have : N % 2 = 1 := by omega
    exact ⟨((N / 2 : ℕ) : ℤ), by omega⟩
  -- `N < 2dr`
  have hN2dr : N < 2 * d * r := by
    have hdr : 1 ≤ d * r := Nat.one_le_iff_ne_zero.mpr (by rcases hd with rfl | rfl | rfl <;> omega)
    have h1 : N * m < 2 * d * r * m := by
      rw [← hrel]
      have : h * (d * r) < 2 * m * (d * r) := Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
      calc h * d * r = h * (d * r) := by ring
        _ < 2 * m * (d * r) := this
        _ = 2 * d * r * m := by ring
    exact Nat.lt_of_mul_lt_mul_right h1
  -- the third bound of `cube_bounds`
  have hTc := t41_ge (m := m) (by omega)
  have hmR : (25165824 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have hT1 : 1 ≤ T41 m := by
    have : (1 : ℝ) ≤ (T41 m : ℝ) := by linarith
    exact_mod_cast this
  have hc := cube_bounds (m := m) (X := X) (c₁ := 0) (η := 1) (by omega) c₀ (Or.inl rfl) hT1 k₀ hr1 hA
    hrelA (by simp)
  dsimp only at hc
  obtain ⟨-, -, b3, -⟩ := hc
  have hηr : (if r % 2 = 0 then (1 / 2 : ℝ) else 0) = 1 / 2 := by simp [heven]
  rw [hηr, x3_rpow] at b3
  generalize hy : (((N : ℤ) * Z : ℤ) : ℝ) / m + 1 / 2 = y at b3
  set R0 : ℤ := round y with hR0
  obtain ⟨t, htd⟩ : ∃ t : ℤ, t = 2 * ((N : ℤ) * Z) - m * (2 * R0 - 1) := ⟨_, rfl⟩
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm0
  have hmR0 : (m : ℝ) ≠ 0 := hmpos.ne'
  have htR : (t : ℝ) = 2 * m * (y - R0) := by
    rw [htd, ← hy]
    push_cast
    field_simp
    ring
  have ht4 : t % 4 = 2 := by
    obtain ⟨w, hw⟩ : Odd ((N : ℤ) * Z) := hNodd.mul hZodd
    obtain ⟨j, hj⟩ : ∃ j, i = j + 2 := ⟨i - 2, by omega⟩
    obtain ⟨m', hm'⟩ : (4 : ℤ) ∣ (m : ℤ) := ⟨3 * 2 ^ j, by rw [hmZ, hj, pow_add]; ring⟩
    rw [htd, hw, hm', show 2 * (2 * w + 1) - 4 * m' * (2 * R0 - 1) = 2 + 4 * (w - m' * (2 * R0 - 1)) by ring,
      Int.add_mul_emod_self_left]
    norm_num
  have ht0 : t ≠ 0 := by intro h0; rw [h0] at ht4; norm_num at ht4
  have hθt : |(t : ℝ)| = 2 * m * |y - R0| := by
    rw [htR, abs_mul, abs_of_pos (by linarith)]
  have hθpos : 0 < |y - R0| := by
    have : 0 < |(t : ℝ)| := by
      rw [abs_pos]; exact_mod_cast ht0
    rw [hθt] at this
    exact pos_of_mul_pos_right this (by positivity)
  -- A6a
  have hk0 : kfst14 d = 9 ∨ kfst14 d = 8 := by unfold kfst14; split_ifs <;> simp
  have hγ : (442 / 10000 : ℝ) ≤ uk14 (kfst14 d) := by
    rcases hk0 with h9 | h8
    · rw [h9, uk14, show ukq14 9 = 442 / 10000 by rfl]; push_cast; norm_num
    · rw [h8, uk14, show ukq14 8 = 626 / 10000 by rfl]; push_cast; norm_num
  have hRR : (r : ℝ) ≤ 384 := by
    have : r ≤ 384 := le_trans hrRev (by unfold Rev14; split_ifs <;> omega)
    exact_mod_cast this
  have hMR : (3 * 2 ^ 23 : ℝ) ≤ m := by
    rw [show (3 * 2 ^ 23 : ℝ) = 25165824 by norm_num]; exact hmR
  obtain ⟨-, hth⟩ := theta14 hγ hU (b3 hθpos) hθpos (abs_sub_round y) (by positivity) hRR hTc hMR
  -- `r·√r ≤ Rev·√Rev` (upper bound), then `2mθ < Beven14 d`
  generalize hθ : |y - R0| = θ at hth hθt
  have hθ0 : 0 ≤ θ := by rw [← hθ]; exact abs_nonneg _
  have hmθ0 : 0 ≤ (m : ℝ) * θ := mul_nonneg hmpos.le hθ0
  have htlt : |t| < Beven14 d := by
    have hreal : |(t : ℝ)| < (Beven14 d : ℝ) := by
      rw [hθt]
      rcases hT.row with ⟨hd18, _⟩ | hd3
      · have hB : Beven14 d = 6300 := by unfold Beven14; split_ifs <;> omega
        have hk : kfst14 d = 9 := by unfold kfst14; split_ifs <;> omega
        have hR384 : (r : ℝ) ≤ 384 := hRR
        have hsq : √(r : ℝ) ≤ 19596 / 1000 := by
          calc √(r : ℝ) ≤ √((19596 / 1000) ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
            _ = 19596 / 1000 := Real.sqrt_sq (by norm_num)
        have hRs : (r : ℝ) * √(r : ℝ) ≤ 384 * (19596 / 1000) :=
          mul_le_mul hR384 hsq (Real.sqrt_nonneg _) (by norm_num)
        have hγ9 : (442 / 10000 : ℝ) ≤ uk14 (kfst14 d) := by
          rw [hk, uk14, show ukq14 9 = 442 / 10000 by rfl]; push_cast; norm_num
        rw [hB]; push_cast
        by_contra hc
        push Not at hc
        have h1 : (3150 : ℝ) ≤ (m : ℝ) * θ := by linarith
        have h3 : 442 / 10000 * (314 / 100 * (4199 / 100000) * 3150) ^ 2 ≤
            uk14 (kfst14 d) * (314 / 100 * (4199 / 100000) * ((m : ℝ) * θ)) ^ 2 := by
          have e1 : (314 / 100 * (4199 / 100000) * 3150 : ℝ) ^ 2 ≤
              (314 / 100 * (4199 / 100000) * ((m : ℝ) * θ)) ^ 2 :=
            pow_le_pow_left₀ (by norm_num) (by nlinarith) 2
          exact mul_le_mul hγ9 e1 (by positivity) (by linarith)
        have hnum : (384 * (19596 / 1000) : ℝ) < 442 / 10000 * (314 / 100 * (4199 / 100000) * 3150) ^ 2 := by
          norm_num
        linarith
      · have hB : Beven14 d = 2310 := by unfold Beven14; split_ifs; omega
        have hk : kfst14 d = 8 := by unfold kfst14; split_ifs; omega
        have hR128 : (r : ℝ) ≤ 128 := by
          have : r ≤ 128 := by
            have hRev : Rev14 d = 128 := by unfold Rev14; split_ifs; omega
            rw [← hRev]; exact hrRev
          exact_mod_cast this
        have hsq : √(r : ℝ) ≤ 113138 / 10000 := by
          calc √(r : ℝ) ≤ √((113138 / 10000) ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
            _ = 113138 / 10000 := Real.sqrt_sq (by norm_num)
        have hRs : (r : ℝ) * √(r : ℝ) ≤ 128 * (113138 / 10000) :=
          mul_le_mul hR128 hsq (Real.sqrt_nonneg _) (by norm_num)
        have hγ8 : (626 / 10000 : ℝ) ≤ uk14 (kfst14 d) := by
          rw [hk, uk14, show ukq14 8 = 626 / 10000 by rfl]; push_cast; norm_num
        rw [hB]; push_cast
        by_contra hc
        push Not at hc
        have h1 : (1155 : ℝ) ≤ (m : ℝ) * θ := by linarith
        have h3 : 626 / 10000 * (314 / 100 * (4199 / 100000) * 1155) ^ 2 ≤
            uk14 (kfst14 d) * (314 / 100 * (4199 / 100000) * ((m : ℝ) * θ)) ^ 2 := by
          have e1 : (314 / 100 * (4199 / 100000) * 1155 : ℝ) ^ 2 ≤
              (314 / 100 * (4199 / 100000) * ((m : ℝ) * θ)) ^ 2 :=
            pow_le_pow_left₀ (by norm_num) (by nlinarith) 2
          exact mul_le_mul hγ8 e1 (by positivity) (by linarith)
        have hnum : (128 * (113138 / 10000) : ℝ) < 626 / 10000 * (314 / 100 * (4199 / 100000) * 1155) ^ 2 := by
          norm_num
        linarith
    have : ((|t| : ℤ) : ℝ) < ((Beven14 d : ℤ) : ℝ) := by rw [Int.cast_abs]; exact hreal
    exact_mod_cast this
  -- the conclusion
  refine ⟨2 * N, 2 * R0 - 1, t, even_two_mul _, ?_, ⟨R0 - 1, by ring⟩, ht4, htlt, ?_⟩
  · calc 2 * N < 2 * (2 * d * r) := by omega
      _ = 4 * d * r := by ring
      _ ≤ 4 * d * Rev14 d := Nat.mul_le_mul_left _ hrRev
  · rw [htd]; push_cast; ring

end F12S.R14
