import R13Chk
/-! micro-benchmark 2: 2,000 modular inverses modulo 9·2^57 (odd arguments prime to three or not: `inv` does not care) -/
def loopInv (M : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | f + 1, acc => bif Nat.ble 0 ((acc + R13K.inv (123456789123456789 + 2 * f) M) % 1000003) then loopInv M f ((acc + R13K.inv (123456789123456789 + 2 * f) M) % 1000003) else false
theorem b2 : loopInv (9 * 2 ^ 57) 2000 0 = true := by decide +kernel
