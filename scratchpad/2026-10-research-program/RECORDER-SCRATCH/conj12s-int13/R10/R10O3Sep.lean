import R10Defs

/-!
# Round 10, leg L14, part 3 (`R10O3Sep`): the separation of FB §5

In case II (`x³ = 4PA + τ`, `τ` odd, `|τ| ≤ 15`), a residue `ν ≡ i·s (mod m)` with `|ν| ≤ 180`, `1 ≤ |i| ≤ 35`
gives `ν³ = i³τ²` in `ℤ` (`180³ + 35³·15² < m`), so `|τ|` is a cube, `τ = ±1`, `ν = i`, `s ≡ 1 (mod P)`,
`s = 1` and `x ≡ τ (mod m)`: `x ∈ {1, m − 1}`. Otherwise every `|i·s − n·m| ≥ 181`.
-/

namespace F12S.R10

/-- `w³ = a³t²` with `t` odd and `t ≤ 15` forces `t = 1` -/
lemma o3_cube_one {w a t : ℕ} (ha : a ≠ 0) (ht : t ≠ 0) (hto : ¬ Even t) (ht15 : t ≤ 15)
    (h : w ^ 3 = a ^ 3 * t ^ 2) : t = 1 := by
  by_contra h1
  have hw : w ≠ 0 := by
    intro hw; rw [hw] at h; simp at h; omega
  set p := t.minFac with hp
  have hpp : p.Prime := Nat.minFac_prime h1
  have hpt : p ∣ t := Nat.minFac_dvd t
  have hf := congrArg (fun n => n.factorization p) h
  rw [Nat.factorization_pow, Nat.factorization_mul (pow_ne_zero 3 ha) (pow_ne_zero 2 ht),
    Nat.factorization_pow, Nat.factorization_pow] at hf
  simp only [Finsupp.smul_apply, Finsupp.add_apply, smul_eq_mul] at hf
  have hpos : 1 ≤ t.factorization p := (hpp.factorization_pos_of_dvd ht hpt)
  have h3 : 3 ≤ t.factorization p := by omega
  have hdvd : p ^ 3 ∣ t := (hpp.pow_dvd_iff_le_factorization ht).mpr h3
  have hp2 : p ≠ 2 := by
    intro h2; rw [h2] at hpt; exact hto (even_iff_two_dvd.mpr hpt)
  have hp3 : 3 ≤ p := by have := hpp.two_le; omega
  have hle := Nat.le_of_dvd (by omega) hdvd
  have : 27 ≤ p ^ 3 := by
    calc 27 = 3 ^ 3 := by norm_num
      _ ≤ p ^ 3 := Nat.pow_le_pow_left hp3 3
  omega

