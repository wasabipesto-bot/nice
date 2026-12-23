import R6Rows69_meas
/-! builder D: profile of the pieces (not a deliverable) -/
namespace F12S.R6.C69
set_option profiler true

def dot3b : List Nat → List Nat → List Nat → Nat
  | a :: l, b :: m, c :: n => Nat.add (Nat.mul (Nat.mul a b) c) (dot3b l m n)
  | _, _, _ => 0
def dot2b : List Nat → List Nat → Nat
  | a :: l, b :: m => Nat.add (Nat.mul a b) (dot2b l m)
  | _, _ => 0
def pV2 (sq : List Nat) (tx ty : Tab69) : List Dir69 → Nat
  | [] => 0
  | e :: l => Nat.add (dot3b sq (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1))) (pV2 sq tx ty l)
def pV3 (tx ty : Tab69) : List Dir69 → Nat
  | [] => 0
  | e :: l => Nat.add (dot2b (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1))) (pV3 tx ty l)
def pV4 (sq : List Nat) : List Dir69 → Nat
  | [] => 0
  | e :: l => Nat.add (dot2b sq sq) (pV4 sq l)

theorem p_v2 : Nat.ble (pV2 sq64 tab_17_50_14999_250000 tab_2_5_9_50 row69_31.dirs) 0 = false := by decide +kernel
theorem p_v3 : Nat.ble (pV3 tab_17_50_14999_250000 tab_2_5_9_50 row69_31.dirs) 0 = false := by decide +kernel
theorem p_v4 : Nat.ble (pV4 sq64 row69_31.dirs) 0 = false := by decide +kernel
end F12S.R6.C69
