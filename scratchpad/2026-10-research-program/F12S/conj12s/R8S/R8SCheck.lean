import R6Enc

/-!
# Round 8, leg S6: the Mathlib-free row checker of `c12_55s` (`check55`), builder F

A port of layer I's probe `C55sProbe` (divisor-ranks `bounds.py` `cost`, error bound (1) of `PROOF.md` §1) to
round 6's grid `D = 2^64` (`R6Enc`): the sine bound is `R6Enc.coefU`; square roots, fourth, sixth and eighth roots
are certificates from our generator `gen/gen55.py` (checked here by one multiplication each); the maxima of
`b0U`, `b1U`, `b2`, `zc` are list maxima; the final inequality is exact rational arithmetic (`NQ` pairs, no
rounding). Soundness: `R8SCheckSound*.lean`.

Data:
- `Tab55`: one coefficient table `xs_j ≥ D·|coef (an/ad) (hn/hd) j|`, `j = 1 … 4096` (`tab55OK`, once per table);
- `sq`: `sq_j ≥ √j·D`, `j = 1 … 4096` (`sq55OK`, once);
- `Row55c`: the row's parameters as exact fractions, its left side `ln/ld`, the root certificates
  `Ac ≥ D·a^(1/4)`, `Vc ≥ D·(a²80³/4)^(1/6)`, `Wc ≥ D·(a³80⁶/27)^(1/8)`, `sc ≥ D·√(M/7)` (`a = 7Q²/M`), and the
  central maxima `zs_n ≥ D·max_{0≤i≤25} (i²+n²)^(1/4) yy_i` (n = 1 … 4096).

Kernel discipline as in `R6Check69`: explicit `Nat.*` applications, values used twice forced first (`fN`, `fQ`).
-/

namespace F12S.R8.S.C55

open F12S.R6.Enc

/-! ## Helpers -/

def fN {α : Type} (n : Nat) (k : Nat → α) : α :=
  match n with
  | 0 => k 0
  | m + 1 => k (m + 1)

/-- nonnegative rationals `(numerator, denominator)` -/
abbrev NQ := Nat × Nat

def fQ {α : Type} (a : NQ) (k : NQ → α) : α := fN a.1 fun n => fN a.2 fun d => k (n, d)

def qa (a b : NQ) : NQ := (Nat.add (Nat.mul a.1 b.2) (Nat.mul b.1 a.2), Nat.mul a.2 b.2)
def qm (a b : NQ) : NQ := (Nat.mul a.1 b.1, Nat.mul a.2 b.2)
def qlt (a b : NQ) : Bool := Nat.blt (Nat.mul a.1 b.2) (Nat.mul b.1 a.2)
def qle (a b : NQ) : Bool := Nat.ble (Nat.mul a.1 b.2) (Nat.mul b.1 a.2)

def lenL {α : Type} : List α → Nat
  | [] => 0
  | _ :: l => Nat.add 1 (lenL l)

def sumL : List Nat → Nat
  | [] => 0
  | a :: l => Nat.add a (sumL l)

/-- `Σ a_k b_k` over the common length -/
def dotL : List Nat → List Nat → Nat
  | a :: l, b :: m => Nat.add (Nat.mul a b) (dotL l m)
  | _, _ => 0

def zipMul : List Nat → List Nat → List Nat
  | a :: l, b :: m => Nat.mul a b :: zipMul l m
  | _, _ => []

/-- the maximum of a list (0 for the empty list) -/
def maxL : List Nat → Nat
  | [] => 0
  | a :: l => Nat.max a (maxL l)

def takeN : Nat → List Nat → List Nat
  | 0, _ => []
  | _ + 1, [] => []
  | n + 1, a :: l => a :: takeN n l

def dropN : Nat → List Nat → List Nat
  | 0, l => l
  | _ + 1, [] => []
  | n + 1, _ :: l => dropN n l

/-- `Σ_{b < nb}` of the maximum of block `b` of length `L` -/
def blkMaxSum (L : Nat) : Nat → List Nat → Nat
  | 0, _ => 0
  | nb + 1, l => Nat.add (maxL (takeN L l)) (blkMaxSum L nb (dropN L l))

/-! ## Shared data -/

/-- `sq_j² ≥ j·D²` for `j = j0, j0 + 1, …` -/
def sqAux : Nat → List Nat → Bool
  | _, [] => true
  | j, a :: l => and (Nat.ble (Nat.mul j (Nat.mul D D)) (Nat.mul a a)) (sqAux (Nat.add j 1) l)

def sq55OK (sq : List Nat) : Bool := and (Nat.beq (lenL sq) 4096) (sqAux 1 sq)

