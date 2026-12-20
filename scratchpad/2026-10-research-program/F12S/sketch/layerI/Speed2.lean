import Mathlib.Data.Rat.Floor
-- kernel speed probe 3: explicit Nat ops vs instances; Rat ops
def loopE : Nat → Nat → Nat
  | 0, acc => acc
  | n+1, acc => loopE n (Nat.mod (Nat.add acc (Nat.mul (Nat.mul (Nat.add n 1) (Nat.add n 1)) 12345678901234567)) 1000000000000000007)

def S : ℚ := 1000000000000
def rup (q : ℚ) : ℚ := ((⌈q * S⌉ : ℤ) : ℚ) / S

def loopQ : Nat → ℚ → ℚ
  | 0, acc => acc
  | n+1, acc => loopQ n (rup (acc + 3141592653589793 / (1000000000000000 * ((n:ℚ)+1)^2)))

#eval loopE 10000 0
#eval loopQ 1000 0
set_option profiler true
set_option profiler.threshold 1
theorem c1 : (loopE 10000 0 == 932715534930039772) = true := by decide +kernel
theorem c2 : (loopQ 1000 0 == 5164572758167 / 1000000000000) = true := by decide +kernel
