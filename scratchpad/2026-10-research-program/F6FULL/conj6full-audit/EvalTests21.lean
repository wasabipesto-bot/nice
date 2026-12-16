import C6K2.G21_pv
import C6K2.Split3
import C6K2.Roots
/-! Auditor's non-triviality checks at k = 21 on the newest (style 3) code paths (core only). Each kernel check
evaluates a part of the style-3 chain with ONE input corrupted and confirms that the check then fails, so none of
the new kinds of kernel equation is vacuous. l2 = 838861, l3 = 1258291 (the exact lengths), b = 2^21. -/
set_option maxRecDepth 100000

namespace AuditT
-- the true parts hold (sanity: same statements as the K21 modules)
example : (C6K2.root21 == C6K2.L21.rootL) = true := by decide +kernel
example : C6K2.finA1 21 838861 1258291 C6K2.L21.rootL = true := by decide +kernel
example : C6K2.finA2 21 838861 C6K2.L21.rootL = true := by decide +kernel
example : C6K2.finA3 21 1258291 C6K2.L21.rootL = true := by decide +kernel

-- K21_r (formula = literal): a different root is rejected
example : (C6K2.root21 + 1 == C6K2.L21.rootL) = false := by decide +kernel
example : (C6K2.root21 == C6K2.L21.rootL + 2^1000) = false := by decide +kernel
-- pre in three parts (K21_q2, K21_q3, K21_p)
example : (C6K2.L21.rootL * C6K2.L21.rootL == C6K2.L21.q2 ^^^ 1) = false := by decide +kernel
example : ((C6K2.L21.rootL + 1) * (C6K2.L21.rootL + 1) == C6K2.L21.q2) = false := by decide +kernel
example : (C6K2.L21.q2 * C6K2.L21.rootL == C6K2.L21.q3 ^^^ 2^5000) = false := by decide +kernel
example : (C6K2.L21.q2 + (C6K2.L21.q3 <<< (21 * 838860)) == C6K2.L21.d0) = false := by decide +kernel
example : (C6K2.L21.q2 + (C6K2.L21.q3 <<< (21 * 838861)) == C6K2.L21.d0 ^^^ 1) = false := by decide +kernel
-- finA in three parts (K21_fa1/2/3): wrong lengths or a wrong root
example : C6K2.finA1 21 838862 1258291 C6K2.L21.rootL = false := by decide +kernel
example : C6K2.finA1 21 838861 1258291 (1 <<< (21 * ((2^21 - 2) / 5 + 1))) = false := by decide +kernel
example : C6K2.finA2 21 838860 C6K2.L21.rootL = false := by decide +kernel
example : C6K2.finA2 21 838862 C6K2.L21.rootL = false := by decide +kernel
example : C6K2.finA2 21 838861 (C6K2.L21.rootL <<< 21) = false := by decide +kernel
example : C6K2.finA3 21 1258290 C6K2.L21.rootL = false := by decide +kernel
example : C6K2.finA3 21 1258292 C6K2.L21.rootL = false := by decide +kernel
-- the checkpoints of sorted2/changes2 (K21_o, K21_g, K21_pv)
example : (C6K2.ones 21 (21+1) == C6K2.L21.o ^^^ 1) = false := by decide +kernel
example : (C6K2.L21.o <<< 20 == C6K2.L21.g) = false := by decide +kernel
example : (C6K2.prev2 21 (21+1) C6K2.L21.c2 == C6K2.L21.pv) = false := by decide +kernel
-- the sorted part (K21_fs) is false on an unsorted word with its own prev (the input word d3 and the
-- intermediate checkpoint c2), and with a corrupted pv
example : ((((C6K2.L21.d3 ||| C6K2.L21.g) - C6K2.prev2 21 22 C6K2.L21.d3) &&& C6K2.L21.g) == C6K2.L21.g) = false := by decide +kernel
example : ((((C6K2.L21.c2 ||| C6K2.L21.g) - C6K2.prev2 21 22 C6K2.L21.c2) &&& C6K2.L21.g) == C6K2.L21.g) = false := by decide +kernel
-- (a corrupted pv: field 1 of the "previous" word set to the largest value 2^21 - 1; a one-bit flip at the
-- bottom of a field was tried first and is NOT caught, since a previous value lowered by one keeps the order)
example : ((((C6K2.L21.c3 ||| C6K2.L21.g) - (C6K2.L21.pv ||| (((1 <<< 21) - 1) <<< 22))) &&& C6K2.L21.g) == C6K2.L21.g) = false := by decide +kernel
-- the count part (K21_fc) fails on y = 0 and on the upper half of c3 alone (with their own prev)
example : ¬ (3 * 2^21 ≤ 4 * (((((((0 ^^^ C6K2.prev2 21 22 0) ||| C6K2.L21.g) - C6K2.L21.o) &&& C6K2.L21.g) >>> 21) % ((1 <<< (21+1)) - 1)))) := by decide +kernel
example : ¬ (3 * 2^21 ≤ 4 * ((((((((C6K2.L21.c3 >>> (22 * 2^20)) ^^^ C6K2.prev2 21 22 (C6K2.L21.c3 >>> (22 * 2^20))) ||| C6K2.L21.g) - C6K2.L21.o) &&& C6K2.L21.g) >>> 21) % ((1 <<< (21+1)) - 1)))) := by decide +kernel
-- the whole sorted2/changes2 (definitions) agree with the split forms on the real output (true) ...
example : C6K2.sorted2 21 22 C6K2.L21.c3 = true := by decide +kernel
example : C6K2.changes2 21 22 C6K2.L21.c3 = 1622547 := by decide +kernel
-- ... and finA1/2/3 together are finA, for all inputs (verbatim conjuncts, re-associated)
example (k l2 l3 n : Nat) :
    C6K2.finA k l2 l3 n = ((C6K2.finA1 k l2 l3 n && C6K2.finA2 k l2 n) && C6K2.finA3 k l3 n) := by
  unfold C6K2.finA C6K2.finA1 C6K2.finA2 C6K2.finA3
  simp only [Bool.and_assoc]
end AuditT
