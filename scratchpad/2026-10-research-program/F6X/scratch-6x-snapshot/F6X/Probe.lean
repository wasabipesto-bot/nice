import F6X.Defs

/-! kernel feasibility probe (not part of the design): one exponent, every closed fact -/

namespace F6X
open F6A Finset

theorem cstar_eq {k c : ℕ} (hc : c ≤ 2 ^ k) (h1 : c ^ 5 ≤ 2 ^ (k * tnum k))
    (h2 : 2 ^ (k * tnum k) < (c + 1) ^ 5) : cstar k = c := by
  unfold cstar
  rw [Nat.findGreatest_eq_iff]
  refine ⟨hc, fun _ => h1, fun n hn _ hle => ?_⟩
  have : (c + 1) ^ 5 ≤ n ^ 5 := Nat.pow_le_pow_left hn 5
  omega

theorem p_cstar29 : cstar 29 = 55 := cstar_eq (by decide +kernel) (by decide +kernel) (by decide +kernel)

theorem p_big29_c2 : bT1hi 29 < bS0lo 29 := by decide +kernel
theorem p_t1_29 : 0 ≤ bT1hi 29 := by decide +kernel
theorem p_rows29 : (rowsS 29).card = 624 := by decide +kernel
theorem p_lam29 : Lam 29 = 108662 := by decide +kernel
theorem p_sum29 : ∑ r ∈ rows00 29, (hi00 29 r - lo00 29 r) = 17099240 := by decide +kernel

end F6X
