import R13Chk

/-!
# Round 14, the checker of the finite part of `c12_41` (base 3·2^i + 1, 23 ≤ i ≤ 57): `R14Chk`

SKETCH FILE AND FROZEN DEFINITIONS (`F12S/DESIGN-ROUND14.md` Part 3). It imports only round 13's checker `R13Chk`
(core Lean, no Mathlib), so that the kernel runs (`R14Run*`) need neither Mathlib nor the shared lock. No theorem,
no `sorry`. No leg changes a definition of this file. It is part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.

The written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD) §4.3. `m = 3·2^i`, `E = ⌈.084m⌉`, `E′ = ⌈.116m⌉`.

What is taken from `R13K` unchanged (all general in `m` and in the window length): the labels `labC`, `labCn`,
`labS`, `labSn`; the untrusted searches `findHi`, `findLo` with `invM`; `excOK` (two cube positions with equal
labels); `twoPart`, `rootAux`. The raw `Nat.*` functions and hand-written recursors are explained there.

What is new here:
* `E`, `E'`: the two window lengths of TD.
* `exc`: for the ends on which the search finds nothing in the window `E` and two cube positions with equal labels
  exist (the two ends of `x = m − 2` at every exponent), these positions, as in round 13.
* `exs`, `ret`, `sqOK`: a cube position `p` and a square address `a` with equal labels, given explicitly:
  `exs` in the window `E` (three ends that the 1,024 positions of the search miss), `ret` in the longer window
  `E′` for the RETAINED ends (TD §4.3, "retained set"): 18 ends of digits `3y` whose end may be longer than `E`.
  Entries are `(i, x, side, p, a)`, `side = 1` high (cube position `p`, `2 ≤ p ≤ E − 5`, address `1 ≤ a ≤ E − 4`),
  `side = 0` low (cube position `−p`, `1 ≤ p ≤ E`, address `3 ≤ a ≤ E − 2`); the ranges are those of the package's
  windows (round 12's `seg_high`, `seg_low`).
* `endsOK`: each end of the digit is shorter than `E`, or it is retained and shorter than `E′`.
* `chkCT`, `chkT`, `chkJ`, `chkU`: the enumeration of TD §4.3 as in round 13, for `m = 3·2^i`: every odd `y` with
  `c·y³ ≡ T (mod m)`, `h·y < m` (and `3 ∤ y` for `h = 1, 2`) must pass `endsOK`; there is no excepted digit.
  `chkJ`: TD (5), `c = j/gcd(j, 3)`, `|t| ≤ 83` for `h = 1, 2` and `c = 9j`, `|t| ≤ 31` for `h = 3`;
  `chkU`: TD (6), `18y³ ≡ t′`, `t′ = 12u − 443994` (`t′ ≡ 2 mod 4`, `3 | t′`, `|t′| < 444000`), used for `i ≤ 24`.

All tables are data written by `F12S/design14-work/mkruns14.py` from the result of `gen14.py`; the kernel
re-checks every entry it uses.
-/

namespace R14K

/-- `E = ⌈.084m⌉ = ⌊(84m + 999)/1000⌋` -/
def E (m : Nat) : Nat := Nat.div (Nat.add (Nat.mul 84 m) 999) 1000

/-- `E′ = ⌈.116m⌉ = ⌊(116m + 999)/1000⌋` -/
def E' (m : Nat) : Nat := Nat.div (Nat.add (Nat.mul 116 m) 999) 1000

/-- two cube positions with equal labels in the window `E`: `(x, side, p, q)` as in `R13K.exc`
(`side = 1`: `2 ≤ p < q ≤ E − 5`; `side = 0`: positions `−p`, `−q`, `1 ≤ p < q ≤ E`). The frozen table:
@@NEXC@@ entries, the two ends of `x = m − 2` at each exponent -/
def exc (i : Nat) : List (Nat × Nat × Nat × Nat) :=
@@EXC@@

/-- a cube position and a square address with equal labels in the window `E`: `(i, x, side, p, a)`.
The frozen table: @@NEXS@@ entries -/
def exs : List (Nat × Nat × Nat × Nat × Nat) :=
  [@@EXS@@]

/-- the RETAINED ends: a cube position and a square address with equal labels in the window `E′`:
`(i, x, side, p, a)`. The frozen table: @@NRET@@ entries -/
def ret : List (Nat × Nat × Nat × Nat × Nat) :=
  [@@RET@@]

/-- some entry of the list proves that the end `side` of `x` at the exponent `i` is shorter than `E` (the
argument `E` is the window length: `E m` for `exs`, `E' m` for `ret`) -/
def sqOK (i m x E side : Nat) : List (Nat × Nat × Nat × Nat × Nat) → Bool
  | [] => false
  | (i', x', sd, p, a) :: rest =>
    or (and (Nat.beq i' i) (and (Nat.beq x' x) (and (Nat.beq sd side)
        (cond (Nat.beq side 1)
          (and (Nat.ble 2 p) (and (Nat.ble (Nat.add p 5) E) (and (Nat.ble 1 a) (and (Nat.ble (Nat.add a 4) E)
            (Nat.beq (R13K.labS m x a) (R13K.labC m x p))))))
          (and (Nat.ble 1 p) (and (Nat.ble p E) (and (Nat.ble 3 a) (and (Nat.ble (Nat.add a 2) E)
            (Nat.beq (R13K.labSn m x a) (R13K.labCn m x p))))))))))
      (sqOK i m x E side rest)

