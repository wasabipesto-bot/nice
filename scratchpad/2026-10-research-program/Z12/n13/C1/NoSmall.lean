import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum

/-!
# N13 side leg BCs (ours): Lemma N12.4, the non-divisibility `W ∤ (3cj + A·a)·m`

Source: `Z12/N12-LARGE-COMPONENTS.md` §2.3, Lemma N12.4 (checked by both referees). The paper argues prime by
prime (the set S of primes r ∣ b with v_r(3cj) ≥ 42g·e_r and the complementary product D). This proof takes the
same route through gcds, with no primes: with h = gcd(n, A) and A = h·u, gcd(n + A·a, A) = h, so u is coprime
to (n + A·a)/h; if A^k ∣ W ∣ (n + A·a)·m then u^k ∣ m. (u is the paper's b^(42g)-part outside S.)
No hypothesis on the base beyond R = b^g ≥ 36 (the paper: every b ≥ 6).
-/

namespace Niceness.Fam

/-- The gcd core (no base): if `A^k ∣ W ∣ (n + A·a)·m` with `n ≠ 0`, `|n|·B ≤ A`, `k ≥ 1`, `m > 0`,
then `B^k ≤ m`. -/
theorem no_small_dvd {A W B k m : ℕ} {n a : ℤ} (hk : 1 ≤ k) (hA : 0 < A)
    (hAW : A ^ k ∣ W) (hn : n ≠ 0) (hB : |n| * B ≤ A) (hm : 0 < m)
    (h : (W:ℤ) ∣ (n + A * a) * m) : B ^ k ≤ m := by
  have hgy : Int.gcd (n + A * a) A = Int.gcd n A := by
    rw [Int.gcd_comm, Int.gcd_comm n, mul_comm (A:ℤ) a, Int.gcd_add_mul_right_right]
  have hGpos : 0 < Int.gcd n A := Int.gcd_pos_of_ne_zero_left _ hn
  have hGn : (Int.gcd n A : ℤ) ∣ n := Int.gcd_dvd_left ..
  have hGA : (Int.gcd n A : ℤ) ∣ (A:ℤ) := Int.gcd_dvd_right ..
  have hGy : (Int.gcd n A : ℤ) ∣ n + A * a := by
    have := Int.gcd_dvd_left (n + A * a) (A:ℤ)
    rwa [hgy] at this
  have h1 := Int.gcd_ediv_gcd_ediv_gcd (i := n + A * a) (j := (A:ℤ)) (by rw [hgy]; exact hGpos)
  rw [hgy] at h1
  generalize Int.gcd n (A:ℤ) = G at hGpos hGn hGA hGy h1
  obtain ⟨u, hu⟩ := hGA
  obtain ⟨y', hy'⟩ := hGy
  have hG0 : (G:ℤ) ≠ 0 := by exact_mod_cast hGpos.ne'
  -- u and y' are coprime
  have hcop : IsCoprime y' u := by
    rw [hy', hu, Int.mul_ediv_cancel_left _ hG0, Int.mul_ediv_cancel_left _ hG0] at h1
    exact Int.isCoprime_iff_gcd_eq_one.mpr h1
  -- u^k ∣ m
  have hdk : (G:ℤ) * u ^ k ∣ (G:ℤ) * (y' * m) := by
    have e1 : (G:ℤ) * u ^ k ∣ ((A:ℤ)) ^ k := by
      rw [hu, mul_pow]
      exact mul_dvd_mul (dvd_pow_self _ (by omega)) (dvd_refl _)
    have e2 : ((A:ℤ)) ^ k ∣ (W:ℤ) := by exact_mod_cast hAW
    have e3 := (e1.trans e2).trans h
    rwa [hy', mul_assoc] at e3
  have hum : u ^ k ∣ (m:ℤ) := by
    have := (mul_dvd_mul_iff_left hG0).mp hdk
    exact (hcop.symm.pow_left).dvd_of_dvd_mul_left this
  have hmZ : (0:ℤ) < m := by exact_mod_cast hm
  have hule : u ^ k ≤ (m:ℤ) := Int.le_of_dvd hmZ hum
  -- B ≤ u
  have hnpos : 0 < |n| := abs_pos.mpr hn
  have hGle : (G:ℤ) ≤ |n| := Int.le_of_dvd hnpos ((dvd_abs _ _).mpr hGn)
  have hupos : 0 ≤ u := by
    by_contra hneg
    have h2 : (G:ℤ) * u < 0 := mul_neg_of_pos_of_neg (by exact_mod_cast hGpos) (not_le.mp hneg)
    have hA' : (0:ℤ) ≤ A := by positivity
    linarith [hu]
  have hBu : (B:ℤ) ≤ u := by
    have h2 : |n| * (B:ℤ) ≤ |n| * u := by
      calc |n| * (B:ℤ) ≤ (A:ℤ) := hB
        _ = (G:ℤ) * u := hu
        _ ≤ |n| * u := mul_le_mul_of_nonneg_right hGle hupos
    exact le_of_mul_le_mul_left h2 hnpos
  have : ((B:ℤ)) ^ k ≤ u ^ k := pow_le_pow_left₀ (by positivity) hBu k
  exact_mod_cast this.trans hule

/-- **Lemma N12.4** (`comp_no_small`), in the vocabulary of the package's `ScaleAC`/`BoxAC`/`slope_testAC`:
`R = b^g`, `A = R^42`, `W = b^x`, `R^430 ≤ L`, `L^16 ≤ W`, `0 < c ≤ R^17`, `0 < |j| < J ≤ R^5`, `0 < m ≤ 4L^4`.
Then `W ∤ (3cj + A·a)·m` for every integer `a`. Any base `b` (only `36 ≤ b^g`, which forces `b ≥ 2`, `g ≥ 1`). -/
theorem comp_no_small {b g x R W L c J : ℕ} (hR : R = b ^ g) (hW : W = b ^ x) (hR36 : 36 ≤ R)
    (hL : R ^ 430 ≤ L) (hLW : L ^ 16 ≤ W) (hc0 : 0 < c) (hc : c ≤ R ^ 17) (hJ : J ≤ R ^ 5)
    {j : ℤ} (hj0 : j ≠ 0) (hjJ : |j| < J) (a : ℤ) {m : ℕ} (hm0 : 0 < m) (hm : m ≤ 4 * L ^ 4) :
    ¬ (W:ℤ) ∣ (3 * c * j + ((R ^ 42 : ℕ) : ℤ) * a) * m := by
  intro hdiv
  have hRpos : 0 < R := by omega
  have hb : 2 ≤ b := by
    by_contra hb'
    have : b ^ g ≤ 1 := pow_le_one₀ (Nat.zero_le _) (by omega)
    omega
  have hL1 : 1 ≤ L := le_trans (Nat.one_le_pow _ _ hRpos) hL
  -- 42g < x
  have hRL : R ^ 42 < L ^ 16 := by
    calc R ^ 42 < R ^ 430 := Nat.pow_lt_pow_right (by omega) (by norm_num)
      _ ≤ L := hL
      _ ≤ L ^ 16 := Nat.le_self_pow (by norm_num) L
  have hgx : 42 * g < x := by
    have : b ^ (g * 42) < b ^ x := by
      rw [pow_mul, ← hR, ← hW]; exact lt_of_lt_of_le hRL hLW
    have := (Nat.pow_lt_pow_iff_right (by omega : 1 < b)).mp this
    omega
  have hg1 : 1 ≤ g := by
    rcases Nat.eq_zero_or_pos g with h0 | h0
    · rw [h0, pow_zero] at hR; omega
    · exact h0
  have hg : 0 < 42 * g := by omega
  set k := x / (42 * g) with hk
  have hk1 : 1 ≤ k := (Nat.le_div_iff_mul_le hg).mpr (by omega)
  have hkx : 42 * g * k ≤ x := Nat.mul_div_le x (42 * g)
  have hxk : x < 42 * g * (k + 1) := Nat.lt_mul_div_succ x hg
  -- A^k ∣ W
  have hAW : (R ^ 42) ^ k ∣ W := by
    rw [hR, hW, ← pow_mul, ← pow_mul]
    exact pow_dvd_pow b ((le_of_eq (by ring)).trans hkx)
  -- |3cj| · R^19 ≤ R^42
  have hn0 : (3 * c * j : ℤ) ≠ 0 :=
    mul_ne_zero (by have : (0:ℤ) < 3 * c := by positivity
                    exact this.ne') hj0
  have hjR : |j| ≤ (R:ℤ) ^ 5 := by
    have h1 : |j| < (J:ℤ) := hjJ
    have h2 : (J:ℤ) ≤ (R:ℤ) ^ 5 := by exact_mod_cast hJ
    linarith
  have hcR : (c:ℤ) ≤ (R:ℤ) ^ 17 := by exact_mod_cast hc
  have hR3 : (3:ℤ) ≤ R := by exact_mod_cast (by omega : 3 ≤ R)
  have hnb : |(3 * c * j : ℤ)| * ((R ^ 19 : ℕ) : ℤ) ≤ ((R ^ 42 : ℕ) : ℤ) := by
    have habs : |(3 * c * j : ℤ)| = 3 * c * |j| := by
      rw [abs_mul, abs_of_nonneg (by positivity : (0:ℤ) ≤ 3 * c)]
    rw [habs]
    push_cast
    calc 3 * (c:ℤ) * |j| * (R:ℤ) ^ 19 ≤ 3 * (R:ℤ) ^ 17 * (R:ℤ) ^ 5 * (R:ℤ) ^ 19 := by gcongr
      _ ≤ (R:ℤ) * (R:ℤ) ^ 17 * (R:ℤ) ^ 5 * (R:ℤ) ^ 19 := by gcongr
      _ = (R:ℤ) ^ 42 := by ring
  have key := no_small_dvd (A := R ^ 42) (W := W) (B := R ^ 19) (k := k) hk1 (by positivity) hAW
    hn0 hnb hm0 hdiv
  -- sizes: (R^19)^k ≤ 4L^4 against L^16 ≤ W < R^(42(k+1))
  have hL4 : 4 ≤ L := le_trans (by omega : 4 ≤ R) (le_trans (Nat.le_self_pow (by norm_num) R) hL)
  have h1 : (R ^ k) ^ 19 ≤ L ^ 5 := by
    calc (R ^ k) ^ 19 = (R ^ 19) ^ k := by ring
      _ ≤ m := key
      _ ≤ 4 * L ^ 4 := hm
      _ ≤ L * L ^ 4 := Nat.mul_le_mul_right _ hL4
      _ = L ^ 5 := by ring
  have h2 : L ^ 16 < (R ^ k) ^ 42 * L := by
    calc L ^ 16 ≤ W := hLW
      _ = b ^ x := hW
      _ < b ^ (42 * g * (k + 1)) := Nat.pow_lt_pow_right hb hxk
      _ = (R ^ k) ^ 42 * R ^ 42 := by rw [hR]; ring
      _ ≤ (R ^ k) ^ 42 * L :=
        Nat.mul_le_mul_left _ (le_trans (Nat.pow_le_pow_right hRpos (by norm_num)) hL)
  have h3 : L ^ 15 < (R ^ k) ^ 42 := by
    have : L ^ 15 * L < (R ^ k) ^ 42 * L := by
      calc L ^ 15 * L = L ^ 16 := by ring
        _ < _ := h2
    exact lt_of_mul_lt_mul_right this (Nat.zero_le _)
  have h4 : (L ^ 15) ^ 19 < ((R ^ k) ^ 42) ^ 19 := Nat.pow_lt_pow_left h3 (by norm_num)
  have h5 : ((R ^ k) ^ 42) ^ 19 ≤ (L ^ 5) ^ 42 := by
    calc ((R ^ k) ^ 42) ^ 19 = ((R ^ k) ^ 19) ^ 42 := by ring
      _ ≤ (L ^ 5) ^ 42 := Nat.pow_le_pow_left h1 42
  have h6 : (L ^ 5) ^ 42 ≤ (L ^ 15) ^ 19 := by
    calc (L ^ 5) ^ 42 = L ^ 210 := by ring
      _ ≤ L ^ 285 := Nat.pow_le_pow_right hL1 (by norm_num)
      _ = (L ^ 15) ^ 19 := by ring
  exact absurd (h4.trans_le h5) (not_lt.mpr h6)

/-- The field form for a restated `BoxAC W (R^42) L` (J := R^5): what `rationalAC` reads, for the numerators
`3cj + R^42·a` that `slope_testAC` builds, every `0 < m ≤ 4L^4` (the range `dirichletAB` gives). -/
theorem comp_no_small_field {b g x R W L : ℕ} (hR : R = b ^ g) (hW : W = b ^ x) (hR36 : 36 ≤ R)
    (hL : R ^ 430 ≤ L) (hLW : L ^ 16 ≤ W) :
    ∀ (c : ℕ) (j a : ℤ) (m : ℕ), 0 < c → c ≤ R ^ 17 → j ≠ 0 → |j| < R ^ 5 → 0 < m → m ≤ 4 * L ^ 4 →
      ¬ (W:ℤ) ∣ (3 * c * j + ((R ^ 42 : ℕ) : ℤ) * a) * m := by
  intro c j a m hc0 hc hj0 hjR hm0 hm
  exact comp_no_small hR hW hR36 hL hLW hc0 hc le_rfl hj0 (by exact_mod_cast hjR) a hm0 hm

end Niceness.Fam
