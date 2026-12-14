/- Kernel-cost probe (F6R): divide-and-conquer digits + value-range counting at k = 19, synthetic root.
   Cost only; no correctness lemmas (they would be needed for a real certificate). -/
namespace F6R.Fast
/-- the 2^d base-b digits of n (n < b^(2^d)), least significant first, zero-padded -/
def digsD (b : Nat) : Nat → Nat → List Nat
  | 0, n => [n % b]
  | d+1, n => digsD b d (n % b^(2^d)) ++ digsD b d (n / b^(2^d))
/-- number of distinct values of xs in [lo, lo + 2^d) (all entries assumed in that range) -/
def cnt : Nat → Nat → List Nat → Nat
  | _, _, [] => 0
  | 0, _, _ :: _ => 1
  | d+1, lo, xs => cnt d lo (xs.filter (fun x => x < lo + 2^d)) + cnt d (lo + 2^d) (xs.filter (fun x => lo + 2^d ≤ x))
def bb : Nat := 2^19
def LL : Nat := (bb + 3) / 5
def nn : Nat := 3 * bb^(LL-1) + (bb^(LL-1) - 1) / 7 + 12345
def dep : Nat := Nat.log2 (3*LL) + 1
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000
theorem probe : cnt 19 0 (digsD bb dep (nn^2) ++ digsD bb dep (nn^3)) ≤ bb := by
  decide +kernel
end F6R.Fast
