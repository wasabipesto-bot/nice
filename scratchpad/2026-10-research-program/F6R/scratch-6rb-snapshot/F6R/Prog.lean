import F6R.Machine

/-!
# F6R.Prog: the program (BLUEPRINT-F6R §4). A flat list of segments; `prog = compile segs` is the
`RAM.Program` of the theorem. No `load`/`store`, no `halt` (the list is left by running off its end), no
conditional other than the loop tests. Every register is a fixed cell; cell 0 holds the input `b` until the last
operation, which writes the root there; cell 1 is never written (it is the zero used for copies).
-/

namespace F6R

open Niceness

/-! ## Registers -/
namespace R
@[reducible] def b : ℕ := 0
@[reducible] def zero : ℕ := 1
@[reducible] def k : ℕ := 2
@[reducible] def e2 : ℕ := 3      -- k % 2
@[reducible] def r4 : ℕ := 4      -- k % 4
@[reducible] def pp : ℕ := 5
@[reducible] def LL : ℕ := 6
@[reducible] def mu : ℕ := 7
@[reducible] def gam : ℕ := 8
@[reducible] def jj : ℕ := 9
@[reducible] def p2 : ℕ := 10     -- 2 ^ jj
@[reducible] def mm : ℕ := 11
@[reducible] def FF : ℕ := 12
@[reducible] def ss : ℕ := 13
@[reducible] def EE : ℕ := 14
@[reducible] def VV : ℕ := 15
@[reducible] def JJ : ℕ := 16
@[reducible] def DD : ℕ := 17
@[reducible] def v0 : ℕ := 18
@[reducible] def v2 : ℕ := 19
@[reducible] def hh : ℕ := 20
@[reducible] def zz : ℕ := 21
@[reducible] def k0P : ℕ := 22    -- kap0 = k0P - k0N
@[reducible] def k0N : ℕ := 23
@[reducible] def kap2 : ℕ := 24
@[reducible] def bet : ℕ := 25
@[reducible] def aa : ℕ := 26
@[reducible] def cc : ℕ := 27
@[reducible] def tn : ℕ := 28     -- tnum
@[reducible] def X : ℕ := 29      -- b ^ tnum
@[reducible] def cst : ℕ := 30    -- cstar
@[reducible] def Bm : ℕ := 31     -- b ^ mm
@[reducible] def H : ℕ := 32      -- b ^ (LL - 3)
@[reducible] def Rr : ℕ := 33     -- b ^ EE
@[reducible] def S : ℕ := 34      -- Horner accumulator
@[reducible] def n1 : ℕ := 35     -- minus the numerator of the middle T
@[reducible] def d3 : ℕ := 36     -- 3 DD²
@[reducible] def i : ℕ := 37      -- loop counter
@[reducible] def ne : ℕ := 38     -- 1 - k % 2
@[reducible] def t1 : ℕ := 39     -- (k % 4) % 2
@[reducible] def t2 : ℕ := 40     -- (k % 4) / 2
@[reducible] def t3 : ℕ := 41     -- t1 * t2
-- arguments and result of the `third` block
@[reducible] def aP : ℕ := 42
@[reducible] def aN : ℕ := 43
@[reducible] def aR : ℕ := 44
-- temporaries
@[reducible] def t : ℕ := 45
@[reducible] def u : ℕ := 46
@[reducible] def v : ℕ := 47
@[reducible] def w : ℕ := 48
@[reducible] def x : ℕ := 49      -- LOG's shrinking copy of b
@[reducible] def flag : ℕ := 50
-- constants
@[reducible] def c1 : ℕ := 51
@[reducible] def c2 : ℕ := 52
@[reducible] def c3 : ℕ := 53
@[reducible] def c4 : ℕ := 54
@[reducible] def c5 : ℕ := 55
@[reducible] def c6 : ℕ := 56
@[reducible] def c7 : ℕ := 57
@[reducible] def c10 : ℕ := 58
@[reducible] def c11 : ℕ := 59
@[reducible] def c12 : ℕ := 60
@[reducible] def c15 : ℕ := 61
@[reducible] def c30 : ℕ := 62
@[reducible] def c36 : ℕ := 63
@[reducible] def c45 : ℕ := 64
@[reducible] def c90 : ℕ := 65
/-- the number of cells the program can write: every destination is below it -/
@[reducible] def top : ℕ := 66
end R

