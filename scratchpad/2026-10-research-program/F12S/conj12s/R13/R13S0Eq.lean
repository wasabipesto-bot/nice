import R13Chk

/-!
# Round 13, leg S0: the checker `R13Chk` in ordinary notation (`R13S0Eq`)

Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Design: `F12S/DESIGN-ROUND13.md`, leg S0.

One `rfl` lemma per definition of the frozen checker `R13Chk` (for a recursion on fuel: one for fuel `0` and one
for `fuel + 1`; for `excOK`: one for `[]` and one for a cons), restating it with `+`, `*`, `/`, `%`, `-`, `^`,
`&&`, `||`, `!`. The boolean comparisons stay `Nat.beq`, `Nat.ble`, `Nat.blt` and the branches stay `cond`: an
`if` on a variable is not definitionally the checker's `cond`, so it could not be proved by `rfl`; the soundness
legs turn them into propositions with `Nat.beq_eq`, `Nat.ble_eq`, `Nat.blt_eq` and `cond_true`, `cond_false`.
The soundness legs rewrite with these lemmas and never unfold a raw definition of `R13Chk` by `simp`.

`exc` is the frozen data table (185 entries); no soundness leg reads an entry (S2 is proved for `excOK` on any
list), so its lemma `s0_exc` only names the table's value at an exponent beyond the table.
-/

namespace F12S.R13

/-- `E` -/
theorem s0_E (m : Nat) : R13K.E m = (111 * m + 1249) / 1250 := rfl

/-- `labC` -/
theorem s0_labC (m x k : Nat) :
    R13K.labC m x k =
      (m + 1) * ((x * x * x * (m * m * (k * (k - 1) / 2) + m * k + 1)) % (m * m * m)) / (m * m * m) := rfl

/-- `labCn` -/
theorem s0_labCn (m x n : Nat) :
    R13K.labCn m x n =
      (m + 1) * ((x * x * x * (m * m * (n * (n + 1) / 2) - m * n + 1)) % (m * m * m)) / (m * m * m) := rfl

/-- `labS` -/
theorem s0_labS (m x a : Nat) :
    R13K.labS m x a = (m + 1) * ((x * x * (1 + m * a)) % (m * m)) / (m * m) := rfl

/-- `labSn` -/
theorem s0_labSn (m x a : Nat) :
    R13K.labSn m x a = (m + 1) * ((x * x * (m * a - 1)) % (m * m)) / (m * m) := rfl

/-- `nstep` -/
theorem s0_nstep (v z : Nat) :
    R13K.nstep v z =
      z * (18446744073709551618 - v * z % 18446744073709551616) % 18446744073709551616 := rfl

/-- `liftInv`, fuel `0` -/
theorem s0_liftInv_zero (v M p2 a : Nat) : R13K.liftInv v M p2 0 a = a := rfl

/-- `liftInv`, fuel `+ 1` -/
theorem s0_liftInv_succ (v M p2 fuel a : Nat) :
    R13K.liftInv v M p2 (fuel + 1) a =
      cond (Nat.beq (v * a % M) 1) a (R13K.liftInv v M p2 fuel (a + p2)) := rfl

/-- `invM` -/
theorem s0_invM (v M : Nat) :
    R13K.invM v M =
      R13K.liftInv v M (Nat.gcd M 18446744073709551616) 9
        (R13K.nstep v (R13K.nstep v (R13K.nstep v (R13K.nstep v (R13K.nstep v v)))) %
          Nat.gcd M 18446744073709551616) := rfl

/-- `lcg` -/
theorem s0_lcg (s : Nat) :
    R13K.lcg s = (s * 6364136223846793005 + 1442695040888963407) % 18446744073709551616 := rfl

/-- `findHi`, fuel `0` -/
theorem s0_findHi_zero (m x E B s g M iv seed : Nat) :
    R13K.findHi m x E B s g M iv 0 seed = false := rfl

/-- `findHi`, fuel `+ 1` -/
theorem s0_findHi_succ (m x E B s g M iv fuel seed : Nat) :
    R13K.findHi m x E B s g M iv (fuel + 1) seed =
      (let k := 2 + R13K.lcg seed % (E - 6)
       let z := R13K.labC m x k
       let a := ((cond (Nat.blt (z + s) m) z (z - 1) + m - B) % m / g * iv) % M
       cond (Nat.ble 1 a && (Nat.ble (a + 4) E && Nat.beq (R13K.labS m x a) z)) true
         (R13K.findHi m x E B s g M iv fuel (R13K.lcg seed))) := rfl

/-- `findLo`, fuel `0` -/
theorem s0_findLo_zero (m x E B s g M iv seed : Nat) :
    R13K.findLo m x E B s g M iv 0 seed = false := rfl

/-- `findLo`, fuel `+ 1` -/
theorem s0_findLo_succ (m x E B s g M iv fuel seed : Nat) :
    R13K.findLo m x E B s g M iv (fuel + 1) seed =
      (let n := 1 + R13K.lcg seed % E
       let z := R13K.labCn m x n
       let a := ((cond (Nat.blt z s) z (z - 1) + B + 1) % m / g * iv) % M
       cond (Nat.ble 3 a && (Nat.ble (a + 2) E && Nat.beq (R13K.labSn m x a) z)) true
         (R13K.findLo m x E B s g M iv fuel (R13K.lcg seed))) := rfl

/-- `exc`: beyond the table's exponents the table is empty -/
theorem s0_exc : R13K.exc 58 = [] := rfl

