import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Ring
import R13S3Root
import R13S0Eq

/-!
# Round 13, leg S3: `chkCT_sound` (`R13S3Chk`)

Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Design: `F12S/DESIGN-ROUND13.md`, leg S3 (NB §4, "Generating the candidates").

`f = 2^v` is the 2-part of `c` (`s3_twoPart`). A solution `y` of `c·y³ ≡ T (mod m)` forces `f | T`, `T/f` odd and
`gcd(9, c) | T`, so the early `true` of `chkCT` has no solution. Otherwise the checked root `r` (`c/f·r³ ≡ T/f`
modulo `P = 2^(i−v)`, `r` odd, `r < P`) is `y mod P` by S3a `cube_root_unique` (`c/f` is odd, so it cancels), so
`y = r + j·P` with `j = y / P ≤ 9f/h`, inside the fuel of `lifts` (`s3_lifts`). Nothing about `rootAux` is used.
Helpers carry the prefix `s3_`.
-/

namespace F12S.R13

/-- the 2-part of `c` -/
theorem s3_twoPart : ∀ n c : ℕ, 1 ≤ c → c < 2 ^ n →
    ∃ v, R13K.twoPart n c = 2 ^ v ∧ 2 ^ v ∣ c ∧ c / 2 ^ v % 2 = 1 ∧ v < n := by
  intro n
  induction n with
  | zero =>
    intro c h1 h2
    rw [pow_zero] at h2
    omega
  | succ n ih =>
    intro c h1 h2
    rw [s0_twoPart_succ]
    by_cases hc : c % 2 = 0
    · have hb : Nat.beq (c % 2) 0 = true := by rw [hc]; rfl
      rw [hb, Bool.cond_true]
      rw [pow_succ] at h2
      obtain ⟨v, hv, hd, ho, hvn⟩ := ih (c / 2) (by omega) (by omega)
      refine ⟨v + 1, by rw [hv, pow_succ]; ring, ?_, ?_, by omega⟩
      · obtain ⟨k, hk⟩ := hd
        have e : c = 2 * (c / 2) := by omega
        rw [e, hk]
        exact ⟨k, by ring⟩
      · rw [pow_succ, mul_comm, ← Nat.div_div_eq_div_mul]
        exact ho
    · have h1' : c % 2 = 1 := by omega
      have hb : Nat.beq (c % 2) 0 = false := by rw [h1']; rfl
      rw [hb, Bool.cond_false]
      exact ⟨0, by rw [pow_zero], by rw [pow_zero]; exact one_dvd c, by rw [pow_zero, Nat.div_one]; exact h1',
        by omega⟩

/-- the test of one lift, when its three conditions hold -/
theorem s3_test {h y m c T : ℕ} (h1 : h * y < m) (h2 : c * (y * y * y) % m = T) (h3 : h = 3 ∨ ¬ y % 3 = 0) :
    (Nat.blt (h * y) m && (Nat.beq (c * (y * y * y) % m) T && (Nat.beq h 3 || !Nat.beq (y % 3) 0))) = true := by
  rw [Nat.blt_eq.mpr h1, Nat.beq_eq.mpr h2]
  rcases h3 with rfl | h3
  · rfl
  · cases hb : Nat.beq (y % 3) 0
    · simp
    · exact absurd (Nat.beq_eq.mp hb) h3

/-- `lifts`: every lift `y = r + j·P` inside the fuel that satisfies the three conditions is `m − 3` or passes
`endsOK` -/
theorem s3_lifts {i m h c T P r : ℕ} : ∀ fuel j₀, R13K.lifts i m h c T P r fuel j₀ = true →
    ∀ j, j₀ ≤ j → j < j₀ + fuel → ∀ y, r + j * P = y → h * y < m → c * (y * y * y) % m = T →
      (h = 3 ∨ ¬ y % 3 = 0) → h * y + 3 = m ∨ R13K.endsOK i m (h * y) = true := by
  intro fuel
  induction fuel with
  | zero => intro j₀ _ j h1 h2; omega
  | succ n ih =>
    intro j₀ hl j h1 h2 y hy hm hc h3
    rw [s0_lifts_succ] at hl
    simp only [Bool.and_eq_true] at hl
    obtain ⟨hcur, hrest⟩ := hl
    rcases Nat.eq_or_lt_of_le h1 with rfl | h1
    · subst hy
      rw [s3_test hm hc h3, Bool.cond_true] at hcur
      simp only [Bool.or_eq_true, Nat.beq_eq] at hcur
      exact hcur
    · exact ih (j₀ + 1) hrest j (by omega) (by omega) y hy hm hc h3

/-- S3 `chkCT_sound` (NB §4, "Generating the candidates"): if `chkCT i h c T` holds, every odd `y` with
`h·y < m`, `c·y³ ≡ T (mod m)` (and `3 ∤ y` unless `h = 3`) gives the digit `m − 3` or a digit that passes
`endsOK`. `c < 2^16 ≤ 2^(i−1)` makes the 2-part `f` of `c` a proper divisor of `2^i` -/
theorem chkCT_sound {i h c T : ℕ} (hi : 17 ≤ i) (hh : 1 ≤ h) (hc1 : 1 ≤ c) (hc : c < 2 ^ 16)
    (hchk : R13K.chkCT i h c T = true) {y : ℕ} (hy : Odd y) (hym : h * y < 9 * 2 ^ i)
    (hcong : c * y ^ 3 % (9 * 2 ^ i) = T) (h3 : h = 3 ∨ ¬ 3 ∣ y) :
    h * y + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) (h * y) = true := by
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
  have hdm := Nat.div_add_mod (2 ^ v * c' * y ^ 3) (9 * 2 ^ i)
  rw [hcong] at hdm
  generalize 2 ^ v * c' * y ^ 3 / (9 * 2 ^ i) = q at hdm
  have hqd : 2 ^ v ∣ 9 * 2 ^ i * q := ⟨9 * 2 ^ (i - v) * q, by rw [hia]; ring⟩
  have hT : 2 ^ v ∣ T := by
    have h' : 2 ^ v ∣ 9 * 2 ^ i * q + T := by
      rw [hdm]
      exact Dvd.dvd.mul_right (dvd_mul_right _ _) _
    exact (Nat.dvd_add_right hqd).mp h'
  have hg9 : Nat.gcd 9 (2 ^ v * c') ∣ T := by
    have hgm : Nat.gcd 9 (2 ^ v * c') ∣ 9 * 2 ^ i * q :=
      Dvd.dvd.mul_right (Dvd.dvd.mul_right (Nat.gcd_dvd_left _ _) _) _
    have h' : Nat.gcd 9 (2 ^ v * c') ∣ 9 * 2 ^ i * q + T := by
      rw [hdm]
      exact Dvd.dvd.mul_right (Nat.gcd_dvd_right _ _) _
    exact (Nat.dvd_add_right hgm).mp h'
  obtain ⟨t, rfl⟩ := hT
  have ht : 9 * 2 ^ (i - v) * q + t = c' * y ^ 3 := by
    apply Nat.eq_of_mul_eq_mul_left hpv
    have e : 2 ^ v * (9 * 2 ^ (i - v) * q + t) = 9 * 2 ^ i * q + 2 ^ v * t := by rw [hia]; ring
    rw [e, hdm]
    ring
  have htd : 2 ^ v * t / 2 ^ v = t := Nat.mul_div_cancel_left _ hpv
  have htodd : Odd t := by
    have hO : Odd (c' * y ^ 3) := (Nat.odd_iff.mpr hodd).mul hy.pow
    have hE : Even (9 * 2 ^ (i - v) * q) := by
      have h2 : Even (2 ^ (i - v)) := Nat.even_pow.mpr ⟨even_two, by omega⟩
      exact (h2.mul_left 9).mul_right q
    rw [← ht] at hO
    exact (Nat.odd_add'.mp hO).mpr hE
  -- the guard of `chkCT` is false
  rw [s0_chkCT, hf] at hchk
  dsimp only at hchk
  have e1 : 2 ^ v * t % 2 ^ v = 0 := Nat.mul_mod_right _ _
  have e3 : 2 ^ v * t % Nat.gcd 9 (2 ^ v * c') = 0 := Nat.mod_eq_zero_of_dvd hg9
  rw [e1, e3, htd, hc'd, Nat.odd_iff.mp htodd,
    show (!Nat.beq 0 0 || (Nat.beq 1 0 || !Nat.beq 0 0)) = false from rfl, Bool.cond_false,
    Nat.pow_div hvi.le (by norm_num)] at hchk
  generalize hr : R13K.rootAux c' t (i - 1) 2 1 % 2 ^ (i - v) = r at hchk
  have hrlt : r < 2 ^ (i - v) := hr ▸ Nat.mod_lt _ (Nat.two_pow_pos _)
  simp only [Bool.and_eq_true, Nat.beq_eq] at hchk
  obtain ⟨hroot, hrodd, hl⟩ := hchk
  -- the root is `y mod P`
  have ty : t % 2 ^ (i - v) = c' * y ^ 3 % 2 ^ (i - v) := by
    rw [← ht, show 9 * 2 ^ (i - v) * q + t = t + 2 ^ (i - v) * (9 * q) by ring, Nat.add_mul_mod_self_left]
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
  have hj : y / 2 ^ (i - v) ≤ 9 * 2 ^ v / h := by
    rw [Nat.le_div_iff_mul_le hh]
    have h1 : y / 2 ^ (i - v) * 2 ^ (i - v) ≤ y := Nat.div_mul_le_self y _
    have h2 : h * (y / 2 ^ (i - v)) * 2 ^ (i - v) < 9 * 2 ^ v * 2 ^ (i - v) := by
      calc h * (y / 2 ^ (i - v)) * 2 ^ (i - v) = h * (y / 2 ^ (i - v) * 2 ^ (i - v)) := by ring
        _ ≤ h * y := Nat.mul_le_mul_left _ h1
        _ < 9 * 2 ^ i := hym
        _ = 9 * 2 ^ v * 2 ^ (i - v) := by rw [hia]; ring
    have h3 := Nat.lt_of_mul_lt_mul_right h2
    rw [mul_comm] at h3
    exact h3.le
  have hc3 : 2 ^ v * c' * (y * y * y) % (9 * 2 ^ i) = 2 ^ v * t := by
    rw [show y * y * y = y ^ 3 by ring]
    exact hcong
  exact s3_lifts _ 0 hl (y / 2 ^ (i - v)) (Nat.zero_le _) (by omega) y hyeq hym hc3
    (h3.imp id (fun h => by omega))

end F12S.R13
