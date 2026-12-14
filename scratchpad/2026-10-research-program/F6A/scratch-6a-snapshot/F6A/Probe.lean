import Mathlib
import NicenessConjectures.Statements
#check @Niceness.I
#check @Nat.findGreatest_spec
#check @Nat.findGreatest_is_greatest
#check @Polynomial.reflect_mul
#check @Polynomial.coeff_X_pow_mul'
#check @Finset.card_le_mul_card_image
#check @Finset.card_image_of_injOn
#check @Polynomial.eval_eq_sum_range'
#check @Finset.card_union_of_disjoint
#check @Finset.card_le_card_of_injOn
#check @Nat.getD_digits
example : Niceness.rootBound 100 2 3 = 20 := by decide
