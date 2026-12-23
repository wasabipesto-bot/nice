import R8Defs
import R8SDefs
import Row62

/-!
# Round 9 design sketch, part 1: shared definitions (`R9Defs`) for the field `c12_62` (two-lifts, C12.62)

SKETCH FILE (`F12S/DESIGN-ROUND9.md` Part 2). EVERY non-theorem declaration of the round-9 sketch, and nothing
else: no theorem, no `sorry`. Builder A copies it verbatim to `src/R9Defs.lean` as the first action of leg 0; no
leg file defines a declaration of this file again; helper names in leg files carry the leg's prefix (Part 4).

Imports: track N's `R8Defs` (`Hs`, `Ycoef`, `EvenW`, `fejK`, …), track S's `R8SDefs` (`xc`, `uU`, `u1U`: finite
upper values of trapezoid sums, generic in the trapezoid), layer I's `Row62` (namespace `LayerI.C62`: the §3 phase
case `Case62`, its checker `check62` and its PROVED soundness `case62_of_check`; built in `~/research/f12s-layeri/`).
Names of the three are always written qualified here (no `open` of two of them at once).

Contents: the field `Field62` (verbatim); `aTL` (= `LayerI.C62.aR`, the tent radius `1/2 − 1/10⁹`); `fejQ` (the
absolute Fejér mean of a quadratic phase); `SmallOn` (TL §2's line); `Small4` (the digits of TL §4); the §2
round data `Dir62`, `Round62`, `Round62.OK`, `capOf`; the §4 progression rows `Prog62`, `Prog62.OK`; the ledger
`Ledger62` with its link fields.
-/

namespace F12S.R9

open Real Finset F12S

/-! ## The field, verbatim -/

/-- the type of the field `c12_62` of `Remaining11` (C12.62) -/
def Field62 : Prop :=
  ∀ m x, 10 ^ 9 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ¬ Long (m + 1) x

/-! ## Constants and phases -/

/-- the tent radius of two-lifts, `a = 1/2 − 1/M`, `M = 10⁹` (equal to `LayerI.C62.aR` by `norm_num`) -/
noncomputable def aTL : ℝ := 1 / 2 - 1 / 1000000000

/-- `|(1/T²) Σ_{|v| < T} (T − |v|) e(γ·v(v−1)/2 + δ·v)|`: the Fejér mean, centred at the window's centre, of the
quadratic phase with binomial coefficient `γ` and linear coefficient `δ` -/
noncomputable def fejQ (T : ℕ) (γ δ : ℝ) : ℝ :=
  ‖(1 / ((T : ℂ) ^ 2)) * ∑ v ∈ Finset.Ioo (-(T : ℤ)) T,
      (((T : ℤ) - |v| : ℤ) : ℂ) * Complex.exp (2 * π * Complex.I * (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + δ * v))‖

/-- the Fejér half-width of the full cube window -/
def Tw (m : ℕ) : ℕ := ((m + 9) / 10 - 5) / 2

/-- TL §2: the primitive line `(L, n)` contains every nonzero vector `(i, j)` whose denominator
`r(i, j) = m/gcd(m, i + jR)` satisfies `r(i,j)²·(i² + j²) < m` -/
def SmallOn (m : ℕ) (R : ℤ) (L : ℕ) (n : ℤ) : Prop :=
  ∀ i j : ℤ, (i, j) ≠ 0 → ((F12S.R6.rN m R i j : ℝ) ^ 2 * ((i : ℝ) ^ 2 + (j : ℝ) ^ 2) < m) →
    ∃ k : ℤ, i = k * L ∧ j = k * n

/-- TL §4's digits: `x ≡ ±1` with `H ≤ 24`, or `x ≡ ±2` with `H ≤ 8` (`H = m/gcd(m, x − Z)`) -/
def Small4 (m x : ℕ) : Prop :=
  (∃ Z ∈ ([1, -1] : List ℤ), HZ m x Z ≤ 24) ∨ (∃ Z ∈ ([2, -2] : List ℤ), HZ m x Z ≤ 8)

/-! ## TL §2: the direction rounds (trapezoid `(w, h) = (.07, .029999)`) -/

noncomputable def w2 : ℝ := 7 / 100
noncomputable def h2 : ℝ := 29999 / 1000000
/-- the cell bound `Y = 1/(2π²a²)` and the origin's `Y₀ = 2a/3` at `a = aTL` -/
noncomputable def YTL : ℝ := 1 / (2 * π ^ 2 * aTL ^ 2)
noncomputable def Y0TL : ℝ := 2 * aTL / 3
/-- `b₀`, `b₁` of TL (5): the central block `1 ≤ |j| ≤ 16` plus both signs of the blocks `17+32i … 48+32i`,
finite part through `t₀ = 4080` and the envelope tails beyond (TL §5) -/
noncomputable def b05U : ℝ :=
  (range 16).sup' (Finset.nonempty_range_iff.mpr (by norm_num)) (fun j => F12S.R8.S.xc w2 h2 (j + 1)) +
  2 * (∑ b ∈ range 127, (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
          (fun l => F12S.R8.S.xc w2 h2 (17 + 32 * b + l)) +
       (1 / (π ^ 2 * h2)) * (1 / 4080 ^ 2 + 1 / (32 * 4080)))
noncomputable def b15U : ℝ :=
  (range 16).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun j => √((j + 1 : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (j + 1)) +
  2 * (∑ b ∈ range 127, (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
          (fun l => √((17 + 32 * b + l : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (17 + 32 * b + l)) +
       (1 / (π ^ 2 * h2)) * (1 / (4080 : ℝ) ^ (3 / 2 : ℝ) + 2 / (32 * √(4080 : ℝ))))

/-- TL §2's cost terms for admissible values `u` (= Σ x), `D₁` (= Σ √|n| x), `K` (= Σ √|l| Y_l), `b₀`, `b₁`, at
`M = 10⁹`, `T₀ = M/20 − 3`: `C` (axes and all `√r/T`), `W5` (TL (5)), `W6 D` (TL (6) with `D² ≥ r·max(L, N)`) -/
noncomputable def C2 (u D1 K : ℝ) : ℝ :=
  (K * w2 + Y0TL * D1) / √(1000000000 : ℝ) + √(1000000000 : ℝ) * (w2 + u) / (1000000000 / 20 - 3)
noncomputable def W5 (u K b0 b1 : ℝ) : ℝ :=
  2 * (1000000000 : ℝ) ^ (-(1 / 4 : ℝ)) * (b0 * K + b1 * (1 - Y0TL)) +
    ((32 : ℝ) ^ 3 / (4 * (1000000000 : ℝ) ^ 2)) ^ (1 / 6 : ℝ) * u * (1 - Y0TL)
noncomputable def W6 (D2 : ℕ) (u D1 K : ℝ) : ℝ := √(D2 : ℝ) * (K * u + D1 * (1 - Y0TL)) / √(1000000000 : ℝ)

/-- one direction of a round: `(L, N)`, its cap (`0` = excluded), and `rmax`: every `r` in `(cap, rmax]` is
excluded with the exact `√gcd(k, r)`, every `r > rmax` with `gcd(k, r) ≤ k` (TL §2: "decrease the integer cap
until the first possible r") -/
structure Dir62 where
  L : ℕ
  N : ℕ
  cap : ℕ
  rmax : ℕ

/-- one round of TL §2: the `D²` it may use (`0` = only (5)), its lower bound `μ`, its directions (`L, N ≤ 32`) -/
structure Round62 where
  D2 : ℕ
  mu : ℚ
  dirs : List Dir62

/-- the right side of TL (7) summed through `k = 128` with `Y/(kL)²`, plus the tail inside the factor `1/√r`;
`gk` is the multiplier at `k` (`√gcd(k, r)` for a specific `r`, `√k` for all larger ones) -/
noncomputable def line7 (L N : ℕ) (gk : ℕ → ℝ) : ℝ :=
  ∑ k ∈ Icc (1 : ℕ) 128, gk k * |F12S.R6.coef w2 h2 ((k * N : ℕ) : ℤ)| * (YTL / ((k : ℝ) * L) ^ 2) +
    4 * YTL / (3 * π * (L : ℝ) ^ 2 * N * 128 * 11)

/-- the numeric content of a round: `μ` below the origin minus the costs for all admissible series values (with
`W6` only if `D2 > 0`), the far directions excluded, and each listed direction's exclusions; a coprime
`(L, N)` with `L, N ≤ 32` that is NOT listed is excluded outright (cap 0 at every `r ≥ 1`) -/
def Round62.OK (rd : Round62) : Prop :=
  (∀ u D1 K b0 b1 : ℝ, 0 ≤ u → 0 ≤ D1 → 0 ≤ K → 0 ≤ b0 → 0 ≤ b1 →
      u ≤ F12S.R8.S.uU w2 h2 → D1 ≤ F12S.R8.S.u1U w2 h2 → K ≤ LayerI.C62.KU → b0 ≤ b05U → b1 ≤ b15U →
      (rd.mu : ℝ) ≤ w2 * (2 * aTL ^ 2 - Y0TL) - C2 u D1 K -
        (if rd.D2 = 0 then W5 u K b0 b1 else min (W5 u K b0 b1) (W6 rd.D2 u D1 K))) ∧
  0 < rd.mu ∧
  2 * w2 * YTL * 3 / 33 ^ 2 < rd.mu ∧ 2 * YTL * (7 / 5) / (π ^ 2 * h2 * 33 ^ 2) < rd.mu ∧
  ∀ L N : ℕ, 1 ≤ L → L ≤ 32 → 1 ≤ N → N ≤ 32 → Nat.Coprime L N →
    let e := (rd.dirs.find? (fun e => e.L = L ∧ e.N = N)).getD ⟨L, N, 0, 0⟩
    (∀ r : ℕ, e.cap < r → r ≤ e.rmax →
        (2 / √(r : ℝ)) * line7 L N (fun k => √(Nat.gcd k r : ℝ)) < rd.mu) ∧
    (2 / √((max e.cap e.rmax : ℕ) + 1 : ℝ)) * line7 L N (fun k => √(k : ℝ)) < rd.mu

/-- the cap of a direction in a round (0 if absent) -/
def capOf (rd : Round62) (L N : ℕ) : ℕ := ((rd.dirs.find? (fun e => e.L = L ∧ e.N = N)).map Dir62.cap).getD 0

/-- the `D²` a round hands to the next: the largest `cap·max(L, N)` -/
def nextD2 (rd : Round62) : ℕ := (rd.dirs.map (fun e => e.cap * max e.L e.N)).foldr max 0

/-! ## TL §4: the progression tests at `Z = ±2`, `H ≤ 8` -/

/-- one test of TL §4: step `Q`, address `(w, h)`, cell `(p, c₀)`, `ρ` (so `f = ρ/Q`, `ν = 8ρ`) -/
structure Prog62 where
  Q : ℕ
  w : ℚ
  h : ℚ
  p : ℚ
  c0 : ℚ
  ρ : ℚ

/-- its numeric content (TL §4's two checks): the plateau, and the off-line cost below `w − p/4` for all
admissible series values (`B₀ = √8` at `Q = 1`, `8` otherwise; `M = 10⁹`) -/
def Prog62.OK (t : Prog62) : Prop :=
  let M : ℝ := 1000000000
  let f : ℝ := t.ρ / t.Q
  let α : ℝ := 1 / 10 - 2 * t.ρ - 9 / M
  let tt : ℝ := 8 * t.Q
  let B0 : ℝ := if t.Q = 1 then √8 else 8
  1 ≤ t.Q ∧ t.Q ≤ 8 ∧ 0 < t.h ∧ t.h ≤ t.w ∧ 0 < t.c0 ∧ t.c0 ≤ t.p ∧ t.w + t.h < 1 / 10 - 5 / M ∧
  t.p + t.c0 < 1 ∧ 0 < t.ρ ∧ 2 < f * M ∧
  (t.p : ℝ) - t.c0 > max 0 (1 - α * tt) / (2 * t.Q) + tt / (2 * M) + 8 * t.ρ + 2 / M ∧
  ∀ u D1 v K : ℝ, 0 ≤ u → 0 ≤ D1 → 0 ≤ v → 0 ≤ K →
    u ≤ F12S.R8.S.uU t.w t.h → D1 ≤ F12S.R8.S.u1U t.w t.h → v ≤ F12S.R8.S.uU t.p t.c0 →
    K ≤ F12S.R8.S.u1U t.p t.c0 →
    B0 * (D1 * (1 - t.p + v) + 2 * (t.w + u) * K) / √M +
      √(M / t.Q) * (t.w + u) * (1 - t.p + v) / (f * M - 1) < t.w - t.p / 4

/-! ## The ledger and its links -/

/-- the ledger of round 9:
* `rounds`: TL §2's four rounds; round 0 uses only (5) (`D2 = 0`), round `k + 1` uses the `D²` handed by round `k`;
* `cases`: the phase cases `(L, N, r, u₀)` of TL §3, each a `Case62` (layer I), and `cover`: every listed
  direction of the last round, every `r ≤ cap`, every reduced `u₀ < r` (with `u₀ = 0` at `r = 1`) is a case;
* `progs`: the eight progression tests of TL §4, `Q = 1 … 8` -/
structure Ledger62 (rounds : List Round62) (cases : List (ℕ × ℕ × ℕ × ℕ)) (progs : List Prog62) : Prop where
  rounds_ok : ∀ rd ∈ rounds, rd.OK
  first : ∃ rd ∈ rounds.head?, rd.D2 = 0
  link : ∀ k, (hk : k + 1 < rounds.length) →
    (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩)
  nonempty : rounds ≠ []
  cases_ok : ∀ c ∈ cases, LayerI.C62.Case62 c.1 c.2.1 c.2.2.1 c.2.2.2 ∧ 1 ≤ c.1 ∧ 1 ≤ c.2.1 ∧ 1 ≤ c.2.2.1
  cover : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, ∀ r, 1 ≤ r → r ≤ e.cap → ∀ u, u < r → Nat.Coprime u r →
    (e.L, e.N, r, u) ∈ cases
  final_dirs : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, 1 ≤ e.cap → (e.L = 1 ∧ e.N ≤ 9) ∨ (e.L = 2 ∧ e.N = 1)
  progs_ok : ∀ t ∈ progs, t.OK
  progs_all : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q

end F12S.R9
