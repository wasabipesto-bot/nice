import R6Enc

/-!
# Round 6, leg 14 (lines): the Mathlib-free checker of `Line4.OK` (`R6CheckLine`)

`checkLine sq e = true` (with `SideOK` of the decoded retest) implies `(decode e).OK` (`R6CheckLineSound.lean`,
`line_ok_of_check`). Conventions as builder D's `R6Check69`: everything `Nat` on the grid `D = 2^64`
(`Enc.D`); `S`, `b₀` are numerators over `D`; square roots come as certificates from the generator
(`gen/genlines.py`): `sq_j ≥ D·√j` (list of 4096, shared), `cJ ≥ D·√(e₊r/M)`, `cI ≥ D·√(e₊rN/M)`,
`gk_k ≥ D·√(gcd(k, r)/r)` (k = 1 … 64), and `K ≥ N(w + h)` for the ceiling. Only the last comparison is done in
core `Rat` (exact; all inputs are the `Nat` sums above). Explicit `Nat.*` applications in the loops; every sum is
forced to a literal before it is used more than once.
-/

namespace F12S.R6.L4

open F12S.R6.Enc

/-- force `n` to a literal before it is used several times -/
def forceN {α : Type} (n : Nat) (k : Nat → α) : α :=
  match n with
  | 0 => k 0
  | m + 1 => k (m + 1)

/-- one encoded fixed-line retest (PG §4) -/
structure Line69 where
  g : Nat
  d : Nat
  Q : Nat
  t : Nat
  N : Nat
  r : Nat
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
  cJ : Nat
  cI : Nat
  K : Nat
  gk : List Nat

def M : Nat := 16000000

def eHiL (g d Q t : Nat) : Nat := Nat.gcd (Nat.mul d (Nat.mul (Nat.gcd Q t) (Nat.gcd Q t))) (Nat.mul (Nat.mul g Q) t)
def eLoL (d Q t : Nat) : Nat := Nat.lcm d (Nat.gcd Q t)

def lenL {α : Type} : List α → Nat
  | [] => 0
  | _ :: l => Nat.add (lenL l) 1

/-- `sq_i^2 ≥ (j + i)·D²` along the list -/
def sqCert : Nat → List Nat → Bool
  | _, [] => true
  | j, a :: l => and (Nat.ble (Nat.mul j (Nat.mul D D)) (Nat.mul a a)) (sqCert (Nat.add j 1) l)

