import R8SCheck

/-!
# Round 9, leg L10 (builder I): the Mathlib-free checker of TL §4's progression tests (`checkProg62`)

One row `Prog62c` encodes a `Prog62` (`R9Defs`) as natural numbers: `Q`, `w = wn/wd`, `h = hn/hd`, `p = pn/pd`,
`c₀ = cn/cd`, `ρ = rn/rd`, and a root certificate `sQ ≥ √(M/Q)` (`Q·sQ² ≥ M`), `M = 10⁹`. The series upper values
are round 8's (`R8SCheck`): `normU`, `normU1` of a coefficient table `Tab55` (`tab55OK`), with round 8's
`sq55` for `√j`. Constants: `√M ≥ 31622` (31622² ≤ M), `√8 ≤ 28285/10⁴`. All comparisons are exact
(`NQ` pairs). Soundness: `R9D3CheckSound.lean`.
-/

namespace F12S.R9.P62

open F12S.R6.Enc F12S.R8.S.C55

structure Prog62c where
  Q : Nat
  wn : Nat
  wd : Nat
  hn : Nat
  hd : Nat
  pn : Nat
  pd : Nat
  cn : Nat
  cd : Nat
  rn : Nat
  rd : Nat
  sQ : Nat

/-- `M = 10⁹` -/
def M9 : Nat := 1000000000
/-- `31622 ≤ √M` -/
def rM : Nat := 31622

/-- the rational side conditions of `Prog62.OK` -/
def sideP (r : Prog62c) : Bool :=
  and (and (and (Nat.ble 1 r.Q) (Nat.ble r.Q 8))
           (and (and (Nat.blt 0 r.wd) (Nat.blt 0 r.hd)) (and (Nat.blt 0 r.pd) (and (Nat.blt 0 r.cd) (Nat.blt 0 r.rd)))))
    (and (and (and (Nat.blt 0 r.hn) (Nat.ble (Nat.mul r.hn r.wd) (Nat.mul r.wn r.hd)))
              (and (Nat.blt 0 r.cn) (Nat.ble (Nat.mul r.cn r.pd) (Nat.mul r.pn r.cd))))
         (and (and
            -- 10·(w + h)·M + 50 < M  (times wd·hd)
            (Nat.blt (Nat.add (Nat.mul (Nat.mul 10 (Nat.add (Nat.mul r.wn r.hd) (Nat.mul r.hn r.wd))) M9)
                        (Nat.mul 50 (Nat.mul r.wd r.hd)))
                     (Nat.mul (Nat.mul r.wd r.hd) M9))
            -- p + c₀ < 1
            (Nat.blt (Nat.add (Nat.mul r.pn r.cd) (Nat.mul r.cn r.pd)) (Nat.mul r.pd r.cd)))
          (and (Nat.blt 0 r.rn)
            -- 2 < f·M, f = ρ/Q
            (Nat.blt (Nat.mul 2 (Nat.mul r.rd r.Q)) (Nat.mul r.rn M9)))))

/-- `1 − α·8Q` with `α = 1/10 − 2ρ − 9/M`, over the denominator `10·rd·M`: `A − B` (`Nat.sub` = positive part) -/
def plA (r : Prog62c) : Nat :=
  Nat.add (Nat.add (Nat.mul (Nat.mul 10 r.rd) M9) (Nat.mul (Nat.mul (Nat.mul 160 r.Q) r.rn) M9))
    (Nat.mul (Nat.mul 720 r.Q) r.rd)
def plB (r : Prog62c) : Nat := Nat.mul (Nat.mul (Nat.mul 8 r.Q) r.rd) M9

/-- the plateau: `(1 − α t)₊/(2Q) + t/(2M) + 8ρ + 2/M + c₀ < p`, `t = 8Q` -/
def plateauP (r : Prog62c) : Bool :=
  qlt (qa (qa (Nat.sub (plA r) (plB r), Nat.mul (Nat.mul (Nat.mul 10 r.rd) M9) (Nat.mul 2 r.Q))
              (Nat.mul 8 r.Q, Nat.mul 2 M9))
          (qa (qa (Nat.mul 8 r.rn, r.rd) (2, M9)) (r.cn, r.cd)))
      (r.pn, r.pd)

/-- the root certificate `Q·sQ² ≥ M` -/
def certP (r : Prog62c) : Bool := Nat.ble M9 (Nat.mul r.Q (Nat.mul r.sQ r.sQ))

/-- the tables belong to `(w, h)` and `(p, c₀)` -/
def tabsP (tx ty : Tab55) (r : Prog62c) : Bool :=
  and (and (and (Nat.beq tx.an r.wn) (Nat.beq tx.ad r.wd)) (and (Nat.beq tx.hn r.hn) (Nat.beq tx.hd r.hd)))
      (and (and (Nat.beq ty.an r.pn) (Nat.beq ty.ad r.pd)) (and (Nat.beq ty.hn r.cn) (Nat.beq ty.hd r.cd)))

/-- `B₀` upper: `√8 ≤ 28285/10⁴` at `Q = 1`, `8` otherwise -/
def B0P (Q : Nat) : NQ := cond (Nat.beq Q 1) (28285, 10000) (8, 1)

/-- the off-line cost at the upper values, plus `p/4`, below `w`:
`B₀(D₁(1 − p + v) + 2(w + u)K)/√M + √(M/Q)(w + u)(1 − p + v)/(fM − 1) + p/4 < w` -/
def costP (sq : List Nat) (tx ty : Tab55) (r : Prog62c) : Bool :=
  fQ (normU tx) fun u => fQ (normU1 sq tx) fun D1 => fQ (normU ty) fun v => fQ (normU1 sq ty) fun K =>
  let w : NQ := (r.wn, r.wd)
  let omp : NQ := qa (Nat.sub r.pd r.pn, r.pd) v
  let wu : NQ := qa w u
  let first : NQ := qm (qm (B0P r.Q) (1, rM)) (qa (qm D1 omp) (qm (2, 1) (qm wu K)))
  let second : NQ := qm (qm (qm (r.sQ, 1) wu) omp) (Nat.mul r.rd r.Q, Nat.sub (Nat.mul r.rn M9) (Nat.mul r.rd r.Q))
  qlt (qa (qa first second) (r.pn, Nat.mul 4 r.pd)) w

/-- the whole check of one test -/
def checkProg62 (sq : List Nat) (tx ty : Tab55) (r : Prog62c) : Bool :=
  and (and (sideP r) (tabsP tx ty r)) (and (and (plateauP r) (certP r)) (costP sq tx ty r))

end F12S.R9.P62
