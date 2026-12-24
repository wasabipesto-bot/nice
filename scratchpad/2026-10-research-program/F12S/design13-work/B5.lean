/-! micro-benchmark 5: as 4, with the recursion written through `Nat.rec` by hand (no `brecOn`) -/
def labCr (m x k : Nat) : Nat :=
  Nat.div (Nat.mul (Nat.add m 1)
    (Nat.mod (Nat.mul (Nat.mul (Nat.mul x x) x)
      (Nat.add (Nat.add (Nat.mul (Nat.mul m m) (Nat.div (Nat.mul k (Nat.sub k 1)) 2)) (Nat.mul m k)) 1))
      (Nat.mul (Nat.mul m m) m))) (Nat.mul (Nat.mul m m) m)
def loopLabR (m x : Nat) (fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun f ih acc => cond (Nat.ble 0 (Nat.mod (Nat.add acc (labCr m x (Nat.add f 2))) 1000003))
      (ih (Nat.mod (Nat.add acc (labCr m x (Nat.add f 2))) 1000003)) false) fuel
theorem b5 : loopLabR (Nat.mul 9 (Nat.pow 2 57)) 123456789123456789 200000 0 = true := by decide +kernel
