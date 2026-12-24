import R7Defs

/-!
# Round 7, leg 1: statement C `c12_63i_of` (`R7Assembly`)

`Field67 → Field68 → Field69big → Field63`: for `m ≥ 10⁹` take `(Q, A, τ)` from `c12_67`, write `τ = g·u`, get
`InTable` from `c12_68` (`1 ≤ |u| ≤ 300`), then `(g, Q, |u|) ∈ ElevenU` from `Field69big`, and
`(g, Q, g·|u|) ∈ ElevenT` by `decide`. The argument is the one of the package's `Lumen.Dyadic.from_table`
(`conj12s/Lumen/DigitInputs.lean`), restricted to `m ≥ 10⁹`.
-/

namespace F12S.R7

open F12S

/-- C `c12_63i_of`: the field `c12_63i` from `c12_67`, `c12_68` and PG above `10⁹` -/
theorem c12_63i_of (h67 : Field67) (h68 : Field68) (h69 : Field69big) : Field63 := by
  intro m x hm hA hx1 hxm hg hL
  have hm16 : 16000000 ≤ m := le_trans (by norm_num) hm
  obtain ⟨Q, A, τ, hRel, hgcd, hQ1, hQ64, hgdvd, hgle, hle300⟩ := h67 m x hm16 hA hx1 hxm hg hL
  obtain ⟨u, rfl⟩ := hgdvd
  have hgpos : (0 : ℤ) < (gN m x : ℤ) := by exact_mod_cast (show 0 < gN m x by omega)
  have habs : |(gN m x : ℤ) * u| = (gN m x : ℤ) * |u| := by
    rw [abs_mul, abs_of_pos hgpos]
  rw [habs] at hgle hle300
  have hu1 : 1 ≤ |u| := by
    by_contra h
    rw [not_le] at h
    nlinarith [abs_nonneg u]
  have hu300 : |u| ≤ 300 := by
    by_contra h
    rw [not_le] at h
    nlinarith
  have hu0 : u ≠ 0 := by
    intro h
    rw [h, abs_zero] at hu1
    omega
  have hform : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) := by
    rw [hRel]; ring
  have hgcd' : Int.gcd (Q : ℤ) A = 1 := by rw [Int.gcd_comm]; exact hgcd
  have hT := h68 m x Q A u hm16 hA hx1 hxm hg hL hform hgcd' hQ1 hQ64 hu1 hu300
  have hmem := h69 m x Q A u hm hA hx1 hxm hg hL hform hgcd' hu0 hT
  have hnat : ((gN m x : ℤ) * u).natAbs = gN m x * u.natAbs := by
    rw [Int.natAbs_mul, Int.natAbs_natCast]
  refine ⟨Q, A, (gN m x : ℤ) * u, hRel, hgcd, ?_⟩
  rw [hnat]
  have hconv : ∀ t ∈ ElevenU, (t.1, t.2.1, t.1 * t.2.2) ∈ ElevenT := by decide
  exact hconv _ hmem

end F12S.R7
