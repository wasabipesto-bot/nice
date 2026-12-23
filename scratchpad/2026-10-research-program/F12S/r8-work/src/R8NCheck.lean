import R6Check69
import R6Check69P
import R8NYwDefs

/-!
# Round 8, track N, leg N5: the row checker of NB (C12.66), Mathlib-free (builder H)

A port of builder D's `R6Check69` (namespace `F12S.R6.C69`, whose generic helpers `forceN`, `forceQ`, `NQ`, `qadd`,
`qmul`, `qsub`, `qle`, `qlt`, `nthL`, `chordSum`, `dot3`, `axSum`, `sumL`, `dotL`, `dropN`, `lenN`, `getC`,
`grpWalk`, `n4Aux`, `sumB`, `billAux`, `logLoOK`, `logUpOK`, `Dir69` are used as they are) to NB's rows:
box `I = 64`, prime powers to `8192`, address weights `|coef w h j|` (R6Enc's `coefU`), cell weights the tent
coefficients `Ycoef aNB i` bounded by the envelope `Yc/(D i²)`, `Yc/D ≥ 1/(2π²aNB²)`. Soundness:
`R8NCheckSound*.lean`. Everything is `Nat`; rationals of the row are numerators over `D = 2^64`, except
`Ulo = ua/512` and logarithms `a/256`. The encoded rows are produced by `gen/genNB.py`.
-/

namespace F12S.R8.NC

open F12S.R6.Enc F12S.R6.C69

/-! ## Constants -/

def MN : Nat := 16000000
/-- `T₀ = M/20 − 3` -/
def T0N : Nat := 799997
/-- `aNB = aNum/aDen = 1/2 − 1/M` -/
def aNum : Nat := 7999999
def aDen : Nat := 16000000

/-- `Yc/D ≥ 1/(2π²a²)`, with `π ≥ piLoN/piDen` -/
def ycOK (Yc : Nat) : Bool :=
  Nat.ble (Nat.mul D (Nat.mul (Nat.mul piDen piDen) (Nat.mul aDen aDen)))
    (Nat.mul Yc (Nat.mul 2 (Nat.mul (Nat.mul piLoN piLoN) (Nat.mul aNum aNum))))

/-- column predicates: the address weight at `j` is at most `a/D`; the cell envelope at `i` is at most `a/D` -/
def xP (wn wd hn hd : Nat) (j a : Nat) : Bool := Nat.ble (coefU wn wd hn hd j) (Nat.mul a D)
def yP (Yc : Nat) (i a : Nat) : Bool := Nat.ble Yc (Nat.mul a (Nat.mul i i))

/-! ## Tables (box 64) -/

/-- one weight table: values at `j = 1 … 4096`, the strided lists `st_s = [c_{ks}]_{k=1..64}` (s = 1 … 64), the
block maxima of `c` and of `√j·c` over the blocks `[65 + 64b, 128 + 64b]` (b = 0 … 62), and the sums -/
structure TabN where
  xs : List Nat
  st : List (List Nat)
  bm : List Nat
  bms : List Nat
  sx : Nat
  sxq : Nat
  sx65 : Nat
  sbm : Nat
  sbms : Nat

def colP (P : Nat → Nat → Bool) : Nat → List Nat → Bool
  | _, [] => true
  | j, a :: l => and (P j a) (colP P (Nat.add j 1) l)

def strP (P : Nat → Nat → Bool) (s : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | k, a :: l => and (P (Nat.mul k s) a) (strP P s (Nat.add k 1) l)

def stridesP (P : Nat → Nat → Bool) : Nat → List (List Nat) → Bool
  | _, [] => true
  | s, a :: l => and (and (Nat.beq (lenN a) 64) (strP P s 1 a)) (stridesP P (Nat.add s 1) l)

/-- every element of the `i`-th block of `64` is at most `bm_i` -/
def blk64 : Nat → List Nat → List Nat → Bool
  | _, _, [] => true
  | _, [], _ :: _ => false
  | c, b :: bs, a :: l =>
      and (Nat.ble a b) (cond (Nat.beq c 1) (blk64 64 bs l) (blk64 (Nat.sub c 1) (b :: bs) l))

def zipMulN : List Nat → List Nat → List Nat
  | a :: l, b :: m => Nat.mul a b :: zipMulN l m
  | _, _ => []

def tabNOK (P : Nat → Nat → Bool) (sq : List Nat) (t : TabN) : Bool :=
  and (and (and (Nat.beq (lenN t.xs) 4096) (colP P 1 t.xs))
    (and (Nat.beq (lenN t.st) 64) (stridesP P 1 t.st)))
  (and (and (and (Nat.beq (lenN t.bm) 63) (blk64 64 t.bm (dropN 64 t.xs)))
          (and (Nat.beq (lenN t.bms) 63) (blk64 64 t.bms (dropN 64 (zipMulN t.xs sq)))))
    (and (and (Nat.beq t.sx (sumL t.xs)) (Nat.beq t.sxq (dotL t.xs sq)))
      (and (Nat.beq t.sx65 (sumL (dropN 64 t.xs)))
        (and (Nat.beq t.sbm (sumL t.bm)) (Nat.beq t.sbms (sumL t.bms))))))

/-! ## The encoded row -/

structure RowNc where
  g : Nat
  d : Nat
  wn : Nat
  wd : Nat
  hn : Nat
  hd : Nat
  S : Nat
  b0 : Nat
  mu : Nat
  th : Nat
  lossUb : Nat
  axisUb : Nat
  tailUb : Nat
  iZ : Nat
  A1 : Nat
  V3 : Nat
  lZ : Nat
  /-- the y-axis certificates (builder B's `axisY_NB`): `N0 ≤ s²Z₀`, `1 ≤ (qA/D)²(N0+1)Z₀` -/
  N0 : Nat
  qA : Nat
  /-- one entry per primitive `(L, N)`, `N > 0`, in the order `primAllN 64`; it stands for both signs of `n` -/
  dirs : List Dir69
  /-- the slopes, packed: `C_i` in bits `[64 i, 64 i + 64)` -/
  Cpk : Nat
  /-- `H_q` for the prime powers of `ppN`, in that order -/
  H : List Nat

def Z0N (r : RowNc) : Nat := Nat.div MN r.d

/-- the canonical list of primitive directions `(L, N)`, `1 ≤ L, N ≤ 64`, lexicographic -/
def primRowN (L : Nat) : Nat → List (Nat × Nat)
  | 0 => []
  | k + 1 => cond (Nat.beq (Nat.gcd L (Nat.sub 65 (k + 1))) 1) ((L, Nat.sub 65 (k + 1)) :: primRowN L k)
      (primRowN L k)
def primAllN : Nat → List (Nat × Nat)
  | 0 => []
  | k + 1 => List.append (primRowN (Nat.sub 65 (k + 1)) 64) (primAllN k)

/-! ## side -/

def wqN (r : RowNc) : NQ := (r.wn, r.wd)
def hqN (r : RowNc) : NQ := (r.hn, r.hd)

/-- `RowNB.side`: `0 < h ≤ w`, `w + h < g(1/10 − 5/M)`, `w + h < 1`, `0 < μ`, `b₀ < S`, `8192 < Z₀`,
`Z₀ D² ≤ S² T₀²`, `D² ≤ 16 b₀² T₀` -/
def sideOKN (r : RowNc) : Bool :=
  and (and (and (Nat.blt 0 r.wd) (Nat.blt 0 r.hd)) (and (Nat.blt 0 r.hn) (qle (hqN r) (wqN r))))
   (and (and (qlt (qadd (wqN r) (hqN r)) (Nat.mul r.g 1599995, MN)) (qlt (qadd (wqN r) (hqN r)) (1, 1)))
    (and (and (Nat.blt 0 r.mu) (Nat.blt r.b0 r.S))
     (and (Nat.blt 8192 (Z0N r))
      (and (Nat.ble (Nat.mul (Z0N r) (Nat.mul D D)) (Nat.mul (Nat.mul r.S r.S) (Nat.mul T0N T0N)))
           (Nat.ble (Nat.mul D D) (Nat.mul 16 (Nat.mul (Nat.mul r.b0 r.b0) T0N)))))))

/-- the certificates of `Z₀`: `iZ² Z₀ ≥ D²`, `A1⁴ Z₀ ≥ D⁴`, `V3⁶ · 4 Z₀² ≥ 64³ D⁶`, `Z₀^256 ≤ 2^lZ` -/
def certOKN (r : RowNc) (Z0 : Nat) : Bool :=
  and (and (Nat.ble (Nat.mul D D) (Nat.mul (Nat.mul r.iZ r.iZ) Z0)) (Nat.ble (Nat.pow D 4) (Nat.mul (Nat.pow r.A1 4) Z0)))
      (and (Nat.ble (Nat.mul 262144 (Nat.pow D 6)) (Nat.mul (Nat.pow r.V3 6) (Nat.mul 4 (Nat.mul Z0 Z0))))
           (logUpOK 256 Z0 1 r.lZ))

/-! ## chords -/

def sDN (r : RowNc) : Nat := Nat.mul (Nat.sub r.S r.b0) D

def chordOKN (sq : List Nat) (tx ty : TabN) (r : RowNc) (Z0 sD : Nat) (C : Nat) (e : Dir69) : Bool :=
  let K := Nat.min (Nat.div 64 e.L) (Nat.div 64 e.N)
  let X := Nat.add (Nat.mul e.L e.L) (Nat.mul e.N e.N)
  and (and (Nat.ble (chordSum K (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) sq r.iZ sD)
              (Nat.mul e.B (Nat.pow D 3)))
           (Nat.ble (Nat.mul 512 (chordSum K (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) sq e.cP sD))
                    (Nat.mul (Nat.add (Nat.mul 512 e.B) (Nat.mul C e.ua)) (Nat.pow D 3))))
  (and (and (Nat.ble (Nat.mul X (Nat.pow D 4)) (Nat.mul Z0 (Nat.pow e.cP 4)))
            (and (Nat.blt 0 e.ua) (logLoOK 256 (Nat.mul Z0 X) 1 e.ua)))
       (Nat.ble C r.th))

def chordsAuxN (sq : List Nat) (tx ty : TabN) (r : RowNc) (Z0 sD : Nat) : Nat → List Dir69 → Bool
  | _, [] => true
  | i, e :: l => and (chordOKN sq tx ty r Z0 sD (getC r.Cpk i) e) (chordsAuxN sq tx ty r Z0 sD (Nat.add i 1) l)

/-- `chords` (`sq` the first 64 square-root certificates) -/
def chordsOKN (sq : List Nat) (tx ty : TabN) (r : RowNc) : Bool :=
  forceN (Z0N r) fun Z0 => forceN (sDN r) fun s => chordsAuxN sq tx ty r Z0 s 0 r.dirs

/-! ## lines -/

/-- the two far conditions: `6wY/65² < μ`, `2Y(7/5)/(π²h·65²) < μ` (`Y ≤ Yc/D`, `1/π² ≤ piDen²/piLoN²`) -/
def farOKN (Yc : Nat) (r : RowNc) : Bool :=
  and (Nat.blt (Nat.mul 6 (Nat.mul r.wn Yc)) (Nat.mul r.mu (Nat.mul r.wd 4225)))
      (Nat.blt (Nat.mul 14 (Nat.mul Yc (Nat.mul (Nat.mul piDen piDen) r.hd)))
               (Nat.mul r.mu (Nat.mul (Nat.mul 5 (Nat.mul piLoN piLoN)) (Nat.mul r.hn 4225))))

/-- per direction: `(2 (Σ_{k ≤ 64} √k x_{kN} y_{kL} + 4Y/(3π L² N 64·8)))² < μ² (cap + 1)` -/
def lineOKN (sq : List Nat) (Yc : Nat) (tx ty : TabN) (r : RowNc) (e : Dir69) : Bool :=
  forceN (dot3 64 sq (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1))) fun a =>
  forceQ (qmul (2, 1) (qadd (a, Nat.pow D 3)
      (Nat.mul 4 (Nat.mul Yc piDen),
        Nat.mul (Nat.mul D (Nat.mul 3 piLoN)) (Nat.mul (Nat.mul (Nat.mul e.L e.L) e.N) 512)))) fun V =>
  qlt (qmul V V) (qmul (Nat.mul r.mu r.mu, Nat.mul D D) (Nat.add e.cap 1, 1))

def linesAuxN (sq : List Nat) (Yc : Nat) (tx ty : TabN) (r : RowNc) : List Dir69 → Bool
  | [] => true
  | e :: l => and (lineOKN sq Yc tx ty r e) (linesAuxN sq Yc tx ty r l)

def linesOKN (sq : List Nat) (Yc : Nat) (tx ty : TabN) (r : RowNc) : Bool :=
  and (farOKN Yc r) (linesAuxN sq Yc tx ty r r.dirs)

/-! ## budget -/

/-- `a`, `2a/3` -/
def aq : NQ := (aNum, aDen)
def y0q : NQ := (Nat.mul 2 aNum, Nat.mul 3 aDen)

/-- `loss`'s value: `w ((2a/3 − a²/g)(M/(600 T₀))² + 2g³/(3π⁴a²·64³))` with `1/π⁴ ≤ piDen⁴/piLoN⁴` -/
def lossV (r : RowNc) : NQ :=
  qmul (wqN r) (qadd (qmul (qsub y0q (qmul (qmul aq aq) (1, r.g))) (qmul (MN, Nat.mul 600 T0N) (MN, Nat.mul 600 T0N)))
    (qmul (Nat.mul 2 (Nat.pow r.g 3), Nat.mul 3 262144)
      (qmul (Nat.pow piDen 4, Nat.pow piLoN 4) (Nat.mul aDen aDen, Nat.mul aNum aNum))))

def lossOKN (r : RowNc) : Bool :=
  and (and (Nat.blt 0 r.g) (qle (qmul (qmul aq aq) (1, r.g)) y0q)) (qle (lossV r) (r.lossUb, D))

/-- the right side of builder B's `out_NB` (N5b): the x side from a round-6 table `t6` of the row's `(w, h)`
(`massU`, `momU` of round 6; `up64U`, `bm64U`, `bms64U` of `R8NYwDefs`), the y side in closed form -/
def tailUN (t6 : Tab69) (r : RowNc) : NQ :=
  forceQ (massU t6) fun Ux => forceQ (momU t6) fun Hx =>
  forceQ (qadd (qmul (qmul (2, 1) (r.A1, D))
                  (qadd (qmul (qmul (2, 1) (NYw.bm64U t6)) NYw.KY) (qmul (qmul (2, 1) (NYw.bms64U t6)) NYw.VY)))
               (qmul (qmul (r.V3, D) (NYw.up64U t6)) NYw.VY)) fun a =>
  forceQ (qadd (qmul (qmul (2, 1) (r.A1, D))
                  (qadd (qmul (qmul (2, 1) NYw.BY) Hx) (qmul (qmul (2, 1) NYw.BYS) Ux)))
               (qmul (qmul (r.V3, D) NYw.VP) Ux)) fun b =>
  qadd a b

/-- the x-side axis sum of a table: `2 Σ_j x_j (√(j/Z₀) − s)₊ + 4/(π² h 64)/√Z₀` (round 6's `axU` with `iZ`) -/
def axXN (sq : List Nat) (t : Tab69) (iZ sDv : Nat) : NQ :=
  forceN (axSum t.xs sq iZ sDv) fun a =>
    qadd (Nat.mul 2 a, Nat.pow D 3) (qmul (qmul ipi2 (Nat.mul 4 t.hd, Nat.mul t.hn 64)) (iZ, D))

/-- the y-axis certificates: `N0 D² ≤ (S − b₀)² Z₀`, `D² ≤ qA² (N0 + 1) Z₀` -/
def axYcertN (r : RowNc) (Z0 : Nat) : Bool :=
  and (Nat.ble (Nat.mul r.N0 (Nat.mul D D)) (Nat.mul (Nat.mul (Nat.sub r.S r.b0) (Nat.sub r.S r.b0)) Z0))
      (Nat.ble (Nat.mul D D) (Nat.mul (Nat.mul r.qA r.qA) (Nat.mul (Nat.add r.N0 1) Z0)))

/-- `axis`: `y₀ · axX + w · 6 · YE · qA/D` -/
def axisVN (sq : List Nat) (t6 : Tab69) (r : RowNc) : NQ :=
  forceN (sDN r) fun s =>
  qadd (qmul y0q (axXN sq t6 r.iZ s)) (qmul (wqN r) (qmul (6, 1) (qmul NYw.YE (r.qA, D))))

def jointUN (pp : List (Nat × Nat × Nat)) (r : RowNc) : NQ :=
  qadd (qadd (Nat.mul 2 (F12S.R6.C69.sumB r.dirs), D) (Nat.mul r.th r.lZ, Nat.mul D 256))
       (billAux r.th r.H pp, Nat.mul D 256)

/-- the round-6 table belongs to the row's `(w, h)` -/
def tab6Match (t6 : Tab69) (r : RowNc) : Bool :=
  and (and (Nat.beq t6.wn r.wn) (Nat.beq t6.wd r.wd)) (and (Nat.beq t6.hn r.hn) (Nat.beq t6.hd r.hd))

/-- `budget`: the three upper values and `base + loss + axis + tail + joint + μ ≤ w a²/g` -/
def budgetOKN (sq : List Nat) (pp : List (Nat × Nat × Nat)) (t6 : Tab69) (r : RowNc) : Bool :=
  forceQ (massU t6) fun Ux =>
  forceQ (jointUN pp r) fun jt =>
  forceQ (qmul (r.S, D) (qsub (qadd (wqN r) Ux) (qmul (wqN r) y0q))) fun base =>
  and (and (and (tab6Match t6 r) (lossOKN r))
           (and (qle (tailUN t6 r) (r.tailUb, D))
                (and (forceN (Z0N r) (axYcertN r)) (qle (axisVN sq t6 r) (r.axisUb, D)))))
      (qle (qadd (qadd base jt) (Nat.add (Nat.add (Nat.add r.lossUb r.axisUb) r.tailUb) r.mu, D))
           (qmul (wqN r) (qmul (qmul aq aq) (1, r.g))))

/-! ## classes (the walk over the shared class lists, as round 6's `n4OK`) -/

def classesOKN (cls : List (List Nat)) (r : RowNc) : Bool := n4Aux r.Cpk r.th r.H cls

/-! ## prime powers to 8192 -/

def specPPN : List Nat := (List.range' 2 8191).filter F12S.R6.PP.isPP5

def ppOKN (pp : List (Nat × Nat × Nat)) : Bool :=
  and (pp.map Prod.fst == specPPN)
      (pp.all fun e => and (Nat.beq e.2.1 (F12S.R6.PP.mf e.1)) (logUpOK 256 e.2.1 1 e.2.2))

/-! ## the shared class certificate (round 6's `R6Check69N4`, box 64; codes `m = ((L−1)·64 + (N−1))·2 + s`) -/

def mLN (m : Nat) : Nat := Nat.add (Nat.div m 128) 1
def mNN (m : Nat) : Nat := Nat.add (Nat.mod (Nat.div m 2) 64) 1
def mSN (m : Nat) : Nat := Nat.mod m 2

/-- a member code is a classed direction in class `v` modulo `q` -/
def memOKN (q p v m : Nat) : Bool :=
  and (and (and (Nat.blt m 8192) (Nat.beq (Nat.gcd (mLN m) (mNN m)) 1))
    (and (not (Nat.beq (Nat.mod (mLN m) p) 0)) (not (Nat.beq (Nat.mod (mNN m) p) 0))))
    (cond (Nat.beq (mSN m) 0) (Nat.beq (Nat.mod (Nat.add (mLN m) (Nat.mul (mNN m) v)) q) 0)
      (Nat.beq (Nat.mod (mLN m) q) (Nat.mod (Nat.mul (mNN m) v) q)))

def memsOKN (q p v : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | prev, m :: l => and (and (Nat.ble prev m) (memOKN q p v m)) (memsOKN q p v (Nat.add m 1) l)

def classesCN (q p : Nat) : Nat → List (Nat × List Nat) → Bool
  | _, [] => true
  | prev, c :: l => and (and (Nat.ble prev c.1) (Nat.blt c.1 q))
      (and (memsOKN q p c.1 0 c.2) (classesCN q p (Nat.add c.1 1) l))

def lenAllN : List (Nat × List Nat) → Nat
  | [] => 0
  | c :: l => Nat.add (lenN c.2) (lenAllN l)

def nClassedAuxN (p : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | e :: l => cond (and (not (Nat.beq (Nat.mod e.1 p) 0)) (not (Nat.beq (Nat.mod e.2 p) 0)))
      (Nat.add 2 (nClassedAuxN p l)) (nClassedAuxN p l)
def nClassedN (p : Nat) : Nat := nClassedAuxN p (primAllN 64)

/-- index of `(L, N)` in `primAllN 64` from a table `pidxTabN` (rows `L`, entries `N`; `4095` if not coprime) -/
def pidxN (tab : List (List Nat)) (L N : Nat) : Nat := nthN (nthL tab (Nat.sub L 1)) (Nat.sub N 1)

def idxsN (tab : List (List Nat)) : List Nat → List Nat
  | [] => []
  | m :: l => pidxN tab (mLN m) (mNN m) :: idxsN tab l

def emitRunsN (tab : List (List Nat)) (q : Nat) : List (Nat × List Nat) → List Nat
  | [] => []
  | c :: l => cond (and (Nat.ble 2 (lenN c.2)) (or (Nat.blt q 3) (Nat.ble (Nat.mul 2 c.1) q)))
      (List.append (idxsN tab c.2) (4095 :: emitRunsN tab q l)) (emitRunsN tab q l)

def beqLN : List Nat → List Nat → Bool
  | [], [] => true
  | a :: l, b :: m => and (Nat.beq a b) (beqLN l m)
  | _, _ => false

def nthT3N : List (Nat × Nat × Nat) → Nat → Nat × Nat × Nat
  | [], _ => (0, 0, 0)
  | a :: _, 0 => a
  | _ :: l, i + 1 => nthT3N l i

def certQN (tab : List (List Nat)) (q p : Nat) (cl : List (Nat × List Nat)) (clsq : List Nat) : Bool :=
  and (and (classesCN q p 0 cl) (Nat.beq (lenAllN cl) (nClassedN p))) (beqLN (emitRunsN tab q cl) clsq)

/-- `∀ (a, b)` coprime in `[1, 64]²`: `(primAllN 64)[pidx a b] = (a, b)` (checked once) -/
def pidxCheckN (tab : List (List Nat)) : Bool :=
  (List.range 64).all fun a => (List.range 64).all fun b =>
    cond (Nat.beq (Nat.gcd (a + 1) (b + 1)) 1)
      (decide ((primAllN 64)[pidxN tab (a + 1) (b + 1)]? = some (a + 1, b + 1))) true

/-- a block of consecutive prime powers from index `a`, each with its certificate -/
def certBlockN (tab : List (List Nat)) (pp : List (Nat × Nat × Nat)) (cls : List (List Nat)) :
    Nat → List (List (Nat × List Nat)) → Bool
  | _, [] => true
  | a, cl :: l => and (certQN tab (nthT3N pp a).1 (nthT3N pp a).2.1 cl (nthL cls a)) (certBlockN tab pp cls (Nat.add a 1) l)

/-- the certificate stream `[v, c, m₁, …, m_c, v, c, …]` into classes (fuel `f` = number of classes; data only,
no soundness depends on it): `splitN` returns the pair once, so that the remaining stream is never a chain of
projections (the round-6 form `(takeN c l).2` made parsing quadratic: 1 ms per class measured) -/
def splitN : Nat → List Nat → List Nat → List Nat × List Nat
  | 0, acc, l => (List.reverse acc, l)
  | _ + 1, acc, [] => (List.reverse acc, [])
  | n + 1, acc, a :: l => splitN n (a :: acc) l
def parseClN : Nat → List Nat → List (Nat × List Nat)
  | 0, _ => []
  | f + 1, v :: c :: l => match splitN c [] l with
    | (ms, rest) => (v, ms) :: parseClN f rest
  | _ + 1, _ => []

/-! ## the whole row -/

def dirsEqN : List Dir69 → List (Nat × Nat) → Bool := dirsEq

/-- the per-row check, apart from the classes walk (run in pieces) and the shared data -/
def checkNB (sq sq64 : List Nat) (pp : List (Nat × Nat × Nat)) (Yc : Nat) (tx ty : TabN) (t6 : Tab69) (r : RowNc) : Bool :=
  and (and (and (dirsEqN r.dirs (primAllN 64)) (sideOKN r)) (and (forceN (Z0N r) (certOKN r)) (chordsOKN sq64 tx ty r)))
      (and (linesOKN sq64 Yc tx ty r) (budgetOKN sq pp t6 r))

end F12S.R8.NC
