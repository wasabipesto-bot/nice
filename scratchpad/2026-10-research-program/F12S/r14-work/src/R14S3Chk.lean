import R13S3Chk
import R14S0Eq
import R14Defs

/-!
# Round 14, leg S3 (`R14S3Chk`): TD §4.3: generating the candidates

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- `lifts`: every lift `y = r + j·P` inside the fuel that satisfies the three conditions passes `endsOK` -/
theorem s3_lifts14 {i m h c T P r : ℕ} : ∀ fuel j₀, R14K.lifts i m h c T P r fuel j₀ = true →
    ∀ j, j₀ ≤ j → j < j₀ + fuel → ∀ y, r + j * P = y → h * y < m → c * (y * y * y) % m = T →
      (h = 3 ∨ ¬ y % 3 = 0) → R14K.endsOK i m (h * y) = true := by
  intro fuel
  induction fuel with
  | zero => intro j₀ _ j h1 h2; omega
  | succ n ih =>
    intro j₀ hl j h1 h2 y hy hm hc h3
    rw [s0_lifts14_succ] at hl
    simp only [Bool.and_eq_true] at hl
    obtain ⟨hcur, hrest⟩ := hl
    rcases Nat.eq_or_lt_of_le h1 with rfl | h1
    · subst hy
      rw [s3_test hm hc h3, Bool.cond_true] at hcur
      exact hcur
    · exact ih (j₀ + 1) hrest j (by omega) (by omega) y hy hm hc h3

