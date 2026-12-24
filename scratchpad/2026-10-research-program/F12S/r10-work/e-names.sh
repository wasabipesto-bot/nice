M=/home/claude/research/leanc/digitsum-crude/.lake/packages/mathlib; cd $M
grep -rn -B2 -A3 "theorem Summable.of_norm_bounded_eventually\b\|theorem Summable.of_norm_bounded_eventually " Mathlib | head -12
grep -rn -A2 "theorem tsum_mul_left\|theorem tprod_prod'\|theorem Multipliable.tprod_prod'\|theorem hasProd_prod \|theorem tprod_eq_prod \|theorem Equiv.tprod_eq\|theorem tprod_fintype\|lemma Real.summable_one_div_int_add_rpow\|theorem norm_tsum_le_tsum_norm\|theorem HasSum.norm_le\|theorem Complex.exp_pi_mul_I\|theorem exp_pi_mul_I" Mathlib | head -40
grep -rn -A4 "theorem norm_integral_le_of_norm_le_const" Mathlib/MeasureTheory/Integral/IntervalIntegral/*.lean | head