/-- `gk_i^2·r ≥ gcd(k + i, r)·D²` along the list -/
def gkCert (r : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | k, a :: l => and (Nat.ble (Nat.mul (Nat.gcd k r) (Nat.mul D D)) (Nat.mul (Nat.mul a a) r)) (gkCert r (Nat.add k 1) l)

/-- `Σ_i coefU(j + i)·(2·sq_i·c − sD)₊` -/
def axS (wn wd hn hd c sD : Nat) : Nat → List Nat → Nat
  | _, [] => 0
  | j, a :: l => Nat.add (Nat.mul (coefU wn wd hn hd j) (Nat.sub (Nat.mul (Nat.mul 2 a) c) sD))
      (axS wn wd hn hd c sD (Nat.add j 1) l)

/-- `Σ_i coefU_x((k + i)·N)·coefU_y(k + i)·gk_i` -/
def l1S (wn wd hn hd pn pd cn cd N : Nat) : Nat → List Nat → Nat
  | _, [] => 0
  | k, a :: l => Nat.add (Nat.mul (Nat.mul (coefU wn wd hn hd (Nat.mul k N)) (coefU pn pd cn cd k)) a)
      (l1S wn wd hn hd pn pd cn cd N (Nat.add k 1) l)

/-- `π⁻² ≤ pi2` -/
def pi2 : Rat := ((Nat.mul piDen piDen : Nat) : Rat) / ((Nat.mul piLoN piLoN : Nat) : Rat)

/-- the rational bounds of the final comparison (each a function of the forced `Nat` sums) -/
def DQ : Rat := ((D : Nat) : Rat)
def wQ (e : Line69) : Rat := (e.wn : Rat) / (e.wd : Rat)
def hQ (e : Line69) : Rat := (e.hn : Rat) / (e.hd : Rat)
def pQ (e : Line69) : Rat := (e.pn : Rat) / (e.pd : Rat)
def cQ (e : Line69) : Rat := (e.cn : Rat) / (e.cd : Rat)
def SBQ (e : Line69) : Rat := (e.S : Rat) / DQ
def UxBQ (e : Line69) (sx : Nat) : Rat := 2 * (sx : Rat) / (DQ * DQ) + 2 * pi2 / (hQ e * 4096)
def VyBQ (e : Line69) (sy : Nat) : Rat := 2 * (sy : Rat) / (DQ * DQ) + 2 * pi2 / (cQ e * 4096)
def exJBQ (e : Line69) (ej : Nat) : Rat :=
  (ej : Rat) / (DQ * DQ * DQ * DQ) + 4 * ((e.cJ : Rat) / DQ) * pi2 / (64 * hQ e)
def exIBQ (e : Line69) (ei : Nat) : Rat :=
  (ei : Rat) / (DQ * DQ * DQ * DQ) + 4 * ((e.cI : Rat) / DQ) * pi2 / (64 * cQ e)
def LBQ (e : Line69) (sx sy ej ei : Nat) : Rat :=
  SBQ e * (wQ e * VyBQ e sy + UxBQ e sx * pQ e + UxBQ e sx * VyBQ e sy) +
    (pQ e + VyBQ e sy) * exJBQ e ej + (wQ e + UxBQ e sx) * exIBQ e ei
def L1BQ (e : Line69) (l1 : Nat) : Rat :=
  (l1 : Rat) / (DQ * DQ * DQ * DQ * DQ) + 2 * (pi2 * pi2) / (3 * hQ e * cQ e * ((e.N : Rat) * (e.N : Rat)) * 262144)

/-- the final comparison, in exact rationals, from the forced sums -/
def finalQ (e : Line69) (sx sy ej ei l1 : Nat) : Bool :=
  or (decide (LBQ e sx sy ej ei + 2 * L1BQ e l1 < wQ e * pQ e))
    (decide (LBQ e sx sy ej ei + (1 - pQ e) * ((e.K : Rat) / (e.N : Rat)) < wQ e))

/-- the checker -/
def checkLine (sq : List Nat) (e : Line69) : Bool :=
  forceN (eHiL e.g e.d e.Q e.t) fun eh =>
  forceN (eLoL e.d e.Q e.t) fun el =>
  forceN (Nat.mul (Nat.sub e.S e.b0) D) fun sD =>
  and (and (and (and (Nat.blt 0 e.wd) (Nat.blt 0 e.hd)) (and (Nat.blt 0 e.pd) (Nat.blt 0 e.cd)))
    (and (and (Nat.blt 0 e.fd) (Nat.blt 0 e.hn)) (and (Nat.blt 0 e.cn) (and (Nat.blt 0 e.N) (Nat.blt 0 e.r)))))
  (and (and (and (Nat.blt e.b0 e.S) (Nat.blt 0 el)) (and (Nat.blt e.fd (Nat.mul e.fn M))
      (and (Nat.beq (lenL sq) 4096) (sqCert 1 sq))))
    (and (and (and (Nat.beq (lenL e.gk) 64) (gkCert e.r 1 e.gk))
        (and (Nat.ble (Nat.mul (Nat.mul eh e.r) (Nat.mul D D)) (Nat.mul (Nat.mul e.cJ e.cJ) M))
          (Nat.ble (Nat.mul (Nat.mul (Nat.mul eh e.r) e.N) (Nat.mul D D)) (Nat.mul (Nat.mul e.cI e.cI) M))))
      (and (and
        -- N2: M/e₋ ≤ (S (fM − 1))², 1 ≤ 16 b₀² (fM − 1)
        (Nat.ble (Nat.mul M (Nat.mul (Nat.mul D e.fd) (Nat.mul D e.fd)))
          (Nat.mul el (Nat.mul (Nat.mul e.S (Nat.sub (Nat.mul e.fn M) e.fd)) (Nat.mul e.S (Nat.sub (Nat.mul e.fn M) e.fd)))))
        (Nat.ble (Nat.mul (Nat.mul D D) e.fd) (Nat.mul (Nat.mul 16 (Nat.mul e.b0 e.b0)) (Nat.sub (Nat.mul e.fn M) e.fd))))
        (and
        -- the ceiling: N (w + h) ≤ K
        (Nat.ble (Nat.mul e.N (Nat.add (Nat.mul e.wn e.hd) (Nat.mul e.hn e.wd))) (Nat.mul e.K (Nat.mul e.wd e.hd)))
        (forceN (sumS (coefU e.wn e.wd e.hn e.hd) 4096) fun sx =>
         forceN (sumS (coefU e.pn e.pd e.cn e.cd) 4096) fun sy =>
         forceN (axS e.wn e.wd e.hn e.hd e.cJ sD 1 sq) fun ej =>
         forceN (axS e.pn e.pd e.cn e.cd e.cI sD 1 sq) fun ei =>
         forceN (l1S e.wn e.wd e.hn e.hd e.pn e.pd e.cn e.cd e.N 1 e.gk) fun l1 =>
         finalQ e sx sy ej ei l1)))))

end F12S.R6.L4
