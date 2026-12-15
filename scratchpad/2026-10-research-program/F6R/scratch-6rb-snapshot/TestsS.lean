import F6R.Spec

/-!
# Tests of the stage facts (not part of the library): `lake env lean TestsS.lean`
On real runs (k = 14, 15, 18, 19): before every segment `i` the memory has every fact of `facts k i`, and after
the last one `facts k 17` (cell 0 = `F6A.root k`). Also the pass counts of the loops against the statements
(k, jj, tnum, cstar, mm, LL - 3, ss, ss - 1).
-/

namespace F6R.Test

open Niceness F6R

def opA (m : Array ℕ) : Op → Array ℕ
  | .const d v => m.set! d v
  | .add d x y => m.set! d (m[x]! + m[y]!)
  | .sub d x y => m.set! d (m[x]! - m[y]!)
  | .mul d x y => m.set! d (m[x]! * m[y]!)
  | .div d x y => m.set! d (m[x]! / m[y]!)
  | .mod d x y => m.set! d (m[x]! % m[y]!)

def opsA (l : List Op) (m : Array ℕ) : Array ℕ := l.foldl opA m

partial def loopA (x : ℕ) (body : List Op) (m : Array ℕ) (n : ℕ) : Array ℕ × ℕ :=
  if m[x]! = 0 then (m, n) else loopA x body (opsA body m) (n + 1)

def holdsA (L : List (ℕ × ℕ)) (m : Array ℕ) : Bool := L.all (fun rv => m[rv.1]! == rv.2)

/-- (all stages ok, per-stage results, pass counts of the loops) -/
def stages (k : ℕ) : Bool × List Bool × List ℕ :=
  let m0 : Array ℕ := (Array.replicate R.top 0).set! 0 (2 ^ k)
  let res := (List.range 17).foldl
    (fun (st : Array ℕ × List Bool × List ℕ) i =>
      let (m, out, ns) := st
      match segs.getD i (.ops []) with
      | .ops l => (opsA l m, out ++ [holdsA (facts k i) m], ns)
      | .loop x body =>
        let (m', n) := loopA x body m 0
        (m', out ++ [holdsA (facts k i) m], ns ++ [n]))
    (m0, [], [])
  let out := res.2.1 ++ [holdsA (facts k 17) res.1]
  (out.all id, out, res.2.2)

def passes (k : ℕ) : List ℕ :=
  [k, F6A.jj k, F6A.tnum k, F6A.cstar k, F6A.mm k, F6A.LL k - 3, F6A.ss k, F6A.ss k - 1]

#eval [14, 15, 18].map (fun k => (k, stages k, (stages k).2.2 == passes k))
#eval (fun k => (k, (stages k).1, (stages k).2.2 == passes k)) 19
-- control: a wrong fact is seen (stage 5 with `aa` replaced by `aa + 1` must fail)
#eval holdsA [(R.b, 2 ^ 14 + 1)] ((Array.replicate R.top 0).set! 0 (2 ^ 14))

end F6R.Test
