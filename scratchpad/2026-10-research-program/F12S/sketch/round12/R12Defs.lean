import R10Defs

/-!
# Round 12 design sketch, part 1: shared definitions (`R12Defs`) for the field `c12_39` (base 9·2^i + 1, i ≥ 58)

SKETCH FILE (`F12S/DESIGN-ROUND12.md` Part 3). EVERY non-theorem declaration of the round-12 sketch and nothing
else (no theorem, no `sorry`). Builder A copies it verbatim to `src/R12Defs.lean` as the first action of leg 0.
Helpers in leg files carry the leg's prefix; no leg defines a declaration of this file.

The written proof: `contrib/lumen/nine-dyadic/PROOF.md` (ND), §§1–6, on `PUSH24/XII5/PROOF.md` Lemmas 1–8,
`PUSH24/XII8/PROOF.md` §0 and Lemma 3 (the interior segments), with the contributed `Half.lean` and `Local.lean`
(copied as `R12Half`, `R12Local`). The window objects are the package's (`Lumen.Address`), `Fmin`, `wT`, `DT`, `eX`
are round 10's (`F12S.R10`); none is redefined. `Ucub`, `tri`, `triP` have the bodies of round 11's `Ugen`, `triW`,
`triPer` (`F12S/sketch/round11/R11Defs.lean` as published at 04:22 UTC); this file does not import round 11.

Contents: `Field39` (verbatim); `E39`, `T39`; the phase (1) `Fq` and the cube average `Ucub`; `Seg` (a tested
cube interval with its square window: the three kinds of distinctness) and `Tested` (the standing hypotheses of ND
§§2–3); the rows `Row39`, `Zrow`, `Dint`; the grid of ND §3 (`Kgrid`, `Kd`, `egrid`, `rgrid`, `Ngrid`), the
constants `Cq`, the rational table `w72`, the right side `S5q` of ND (5), admissibility `Adm` and the lists `Tab`,
`CubeTab`, `NonCube`; the parameters of the count of ND §4 (`lamc`, `lstr`, `kcnt`, `H0c`, `Scn`, `Rcn`, `tri`,
`triP`); the shapes `Shape39` and the interval certificate `arcLen`, `ArcOK` of ND §5.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- the type of the field `c12_39` of the package's structure, verbatim -/
def Field39 : Prop := ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1)

/-- ND §1: `E = ⌈.0888m⌉` -/
def E39 (m : ℕ) : ℕ := cdiv (111 * m) 1250
/-- ND §3: `T = ⌊(E − 5)/2⌋` -/
def T39 (m : ℕ) : ℕ := (E39 m - 5) / 2

