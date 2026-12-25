import R13S0Eq
import R14Chk
import R14Defs

/-!
# Round 14, leg S0 (`R14S0Eq`): the definitions of `R14Chk` in ordinary notation

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3) WITHOUT A FROZEN STATEMENT. Core Lean only (no Mathlib): the two
import lines above are the import list of the leg. The builder adds one `rfl` lemma per definition of `R14Chk`
(`s0_E14`, `s0_E14'`, `s0_sqOK_nil`, `s0_sqOK_cons`, `s0_endsOK14`, `s0_lifts14_zero`, `s0_lifts14_succ`,
`s0_chkCT14`, `s0_chkT14_zero`, `s0_chkT14_succ`, `s0_chkJ14_zero`, `s0_chkJ14_succ`, `s0_chkU14_zero`,
`s0_chkU14_succ`), as round 13's `R13S0Eq` does for `R13Chk`; the soundness legs rewrite with them and never
unfold a raw definition by `simp`. Part of a Lean check of the assembly of a written proof from named
hypotheses, not a Lean proof of conjecture 12.
-/

/-!
Builder's note: the third import line, `import R14Defs`, is an addition (phase-1 audit, note N1): with it the
lemmas below elaborate `3 * 2 ^ i`, `/`, `%` with the library's instances, as the statements of S3, S4 and S5 do,
so that a rewrite with these lemmas matches its consumers. The comparisons stay `Nat.beq`, `Nat.ble`, `Nat.blt`
and the branches stay `cond`, as in `R13S0Eq`. The tables `exc`, `exs`, `ret` are data; no lemma unfolds them
except `s0_exc14`, the value beyond the table's exponents.
-/

namespace F12S.R14

/-- `E` -/
theorem s0_E14 (m : Nat) : R14K.E m = (84 * m + 999) / 1000 := rfl

/-- `E'` -/
theorem s0_E14' (m : Nat) : R14K.E' m = (116 * m + 999) / 1000 := rfl

/-- `exc`: beyond the table's exponents the table is empty -/
theorem s0_exc14 : R14K.exc 58 = [] := rfl

/-- `sqOK`, the empty list -/
theorem s0_sqOK_nil (i m x E side : Nat) : R14K.sqOK i m x E side [] = false := rfl

/-- `sqOK`, a cons -/
theorem s0_sqOK_cons (i m x E side i' x' sd p a : Nat) (rest : List (Nat × Nat × Nat × Nat × Nat)) :
    R14K.sqOK i m x E side ((i', x', sd, p, a) :: rest) =
      ((Nat.beq i' i && (Nat.beq x' x && (Nat.beq sd side &&
          cond (Nat.beq side 1)
            (Nat.ble 2 p && (Nat.ble (p + 5) E && (Nat.ble 1 a && (Nat.ble (a + 4) E &&
              Nat.beq (R13K.labS m x a) (R13K.labC m x p)))))
            (Nat.ble 1 p && (Nat.ble p E && (Nat.ble 3 a && (Nat.ble (a + 2) E &&
              Nat.beq (R13K.labSn m x a) (R13K.labCn m x p)))))))) ||
        R14K.sqOK i m x E side rest) := rfl

/-- `endsOK` -/
theorem s0_endsOK14 (i m x : Nat) :
    R14K.endsOK i m x =
      (let s := x * x % m
       let g := Nat.gcd s m
       let iv := R13K.invM (s / g) (m / g)
       (R13K.findHi m x (R14K.E m) (x * x / m) s g (m / g) iv 1024 x ||
          (R13K.excOK m x (R14K.E m) 1 (R14K.exc i) ||
            (R14K.sqOK i m x (R14K.E m) 1 R14K.exs || R14K.sqOK i m x (R14K.E' m) 1 R14K.ret))) &&
        (R13K.findLo m x (R14K.E m) (x * x / m) s g (m / g) iv 1024 (x + 1) ||
          (R13K.excOK m x (R14K.E m) 0 (R14K.exc i) ||
            (R14K.sqOK i m x (R14K.E m) 0 R14K.exs || R14K.sqOK i m x (R14K.E' m) 0 R14K.ret)))) := rfl

/-- `lifts`, fuel `0` -/
theorem s0_lifts14_zero (i m h c T P r j : Nat) : R14K.lifts i m h c T P r 0 j = true := rfl

/-- `lifts`, fuel `+ 1` -/
theorem s0_lifts14_succ (i m h c T P r fuel j : Nat) :
    R14K.lifts i m h c T P r (fuel + 1) j =
      (let y := r + j * P
       cond (Nat.blt (h * y) m && (Nat.beq (c * (y * y * y) % m) T && (Nat.beq h 3 || !Nat.beq (y % 3) 0)))
           (R14K.endsOK i m (h * y)) true &&
         R14K.lifts i m h c T P r fuel (j + 1)) := rfl

/-- `chkCT` -/
theorem s0_chkCT14 (i h c T : Nat) :
    R14K.chkCT i h c T =
      (let f := R13K.twoPart 16 c
       cond (!Nat.beq (T % f) 0 || (Nat.beq (T / f % 2) 0 || !Nat.beq (T % Nat.gcd 3 c) 0))
         true
         (let P := 2 ^ i / f
          let r := R13K.rootAux (c / f) (T / f) (i - 1) 2 1 % P
          Nat.beq (c / f * (r * r * r) % P) (T / f % P) &&
            (Nat.beq (r % 2) 1 && R14K.lifts i (3 * 2 ^ i) h c T P r (3 * f / h + 1) 0))) := rfl

/-- `chkT`, fuel `0` -/
theorem s0_chkT14_zero (i h c B τ : Nat) : R14K.chkT i h c B 0 τ = true := rfl

/-- `chkT`, fuel `+ 1` -/
theorem s0_chkT14_succ (i h c B fuel τ : Nat) :
    R14K.chkT i h c B (fuel + 1) τ =
      (R14K.chkCT i h c ((3 * 2 ^ i + τ - B) % (3 * 2 ^ i)) && R14K.chkT i h c B fuel (τ + 1)) := rfl

/-- `chkJ`, fuel `0` -/
theorem s0_chkJ14_zero (i h j : Nat) : R14K.chkJ i h 0 j = true := rfl

/-- `chkJ`, fuel `+ 1` -/
theorem s0_chkJ14_succ (i h fuel j : Nat) :
    R14K.chkJ i h (fuel + 1) j =
      (cond (Nat.beq h 3) (R14K.chkT i 3 (9 * j) 31 63 0) (R14K.chkT i h (j / Nat.gcd j 3) 83 167 0) &&
        R14K.chkJ i h fuel (j + 1)) := rfl

/-- `chkU`, fuel `0` -/
theorem s0_chkU14_zero (i u : Nat) : R14K.chkU i 0 u = true := rfl

/-- `chkU`, fuel `+ 1` -/
theorem s0_chkU14_succ (i fuel u : Nat) :
    R14K.chkU i (fuel + 1) u =
      (R14K.chkCT i 3 18 ((3 * 2 ^ i + 12 * u - 443994) % (3 * 2 ^ i)) && R14K.chkU i fuel (u + 1)) := rfl

end F12S.R14
