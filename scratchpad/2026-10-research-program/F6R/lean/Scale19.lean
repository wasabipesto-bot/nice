/- Kernel-cost probe (F6R): Lumen-style expand + bitmask tally on a synthetic root at k = 19.
   Only the cost is measured; the value of the count is irrelevant (the comparison is always true). -/
namespace F6R.Scale
def expand (b : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | t+1, n => if n = 0 then [] else n%b :: expand b t (n/b)
def tally : List Nat → Nat → Nat → Nat
  | [], _, c => c
  | x::xs, m, c => tally xs (m ||| 2^x) (if m.testBit x then c else c+1)
def bb : Nat := 2^19
def LL : Nat := (bb + 3) / 5
def nn : Nat := 3 * bb^(LL-1) + (bb^(LL-1) - 1) / 7 + 12345
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000
theorem probe : tally (expand bb (2*LL) (nn^2) ++ expand bb (3*LL) (nn^3)) 0 0 ≤ bb := by
  decide +kernel
end F6R.Scale
