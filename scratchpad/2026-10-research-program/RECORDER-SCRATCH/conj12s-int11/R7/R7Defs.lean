import R6LedgerDefs

/-!
# Round 7 design sketch, part 1: the shared definitions (`R7Defs`)

SKETCH FILE (`F12S/DESIGN-ROUND7.md` Part 2). This file holds EVERY non-theorem declaration of the round-7 sketch
and nothing else: no theorem, no `sorry`. Builder A copies it verbatim to `src/R7Defs.lean` as the first action of
leg 1; no leg defines any declaration of this file again (round-6 lesson 2).

Contents:
* the three field types the derivation consumes and the one it produces, verbatim from
  `F12S/conj12s/F12S/Remaining11.lean` (`Field63` = `c12_63i`, `Field67` = `c12_67`, `Field68` = `c12_68`);
* `Field69big`: the conclusion of C12.69 (PG) for `m ≥ 10⁹`, with the three residual triples excluded;
* the round-6 row and line predicates with the constant `M = 16·10⁶` replaced by a parameter `M` WHERE IT IS
  THE LOWER BOUND OF `m` IN THE COSTS (`Z₀ = ⌊M/e₊⌋`, `S`, `b₀`, the elimination bound, the off-line extra).
  `SideOK` (the window inequality, PG (3)) is kept at `16·10⁶` on purpose, so that the round-6 master
  inequality (`master`, `master_gen`, both stated for `16·10⁶ ≤ m`) is used unchanged;
* `M9 = 10⁹` and the ledger `Ledger63`.

Each `…M` definition is the round-6 definition (`R6LedgerDefs`, sketch `round6/R6Ledger.lean`) with the literal
`16000000` replaced by `M` and the names of the round-6 sub-predicates replaced by their `M` versions; nothing else
differs (checked in `R7Layer.lean`: `Row.OKM 16000000 r s ↔ r.OK s` and `Line4.OKM 16000000 l ↔ l.OK` by `Iff.rfl`). The `…M`
predicates live in the namespace `F12S.R7`, so they are written `Row.OKM M r s`, not `r.OKM M s`.
-/

namespace F12S.R7

open Real Finset F12S F12S.R6

/-! ## The field types, verbatim from `Remaining11` -/

/-- the type of the field `c12_63i` of `Remaining11` (C12.63 (i)), verbatim -/
def Field63 : Prop :=
  ∀ m x, 10 ^ 9 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ (gN m x, Q, τ.natAbs) ∈ ElevenT

