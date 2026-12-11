import DigitSumCore
import DigitSumCrude

/-! Run with `lake env lean Check.lean` after `lake build`. At C7 every line must print only
`propext`, `Classical.choice`, `Quot.sound`. -/

#print axioms DigitSum.compare
#print axioms DigitSum.inversion
#print axioms DigitSum.core_main
#print axioms DigitSum.core_B
#print axioms DigitSum.core_rel
#print axioms DigitSum.crude_coreHyp
#print axioms DigitSum.crude_Eadd
#print axioms DigitSum.U_flat
#print axioms DigitSum.crude_C
#print axioms DigitSum.crude_C_tendsto
