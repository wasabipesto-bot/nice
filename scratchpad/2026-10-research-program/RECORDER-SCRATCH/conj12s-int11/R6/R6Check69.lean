import R6Enc

/-!
# Round 6, leg 10: the row checker of the field `c12_69` (builder D), Mathlib-free

`check69 r tx ty = true` (with `tabOK tx`, `tabOK ty`, `sqOK`, `ppOK`, `clsOK`) implies `(decode r).OK r.surv`
(`R6Check69Sound.lean`). Everything is `Nat`; the encoded row `Row69` is produced by `gen/gen69.py`.

Kernel discipline (measured in the evaluator pilot, `e0-work/NOTES-E0.md`): explicit `Nat.*` applications; every
value that is used more than once is first forced to a literal (`forceN`, `forceQ`): the kernel does not share
equal unevaluated subterms, and a value used twice at every level of a nesting is evaluated exponentially often.
A maximum is written `a + (b - a)` so that the heavy argument `b` occurs once.

Scales: `D = 2^64` (`Enc.D`). A row's rationals are numerators over `D` (`S`, `b₀`, `μ`, `θ`, `B`, `C`, `H_q`,
the tail bound, the certificates `iZ ≥ D/√Z₀`, `A1 ≥ D·Z₀^(-1/4)`, `V3 ≥ D·(I³/(4Z₀²))^(1/6)`,
`cP ≥ D·((L²+N²)/Z₀)^(1/4)`), except `Ulo = ua/512` and the logarithms `a/256`.
-/

namespace F12S.R6.C69

open F12S.R6.Enc

/-! ## Kernel helpers -/

/-- force `n` to a literal before it is used several times -/
def forceN {α : Type} (n : Nat) (k : Nat → α) : α :=
  match n with
  | 0 => k 0
  | m + 1 => k (m + 1)

/-- nonnegative rationals as `(numerator, denominator)` -/
abbrev NQ := Nat × Nat

def forceQ {α : Type} (a : NQ) (k : NQ → α) : α := forceN a.1 fun n => forceN a.2 fun d => k (n, d)

def qadd (a b : NQ) : NQ := (Nat.add (Nat.mul a.1 b.2) (Nat.mul b.1 a.2), Nat.mul a.2 b.2)
def qmul (a b : NQ) : NQ := (Nat.mul a.1 b.1, Nat.mul a.2 b.2)
/-- truncated difference `max 0 (a - b)` -/
def qsub (a b : NQ) : NQ := (Nat.sub (Nat.mul a.1 b.2) (Nat.mul b.1 a.2), Nat.mul a.2 b.2)
def qle (a b : NQ) : Bool := Nat.ble (Nat.mul a.1 b.2) (Nat.mul b.1 a.2)
def qlt (a b : NQ) : Bool := Nat.blt (Nat.mul a.1 b.2) (Nat.mul b.1 a.2)
def qmax (a b : NQ) : NQ := cond (qle a b) b a

/-- `l[i]` (0-based), `0` outside -/
def nthN : List Nat → Nat → Nat
  | [], _ => 0
  | a :: _, 0 => a
  | _ :: l, i + 1 => nthN l i
def nthL : List (List Nat) → Nat → List Nat
  | [], _ => []
  | a :: _, 0 => a
  | _ :: l, i + 1 => nthL l i

