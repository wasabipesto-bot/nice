import R6CheckLine

/-!
# Round 7, leg 3: the line checker at a general scale `Mv`, and at `M = 10⁹` (`R7CheckLine9`), builder B

A port of round 6's `R6CheckLine.checkLine` (builder B): the same body with the literal scale `M = 16·10⁶` replaced
by a parameter `Mv` (it enters only the `S`, `b₀` conditions N2, `fM > 1` and the certificates `cJ`, `cI`). The
encoded retest `L4.Line69`, all loops and the rational final comparison are round 6's, imported unchanged.
`checkLineM 16000000 = L4.checkLine` (`checkLineM_16`, in the soundness file). Mathlib-free.
-/

namespace F12S.R7.C9

open F12S.R6.Enc F12S.R6.L4

/-- the checker at a scale `Mv` (round 6: `Mv = 16·10⁶`, `L4.checkLine`; round 7: `Mv = 10⁹`) -/
def checkLineM (Mv : Nat) (sq : List Nat) (e : Line69) : Bool :=
  forceN (eHiL e.g e.d e.Q e.t) fun eh =>
  forceN (eLoL e.d e.Q e.t) fun el =>
  forceN (Nat.mul (Nat.sub e.S e.b0) D) fun sD =>
  and (and (and (and (Nat.blt 0 e.wd) (Nat.blt 0 e.hd)) (and (Nat.blt 0 e.pd) (Nat.blt 0 e.cd)))
    (and (and (Nat.blt 0 e.fd) (Nat.blt 0 e.hn)) (and (Nat.blt 0 e.cn) (and (Nat.blt 0 e.N) (Nat.blt 0 e.r)))))
  (and (and (and (Nat.blt e.b0 e.S) (Nat.blt 0 el)) (and (Nat.blt e.fd (Nat.mul e.fn Mv))
      (and (Nat.beq (lenL sq) 4096) (sqCert 1 sq))))
    (and (and (and (Nat.beq (lenL e.gk) 64) (gkCert e.r 1 e.gk))
        (and (Nat.ble (Nat.mul (Nat.mul eh e.r) (Nat.mul D D)) (Nat.mul (Nat.mul e.cJ e.cJ) Mv))
          (Nat.ble (Nat.mul (Nat.mul (Nat.mul eh e.r) e.N) (Nat.mul D D)) (Nat.mul (Nat.mul e.cI e.cI) Mv))))
      (and (and
        -- N2: Mv/e₋ ≤ (S (fM − 1))², 1 ≤ 16 b₀² (fM − 1)
        (Nat.ble (Nat.mul Mv (Nat.mul (Nat.mul D e.fd) (Nat.mul D e.fd)))
          (Nat.mul el (Nat.mul (Nat.mul e.S (Nat.sub (Nat.mul e.fn Mv) e.fd)) (Nat.mul e.S (Nat.sub (Nat.mul e.fn Mv) e.fd)))))
        (Nat.ble (Nat.mul (Nat.mul D D) e.fd) (Nat.mul (Nat.mul 16 (Nat.mul e.b0 e.b0)) (Nat.sub (Nat.mul e.fn Mv) e.fd))))
        (and
        -- the ceiling: N (w + h) ≤ K
        (Nat.ble (Nat.mul e.N (Nat.add (Nat.mul e.wn e.hd) (Nat.mul e.hn e.wd))) (Nat.mul e.K (Nat.mul e.wd e.hd)))
        (forceN (sumS (coefU e.wn e.wd e.hn e.hd) 4096) fun sx =>
         forceN (sumS (coefU e.pn e.pd e.cn e.cd) 4096) fun sy =>
         forceN (axS e.wn e.wd e.hn e.hd e.cJ sD 1 sq) fun ej =>
         forceN (axS e.pn e.pd e.cn e.cd e.cI sD 1 sq) fun ei =>
         forceN (l1S e.wn e.wd e.hn e.hd e.pn e.pd e.cn e.cd e.N 1 e.gk) fun l1 =>
         finalQ e sx sy ej ei l1)))))

/-- `10⁹` -/
def M9N : Nat := 1000000000

/-- the checker at `10⁹` -/
def checkLine9 (sq : List Nat) (e : Line69) : Bool := checkLineM M9N sq e

end F12S.R7.C9
