import R6Check69

/-!
# Round 7, leg 4: the row checker at a cost bound `Mc` (builder F), Mathlib-free

Builder D's checker `R6Check69` (namespace `F12S.R6.C69`) with its one constant `M = 16·10⁶` split as in
`F12S/DESIGN-ROUND7.md` §2.1: `sideOK` (PG (3), `SideOK`) stays at `16·10⁶` and is reused unchanged; `Z₀`, the
N2 bounds on `S`, `b₀` and the elimination bound use the parameter `Mc` (instantiated at `M9 = 10⁹` for the five
residual rows). Every other piece of D's checker (`n4OK`, `n5OK`, `n6OK`, `chordsAux`, `tabsMatch`, `dirsEq`,
`tabOK`, …) does not mention `M` and is used as it is. Only the `M`-dependent definitions are redefined here, with
names that are in no sketch and not in D's files.
-/

namespace F12S.R7.C9

open F12S.R6.Enc F12S.R6.C69

/-- `Z₀ = ⌊Mc/e₊⌋` -/
def Z0M (Mc : Nat) (r : Row69) : Nat := Nat.div Mc (eHiN r.g r.d r.Q r.t)

/-- N1 and N2 at `Mc` (`sideOK` at `16·10⁶`; certificates of `Z₀ = Z0M Mc r`; N2 with `Mc`) -/
def n12OKM (Mc : Nat) (r : Row69) : Bool :=
  and (and (sideOK r) (and (Nat.blt 0 r.mu) (Nat.blt r.b0 r.S)))
    (and (and (Nat.blt 2048 (Z0M Mc r)) (forceN (Z0M Mc r) (certOK r)))
  (and (Nat.ble (Nat.mul Mc (Nat.mul (Nat.mul D r.fd) (Nat.mul D r.fd)))
          (Nat.mul (eLoN r.d r.Q r.t) (Nat.mul (Nat.mul r.S (Nat.sub (Nat.mul r.fn Mc) r.fd))
            (Nat.mul r.S (Nat.sub (Nat.mul r.fn Mc) r.fd)))))
       (Nat.ble (Nat.mul (Nat.mul D D) r.fd) (Nat.mul (Nat.mul 16 (Nat.mul r.b0 r.b0)) (Nat.sub (Nat.mul r.fn Mc) r.fd)))))

/-- N3 at `Mc` (D's `chordsAux` with `Z₀ = Z0M Mc r`) -/
def n3OKM (Mc : Nat) (sq : List Nat) (tx ty : Tab69) (r : Row69) : Bool :=
  forceN (Z0M Mc r) fun Z0 => forceN (sD r) fun s => chordsAux sq tx ty r Z0 s 0 r.dirs

/-- one signed direction at `Mc`: a survivor, or `L³t² + g n³ Q² ≠ 0` and `e₊ · cap · |L³t² + g n³ Q²| < Mc` -/
def elimOneM (Mc : Nat) (r : Row69) (ep : Nat) (L : Nat) (n : Int) (cap : Nat) : Bool :=
  let v : Int := Int.add (Int.mul (Int.ofNat (Nat.mul (Nat.pow L 3) (Nat.mul r.t r.t))) 1)
    (Int.mul (Int.mul (Int.ofNat r.g) (Int.mul n (Int.mul n n))) (Int.ofNat (Nat.mul r.Q r.Q)))
  or (memSurv L n r.surv)
     (and (not (Nat.beq v.natAbs 0)) (Nat.blt (Nat.mul (Nat.mul ep cap) v.natAbs) Mc))

def n7AuxM (Mc : Nat) (r : Row69) (ep : Nat) : List Dir69 → Bool
  | [] => true
  | e :: l => and (and (elimOneM Mc r ep e.L (Int.ofNat e.N) e.cap)
      (elimOneM Mc r ep e.L (Int.negSucc (Nat.sub e.N 1)) e.cap)) (n7AuxM Mc r ep l)

def n7OKM (Mc : Nat) (r : Row69) : Bool := forceN (eHiN r.g r.d r.Q r.t) fun ep => n7AuxM Mc r ep r.dirs

/-- the whole check of one row at `Mc` (D's `check69` with N1/N2, N3, N7 at `Mc`) -/
def check69M (Mc : Nat) (sq sq64 : List Nat) (pp : List (Nat × Nat × Nat)) (cls : List (List Nat)) (tx ty : Tab69)
    (r : Row69) : Bool :=
  and (and (and (tabsMatch tx ty r) (dirsEq r.dirs (primAll 32))) (and (n12OKM Mc r) (n3OKM Mc sq64 tx ty r)))
      (and (and (n4OK cls r) (n5OK sq pp tx ty r)) (and (n6OK sq64 tx ty r) (n7OKM Mc r)))

/-- the cost bound of round 7 (`= F12S.R7.M9`; a literal here so that this module stays Mathlib-free) -/
def Mc9 : Nat := 1000000000

end F12S.R7.C9
