import R6LedgerDefs
import Windows

/-!
# Round 8 design sketch, track S, part 1: shared definitions (`R8SDefs`)

SKETCH FILE (`F12S/DESIGN-ROUND8.md` Part 2, track S = the field `c12_55s`). Every non-theorem declaration of
track S, and nothing else (no theorem, no `sorry`). Builder A copies it verbatim to `src/R8SDefs.lean` first.

Contents: the field type `Field55s` (verbatim from `Remaining11`); `CrossWin` (a square window of one digit
disjoint from an arbitrary family of cube labels: heavy-seven §1's "even across ends"); the cube polynomial of a
two-run word and the middle-segment phase `Fmid` (XII8 Lemma 3 as used in heavy-seven §4); the error bound (1) of
divisor-ranks §1 with the finite upper values of `bounds.py` (copied from `sketch/layerI/Row55s.lean`, namespace
changed); one ledger row `Row55` and the ledger `Ledger55` with its seven tagged rows (divisor-ranks §5.3 table).
-/

namespace F12S.R8.S

open Real Finset F12S Lumen.Address Niceness

/-! ## The field, verbatim -/

/-- the type of the field `c12_55s` of `Remaining11` -/
def Field55s : Prop :=
  ∀ i n u v a c, 41 ≤ i → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < 7 * 2 ^ i + 1 → c < 7 * 2 ^ i + 1 →
    Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
    ¬ (7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) ∧ ¬ (7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7)

/-! ## Windows across runs -/

/-- the square digits of `x` at addresses `A … A + E − 5` (sign `ε`) differ from the cube labels `⌊b{F k/m}⌋` for
`lo ≤ k ≤ hi`, where `F` may belong to ANOTHER digit or to the middle of the word (heavy-seven §1) -/
def CrossWin (m x E : ℕ) (ε A : ℤ) (F : ℤ → ℝ) (lo hi : ℤ) : Prop :=
  ∀ a k : ℤ, A ≤ a → a ≤ A + E - 5 → lo ≤ k → k ≤ hi → digit m (F k / m) ≠ square m x ε a

/-- the coefficient of `z^f` in `(a·z^(u+v) + (c − a)·z^v − c)³` -/
noncomputable def cubeCoef (a c u v f : ℕ) : ℤ :=
  ((Polynomial.C (a : ℤ) * Polynomial.X ^ (u + v) + Polynomial.C ((c : ℤ) - a) * Polynomial.X ^ v -
      Polynomial.C (c : ℤ)) ^ 3).coeff f

/-- heavy-seven §4 (XII8 Lemma 3): the phase of the cube digit at physical position `k` in the middle segment,
`F(k) = X/m² + (W − (k+1)X)/m + Σ_{f>v} Y_f·C(f−k−1, 2)`, `X = Σ_{f>v} Y_f`, `W = Σ_{f>v} f·Y_f` -/
noncomputable def Fmid (m a c u v : ℕ) (k : ℤ) : ℝ :=
  let fs := (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f)
  let X : ℝ := ∑ f ∈ fs, (cubeCoef a c u v f : ℝ)
  let W : ℝ := ∑ f ∈ fs, (f : ℝ) * cubeCoef a c u v f
  X / (m : ℝ) ^ 2 + (W - (k + 1) * X) / m +
    ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) * (((f : ℝ) - k - 1) * ((f : ℝ) - k - 2) / 2)

/-! ## The error bound (1) of divisor-ranks §1 and its finite upper values (layer I `Row55s.lean`) -/

/-- the threshold of divisor-ranks §5.3 -/
def M55 : ℝ := 9 * 10 ^ 12
/-- `|coef|` at `n ≠ 0` of a trapezoid of integral `a`, smoothing `h` -/
noncomputable def xc (a h : ℝ) (n : ℕ) : ℝ := |sin (π * a * n) * sin (π * h * n)| / (π ^ 2 * h * n ^ 2)
noncomputable def uU (a h : ℝ) : ℝ := ∑ n ∈ range 4096, 2 * xc a h (n + 1) + 2 / (π ^ 2 * h * 4096)
noncomputable def u1U (a h : ℝ) : ℝ :=
  ∑ n ∈ range 4096, 2 * √((n + 1 : ℕ) : ℝ) * xc a h (n + 1) + 4 / (π ^ 2 * h * 64)
noncomputable def yy (p c : ℝ) (i : ℕ) : ℝ := if i = 0 then 0 else if i ≤ 24 then xc p c i else 1 / (25 * π)
noncomputable def zc (p c : ℝ) (n : ℕ) : ℝ :=
  (range 26).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
    (fun i => (((i : ℝ) ^ 2 + (n : ℝ) ^ 2)) ^ ((1 : ℝ) / 4) * yy p c i)
noncomputable def CU (w h p c : ℝ) : ℝ :=
  2 * ∑ n ∈ range 4096, xc w h (n + 1) * zc p c (n + 1) + 4 / (π ^ 2 * h * 64) * min p (1 - p) * (1 + 40 ^ 2 / 4096 ^ 2)
noncomputable def b0U (p c : ℝ) : ℝ :=
  ∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num)) (fun l => xc p c (40 + 80 * b + l + 1))
    + (1 + 4040 / 80) / (π ^ 2 * c * 4040 ^ 2)
