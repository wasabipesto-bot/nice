import R13Chk
/-! micro-benchmark 3: 2,000 cube roots modulo 2^57 -/
def loopRoot : Nat → Nat → Bool
  | 0, _ => true
  | f + 1, acc => bif Nat.ble 0 ((acc + R13K.rootAux 1 (2 * f + 12345) 56 2 1) % 1000003) then loopRoot f ((acc + R13K.rootAux 1 (2 * f + 12345) 56 2 1) % 1000003) else false
theorem b3 : loopRoot 2000 0 = true := by decide +kernel
