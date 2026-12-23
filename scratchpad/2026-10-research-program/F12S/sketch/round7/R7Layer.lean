import R7Defs

/-!
# Round 7 design sketch, part 2: the round-6 layer at a general lower bound `M` (`R7Layer`)

SKETCH FILE: every `sorry` is intended; each is the body of a statement for a builder (`F12S/DESIGN-ROUND7.md`
Part 2, legs in Part 4). Every statement is the round-6 statement as BUILT (`r6-work/src/`: `S_mono` in `R6Costs`,
`row_sound'` in `R6Row`, `fixed_line'` in `R6Line`), with `16000000 ≤ m` replaced by `16000000 ≤ M`, `M ≤ m` and
the literal `16000000` replaced by `M` in the costs; the hypotheses the round-6 builders had to add (`u ≠ 0`,
`1 ≤ l.N`, `l.b₀ < l.S`) are included from the start. The proofs are the round-6 proofs with the same substitution:
`master` and `master_gen` are used UNCHANGED (they need only `16·10⁶ ≤ m` and `SideOK` at `16·10⁶`).

Where the hypotheses come from in the ledger (round-6 lesson 1):
* `16000000 ≤ M`: `M = M9 = 10⁹` (by `norm_num`); `M ≤ m`: the field's `10 ^ 9 ≤ m`;
* `0 ≤ P.w`, `0 ≤ P.p`, `0 < P.h`, `0 < P.c`, `2 < f·16·10⁶` (hence `2 < f·M`): `SideOK`, first conjunct of
  `Row.sideM` / `Line4.OKM`;
* `u ≠ 0`: the field (`Field69big`); `1 ≤ Q`, `1 < g`: `InTable` and the field;
* `1 ≤ l.N`, `l.b₀ < l.S`: `Cover63` (`1 ≤ N`) and `Line4.OKM`.
Degenerate cases examined before freezing (design §2.3): `M = 0` (excluded by `16000000 ≤ M`), `eLo = 0`
(excluded), `f ≤ 0` (excluded by `2 < f * M`), `surv = []` (conclusion false: the statement then says that the
hypotheses are contradictory, which is what a row without survivors certifies), `l.N = 0` (excluded), `u = 0`
(excluded), `l.r = 0` (impossible: `rN … ≥ 1`; not excluded, not needed).
-/

namespace F12S.R7

open Real Finset F12S F12S.R6

/-! ## B0: the `M` versions are the round-6 predicates at `M = 16·10⁶` (fidelity checks, for the auditor) -/

/-- B0a: `Row.OKM` at `16·10⁶` is `Row.OK` (the copies are faithful). Not `Iff.rfl`: `((16000000 : ℕ) : ℝ)` and
the real literal `16000000` are equal by `Nat.cast_ofNat`, not by unfolding. -/
theorem okM_16 (r : Row) (surv : List (ℕ × ℤ)) : Row.OKM 16000000 r surv ↔ r.OK surv := by
  sorry

/-- B0b: `Line4.OKM` at `16·10⁶` is `Line4.OK` -/
theorem line_okM_16 (l : Line4) : Line4.OKM 16000000 l ↔ l.OK := by
  sorry

/-! ## B1: `S` and `b₀` at a general `M` (round 6 D2 `S_mono`) -/

/-- B1 `S_monoM`: the constants at `M` dominate those at `m ≥ M` -/
theorem S_monoM {M m eLo : ℕ} {f : ℝ} (hM0 : 0 < M) (hm : M ≤ m) (he : 0 < eLo) (hf : 2 < f * M) :
    Real.sqrt ((m : ℝ) / eLo) / Nat.floor (f * m) ≤ Real.sqrt ((M : ℝ) / eLo) / (f * M - 1) ∧
    1 / (4 * Real.sqrt (Nat.floor (f * m))) ≤ 1 / (4 * Real.sqrt (f * M - 1)) := by
  sorry

/-! ## B2: one row at `M` (round 6 J1 `row_sound'`) -/