noncomputable def b1U (p c : ℝ) : ℝ :=
  ∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => √((40 + 80 * b + l + 1 : ℕ) : ℝ) * xc p c (40 + 80 * b + l + 1))
    + (1 + 2 * 4040 / 80) / (π ^ 2 * c * 4040 * 63)
noncomputable def b2 (p c : ℝ) : ℝ :=
  (range 40).sup' (Finset.nonempty_range_iff.mpr (by norm_num)) (fun l => xc p c (l + 1))
/-- the error bound (1) with `L = 80`, `a = d·Q²/M` -/
noncomputable def Err (d Q dmin : ℕ) (w p c f : ℝ) (u u1 v v1 C b0 b1 : ℝ) : ℝ :=
  let a : ℝ := d * Q ^ 2 / M55
  let A : ℝ := a ^ ((1 : ℝ) / 4)
  let V : ℝ := (a ^ 2 * 80 ^ 3 / 4) ^ ((1 : ℝ) / 6)
  let U : ℝ := min V ((a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8))
  A ^ 2 * (u1 * (1 - p) + v1 * w) + √(M55 / dmin) * ((w + u) * (1 - p + v)) / (f * M55 - 1)
    + 2 * A * (C + 2 * (b0 * u1 + b1 * u)) + U * u * v + (V - U) * u * (b2 p c + 2 * b0)

/-- one numeric row: every admissible value of the seven series (each below its finite upper value) gives
`Err < lhs` -/
def RowErr (d Q dmin : ℕ) (w h p c f lhs : ℝ) : Prop :=
  ∀ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u → 0 ≤ u1 → 0 ≤ v → 0 ≤ v1 → 0 ≤ C → 0 ≤ b0 → 0 ≤ b1 →
    u ≤ uU w h → u1 ≤ u1U w h → v ≤ uU p c → v1 ≤ u1U p c → C ≤ CU w h p c →
    b0 ≤ b0U p c → b1 ≤ b1U p c →
    Err d Q dmin w p c f u u1 v v1 C b0 b1 < lhs

/-- a row of the §5.3 table, as generated: tag (0 extraction, 1 α, 2 β Q = 3, 3 β Q ≥ 4, 4 β t ≥ 14, 5 cross,
6 interior), `Q₊`, `f`, the trapezoids, the left side (`(w − p)·λ` for extraction, `w − p` otherwise) -/
structure Row55 where
  tag : ℕ
  Qp : ℕ
  f : ℚ
  w : ℚ
  h : ℚ
  p : ℚ
  c : ℚ
  lhs : ℚ

/-- the numeric content of a row (d = d₋ = 7) -/
def Row55.OK (r : Row55) : Prop :=
  0 < r.h ∧ r.h ≤ r.w ∧ 0 < r.c ∧ r.c ≤ r.p ∧ r.w + r.h < 1 ∧ r.p + r.c < 1 ∧ 0 < r.f ∧ 2 < r.f * 9000000000000 ∧
  RowErr 7 r.Qp 7 r.w r.h r.p r.c r.f r.lhs

/-- the §5.3 parameters, exactly as in the table (the generator copies them; Lean compares) -/
def table55 : List (ℕ × ℕ × ℚ × ℚ × ℚ × ℚ × ℚ) :=
  [(0, 1, 424 / 10000, 45 / 100, 14 / 100, 25 / 100, 65 / 1000),
   (1, 1, 4 / 100000, 78 / 100, 24 / 1000, 736 / 1000, 24 / 1000),
   (2, 3, 4 / 100000, 56 / 100, 3 / 100, 52 / 100, 26 / 1000),
   (3, 80, 1 / 100000, 50 / 100, 9 / 100, 43 / 100, 5 / 100),
   (4, 80, 1 / 100000, 50 / 100, 9 / 100, 43 / 100, 5 / 100),
   (5, 8, 2 / 100000, 6 / 100, 24 / 1000, 3 / 100, 2 / 100),
   (6, 1, 2 / 100000, 50 / 100, 9 / 100, 43 / 100, 5 / 100)]

/-- the extraction factor of XII15 Lemma F(ii) at `a₀ = .026`, `Q₁ = 80`, `e₁ = 1/(400·.0424)`, with `10` for `π²` -/
def lam55 : ℚ :=
  let a0 : ℚ := 26 / 1000
  let e1 : ℚ := 1 / (400 * (424 / 10000))
  a0 * (1 - 10 * e1 ^ 2 / 6) - (1 + 10 * e1 ^ 2 / 4) / (3 * a0 * 80 ^ 2)

/-- the ledger of track S: for each of the seven tags, a row with exactly the table's parameters, its left side
(`(w − p)·lam55` for tag 0, `w − p` otherwise), and its numeric content -/
structure Ledger55 (rows : List Row55) : Prop where
  rows_ok : ∀ r ∈ rows, r.OK
  complete : ∀ e ∈ table55, ∃ r ∈ rows, r.tag = e.1 ∧ r.Qp = e.2.1 ∧ r.f = e.2.2.1 ∧ r.w = e.2.2.2.1 ∧
    r.h = e.2.2.2.2.1 ∧ r.p = e.2.2.2.2.2.1 ∧ r.c = e.2.2.2.2.2.2 ∧
    r.lhs = (if e.1 = 0 then (r.w - r.p) * lam55 else r.w - r.p)

end F12S.R8.S
