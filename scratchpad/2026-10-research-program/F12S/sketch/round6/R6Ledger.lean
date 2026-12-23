import R6Layer

/-!
# Round 6 design sketch, part 3: the numeric interface, the fixed line (PG §4), the diagonal (PG §5), assembly

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND6.md` Part 2 groups H, I, J and Part 3). The row data
(`Row`, `Line4`, `Leaf`) are filled by OUR generator (`F12S/r6-gen/`, Part 3), never by a contributed script.
`M = 16·10⁶`. A row's numeric content is a list of closed inequalities between real expressions in `π`, `sin`,
`√`, `x^{1/4}`, `x^{1/6}`, `log₂` at rational arguments and rationals.
-/

namespace F12S.R6

open Real Finset F12S

/-! ## Group T6: tails of the trapezoid sums (XII15 §5; NB §5, PG §6) -/

/-- T6: `Σ_{|n| > N} |Û(n)| ≤ 2/(π²hN)` and `Σ_{|n| > N} √|n|·|Û(n)| ≤ 4/(π²h√N)` -/
theorem coef_tails {w h : ℝ} (hh : 0 < h) (N : ℕ) (hN : 1 ≤ N) :
    (∑' n : ℤ, if (N : ℤ) < |n| then |coef w h n| else 0) ≤ 2 / (π ^ 2 * h * N) ∧
    (∑' n : ℤ, if (N : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0) ≤
      4 / (π ^ 2 * h * Real.sqrt N) := by
  sorry

/-! ## The numeric interface: one row of the 199 (PG §§2–3) -/

/-- the box half-width `I = 32` and the prime-power range `2I² = 2048` of PG §2 -/
def I₀ : ℕ := 32
def Qmax : ℕ := 2048

/-- one row: the input quadruple, the parameters, and the certificate data produced by our generator -/
structure Row where
  g : ℕ
  d : ℕ
  Q : ℕ
  t : ℕ
  P : Par
  /-- rational upper bounds `S ≥ √(M/e₋)/(fM − 1)`, `b₀ ≥ 1/(4√(fM − 1))` -/
  S : ℚ
  b₀ : ℚ
  /-- the lower bound on μ claimed for the row -/
  mu : ℚ
  /-- the per-direction chord data `B_P`, `C_P`, a lower bound `Ulo_P` on `U_P`, the cap on `r` -/
  dirs : List ((ℕ × ℤ) × ℚ × ℚ × ℚ × ℕ)
  θ : ℚ
  /-- the prime-power bounds `H_q` (q ≤ 2048, 5 ∤ q) -/
  H : List (ℕ × ℚ)
  /-- rational upper bounds for the finite parts and tails (see `Budget`) -/
  ub : List ℚ

/-- `Z₀ = ⌊M/e₊⌋` (the text uses `M/e₊`; the floor loses less than `1/Z₀` relatively) -/
def Row.Z₀ (r : Row) : ℕ := 16000000 / eHi r.g r.d r.Q r.t

/-- N1 (rational): the side conditions and the identity of the row's constants -/
def Row.side (r : Row) : Prop :=
  SideOK r.g r.Q r.t r.P ∧ 0 < r.mu ∧ r.b₀ < r.S ∧ 2 * I₀ ^ 2 < r.Z₀

/-- N2 (real): `S` and `b₀` dominate their definitions at `M` -/
def Row.consts (r : Row) : Prop :=
  Real.sqrt (16000000 / (eLo r.d r.Q r.t : ℝ)) / ((r.P.f : ℝ) * 16000000 - 1) ≤ r.S ∧
    1 / (4 * Real.sqrt ((r.P.f : ℝ) * 16000000 - 1)) ≤ r.b₀

/-- the direction data as functions (0 outside the list) -/
def Row.Bd (r : Row) (D : ℕ × ℤ) : ℚ := ((r.dirs.find? (fun e => e.1 = D)).map (fun e => e.2.1)).getD 0
def Row.Cd (r : Row) (D : ℕ × ℤ) : ℚ := ((r.dirs.find? (fun e => e.1 = D)).map (fun e => e.2.2.1)).getD 0
def Row.Ulo (r : Row) (D : ℕ × ℤ) : ℚ := ((r.dirs.find? (fun e => e.1 = D)).map (fun e => e.2.2.2.1)).getD 0
def Row.cap (r : Row) (D : ℕ × ℤ) : ℕ := ((r.dirs.find? (fun e => e.1 = D)).map (fun e => e.2.2.2.2)).getD 0
def Row.Hq (r : Row) (q : ℕ) : ℚ := ((r.H.find? (fun e => e.1 = q)).map (fun e => e.2)).getD 0

/-- N3 (real, per direction of the box): the chord data (E1, E4) -/
def Row.chords (r : Row) : Prop :=
  let s : ℝ := r.S - r.b₀
  ∀ D ∈ boxDirs I₀,
    fP r.P r.Z₀ s (min (I₀ / D.1) (I₀ / D.2.natAbs)) D.1 D.2.natAbs 0 ≤ r.Bd D ∧
    fP r.P r.Z₀ s (min (I₀ / D.1) (I₀ / D.2.natAbs)) D.1 D.2.natAbs
        ((1 / 2) * Real.logb 2 ((r.Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤ r.Bd D + r.Cd D * r.Ulo D ∧
    0 < (r.Ulo D : ℝ) ∧ (r.Ulo D : ℝ) ≤ (1 / 2) * Real.logb 2 ((r.Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)) ∧
    0 ≤ r.Cd D ∧ r.Cd D ≤ r.θ

/-- N4 (rational, finite; `decide`): the prime-power class sums (E3) -/
def Row.classes (r : Row) : Prop :=
  ∀ q ∈ Icc 2 Qmax, IsPrimePow q → ¬ 5 ∣ q → ∀ v ∈ Finset.range q, Nat.Coprime v q →
    ∑ D ∈ (boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), r.Cd D ≤ r.Hq q

/-- N5 (real): the budget `base + axis + joint + tail + μ ≤ w·p` with every infinite sum replaced by its first
4096 terms plus the T6 tail (the evaluator's main inequality; the analytic layer proves that the true costs
are at most these finite expressions) -/
noncomputable def Row.costs (r : Row) : ℝ :=
  let P := r.P
  let s : ℝ := r.S - r.b₀
  let Z₀ : ℝ := r.Z₀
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

/-- the tail of F2 must be bounded by the row's first `ub` entry (block maxima through 4096, envelope beyond) -/
def Row.budget (r : Row) : Prop :=
  ∃ tailUb : ℚ, r.ub.head? = some tailUb ∧
    (∀ {Z : ℕ} {R : ℤ}, r.Z₀ ≤ Z → IsCoprime R (Z : ℤ) → outEx r.P r.Z₀ I₀ Z R ≤ tailUb) ∧
    r.costs + tailUb + r.mu ≤ (r.P.w : ℝ) * r.P.p

/-- N6 (real): far directions are excluded (G2), and in the box the cap holds (G3 and PG (4):
`μ·√(cap + 1) > 2·(series to 64 + tail)` forces `r ≤ cap`) -/
def Row.lines (r : Row) : Prop :=
  10 / (3 * π ^ 3 * min (r.P.h : ℝ) r.P.c * ((I₀ : ℝ) + 1) ^ 2) < r.mu ∧
  ∀ D ∈ boxDirs I₀,
    2 * (∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * |coef r.P.w r.P.h ((k : ℤ) * D.2)| *
            |coef r.P.p r.P.c ((k : ℤ) * D.1)| +
          4 / (5 * π ^ 4 * (r.P.h : ℝ) * r.P.c * ((D.1 : ℝ) * |(D.2 : ℝ)|) ^ 2 * 64 ^ 2 * 8)) <
      (r.mu : ℝ) * Real.sqrt ((r.cap D : ℝ) + 1)

/-- N7 (integer; `decide`): elimination by (5): every box direction either has a nonzero polynomial that is
too small for its cap, or is listed as a survivor (exact equality `L³t² = g·N³·Q²`, `n = −N`) -/
def Row.elim (r : Row) (surv : List (ℕ × ℤ)) : Prop :=
  ∀ D ∈ boxDirs I₀,
    D ∈ surv ∨
    ((D.1 : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * D.2 ^ 3 * (r.Q : ℤ) ^ 2 ≠ 0 ∧
      eHi r.g r.d r.Q r.t * r.cap D * ((D.1 : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * D.2 ^ 3 * (r.Q : ℤ) ^ 2).natAbs
        < 16000000)

/-- everything numeric for one row -/
def Row.OK (r : Row) (surv : List (ℕ × ℤ)) : Prop :=
  r.side ∧ r.consts ∧ r.chords ∧ r.classes ∧ r.budget ∧ r.lines ∧ r.elim surv

/-- J1 (soundness of one row, from groups A–G): if the row's numbers hold, a long digit with this input has its
exceptional line among the survivors, with `r ≤ cap` -/
theorem row_sound (r : Row) (surv : List (ℕ × ℤ)) (hOK : r.OK surv) {m x : ℕ} {A u : ℤ}
    (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hL : Long (m + 1) x)
    (hg : gN m x = r.g) (hd : dN m x = r.d) (hg1 : 1 < r.g) (hQ : 1 ≤ r.Q)
    (hrel : (r.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (r.Q : ℤ) A = 1)
    (ht : u.natAbs = r.t) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      ∃ D ∈ surv, rN (ZN m r.Q x) R D.1 D.2 ≤ r.cap D := by
  sorry

/-! ## Group H: the line fixed (PG §4) -/

/-- one retest of PG §4: the surviving direction `(1, −N)` of an input, a value of `r`, new parameters -/
structure Line4 where
  g : ℕ
  d : ℕ
  Q : ℕ
  t : ℕ
  N : ℕ
  r : ℕ
  P : Par
  S : ℚ
  b₀ : ℚ

/-- H1 (PG §4, the two lower bounds for the line including the origin, and the off-line charge by
`Z ∣ r·r(i,j)·(Lj − ni)`): with the line `(1, −N)` fixed at denominator `r`, a long digit forces
`lineLower ≤ base + offExtra` -/
theorem fixed_line {m x : ℕ} {A u : ℤ} (l : Line4) (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hL : Long (m + 1) x) (hg : gN m x = l.g) (hd : dN m x = l.d) (hQ : 1 ≤ l.Q)
    (hrel : (l.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (l.Q : ℤ) A = 1)
    (ht : u.natAbs = l.t) (hS : SideOK l.g l.Q l.t l.P)
    (hconsts : Real.sqrt (16000000 / (eLo l.d l.Q l.t : ℝ)) / ((l.P.f : ℝ) * 16000000 - 1) ≤ l.S ∧
      1 / (4 * Real.sqrt ((l.P.f : ℝ) * 16000000 - 1)) ≤ l.b₀)
    (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) (hr : rN (ZN m l.Q x) R 1 (-(l.N : ℤ)) = l.r) :
    let P := l.P
    let s : ℝ := l.S - l.b₀
    let e : ℝ := eHi l.g l.d l.Q l.t
    max ((P.w : ℝ) * P.p - 2 * ∑' k : ℕ, |coef P.w P.h (((k : ℤ) + 1) * l.N)| * |coef P.p P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)))
        ((P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N) ≤
      l.S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
              (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) +
      ∑' ij : ℤ × ℤ, wt P ij * (max 0 (Real.sqrt (e * l.r * |(ij.2 : ℝ)| / 16000000) - s / 2) +
                                max 0 (Real.sqrt (e * l.r * l.N * |(ij.1 : ℝ)| / 16000000) - s / 2)) := by
  sorry

/-- H2 (numeric, per retest): the inequality of H1 fails in finite form (sums through 64 resp. 4096 plus the
tails of PG §§4, 6), so this `r` is impossible -/
def Line4.OK (l : Line4) : Prop :=
  let P := l.P
  let s : ℝ := l.S - l.b₀
  let e : ℝ := eHi l.g l.d l.Q l.t
  let N : ℕ := 4096
  let Ux : ℝ := 2 * ∑ j ∈ Icc (1 : ℕ) N, |coef P.w P.h j| + 2 / (π ^ 2 * P.h * N)
  let Vy : ℝ := 2 * ∑ i ∈ Icc (1 : ℕ) N, |coef P.p P.c i| + 2 / (π ^ 2 * P.c * N)
  let exJ : ℝ := 2 * ∑ j ∈ Icc (1 : ℕ) N, |coef P.w P.h j| * max 0 (Real.sqrt (e * l.r * j / 16000000) - s / 2) +
      4 * Real.sqrt (e * l.r / 16000000) / (64 * π ^ 2 * P.h)
  let exI : ℝ := 2 * ∑ i ∈ Icc (1 : ℕ) N, |coef P.p P.c i| * max 0 (Real.sqrt (e * l.r * l.N * i / 16000000) - s / 2) +
      4 * Real.sqrt (e * l.r * l.N / 16000000) / (64 * π ^ 2 * P.c)
  let lower1 : ℝ := (P.w : ℝ) * P.p - 2 * (∑ k ∈ Icc (1 : ℕ) 64, |coef P.w P.h ((k : ℤ) * l.N)| * |coef P.p P.c k| *
      Real.sqrt (Nat.gcd k l.r / (l.r : ℝ)) + 2 / (3 * π ^ 4 * (P.h : ℝ) * P.c * (l.N : ℝ) ^ 2 * 64 ^ 3))
  let lower2 : ℝ := (P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N
  SideOK l.g l.Q l.t l.P ∧
  Real.sqrt (16000000 / (eLo l.d l.Q l.t : ℝ)) / ((P.f : ℝ) * 16000000 - 1) ≤ l.S ∧
  1 / (4 * Real.sqrt ((P.f : ℝ) * 16000000 - 1)) ≤ l.b₀ ∧ l.b₀ < l.S ∧
  l.S * ((P.w + Ux) * (P.p + Vy) - P.w * P.p) + (P.p + Vy) * exJ + (P.w + Ux) * exI < max lower1 lower2

/-! ## Group I: the remaining diagonals (PG §5) -/

/-- I1 (PG §5, first paragraph): after §4 only `g = 4`, `L = 1`, `n = −1`, `r ≤ 2`, `Q ∈ {3, 4}` remain, and then
with `z = u/Q = ±2`, `h = m/gcd(m, x − z)` is 3 or 9 (Q = 3) or 4 (Q = 4) -/
theorem diag_h {m x Q : ℕ} {A u R : ℤ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 4) (hQ : Q = 3 ∨ Q = 4)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = 4 * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u = 2 * Q ∨ u = -(2 * Q)) (hR : R * (x : ℤ) ^ 2 ≡ 4 [ZMOD (m : ℤ)])
    (hr : rN (ZN m Q x) R 1 (-1) ≤ 2) :
    let z : ℤ := u / Q
    let hh : ℕ := m / Int.gcd (m : ℤ) ((x : ℤ) - z)
    (Q = 3 → (hh = 3 ∨ hh = 9)) ∧ (Q = 4 → hh = 4) := by
  sorry

/-- one leaf of the §5 certificate (our generator's format): case data and one index `j` that works on the whole
interval `λ ∈ [lo, hi]/(M·S)`, `S = 2²⁴` -/
structure Leaf where
  h : ℕ
  Nres : ℕ
  a : ℕ
  z : ℤ
  ε : ℤ
  B : ℕ
  lo : ℕ
  hi : ℕ
  j : ℕ

/-- the three certificate inequalities of PG §5 in cleared integer form (`decide`) -/
def Leaf.check (L : Leaf) : Bool := sorry

/-- I2 (PG §5 "Limiting data" + "Finite certificate"): a checked leaf excludes the end `ε` of every digit of its
case whose `λ = 1/m` lies in its interval -/
theorem leaf_sound (L : Leaf) (hc : L.check = true) {m x : ℕ} (hm : 16000000 ≤ m) (hm9 : m ≤ 10 ^ 9)
    (hcase : m % (4 * L.h ^ 3 * L.h) = L.h * L.Nres ∧ (x : ℤ) = L.z + L.a * (m / L.h))
    (hlam : (L.lo : ℝ) / (16000000 * 2 ^ 24) ≤ 1 / (m : ℝ) ∧ 1 / (m : ℝ) ≤ (L.hi : ℝ) / (16000000 * 2 ^ 24)) :
    (L.ε = 1 → ¬ KGe (m + 1) x (bar m)) ∧ (L.ε = -1 → ¬ JGe (m + 1) x (bar m)) := by
  sorry

/-- I3: the leaves cover every case and the whole interval `[⌊MS/10⁹⌋, S]` (`decide` over the generated list) -/
def Cover (leaves : List Leaf) : Prop := sorry

/-! ## Group J: assembly -/

/-- J2: the table is covered: every quadruple of `InTable` outside the eleven, the three residuals and the
divisibility exclusion has a row (`decide` over the generated list) -/
def Complete (rows : List (Row × List (ℕ × ℤ))) : Prop :=
  ∀ g d Q t, InTable g d Q t → (g, Q, t) ∉ ElevenU ++ ResidU → (Nat.gcd g (Q * (rowTbl g d).elim 1 Prod.fst) ∣ t) →
    ∃ e ∈ rows, e.1.g = g ∧ e.1.d = d ∧ e.1.Q = Q ∧ e.1.t = t

/-- the ledger: what the evaluator and the generator must deliver -/
structure Ledger69 (rows : List (Row × List (ℕ × ℤ))) (lines : List Line4) (leaves : List Leaf) : Prop where
  rows_ok : ∀ e ∈ rows, e.1.OK e.2
  complete : Complete rows
  lines_ok : ∀ l ∈ lines, l.OK
  cover : Cover leaves

/-- J3: the field from the ledger -/
theorem c12_69_of_ledger {rows : List (Row × List (ℕ × ℤ))} {lines : List Line4} {leaves : List Leaf}
    (h : Ledger69 rows lines leaves) : Field69 := by
  sorry

end F12S.R6
