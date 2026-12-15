import F6R.Spec

/-!
# Split runs for larger k (not part of the library): `lake env lean Tests25.lean`
A full run is feasible only for k ≤ 19, and the admissible k ≤ 19 with `ss k ≥ 1` are 14, 15, 18, 19: none is
≡ 1 (mod 4) (13, 17, 21 have s = 0; 25 is the first). So:
* `part1 k`: segments 0–7 (constants, LOG, parameters, X, CSTAR) from the real initial memory `[2^k]`; the facts
  of stages 0–7, and the cell `cst` after the scan against the definition of c* (c⁵ ≤ X < (c+1)⁵, c ≤ 2^k).
  Cheap for every k: run for k = 25, 29, 33 and **for inputs of the theorem: k = 37, 39, 41, 43, 45**.
* `part2 k`: segments 14–16 (the three Horner segments and the output) from the memory of stage 14 built from
  the definitions (`facts k 14`), with junk in every other cell; the facts of stages 15, 16, 17 (cell 0 =
  `F6A.root k`). Run for k = 25 (the first admissible k ≡ 1 mod 4 with s ≥ 1).
The power loops (segments 8–13) between the two parts are the generic `pow_iter` (proved).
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

def arr (l : List (ℕ × ℕ)) (junk : ℕ) : Array ℕ :=
  l.foldl (fun a rv => a.set! rv.1 rv.2) (Array.replicate R.top junk)

def runSegs (k : ℕ) (from_ to_ : ℕ) (m0 : Array ℕ) : Array ℕ × List Bool × List ℕ :=
  ((List.range (to_ - from_)).map (· + from_)).foldl
    (fun (st : Array ℕ × List Bool × List ℕ) i =>
      let (m, out, ns) := st
      match segs.getD i (.ops []) with
      | .ops l => (opsA l m, out ++ [holdsA (facts k i) m], ns)
      | .loop x body =>
        let (m', n) := loopA x body m 0
        (m', out ++ [holdsA (facts k i) m], ns ++ [n]))
    (m0, [], [])

/-- segments 0–7: (all ok, stage results 0..7, c* characterised, passes) -/
def part1 (k : ℕ) : ℕ × Bool × List Bool × Bool × List ℕ :=
  let m0 : Array ℕ := (Array.replicate R.top 0).set! 0 (2 ^ k)
  let r := runSegs k 0 8 m0
  let c := r.1[R.cst]!
  let X := 2 ^ (k * F6A.tnum k)
  let ok := decide (c ^ 5 ≤ X ∧ X < (c + 1) ^ 5 ∧ c ≤ 2 ^ k) && holdsA (fParams k ++ [(R.X, X)]) r.1
  (k, r.2.1.all id && ok, r.2.1, ok, r.2.2)

/-- segments 14–16 from the stage-14 memory with junk elsewhere: (all ok, stages 14..17, passes, s) -/
def part2 (k : ℕ) : ℕ × Bool × List Bool × List ℕ × ℕ :=
  let m14 := arr (facts k 14) 7777
  let r := runSegs k 14 17 m14
  let out := r.2.1 ++ [holdsA (facts k 17) r.1]
  (k, out.all id, out, r.2.2, F6A.ss k)

#eval [25, 29, 33, 37, 39, 41, 43, 45].map part1
#eval part2 14
#eval part2 25

end F6R.Test
