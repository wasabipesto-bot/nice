import R13Defs
import R14Chk

/-!
# Round 14 design sketch: shared definitions (`R14Defs`) for the field `c12_41` (base 3·2^i + 1, i ≥ 23)

FROZEN FILE (`F12S/DESIGN-ROUND14.md` Parts 2 and 3). EVERY non-theorem declaration of round 14 that needs
Mathlib, and nothing else (no theorem, no `sorry`). The checker's definitions are in `R14Chk` (core Lean only).
No leg changes this file; helpers in leg files carry the leg's prefix; no leg defines a declaration of this file.
Rounds 14 and 15 share it: round 14 proves `Half41a` (23 ≤ i ≤ 57), round 15 proves `Half41b` (i ≥ 58).

The written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD), on `PUSH24/XII5/PROOF.md` Lemmas 1–9.
Round 12's `Fq`, `Ucub`, `Seg` (`F12S.R12`, file `R12Defs`) and round 13's `cg` (`F12S.R13`, file `R13Defs`) are
used as they are; none is redefined. This is part of a Lean check of the assembly of a written proof from named
hypotheses, not a Lean proof of conjecture 12.

Contents: `Field41`, `Half41a`, `Half41b`; `E41`, `E41'`, `T41`; the rows of TD §1 (`Row41`, `Zrow41`, `gd14`,
`Dint14`); the grid (`Kg14`, `Ng14`); `Tst14` (the standing hypotheses of TD §§3–4 on one tested end); the table
of TD §4.1 (`kfst14`, `klst14`, `ukq14`, `uk14`) and the bounds of TD (5) and of the even case (`Bodd14`,
`Beven14`, `Rev14`); the necessary list `Nec14` of TD §4.2; the retained ends `Ret14` of TD §4.3.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- the type of the field `c12_41` of the package's structure, verbatim -/
def Field41 : Prop := ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)

/-- the half of round 14: the finite range of TD §4 -/
def Half41a : Prop := ∀ i, 23 ≤ i → i ≤ 57 → NoTwoRun (3 * 2 ^ i + 1)

/-- the half of round 15: TD §§5–8 -/
def Half41b : Prop := ∀ i, 58 ≤ i → NoTwoRun (3 * 2 ^ i + 1)

/-- TD: `E = ⌈.084m⌉` -/
def E41 (m : ℕ) : ℕ := cdiv (84 * m) 1000

/-- TD: `E′ = ⌈.116m⌉` -/
def E41' (m : ℕ) : ℕ := cdiv (116 * m) 1000

/-- TD §3: `T = ⌊(E − 5)/2⌋` -/
def T41 (m : ℕ) : ℕ := (E41 m - 5) / 2

/-! ## Rows (TD §1) -/

/-- the three rows of TD §1: `x = y` (`d = 1`), `x = 2y` (`d = 8`), both prime to three, or `x = 3y` (`d = 3`),
`y` odd -/
def Row41 (d x y : ℕ) : Prop :=
  Odd y ∧ ((d = 1 ∧ x = y ∧ ¬ 3 ∣ y) ∨ (d = 8 ∧ x = 2 * y ∧ ¬ 3 ∣ y) ∨ (d = 3 ∧ x = 3 * y))

/-- `Z = x³/d = ρ₀·y³`: `y³` for `d = 1, 8` and `9y³` for `d = 3` -/
def Zrow41 (d y : ℕ) : ℤ := if d = 3 then 9 * (y : ℤ) ^ 3 else (y : ℤ) ^ 3

/-- TD §1, the table of rows: `g = gcd(m, x²)` is `1`, `4`, `3` for `d = 1`, `8`, `3` -/
def gd14 (d : ℕ) : ℕ := if d = 8 then 4 else d

/-- TD §2: `D = 12`, `3`, `2` for `d = 1`, `8`, `3` (`m/(dD)` is a power of two) -/
def Dint14 (d : ℕ) : ℕ := if d = 1 then 12 else if d = 8 then 3 else 2

/-- TD §1: the frequency parameter `K = 3`, `24`, `3` for `d = 1`, `8`, `3`; the odd-`r` frequencies are
`h = j·m/K` -/
def Kg14 (d : ℕ) : ℕ := if d = 8 then 24 else 3

/-- TD §3: `N = j/gcd(j, K/d)`, with `K/d = 3` for `d = 1, 8` and `1` for `d = 3` -/
def Ng14 (d j : ℕ) : ℕ := if d = 3 then j else j / Nat.gcd j 3