open Op

/-- `d := x` -/
@[reducible] def cp (d x : ℕ) : Op := .add d x R.zero

/-! ## Blocks -/

/-- the constants -/
def bConsts : List Op :=
  [const R.c1 1, const R.c2 2, const R.c3 3, const R.c4 4, const R.c5 5, const R.c6 6, const R.c7 7,
   const R.c10 10, const R.c11 11, const R.c12 12, const R.c15 15, const R.c30 30, const R.c36 36,
   const R.c45 45, const R.c90 90]

/-- LOG, entry: `x := b`, `flag := x - 1` -/
def bLogInit : List Op := [cp R.x R.b, sub R.flag R.x R.c1]
/-- LOG, body: halve and count -/
def bLogBody : List Op := [div R.x R.x R.c2, add R.k R.k R.c1, sub R.flag R.x R.c1]

/-- the parameters that need only `k` and `b`: `k % 2`, `k % 4`, `p`, `L`, `μ`, `γ`, `j`, and the entry of
the loop for `2 ^ j` -/
def bBasic : List Op :=
  [mod R.e2 R.k R.c2, mod R.r4 R.k R.c4, sub R.ne R.c1 R.e2,
   sub R.pp R.b R.c1,
   add R.t R.b R.c3, div R.LL R.t R.c5,
   mul R.t R.e2 R.c10, sub R.mu R.c15 R.t,
   mul R.t R.e2 R.c6, add R.gam R.c3 R.t,
   -- ε = 2 - t1 - t1 t2,  j = 4 (k / 12) - ε
   mod R.t1 R.r4 R.c2, div R.t2 R.r4 R.c2, mul R.t3 R.t1 R.t2,
   sub R.u R.c2 R.t1, sub R.u R.u R.t3,
   div R.t R.k R.c12, mul R.t R.c4 R.t, sub R.jj R.t R.u,
   -- tnum = 2 - (t1 - t3) + (t2 - t3)
   sub R.t R.t1 R.t3, sub R.tn R.c2 R.t, sub R.t R.t2 R.t3, add R.tn R.tn R.t,
   -- entry of the loop for 2 ^ j
   cp R.p2 R.c1, cp R.i R.jj]

/-- a power loop body: `y := y * B`, `i := i - 1` -/
def bPowBody (y B : ℕ) : List Op := [mul y y B, sub R.i R.i R.c1]

/-- `aR := third p (aP - aN)` (the integer `aP - aN`), for `p % 3 ≤ 1` -/
def bThird : List Op :=
  [mod R.t R.aP R.pp, add R.t R.t R.pp, mod R.u R.aN R.pp, sub R.t R.t R.u, mod R.t R.t R.pp,
   add R.u R.t R.t, mod R.u R.u R.c3, mod R.v R.pp R.c3, mul R.u R.u R.v, mul R.u R.u R.pp,
   add R.u R.t R.u, div R.aR R.u R.c3]

