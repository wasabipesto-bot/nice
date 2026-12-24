import R7RowM
import R6Arith

/-!
# Round 7, leg 8: PG above `10⁹` from the ledger (D1 of `F12S/DESIGN-ROUND7.md` §2.4)

D1 is proved for the guarded ledger `Ledger63'` (builder E's rule-5 correction in `R7Defs`; the frozen `Cover63`
lacks the guard `1 ≤ cap`), as `field69big_of_ledger'`. Until builder E's leg 5 (`R7LineM`: B0b `line_okM_16`,
B4 `line_excludesM`) is handed in, the chain is proved here as `field69big_of_ledger'_B4` with B4 as an explicit
hypothesis `hB4` (the sketch's exact type of `line_excludesM`), and B0b by a private copy `line_okM_16F`.
With `R7LineM` built: `field69big_of_ledger' h := field69big_of_ledger'_B4 h line_excludesM`.

Chain (design §2.4): stage 1 → 2 (`resid9` / `complete` with A1 `step_dvd`), stage 2 → 3 (`row_soundM M9` /
`row_sound'`), stage 3 → 4 (`cover`, `1 ≤ ρ` by `rN_pos`), stage 4 → False (`lines_ok` + B0b + B4 at `16·10⁶`;
`lines9_ok` + B4 at `M9`; parity A8 `no_4_4_4_8`).
-/

set_option linter.unusedVariables false

namespace F12S.R7

open Real Finset F12S F12S.R6

/-- private copy of B0b (builder E's `line_okM_16`): `Line4.OKM` at `16·10⁶` is `Line4.OK` -/
theorem line_okM_16F (l : Line4) : Line4.OKM 16000000 l ↔ l.OK := by
  simp only [Line4.OKM, Line4.OK, Nat.cast_ofNat]

/-- stages 3 → 4 → False: a survivor of a row of `rows ++ rows9` with `ρ ≤ cap` is excluded -/
theorem stage34F {rows : List (Row × List (ℕ × ℤ))} {lines : List Line4}
    {rows9 : List (Row × List (ℕ × ℤ))} {lines9 : List Line4}
    (h : Ledger63' rows lines rows9 lines9)
    (hB4 : ∀ (M : ℕ) (hM : 16000000 ≤ M) {m x : ℕ} {A u : ℤ} (l : Line4) (hok : Line4.OKM M l)
      (hm : M ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
      (hL : Long (m + 1) x) (hg : gN m x = l.g) (hd : dN m x = l.d) (hQ : 1 ≤ l.Q)
      (hrel : (l.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (l.Q : ℤ) A = 1)
      (ht : u.natAbs = l.t) (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
      (hr : rN (ZN m l.Q x) R 1 (-(l.N : ℤ)) = l.r) (hu : u ≠ 0) (hN : 1 ≤ l.N), False)
    {m x Q : ℕ} {A u : ℤ} (hm : 1000000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hL : Long (m + 1) x)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u ≠ 0) (hQ1 : 1 ≤ Q)
    (e : Row × List (ℕ × ℤ)) (he : e ∈ rows ++ rows9) (heg : e.1.g = gN m x) (hed : e.1.d = dN m x)
    (heQ : e.1.Q = Q) (het : e.1.t = u.natAbs)
    (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
    (D : ℕ × ℤ) (hD : D ∈ e.2) (hcap : rN (ZN m Q x) R D.1 D.2 ≤ e.1.cap D) : False := by
  have hm0 : 0 < m := by omega
  have hρ : 1 ≤ rN (ZN m Q x) R D.1 D.2 := rN_pos (Z_pos hm0) R _ _
  obtain ⟨N, hN1, hDN, hall⟩ := h.cover e he D hD (by omega)
  subst hDN
  rcases hall _ hρ hcap with ⟨l, hl, hlg, hld, hlQ, hlt, hlN, hlr⟩ | ⟨l, hl, hlg, hld, hlQ, hlt, hlN, hlr⟩ |
      ⟨h4g, h4d, h4Q, h4t⟩
  · -- a round-6 retest, at `16·10⁶`
    refine hB4 16000000 le_rfl l ((line_okM_16F l).2 (h.lines_ok l hl)) (by omega) hA hx1 hxm hL
      (by rw [hlg, heg]) (by rw [hld, hed]) (by rw [hlQ, heQ]; exact hQ1) (by rw [hlQ, heQ]; exact hrel)
      (by rw [hlQ, heQ]; exact hco) (by rw [hlt, het]) R hR ?_ hu (by rw [hlN]; exact hN1)
    rw [hlr, hlQ, heQ, hlN]
    simp
  · -- a round-7 retest, at `10⁹`
    refine hB4 M9 (by unfold M9; norm_num) l (h.lines9_ok l hl) (by unfold M9; omega) hA hx1 hxm hL
      (by rw [hlg, heg]) (by rw [hld, hed]) (by rw [hlQ, heQ]; exact hQ1) (by rw [hlQ, heQ]; exact hrel)
      (by rw [hlQ, heQ]; exact hco) (by rw [hlt, het]) R hR ?_ hu (by rw [hlN]; exact hN1)
    rw [hlr, hlQ, heQ, hlN]
    simp
  · -- parity: (4, 4, 4, 8)
    have hQ4 : Q = 4 := by rw [← heQ, h4Q]
    subst hQ4
    have hg4 : gN m x = 4 := by rw [← heg, h4g]
    have hd4 : dN m x = 4 := by rw [← hed, h4d]
    rw [hg4] at hrel
    exact no_4_4_4_8 hm0 hx1 hg4 hd4 (by exact_mod_cast hrel) (by exact_mod_cast hco) (by rw [← het, h4t])

/-- D1 with B4 as an explicit hypothesis (until builder E's `R7LineM` is handed in) -/
theorem field69big_of_ledger'_B4 {rows : List (Row × List (ℕ × ℤ))} {lines : List Line4}
    {rows9 : List (Row × List (ℕ × ℤ))} {lines9 : List Line4}
    (h : Ledger63' rows lines rows9 lines9)
    (hB4 : ∀ (M : ℕ) (hM : 16000000 ≤ M) {m x : ℕ} {A u : ℤ} (l : Line4) (hok : Line4.OKM M l)
      (hm : M ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
      (hL : Long (m + 1) x) (hg : gN m x = l.g) (hd : dN m x = l.d) (hQ : 1 ≤ l.Q)
      (hrel : (l.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (l.Q : ℤ) A = 1)
      (ht : u.natAbs = l.t) (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
      (hr : rN (ZN m l.Q x) R 1 (-(l.N : ℤ)) = l.r) (hu : u ≠ 0) (hN : 1 ≤ l.N), False) :
    Field69big := by
  intro m x Q A u hm hA hx1 hxm hg1 hL hrel hco hu hIT
  by_contra hE
  have hm9 : 1000000000 ≤ m := by simpa using hm
  have hm0 : 0 < m := by omega
  -- the row of the table and `1 ≤ Q`
  obtain ⟨s, bs, hrow, hQ1⟩ : ∃ s bs, rowTbl (gN m x) (dN m x) = some (s, bs) ∧ 1 ≤ Q := by
    rcases hIT with ⟨h4, hd48, hQ6, _⟩ | ⟨s, bs, hrow, hQ1, _⟩
    · rw [h4]
      rcases hd48 with hd | hd <;> rw [hd] <;> exact ⟨_, _, rfl, by omega⟩
    · exact ⟨s, bs, hrow, hQ1⟩
  by_cases hRes : (gN m x, Q, u.natAbs) ∈ ResidU
  · -- stage 1 → 2 at `10⁹`
    obtain ⟨e, he, heg, hed, heQ, het⟩ := h.resid9 _ _ _ _ hIT hRes
    obtain ⟨R, hR, D, hD, hcap⟩ := row_soundM M9 (by unfold M9; norm_num) e.1 e.2 (h.rows9_ok e he)
      (by unfold M9; omega) hA hx1 hxm hL heg.symm hed.symm (by rw [heg]; exact hg1) (by rw [heQ]; exact hQ1)
      (by rw [heQ]; exact hrel) (by rw [heQ]; exact hco) het.symm hu
    rw [heQ] at hcap
    exact stage34F h hB4 hm9 hA hx1 hxm hL hrel hco hu hQ1 e (List.mem_append_right _ he) heg hed heQ het
      R hR D hD hcap
  · -- stage 1 → 2 at `16·10⁶`
    have hdiv : Nat.gcd (gN m x) (Q * (rowTbl (gN m x) (dN m x)).elim 1 Prod.fst) ∣ u.natAbs := by
      rw [hrow]
      exact Int.natCast_dvd.mp (step_dvd hm0 hA hx1 hrel hrow)
    have hnot : (gN m x, Q, u.natAbs) ∉ ElevenU ++ ResidU := by
      rw [List.mem_append, not_or]; exact ⟨hE, hRes⟩
    obtain ⟨e, he, heg, hed, heQ, het⟩ := h.complete _ _ _ _ hIT hnot hdiv
    obtain ⟨R, hR, D, hD, hcap⟩ := row_sound' e.1 e.2 (h.rows_ok e he)
      (by omega) hA hx1 hxm hL heg.symm hed.symm (by rw [heg]; exact hg1) (by rw [heQ]; exact hQ1)
      (by rw [heQ]; exact hrel) (by rw [heQ]; exact hco) het.symm hu
    rw [heQ] at hcap
    exact stage34F h hB4 hm9 hA hx1 hxm hL hrel hco hu hQ1 e (List.mem_append_left _ he) heg hed heQ het
      R hR D hD hcap

end F12S.R7
