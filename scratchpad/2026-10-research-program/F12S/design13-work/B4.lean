/-! micro-benchmark 4: 200,000 cube labels at i = 57, written with the raw `Nat` functions (no type-class
projections for the kernel to unfold) -/
def labCr (m x k : Nat) : Nat :=
  Nat.div (Nat.mul (Nat.add m 1)
    (Nat.mod (Nat.mul (Nat.mul (Nat.mul x x) x)
      (Nat.add (Nat.add (Nat.mul (Nat.mul m m) (Nat.div (Nat.mul k (Nat.sub k 1)) 2)) (Nat.mul m k)) 1))
      (Nat.mul (Nat.mul m m) m))) (Nat.mul (Nat.mul m m) m)
def loopLabR (m x : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | f + 1, acc => cond (Nat.ble 0 (Nat.mod (Nat.add acc (labCr m x (Nat.add f 2))) 1000003))
      (loopLabR m x f (Nat.mod (Nat.add acc (labCr m x (Nat.add f 2))) 1000003)) false
theorem b4 : loopLabR (Nat.mul 9 (Nat.pow 2 57)) 123456789123456789 200000 0 = true := by decide +kernel
