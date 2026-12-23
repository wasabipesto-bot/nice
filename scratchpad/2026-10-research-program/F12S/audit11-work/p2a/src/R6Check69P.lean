import R6Enc

/-!
# Round 6: the prime-power list check `ppOK` (`R6Check69P`), builder B; no Mathlib

`ppOK pp = true` says: the first components of `pp` are, in increasing order, exactly the `q` with `2 ≤ q ≤ 2048`,
`5 ∤ q` that are prime powers; each entry `(q, p, lp)` has `p` the least prime factor of `q` and the log
certificate `p^256 ≤ 2^lp` (`Enc.logUpOK 256 p 1 lp`, i.e. `log₂ p ≤ lp/256`). Soundness: `R6Check69SoundP`.
Kernel-friendly characterisation: `mf q` (least divisor ≥ 2 by trial division up to `√q`, structural fuel) and
`strip p q` (divide out `p`); `q` is a prime power iff `strip (mf q) q = 1`.
-/

namespace F12S.R6.PP

open F12S.R6.Enc

/-- trial division: the least divisor `≥ d` of `q`, or `q` once `d² > q` -/
def mfAux (q : Nat) : Nat → Nat → Nat
  | 0, _ => q
  | f + 1, d => cond (Nat.blt q (Nat.mul d d)) q (cond (Nat.beq (Nat.mod q d) 0) d (mfAux q f (Nat.add d 1)))

/-- the least divisor `≥ 2` of `q` (= `Nat.minFac q` for `q ≥ 2`) -/
def mf (q : Nat) : Nat := mfAux q q 2

/-- divide out `p` (fuel `f`) -/
def stripAux (p : Nat) : Nat → Nat → Nat
  | 0, q => q
  | f + 1, q => cond (Nat.beq (Nat.mod q p) 0) (stripAux p f (Nat.div q p)) q

def strip (p q : Nat) : Nat := stripAux p q q

/-- `q` is a prime power not divisible by 5 -/
def isPP5 (q : Nat) : Bool := and (Nat.beq (strip (mf q) q) 1) (Nat.blt 0 (Nat.mod q 5))

/-- the specification list: `q = 2 … 2048` with `isPP5 q` -/
def specPP : List Nat := (List.range' 2 2047).filter isPP5

/-- the check -/
def ppOK (pp : List (Nat × Nat × Nat)) : Bool :=
  and (pp.map Prod.fst == specPP) (pp.all fun e => and (Nat.beq e.2.1 (mf e.1)) (logUpOK 256 e.2.1 1 e.2.2))

end F12S.R6.PP
