import F12S.Units

/-!
# F12S: the non-units (`DESIGN.md` §3)

A long non-unit digit `1 ≤ x < m` of an admissible base outside the families, `16·10⁶ < m < 10⁹`, lies in one of
the eleven classes: C12.67 gives `(Q, A, τ)` with `g | τ`, C12.68 puts `(g, d, Q, |τ|/g)` in the table, C12.69
narrows it to the eleven or the three, and C12.70 rules out the three outside its exception column, which only
the families meet.
-/

namespace F12S

open Niceness

/-- each row of C12.70's exception column is a family shape -/
theorem family_of_exc70 {g m : ℕ} (h : Exc70 g m) : Family m := by
  rcases h with ⟨_, h⟩ | ⟨_, h | h | h⟩ | ⟨_, h⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inr h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))

/-- the non-unit branch of the case tree -/
theorem nonunit_in_classes (I : Inputs) {m x : ℕ} (hm : 16000000 < m) (h9 : m < 10 ^ 9) (hA : Adm m)
    (hF : ¬ Family m) (hx1 : 1 ≤ x) (hxm : x < m) (hc : ¬ Nat.Coprime x m) (hL : Long (m + 1) x) :
    InClasses m x := by
  have hg : 1 < gN m x := g_gt_one (by omega) hc
  obtain ⟨Q, A, τ, hRel, hgcd, hQ1, hQ64, hgdvd, hgle, hle300⟩ :=
    I.c12_67 m x hm.le hA hx1 hxm hg hL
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
  have hT := I.c12_68 m x Q A u hm.le hA hx1 hxm hg hL hform hgcd' hQ1 hQ64 hu1 hu300
  have hmem := I.c12_69 m x Q A u hm.le h9 hA hx1 hxm hg hL hform hgcd' hu0 hT
  have hnat : ((gN m x : ℤ) * u).natAbs = gN m x * u.natAbs := by
    rw [Int.natAbs_mul, Int.natAbs_natCast]
  rcases List.mem_append.mp hmem with h11 | h3
  · refine ⟨Q, A, (gN m x : ℤ) * u, hQ1, hRel, hgcd', ?_⟩
    rw [hnat]
    exact eleven_conv _ h11
  · exfalso
    have hR : (gN m x, Q, ((gN m x : ℤ) * u).natAbs) ∈ ResidT := by
      rw [hnat]
      exact resid_conv _ h3
    exact I.c12_70 m x Q A _ hm hA hx1 hxm hRel hR (fun h => hF (family_of_exc70 h)) hL

end F12S
