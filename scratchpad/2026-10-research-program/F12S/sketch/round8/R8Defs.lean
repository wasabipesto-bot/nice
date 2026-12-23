import R6LedgerDefs
import LemmaC

/-!
# Round 8 design sketch, part 1: shared definitions (`R8Defs`)

SKETCH FILE (`F12S/DESIGN-ROUND8.md` Part 2). Every non-theorem declaration of the round-8 sketch, and nothing else:
no theorem, no `sorry`. Builder A copies it verbatim to `src/R8Defs.lean` as the first action of leg 1.

Round 8 is a PREPARATORY layer (design Part 1: no field is admissible under the kernel budget): the spaced-lift
test of SL (6)–(7) with real tents and sinc² aliases, the round-6 cost lemmas for ABSTRACT even weights, and C12.66
(NB) as a Lean theorem from a seven-row numeric ledger. Contents:
* `sincR`, `Hs` (the transform `a·sinc²(aξ)` of the tent of radius `a`), `Ycoef` (SL (7)), `fejK` (the Fejér
  average of a linear phase);
* `EvenW` (the properties of a weight the round-6 proofs use), `wtG` and the four excess sums for weights `x`, `y`
  (round 6's `axisEx`, `boxEx`, `outEx`, `lineEx`, `fP` with `|coef P.w P.h ·|` ↦ `x`, `|coef P.p P.c ·|` ↦ `y`);
* `Branch1` (C12.66 branch (i)), `RowNB` and its predicates (NB §§1–5 numerics at `M = 16·10⁶`, box `I = 64`),
  `LedgerNB`.
-/

namespace F12S.R8

open Real Finset F12S F12S.R6

/-! ## Tents and aliases (SL (6)–(7)) -/

/-- `sinc t = sin(πt)/(πt)`, `sinc 0 = 1` -/
noncomputable def sincR (t : ℝ) : ℝ := if t = 0 then 1 else Real.sin (π * t) / (π * t)

/-- `H(ξ) = a·sinc²(aξ)`, the Fourier transform of the tent `(1 − |t|/a)₊` -/
noncomputable def Hs (a ξ : ℝ) : ℝ := a * sincR (a * ξ) ^ 2

/-- `Y_0 = 2a/3`, `Y_i = (1 − sinc(2ai))/(π²ai²)` (SL (7)) -/
noncomputable def Ycoef (a : ℝ) (i : ℤ) : ℝ :=
  if i = 0 then 2 * a / 3 else (1 - sincR (2 * a * i)) / (π ^ 2 * a * (i : ℝ) ^ 2)

/-- the Fejér (tent-weighted) average of the linear phase `vθ` over `|v| < T` -/
noncomputable def fejK (T : ℕ) (θ : ℝ) : ℝ :=
  ‖(1 / ((T : ℂ) ^ 2)) * ∑ v ∈ Finset.Ioo (-(T : ℤ)) T,
      (((T : ℤ) - |v| : ℤ) : ℂ) * Complex.exp (2 * π * Complex.I * ((v : ℝ) * θ))‖

/-! ## Abstract weights (round-6 cost lemmas, generic) -/

/-- what the round-6 cost proofs use of a weight: non-negative, even, summable, `√|n|`-summable -/
def EvenW (x : ℤ → ℝ) : Prop :=
  (∀ n, 0 ≤ x n) ∧ (∀ n, x (-n) = x n) ∧ Summable x ∧ Summable (fun n : ℤ => Real.sqrt |(n : ℝ)| * x n)

/-- the weight of mode `(i, j)`: `y_i · x_j` (cell index `i`, address index `j`) -/
def wtG (x y : ℤ → ℝ) (ij : ℤ × ℤ) : ℝ := y ij.1 * x ij.2

noncomputable def axisExG (x y : ℤ → ℝ) (s : ℝ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑' ij : ℤ × ℤ, if ij ≠ 0 ∧ (ij.1 = 0 ∨ ij.2 = 0) then wtG x y ij * max 0 (alpha Z R ij - s) else 0

noncomputable def boxExG (x y : ℤ → ℝ) (s Z₀ : ℝ) (I : ℕ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑ i ∈ Icc (-(I : ℤ)) I, ∑ j ∈ Icc (-(I : ℤ)) I,
    if i ≠ 0 ∧ j ≠ 0 then wtG x y (i, j) * max 0 (min (alpha Z R (i, j)) (clip Z₀ (i, j)) - s) else 0

noncomputable def outExG (x y : ℤ → ℝ) (Z₀ : ℝ) (I : ℕ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑' ij : ℤ × ℤ, if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
    wtG x y ij * min (alpha Z R ij) (clip Z₀ ij) else 0

noncomputable def lineExG (x y : ℤ → ℝ) (Z₀ : ℝ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑' ij : ℤ × ℤ, if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wtG x y ij * max 0 (alpha Z R ij - clip Z₀ ij) else 0

/-- NB §2's `f_P(t)` for abstract weights -/
noncomputable def fPG (x y : ℤ → ℝ) (Z₀ s : ℝ) (K L N : ℕ) (t : ℝ) : ℝ :=
  ∑ k ∈ Icc 1 K, 2 * x ((k * N : ℕ) : ℤ) * y ((k * L : ℕ) : ℤ) *
    max 0 (Real.sqrt ((k : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) - s)

/-! ## C12.66 (NB) -/

/-- C12.66 branch (i): a small cube resonance (`Q ≤ 64`, `1 ≤ |τ|/g ≤ 300`) -/
def Branch1 (m x : ℕ) : Prop :=
  ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
    (gN m x : ℤ) ∣ τ ∧ (gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (gN m x : ℤ)

/-- NB's box `I = J = 64` and prime-power range `2IJ = 8192` -/
def INB : ℕ := 64
def QNB : ℕ := 8192

/-- one NB row (one `(g, d)` of the seven): the address trapezoid `(w, h) = g·(.076, .023999)`, the tent radius
`a = 1/2 − 1/M`, and the data of OUR generator -/
structure RowNB where
  g : ℕ
  d : ℕ
  w : ℚ
  h : ℚ
  S : ℚ
  b₀ : ℚ
  mu : ℚ
  /-- per box direction: `B_P`, `C_P`, `Ulo_P`, cap on `r` (0 = excluded) -/
  dirs : List ((ℕ × ℤ) × ℚ × ℚ × ℚ × ℕ)
  θ : ℚ
  H : List (ℕ × ℚ)
  /-- upper bounds: `loss`, `axis`, `tail` (in this order) -/
  ub : List ℚ

/-- the tent radius `a = 1/2 − 1/M` -/
noncomputable def aNB : ℝ := 1 / 2 - 1 / 16000000
/-- `Z₀ = ⌊M/d⌋` -/
def RowNB.Z₀ (r : RowNB) : ℕ := 16000000 / r.d
/-- the weights of the row: address `x_j = |Û(j)|`, cell `y_i = Y_i` -/
noncomputable def RowNB.xw (r : RowNB) : ℤ → ℝ := fun j => |coef r.w r.h j|
noncomputable def RowNB.yw (_r : RowNB) : ℤ → ℝ := fun i => Ycoef aNB i
def RowNB.Bd (r : RowNB) (D : ℕ × ℤ) : ℚ := ((r.dirs.find? (fun e => e.1 = D)).map (fun e => e.2.1)).getD 0
def RowNB.Cd (r : RowNB) (D : ℕ × ℤ) : ℚ := ((r.dirs.find? (fun e => e.1 = D)).map (fun e => e.2.2.1)).getD 0
def RowNB.Ulo (r : RowNB) (D : ℕ × ℤ) : ℚ := ((r.dirs.find? (fun e => e.1 = D)).map (fun e => e.2.2.2.1)).getD 0
def RowNB.cap (r : RowNB) (D : ℕ × ℤ) : ℕ := ((r.dirs.find? (fun e => e.1 = D)).map (fun e => e.2.2.2.2)).getD 0
def RowNB.Hq (r : RowNB) (q : ℕ) : ℚ := ((r.H.find? (fun e => e.1 = q)).map (fun e => e.2)).getD 0

/-- N1/N2: side conditions and constants (`T₀ = M/20 − 3`, `S ≥ √Z₀/T₀`, `b₀ ≥ 1/(4√T₀)`) -/
def RowNB.side (r : RowNB) : Prop :=
  0 < r.h ∧ r.h ≤ r.w ∧ r.w + r.h < r.g * (1 / 10 - 5 / 16000000) ∧ r.w + r.h < 1 ∧ 0 < r.mu ∧ r.b₀ < r.S ∧
    2 * INB ^ 2 < r.Z₀ ∧
    Real.sqrt (r.Z₀ : ℝ) / (16000000 / 20 - 3) ≤ r.S ∧ 1 / (4 * Real.sqrt (16000000 / 20 - 3)) ≤ r.b₀

/-- N3: chords per box direction -/
def RowNB.chords (r : RowNB) : Prop :=
  let s : ℝ := r.S - r.b₀
  ∀ D ∈ boxDirs INB,
    fPG r.xw r.yw r.Z₀ s (min (INB / D.1) (INB / D.2.natAbs)) D.1 D.2.natAbs 0 ≤ r.Bd D ∧
    fPG r.xw r.yw r.Z₀ s (min (INB / D.1) (INB / D.2.natAbs)) D.1 D.2.natAbs
        ((1 / 2) * Real.logb 2 ((r.Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤ r.Bd D + r.Cd D * r.Ulo D ∧
    0 < (r.Ulo D : ℝ) ∧ (r.Ulo D : ℝ) ≤ (1 / 2) * Real.logb 2 ((r.Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)) ∧
    0 ≤ r.Cd D ∧ r.Cd D ≤ r.θ

/-- N4: class sums per prime power `q ≤ 8192`, `5 ∤ q` -/
def RowNB.classes (r : RowNB) : Prop :=
  ∀ q ∈ Icc 2 QNB, IsPrimePow q → ¬ 5 ∣ q → ∀ v ∈ Finset.range q, Nat.Coprime v q →
    ∑ D ∈ (boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), r.Cd D ≤ r.Hq q

/-- N5: the budget (NB (1) minus `joint` and `tail` is at least `μ`), with the true `loss`, `axis`, `tail` bounded
by the row's `ub` (the analytic lemmas of the layer prove the true values are at most these) -/
noncomputable def RowNB.base (r : RowNB) : ℝ :=
  r.S * ((r.w + ∑' j : ℤ, if j = 0 then 0 else r.xw j) * (∑' i : ℤ, r.yw i) - r.w * r.yw 0)

def RowNB.budget (r : RowNB) : Prop :=
  ∃ lossUb axisUb tailUb : ℚ, r.ub = [lossUb, axisUb, tailUb] ∧
    (r.w : ℝ) * ((2 * aNB / 3 - aNB ^ 2 / r.g) * (16000000 / (600 * (16000000 / 20 - 3))) ^ 2 +
      2 * (r.g : ℝ) ^ 3 / (3 * π ^ 4 * aNB ^ 2 * 64 ^ 3)) ≤ lossUb ∧
    (∀ {Z : ℕ} {R : ℤ}, r.Z₀ ≤ Z → IsCoprime R (Z : ℤ) → outExG r.xw r.yw r.Z₀ INB Z R ≤ tailUb) ∧
    (∀ {Z : ℕ} {R : ℤ}, r.Z₀ ≤ Z → IsCoprime R (Z : ℤ) → axisExG r.xw r.yw (r.S - r.b₀) Z R ≤ axisUb) ∧
    r.base + lossUb + axisUb + tailUb +
      (∑ D ∈ boxDirs INB, (r.Bd D : ℝ) + r.θ * Real.logb 2 r.Z₀ +
        ∑ q ∈ (Icc 2 QNB).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q), max 0 ((r.Hq q : ℝ) - r.θ) * Real.logb 2 q.minFac)
      + r.mu ≤ (r.w : ℝ) * aNB ^ 2 / r.g

/-- N6 (NB §5 `cap.py`): directions with `L > 64` or `|n| > 64` are excluded (right side of NB (4) at most
`6wY/L²`, resp. `2Y·(7/5)/(π²hN²)`), and in the box `r ≤ cap` (sum through `k = 64` plus the tail
`4Y/(3πL²N·64·8)`; `cap = 0` excludes the direction) -/
def RowNB.lines (r : RowNB) : Prop :=
  let Y : ℝ := 1 / (2 * π ^ 2 * aNB ^ 2)
  6 * (r.w : ℝ) * Y / 65 ^ 2 < r.mu ∧ 2 * Y * (7 / 5) / (π ^ 2 * (r.h : ℝ) * 65 ^ 2) < r.mu ∧
  ∀ D ∈ boxDirs INB,
    (2 / Real.sqrt ((r.cap D : ℝ) + 1)) *
      (∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * r.xw ((k : ℤ) * D.2) * r.yw ((k : ℤ) * D.1) +
        4 * Y / (3 * π * (D.1 : ℝ) ^ 2 * |(D.2 : ℝ)| * 64 * 8)) < r.mu

/-- the NB ledger: one row for each of the seven `(g, d)` of A9 `gd_rows`, each numerically OK -/
structure LedgerNB (rows : List RowNB) : Prop where
  ok : ∀ r ∈ rows, r.side ∧ r.chords ∧ r.classes ∧ r.budget ∧ r.lines
  complete : ∀ g d, (g, d) ∈ ([(3, 3), (4, 4), (4, 8), (7, 7), (8, 8), (9, 9), (9, 27)] : List (ℕ × ℕ)) →
    ∃ r ∈ rows, r.g = g ∧ r.d = d ∧ r.w = g * (76 / 1000) ∧ r.h = g * (23999 / 1000000)

end F12S.R8