/-- B2 `row_soundM`: if a row's numbers hold at `M`, a long digit with this input and `m ≥ M` has its exceptional
line among the survivors, with `r ≤ cap` -/
theorem row_soundM (M : ℕ) (hM : 16000000 ≤ M) (r : Row) (surv : List (ℕ × ℤ)) (hOK : Row.OKM M r surv)
    {m x : ℕ} {A u : ℤ}
    (hm : M ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hL : Long (m + 1) x)
    (hg : gN m x = r.g) (hd : dN m x = r.d) (hg1 : 1 < r.g) (hQ : 1 ≤ r.Q)
    (hrel : (r.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (r.Q : ℤ) A = 1)
    (ht : u.natAbs = r.t) (hu : u ≠ 0) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      ∃ D ∈ surv, rN (ZN m r.Q x) R D.1 D.2 ≤ r.cap D := by
  sorry

/-! ## B3: the fixed line at `M` (round 6 H1 `fixed_line'`) and its numeric form -/

/-- B3 `fixed_lineM`: with the line `(1, −N)` fixed at denominator `r`, a long digit with `m ≥ M` forces
`lineLower ≤ base + offExtra`, the off-line extra now at `M` -/
theorem fixed_lineM (M : ℕ) (hM : 16000000 ≤ M) {m x : ℕ} {A u : ℤ} (l : Line4) (hm : M ≤ m) (hA : Adm m)
    (hx1 : 1 ≤ x) (hxm : x < m)
    (hL : Long (m + 1) x) (hg : gN m x = l.g) (hd : dN m x = l.d) (hQ : 1 ≤ l.Q)
    (hrel : (l.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (l.Q : ℤ) A = 1)
    (ht : u.natAbs = l.t) (hS : SideOK l.g l.Q l.t l.P)
    (hconsts : Real.sqrt ((M : ℝ) / (eLo l.d l.Q l.t : ℝ)) / ((l.P.f : ℝ) * M - 1) ≤ l.S ∧
      1 / (4 * Real.sqrt ((l.P.f : ℝ) * M - 1)) ≤ l.b₀)
    (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) (hr : rN (ZN m l.Q x) R 1 (-(l.N : ℤ)) = l.r)
    (hu : u ≠ 0) (hN : 1 ≤ l.N) (hbS : (l.b₀ : ℝ) < l.S) :
    let P := l.P
    let s : ℝ := l.S - l.b₀
    let e : ℝ := eHi l.g l.d l.Q l.t
    max ((P.w : ℝ) * P.p - 2 * ∑' k : ℕ, |coef P.w P.h (((k : ℤ) + 1) * l.N)| * |coef P.p P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)))
        ((P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N) ≤
      l.S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
              (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) +
      ∑' ij : ℤ × ℤ, wt P ij * (max 0 (Real.sqrt (e * l.r * |(ij.2 : ℝ)| / M) - s / 2) +
                                max 0 (Real.sqrt (e * l.r * l.N * |(ij.1 : ℝ)| / M) - s / 2)) := by
  sorry

/-- B4 `line_excludesM`: a checked retest at `M` excludes its denominator: the finite form `Line4.OKM` contradicts
B3 (sums to 64 and 4096 plus the tails of PG §§4, 6 dominate the series; round 6 has the same step for `M = 16·10⁶`
in its leg 15) -/
theorem line_excludesM (M : ℕ) (hM : 16000000 ≤ M) {m x : ℕ} {A u : ℤ} (l : Line4) (hok : Line4.OKM M l)
    (hm : M ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hL : Long (m + 1) x) (hg : gN m x = l.g) (hd : dN m x = l.d) (hQ : 1 ≤ l.Q)
    (hrel : (l.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (l.Q : ℤ) A = 1)
    (ht : u.natAbs = l.t) (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
    (hr : rN (ZN m l.Q x) R 1 (-(l.N : ℤ)) = l.r) (hu : u ≠ 0) (hN : 1 ≤ l.N) : False := by
  sorry

end F12S.R7
