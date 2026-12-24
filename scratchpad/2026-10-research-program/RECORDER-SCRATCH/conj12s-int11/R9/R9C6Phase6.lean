import R9C6Phase2

/-!
# Round 9, leg L11, part 6: the aliases of a line mode in layer I's coordinates (`R9C6Phase6`)

For the mode `k(L, n)`, `k ≥ 0`, the aliases `ξ = knR/m + s` satisfy `ξ + kL/m = (s + c) + v₀/d` with
`d = r/gcd(k, r)`, `v₀ = (k u₀ mod r)/gcd(k, r)` (layer I's `Pz`), and `gcd(j d + v₀, d) = 1`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- the integer identity behind the alias coordinates -/
theorem l11_alias_int {m : ℕ} (hm : 0 < m) (R : ℤ) (L : ℕ) (n : ℤ) (k : ℕ) :
    let r := rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    let e := Nat.gcd k r
    let v₀ : ℕ := k * u₀ % r / e
    ∃ c : ℤ, (k : ℤ) * ((L : ℤ) + n * R) - c * m = (Int.gcd (m : ℤ) ((L : ℤ) + n * R) : ℤ) * e * v₀ ∧
      m = Int.gcd (m : ℤ) ((L : ℤ) + n * R) * (e * (r / e)) ∧ (k = 0 → c = 0) := by
  intro r u₀ e v₀
  set g := Int.gcd (m : ℤ) ((L : ℤ) + n * R) with hg
  have hgpos : 0 < g := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hm.ne')
  have hr1 : 1 ≤ r := l11_rN_pos hm R L n
  have hgm : g ∣ m := by
    have := Int.gcd_dvd_left (m : ℤ) ((L : ℤ) + n * R)
    exact_mod_cast this
  have hmr : m = g * r := by
    show m = g * (m / g)
    exact (Nat.mul_div_cancel' hgm).symm
  obtain ⟨q, hq⟩ := Int.gcd_dvd_right (m : ℤ) ((L : ℤ) + n * R)
  have hgz : (g : ℤ) ≠ 0 := by exact_mod_cast hgpos.ne'
  have hqd : ((L : ℤ) + n * R) / g = q := by rw [hq, ← hg]; exact Int.mul_ediv_cancel_left _ hgz
  have hrz : (r : ℤ) ≠ 0 := by exact_mod_cast (by omega : r ≠ 0)
  have hu0 : ((u₀ : ℕ) : ℤ) = q % r := by
    show ((((((L : ℤ) + n * R) / g) % (r : ℤ)).toNat : ℕ) : ℤ) = q % r
    rw [hqd]
    exact Int.toNat_of_nonneg (Int.emod_nonneg q hrz)
  have hqr : q = r * (q / r) + q % r := by have := Int.mul_ediv_add_emod q r; linarith
  have hepos : 0 < e := Nat.gcd_pos_of_pos_right k (by omega)
  have hev : e ∣ k * u₀ % r := by
    have h1 : e ∣ k * u₀ := (Nat.gcd_dvd_left k r).mul_right u₀
    have h2 : e ∣ r := Nat.gcd_dvd_right k r
    exact (Nat.dvd_mod_iff h2).mpr h1
  have hev' : k * u₀ % r = e * v₀ := (Nat.mul_div_cancel' hev).symm
  obtain ⟨f, hf⟩ : ∃ f, f = k * u₀ / r := ⟨_, rfl⟩
  have hku : k * u₀ = r * f + k * u₀ % r := by rw [hf]; exact (Nat.div_add_mod _ _).symm
  have hre : r = e * (r / e) := (Nat.mul_div_cancel' (Nat.gcd_dvd_right k r)).symm
  refine ⟨(k : ℤ) * (q / r) + (f : ℤ), ?_, ?_, ?_⟩
  · have e1 : ((L : ℤ) + n * R) = g * q := by rw [hq, ← hg]
    have e2 : q = r * (q / r) + u₀ := by rw [hu0]; exact hqr
    have e3 : (k : ℤ) * u₀ = r * (f : ℤ) + e * v₀ := by
      have h := hku; rw [hev'] at h; exact_mod_cast h
    have e4 : (m : ℤ) = g * r := by exact_mod_cast hmr
    linear_combination (k : ℤ) * e1 + (k : ℤ) * g * e2 - ((k : ℤ) * (q / r) + (f : ℤ)) * e4 +
      (g : ℤ) * e3
  · rw [← hre]; exact hmr
  · intro hk; rw [hf]; simp [hk]

/-- the alias coordinates in `ℝ`: `knR/m + s + kL/m = (s + c) + v₀/d` -/
theorem l11_alias_real {m : ℕ} (hm : 0 < m) (R : ℤ) (L : ℕ) (n : ℤ) (k : ℕ) :
    let r := rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    ∃ c : ℤ, (k = 0 → c = 0) ∧ ∀ s : ℤ, ((k : ℝ) * n) * R / m + s + (k : ℝ) * L / m =
      ((s + c : ℤ) : ℝ) + ((k * u₀ % r / Nat.gcd k r : ℕ) : ℝ) / ((r / Nat.gcd k r : ℕ) : ℝ) := by
  intro r u₀
  obtain ⟨c, hc, hmd, hc0⟩ := l11_alias_int hm R L n k
  refine ⟨c, hc0, fun s => ?_⟩
  set g := Int.gcd (m : ℤ) ((L : ℤ) + n * R)
  set e := Nat.gcd k r
  set d := r / e
  set v₀ := k * u₀ % r / e
  have hgpos : 0 < g := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hm.ne')
  have hr1 : 1 ≤ r := l11_rN_pos hm R L n
  have hepos : 0 < e := Nat.gcd_pos_of_pos_right k (by omega)
  have hdpos : 0 < d := Nat.div_pos (Nat.gcd_le_right _ (by omega)) hepos
  have hcR : (k : ℝ) * ((L : ℝ) + n * R) = c * m + g * e * v₀ := by
    have : ((k : ℤ) * ((L : ℤ) + n * R) : ℤ) = c * m + g * e * v₀ := by linear_combination hc
    exact_mod_cast this
  have hmR : (m : ℝ) = g * (e * d) := by exact_mod_cast hmd
  have hm0 : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  have hg0 : (g : ℝ) ≠ 0 := by exact_mod_cast hgpos.ne'
  have he0 : (e : ℝ) ≠ 0 := by exact_mod_cast hepos.ne'
  have hd0 : (d : ℝ) ≠ 0 := by exact_mod_cast hdpos.ne'
  have e1 : ((k : ℝ) * n) * R / m + s + (k : ℝ) * L / m = (k : ℝ) * ((L : ℝ) + n * R) / m + s := by ring
  rw [e1, hcR, hmR]
  push_cast
  field_simp
  ring

/-- `gcd(j d + v₀, d) = 1` -/
theorem l11_P_coprime {m : ℕ} (hm : 0 < m) (R : ℤ) (L : ℕ) (n : ℤ) (k : ℕ) (j : ℤ) :
    let r := rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    Int.gcd (j * ((r / Nat.gcd k r : ℕ) : ℤ) + ((k * u₀ % r / Nat.gcd k r : ℕ) : ℤ)) (r / Nat.gcd k r : ℕ) = 1 := by
  intro r u₀
  obtain ⟨_, _, hcop⟩ := u0_coprime (m := m) hm R (L := L) (n := n)
  set e := Nat.gcd k r
  have hr1 : 1 ≤ r := l11_rN_pos hm R L n
  have hepos : 0 < e := Nat.gcd_pos_of_pos_right k (by omega)
  have hg1 : Nat.gcd (k * u₀) r = e := Nat.Coprime.gcd_mul_right_cancel k hcop
  have hg2 : Nat.gcd (k * u₀ % r) r = e := by rw [← Nat.gcd_rec, Nat.gcd_comm, hg1]
  have hv : Nat.Coprime (k * u₀ % r / e) (r / e) := by
    have hv0 := Nat.coprime_div_gcd_div_gcd (m := k * u₀ % r) (n := r) (by rw [hg2]; exact hepos)
    rwa [hg2] at hv0
  have hv' : IsCoprime ((k * u₀ % r / e : ℕ) : ℤ) ((r / e : ℕ) : ℤ) := Nat.isCoprime_iff_coprime.mpr hv
  have := hv'.add_mul_left_left j
  rw [Int.isCoprime_iff_gcd_eq_one] at this
  rw [← this]
  congr 1
  ring

end F12S.R9
