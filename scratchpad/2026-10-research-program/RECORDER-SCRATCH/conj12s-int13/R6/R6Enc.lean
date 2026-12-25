/-!
# Round 6, leg 4: the Mathlib-free checker of the numeric enclosures (`R6Enc`), no imports

Taken over from the evaluator pilot (`F12S/e0-work/src/`), renamed into namespace `F12S.R6.Enc`:
- from `EvalDefs.lean` (sha256 3f1abb0527f4359d6ee2d5ef35aab3005518ec74660ce37d3cb8903d09fb7e0d): the grid `D`, π,
  `cdiv`, `redN`, `xLo`, `xHi`, `pe8`, `pe10`, `po`, `sden`, `sinHiX`, `absSinHiN`, `absSinHi`, `sumS`, `sumB`,
  `coefU` (the pilot's `coefHi`), `checkS`, `checkB`; the lower sine (`sinLoX`, `absSinLoN`, `absSinLo`) is dropped
  (DESIGN-ROUND6 §3.2: no lower bound of a sine is needed);
- from `EvalRoot.lean` (sha256 9db91e411f1d916bd03e9a7938dbb55a710a6952c953d00c136c4c9955a9ca74): `rootLoOK`,
  `rootHiOK`, `rootLoOKQ`, `rootHiOKQ`, `logUpOK`, `logLoOK`, `allS`.

All quantities are natural numbers read as `n / D` (or `n / D²` for products); upper bounds round up.
Every arithmetic operation is an explicit `Nat.add`/`Nat.mul`/… application (the pilot measured 2.6× faster
kernel evaluation than through the `HAdd`/`HMul` instances). Soundness: `R6EncSound.lean`.
-/

namespace F12S.R6.Enc

/-- The grid: values are `n / D`. -/
def D : Nat := 18446744073709551616

/-- π ∈ (piLoN/piDen, piHiN/piDen), from Mathlib's `Real.pi_gt_d20`, `Real.pi_lt_d20`. -/
def piLoN : Nat := 314159265358979323846
def piHiN : Nat := 314159265358979323847
def piDen : Nat := 100000000000000000000

/-- Ceiling division (for `b > 0`). -/
def cdiv (a b : Nat) : Nat := Nat.div (Nat.sub (Nat.add a b) 1) b

/-- `m ↦ min(m, b - m)`. -/
def redN (m b : Nat) : Nat := cond (Nat.blt b (Nat.mul 2 m)) (Nat.sub b m) m

/-- Grid enclosure of `x = π m / b`. -/
def xLo (m b : Nat) : Nat := Nat.div (Nat.mul (Nat.mul piLoN m) D) (Nat.mul piDen b)
def xHi (m b : Nat) : Nat := cdiv (Nat.mul (Nat.mul piHiN m) D) (Nat.mul piDen b)

/-- Taylor partial sums of `sin` at `x = n / D`, as exact integers over the common denominator
`21! · D^21`: `pe8 n - po n = 21!·D^21·Σ_{i<10} (-1)^i x^(2i+1)/(2i+1)!` and `pe10 n - po n` the same
with 11 terms. The coefficients are `21!/(2i+1)! · D^(20-2i)`. -/
def pe8 (n : Nat) : Nat :=
  Nat.add (Nat.add (Nat.add (Nat.add
    (Nat.mul (Nat.mul 51090942171709440000 (Nat.pow D 20)) n)
    (Nat.mul (Nat.mul 425757851430912000 (Nat.pow D 16)) (Nat.pow n 5)))
    (Nat.mul (Nat.mul 140792940288000 (Nat.pow D 12)) (Nat.pow n 9)))
    (Nat.mul (Nat.mul 8204716800 (Nat.pow D 8)) (Nat.pow n 13)))
    (Nat.mul (Nat.mul 143640 (Nat.pow D 4)) (Nat.pow n 17))
def pe10 (n : Nat) : Nat := Nat.add (pe8 n) (Nat.pow n 21)
def po (n : Nat) : Nat :=
  Nat.add (Nat.add (Nat.add (Nat.add
    (Nat.mul (Nat.mul 8515157028618240000 (Nat.pow D 18)) (Nat.pow n 3))
    (Nat.mul (Nat.mul 10137091700736000 (Nat.pow D 14)) (Nat.pow n 7)))
    (Nat.mul (Nat.mul 1279935820800 (Nat.pow D 10)) (Nat.pow n 11)))
    (Nat.mul (Nat.mul 39070080 (Nat.pow D 6)) (Nat.pow n 15)))
    (Nat.mul (Nat.mul 420 (Nat.pow D 2)) (Nat.pow n 19))
/-- `21! · D^20` -/
def sden : Nat := Nat.mul 51090942171709440000 (Nat.pow D 20)

/-- If `l/D ≤ x ≤ h/D` and `0 ≤ x ≤ 2` then `sin x ≤ sinHiX l h / D` (upper bound only). -/
def sinHiX (l h : Nat) : Nat := cdiv (Nat.sub (pe10 h) (po l)) sden

/-- Grid upper bound of `|sin (π a / b)|`, `a b : ℕ`, `b > 0`. -/
def absSinHiN (a b : Nat) : Nat :=
  sinHiX (xLo (redN (Nat.mod a b) b) b) (xHi (redN (Nat.mod a b) b) b)

/-- Grid upper bound of `|sin (π a / b)|`, `a : ℤ`, `b > 0`. -/
def absSinHi (a : Int) (b : Nat) : Nat := absSinHiN a.natAbs b

/-! ## Loops -/

/-- `Σ_{j=1}^{n} f j` (structural recursion on a `Nat`). -/
def sumS (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => Nat.add (sumS f n) (f (n + 1))

/-- `Σ_{j ∈ [lo, lo + 2^d)} f j` (binary splitting). -/
def sumB (f : Nat → Nat) (lo : Nat) : Nat → Nat
  | 0 => f lo
  | d + 1 => Nat.add (sumB f lo d) (sumB f (Nat.add lo (Nat.pow 2 d)) d)

/-! ## The coefficient bound `coefU` (the pilot's `coefHi`) -/

/-- Upper bound, on the grid `D²`, of `|sin(π w j)| |sin(π h j)| / (π² h j²)` with `w = wn/wd`,
`h = hn/hd` (`wn, hn ≥ 0`; signs do not matter for `|sin|`). -/
def coefU (wn wd hn hd : Nat) (j : Nat) : Nat :=
  cdiv (Nat.mul (Nat.mul (Nat.mul (absSinHiN (Nat.mul wn j) wd) (absSinHiN (Nat.mul hn j) hd)) hd)
      (Nat.mul piDen piDen))
    (Nat.mul (Nat.mul (Nat.mul piLoN piLoN) hn) (Nat.mul j j))

/-- `Σ_{j=1}^{N} coefU j ≤ (cn/cd) · D²` -/
def checkS (N wn wd hn hd cn cd : Nat) : Bool :=
  Nat.ble (Nat.mul cd (sumS (coefU wn wd hn hd) N)) (Nat.mul cn (Nat.mul D D))

/-- the same for `j = lo … lo + 2^d - 1` -/
def checkB (lo d wn wd hn hd cn cd : Nat) : Bool :=
  Nat.ble (Nat.mul cd (sumB (coefU wn wd hn hd) lo d)) (Nat.mul cn (Nat.mul D D))

/-! ## Certificate checks (from the pilot's `EvalRoot.lean`; its in-kernel candidate functions `force`,
`rootNewton`, `rootFloor`, `rootLo`, `rootHi`, `logLo`, `logUp` are NOT taken over: candidates come from the
generator as certificates) -/

/-- grid root certificates: `rootLoOK k p q r` checks `(r/D)^k ≤ p/q`, `rootHiOK k p q R` checks `p/q ≤ (R/D)^k` -/
def rootLoOK (k p q r : Nat) : Bool := Nat.ble (Nat.mul (Nat.pow r k) q) (Nat.mul p (Nat.pow D k))
def rootHiOK (k p q R : Nat) : Bool := Nat.ble (Nat.mul p (Nat.pow D k)) (Nat.mul (Nat.pow R k) q)

/-- rational root certificates: `(u/v)^k ≤ p/q` -/
def rootLoOKQ (k p q u v : Nat) : Bool := Nat.ble (Nat.mul (Nat.pow u k) q) (Nat.mul p (Nat.pow v k))
/-- `p/q ≤ (u/v)^k` -/
def rootHiOKQ (k p q u v : Nat) : Bool := Nat.ble (Nat.mul p (Nat.pow v k)) (Nat.mul (Nat.pow u k) q)

/-- `(p/q)^m ≤ 2^a`, i.e. `log₂(p/q) ≤ a/m` -/
def logUpOK (m p q a : Nat) : Bool := Nat.ble (Nat.pow p m) (Nat.mul (Nat.pow 2 a) (Nat.pow q m))
/-- `2^a ≤ (p/q)^m`, i.e. `a/m ≤ log₂(p/q)` -/
def logLoOK (m p q a : Nat) : Bool := Nat.ble (Nat.mul (Nat.pow 2 a) (Nat.pow q m)) (Nat.pow p m)

/-- `∀ j ∈ [1, n], f j = true` (the recursive call in tail position: the kernel then iterates
instead of recursing; `and (allS f n) (f (n+1))` hits "deep recursion" at n = 4,096) -/
def allS (f : Nat → Bool) : Nat → Bool
  | 0 => true
  | n + 1 => and (f (n + 1)) (allS f n)

end F12S.R6.Enc
