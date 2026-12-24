import R13Chk
/-! micro-benchmark 1: 20,000 cube labels at i = 57 -/
def loopLab (m x : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | f + 1, acc => bif Nat.ble 0 ((acc + R13K.labC m x (f + 2)) % 1000003) then loopLab m x f ((acc + R13K.labC m x (f + 2)) % 1000003) else false
theorem b1 : loopLab (9 * 2 ^ 57) 123456789123456789 20000 0 = true := by decide +kernel
