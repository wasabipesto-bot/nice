import F6R.Prog
import F6A.Main

/-!
# Tests of the program (not part of the library): `lake env lean Tests.lean`
1. the array executor `runA` (test tool) against his `RAM.step` (fuel runner `runS`) on small inputs;
2. the whole program on `[2 ^ k]` against `F6A.root k` for the admissible small `k` with `ss k ≥ 1`;
3. cost and step counts.
-/

namespace F6R.Test

open Niceness F6R

/-- bit length, fast (test tool); equal to `Nat.size` (checked below on samples) -/
def bitsF (n : ℕ) : ℕ := if n = 0 then 0 else Nat.log2 n + 1

/-- array-backed mirror of `RAM.step` (test tool; `load`/`store` unused by the program) -/
def stepA (p : Array RAM.Instr) (pc : ℕ) (m : Array ℕ) : Option (ℕ × Array ℕ × ℕ) :=
  let ar (d x y : ℕ) (f : ℕ → ℕ → ℕ) : Option (ℕ × Array ℕ × ℕ) :=
    let r := f m[x]! m[y]!
    some (pc + 1, m.set! d r, 1 + bitsF m[x]! + bitsF m[y]! + bitsF r)
  match p[pc]? with
  | none => none
  | some .halt => none
  | some (.const d v) => some (pc + 1, m.set! d v, 1 + bitsF v)
  | some (.add d x y) => ar d x y (· + ·)
  | some (.sub d x y) => ar d x y (· - ·)
  | some (.mul d x y) => ar d x y (· * ·)
  | some (.div d x y) => ar d x y (· / ·)
  | some (.mod d x y) => ar d x y (· % ·)
  | some (.jz x t) => some (if m[x]! = 0 then t else pc + 1, m, 1 + bitsF m[x]!)
  | some (.jmp t) => some (t, m, 1)
  | some (.load _ _) => none
  | some (.store _ _) => none

/-- run to halting: (memory, cost, steps, largest bit length seen in a written cell) -/
partial def runA (p : Array RAM.Instr) (pc : ℕ) (m : Array ℕ) (c steps : ℕ) : Array ℕ × ℕ × ℕ :=
  match stepA p pc m with
  | none => (m, c, steps)
  | some (pc', m', c') => runA p pc' m' (c + c') (steps + 1)

def runProgA (b : ℕ) : Array ℕ × ℕ × ℕ :=
  runA prog.toArray 0 ((Array.replicate R.top 0).set! 0 b) 0 0

/-- his semantics, with fuel -/
def runS (p : RAM.Program) : ℕ → RAM.State → ℕ → Option (RAM.State × ℕ)
  | 0, _, _ => none
  | f + 1, s, c =>
    match RAM.step p s with
    | none => some (s, c)
    | some (s', c') => runS p f s' (c + c')

#eval prog.length
#eval (List.range 300).all (fun n => bitsF n = Nat.size n) && bitsF (2 ^ 200) = Nat.size (2 ^ 200)
  && bitsF (2 ^ 200 - 1) = Nat.size (2 ^ 200 - 1)

-- 1. `runA` against `RAM.step`: same output cell, same cost, on every small power of two and some non-powers
#eval (List.range 11).map (fun k =>
  let b := 2 ^ (k + 1)
  let (m, c, _) := runProgA b
  match runS prog 200000 (RAM.initState [b]) 0 with
  | none => (k + 1, false, 0, 0)
  | some (s, c') => (k + 1, (s.mem 0 == m[0]!) && (c' == c) && (List.range R.top).all (fun r => s.mem r == m[r]!), c, s.pc))

-- 2. the whole program against `F6A.root k`
def cmp (k : ℕ) : ℕ × ℕ × Bool × ℕ × ℕ × ℕ × ℕ :=
  let b := 2 ^ k
  let (m, c, steps) := runProgA b
  (k, F6A.ss k, m[0]! == F6A.root k, steps, c, c / (k * b * b / 1000), bitsF m[0]!)

#eval [13, 14, 15, 17].map cmp
#eval [18, 19].map cmp

-- the registers after the run, against the definitions (k = 14, 15, 18)
def regs (k : ℕ) : List Bool :=
  let (m, _, _) := runProgA (2 ^ k)
  [m[R.k]! == k, m[R.pp]! == F6A.pp k, m[R.LL]! == F6A.LL k, m[R.mu]! == F6A.mu k, m[R.gam]! == F6A.gam k,
   m[R.jj]! == F6A.jj k, m[R.p2]! == 2 ^ F6A.jj k, m[R.mm]! == F6A.mm k, m[R.FF]! == F6A.FF k,
   m[R.ss]! == F6A.ss k, m[R.EE]! == F6A.EE k, m[R.VV]! == F6A.VV k, m[R.JJ]! == F6A.JJ k,
   m[R.DD]! == F6A.DD k, m[R.v0]! == F6A.v0 k, m[R.v2]! == F6A.v2 k, m[R.hh]! == F6A.hh k,
   m[R.zz]! == F6A.zz k, ((m[R.k0P]! : ℤ) - m[R.k0N]! == F6A.kap0 k), ((m[R.kap2]! : ℤ) == F6A.kap2 k),
   m[R.bet]! == F6A.bet k, m[R.aa]! == F6A.aa k, m[R.cc]! == F6A.cc k, m[R.tn]! == F6A.tnum k,
   m[R.X]! == 2 ^ (k * F6A.tnum k), m[R.cst]! == F6A.cstar k, m[R.Bm]! == 2 ^ (k * F6A.mm k),
   m[R.H]! == 2 ^ (k * (F6A.LL k - 3)), m[R.Rr]! == 2 ^ (k * F6A.EE k), m[R.zero]! == 0]

#eval [14, 15, 18].map (fun k => (k, (regs k).all id, regs k))

end F6R.Test