/-- the type of the field `c12_67` of `Remaining11` (C12.67), verbatim -/
def Field67 : Prop :=
  ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
      (gN m x : ℤ) ∣ τ ∧ (gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (gN m x : ℤ)

/-- the type of the field `c12_68` of `Remaining11` (C12.68), verbatim -/
def Field68 : Prop :=
  ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x →
    Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → 1 ≤ Q → Q ≤ 64 → 1 ≤ |u| → |u| ≤ 300 →
    InTable (gN m x) (dN m x) Q u.natAbs

/-- PG's conclusion above `10⁹` with the residual triples excluded: the type of `Field69` (`R6Base`) with
`16000000 ≤ m → m < 10 ^ 9` replaced by `10 ^ 9 ≤ m` and `ElevenU ++ ResidU` by `ElevenU` -/
def Field69big : Prop :=
  ∀ m x (Q : ℕ) (A u : ℤ), 10 ^ 9 ≤ m → Adm m → 1 ≤ x → x < m →
    1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
    (gN m x, Q, u.natAbs) ∈ ElevenU

/-! ## The row predicates with `M` as a parameter (round 6 `Row.*`, `16000000` ↦ `M` in the costs) -/

/-- the lower bound of `m` used by the rows of round 7 -/
def M9 : ℕ := 1000000000

/-- `Z₀ = ⌊M/e₊⌋` -/
def Row.Z₀M (M : ℕ) (r : Row) : ℕ := M / eHi r.g r.d r.Q r.t

/-- N1 at `M`: `SideOK` stays at `16·10⁶` (see the header) -/
def Row.sideM (M : ℕ) (r : Row) : Prop :=
  SideOK r.g r.Q r.t r.P ∧ 0 < r.mu ∧ r.b₀ < r.S ∧ 2 * I₀ ^ 2 < Row.Z₀M M r

/-- N2 at `M` -/
def Row.constsM (M : ℕ) (r : Row) : Prop :=
  Real.sqrt ((M : ℝ) / (eLo r.d r.Q r.t : ℝ)) / ((r.P.f : ℝ) * M - 1) ≤ r.S ∧
    1 / (4 * Real.sqrt ((r.P.f : ℝ) * M - 1)) ≤ r.b₀

/-- N3 at `M` -/
def Row.chordsM (M : ℕ) (r : Row) : Prop :=
  let s : ℝ := r.S - r.b₀
  ∀ D ∈ boxDirs I₀,
    fP r.P (Row.Z₀M M r) s (min (I₀ / D.1) (I₀ / D.2.natAbs)) D.1 D.2.natAbs 0 ≤ r.Bd D ∧
    fP r.P (Row.Z₀M M r) s (min (I₀ / D.1) (I₀ / D.2.natAbs)) D.1 D.2.natAbs
        ((1 / 2) * Real.logb 2 ((Row.Z₀M M r : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤ r.Bd D + r.Cd D * r.Ulo D ∧
    0 < (r.Ulo D : ℝ) ∧
    (r.Ulo D : ℝ) ≤ (1 / 2) * Real.logb 2 ((Row.Z₀M M r : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)) ∧
    0 ≤ r.Cd D ∧ r.Cd D ≤ r.θ

/-- N5's cost expression at `M` -/
noncomputable def Row.costsM (M : ℕ) (r : Row) : ℝ :=
  let P := r.P
  let s : ℝ := r.S - r.b₀
  let Z₀ : ℝ := Row.Z₀M M r
  let N : ℕ := 4096
  let Ux : ℝ := 2 * ∑ j ∈ Icc (1 : ℕ) N, |coef P.w P.h j| + 2 / (π ^ 2 * P.h * N)
  let Vy : ℝ := 2 * ∑ i ∈ Icc (1 : ℕ) N, |coef P.p P.c i| + 2 / (π ^ 2 * P.c * N)
  let base : ℝ := r.S * ((P.w + Ux) * (P.p + Vy) - P.w * P.p)
  let axis : ℝ :=
    P.p * (2 * ∑ j ∈ Icc (1 : ℕ) N, |coef P.w P.h j| * max 0 (Real.sqrt ((j : ℝ) / Z₀) - s) +
             4 / (π ^ 2 * P.h * Real.sqrt N) / Real.sqrt Z₀) +
    P.w * (2 * ∑ i ∈ Icc (1 : ℕ) N, |coef P.p P.c i| * max 0 (Real.sqrt ((i : ℝ) / Z₀) - s) +
             4 / (π ^ 2 * P.c * Real.sqrt N) / Real.sqrt Z₀)
  let joint : ℝ := ∑ D ∈ boxDirs I₀, (r.Bd D : ℝ) + r.θ * Real.logb 2 Z₀ +
      ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q), max 0 ((r.Hq q : ℝ) - r.θ) * Real.logb 2 q.minFac
  base + axis + joint

/-- N5 at `M` -/
def Row.budgetM (M : ℕ) (r : Row) : Prop :=
  ∃ tailUb : ℚ, r.ub.head? = some tailUb ∧
    (∀ {Z : ℕ} {R : ℤ}, Row.Z₀M M r ≤ Z → IsCoprime R (Z : ℤ) → outEx r.P (Row.Z₀M M r) I₀ Z R ≤ tailUb) ∧
    Row.costsM M r + tailUb + r.mu ≤ (r.P.w : ℝ) * r.P.p

/-- N7 at `M` -/
def Row.elimM (M : ℕ) (r : Row) (surv : List (ℕ × ℤ)) : Prop :=
  ∀ D ∈ boxDirs I₀,
    D ∈ surv ∨
    ((D.1 : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * D.2 ^ 3 * (r.Q : ℤ) ^ 2 ≠ 0 ∧
      eHi r.g r.d r.Q r.t * r.cap D * ((D.1 : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * D.2 ^ 3 * (r.Q : ℤ) ^ 2).natAbs
        < M)

/-- everything numeric for one row at `M` (`Row.classes` and `Row.lines` do not depend on `M`) -/
def Row.OKM (M : ℕ) (r : Row) (surv : List (ℕ × ℤ)) : Prop :=
  Row.sideM M r ∧ Row.constsM M r ∧ Row.chordsM M r ∧ r.classes ∧ Row.budgetM M r ∧ r.lines ∧ Row.elimM M r surv

/-! ## The fixed-line retest with `M` as a parameter (round 6 `Line4.OK`, `16000000` ↦ `M` in `S`, `b₀`, `e/M`) -/

/-- H2 at `M` (`SideOK` stays at `16·10⁶`) -/
def Line4.OKM (M : ℕ) (l : Line4) : Prop :=
  let P := l.P
  let s : ℝ := l.S - l.b₀
  let e : ℝ := eHi l.g l.d l.Q l.t
  let N : ℕ := 4096
  let Ux : ℝ := 2 * ∑ j ∈ Icc (1 : ℕ) N, |coef P.w P.h j| + 2 / (π ^ 2 * P.h * N)
  let Vy : ℝ := 2 * ∑ i ∈ Icc (1 : ℕ) N, |coef P.p P.c i| + 2 / (π ^ 2 * P.c * N)
  let exJ : ℝ := 2 * ∑ j ∈ Icc (1 : ℕ) N, |coef P.w P.h j| * max 0 (Real.sqrt (e * l.r * j / M) - s / 2) +
      4 * Real.sqrt (e * l.r / M) / (64 * π ^ 2 * P.h)
  let exI : ℝ := 2 * ∑ i ∈ Icc (1 : ℕ) N, |coef P.p P.c i| * max 0 (Real.sqrt (e * l.r * l.N * i / M) - s / 2) +
      4 * Real.sqrt (e * l.r * l.N / M) / (64 * π ^ 2 * P.c)
  let lower1 : ℝ := (P.w : ℝ) * P.p - 2 * (∑ k ∈ Icc (1 : ℕ) 64, |coef P.w P.h ((k : ℤ) * l.N)| * |coef P.p P.c k| *
      Real.sqrt (Nat.gcd k l.r / (l.r : ℝ)) + 2 / (3 * π ^ 4 * (P.h : ℝ) * P.c * (l.N : ℝ) ^ 2 * 64 ^ 3))
  let lower2 : ℝ := (P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N
  SideOK l.g l.Q l.t l.P ∧
  Real.sqrt ((M : ℝ) / (eLo l.d l.Q l.t : ℝ)) / ((P.f : ℝ) * M - 1) ≤ l.S ∧
  1 / (4 * Real.sqrt ((P.f : ℝ) * M - 1)) ≤ l.b₀ ∧ l.b₀ < l.S ∧
  l.S * ((P.w + Ux) * (P.p + Vy) - P.w * P.p) + (P.p + Vy) * exJ + (P.w + Ux) * exI < max lower1 lower2

/-! ## The ledger of round 7 -/

/-- a line retest `l` covers the survivor `(1, −N)` of row `r` at denominator `ρ` -/
def LineFor (l : Line4) (r : Row) (N ρ : ℕ) : Prop :=
  l.g = r.g ∧ l.d = r.d ∧ l.Q = r.Q ∧ l.t = r.t ∧ l.N = N ∧ l.r = ρ

/-- every survivor of every row, at every denominator up to its cap, is excluded: by a round-6 retest (`lines`,
at `16·10⁶`, valid for every `m ≥ 16·10⁶`), by a round-7 retest (`lines9`, at `10⁹`), or by parity
(`(4, 4, 4, 8)`, round 6 A8 `no_4_4_4_8`). Replaces PG §5 above `10⁹` (see the design, §1.4). -/
def Cover63 (rows : List (Row × List (ℕ × ℤ))) (lines lines9 : List Line4) : Prop :=
  ∀ e ∈ rows, ∀ D ∈ e.2, ∃ N : ℕ, 1 ≤ N ∧ D = (1, -(N : ℤ)) ∧ ∀ ρ, 1 ≤ ρ → ρ ≤ e.1.cap D →
    (∃ l ∈ lines, LineFor l e.1 N ρ) ∨ (∃ l ∈ lines9, LineFor l e.1 N ρ) ∨
    (e.1.g = 4 ∧ e.1.d = 4 ∧ e.1.Q = 4 ∧ e.1.t = 8)

/-- the residual triples of `InTable` have rows at `10⁹` -/
def Resid9 (rows9 : List (Row × List (ℕ × ℤ))) : Prop :=
  ∀ g d Q t, InTable g d Q t → (g, Q, t) ∈ ResidU →
    ∃ e ∈ rows9, e.1.g = g ∧ e.1.d = d ∧ e.1.Q = Q ∧ e.1.t = t

/-- the ledger of round 7: the round-6 rows and retests (at `16·10⁶`, reused unchanged), the residual rows and
the diagonal retests at `10⁹`, and the coverage of every survivor -/
structure Ledger63 (rows : List (Row × List (ℕ × ℤ))) (lines : List Line4)
    (rows9 : List (Row × List (ℕ × ℤ))) (lines9 : List Line4) : Prop where
  rows_ok : ∀ e ∈ rows, e.1.OK e.2
  complete : Complete rows
  lines_ok : ∀ l ∈ lines, l.OK
  rows9_ok : ∀ e ∈ rows9, Row.OKM M9 e.1 e.2
  resid9 : Resid9 rows9
  lines9_ok : ∀ l ∈ lines9, Line4.OKM M9 l
  cover : Cover63 (rows ++ rows9) lines lines9

/-! ## Rule-5 correction (builder E, round 7 leg 1): the coverage with the guard `1 ≤ cap`

`Cover63` above lacks the guard `1 ≤ e.1.cap D →` that round 6's `Ledger69'.lines_cover` carries: three generated
survivors with cap 0 are not of the form `(1, −N)`, so `Cover63` is false on the generated data. `Cover63'` is the
same body with the guard after `∀ D ∈ e.2,`; `Ledger63'` is `Ledger63` with `cover : Cover63' …`. The frozen
`Cover63` and `Ledger63` above are kept untouched. -/

/-- `Cover63` with the guard `1 ≤ e.1.cap D` (rule 5) -/
def Cover63' (rows : List (Row × List (ℕ × ℤ))) (lines lines9 : List Line4) : Prop :=
  ∀ e ∈ rows, ∀ D ∈ e.2, 1 ≤ e.1.cap D → ∃ N : ℕ, 1 ≤ N ∧ D = (1, -(N : ℤ)) ∧ ∀ ρ, 1 ≤ ρ → ρ ≤ e.1.cap D →
    (∃ l ∈ lines, LineFor l e.1 N ρ) ∨ (∃ l ∈ lines9, LineFor l e.1 N ρ) ∨
    (e.1.g = 4 ∧ e.1.d = 4 ∧ e.1.Q = 4 ∧ e.1.t = 8)

/-- `Ledger63` with the guarded coverage `Cover63'` (rule 5) -/
structure Ledger63' (rows : List (Row × List (ℕ × ℤ))) (lines : List Line4)
    (rows9 : List (Row × List (ℕ × ℤ))) (lines9 : List Line4) : Prop where
  rows_ok : ∀ e ∈ rows, e.1.OK e.2
  complete : Complete rows
  lines_ok : ∀ l ∈ lines, l.OK
  rows9_ok : ∀ e ∈ rows9, Row.OKM M9 e.1 e.2
  resid9 : Resid9 rows9
  lines9_ok : ∀ l ∈ lines9, Line4.OKM M9 l
  cover : Cover63' (rows ++ rows9) lines lines9

end F12S.R7
