import R6Check69

/-!
# Round 8, track N, leg N5b: rational constants for the tent weights (Mathlib-free; builder H's checker imports it)

`YE ≥ 1/(2π²aNB²)` (aNB = 1/2 − 1/16·10⁶), the envelope `Ycoef aNB i ≤ YE/i²` (N1's `Ycoef_bounds`, tight to
relative ≈ 2.5·10⁻⁷ at this `a`); closed-form bounds of the y-quantities of `out_le_G` at `I = 64`; the x-side
block bounds at `I = 64` from a round-6 table (`Tab69`; a 64-block is two 32-blocks of `t.bm`, `t.bms`).
Soundness: `R8NYw.lean`.
-/

namespace F12S.R8.NYw

open F12S.R6.Enc F12S.R6.C69

/-- `YE ≥ 1/(2π²aNB²)` -/
def YE : NQ := (Nat.mul (Nat.mul piDen piDen) (Nat.mul 16000000 16000000),
  Nat.mul (Nat.mul piLoN piLoN) (Nat.mul 2 (Nat.mul 7999999 7999999)))
/-- `Ycoef aNB i ≤ yUb |i|` for `i ≠ 0` -/
def yUb (n : Nat) : NQ := (YE.1, Nat.mul YE.2 (Nat.mul n n))
/-- `Σ_{i≠0} Ycoef aNB i = 1 − 2aNB/3` exactly -/
def VY : NQ := (16000001, 24000000)
/-- `≥ Σ_{i≠0} √|i| Y_i` -/
def KY : NQ := (Nat.mul 6 YE.1, YE.2)
/-- `≥ 2 Σ_{i ≥ 65} Y_i` -/
def VP : NQ := (Nat.mul 4 YE.1, Nat.mul 129 YE.2)
/-- `≥ blockMaxSum Y 64` -/
def BY : NQ := (YE.1, Nat.mul 2112 YE.2)
/-- `⌊√(65 + 64b)⌋`, b < 16 -/
def rs16 : List Nat := [8, 11, 13, 16, 17, 19, 21, 22, 24, 25, 26, 27, 28, 29, 31, 32]
def bysTerm (b : Nat) : Nat := Nat.add (Nat.div D (Nat.mul (Nat.add 65 (Nat.mul 64 b)) (rs16.getD b 1))) 1
def BYSn : Nat := Nat.add ((List.range 16).map bysTerm).sum (Nat.add (Nat.div D 1024) 1)
/-- `≥ blockMaxSum (√|i|·Y) 64` -/
def BYS : NQ := (Nat.mul YE.1 BYSn, Nat.mul YE.2 D)

/-- `2 Σ_{j ≥ 65} x_j` from a table -/
def up64U (t : Tab69) : NQ :=
  qadd (Nat.mul 2 (t.xs.drop 64).sum, D) (qmul ipi2 (Nat.mul 2 t.hd, Nat.mul t.hn 4096))
def sbm64 (t : Tab69) : Nat :=
  ((List.range 63).map (fun b => max (t.bm[2 * b + 1]!) (t.bm[2 * b + 2]!))).sum
def sbms64 (t : Tab69) : Nat :=
  ((List.range 63).map (fun b => max (t.bms[2 * b + 1]!) (t.bms[2 * b + 2]!))).sum
/-- `≥ blockMaxSum x 64` -/
def bm64U (t : Tab69) : NQ := qadd (sbm64 t, D) (qmul ipi2 (t.hd, Nat.mul t.hn (Nat.mul 64 4065)))
/-- `≥ blockMaxSum (√|j|·x) 64` -/
def bms64U (t : Tab69) : NQ := qadd (sbms64 t, Nat.mul D D) (qmul ipi2 (t.hd, Nat.mul t.hn 2016))

end F12S.R8.NYw