/-- the parameters `m … c`, and the entry of the loop for `b ^ tnum` -/
def bParams : List Op :=
  [mul R.mm R.mu R.p2,
   -- F = (p - γ 2^(k-j)) / 5, with 2^(k-j) = b / 2^j
   div R.t R.b R.p2, mul R.t R.gam R.t, sub R.t R.pp R.t, div R.FF R.t R.c5,
   div R.ss R.FF R.mm, mul R.EE R.ss R.mm, mod R.VV R.FF R.mm,
   -- J = 1 + ((p + 2m) % 3 + 1) / 2
   mul R.t R.c2 R.mm, add R.t R.pp R.t, mod R.t R.t R.c3, add R.t R.t R.c1, div R.t R.t R.c2,
   add R.JJ R.t R.c1,
   -- D = (J p - m) / 3
   mul R.t R.JJ R.pp, sub R.t R.t R.mm, div R.DD R.t R.c3,
   -- v₀: w = (p + s + 6V + (6V - 36) - 30 + 11) / 12, raised to a multiple of 3 for even k
   mul R.t R.c6 R.VV, sub R.u R.t R.c36, add R.w R.pp R.ss, add R.w R.w R.t, add R.w R.w R.u,
   sub R.w R.w R.c30, add R.w R.w R.c11, div R.w R.w R.c12,
   mod R.t R.w R.c3, sub R.t R.c3 R.t, mod R.t R.t R.c3, mul R.t R.t R.ne, add R.v0 R.w R.t,
   sub R.v2 R.v0 R.VV,
   -- h = third p v₀
   cp R.aP R.v0, cp R.aN R.zero] ++ bThird ++
  [cp R.hh R.aR,
   -- z = third p (-(v₂ + m))
   cp R.aP R.zero, add R.aN R.v2 R.mm] ++ bThird ++
  [cp R.zz R.aR,
   -- κ₀ = (3h - v₀) / p as the pair (k0P, k0N)
   mul R.t R.c3 R.hh, sub R.u R.t R.v0, div R.k0P R.u R.pp,
   sub R.u R.v0 R.t, add R.u R.u R.pp, sub R.u R.u R.c1, div R.k0N R.u R.pp,
   -- κ₂ = (v₂ + m + 3z) / p
   add R.t R.v2 R.mm, mul R.u R.c3 R.zz, add R.t R.t R.u, div R.kap2 R.t R.pp,
   -- β = m (m - 1) / 2
   sub R.t R.mm R.c1, mul R.t R.mm R.t, div R.bet R.t R.c2,
   -- a = a₀ + (1 - k%2) ((κ₀ - a₀) mod 3),  a₀ = (4p + 45) / 90
   mul R.t R.c4 R.pp, add R.t R.t R.c45, div R.w R.t R.c90,
   mod R.u R.k0P R.c3, add R.u R.u R.c3, add R.v R.k0N R.w, mod R.v R.v R.c3, sub R.u R.u R.v,
   mod R.u R.u R.c3, mul R.u R.u R.ne, add R.aa R.w R.u,
   -- c = c₀ + (1 - k%2) ((1 - s - κ₂ - c₀) mod 3),  c₀ = (7p + 45) / 90
   mul R.t R.c7 R.pp, add R.t R.t R.c45, div R.w R.t R.c90,
   add R.u R.c1 R.c3, add R.v R.ss R.kap2, add R.v R.v R.w, mod R.v R.v R.c3, sub R.u R.u R.v,
   mod R.u R.u R.c3, mul R.u R.u R.ne, add R.cc R.w R.u,
   -- entry of the loop for X = b ^ tnum
   cp R.X R.c1, cp R.i R.tn]

/-- `flag := (X + 1 - (c+1)^5) * (b + 1 - (c+1))`: nonzero iff `c + 1 ≤ b` and `(c+1)^5 ≤ X` -/
def bFlag : List Op :=
  [add R.t R.cst R.c1, mul R.u R.t R.t, mul R.u R.u R.u, mul R.u R.u R.t,
   add R.v R.X R.c1, sub R.v R.v R.u, add R.w R.b R.c1, sub R.w R.w R.t, mul R.flag R.v R.w]

/-- CSTAR body: `c := c + 1`, then the flag again -/
def bCstarBody : List Op := add R.cst R.cst R.c1 :: bFlag