/-- ND (1): `F(k) = X·C(k,2) + c₁·k + η·X·k/m + c₀` (`c₁ = dW`); the end phase is
`Fq m x³ 0 1 (x³/m²)` (G0 `phase_Fq`) -/
noncomputable def Fq (m : ℕ) (X c₁ η : ℤ) (c₀ : ℝ) (k : ℤ) : ℝ :=
  (X : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (c₁ : ℝ) * k + (η : ℝ) * X * k / m + c₀

/-- the cube average of an arbitrary phase `F`: `U(h) = Σ_{|κ|<T} w_T(κ)·e(h·F(k₀ + κ)/m)`;
`Ucube m x = Ucub m (phase m x)` by `rfl` -/
noncomputable def Ucub (m : ℕ) (F : ℤ → ℝ) (T : ℕ) (k₀ h : ℤ) : ℂ :=
  ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX ((h : ℝ) * (F (k₀ + κ) / m))

/-- a tested cube interval `lo ≤ k ≤ hi` of the phase `F` with the square window of the digit `x` at the
addresses `A … A + E − 5` (sign `ε`): no square label is a cube label (`disjoint`), the square addresses are a
window of an end of `x` itself (`win`: this gives the distinct square labels, `Window.inj`, and lets round 10's
`median_mass` apply as it is), and the cube labels are distinct (`cinj`) (ND §1, last paragraph) -/
structure Seg (m x E : ℕ) (ε A : ℤ) (F : ℤ → ℝ) (lo hi : ℤ) : Prop where
  disjoint : ∀ a k : ℤ, A ≤ a → a ≤ A + E - 5 → lo ≤ k → k ≤ hi → digit m (F k / m) ≠ square m x ε a
  win : ∃ lo' hi' : ℤ, Window m x E ε A lo' hi'
  cinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi → digit m (F k / m) = digit m (F k' / m) → k = k'

/-- the standing hypotheses of ND §§2–3 on one test: `m = 9·2^i`, `X = dZ` in one of the three rows (`Z` odd;
`3 ∤ Z` for `d = 1, 8`, `3 | Z` for `d = 9`), the phase (1) with `d | c₁`, `η = ±1`, at least `E − 6` cube
positions, and the three kinds of distinctness -/
structure Tested (i m d : ℕ) (X Z : ℤ) (x : ℕ) (ε A c₁ η : ℤ) (c₀ : ℝ) (lo hi : ℤ) : Prop where
  i58 : 58 ≤ i
  hm : m = 9 * 2 ^ i
  row : ((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Z) ∨ (d = 9 ∧ (3 : ℤ) ∣ Z)
  oddZ : Odd Z
  hX : X = (d : ℤ) * Z
  x1 : 1 ≤ x
  xm : x < m
  eps : ε = 1 ∨ ε = -1
  eta : η = 1 ∨ η = -1
  lin : (d : ℤ) ∣ c₁
  len : lo + (E39 m : ℤ) - 7 ≤ hi
  seg : Seg m x (E39 m) ε A (Fq m X c₁ η c₀) lo hi

/-! ## Rows (ND §1) -/

/-- the three rows of ND §1: `x = y` (`d = 1`), `x = 2y` (`d = 8`), both prime to three, or `x = 3y` (`d = 9`),
`y` odd -/
def Row39 (d x y : ℕ) : Prop :=
  Odd y ∧ ((d = 1 ∧ x = y ∧ ¬ 3 ∣ y) ∨ (d = 8 ∧ x = 2 * y ∧ ¬ 3 ∣ y) ∨ (d = 9 ∧ x = 3 * y))

/-- `Z = x³/d`: `y³` for `d = 1, 8` and `3y³` for `d = 9` -/
def Zrow (d y : ℕ) : ℤ := if d = 9 then 3 * (y : ℤ) ^ 3 else (y : ℤ) ^ 3

/-- ND §2: `D = 9` for `d = 1, 8` and `D = 2` for `d = 9` -/
def Dint (d : ℕ) : ℕ := if d = 9 then 2 else 9

/-! ## The grid and the table of ND §3 -/

/-- ND §3: `K = 9` for `d = 1, 9` and `K = 9d = 72` for `d = 8`; the odd-`r` frequencies are `h = j·m/K` -/
def Kgrid (d : ℕ) : ℕ := if d = 8 then 72 else 9
/-- `K/d` -/
def Kd (d : ℕ) : ℕ := if d = 9 then 1 else 9
/-- `e = gcd(j, K/d)` -/
def egrid (d j : ℕ) : ℕ := Nat.gcd j (Kd d)
/-- `r = (K/d)/e ∈ {1, 3, 9}` -/
def rgrid (d j : ℕ) : ℕ := Kd d / egrid d j
/-- `N = j/e` -/
def Ngrid (d j : ℕ) : ℕ := j / egrid d j
/-- ND (5): `C(1) = 1`, `C(3) = .578`, `C(9) = 1/3` (upper bounds of `1/√r`) -/
def Cq (r : ℕ) : ℚ := if r = 1 then 1 else if r = 3 then 578 / 1000 else 1 / 3

/-- upper bounds of `min(1, 2f(j/72) + 2/(9·2^58))`, `j = 1, …, 143`, rounded up at `10⁻⁶` (N1a `w72_le`);
`1` outside -/
def w72 (j : ℕ) : ℚ :=
  ([
    999998 / 1000000, 999983 / 1000000, 999941 / 1000000, 999860 / 1000000, 999726 / 1000000, 999526 / 1000000, 999248 / 1000000, 998879 / 1000000,
    998406 / 1000000, 997818 / 1000000, 997101 / 1000000, 996245 / 1000000, 995237 / 1000000, 994066 / 1000000, 992721 / 1000000, 991192 / 1000000,
    989468 / 1000000, 987540 / 1000000, 985397 / 1000000, 983031 / 1000000, 980433 / 1000000, 977595 / 1000000, 974508 / 1000000, 971166 / 1000000,
    967562 / 1000000, 963688 / 1000000, 959540 / 1000000, 955113 / 1000000, 950400 / 1000000, 945399 / 1000000, 940105 / 1000000, 934515 / 1000000,
    928627 / 1000000, 922439 / 1000000, 915948 / 1000000, 909155 / 1000000, 902060 / 1000000, 894661 / 1000000, 886961 / 1000000, 878960 / 1000000,
    870661 / 1000000, 862066 / 1000000, 853178 / 1000000, 844002 / 1000000, 834540 / 1000000, 824799 / 1000000, 814784 / 1000000, 804499 / 1000000,
    793953 / 1000000, 783150 / 1000000, 772100 / 1000000, 760809 / 1000000, 749286 / 1000000, 737540 / 1000000, 725580 / 1000000, 713414 / 1000000,
    701055 / 1000000, 688510 / 1000000, 675792 / 1000000, 662911 / 1000000, 649879 / 1000000, 636707 / 1000000, 623406 / 1000000, 609990 / 1000000,
    596470 / 1000000, 582859 / 1000000, 569170 / 1000000, 555415 / 1000000, 541608 / 1000000, 527761 / 1000000, 513887 / 1000000, 500001 / 1000000,
    486114 / 1000000, 472240 / 1000000, 458393 / 1000000, 444586 / 1000000, 430831 / 1000000, 417142 / 1000000, 403531 / 1000000, 390011 / 1000000,
    376595 / 1000000, 363294 / 1000000, 350122 / 1000000, 337090 / 1000000, 324209 / 1000000, 311491 / 1000000, 298946 / 1000000, 286587 / 1000000,
    274421 / 1000000, 262461 / 1000000, 250715 / 1000000, 239192 / 1000000, 227901 / 1000000, 216851 / 1000000, 206048 / 1000000, 195502 / 1000000,
    185217 / 1000000, 175202 / 1000000, 165461 / 1000000, 155999 / 1000000, 146823 / 1000000, 137935 / 1000000, 129340 / 1000000, 121041 / 1000000,
    113040 / 1000000, 105340 / 1000000, 97941 / 1000000, 90846 / 1000000, 84053 / 1000000, 77562 / 1000000, 71374 / 1000000, 65486 / 1000000,
    59896 / 1000000, 54602 / 1000000, 49601 / 1000000, 44888 / 1000000, 40461 / 1000000, 36313 / 1000000, 32439 / 1000000, 28835 / 1000000,
    25493 / 1000000, 22406 / 1000000, 19568 / 1000000, 16970 / 1000000, 14604 / 1000000, 12461 / 1000000, 10533 / 1000000, 8809 / 1000000,
    7280 / 1000000, 5935 / 1000000, 4764 / 1000000, 3756 / 1000000, 2900 / 1000000, 2183 / 1000000, 1595 / 1000000, 1122 / 1000000,
    753 / 1000000, 475 / 1000000, 275 / 1000000, 141 / 1000000, 60 / 1000000, 18 / 1000000, 3 / 1000000
  ] : List ℚ).getD (j - 1) 1

/-- the right side of ND (5) with the rational table: the sum over the grid indices `1 ≤ j < 2K` with `q | N` of
`w·C(r)·min(1, (7.18·q·r/(N·t))²)` -/
def S5q (d q t : ℕ) : ℚ :=
  ∑ j ∈ Finset.Icc 1 (2 * Kgrid d - 1),
    if q ∣ Ngrid d j then
      w72 (j * (72 / Kgrid d)) * Cq (rgrid d j) *
        min 1 ((((718 * q * rgrid d j : ℕ) : ℚ) / ((100 * Ngrid d j * t : ℕ) : ℚ)) ^ 2)
    else 0

/-- what ND §3 proves of a pair `(q, |t|)` before (5) is used: sizes, `gcd(q, t) = gcd(q, m)`, equal 2-parts,
the conditions modulo three, `q ≢ 2 (mod 4)` (integer test), `q` even for `d = 8` (half-integer test).
For `q ≤ 143`: `gcd(q, 9·2^i) = gcd(q, 1152)` and the 2-part of `q` is `gcd(q, 128)` -/
def Adm (d q t : ℕ) : Prop :=
  1 ≤ q ∧ q ≤ 143 ∧ 1 ≤ t ∧ t ≤ 700 ∧ Nat.gcd q t = Nat.gcd q 1152 ∧ (t / Nat.gcd q 128) % 2 = 1 ∧
    (d = 9 → 3 ∣ t) ∧ (d ≠ 9 → ¬ 3 ∣ q → ¬ 3 ∣ t) ∧ q % 4 ≠ 2 ∧ (d = 8 → 2 ∣ q)

instance (d q t : ℕ) : Decidable (Adm d q t) := by
  unfold Adm; infer_instance

/-- ND §3, "Exact bounds": the pairs `(q, |t|)` that pass (5): 28, 19, 8 pairs for `d = 1, 8, 9` -/
def Tab (d : ℕ) : List (ℕ × ℕ) :=
  if d = 1 then
    [(1, 1), (1, 5), (1, 7), (1, 11), (1, 13), (1, 17), (1, 19), (1, 23), (1, 25), (1, 29), (1, 31), (1, 35),
     (1, 37), (1, 41), (1, 43), (1, 47), (1, 49), (1, 53), (1, 55), (1, 59), (1, 61), (1, 65), (1, 67), (1, 71),
     (4, 4), (4, 20), (4, 28), (4, 44)]
  else if d = 8 then
    [(4, 4), (4, 20), (4, 28), (4, 44), (4, 52), (4, 68), (8, 8), (8, 40), (8, 56), (16, 16), (20, 4), (20, 28),
     (20, 44), (20, 52), (28, 4), (28, 20), (28, 44), (28, 52), (32, 32)]
  else if d = 9 then [(1, 3), (1, 9), (3, 3), (3, 9), (5, 3), (5, 9), (7, 3), (7, 9)]
  else []

/-- the pairs with `|t|/(ρ₀q)` a rational cube (`|t| = q`), `d = 1, 8`: ND §5 -/
def CubeTab (d : ℕ) : List (ℕ × ℕ) :=
  if d = 1 then [(1, 1), (4, 4)] else if d = 8 then [(4, 4), (8, 8), (16, 16), (32, 32)] else []

/-- the pairs removed by the count of ND §4: the other pairs for `d = 1, 8`; `q = 5` for `d = 9` (the text also
removes `q = 7` there; ND §6 does not need it) -/
def NonCube (d : ℕ) : List (ℕ × ℕ) :=
  if d = 9 then [(5, 3), (5, 9)] else (Tab d).filter (fun p => decide (p ∉ CubeTab d))

/-! ## The count of ND §4 -/

/-- the stride `λ` of the cube parameter -/
def lamc (d : ℕ) : ℕ := if d = 9 then 1 else 9
/-- the stride `l` of the square positions -/
def lstr (d : ℕ) : ℕ := if d = 1 then 9 else if d = 8 then 18 else 1
/-- `P = N₀/l = 2^(kcnt d i)` -/
def kcnt (d i : ℕ) : ℕ := if d = 8 then i - 3 else i
/-- `H₀ = ⌊.0001P⌋` -/
def H0c (P : ℕ) : ℕ := P / 10000
/-- `S = ⌊.04P⌋` -/
def Scn (P : ℕ) : ℕ := 4 * P / 100
/-- `R = ⌊.06P⌋` -/
def Rcn (P : ℕ) : ℕ := 6 * P / 100

/-- the triangle `(S − |p − p₀|)₊` -/
noncomputable def tri (S : ℕ) (p₀ p : ℤ) : ℝ := max 0 ((S : ℝ) - |((p - p₀ : ℤ) : ℝ)|)

/-- the triangle of half-width `R` around `z₀`, periodised modulo `N` -/
noncomputable def triP (N R : ℕ) (z₀ z : ℤ) : ℝ :=
  ∑ z' ∈ Finset.Icc (z₀ - R) (z₀ + R), if (z' - z) % (N : ℤ) = 0 then tri R z₀ z' else 0

/-! ## The interval certificates of ND §5 -/

/-- the 108 shapes `x = αm + e`, `α = h|e|/(3q)`: `e = ±1` with `q ∈ {1, 4}`, `e = ±2` with
`q ∈ {4, 8, 16, 32}`, `0 ≤ α ≤ 1`, `h` odd when `q > 1`, without `(α = 0, e < 0)` and `(α = 1, e > 0)` -/
def Shape39 (q h : ℕ) (e : ℤ) : Prop :=
  (((e = 1 ∨ e = -1) ∧ (q = 1 ∨ q = 4)) ∨ ((e = 2 ∨ e = -2) ∧ (q = 4 ∨ q = 8 ∨ q = 16 ∨ q = 32))) ∧
    (h : ℤ) * |e| ≤ 3 * q ∧ (1 < q → Odd h) ∧ ¬ (h = 0 ∧ e < 0) ∧ ¬ ((h : ℤ) * |e| = 3 * q ∧ 0 < e)

/-- ND §5, "Table": the length of the certified interval for the shape `(q, h, e)` at `m`, on the side `side`
(`1` high, `−1` low), with the data `κ = κ16/16`, `k₀`, the bits `a₀`, `c₀` and the shift `mv`; `−1` when the
congruence `off + g·p₀ + a₀ ≡ ⌊z⌋ + c₀ (mod g·l)` has no `p₀` (`l = 48`). Exact rationals; the same arithmetic as
`F12S/design12-work/arc.py` -/
def arcLen (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : ℚ :=
  let α : ℚ := ((h : ℚ) * ((|e| : ℤ) : ℚ)) / (3 * (q : ℚ))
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
  let p₀ : ℤ := (δ / g) % 48
  let start : ℚ := Int.fract (r₀ * ((p₀ : ℚ) - (side : ℚ)) + (side : ℚ) * α ^ 2)
  let mvq : ℚ := if mv then 1 else 0
  let lo : ℚ := max (max 0 (if a₀ then cut else 0)) (max (if c₀ then 1 - Int.fract z else 0) (start - mvq))
  let hi : ℚ := min (min 1 (if a₀ then 1 else cut))
    (min (if c₀ then 1 else 1 - Int.fract z) (start + 888 / 10000 * (g : ℚ) - mvq))
  if g ∣ δ then hi - lo else -1

/-- one interval certificate of ND §5: `κ ∈ {0, side/16}`, `0 ≤ k₀ < R = 18432`, interval longer than `.01` -/
def ArcOK (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : Prop :=
  (κ16 = 0 ∨ κ16 = side) ∧ k₀ < 18432 ∧ (1 : ℚ) / 100 < arcLen m q h e side κ16 k₀ a₀ c₀ mv

instance (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) :
    Decidable (ArcOK m q h e side κ16 k₀ a₀ c₀ mv) := by
  unfold ArcOK; infer_instance

end F12S.R12