/-- `excOK`, the empty list -/
theorem s0_excOK_nil (m x E side : Nat) : R13K.excOK m x E side [] = false := rfl

/-- `excOK`, a cons -/
theorem s0_excOK_cons (m x E side x' sd p q : Nat) (rest : List (Nat × Nat × Nat × Nat)) :
    R13K.excOK m x E side ((x', sd, p, q) :: rest) =
      ((Nat.beq x' x && (Nat.beq sd side && (Nat.blt p q &&
          cond (Nat.beq side 1)
            (Nat.ble 2 p && (Nat.ble (q + 5) E && Nat.beq (R13K.labC m x p) (R13K.labC m x q)))
            (Nat.ble 1 p && (Nat.ble q E && Nat.beq (R13K.labCn m x p) (R13K.labCn m x q)))))) ||
        R13K.excOK m x E side rest) := rfl

/-- `endsOK` -/
theorem s0_endsOK (i m x : Nat) :
    R13K.endsOK i m x =
      (let s := x * x % m
       let g := Nat.gcd s m
       let iv := R13K.invM (s / g) (m / g)
       (R13K.findHi m x (R13K.E m) (x * x / m) s g (m / g) iv 1024 x ||
          R13K.excOK m x (R13K.E m) 1 (R13K.exc i)) &&
        (R13K.findLo m x (R13K.E m) (x * x / m) s g (m / g) iv 1024 (x + 1) ||
          R13K.excOK m x (R13K.E m) 0 (R13K.exc i))) := rfl

/-- `twoPart`, fuel `0` -/
theorem s0_twoPart_zero (c : Nat) : R13K.twoPart 0 c = 1 := rfl

/-- `twoPart`, fuel `+ 1` -/
theorem s0_twoPart_succ (fuel c : Nat) :
    R13K.twoPart (fuel + 1) c = cond (Nat.beq (c % 2) 0) (2 * R13K.twoPart fuel (c / 2)) 1 := rfl

/-- `rootAux`, fuel `0` -/
theorem s0_rootAux_zero (c a pw r : Nat) : R13K.rootAux c a 0 pw r = r := rfl

/-- `rootAux`, fuel `+ 1` -/
theorem s0_rootAux_succ (c a fuel pw r : Nat) :
    R13K.rootAux c a (fuel + 1) pw r =
      cond (Nat.beq (c * (r * r * r) % (2 * pw)) (a % (2 * pw)))
        (R13K.rootAux c a fuel (2 * pw) r) (R13K.rootAux c a fuel (2 * pw) (r + pw)) := rfl

/-- `lifts`, fuel `0` -/
theorem s0_lifts_zero (i m h c T P r j : Nat) : R13K.lifts i m h c T P r 0 j = true := rfl

/-- `lifts`, fuel `+ 1` -/
theorem s0_lifts_succ (i m h c T P r fuel j : Nat) :
    R13K.lifts i m h c T P r (fuel + 1) j =
      (let y := r + j * P
       cond (Nat.blt (h * y) m && (Nat.beq (c * (y * y * y) % m) T && (Nat.beq h 3 || !Nat.beq (y % 3) 0)))
           (Nat.beq (h * y + 3) m || R13K.endsOK i m (h * y)) true &&
         R13K.lifts i m h c T P r fuel (j + 1)) := rfl

/-- `chkCT` -/
theorem s0_chkCT (i h c T : Nat) :
    R13K.chkCT i h c T =
      (let f := R13K.twoPart 16 c
       cond (!Nat.beq (T % f) 0 || (Nat.beq (T / f % 2) 0 || !Nat.beq (T % Nat.gcd 9 c) 0))
         true
         (let P := 2 ^ i / f
          let r := R13K.rootAux (c / f) (T / f) (i - 1) 2 1 % P
          Nat.beq (c / f * (r * r * r) % P) (T / f % P) &&
            (Nat.beq (r % 2) 1 && R13K.lifts i (9 * 2 ^ i) h c T P r (9 * f / h + 1) 0))) := rfl

/-- `chkT`, fuel `0` -/
theorem s0_chkT_zero (i h c B τ : Nat) : R13K.chkT i h c B 0 τ = true := rfl

/-- `chkT`, fuel `+ 1` -/
theorem s0_chkT_succ (i h c B fuel τ : Nat) :
    R13K.chkT i h c B (fuel + 1) τ =
      (R13K.chkCT i h c ((9 * 2 ^ i + τ - B) % (9 * 2 ^ i)) && R13K.chkT i h c B fuel (τ + 1)) := rfl

/-- `chkJ`, fuel `0` -/
theorem s0_chkJ_zero (i h j : Nat) : R13K.chkJ i h 0 j = true := rfl

/-- `chkJ`, fuel `+ 1` -/
theorem s0_chkJ_succ (i h fuel j : Nat) :
    R13K.chkJ i h (fuel + 1) j =
      (cond (Nat.beq h 3) (R13K.chkT i 3 (3 * j) 49 99 0) (R13K.chkT i h (j / Nat.gcd j 9) 178 357 0) &&
        R13K.chkJ i h fuel (j + 1)) := rfl

/-- `chkU`, fuel `0` -/
theorem s0_chkU_zero (i u : Nat) : R13K.chkU i 0 u = true := rfl

/-- `chkU`, fuel `+ 1` -/
theorem s0_chkU_succ (i fuel u : Nat) :
    R13K.chkU i (fuel + 1) u =
      (R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) && R13K.chkU i fuel (u + 1)) := rfl

end F12S.R13