/-- entry of the loop for `Bm = b ^ m` -/
def bPow1 : List Op := [cp R.Bm R.c1, cp R.i R.mm]
/-- entry of the loop for `H = b ^ (L - 3)` -/
def bPow2 : List Op := [cp R.H R.c1, sub R.i R.LL R.c3]
/-- entry of the loop for `Rr = Bm ^ s = b ^ E` -/
def bPow3 : List Op := [cp R.Rr R.c1, cp R.i R.ss]

/-- the first Horner term `S := h + p T₀`, `T₀ = third p ((a + κ₀⁻) - (κ₀⁺ + 3h²))`; then the entry of the
middle loop: `n1 := 2 + m v₀ + β + J + 6 h D`, `d3 := 3 D²`, `i := s - 1` -/
def bHorner0 : List Op :=
  [add R.aP R.aa R.k0N, mul R.t R.hh R.hh, mul R.t R.c3 R.t, add R.aN R.k0P R.t] ++ bThird ++
  [mul R.t R.pp R.aR, add R.S R.hh R.t,
   mul R.t R.mm R.v0, add R.n1 R.c2 R.t, add R.n1 R.n1 R.bet, add R.n1 R.n1 R.JJ,
   mul R.t R.c6 R.hh, mul R.t R.t R.DD, add R.n1 R.n1 R.t,
   mul R.t R.DD R.DD, mul R.d3 R.c3 R.t,
   sub R.i R.ss R.c1]

/-- a middle Horner step: `S := S Bm + (D + p third p (-n1))`, `n1 := n1 + 3D²`, `i := i - 1` -/
def bHornerBody : List Op :=
  [cp R.aP R.zero, cp R.aN R.n1] ++ bThird ++
  [mul R.t R.pp R.aR, add R.t R.DD R.t, mul R.S R.S R.Bm, add R.S R.S R.t,
   add R.n1 R.n1 R.d3, sub R.i R.i R.c1]

/-- the last Horner term `S := S Bm + (z + p T_s)`, `T_s = third p ((1 + 3z²) - (s + κ₂ + m v₂ + β + c))`,
and the output `m[0] := c* p² H + (Rr - 1) / p + S` -/
def bLast : List Op :=
  [mul R.t R.zz R.zz, mul R.t R.c3 R.t, add R.aP R.c1 R.t,
   add R.aN R.ss R.kap2, mul R.t R.mm R.v2, add R.aN R.aN R.t, add R.aN R.aN R.bet,
   add R.aN R.aN R.cc] ++ bThird ++
  [mul R.t R.pp R.aR, add R.t R.zz R.t, mul R.S R.S R.Bm, add R.S R.S R.t,
   mul R.t R.pp R.pp, mul R.t R.cst R.t, mul R.t R.t R.H,
   sub R.u R.Rr R.c1, div R.u R.u R.pp, add R.t R.t R.u, add R.b R.t R.S]

/-! ## The program -/

/-- **the segments** -/
def segs : List Seg :=
  [.ops (bConsts ++ bLogInit),
   .loop R.flag bLogBody,                 -- k
   .ops bBasic,
   .loop R.i (bPowBody R.p2 R.c2),        -- 2 ^ j
   .ops bParams,
   .loop R.i (bPowBody R.X R.b),          -- X = b ^ tnum
   .ops bFlag,
   .loop R.flag bCstarBody,               -- c*
   .ops bPow1,
   .loop R.i (bPowBody R.Bm R.b),         -- Bm = b ^ m
   .ops bPow2,
   .loop R.i (bPowBody R.H R.b),          -- H = b ^ (L - 3)
   .ops bPow3,
   .loop R.i (bPowBody R.Rr R.Bm),        -- Rr = b ^ E
   .ops bHorner0,
   .loop R.i bHornerBody,                 -- the middle terms
   .ops bLast]

/-- **the program** of `conj6constructive_from36` -/
def prog : RAM.Program := compile segs

end F6R