/-- the standing hypotheses of TD §§3–4 on one tested end: `m = 3·2^i`, `i ≥ 23`, `X = dZ` in one of the three
rows (`Z` odd; `3 ∤ Z` for `d = 1, 8`), `gcd(m, x²) = g`, the end phase `F(k) = X·C(k,2) + X·k/m + c₀` (round 12's
`Fq m X 0 1 c₀`), at least `E − 6` cube positions, and the three kinds of distinctness (round 12's `Seg`) -/
structure Tst14 (i m d : ℕ) (X Z : ℤ) (x : ℕ) (ε A : ℤ) (c₀ : ℝ) (lo hi : ℤ) : Prop where
  i23 : 23 ≤ i
  hm : m = 3 * 2 ^ i
  row : ((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Z) ∨ d = 3
  oddZ : Odd Z
  hX : X = (d : ℤ) * Z
  x1 : 1 ≤ x
  xm : x < m
  gx : gN m x = gd14 d
  eps : ε = 1 ∨ ε = -1
  len : lo + (E41 m : ℤ) - 7 ≤ hi
  seg : Seg m x (E41 m) ε A (Fq m X 0 1 c₀) lo hi

/-! ## The table of TD §4.1 -/

/-- the first exponent `k₀` of the row: `9` for `d = 1, 8` and `8` for `d = 3` -/
def kfst14 (d : ℕ) : ℕ := if d = 3 then 8 else 9
/-- the last exponent of the row: `14` for `d = 1` and `16` for `d = 8, 3` -/
def klst14 (d : ℕ) : ℕ := if d = 1 then 14 else 16

/-- TD §4.1: `u_k` for `k = 8, …, 17` (`u_8` below `8`, `0` above `17`; only `8 ≤ k ≤ 17` is used) -/
def ukq14 (k : ℕ) : ℚ :=
  ([626 / 10000, 442 / 10000, 31251 / 1000000, 221 / 10000, 15626 / 1000000, 11049 / 1000000,
    7813 / 1000000, 5526 / 1000000, 3911 / 1000000, 2773 / 1000000] : List ℚ).getD (k - 8) 0

/-- `u_k` as a real number; the threshold `γ` of the row `d` is `uk14 (kfst14 d)` (`.0442`, `.0442`, `.0626`) -/
noncomputable def uk14 (k : ℕ) : ℝ := (ukq14 k : ℝ)

/-- TD (5): `|N·Z|_m ≤ 83` for `d = 1, 8` and `≤ 31` for `d = 3` -/
def Bodd14 (d : ℕ) : ℤ := if d = 3 then 31 else 83
/-- TD §4.1, last lines: `|t| < 6300` for `d = 1, 8` and `< 2310` for `d = 3` -/
def Beven14 (d : ℕ) : ℤ := if d = 3 then 2310 else 6300
/-- TD §4.1: the largest even `r` below `2^(kfst14 d)` that divides `m/d`: `384`, `384`, `128` -/
def Rev14 (d : ℕ) : ℕ := if d = 3 then 128 else 384

/-! ## The necessary list of TD §4.2 and the retained ends of TD §4.3 -/

/-- TD §4.2, last paragraph: for a digit of the row `d` with an end of length `E`, TD (5) holds, or (only for
`d = 3`, `i ≤ 24`) TD (6) without the parity of `H′`: `2Z ≡ t′ (mod m)`, `t′ ≡ 2 (mod 4)`, `|t′| < 444000` -/
def Nec14 (i d : ℕ) (Z : ℤ) : Prop :=
  (∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kg14 d ∧ |t| ≤ Bodd14 d ∧
      ((3 * 2 ^ i : ℕ) : ℤ) ∣ (Ng14 d j : ℤ) * Z - t) ∨
    (d = 3 ∧ i ≤ 24 ∧ ∃ t : ℤ, t % 4 = 2 ∧ |t| < 444000 ∧ ((3 * 2 ^ i : ℕ) : ℤ) ∣ 2 * Z - t)

/-- TD §4.3: the end `side` (`1` high, `0` low) of the digit `x` at the exponent `i` is in the retained set: the
checker's table `R14K.ret` has an entry for it -/
def Ret14 (i x side : ℕ) : Prop := ∃ p a : ℕ, (i, x, side, p, a) ∈ R14K.ret

end F12S.R14
