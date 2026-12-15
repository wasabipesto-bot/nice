import F6R.Spec

/-!
# The Horner blocks at inputs of the theorem, with stand-ins for the huge cells: `lake env lean Tests25b.lean`
A run of the Horner loop at k = 25 would take about an hour in the interpreter (9,748 passes on a number that
grows to 156 M bits). The blocks `bHorner0`, `bHornerBody`, `bLast` do not depend on the values of `Bm`, `H`,
`Rr`, `cst` except through the formulas they compute, so they are run here on the real parameters of
k = 25, 29, 33 and of **k = 37, 38, 39, 41, 42, 43, 45** with small stand-ins Bm = 1000003, H = 3, Rr = 50,
c = 11 (junk 7777 in every other cell), against the closed forms:
* after `bHorner0`: S = h + p·T₀, n1 = N1, d3 = 3D², i = s − 1;
* after 60 passes of `bHornerBody`: S = Σ_{ι ≤ 60} (HH ι + p·TT ι)·Bm^(60 − ι), n1 = N1 + 60·3D², i = s − 61;
* `bLast` from S = 12345: cell 0 = c·p²·H + (Rr − 1)/p + (12345·Bm + z + p·T_s).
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

def iterA (body : List Op) : ℕ → Array ℕ → Array ℕ
  | 0, m => m
  | n + 1, m => iterA body n (opsA body m)

def blocksAt (k : ℕ) : ℕ × Bool × Bool × Bool × ℕ :=
  let Bm := 1000003
  let base := fParams k ++ [(R.X, 1), (R.cst, 11), (R.Bm, Bm), (R.H, 3), (R.Rr, 50)]
  let m15 := opsA bHorner0 (arr base 7777)
  let ok15 := holdsA [(R.S, F6A.hh k + F6A.pp k * F6A.TT k 0), (R.n1, N1 k), (R.d3, 3 * F6A.DD k ^ 2),
    (R.i, F6A.ss k - 1)] m15
  let m60 := iterA bHornerBody 60 m15
  let s60 := (List.range 61).foldl (fun a ι => a + (F6A.HH k ι + F6A.pp k * F6A.TT k ι) * Bm ^ (60 - ι)) 0
  let ok60 := holdsA [(R.S, s60), (R.n1, N1 k + 60 * (3 * F6A.DD k ^ 2)), (R.i, F6A.ss k - 61)] m60
  let m17 := opsA bLast (m15.set! R.S 12345)
  let okL := m17[0]! == 11 * F6A.pp k ^ 2 * 3 + (50 - 1) / F6A.pp k
    + (12345 * Bm + (F6A.zz k + F6A.pp k * F6A.TT k (F6A.ss k)))
  (k, ok15, ok60, okL, F6A.ss k)

#eval [25, 29, 33, 37, 38, 39, 41, 42, 43, 45].map blocksAt

end F6R.Test
