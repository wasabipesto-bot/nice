import R12Defs
import R13Chk

/-!
# Round 13 design sketch, part 1: shared definitions (`R13Defs`) for the field `c12_40`
(base 9·2^i + 1, 21 ≤ i ≤ 57)

SKETCH FILE (`F12S/DESIGN-ROUND13.md` Part 3). EVERY non-theorem declaration of the round-13 sketch that needs
Mathlib, and nothing else (no theorem, no `sorry`). The checker's definitions are in `R13Chk` (core Lean only).
A builder copies this file verbatim to `src/R13Defs.lean` as the first action of leg 0. Helpers in leg files carry
the leg's prefix; no leg defines a declaration of this file.

The written proof: `contrib/lumen/nine-bridge/PROOF.md` (NB), §§1–4, on `PUSH24/XII5/PROOF.md` Lemmas 1–9.
Round 12's `E39`, `T39`, `Fq`, `Ucub`, `Seg`, `Row39`, `Zrow`, `Dint`, `Kgrid`, `Kd`, `Ngrid` (`F12S.R12`, file
`R12Defs`) are used as they are; none is redefined. This is a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.

Contents: `Field40` (verbatim); `gd`, `cg` (the `g` of a row and the constant of XII5 Lemma 9); `Tst` (the
standing hypotheses of NB §§2–3 on one tested end); the table of NB §2 (`kfst`, `klst`, `ukq`, `uk`) and the
bounds of NB (3), (4) (`Bodd`, `Beven`, `Rev`); the necessary list `Nec` of NB §3.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- the type of the field `c12_40` of the package's structure, verbatim -/
def Field40 : Prop := ∀ i, 21 ≤ i → i ≤ 57 → NoTwoRun (9 * 2 ^ i + 1)

/-- NB §1, the table of rows: `g = gcd(m, x²)` is `1`, `4`, `9` for `d = 1`, `8`, `9` -/
def gd (d : ℕ) : ℕ := if d = 8 then 4 else d

/-- XII5 Lemma 9: `c_g = 3` if `g = 1`, else `1` -/
def cg (g : ℕ) : ℕ := if g = 1 then 3 else 1

/-- the standing hypotheses of NB §§2–3 on one tested end: `m = 9·2^i`, `i ≥ 21`, `X = dZ` in one of the three
rows (`Z` odd; `3 ∤ Z` for `d = 1, 8`, `3 | Z` for `d = 9`), `gcd(m, x²) = g`, the end phase
`F(k) = X·C(k,2) + X·k/m + c₀` (round 12's `Fq m X 0 1 c₀`), at least `E − 6` cube positions, and the three kinds
of distinctness (round 12's `Seg`) -/
structure Tst (i m d : ℕ) (X Z : ℤ) (x : ℕ) (ε A : ℤ) (c₀ : ℝ) (lo hi : ℤ) : Prop where
  i21 : 21 ≤ i
  hm : m = 9 * 2 ^ i
  row : ((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Z) ∨ (d = 9 ∧ (3 : ℤ) ∣ Z)
  oddZ : Odd Z
  hX : X = (d : ℤ) * Z
  x1 : 1 ≤ x
  xm : x < m
  gx : gN m x = gd d
  eps : ε = 1 ∨ ε = -1
  len : lo + (E39 m : ℤ) - 7 ≤ hi
  seg : Seg m x (E39 m) ε A (Fq m X 0 1 c₀) lo hi

/-! ## The table of NB §2 -/

/-- the first exponent `k₀` of the row: `9` for `d = 1, 8` and `11` for `d = 9` -/
def kfst (d : ℕ) : ℕ := if d = 9 then 11 else 9
/-- the last exponent of the row: `14` for `d = 1` and `17` for `d = 8, 9` -/
def klst (d : ℕ) : ℕ := if d = 1 then 14 else 17

/-- NB §2: `u_k` for `k = 9, …, 18` (`u_9` below `9`, `0` above `18`; only `9 ≤ k ≤ 18` is used) -/
def ukq (k : ℕ) : ℚ :=
  ([442 / 10000, 31251 / 1000000, 221 / 10000, 15626 / 1000000, 11049 / 1000000,
    7814 / 1000000, 5527 / 1000000, 3913 / 1000000, 2780 / 1000000, 2001 / 1000000] : List ℚ).getD (k - 9) 0

/-- `u_k` as a real number; the threshold `γ` of the row `d` is `uk (kfst d)` (`.0442`, `.0442`, `.0221`) -/
noncomputable def uk (k : ℕ) : ℝ := (ukq k : ℝ)

/-- NB (3): `|N·Z|_m ≤ 178` for `d = 1, 8` and `≤ 49` for `d = 9` -/
def Bodd (d : ℕ) : ℤ := if d = 9 then 49 else 178
/-- NB (4): `|t| < 6000` for `d = 1, 8` and `< 17500` for `d = 9` -/
def Beven (d : ℕ) : ℤ := if d = 9 then 17500 else 6000
/-- NB §2, "Inversion": the largest even `r` below `2^(kfst d)` that divides `m/d`: `384`, `384`, `1024` -/
def Rev (d : ℕ) : ℕ := if d = 9 then 1024 else 384

/-! ## The necessary list of NB §3 -/

/-- NB §3, last paragraph: for a digit of the row `d` with an end of length `E`, NB (3) holds, or (only for
`d = 9`, `i ≤ 26`) NB (6) without the parity of `H′`: `2Z ≡ t′ (mod m)`, `t′ ≡ 2 (mod 4)`, `|t′| < 1261000` -/
def Nec (i d : ℕ) (Z : ℤ) : Prop :=
  (∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kgrid d ∧ |t| ≤ Bodd d ∧
      ((9 * 2 ^ i : ℕ) : ℤ) ∣ (Ngrid d j : ℤ) * Z - t) ∨
    (d = 9 ∧ i ≤ 26 ∧ ∃ t : ℤ, t % 4 = 2 ∧ |t| < 1261000 ∧ ((9 * 2 ^ i : ℕ) : ℤ) ∣ 2 * Z - t)

end F12S.R13