/-- each end of the digit `x` is shorter than `E m`, or it is in `ret` and shorter than `E' m` -/
def endsOK (i m x : Nat) : Bool :=
  let s := Nat.mod (Nat.mul x x) m
  let g := Nat.gcd s m
  let iv := R13K.invM (Nat.div s g) (Nat.div m g)
  and (or (R13K.findHi m x (E m) (Nat.div (Nat.mul x x) m) s g (Nat.div m g) iv 1024 x)
        (or (R13K.excOK m x (E m) 1 (exc i)) (or (sqOK i m x (E m) 1 exs) (sqOK i m x (E' m) 1 ret))))
      (or (R13K.findLo m x (E m) (Nat.div (Nat.mul x x) m) s g (Nat.div m g) iv 1024 (Nat.add x 1))
        (or (R13K.excOK m x (E m) 0 (exc i)) (or (sqOK i m x (E m) 0 exs) (sqOK i m x (E' m) 0 ret))))

/-- the lifts `y = r + j·P`, `j = j₀, …, j₀ + fuel − 1`: each digit `x = h·y < m` with `c·y³ ≡ T (mod m)` (and
`3 ∤ y` unless `h = 3`) passes `endsOK` -/
def lifts (i m h c T P r fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ ih j =>
      let y := Nat.add r (Nat.mul j P)
      and (cond (and (Nat.blt (Nat.mul h y) m)
              (and (Nat.beq (Nat.mod (Nat.mul c (Nat.mul (Nat.mul y y) y)) m) T)
                (or (Nat.beq h 3) (not (Nat.beq (Nat.mod y 3) 0)))))
            (endsOK i m (Nat.mul h y)) true)
        (ih (Nat.add j 1))) fuel

/-- all digits `x = h·y`, `y` odd, with `c·y³ ≡ T (mod 3·2^i)`; `f` is the 2-part of `c`, `P = 2^i/f`, the odd
cube root modulo `P` is found by `R13K.rootAux` and then CHECKED; the lifts are `j = 0, …, ⌊3f/h⌋` -/
def chkCT (i h c T : Nat) : Bool :=
  let f := R13K.twoPart 16 c
  cond (or (not (Nat.beq (Nat.mod T f) 0))
          (or (Nat.beq (Nat.mod (Nat.div T f) 2) 0) (not (Nat.beq (Nat.mod T (Nat.gcd 3 c)) 0))))
    true
    (let P := Nat.div (Nat.pow 2 i) f
     let r := Nat.mod (R13K.rootAux (Nat.div c f) (Nat.div T f) (Nat.sub i 1) 2 1) P
     and (Nat.beq (Nat.mod (Nat.mul (Nat.div c f) (Nat.mul (Nat.mul r r) r)) P) (Nat.mod (Nat.div T f) P))
       (and (Nat.beq (Nat.mod r 2) 1)
         (lifts i (Nat.mul 3 (Nat.pow 2 i)) h c T P r (Nat.add (Nat.div (Nat.mul 3 f) h) 1) 0)))

/-- `t = τ − B` for `τ = τ₀, …, τ₀ + fuel − 1`, as the residue `T = (m + τ − B) mod m` -/
def chkT (i h c B fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ ih τ =>
      and (chkCT i h c (Nat.mod (Nat.sub (Nat.add (Nat.mul 3 (Nat.pow 2 i)) τ) B) (Nat.mul 3 (Nat.pow 2 i))))
        (ih (Nat.add τ 1))) fuel

/-- TD (5) for the grid indices `j = j₀, …, j₀ + fuel − 1` of the row `h` (`x = h·y`): `c = N = j/gcd(j, 3)` and
`|t| ≤ 83` for `h = 1, 2`; `N = j`, `c = 9N`, `|t| ≤ 31` for `h = 3` -/
def chkJ (i h fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ ih j =>
      and (cond (Nat.beq h 3) (chkT i 3 (Nat.mul 9 j) 31 63 0) (chkT i h (Nat.div j (Nat.gcd j 3)) 83 167 0))
        (ih (Nat.add j 1))) fuel

/-- TD (6): `18y³ ≡ t′ (mod m)` with `t′ = 12u − 443994`, `u = u₀, …, u₀ + fuel − 1` (all `t′ ≡ 6 (mod 12)`
with `|t′| < 444000` are `u = 0, …, 73999`) -/
def chkU (i fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ ih u =>
      and (chkCT i 3 18 (Nat.mod (Nat.sub (Nat.add (Nat.mul 3 (Nat.pow 2 i)) (Nat.mul 12 u)) 443994)
            (Nat.mul 3 (Nat.pow 2 i))))
        (ih (Nat.add u 1))) fuel

end R14K
