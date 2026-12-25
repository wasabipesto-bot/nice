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
70 entries, the two ends of `x = m − 2` at each exponent -/
def exc (i : Nat) : List (Nat × Nat × Nat × Nat) :=
  cond (Nat.beq i 23) [(25165822, 1, 514, 2562), (25165822, 0, 510, 2558)] (
  cond (Nat.beq i 24) [(50331646, 1, 514, 3586), (50331646, 0, 510, 3582)] (
  cond (Nat.beq i 25) [(100663294, 1, 1048572, 1048584), (100663294, 0, 1048568, 1048580)] (
  cond (Nat.beq i 26) [(201326590, 1, 2097148, 2097160), (201326590, 0, 2097144, 2097156)] (
  cond (Nat.beq i 27) [(402653182, 1, 4194300, 4194312), (402653182, 0, 4194296, 4194308)] (
  cond (Nat.beq i 28) [(805306366, 1, 8388604, 8388616), (805306366, 0, 8388600, 8388612)] (
  cond (Nat.beq i 29) [(1610612734, 1, 16777212, 16777224), (1610612734, 0, 16777208, 16777220)] (
  cond (Nat.beq i 30) [(3221225470, 1, 33554428, 33554440), (3221225470, 0, 33554424, 33554436)] (
  cond (Nat.beq i 31) [(6442450942, 1, 67108860, 67108872), (6442450942, 0, 67108856, 67108868)] (
  cond (Nat.beq i 32) [(12884901886, 1, 134217724, 134217736), (12884901886, 0, 134217720, 134217732)] (
  cond (Nat.beq i 33) [(25769803774, 1, 268435452, 268435464), (25769803774, 0, 268435448, 268435460)] (
  cond (Nat.beq i 34) [(51539607550, 1, 536870908, 536870920), (51539607550, 0, 536870904, 536870916)] (
  cond (Nat.beq i 35) [(103079215102, 1, 1073741820, 1073741832), (103079215102, 0, 1073741816, 1073741828)] (
  cond (Nat.beq i 36) [(206158430206, 1, 2147483644, 2147483656), (206158430206, 0, 2147483640, 2147483652)] (
  cond (Nat.beq i 37) [(412316860414, 1, 4294967292, 4294967304), (412316860414, 0, 4294967288, 4294967300)] (
  cond (Nat.beq i 38) [(824633720830, 1, 8589934588, 8589934600), (824633720830, 0, 8589934584, 8589934596)] (
  cond (Nat.beq i 39) [(1649267441662, 1, 17179869180, 17179869192), (1649267441662, 0, 17179869176, 17179869188)] (
  cond (Nat.beq i 40) [(3298534883326, 1, 34359738364, 34359738376), (3298534883326, 0, 34359738360, 34359738372)] (
  cond (Nat.beq i 41) [(6597069766654, 1, 68719476732, 68719476744), (6597069766654, 0, 68719476728, 68719476740)] (
  cond (Nat.beq i 42) [(13194139533310, 1, 137438953468, 137438953480), (13194139533310, 0, 137438953464, 137438953476)] (
  cond (Nat.beq i 43) [(26388279066622, 1, 274877906940, 274877906952), (26388279066622, 0, 274877906936, 274877906948)] (
  cond (Nat.beq i 44) [(52776558133246, 1, 549755813884, 549755813896), (52776558133246, 0, 549755813880, 549755813892)] (
  cond (Nat.beq i 45) [(105553116266494, 1, 1099511627772, 1099511627784), (105553116266494, 0, 1099511627768, 1099511627780)] (
  cond (Nat.beq i 46) [(211106232532990, 1, 2199023255548, 2199023255560), (211106232532990, 0, 2199023255544, 2199023255556)] (
  cond (Nat.beq i 47) [(422212465065982, 1, 4398046511100, 4398046511112), (422212465065982, 0, 4398046511096, 4398046511108)] (
  cond (Nat.beq i 48) [(844424930131966, 1, 8796093022204, 8796093022216), (844424930131966, 0, 8796093022200, 8796093022212)] (
  cond (Nat.beq i 49) [(1688849860263934, 1, 17592186044412, 17592186044424), (1688849860263934, 0, 17592186044408, 17592186044420)] (
  cond (Nat.beq i 50) [(3377699720527870, 1, 35184372088828, 35184372088840), (3377699720527870, 0, 35184372088824, 35184372088836)] (
  cond (Nat.beq i 51) [(6755399441055742, 1, 70368744177660, 70368744177672), (6755399441055742, 0, 70368744177656, 70368744177668)] (
  cond (Nat.beq i 52) [(13510798882111486, 1, 140737488355324, 140737488355336), (13510798882111486, 0, 140737488355320, 140737488355332)] (
  cond (Nat.beq i 53) [(27021597764222974, 1, 281474976710652, 281474976710664), (27021597764222974, 0, 281474976710648, 281474976710660)] (
  cond (Nat.beq i 54) [(54043195528445950, 1, 562949953421308, 562949953421320), (54043195528445950, 0, 562949953421304, 562949953421316)] (
  cond (Nat.beq i 55) [(108086391056891902, 1, 1125899906842620, 1125899906842632), (108086391056891902, 0, 1125899906842616, 1125899906842628)] (
  cond (Nat.beq i 56) [(216172782113783806, 1, 2251799813685244, 2251799813685256), (216172782113783806, 0, 2251799813685240, 2251799813685252)] (
  cond (Nat.beq i 57) [(432345564227567614, 1, 4503599627370492, 4503599627370504), (432345564227567614, 0, 4503599627370488, 4503599627370500)] (
  [])))))))))))))))))))))))))))))))))))

/-- a cube position and a square address with equal labels in the window `E`: `(i, x, side, p, a)`.
The frozen table: 3 entries -/
def exs : List (Nat × Nat × Nat × Nat × Nat) :=
  [(38, 811488849639, 1, 67580959659, 30807559587),
   (45, 82476516954393, 1, 8776061541440, 41702958744),
   (48, 610242098286873, 0, 1176905202811, 3614384081423)]

/-- the RETAINED ends: a cube position and a square address with equal labels in the window `E′`:
`(i, x, side, p, a)`. The frozen table: 18 entries -/
def ret : List (Nat × Nat × Nat × Nat × Nat) :=
  [(25, 42020583, 1, 11185494, 1551747),
   (25, 42020583, 0, 11348318, 6821804),
   (27, 259969305, 0, 45373541, 24999727),
   (28, 259969305, 0, 88778358, 34994884),
   (31, 6182481639, 1, 746631209, 537797038),
   (31, 6182481639, 0, 734415702, 732992245),
   (32, 12624932583, 1, 1451014721, 1416831902),
   (32, 259969305, 1, 1494495879, 146010931),
   (33, 12624932583, 1, 2923994430, 2140408033),
   (36, 13144871193, 1, 22902919549, 3736469231),
   (36, 13144871193, 0, 22660545365, 4873055022),
   (37, 399171989223, 1, 41477768739, 46148478933),
   (38, 811488849639, 0, 94761502775, 4427157322),
   (38, 13144871193, 0, 91025642203, 94166790684),
   (39, 13144871193, 1, 189488822896, 119401274124),
   (41, 3311679754521, 1, 746130683796, 497751401824),
   (43, 3311679754521, 1, 2646499748508, 2723949302947),
   (46, 23076599312103, 0, 24014431550379, 14712259147824)]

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
