import F6R.Width

/-!
# Tests of the width analysis (not part of the library): `lake env lean TestsW.lean`
1. the numerals: the maps `wAt i`, the coefficients `kap i`, `K0`;
2. stability of every loop map, destinations below `R.top` (by `decide`, as the proofs will do it);
3. on real runs (k = 14, 15, 18): at every segment boundary every cell has at most `wAt[i][r] * U k` bits, the
   accumulators have at most `U k` bits at every loop head, and the measured cost of every segment is at most
   `kap i * U k` (straight) resp. `passes * kap i * U k + 1` (loop); total cost against `K0 * k * b^2`.
-/

namespace F6R.Test

open Niceness F6R

def bitsF (n : ℕ) : ℕ := if n = 0 then 0 else Nat.log2 n + 1

def opA (m : Array ℕ) : Op → Array ℕ × ℕ
  | .const d v => (m.set! d v, 1 + bitsF v)
  | .add d x y => let r := m[x]! + m[y]!; (m.set! d r, 1 + bitsF m[x]! + bitsF m[y]! + bitsF r)
  | .sub d x y => let r := m[x]! - m[y]!; (m.set! d r, 1 + bitsF m[x]! + bitsF m[y]! + bitsF r)
  | .mul d x y => let r := m[x]! * m[y]!; (m.set! d r, 1 + bitsF m[x]! + bitsF m[y]! + bitsF r)
  | .div d x y => let r := m[x]! / m[y]!; (m.set! d r, 1 + bitsF m[x]! + bitsF m[y]! + bitsF r)
  | .mod d x y => let r := m[x]! % m[y]!; (m.set! d r, 1 + bitsF m[x]! + bitsF m[y]! + bitsF r)

def opsA (l : List Op) (m : Array ℕ) : Array ℕ × ℕ :=
  l.foldl (fun (mc : Array ℕ × ℕ) o => let (m', c) := opA mc.1 o; (m', mc.2 + c)) (m, 0)

/-- a loop: (memory, cost, passes, largest bit length of an accumulator at a head) -/
partial def loopA (x : ℕ) (body : List Op) (acc : List ℕ) (m : Array ℕ) (c n mx : ℕ) :
    Array ℕ × ℕ × ℕ × ℕ :=
  let mx := acc.foldl (fun a r => max a (bitsF m[r]!)) mx
  if m[x]! = 0 then (m, c + 1, n, mx)
  else
    let (m', c') := opsA body m
    loopA x body acc m' (c + (1 + bitsF m[x]!) + c' + 1) (n + 1) mx

/-- per segment: (index, WB at entry ok, cost ok, accumulators ok, passes, cost) -/
def chain (k : ℕ) : List (ℕ × Bool × Bool × Bool × ℕ × ℕ) × ℕ × Bool :=
  let u := U k
  let wb (i : ℕ) (m : Array ℕ) : Bool :=
    (List.range R.top).all (fun r => decide (bitsF m[r]! ≤ (wAt i).getD r 0 * u))
  let m0 : Array ℕ := (Array.replicate R.top 0).set! 0 (2 ^ k)
  let res := (List.range 17).foldl
    (fun (st : Array ℕ × List (ℕ × Bool × Bool × Bool × ℕ × ℕ) × ℕ) i =>
      let (m, out, tot) := st
      match segs.getD i (.ops []) with
      | .ops l =>
        let (m', c) := opsA l m
        (m', out ++ [(i, wb i m, decide (c ≤ kap i * u + 1), true, 0, c)], tot + c)
      | .loop x body =>
        let (m', c, n, mx) := loopA x body (accs.getD i []) m 0 0 0
        (m', out ++ [(i, wb i m, decide (c ≤ n * (kap i * u) + 1), decide (mx ≤ u), n, c)], tot + c))
    (m0, [], 0)
  (res.2.1, res.2.2, wb 17 res.1 && decide (res.2.2 ≤ K0 * k * 2 ^ k * 2 ^ k))

#eval (List.range 18).map (fun i => (i, wAt i))
#eval (List.range 17).map kap
#eval K0

-- stability and destinations, by `decide`
example : wStable bLogBody [R.k] (wAt 2) = true := by decide +kernel
example : wStable (bPowBody R.p2 R.c2) [R.p2] (wAt 4) = true := by decide +kernel
example : wStable (bPowBody R.X R.b) [R.X] (wAt 6) = true := by decide +kernel
example : wStable bCstarBody [R.cst] (wAt 8) = true := by decide +kernel
example : wStable (bPowBody R.Bm R.b) [R.Bm] (wAt 10) = true := by decide +kernel
example : wStable (bPowBody R.H R.b) [R.H] (wAt 12) = true := by decide +kernel
example : wStable (bPowBody R.Rr R.Bm) [R.Rr] (wAt 14) = true := by decide +kernel
example : wStable bHornerBody [R.S, R.n1] (wAt 16) = true := by decide +kernel
example : destsBelow bParams R.top = true := by decide +kernel
example : destsBelow bHornerBody R.top = true := by decide +kernel
example : K0 = K0 := rfl

#eval chain 14
#eval chain 15
#eval (chain 18).2

end F6R.Test