/-- unpack `n` fields of `W` bits (lowest first) from a packed literal; the remaining packed value is forced to a
literal at every step (otherwise the chain of shifts is re-evaluated at every element) -/
def unpack (W : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | n + 1, p => forceN p fun p =>
      Nat.land p (Nat.sub (Nat.shiftLeft 1 W) 1) :: unpack W n (Nat.shiftRight p W)

/-- a long list as chunks `(count, packed literal)` of at most 64 fields (so that no step shifts a long literal) -/
def unpackL (W : Nat) : List (Nat × Nat) → List Nat
  | [] => []
  | c :: cs => List.append (unpack W c.1 c.2) (unpackL W cs)

def sumL : List Nat → Nat
  | [] => 0
  | a :: l => Nat.add a (sumL l)

/-- `Σ_k f (a_k) (b_k)` over the common length -/
def dotL : List Nat → List Nat → Nat
  | a :: l, b :: m => Nat.add (Nat.mul a b) (dotL l m)
  | _, _ => 0

/-- `Σ_{k < K} a_k b_k c_k` -/
def dot3 : Nat → List Nat → List Nat → List Nat → Nat
  | K + 1, a :: l, b :: m, c :: n => Nat.add (Nat.mul (Nat.mul a b) c) (dot3 K l m n)
  | _, _, _, _ => 0

/-- `Σ_{k < K} 2 a_k b_k (c_k e - s)₊` (the chord sums; `e` a certificate, `s` the subtracted constant) -/
def chordSum : Nat → List Nat → List Nat → List Nat → Nat → Nat → Nat
  | K + 1, a :: l, b :: m, c :: n, e, s =>
      Nat.add (Nat.mul (Nat.mul (Nat.mul 2 a) b) (Nat.sub (Nat.mul c e) s)) (chordSum K l m n e s)
  | _, _, _, _, _, _ => 0

/-- `Σ_j x_j (q_j e - s)₊` over the common length (the axis sums) -/
def axSum : List Nat → List Nat → Nat → Nat → Nat
  | a :: l, q :: m, e, s => Nat.add (Nat.mul a (Nat.sub (Nat.mul q e) s)) (axSum l m e s)
  | _, _, _, _ => 0

/-- every element of the `i`-th block of `32` is at most `bm_i` (blocks from the start of the list) -/
def blkOK : Nat → List Nat → List Nat → Bool
  | _, _, [] => true
  | _, [], _ :: _ => false
  | c, b :: bs, a :: l =>
      and (Nat.ble a b) (cond (Nat.beq c 1) (blkOK 32 bs l) (blkOK (Nat.sub c 1) (b :: bs) l))

def dropN : Nat → List Nat → List Nat
  | 0, l => l
  | _ + 1, [] => []
  | n + 1, _ :: l => dropN n l

def lenN {α : Type} : List α → Nat
  | [] => 0
  | _ :: l => Nat.add 1 (lenN l)

/-! ## Shared data: square roots, prime powers -/

/-- `sqOK sq`: `sq` has 4096 entries and `sq_j ^ 2 ≥ j · D²` (j = 1 … 4096) -/
def sqOKAux : Nat → List Nat → Bool
  | _, [] => true
  | j, a :: l => and (Nat.ble (Nat.mul j (Nat.mul D D)) (Nat.mul a a)) (sqOKAux (Nat.add j 1) l)
def sqOK (sq : List Nat) : Bool := and (Nat.beq (lenN sq) 4096) (sqOKAux 1 sq)
def sq64OK (sq : List Nat) : Bool := and (Nat.beq (lenN sq) 64) (sqOKAux 1 sq)

/-! ## Coefficient tables -/

/-- one coefficient table: `xs_j ≥ |coef (wn/wd) (hn/hd) j|` (grid `D`) for `j = 1 … 4096`, the strided lists
`st_s = [x_{ks}]_{k=1..64}` (s = 1 … 32), the block maxima of `x` and of `√j·x` over the blocks
`[33 + 32b, 64 + 32b]` (b = 0 … 126), and the sums the rows use -/
structure Tab69 where
  wn : Nat
  wd : Nat
  hn : Nat
  hd : Nat
  xs : List Nat
  st : List (List Nat)
  bm : List Nat
  bms : List Nat
  sx : Nat
  sxq : Nat
  sx33 : Nat
  sbm : Nat
  sbms : Nat

/-- `x_j · D ≥ coefU j` (so `x_j / D ≥ coefU j / D² ≥ |coef j|`) for the listed `j, j+1, …` -/
def colOK (wn wd hn hd : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | j, a :: l => and (Nat.ble (coefU wn wd hn hd j) (Nat.mul a D)) (colOK wn wd hn hd (Nat.add j 1) l)

/-- stride `s`: entries `k s`, `k = 1, 2, …` -/
def strOK (wn wd hn hd s : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | k, a :: l =>
      and (Nat.ble (coefU wn wd hn hd (Nat.mul k s)) (Nat.mul a D)) (strOK wn wd hn hd s (Nat.add k 1) l)

def stridesOK (wn wd hn hd : Nat) : Nat → List (List Nat) → Bool
  | _, [] => true
  | s, a :: l => and (and (Nat.beq (lenN a) 64) (strOK wn wd hn hd s 1 a)) (stridesOK wn wd hn hd (Nat.add s 1) l)

/-- `Σ_j √j-certificate · x_j` -/
def tabOK (sq : List Nat) (t : Tab69) : Bool :=
  and (and (and (Nat.beq (lenN t.xs) 4096) (colOK t.wn t.wd t.hn t.hd 1 t.xs))
    (and (Nat.beq (lenN t.st) 32) (stridesOK t.wn t.wd t.hn t.hd 1 t.st)))
  (and (and (and (Nat.beq (lenN t.bm) 127) (blkOK 32 t.bm (dropN 32 t.xs)))
          (and (Nat.beq (lenN t.bms) 127) (blkOK 32 t.bms (dropN 32 (zipMul t.xs sq)))))
    (and (and (Nat.beq t.sx (sumL t.xs)) (Nat.beq t.sxq (dotL t.xs sq)))
      (and (Nat.beq t.sx33 (sumL (dropN 32 t.xs)))
        (and (Nat.beq t.sbm (sumL t.bm)) (Nat.beq t.sbms (sumL t.bms))))))
where
  zipMul : List Nat → List Nat → List Nat
    | a :: l, b :: m => Nat.mul a b :: zipMul l m
    | _, _ => []

/-! ## The encoded row -/

/-- one primitive direction `(L, N)`, `N > 0` (it stands for both `(L, N)` and `(L, -N)`) -/
structure Dir69 where
  L : Nat
  N : Nat
  B : Nat
  ua : Nat
  cP : Nat
  cap : Nat

structure Row69 where
  g : Nat
  d : Nat
  Q : Nat
  t : Nat
  wn : Nat
  wd : Nat
  hn : Nat
  hd : Nat
  pn : Nat
  pd : Nat
  cn : Nat
  cd : Nat
  fn : Nat
  fd : Nat
  S : Nat
  b0 : Nat
  mu : Nat
  th : Nat
  tailUb : Nat
  iZ : Nat
  A1 : Nat
  V3 : Nat
  lZ : Nat
  dirs : List Dir69
  /-- the slopes `C` of the directions, packed: `C_i` in bits `[64 i, 64 i + 64)` -/
  Cpk : Nat
  /-- `H_q` for the prime powers of `pp69`, in that order -/
  H : List Nat
  surv : List (Nat × Int)

/-- the directions of a row from the packed per-direction fields, in the canonical order `primAll 32` -/
def mkDirs : List (Nat × Nat) → List Nat → List Nat → List Nat → List Nat → List Dir69
  | p :: ps, b :: bs, u :: us, c :: cs, k :: ks => ⟨p.1, p.2, b, u, c, k⟩ :: mkDirs ps bs us cs ks
  | _, _, _, _, _ => []

/-- the slope of direction number `i` -/
def getC (pk i : Nat) : Nat := Nat.land (Nat.shiftRight pk (Nat.mul 64 i)) 18446744073709551615

def M : Nat := 16000000

def BNn (Q t : Nat) : Nat := Nat.gcd Q t
def eLoN (d Q t : Nat) : Nat := Nat.lcm d (BNn Q t)
def eHiN (g d Q t : Nat) : Nat := Nat.gcd (Nat.mul d (Nat.mul (BNn Q t) (BNn Q t))) (Nat.mul (Nat.mul g Q) t)
def Z0N (r : Row69) : Nat := Nat.div M (eHiN r.g r.d r.Q r.t)

/-! ## N1, N2: rational side conditions and the constants -/

def wq (r : Row69) : NQ := (r.wn, r.wd)
def hq (r : Row69) : NQ := (r.hn, r.hd)
def pq (r : Row69) : NQ := (r.pn, r.pd)
def cq (r : Row69) : NQ := (r.cn, r.cd)
def fq (r : Row69) : NQ := (r.fn, r.fd)

/-- `SideOK` with `α = 1/10 − 2Qf − 9/M` -/
def sideOK (r : Row69) : Bool :=
  let α : NQ := qsub (1, 10) (qadd (qmul (Nat.mul 2 r.Q, 1) (fq r)) (9, M))
  let one : NQ := (1, 1)
  and (and (and (and (Nat.blt 0 r.wd) (Nat.blt 0 r.hd)) (and (Nat.blt 0 r.pd) (and (Nat.blt 0 r.cd) (Nat.blt 0 r.fd))))
        (and (Nat.blt 0 r.Q) (and (Nat.blt 0 r.d) (Nat.blt 0 r.t))))
  (and (and (qlt (2, 1) (qmul (fq r) (M, 1))) (qlt (qadd (qmul (Nat.mul 2 r.Q, 1) (fq r)) (9, M)) (1, 10)))
  (and (and (qlt (qadd (wq r) (hq r)) (Nat.mul r.g 1599995, M)) (Nat.blt 0 r.hn))
  (and (and (qle (hq r) (wq r)) (Nat.blt 0 r.cn))
  (and (and (qle (cq r) (pq r)) (qlt (qadd (wq r) (hq r)) one))
  (and (and (qlt (qadd (pq r) (cq r)) one) (qlt (qmul (fq r) (r.Q, 1)) (1, 20)))
    (qlt (qadd (qmul (r.g, 1) (qadd (qadd (qmul (qsub one (qmul α (r.t, 1))) (1, Nat.mul 2 r.Q))
                (r.t, Nat.mul 2 M)) (qmul (r.t, 1) (fq r)))) (Nat.mul 2 r.g, M))
         (qsub (qsub one (pq r)) (cq r))))))))

/-- the row's root and log certificates of `Z₀`: `iZ² Z₀ ≥ D²`, `A1⁴ Z₀ ≥ D⁴`, `V3⁶ · 4 Z₀² ≥ 32³ D⁶`,
`Z₀^256 ≤ 2^lZ` -/
def certOK (r : Row69) (Z0 : Nat) : Bool :=
  and (and (Nat.ble (Nat.mul D D) (Nat.mul (Nat.mul r.iZ r.iZ) Z0)) (Nat.ble (Nat.pow D 4) (Nat.mul (Nat.pow r.A1 4) Z0)))
      (and (Nat.ble (Nat.mul 32768 (Nat.pow D 6)) (Nat.mul (Nat.pow r.V3 6) (Nat.mul 4 (Nat.mul Z0 Z0))))
           (logUpOK 256 Z0 1 r.lZ))

/-- N1 and N2 (and the certificates of `Z₀`) -/
def n12OK (r : Row69) : Bool :=
  and (and (sideOK r) (and (Nat.blt 0 r.mu) (Nat.blt r.b0 r.S))) (and (and (Nat.blt 2048 (Z0N r)) (forceN (Z0N r) (certOK r)))
  -- N2: M/e₋ ≤ (S (fM − 1))² and 1 ≤ 16 b₀² (fM − 1), with S, b₀ over D and fM − 1 = (fn M − fd)/fd
  (and (Nat.ble (Nat.mul M (Nat.mul (Nat.mul D r.fd) (Nat.mul D r.fd)))
          (Nat.mul (eLoN r.d r.Q r.t) (Nat.mul (Nat.mul r.S (Nat.sub (Nat.mul r.fn M) r.fd))
            (Nat.mul r.S (Nat.sub (Nat.mul r.fn M) r.fd)))))
       (Nat.ble (Nat.mul (Nat.mul D D) r.fd) (Nat.mul (Nat.mul 16 (Nat.mul r.b0 r.b0)) (Nat.sub (Nat.mul r.fn M) r.fd)))))

/-! ## N3: chords, one direction -/

/-- `s · D = (S − b₀) · D` at scale `D²` -/
def sD (r : Row69) : Nat := Nat.mul (Nat.sub r.S r.b0) D

def chordOK (sq : List Nat) (tx ty : Tab69) (r : Row69) (Z0 sD : Nat) (C : Nat) (e : Dir69) : Bool :=
  let K := Nat.min (Nat.div 32 e.L) (Nat.div 32 e.N)
  let xsN := nthL tx.st (Nat.sub e.N 1)
  let ysL := nthL ty.st (Nat.sub e.L 1)
  let X := Nat.add (Nat.mul e.L e.L) (Nat.mul e.N e.N)
  and (and (Nat.ble (chordSum K xsN ysL sq r.iZ sD) (Nat.mul e.B (Nat.pow D 3)))
           (Nat.ble (Nat.mul 512 (chordSum K xsN ysL sq e.cP sD))
                    (Nat.mul (Nat.add (Nat.mul 512 e.B) (Nat.mul C e.ua)) (Nat.pow D 3))))
  (and (and (Nat.ble (Nat.mul X (Nat.pow D 4)) (Nat.mul Z0 (Nat.pow e.cP 4)))
            (and (Nat.blt 0 e.ua) (logLoOK 256 (Nat.mul Z0 X) 1 e.ua)))
       (Nat.ble C r.th))

def chordsAux (sq : List Nat) (tx ty : Tab69) (r : Row69) (Z0 sD : Nat) : Nat → List Dir69 → Bool
  | _, [] => true
  | i, e :: l => and (chordOK sq tx ty r Z0 sD (getC r.Cpk i) e) (chordsAux sq tx ty r Z0 sD (Nat.add i 1) l)

/-- N3 for every direction (`sq` here is the list of the first 64 square-root certificates, `sq64`) -/
def n3OK (sq : List Nat) (tx ty : Tab69) (r : Row69) : Bool :=
  forceN (Z0N r) fun Z0 => forceN (sD r) fun s => chordsAux sq tx ty r Z0 s 0 r.dirs

/-! ## N4: the class sums, bucketed through the shared class lists -/

/-- one prime power: the listed classes, each a run of indices closed by `4095`; a running sum, forced at every
step, is compared with `H_q` at each class end -/
def grpWalk (pk Hq : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | acc, m :: l =>
      cond (Nat.beq m 4095) (and (Nat.ble acc Hq) (grpWalk pk Hq 0 l))
        (forceN (Nat.add acc (getC pk m)) fun a => grpWalk pk Hq a l)

/-- per prime power: `θ ≤ H_q` (so a class with at most one direction is within `H_q`, since every `C ≤ θ`) and
every listed class (two or more directions; of a pair of mirror classes `v`, `q − v` only one, `q ≥ 3`) sums
to at most `H_q` -/
def n4Aux (pk th : Nat) : List Nat → List (List Nat) → Bool
  | Hq :: hs, g :: cs => and (and (Nat.ble th Hq) (grpWalk pk Hq 0 g)) (n4Aux pk th hs cs)
  | [], [] => true
  | _, _ => false

def n4OK (cls : List (List Nat)) (r : Row69) : Bool := n4Aux r.Cpk r.th r.H cls

/-! ## N5: the budget -/

/-- `1/π² ≤ piDen²/piLoN²` -/
def ipi2 : NQ := (Nat.mul piDen piDen, Nat.mul piLoN piLoN)

/-- `2 Σ_{1..4096} x + 2/(π² h 4096)` from a table -/
def massU (t : Tab69) : NQ :=
  qadd (Nat.mul 2 t.sx, D) (qmul ipi2 (Nat.mul 2 t.hd, Nat.mul t.hn 4096))
/-- `2 Σ √j x_j + 4/(π² h 64)` -/
def momU (t : Tab69) : NQ :=
  qadd (Nat.mul 2 t.sxq, Nat.mul D D) (qmul ipi2 (Nat.mul 4 t.hd, Nat.mul t.hn 64))
/-- block maxima with the tail beyond 4096 -/
def bmU (t : Tab69) : NQ :=
  qadd (t.sbm, D) (qmul ipi2 (qmul (t.hd, t.hn) (Nat.add 1 128, Nat.mul 4096 4096)))
def bmsU (t : Tab69) : NQ :=
  qadd (t.sbms, Nat.mul D D) (qmul ipi2 (qmul (t.hd, t.hn) (Nat.add 1 256, Nat.mul 64 4096)))
/-- `2 Σ_{j ≥ 33} x_j` -/
def upU (t : Tab69) : NQ :=
  qadd (Nat.mul 2 t.sx33, D) (qmul ipi2 (Nat.mul 2 t.hd, Nat.mul t.hn 4096))

/-- the axis sum `2 Σ_j x_j (√(j/Z₀) − s)₊ + 4/(π² h 64)/√Z₀` (the row-dependent pass) -/
def axU (sq : List Nat) (t : Tab69) (r : Row69) (sDv : Nat) : NQ :=
  forceN (axSum t.xs sq r.iZ sDv) fun a =>
    qadd (Nat.mul 2 a, Nat.pow D 3) (qmul (qmul ipi2 (Nat.mul 4 t.hd, Nat.mul t.hn 64)) (r.iZ, D))

def sumB (l : List Dir69) : Nat := match l with
  | [] => 0
  | e :: l => Nat.add e.B (sumB l)

/-- `Σ_q (H_q − θ)₊ · lp_q` with `lp_q/256 ≥ log₂ (minFac q)` (pp entries `(q, p, lp)`) -/
def billAux (th : Nat) : List Nat → List (Nat × Nat × Nat) → Nat
  | Hq :: hs, e :: es => Nat.add (Nat.mul (Nat.sub Hq th) e.2.2) (billAux th hs es)
  | _, _ => 0

def jointU (pp : List (Nat × Nat × Nat)) (r : Row69) : NQ :=
  qadd (qadd (Nat.mul 2 (sumB r.dirs), D) (Nat.mul r.th r.lZ, Nat.mul D 256))
       (billAux r.th r.H pp, Nat.mul D 256)

def tailU (tx ty : Tab69) (r : Row69) : NQ :=
  forceQ (massU tx) fun Ux => forceQ (massU ty) fun Vy => forceQ (momU tx) fun Hx => forceQ (momU ty) fun Ky =>
  let A1 : NQ := (r.A1, D)
  let V3 : NQ := (r.V3, D)
  forceQ (qadd (qmul (qmul (2, 1) A1) (qadd (qmul (qmul (2, 1) (bmU tx)) Ky) (qmul (qmul (2, 1) (bmsU tx)) Vy)))
               (qmul (qmul V3 (upU tx)) Vy)) fun a =>
  forceQ (qadd (qmul (qmul (2, 1) A1) (qadd (qmul (qmul (2, 1) (bmU ty)) Hx) (qmul (qmul (2, 1) (bmsU ty)) Ux)))
               (qmul (qmul V3 (upU ty)) Ux)) fun b =>
  qadd a b

/-- N5: `tail ≤ tailUb`, `base + axis + joint + tailUb + μ ≤ w·p` -/
def n5OK (sq : List Nat) (pp : List (Nat × Nat × Nat)) (tx ty : Tab69) (r : Row69) : Bool :=
  forceN (sD r) fun s =>
  forceQ (axU sq tx r s) fun ax => forceQ (axU sq ty r s) fun ay =>
  forceQ (massU tx) fun Ux => forceQ (massU ty) fun Vy =>
  forceQ (tailU tx ty r) fun tl =>
  forceQ (jointU pp r) fun jt =>
  let S : NQ := (r.S, D)
  forceQ (qmul S (qsub (qmul (qadd (wq r) Ux) (qadd (pq r) Vy)) (qmul (wq r) (pq r)))) fun base =>
  forceQ (qadd (qmul (pq r) ax) (qmul (wq r) ay)) fun axis =>
  and (qle tl (r.tailUb, D))
      (qle (qadd (qadd (qadd base axis) jt) (Nat.add r.tailUb r.mu, D)) (qmul (wq r) (pq r)))

/-! ## N6: the lines -/

/-- `10/(3 π³ min(h,c) 33²) < μ` with `1/π³ ≤ piDen³/piLoN³` and `1/min(h,c) = max(1/h, 1/c)` -/
def farOK (r : Row69) : Bool :=
  qlt (qmul (Nat.mul 10 (Nat.pow piDen 3), Nat.mul 3 (Nat.mul (Nat.pow piLoN 3) (Nat.mul 33 33)))
        (qmax (r.hd, r.hn) (r.cd, r.cn)))
      (r.mu, D)

/-- per direction: `(2 (Σ_{k ≤ 64} √k x_{kN} y_{kL} + 4/(5 π⁴ h c (LN)² 64² 8)))² < μ² (cap + 1)` -/
def lineOK (sq : List Nat) (tx ty : Tab69) (r : Row69) (e : Dir69) : Bool :=
  forceN (dot3 64 sq (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1))) fun a =>
  forceQ (qmul (2, 1) (qadd (a, Nat.pow D 3)
      (qmul (Nat.mul 4 (Nat.pow piDen 4), Nat.mul 5 (Nat.pow piLoN 4))
        (Nat.mul r.hd r.cd, Nat.mul (Nat.mul (Nat.mul r.hn r.cn) (Nat.mul (Nat.mul e.L e.N) (Nat.mul e.L e.N)))
          (Nat.mul (Nat.mul 64 64) 8))))) fun V =>
  qlt (qmul V V) (qmul (Nat.mul r.mu r.mu, Nat.mul D D) (Nat.add e.cap 1, 1))

def linesAux (sq : List Nat) (tx ty : Tab69) (r : Row69) : List Dir69 → Bool
  | [] => true
  | e :: l => and (lineOK sq tx ty r e) (linesAux sq tx ty r l)

def n6OK (sq : List Nat) (tx ty : Tab69) (r : Row69) : Bool := and (farOK r) (linesAux sq tx ty r r.dirs)

/-! ## N7: elimination -/

def memSurv (L : Nat) (n : Int) : List (Nat × Int) → Bool
  | [] => false
  | e :: l => or (and (Nat.beq e.1 L) (decide (e.2 = n))) (memSurv L n l)

/-- one signed direction: a survivor, or `L³t² + g n³ Q² ≠ 0` and `e₊ · cap · |L³t² + g n³ Q²| < M` -/
def elimOne (r : Row69) (ep : Nat) (L : Nat) (n : Int) (cap : Nat) : Bool :=
  let v : Int := Int.add (Int.mul (Int.ofNat (Nat.mul (Nat.pow L 3) (Nat.mul r.t r.t))) 1)
    (Int.mul (Int.mul (Int.ofNat r.g) (Int.mul n (Int.mul n n))) (Int.ofNat (Nat.mul r.Q r.Q)))
  or (memSurv L n r.surv)
     (and (not (Nat.beq v.natAbs 0)) (Nat.blt (Nat.mul (Nat.mul ep cap) v.natAbs) M))

def n7Aux (r : Row69) (ep : Nat) : List Dir69 → Bool
  | [] => true
  | e :: l => and (and (elimOne r ep e.L (Int.ofNat e.N) e.cap) (elimOne r ep e.L (Int.negSucc (Nat.sub e.N 1)) e.cap))
      (n7Aux r ep l)

def n7OK (r : Row69) : Bool := forceN (eHiN r.g r.d r.Q r.t) fun ep => n7Aux r ep r.dirs

/-! ## The whole row -/

/-- the tables belong to the row's parameters -/
def tabsMatch (tx ty : Tab69) (r : Row69) : Bool :=
  and (and (and (Nat.beq tx.wn r.wn) (Nat.beq tx.wd r.wd)) (and (Nat.beq tx.hn r.hn) (Nat.beq tx.hd r.hd)))
      (and (and (Nat.beq ty.wn r.pn) (Nat.beq ty.wd r.pd)) (and (Nat.beq ty.hn r.cn) (Nat.beq ty.hd r.cd)))

/-- the canonical list of primitive directions `(L, N)`, `1 ≤ L, N ≤ 32`, `gcd = 1`, lexicographic -/
def primRow (L : Nat) : Nat → List (Nat × Nat)
  | 0 => []
  | k + 1 => cond (Nat.beq (Nat.gcd L (Nat.sub 33 (k + 1))) 1) ((L, Nat.sub 33 (k + 1)) :: primRow L k) (primRow L k)
def primAll : Nat → List (Nat × Nat)
  | 0 => []
  | k + 1 => List.append (primRow (Nat.sub 33 (k + 1)) 32) (primAll k)

def dirsEq : List Dir69 → List (Nat × Nat) → Bool
  | [], [] => true
  | e :: l, p :: m => and (and (Nat.beq e.L p.1) (Nat.beq e.N p.2)) (dirsEq l m)
  | _, _ => false

/-- the whole check of one row (given the shared data `sq`, `pp`, `cls` and the two tables) -/
def check69 (sq sq64 : List Nat) (pp : List (Nat × Nat × Nat)) (cls : List (List Nat)) (tx ty : Tab69)
    (r : Row69) : Bool :=
  and (and (and (tabsMatch tx ty r) (dirsEq r.dirs (primAll 32))) (and (n12OK r) (n3OK sq64 tx ty r)))
      (and (and (n4OK cls r) (n5OK sq pp tx ty r)) (and (n6OK sq64 tx ty r) (n7OK r)))

end F12S.R6.C69
