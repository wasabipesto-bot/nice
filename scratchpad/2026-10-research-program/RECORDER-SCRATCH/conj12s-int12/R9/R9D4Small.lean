import R9Defs
import R9C2Alg
import R9D2Arcs

/-!
# Round 9, leg L12 (part 1): D4 `small4_not_long` (TL §4 whole)

`H = 1`: XII15 Lemma T (`lemmaT`, leg L4); `2 ≤ H ≤ 24` at `Z = ±1`: C12.60 (`unit_arcs`, leg L5) with
`h = H`, `N = gcd(m, x − Z)`, `a = (x − Z)/N` (`2048·(24² + 2)² = 684,204,032 < 10⁹`); `Z = ±2`, `H ≤ 8`: D3
`two_shift` (leg L10), taken as the explicit hypothesis `l12_TwoShift` (its frozen type) until L10 is DONE.
When it is: `small4_not_long := l12_small4_not_long (@fun progs hok hall => @two_shift progs hok hall)` (one line, below the frozen statement's name).
-/

namespace F12S.R9

open F12S

/-- the frozen type of D3 `two_shift` (`R9Layer`), as a hypothesis (rule 3; discharged by leg L10) -/
def l12_TwoShift : Prop :=
  ∀ {progs : List Prog62}, (∀ t ∈ progs, t.OK) → (∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q) →
    ∀ {m x : ℕ}, 1000000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ∀ {Z : ℤ}, (Z = 2 ∨ Z = -2) →
      HZ m x Z ≤ 8 → ¬ Long (m + 1) x

/-- `Z = ±1`, `H ≤ 24`: Lemma T at `H = 1`, C12.60 otherwise -/
theorem l12_unit_case {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    {Z : ℤ} (hZ : Z = 1 ∨ Z = -1) (hH : HZ m x Z ≤ 24) : ¬ Long (m + 1) x := by
  have hm0 : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
  set d : ℕ := Int.gcd (m : ℤ) ((x : ℤ) - Z) with hd
  have hd0 : 0 < d := Int.gcd_pos_of_ne_zero_left _ hm0.ne'
  have hdm : (d : ℤ) ∣ (m : ℤ) := Int.gcd_dvd_left _ _
  have hdx : (d : ℤ) ∣ (x : ℤ) - Z := Int.gcd_dvd_right _ _
  have hdmN : d ∣ m := by exact_mod_cast hdm
  set H : ℕ := m / d with hHd
  have hHZ : HZ m x Z = H := rfl
  rw [hHZ] at hH
  have hmH : m = H * d := (Nat.div_mul_cancel hdmN).symm
  have hmHZ : (m : ℤ) = H * d := by exact_mod_cast hmH
  have hH1 : 1 ≤ H := by
    rcases Nat.eq_zero_or_pos H with h0 | h0
    · rw [h0, zero_mul] at hmH; omega
    · exact h0
  -- `x − Z = 0` or `x − Z = m` force `H = 1`
  have hgm : Int.gcd (m : ℤ) (m : ℤ) = m := by simp
  have hg0 : Int.gcd (m : ℤ) 0 = m := by simp
  rcases Nat.lt_or_ge H 2 with hH2 | hH2
  · -- H = 1: `m ∣ x − Z`
    have hHe : H = 1 := by omega
    have hdm' : d = m := by rw [hmH, hHe, one_mul]
    have hmx : (m : ℤ) ∣ (x : ℤ) - Z := by rw [← hdm']; exact hdx
    have hT := lemmaT (show 71 ≤ m by omega)
    rcases hZ with rfl | rfl
    · have : (x : ℤ) - 1 = 0 :=
        Int.eq_zero_of_dvd_of_nonneg_of_lt (by omega) (by omega) hmx
      have hx : x = 1 := by omega
      rw [hx]; exact hT.1
    · have h2 : (m : ℤ) ∣ (x : ℤ) + 1 - m := by
        have := dvd_sub hmx (dvd_refl (m : ℤ)); simpa using this
      have : (x : ℤ) + 1 - m = 0 :=
        Int.eq_zero_of_abs_lt_dvd h2 (by rw [abs_lt]; constructor <;> omega)
      have hx : x = m - 1 := by omega
      rw [hx]; exact hT.2
  · -- 2 ≤ H ≤ 24: C12.60 with h = H, N = d, a = (x − Z)/d
    obtain ⟨a', ha'⟩ := hdx
    have hne0 : (x : ℤ) - Z ≠ 0 := by
      intro h0
      have : d = m := by rw [hd, h0, hg0]
      rw [hmH] at this
      have : H * d = 1 * d := by omega
      have := Nat.eq_of_mul_eq_mul_right hd0 this
      omega
    have hnem : (x : ℤ) - Z ≠ m := by
      intro h0
      have : d = m := by rw [hd, h0, hgm]
      rw [hmH] at this
      have : H * d = 1 * d := by omega
      have := Nat.eq_of_mul_eq_mul_right hd0 this
      omega
    have hpos : 0 < (x : ℤ) - Z := by rcases hZ with rfl | rfl <;> omega
    have hltm : (x : ℤ) - Z < m := by rcases hZ with rfl | rfl <;> omega
    have hd0' : (0 : ℤ) < d := by exact_mod_cast hd0
    have ha1 : 1 ≤ a' := by
      by_contra hc
      have : (d : ℤ) * a' ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd0'.le (by omega)
      omega
    have hah : a' < H := by
      by_contra hc
      rw [not_lt] at hc
      have : (d : ℤ) * H ≤ (d : ℤ) * a' := mul_le_mul_of_nonneg_left hc hd0'.le
      rw [hmHZ] at hltm
      nlinarith
    obtain ⟨a, rfl⟩ : ∃ a : ℕ, a' = a := ⟨a'.toNat, (Int.toNat_of_nonneg (by omega)).symm⟩
    have hcop : Nat.Coprime a H := by
      have hg := Int.gcd_div_gcd_div_gcd (i := (m : ℤ)) (j := (x : ℤ) - Z) (by rw [← hd]; exact hd0)
      rw [← hd] at hg
      have e1 : (m : ℤ) / (d : ℤ) = H := by
        rw [hmHZ]; exact Int.mul_ediv_cancel _ hd0'.ne'
      have e2 : ((x : ℤ) - Z) / (d : ℤ) = a := by
        rw [ha']; exact Int.mul_ediv_cancel_left _ hd0'.ne'
      rw [e1, e2, Int.gcd_natCast_natCast] at hg
      exact Nat.Coprime.symm hg
    have hsize : 2048 * (H ^ 2 + 2) ^ 2 ≤ m := by
      have h1 : H ^ 2 + 2 ≤ 578 := by nlinarith
      have h2 : (H ^ 2 + 2) ^ 2 ≤ 578 ^ 2 := Nat.pow_le_pow_left h1 2
      omega
    exact unit_arcs hH2 hmH hsize (by exact_mod_cast ha1) (by exact_mod_cast hah) hcop hZ
      (by rw [show (x : ℤ) = Z + ((x : ℤ) - Z) by ring, ha']; ring) hxm hco

/-- D4 `small4_not_long` against the explicit hypothesis `hD3` (the frozen type of D3) -/
theorem l12_small4_not_long (hD3 : l12_TwoShift) {progs : List Prog62} (hok : ∀ t ∈ progs, t.OK)
    (hall : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m) (hS : Small4 m x) :
    ¬ Long (m + 1) x := by
  rcases hS with ⟨Z, hZ, hH⟩ | ⟨Z, hZ, hH⟩
  · have hZ' : Z = 1 ∨ Z = -1 := by simpa using hZ
    exact l12_unit_case hm hx1 hxm hco hZ' hH
  · have hZ' : Z = 2 ∨ Z = -2 := by simpa using hZ
    exact hD3 hok hall hm hx1 hxm hco hZ' hH

end F12S.R9
