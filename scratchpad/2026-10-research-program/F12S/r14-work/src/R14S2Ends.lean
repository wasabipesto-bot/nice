import R13S2Ends
import R14S0Eq
import R14Defs

/-!
# Round 14, leg S2 (`R14S2Ends`): TD §4.3: the labels, the retained ends

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-! Helpers of leg S2 (prefix `s2_`, suffix `14`): the checker's window lengths are `E41`, `E41'`; an entry
accepted by `sqOK` is an entry of the list with a cube position and a square address of the package's window
with equal labels; such a pair, or two cube positions with equal labels, refute an end of that length
(round 12's `seg_high`, `seg_low`; round 13's label statements). The proofs follow round 13's `ends_sound`. -/

/-- the checker's `E` is `E41` -/
theorem s2_E14 (m : ℕ) : R14K.E m = E41 m := by
  rw [s0_E14]
  show (84 * m + 999) / 1000 = (84 * m + 1000 - 1) / 1000
  omega

/-- the checker's `E'` is `E41'` -/
theorem s2_E14' (m : ℕ) : R14K.E' m = E41' m := by
  rw [s0_E14']
  show (116 * m + 999) / 1000 = (116 * m + 1000 - 1) / 1000
  omega

/-- an entry accepted by `sqOK` on the high side: an entry `(i, x, 1, p, a)` of the list with a cube position
`2 ≤ p ≤ E − 5` and an address `1 ≤ a ≤ E − 4` with equal labels -/
theorem s2_sqOK_hi14 {i m x E : ℕ} : ∀ L : List (ℕ × ℕ × ℕ × ℕ × ℕ), R14K.sqOK i m x E 1 L = true →
    ∃ p a : ℕ, (i, x, 1, p, a) ∈ L ∧ 2 ≤ p ∧ p + 5 ≤ E ∧ 1 ≤ a ∧ a + 4 ≤ E ∧
      R13K.labS m x a = R13K.labC m x p
  | [], h => by
    rw [s0_sqOK_nil] at h
    exact absurd h (by decide)
  | (i', x', sd, p, a) :: rest, h => by
    rw [s0_sqOK_cons, show Nat.beq 1 1 = true from rfl, Bool.cond_true] at h
    simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq] at h
    rcases h with ⟨hi, hx, hs, hp, hpE, ha, haE, hl⟩ | h
    · refine ⟨p, a, ?_, hp, hpE, ha, haE, hl⟩
      rw [hi, hx, hs]
      exact List.mem_cons.mpr (Or.inl rfl)
    · obtain ⟨p', a', hmem, hr⟩ := s2_sqOK_hi14 rest h
      exact ⟨p', a', List.mem_cons.mpr (Or.inr hmem), hr⟩

/-- an entry accepted by `sqOK` on the low side: an entry `(i, x, 0, p, a)` of the list with a cube position
`−p`, `1 ≤ p ≤ E`, and an address `3 ≤ a ≤ E − 2` with equal labels -/
theorem s2_sqOK_lo14 {i m x E : ℕ} : ∀ L : List (ℕ × ℕ × ℕ × ℕ × ℕ), R14K.sqOK i m x E 0 L = true →
    ∃ p a : ℕ, (i, x, 0, p, a) ∈ L ∧ 1 ≤ p ∧ p ≤ E ∧ 3 ≤ a ∧ a + 2 ≤ E ∧
      R13K.labSn m x a = R13K.labCn m x p
  | [], h => by
    rw [s0_sqOK_nil] at h
    exact absurd h (by decide)
  | (i', x', sd, p, a) :: rest, h => by
    rw [s0_sqOK_cons, show Nat.beq 0 1 = false from rfl, Bool.cond_false] at h
    simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq] at h
    rcases h with ⟨hi, hx, hs, hp, hpE, ha, haE, hl⟩ | h
    · refine ⟨p, a, ?_, hp, hpE, ha, haE, hl⟩
      rw [hi, hx, hs]
      exact List.mem_cons.mpr (Or.inl rfl)
    · obtain ⟨p', a', hmem, hr⟩ := s2_sqOK_lo14 rest h
      exact ⟨p', a', List.mem_cons.mpr (Or.inr hmem), hr⟩

/-- a cube position and a square address of the high window of length `E` with equal labels refute a high end
of length `E` -/
theorem s2_hi_sq14 {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E)
    (hK : KGe (m + 1) x E) {k a : ℕ} (hk2 : 2 ≤ k) (hkE : k + 5 ≤ E) (ha1 : 1 ≤ a) (haE : a + 4 ≤ E)
    (hl : R13K.labS m x a = R13K.labC m x k) : False := by
  have hm0 : 0 < m := by omega
  have S := seg_high hm hx1 hxm hE hK
  apply S.disjoint (a : ℤ) (k : ℤ) (by omega) (by omega) (by omega) (by omega)
  rw [← labC_sound hm0, ← labS_sound hm0, hl]

/-- two cube positions of the high window of length `E` with equal labels refute a high end of length `E` -/
theorem s2_hi_cc14 {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E)
    (hK : KGe (m + 1) x E) {p q : ℕ} (hpq : p < q) (hp : 2 ≤ p) (hq : q + 5 ≤ E)
    (hl : R13K.labC m x p = R13K.labC m x q) : False := by
  have hm0 : 0 < m := by omega
  have S := seg_high hm hx1 hxm hE hK
  have hc := S.cinj (p : ℤ) (q : ℤ) (by omega) (by omega) (by omega) (by omega)
    (by rw [← labC_sound hm0, ← labC_sound hm0, hl])
  omega

/-- a cube position and a square address of the low window of length `E` with equal labels refute a low end
of length `E` -/
theorem s2_lo_sq14 {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hJ : JGe (m + 1) x E) {n a : ℕ} (hn1 : 1 ≤ n) (hnE : n ≤ E) (ha3 : 3 ≤ a) (haE : a + 2 ≤ E)
    (hl : R13K.labSn m x a = R13K.labCn m x n) : False := by
  have hm0 : 0 < m := by omega
  have S := seg_low hm hx1 hxm hJ
  apply S.disjoint (a : ℤ) (-(n : ℤ)) (by omega) (by omega) (by omega) (by omega)
  rw [← labCn_sound hm0, ← labSn_sound hm0 x a (by omega), hl]

/-- two cube positions of the low window of length `E` with equal labels refute a low end of length `E` -/
theorem s2_lo_cc14 {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hJ : JGe (m + 1) x E) {p q : ℕ} (hpq : p < q) (hp : 1 ≤ p) (hq : q ≤ E)
    (hl : R13K.labCn m x p = R13K.labCn m x q) : False := by
  have hm0 : 0 < m := by omega
  have S := seg_low hm hx1 hxm hJ
  have hc := S.cinj (-(p : ℤ)) (-(q : ℤ)) (by omega) (by omega) (by omega) (by omega)
    (by rw [← labCn_sound hm0, ← labCn_sound hm0, hl])
  omega

/-- S2 `ends_sound14` (TD §4.3, "Verifying the labels"): for a digit that passes `R14K.endsOK`, each end is
shorter than `E`, or it is retained and shorter than `E′`. From round 13's label statements and `s2_findHi`,
`s2_findLo`, `s2_excOK_hi`, `s2_excOK_lo` (all general in the window length) and round 12's `seg_high`,
`seg_low` at `E` and at `E′`. `8 ≤ E` is needed (the positions are `2 + · % (E − 6)`) -/
theorem ends_sound14 {i m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E41 m)
    (hEE : E41 m ≤ E41' m) (h : R14K.endsOK i m x = true) :
    (¬ KGe (m + 1) x (E41 m) ∨ (Ret14 i x 1 ∧ ¬ KGe (m + 1) x (E41' m))) ∧
      (¬ JGe (m + 1) x (E41 m) ∨ (Ret14 i x 0 ∧ ¬ JGe (m + 1) x (E41' m))) := by
  have hE' : 8 ≤ E41' m := le_trans hE hEE
  rw [s0_endsOK14] at h
  simp only [Bool.and_eq_true, Bool.or_eq_true] at h
  rw [s2_E14, s2_E14'] at h
  obtain ⟨hhi, hlo⟩ := h
  refine ⟨?_, ?_⟩
  · rcases hhi with hf | he | hs | hr
    · left
      intro hK
      obtain ⟨k, a, hk2, hkE, ha1, haE, hl⟩ := s2_findHi hE _ _ hf
      exact s2_hi_sq14 hm hx1 hxm hE hK hk2 hkE ha1 haE hl
    · left
      intro hK
      obtain ⟨p, q, hpq, hp, hq, hl⟩ := s2_excOK_hi _ he
      exact s2_hi_cc14 hm hx1 hxm hE hK hpq hp hq hl
    · left
      intro hK
      obtain ⟨p, a, -, hp, hpE, ha, haE, hl⟩ := s2_sqOK_hi14 _ hs
      exact s2_hi_sq14 hm hx1 hxm hE hK hp hpE ha haE hl
    · right
      obtain ⟨p, a, hmem, hp, hpE, ha, haE, hl⟩ := s2_sqOK_hi14 _ hr
      exact ⟨⟨p, a, hmem⟩, fun hK => s2_hi_sq14 hm hx1 hxm hE' hK hp hpE ha haE hl⟩
  · rcases hlo with hf | he | hs | hr
    · left
      intro hJ
      obtain ⟨n, a, hn1, hnE, ha3, haE, hl⟩ := s2_findLo hE _ _ hf
      exact s2_lo_sq14 hm hx1 hxm hJ hn1 hnE ha3 haE hl
    · left
      intro hJ
      obtain ⟨p, q, hpq, hp, hq, hl⟩ := s2_excOK_lo _ he
      exact s2_lo_cc14 hm hx1 hxm hJ hpq hp hq hl
    · left
      intro hJ
      obtain ⟨p, a, -, hp, hpE, ha, haE, hl⟩ := s2_sqOK_lo14 _ hs
      exact s2_lo_sq14 hm hx1 hxm hJ hp hpE ha haE hl
    · right
      obtain ⟨p, a, hmem, hp, hpE, ha, haE, hl⟩ := s2_sqOK_lo14 _ hr
      exact ⟨⟨p, a, hmem⟩, fun hJ => s2_lo_sq14 hm hx1 hxm hJ hp hpE ha haE hl⟩

/-- S2b `ret_prod14` (TD §4.3, the Cartesian product): a retained high end and a retained low end of one
exponent belong to the same digit (the 18 entries of `R14K.ret`; both sides occur only at `i = 25, 31, 36`) -/
theorem ret_prod14 {i a c : ℕ} (ha : Ret14 i a 1) (hc : Ret14 i c 0) : a = c := by
  obtain ⟨p, q, h1⟩ := ha
  obtain ⟨p', q', h2⟩ := hc
  simp only [R14K.ret, List.mem_cons, Prod.mk.injEq, List.mem_nil_iff, or_false] at h1 h2
  omega

end F12S.R14
