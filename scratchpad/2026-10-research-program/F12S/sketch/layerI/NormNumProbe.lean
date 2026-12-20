import Base
open LayerI
set_option profiler true
set_option profiler.threshold 50
set_option Elab.async false
lemma m37 : Nat.mod 3 7 = 3 := by decide
-- (b) proof-producing arithmetic for ONE sine enclosure: |sin(π·3/7)| ≤ 0.97494 (true value 0.974928)
theorem nn1 : (sinU 3 7).1 * 100000 ≤ 97494 * (sinU 3 7).2 := by
  norm_num [sinU, sinPos, sinNeg, tm, cf, PD, HN, LN, F17, m37]
-- (a) the same fact by kernel evaluation
theorem kk1 : decide ((sinU 3 7).1 * 100000 ≤ 97494 * (sinU 3 7).2) = true := by decide +kernel
