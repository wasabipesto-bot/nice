import R13A6Theta
import R12C4Even
import R13Defs

/-!
# Round 13, leg A7: `inv_even` (NB (4)) (`R13A7Even`)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12. The statement is the frozen one of `sketch/round13/R13Layer.lean`, verbatim.

Proof (the model is round 12's `even_small`): `A = N·Z` is prime to `r` (`Z` is prime to `m`, resp. to `2^i`, and
`r | m`, resp. `r | 2^i`), so round 12's `cube_bounds` applies with `h·X·r = A·m`; `r` even gives
`θ = ‖NZ/m + 1/2‖`. With `y = NZ/m + 1/2`, `H = 2·round(y) − 1` (odd), `t = 2NZ − mH = 2m(y − round y)`:
`t ≡ 2 (mod 4)` (`N` odd, as `r` is even and `N` prime to `r`; `Z` odd; `4 | m`), `θ > 0`, and A6a `theta13`
gives `γ(3.14·.04439·mθ)² ≤ r√r`. The even divisors of `m/d` below `2^k₀` are at most `Rev d` (`a7_rev`), so
`|t| = 2mθ < 6000`, resp. `< 17500` (exact rationals with `√384 ≤ 19.596`, `√1024 = 32`), and
`q = 2N < 4d·r ≤ 4d·Rev d`. Helpers carry the prefix `a7_`.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- the even divisors of `9·2^i` below `512` are at most `384` -/
lemma a7_rev {i m r : ℕ} (hm : m = 9 * 2 ^ i) (hr : r ∣ m) (hr1 : 1 ≤ r) (hr2 : r < 512) : r ≤ 384 := by
  obtain ⟨j, r', hr', rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd (n := r) (by omega) 2 (by norm_num)
  have hcop : Nat.Coprime r' (2 ^ i) :=
    Nat.Coprime.pow_right i (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr hr'))
  have hr'9 : r' ∣ 9 := by
    have h1 : r' ∣ 9 * 2 ^ i := (Dvd.intro_left _ rfl).trans (hm ▸ hr)
    exact hcop.dvd_of_dvd_mul_right h1
  have hr'le : r' ≤ 9 := Nat.le_of_dvd (by norm_num) hr'9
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
  revert hr'9 hr2
  interval_cases j <;> interval_cases r' <;> decide

/-- A7 `inv_even` (NB (4)): for even `r` (`r ≤ 384`, resp. `1024`), `q = 2N < 4dr`, `qZ = mH + t`, `H` odd,
`t ≡ 2 (mod 4)`, `|t| < 6000` (`d = 1, 8`), `< 17500` (`d = 9`). From `cube_bounds` (third bound,
`θ = ‖NZ/m + 1/2‖`) and A6a -/
theorem inv_even {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hr2 : r < 2 ^ kfst d) (heven : r % 2 = 0) (hcop : Nat.Coprime N r)
    (hrel : h * d * r = N * m)
    (hU : uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖) :
    ∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven d ∧
      (q : ℤ) * Z = (m : ℤ) * H + t := by
  have hi21 := hT.i21
  have hm := hT.hm
  have hX := hT.hX
  have hZodd := hT.oddZ
  have hmbig : 9 * 2 ^ 21 ≤ m := by
    rw [hm]; exact Nat.mul_le_mul_left 9 (Nat.pow_le_pow_right (by norm_num) hi21)
  have hmbig' : 18874368 ≤ m := by norm_num at hmbig; exact hmbig
  have hm0 : 0 < m := by omega
  have hmZ : (m : ℤ) = 9 * 2 ^ i := by exact_mod_cast hm
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by rcases hT.row with ⟨h1, _⟩ | ⟨h1, _⟩ <;> omega
  -- `r | m`, and `r | 2^i` for `d = 9`
  have hrm : r ∣ m := hcop.symm.dvd_of_dvd_mul_left ⟨h * d, by rw [← hrel]; ring⟩
  -- `r ≤ Rev d`
  have hrRev : r ≤ Rev d := by
    rcases hT.row with ⟨hd18, _⟩ | ⟨hd9, _⟩
    · have hk : kfst d = 9 := by unfold kfst; split_ifs <;> omega
      have hRev : Rev d = 384 := by unfold Rev; split_ifs <;> omega
      rw [hk] at hr2
      rw [hRev]
      exact a7_rev hm hrm hr1 (by norm_num at hr2; exact hr2)
    · subst hd9
      have h1 : h * r * 9 = N * 2 ^ i * 9 := by rw [hm] at hrel; linarith
      have h2 : h * r = N * 2 ^ i := Nat.eq_of_mul_eq_mul_right (by norm_num) h1
      have h3 : r ∣ 2 ^ i := hcop.symm.dvd_of_dvd_mul_left ⟨h, by rw [← h2]; ring⟩
      obtain ⟨j, hj, rfl⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp h3
      have hk : kfst 9 = 11 := rfl
      rw [hk] at hr2
      have hj10 : j ≤ 10 := by
        by_contra hc
        have : 2 ^ 11 ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
        omega
      show 2 ^ j ≤ 1024
      calc 2 ^ j ≤ 2 ^ 10 := Nat.pow_le_pow_right (by norm_num) hj10
        _ = 1024 := by norm_num
  -- `Z` prime to `r`, `N` prime to `r`
  have hZr : IsCoprime Z (r : ℤ) := by
    rcases hT.row with ⟨_, h3⟩ | ⟨hd9, _⟩
    · have hc : IsCoprime ((m : ℤ)) Z := by rw [hmZ]; exact c4_cop3 hZodd h3 i
      exact hc.symm.of_isCoprime_of_dvd_right (Int.natCast_dvd_natCast.mpr hrm)
    · subst hd9
      have h1 : h * r * 9 = N * 2 ^ i * 9 := by rw [hm] at hrel; linarith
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
  have hTc := c4_T (m := m) (by omega)
  have hmR : (18874368 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have hT1 : 1 ≤ T39 m := by
    have : (1 : ℝ) ≤ (T39 m : ℝ) := by linarith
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
    obtain ⟨m', hm'⟩ : (4 : ℤ) ∣ (m : ℤ) := ⟨9 * 2 ^ j, by rw [hmZ, hj, pow_add]; ring⟩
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
  have hk0 : kfst d = 9 ∨ kfst d = 11 := by unfold kfst; split_ifs <;> simp
  have hγ : (221 / 10000 : ℝ) ≤ uk (kfst d) := by
    rcases hk0 with h9 | h11
    · rw [h9, uk, show ukq 9 = 442 / 10000 by rfl]; push_cast; norm_num
    · rw [h11, uk, show ukq 11 = 221 / 10000 by rfl]; push_cast; norm_num
  have hRR : (r : ℝ) ≤ 1024 := by
    have : r ≤ 1024 := le_trans hrRev (by unfold Rev; split_ifs <;> omega)
    exact_mod_cast this
  have hMR : (9 * 2 ^ 21 : ℝ) ≤ m := by
    rw [show (9 * 2 ^ 21 : ℝ) = 18874368 by norm_num]; exact hmR
  obtain ⟨-, hth⟩ := theta13 hγ hU (b3 hθpos) hθpos (abs_sub_round y) (by positivity) hRR hTc hMR
  -- `r·√r ≤ Rev·√Rev` (upper bound), then `2mθ < Beven d`
  generalize hθ : |y - R0| = θ at hth hθt
  have hθ0 : 0 ≤ θ := by rw [← hθ]; exact abs_nonneg _
  have hmθ0 : 0 ≤ (m : ℝ) * θ := mul_nonneg hmpos.le hθ0
  have htlt : |t| < Beven d := by
    have hreal : |(t : ℝ)| < (Beven d : ℝ) := by
      rw [hθt]
      rcases hT.row with ⟨hd18, _⟩ | ⟨hd9, _⟩
      · have hB : Beven d = 6000 := by unfold Beven; split_ifs <;> omega
        have hk : kfst d = 9 := by unfold kfst; split_ifs <;> omega
        have hR384 : (r : ℝ) ≤ 384 := by
          have : r ≤ 384 := by
            have hRev : Rev d = 384 := by unfold Rev; split_ifs <;> omega
            rw [← hRev]; exact hrRev
          exact_mod_cast this
        have hsq : √(r : ℝ) ≤ 19596 / 1000 := by
          calc √(r : ℝ) ≤ √((19596 / 1000) ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
            _ = 19596 / 1000 := Real.sqrt_sq (by norm_num)
        have hRs : (r : ℝ) * √(r : ℝ) ≤ 384 * (19596 / 1000) :=
          mul_le_mul hR384 hsq (Real.sqrt_nonneg _) (by norm_num)
        have hγ9 : (442 / 10000 : ℝ) ≤ uk (kfst d) := by
          rw [hk, uk, show ukq 9 = 442 / 10000 by rfl]; push_cast; norm_num
        rw [hB]; push_cast
        by_contra hc
        push Not at hc
        have h1 : (3000 : ℝ) ≤ (m : ℝ) * θ := by linarith
        have h2 : (3000 : ℝ) ^ 2 ≤ ((m : ℝ) * θ) ^ 2 := pow_le_pow_left₀ (by norm_num) h1 2
        have h3 : 442 / 10000 * (314 / 100 * (4439 / 100000) * 3000) ^ 2 ≤
            uk (kfst d) * (314 / 100 * (4439 / 100000) * ((m : ℝ) * θ)) ^ 2 := by
          have e1 : (314 / 100 * (4439 / 100000) * 3000 : ℝ) ^ 2 ≤
              (314 / 100 * (4439 / 100000) * ((m : ℝ) * θ)) ^ 2 :=
            pow_le_pow_left₀ (by norm_num) (by nlinarith) 2
          exact mul_le_mul hγ9 e1 (by positivity) (by linarith)
        have hnum : (384 * (19596 / 1000) : ℝ) < 442 / 10000 * (314 / 100 * (4439 / 100000) * 3000) ^ 2 := by
          norm_num
        linarith
      · have hB : Beven d = 17500 := by unfold Beven; split_ifs; omega
        have hk : kfst d = 11 := by unfold kfst; split_ifs; omega
        have hsq : √(r : ℝ) ≤ 32 := by
          calc √(r : ℝ) ≤ √((32 : ℝ) ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
            _ = 32 := Real.sqrt_sq (by norm_num)
        have hRs : (r : ℝ) * √(r : ℝ) ≤ 1024 * 32 :=
          mul_le_mul hRR hsq (Real.sqrt_nonneg _) (by norm_num)
        have hγ11 : (221 / 10000 : ℝ) ≤ uk (kfst d) := by
          rw [hk, uk, show ukq 11 = 221 / 10000 by rfl]; push_cast; norm_num
        rw [hB]; push_cast
        by_contra hc
        push Not at hc
        have h1 : (8750 : ℝ) ≤ (m : ℝ) * θ := by linarith
        have h3 : 221 / 10000 * (314 / 100 * (4439 / 100000) * 8750) ^ 2 ≤
            uk (kfst d) * (314 / 100 * (4439 / 100000) * ((m : ℝ) * θ)) ^ 2 := by
          have e1 : (314 / 100 * (4439 / 100000) * 8750 : ℝ) ^ 2 ≤
              (314 / 100 * (4439 / 100000) * ((m : ℝ) * θ)) ^ 2 :=
            pow_le_pow_left₀ (by norm_num) (by nlinarith) 2
          exact mul_le_mul hγ11 e1 (by positivity) (by linarith)
        have hnum : (1024 * 32 : ℝ) < 221 / 10000 * (314 / 100 * (4439 / 100000) * 8750) ^ 2 := by
          norm_num
        linarith
    have : ((|t| : ℤ) : ℝ) < ((Beven d : ℤ) : ℝ) := by rw [Int.cast_abs]; exact hreal
    exact_mod_cast this
  -- the conclusion
  refine ⟨2 * N, 2 * R0 - 1, t, even_two_mul _, ?_, ⟨R0 - 1, by ring⟩, ht4, htlt, ?_⟩
  · calc 2 * N < 2 * (2 * d * r) := by omega
      _ = 4 * d * r := by ring
      _ ≤ 4 * d * Rev d := Nat.mul_le_mul_left _ hrRev
  · rw [htd]; push_cast; ring

end F12S.R13