structure Tab55 where
  an : Nat
  ad : Nat
  hn : Nat
  hd : Nat
  xs : List Nat

/-- `coefU j ≤ x_j · D` for `j = j0, j0 + 1, …` -/
def colAux (an ad hn hd : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | j, a :: l => and (Nat.ble (coefU an ad hn hd j) (Nat.mul a D)) (colAux an ad hn hd (Nat.add j 1) l)

def tab55OK (t : Tab55) : Bool :=
  and (and (Nat.beq (lenL t.xs) 4096) (colAux t.an t.ad t.hn t.hd 1 t.xs))
    (and (Nat.blt 0 t.ad) (and (Nat.blt 0 t.hn) (Nat.blt 0 t.hd)))

/-! ## The row -/

structure Row55c where
  tag : Nat
  Q : Nat
  fn : Nat
  fd : Nat
  wn : Nat
  wd : Nat
  hn : Nat
  hd : Nat
  pn : Nat
  pd : Nat
  cn : Nat
  cd : Nat
  ln : Nat
  ld : Nat
  Ac : Nat
  Vc : Nat
  Wc : Nat
  sc : Nat
  zs : List Nat

/-- `M = 9·10¹²` -/
def M : Nat := 9000000000000

/-- `1/π² ≤ piDen²/piLoN²` -/
def ipi2 : NQ := (Nat.mul piDen piDen, Nat.mul piLoN piLoN)

/-- `u = 2 Σ_{n ≤ 4096} x_n + 2/(π² h 4096)` and `u₁ = 2 Σ √n x_n + 4/(π² h 64)` from a table -/
def normU (t : Tab55) : NQ := qa (Nat.mul 2 (sumL t.xs), D) (qm ipi2 (Nat.mul 2 t.hd, Nat.mul t.hn 4096))
def normU1 (sq : List Nat) (t : Tab55) : NQ :=
  qa (Nat.mul 2 (dotL t.xs sq), Nat.mul D D) (qm ipi2 (Nat.mul 4 t.hd, Nat.mul t.hn 64))

/-- `yy_25 = 1/(25π) ≤ Y25/D` -/
def Y25 : Nat := cdiv (Nat.mul piDen D) (Nat.mul 25 piLoN)

/-- `(i² + n²)·Y_i⁴ ≤ z⁴` for `i = i0, i0 + 1, …` over the list `ys` -/
def zAux (n z4 : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | i, y :: l => and (Nat.ble (Nat.mul (Nat.add (Nat.mul i i) (Nat.mul n n)) (Nat.pow y 4)) z4) (zAux n z4 (Nat.add i 1) l)

/-- the central maxima: for every `n = n0, …`: `(i² + n²) yy_i⁴ ≤ zs_n⁴` for `i = 1 … 24` (`yy_i = y_i`) and
`i = 25` (`yy_25 = Y25`); `i = 0` has `yy_0 = 0` -/
def zsAux (y24 : List Nat) : Nat → List Nat → Bool
  | _, [] => true
  | n, z :: l => fN (Nat.pow z 4) fun z4 =>
      and (and (zAux n z4 1 y24) (Nat.ble (Nat.mul (Nat.add 625 (Nat.mul n n)) (Nat.pow Y25 4)) z4))
        (zsAux y24 (Nat.add n 1) l)

/-- the root certificates (`a = 7Q²/M`) -/
def certOK (r : Row55c) : Bool :=
  and (and (Nat.ble (Nat.mul (Nat.mul 7 (Nat.mul r.Q r.Q)) (Nat.pow D 4)) (Nat.mul (Nat.pow r.Ac 4) M))
           (Nat.ble (Nat.mul (Nat.mul 49 (Nat.mul (Nat.pow r.Q 4) 512000)) (Nat.pow D 6))
                    (Nat.mul (Nat.pow r.Vc 6) (Nat.mul 4 (Nat.mul M M)))))
      (and (Nat.ble (Nat.mul (Nat.mul 343 (Nat.mul (Nat.pow r.Q 6) 262144000000)) (Nat.pow D 8))
                    (Nat.mul (Nat.pow r.Wc 8) (Nat.mul 27 (Nat.mul M (Nat.mul M M)))))
           (Nat.ble (Nat.mul M (Nat.mul D D)) (Nat.mul (Nat.mul r.sc r.sc) 7)))

/-- the rational side conditions of `Row55.OK` (and positive denominators, `p < 1`, `lhs` as a fraction) -/
def sideOK (r : Row55c) : Bool :=
  and (and (and (Nat.blt 0 r.wd) (Nat.blt 0 r.hd)) (and (Nat.blt 0 r.pd) (and (Nat.blt 0 r.cd)
    (and (Nat.blt 0 r.fd) (Nat.blt 0 r.ld)))))
  (and (and (Nat.blt 0 r.hn) (Nat.ble (Nat.mul r.hn r.wd) (Nat.mul r.wn r.hd)))
  (and (and (Nat.blt 0 r.cn) (Nat.ble (Nat.mul r.cn r.pd) (Nat.mul r.pn r.cd)))
  (and (Nat.blt (Nat.add (Nat.mul r.wn r.hd) (Nat.mul r.hn r.wd)) (Nat.mul r.wd r.hd))
  (and (Nat.blt (Nat.add (Nat.mul r.pn r.cd) (Nat.mul r.cn r.pd)) (Nat.mul r.pd r.cd))
  (and (Nat.blt 0 r.fn) (Nat.blt (Nat.mul 2 r.fd) (Nat.mul r.fn M)))))))

/-- the tables belong to the row -/
def tabsMatch (tx ty : Tab55) (r : Row55c) : Bool :=
  and (and (and (Nat.beq tx.an r.wn) (Nat.beq tx.ad r.wd)) (and (Nat.beq tx.hn r.hn) (Nat.beq tx.hd r.hd)))
      (and (and (Nat.beq ty.an r.pn) (Nat.beq ty.ad r.pd)) (and (Nat.beq ty.hn r.cn) (Nat.beq ty.hd r.cd)))

/-- the upper values of the seven series and of `b₂` (`(u, u₁, v, v₁, C, b₀, b₁)`, `b₂`), as exact rationals -/
def cB (sq : List Nat) (tx ty : Tab55) (r : Row55c) : NQ :=
  qa (Nat.mul 2 (dotL tx.xs r.zs), Nat.mul D D)
     (qm (qm ipi2 (Nat.mul 4 tx.hd, Nat.mul tx.hn 64))
       (qm (Nat.min r.pn (Nat.sub r.pd r.pn), r.pd) (Nat.add 16777216 1600, 16777216)))
def b0B (ty : Tab55) : NQ :=
  qa (blkMaxSum 80 50 (dropN 40 ty.xs), D) (qm ipi2 (Nat.mul 4120 ty.hd, Nat.mul (Nat.mul 80 ty.hn) 16321600))
def b1B (sq : List Nat) (ty : Tab55) : NQ :=
  qa (blkMaxSum 80 50 (dropN 40 (zipMul ty.xs sq)), Nat.mul D D)
     (qm ipi2 (Nat.mul 8160 ty.hd, Nat.mul (Nat.mul 80 ty.hn) 254520))
def b2B (ty : Tab55) : NQ := (maxL (takeN 40 ty.xs), D)

/-- the error bound at the upper values (`Uc = min(Vc, Wc)`), and the condition `vB ≥ b2B + 2 b0B` under which
the rank tail is monotone in `U` -/
def errOK (sq : List Nat) (tx ty : Tab55) (r : Row55c) : Bool :=
  fQ (normU tx) fun u => fQ (normU1 sq tx) fun u1 => fQ (normU ty) fun v => fQ (normU1 sq ty) fun v1 =>
  fQ (cB sq tx ty r) fun C => fQ (b0B ty) fun b0 => fQ (b1B sq ty) fun b1 =>
  fQ (qa (b2B ty) (qm (2, 1) b0)) fun K =>
  fN (Nat.min r.Vc r.Wc) fun Uc =>
  let w : NQ := (r.wn, r.wd)
  let omp : NQ := (Nat.sub r.pd r.pn, r.pd)
  let A : NQ := (r.Ac, D)
  let ax : NQ := qm (qm A A) (qa (qm u1 omp) (qm v1 w))
  let size : NQ := qm (qm (qm (r.sc, D) (qa w u)) (qa omp v)) (r.fd, Nat.sub (Nat.mul r.fn M) r.fd)
  let lead : NQ := qm (qm (2, 1) A) (qa C (qm (2, 1) (qa (qm b0 u1) (qm b1 u))))
  let rest : NQ := qa (qm (qm (Uc, D) u) v) (qm (qm (Nat.sub r.Vc Uc, D) u) K)
  and (qle K v) (qlt (qa (qa ax size) (qa lead rest)) (r.ln, r.ld))

/-- the whole check of one row -/
def check55 (sq : List Nat) (tx ty : Tab55) (r : Row55c) : Bool :=
  and (and (and (sideOK r) (tabsMatch tx ty r)) (and (certOK r) (Nat.beq (lenL r.zs) 4096)))
      (and (zsAux (takeN 24 ty.xs) 1 r.zs) (errOK sq tx ty r))

end F12S.R8.S.C55
