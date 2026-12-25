import R14Defs

/-!
# Round 15 design sketch: shared definitions (`R15Defs`) for the half `Half41b` (base 3·2^i + 1, i ≥ 58)

FROZEN FILE (`F12S/DESIGN-ROUND15.md` Parts 2 and 3). EVERY non-theorem declaration of round 15 that needs
Mathlib, and nothing else (no theorem, no placeholder). No leg changes this file; helpers in leg files carry the
leg's prefix; no leg defines a declaration of this file. Every stub module of round 15 imports this file (audit
note N1 of round 14: one elaboration of `2 ^ i` for stubs and consumers).

The written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD) §§5–8, on `PUSH24/XII5/PROOF.md` Lemmas 1–9 and
`contrib/lumen/nine-dyadic/PROOF.md` (ND) §§4–5. Round 12's `Fq`, `Ucub`, `Seg`, `Cq`, `kcnt`, `H0c`, `Scn`,
`tri`, `triP` (`F12S.R12`, file `R12Defs`) and round 14's `Half41b`, `E41`, `E41'`, `T41`, `Row41`, `Zrow41`,
`Kg14`, `Ng14`, `Dint14` (`F12S.R14`, file `R14Defs`) are used as they are; none is redefined. This is part of a
Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.

Contents: `Tested41` (the standing hypotheses of TD §5 on one tested phase); the table of TD (7) (`rg41`, `w24`,
`S7q`, `Adm41`, `Tab41`, `CubeTab41`, `NonCube41`); the count of TD §6 (`E0c`, `wrow`, `lamc41`, `lstr41`,
`Rcn41`); the interval certificates of TD §7.1 (`Shape41`, `arcLen41`, `ArcOK41`).
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-! ## Tested phases (TD §1 and §5) -/

/-- the standing hypotheses of TD §5 on one tested phase (an end, or an interior segment of TD §1):
`m = 3·2^i`, `i ≥ 58`, the phase TD (1) with `X = dZ` in one of the three rows (`Z` odd; `3 ∤ Z` for `d = 1, 8`,
`3 | Z` for `d = 3`), `d | c₁` (the text's `c₁ = dW`), `η = ±1`, at least `E − 6` cube positions, and the three
kinds of distinctness (round 12's `Seg`). Round 12's `Tested` with `m = 3·2^i`, the rows of TD and `E41` -/
structure Tested41 (i m d : ℕ) (X Z : ℤ) (x : ℕ) (ε A c₁ η : ℤ) (c₀ : ℝ) (lo hi : ℤ) : Prop where
  i58 : 58 ≤ i
  hm : m = 3 * 2 ^ i
  row : ((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Z) ∨ (d = 3 ∧ (3 : ℤ) ∣ Z)
  oddZ : Odd Z
  hX : X = (d : ℤ) * Z
  x1 : 1 ≤ x
  xm : x < m
  eps : ε = 1 ∨ ε = -1
  eta : η = 1 ∨ η = -1
  lin : (d : ℤ) ∣ c₁
  len : lo + (E41 m : ℤ) - 7 ≤ hi
  seg : Seg m x (E41 m) ε A (Fq m X c₁ η c₀) lo hi

/-! ## The grid and the table of TD §5 -/

/-- TD §3, odd `r`: `r = (K/d)/gcd(j, K/d)`; `K/d = 3` for `d = 1, 8` and `1` for `d = 3` (round 14's `Ng14` is
`N = j/gcd(j, K/d)`, `Kg14` is `K`) -/
def rg41 (d j : ℕ) : ℕ := if d = 3 then 1 else 3 / Nat.gcd j 3

/-- upper bounds of `min(1, 2f(j/24) + 2/(3·2^58))`, `j = 1, …, 47`, rounded up at `10⁻⁶` after adding `10⁻⁹`
(N1a `w24_le`; `F12S/design15-work/tab15.py`); `1` outside -/
def w24 (j : ℕ) : ℚ :=
  ([
    999941 / 1000000, 999526 / 1000000, 998406 / 1000000, 996245 / 1000000, 992721 / 1000000, 987540 / 1000000, 980433 / 1000000, 971166 / 1000000,
    959540 / 1000000, 945399 / 1000000, 928627 / 1000000, 909155 / 1000000, 886961 / 1000000, 862066 / 1000000, 834540 / 1000000, 804499 / 1000000,
    772100 / 1000000, 737540 / 1000000, 701055 / 1000000, 662911 / 1000000, 623406 / 1000000, 582859 / 1000000, 541608 / 1000000, 500001 / 1000000,
    458393 / 1000000, 417142 / 1000000, 376595 / 1000000, 337090 / 1000000, 298946 / 1000000, 262461 / 1000000, 227901 / 1000000, 195502 / 1000000,
    165461 / 1000000, 137935 / 1000000, 113040 / 1000000, 90846 / 1000000, 71374 / 1000000, 54602 / 1000000, 40461 / 1000000, 28835 / 1000000,
    19568 / 1000000, 12461 / 1000000, 7280 / 1000000, 3756 / 1000000, 1595 / 1000000, 475 / 1000000, 60 / 1000000
  ] : List ℚ).getD (j - 1) 1

/-- the right side of TD (7) with the rational table: the sum over the grid indices `1 ≤ j < 2K` with `q | N` of
`w·C(r)·min(1, (7.59·q·r/(N·t))²)` -/
def S7q (d q t : ℕ) : ℚ :=
  ∑ j ∈ Finset.Icc 1 (2 * Kg14 d - 1),
    if q ∣ Ng14 d j then
      w24 (j * (24 / Kg14 d)) * Cq (rg41 d j) *
        min 1 ((((759 * q * rg41 d j : ℕ) : ℚ) / ((100 * Ng14 d j * t : ℕ) : ℚ)) ^ 2)
    else 0

/-- what TD §5 proves of a pair `(q, |t|)` before (7) is used: sizes, `gcd(q, t) = gcd(q, m)`, equal 2-parts,
the conditions modulo three, `q ≢ 2 (mod 4)` (integer test), `q` even for `d = 8` (half-integer test).
For `q ≤ 47`: `gcd(q, 3·2^i) = gcd(q, 96)` and the 2-part of `q` is `gcd(q, 32)` -/
def Adm41 (d q t : ℕ) : Prop :=
  1 ≤ q ∧ q ≤ 47 ∧ 1 ≤ t ∧ t ≤ 200 ∧ Nat.gcd q t = Nat.gcd q 96 ∧ (t / Nat.gcd q 32) % 2 = 1 ∧
    (d = 3 → 3 ∣ t) ∧ (d ≠ 3 → ¬ 3 ∣ q → ¬ 3 ∣ t) ∧ q % 4 ≠ 2 ∧ (d = 8 → 2 ∣ q)

instance (d q t : ℕ) : Decidable (Adm41 d q t) := by
  unfold Adm41; infer_instance

/-- TD §5, "Exact bounds": the pairs `(q, |t|)` that pass (7): 10, 5, 3 pairs for `d = 1, 8, 3` -/
def Tab41 (d : ℕ) : List (ℕ × ℕ) :=
  if d = 1 then
    [(1, 1), (1, 5), (1, 7), (1, 11), (1, 13), (1, 17), (1, 19), (1, 23), (1, 25), (1, 29)]
  else if d = 8 then [(4, 4), (4, 20), (4, 28), (8, 8), (16, 16)]
  else if d = 3 then [(1, 3), (1, 9), (3, 3)]
  else []

/-- the pairs with `|t|/(ρ₀q)` a rational cube (`|t| = q`), `d = 1, 8`: TD §7.1 (for `d = 3` the rational cube
is `(1, 9)`: TD §7.2) -/
def CubeTab41 (d : ℕ) : List (ℕ × ℕ) :=
  if d = 1 then [(1, 1)] else if d = 8 then [(4, 4), (8, 8), (16, 16)] else []

/-- the pairs removed by the count of TD §6 -/
def NonCube41 (d : ℕ) : List (ℕ × ℕ) :=
  if d = 3 then [(1, 3), (3, 3)] else (Tab41 d).filter (fun p => decide (p ∉ CubeTab41 d))

/-! ## The count of TD §6 -/

/-- TD §6: the length `E₀` of the end: `E′` for `d = 3`, `E` otherwise -/
def E0c (d m : ℕ) : ℕ := if d = 3 then E41' m else E41 m
/-- TD §1, the table of rows: `s/g ≡ w·y² (mod m/g)`, `w = 3` for `d = 3` and `1` otherwise -/
def wrow (d : ℕ) : ℕ := if d = 3 then 3 else 1
/-- the stride `λ` of the cube parameter -/
def lamc41 (d : ℕ) : ℕ := if d = 3 then 1 else 3
/-- the stride `l` of the square positions -/
def lstr41 (d : ℕ) : ℕ := if d = 1 then 3 else if d = 8 then 6 else 1
/-- `R = ⌊.004P⌋` (round 12's `kcnt`, `H0c`, `Scn` give `P = 2^(kcnt d i)`, `H₀ = ⌊.0001P⌋`, `S = ⌊.04P⌋`) -/
def Rcn41 (P : ℕ) : ℕ := 4 * P / 1000

/-! ## The interval certificates of TD §7.1 -/

/-- the 16 shapes `x = αm + e`, `α = h|e|/q`: `e = ±1` with `q = 1`, `e = ±2` with `q ∈ {4, 8, 16}`,
`0 ≤ α ≤ 1`, `h` odd when `q > 1`, without `(α = 0, e < 0)` and `(α = 1, e > 0)` -/
def Shape41 (q h : ℕ) (e : ℤ) : Prop :=
  (((e = 1 ∨ e = -1) ∧ q = 1) ∨ ((e = 2 ∨ e = -2) ∧ (q = 4 ∨ q = 8 ∨ q = 16))) ∧
    (h : ℤ) * |e| ≤ q ∧ (1 < q → Odd h) ∧ ¬ (h = 0 ∧ e < 0) ∧ ¬ ((h : ℤ) * |e| = q ∧ 0 < e)

/-- TD §7.1, "Table": the length of the certified interval for the shape `(q, h, e)` at `m`, on the side `side`
(`1` high, `−1` low), with the data `κ = κ16/16`, `k₀`, the bits `a₀`, `c₀` and the shift `mv`; `−1` when the
congruence `off + g·p₀ + a₀ ≡ ⌊z⌋ + c₀ (mod g·l)` has no `p₀` (`l = 8`). Exact rationals; the same arithmetic as
`F12S/design15-work/arc15.py`; round 12's `arcLen` with `α = h|e|/q`, `l = 8` and the width `.084` -/
def arcLen41 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : ℚ :=
  let α : ℚ := ((h : ℚ) * ((|e| : ℤ) : ℚ)) / (q : ℚ)
  let g : ℤ := e ^ 2
  let b₀ : ℚ := α ^ 2 * (m : ℚ) + 2 * α * (e : ℚ)
  let r₀ : ℚ := Int.fract b₀
  let B : ℤ := ⌊b₀⌋
  let off : ℤ := side * (B - g) - (if side < 0 then 1 else 0)
  let cut : ℚ := if side < 0 then r₀ else 1 - r₀
  let z : ℚ := (e : ℚ) ^ 3 * ((k₀ : ℚ) * ((k₀ : ℚ) - 1) / 2) +
    (α ^ 3 * (m : ℚ) ^ 2 + 3 * α ^ 2 * (e : ℚ) * (m : ℚ) + 3 * α * (g : ℚ)) * (k₀ : ℚ) +
    α ^ 3 * (m : ℚ) + 3 * α ^ 2 * (e : ℚ) + (e : ℚ) ^ 3 * (κ16 : ℚ) / 16
  let δ : ℤ := ⌊z⌋ + (if c₀ then 1 else 0) - off - (if a₀ then 1 else 0)
  let p₀ : ℤ := (δ / g) % 8
  let start : ℚ := Int.fract (r₀ * ((p₀ : ℚ) - (side : ℚ)) + (side : ℚ) * α ^ 2)
  let mvq : ℚ := if mv then 1 else 0
  let lo : ℚ := max (max 0 (if a₀ then cut else 0)) (max (if c₀ then 1 - Int.fract z else 0) (start - mvq))
  let hi : ℚ := min (min 1 (if a₀ then 1 else cut))
    (min (if c₀ then 1 else 1 - Int.fract z) (start + 84 / 1000 * (g : ℚ) - mvq))
  if g ∣ δ then hi - lo else -1

/-- one interval certificate of TD §7.1: `κ = 0` (the text: "choose κ = 0"), `0 ≤ k₀ < R = 512`, interval
longer than `.01` -/
def ArcOK41 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : Prop :=
  κ16 = 0 ∧ k₀ < 512 ∧ (1 : ℚ) / 100 < arcLen41 m q h e side κ16 k₀ a₀ c₀ mv

instance (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) :
    Decidable (ArcOK41 m q h e side κ16 k₀ a₀ c₀ mv) := by
  unfold ArcOK41; infer_instance

instance (q h : ℕ) (e : ℤ) : Decidable (Shape41 q h e) := by
  unfold Shape41; infer_instance

end F12S.R15