/-- S3 `chkCT_sound14` (TD §4.3, "Generating the candidates"): if `R14K.chkCT i h c T` holds, every odd `y` with
`h·y < m`, `c·y³ ≡ T (mod m)` (and `3 ∤ y` unless `h = 3`) gives a digit that passes `R14K.endsOK`. From round
13's `cube_root_unique` and `s3_twoPart`. `c < 2^16 ≤ 2^(i−1)` makes the 2-part `f` of `c` a proper divisor of
`2^i`; the lifts are `j ≤ ⌊3f/h⌋` -/
theorem chkCT_sound14 {i h c T : ℕ} (hi : 17 ≤ i) (hh : 1 ≤ h) (hc1 : 1 ≤ c) (hc : c < 2 ^ 16)
    (hchk : R14K.chkCT i h c T = true) {y : ℕ} (hy : Odd y) (hym : h * y < 3 * 2 ^ i)
    (hcong : c * y ^ 3 % (3 * 2 ^ i) = T) (h3 : h = 3 ∨ ¬ 3 ∣ y) :
    R14K.endsOK i (3 * 2 ^ i) (h * y) = true := by
  obtain ⟨v, hf, hvc, hodd, hv⟩ := s3_twoPart 16 c hc1 hc
  have hvi : v < i := by omega
  have hpv : 0 < 2 ^ v := Nat.two_pow_pos v
  obtain ⟨c', rfl⟩ := hvc
  have hc'd : 2 ^ v * c' / 2 ^ v = c' := Nat.mul_div_cancel_left _ hpv
  rw [hc'd] at hodd
  have hia : 2 ^ i = 2 ^ v * 2 ^ (i - v) := by
    rw [← pow_add]
    congr 1
    omega
  have hdm := Nat.div_add_mod (2 ^ v * c' * y ^ 3) (3 * 2 ^ i)
  rw [hcong] at hdm
  generalize 2 ^ v * c' * y ^ 3 / (3 * 2 ^ i) = q at hdm
  have hqd : 2 ^ v ∣ 3 * 2 ^ i * q := ⟨3 * 2 ^ (i - v) * q, by rw [hia]; ring⟩
  have hT : 2 ^ v ∣ T := by
    have h' : 2 ^ v ∣ 3 * 2 ^ i * q + T := by
      rw [hdm]
      exact Dvd.dvd.mul_right (dvd_mul_right _ _) _
    exact (Nat.dvd_add_right hqd).mp h'
  have hg3 : Nat.gcd 3 (2 ^ v * c') ∣ T := by
    have hgm : Nat.gcd 3 (2 ^ v * c') ∣ 3 * 2 ^ i * q :=
      Dvd.dvd.mul_right (Dvd.dvd.mul_right (Nat.gcd_dvd_left _ _) _) _
    have h' : Nat.gcd 3 (2 ^ v * c') ∣ 3 * 2 ^ i * q + T := by
      rw [hdm]
      exact Dvd.dvd.mul_right (Nat.gcd_dvd_right _ _) _
    exact (Nat.dvd_add_right hgm).mp h'
  obtain ⟨t, rfl⟩ := hT
  have ht : 3 * 2 ^ (i - v) * q + t = c' * y ^ 3 := by
    apply Nat.eq_of_mul_eq_mul_left hpv
    have e : 2 ^ v * (3 * 2 ^ (i - v) * q + t) = 3 * 2 ^ i * q + 2 ^ v * t := by rw [hia]; ring
    rw [e, hdm]
    ring
  have htd : 2 ^ v * t / 2 ^ v = t := Nat.mul_div_cancel_left _ hpv
  have htodd : Odd t := by
    have hO : Odd (c' * y ^ 3) := (Nat.odd_iff.mpr hodd).mul hy.pow
    have hE : Even (3 * 2 ^ (i - v) * q) := by
      have h2 : Even (2 ^ (i - v)) := Nat.even_pow.mpr ⟨even_two, by omega⟩
      exact (h2.mul_left 3).mul_right q
    rw [← ht] at hO
    exact (Nat.odd_add'.mp hO).mpr hE
  -- the guard of `chkCT` is false
  rw [s0_chkCT14, hf] at hchk
  dsimp only at hchk
  have e1 : 2 ^ v * t % 2 ^ v = 0 := Nat.mul_mod_right _ _
  have e3 : 2 ^ v * t % Nat.gcd 3 (2 ^ v * c') = 0 := Nat.mod_eq_zero_of_dvd hg3
  rw [e1, e3, htd, hc'd, Nat.odd_iff.mp htodd,
    show (!Nat.beq 0 0 || (Nat.beq 1 0 || !Nat.beq 0 0)) = false from rfl, Bool.cond_false,
    Nat.pow_div hvi.le (by norm_num)] at hchk
  generalize hr : R13K.rootAux c' t (i - 1) 2 1 % 2 ^ (i - v) = r at hchk
  have hrlt : r < 2 ^ (i - v) := hr ▸ Nat.mod_lt _ (Nat.two_pow_pos _)
  simp only [Bool.and_eq_true, Nat.beq_eq] at hchk
  obtain ⟨hroot, hrodd, hl⟩ := hchk
  -- the root is `y mod P`
  have ty : t % 2 ^ (i - v) = c' * y ^ 3 % 2 ^ (i - v) := by
    rw [← ht, show 3 * 2 ^ (i - v) * q + t = t + 2 ^ (i - v) * (3 * q) by ring, Nat.add_mul_mod_self_left]
  have hr3 : r * r * r = r ^ 3 := by ring
  rw [hr3] at hroot
  have hmod : c' * y ^ 3 ≡ c' * r ^ 3 [MOD 2 ^ (i - v)] := by
    show c' * y ^ 3 % 2 ^ (i - v) = c' * r ^ 3 % 2 ^ (i - v)
    rw [← ty, ← hroot]
  have hcop2 : Nat.Coprime 2 c' := (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (by omega)
  have hyr : y ^ 3 ≡ r ^ 3 [MOD 2 ^ (i - v)] :=
    Nat.ModEq.cancel_left_of_coprime (hcop2.pow_left (i - v)) hmod
  have hyP : y % 2 ^ (i - v) = r := by
    rw [cube_root_unique hy (Nat.odd_iff.mpr hrodd) hyr, Nat.mod_eq_of_lt hrlt]
  -- `y = r + j·P` inside the fuel
  have hyeq : r + y / 2 ^ (i - v) * 2 ^ (i - v) = y := by
    have := Nat.mod_add_div y (2 ^ (i - v))
    rw [hyP] at this
    rw [mul_comm]
    exact this
  have hj : y / 2 ^ (i - v) ≤ 3 * 2 ^ v / h := by
    rw [Nat.le_div_iff_mul_le hh]
    have h1 : y / 2 ^ (i - v) * 2 ^ (i - v) ≤ y := Nat.div_mul_le_self y _
    have h2 : h * (y / 2 ^ (i - v)) * 2 ^ (i - v) < 3 * 2 ^ v * 2 ^ (i - v) := by
      calc h * (y / 2 ^ (i - v)) * 2 ^ (i - v) = h * (y / 2 ^ (i - v) * 2 ^ (i - v)) := by ring
        _ ≤ h * y := Nat.mul_le_mul_left _ h1
        _ < 3 * 2 ^ i := hym
        _ = 3 * 2 ^ v * 2 ^ (i - v) := by rw [hia]; ring
    have h3 := Nat.lt_of_mul_lt_mul_right h2
    rw [mul_comm] at h3
    exact h3.le
  have hc3 : 2 ^ v * c' * (y * y * y) % (3 * 2 ^ i) = 2 ^ v * t := by
    rw [show y * y * y = y ^ 3 by ring]
    exact hcong
  exact s3_lifts14 _ 0 hl (y / 2 ^ (i - v)) (Nat.zero_le _) (by omega) y hyeq hym hc3
    (h3.imp id (fun h => by omega))

end F12S.R14