/-- FB §5's separation: unless `x ∈ {1, m − 1}`, `|i·s − n·m| ≥ 181` for `1 ≤ |i| ≤ 35` -/
lemma o3_sep {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hod : ¬ Even x)
    {A τ : ℤ} (hτ : Odd τ) (hτ15 : |τ| ≤ 15) (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ)
    (hx' : x ≠ 1 ∧ x ≠ 4 * P - 1) (i : ℤ) (hi1 : 1 ≤ |i|) (hi35 : |i| ≤ 35) (n : ℤ) :
    181 ≤ |i * ((x ^ 2 % (4 * P) : ℕ) : ℤ) - n * ((4 * P : ℕ) : ℤ)| := by
  by_contra hcon
  push Not at hcon
  set m : ℤ := ((4 * P : ℕ) : ℤ) with hm
  set s : ℤ := ((x ^ 2 % (4 * P) : ℕ) : ℤ) with hs
  set ν : ℤ := i * s - n * m with hν
  have hmP : m = 4 * (P : ℤ) := by rw [hm]; push_cast; ring
  have hm16 : (16000000 : ℤ) ≤ m := by rw [hmP]; have : (4000000:ℤ) ≤ P := by exact_mod_cast hP4
                                       linarith
  have hν180 : |ν| ≤ 180 := by omega
  -- ν ≡ i x² (mod m)
  have hq : (x : ℤ) ^ 2 = m * (((x ^ 2 / (4 * P) : ℕ) : ℤ)) + s := by
    rw [hm, hs]; exact_mod_cast (Nat.div_add_mod (x ^ 2) (4 * P)).symm
  have hν1 : ν ≡ i * (x : ℤ) ^ 2 [ZMOD m] := by
    apply Int.modEq_iff_dvd.mpr
    refine ⟨i * ((x ^ 2 / (4 * P) : ℕ) : ℤ) + n, ?_⟩
    rw [hq, hν]; ring
  have hX : (x : ℤ) ^ 3 ≡ τ [ZMOD m] := by
    apply Int.modEq_iff_dvd.mpr
    exact ⟨-A, by rw [hrel, hmP]; ring⟩
  have hν3 : ν ^ 3 ≡ i ^ 3 * τ ^ 2 [ZMOD m] := by
    have h1 := hν1.pow 3
    have h2 : (i * (x : ℤ) ^ 2) ^ 3 = i ^ 3 * ((x : ℤ) ^ 3) ^ 2 := by ring
    rw [h2] at h1
    exact h1.trans ((hX.pow 2).mul_left _)
  have hτ0 : τ ≠ 0 := by rintro rfl; rcases hτ with ⟨k, hk⟩; omega
  have hi0 : i ≠ 0 := by rintro rfl; simp at hi1
  -- equality in ℤ
  have hbound : |ν ^ 3 - i ^ 3 * τ ^ 2| < m := by
    have a1 : |ν ^ 3| ≤ 180 ^ 3 := by
      rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hν180 3
    have a2 : |i ^ 3 * τ ^ 2| ≤ 35 ^ 3 * 15 ^ 2 := by
      rw [abs_mul, abs_pow, abs_pow]
      exact mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) hi35 3) (pow_le_pow_left₀ (abs_nonneg _) hτ15 2)
        (by positivity) (by positivity)
    have := abs_sub (ν ^ 3) (i ^ 3 * τ ^ 2)
    have : (180 : ℤ) ^ 3 + 35 ^ 3 * 15 ^ 2 < 16000000 := by norm_num
    linarith
  have heq : ν ^ 3 = i ^ 3 * τ ^ 2 := by
    have := Int.eq_zero_of_abs_lt_dvd (Int.ModEq.dvd hν3.symm) hbound
    linarith
  -- |τ| = 1
  have hτ1 : τ.natAbs = 1 := by
    apply o3_cube_one (w := ν.natAbs) (a := i.natAbs) (Int.natAbs_ne_zero.mpr hi0)
      (Int.natAbs_ne_zero.mpr hτ0)
    · rw [Int.natAbs_even]; exact Int.not_even_iff_odd.mpr hτ
    · have h := hτ15; rw [abs_le] at h; omega
    · have := congrArg Int.natAbs heq
      simpa [Int.natAbs_pow, Int.natAbs_mul] using this
  have hτsq : τ ^ 2 = 1 := by
    have : τ = 1 ∨ τ = -1 := by omega
    rcases this with h | h <;> rw [h] <;> norm_num
  rw [hτsq, mul_one] at heq
  have hνi : ν = i := (Odd.strictMono_pow (by decide : Odd 3)).injective heq
  -- s ≡ 1 (mod P), s ≡ 1 (mod 4), so s = 1
  have hdiv : (P : ℤ) ∣ i * (s - 1) := by
    refine ⟨n * 4, ?_⟩
    have e : i * (s - 1) = ν - i + n * m := by rw [hν]; ring
    rw [e, hνi, hmP]; ring
  have hPi : ¬ (P : ℤ) ∣ i := by
    intro h
    have := Int.eq_zero_of_abs_lt_dvd h (by
      have : (35 : ℤ) < P := by have : (4000000:ℤ) ≤ P := by exact_mod_cast hP4
                                linarith
      linarith)
    exact hi0 this
  have hPs : (P : ℤ) ∣ s - 1 :=
    ((Nat.prime_iff_prime_int.mp hP).dvd_or_dvd hdiv).resolve_left hPi
  have h4s : (4 : ℤ) ∣ s - 1 := by
    obtain ⟨k, hk⟩ : ∃ k, x = 2 * k + 1 := by
      rcases Nat.even_or_odd x with h | h
      · exact absurd h hod
      · obtain ⟨k, hk⟩ := h; exact ⟨k, hk⟩
    have hs4 : (x ^ 2 % (4 * P)) % 4 = 1 := by
      rw [Nat.mod_mod_of_dvd _ (Dvd.intro P rfl), hk]
      have : (2 * k + 1) ^ 2 = 4 * (k * k + k) + 1 := by ring
      rw [this]; omega
    rw [hs]
    have : ((x ^ 2 % (4 * P) : ℕ) : ℤ) % 4 = 1 := by exact_mod_cast hs4
    omega
  have hcop : IsCoprime (4 : ℤ) (P : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one]
    have h2P : Nat.Coprime 2 P := (Nat.coprime_primes Nat.prime_two hP).mpr (by
      intro h; rw [← h] at hP4; omega)
    have : Nat.Coprime 4 P := by
      have := Nat.Coprime.pow_left 2 h2P; simpa using this
    simpa [Int.gcd] using this
  have hms : m ∣ s - 1 := by rw [hmP]; exact hcop.mul_dvd h4s hPs
  have hs1 : s = 1 := by
    have h0 : 0 ≤ s := by rw [hs]; positivity
    have hlt : s < m := by
      rw [hs, hm]; exact_mod_cast Nat.mod_lt _ (by omega)
    have := Int.eq_zero_of_abs_lt_dvd hms (by rw [abs_lt]; constructor <;> linarith)
    linarith
  -- x ≡ τ (mod m)
  have hxx : (x : ℤ) ≡ τ [ZMOD m] := by
    have h1 : (x : ℤ) ^ 3 = (x : ℤ) + m * ((x : ℤ) * ((x ^ 2 / (4 * P) : ℕ) : ℤ)) := by
      have : (x : ℤ) ^ 3 = (x : ℤ) * (x : ℤ) ^ 2 := by ring
      rw [this, hq, hs1]; ring
    have h2 : (x : ℤ) ≡ (x : ℤ) ^ 3 [ZMOD m] := by
      apply Int.modEq_iff_dvd.mpr; exact ⟨(x : ℤ) * ((x ^ 2 / (4 * P) : ℕ) : ℤ), by rw [h1]; ring⟩
    exact h2.trans hX
  have hxr : (1 : ℤ) ≤ x ∧ (x : ℤ) < m := by
    constructor
    · exact_mod_cast hx1
    · rw [hm]; exact_mod_cast hxm
  have hτ' : τ = 1 ∨ τ = -1 := by omega
  rcases hτ' with h | h
  · rw [h] at hxx
    have := Int.eq_zero_of_abs_lt_dvd (Int.ModEq.dvd hxx.symm) (by rw [abs_lt]; constructor <;> linarith)
    have : x = 1 := by omega
    exact hx'.1 this
  · rw [h] at hxx
    have hd : m ∣ (x : ℤ) + 1 - m := by
      have := Int.ModEq.dvd hxx.symm
      have h3 : (x : ℤ) - -1 = (x : ℤ) + 1 - m + m := by ring
      rw [h3] at this
      exact (dvd_add_left (dvd_refl m)).mp this
    have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> linarith)
    have : x = 4 * P - 1 := by rw [hmP] at this; omega
    exact hx'.2 this

end F12S.R10
