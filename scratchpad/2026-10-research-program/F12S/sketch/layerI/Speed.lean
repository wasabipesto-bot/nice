-- kernel speed probe 2
def loopT : Nat → Nat → Nat
  | 0, acc => acc
  | n+1, acc => loopT n (acc + 1)

def loopH : Nat → Nat → Nat
  | 0, acc => acc
  | n+1, acc => loopH n ((acc + (n+1)*(n+1)*12345678901234567*(n+3)*(n+5)*(n+7)*(n+9)*(n+11)*(n+13)*(n+15)*(n+17)*(n+19)*(n+21)) % 1000000000000000007)

-- divide and conquer: sum of f over [a, a+len), depth fuel
def f (n : Nat) : Nat := ((n+1)*(n+1)*12345678901234567) % 1000000000000000007
def dc : Nat → Nat → Nat → Nat
  | 0, a, len => if len = 0 then 0 else f a
  | d+1, a, len => if len ≤ 1 then (if len = 0 then 0 else f a)
      else dc d a (len/2) + dc d (a + len/2) (len - len/2)

#eval loopH 10000 0
#eval dc 20 0 10000
#eval dc 20 0 100000
set_option profiler true
set_option profiler.threshold 1
theorem b1 : (loopT 10000 0 == 10000) = true := by decide +kernel
theorem b2 : (loopH 10000 0 == 968443984256793634) = true := by decide +kernel
theorem b3 : (dc 20 0 10000 == 5352932715534930077236) = true := by decide +kernel
theorem b4 : (dc 20 0 100000 == 51503789792381893607444) = true := by decide +kernel
