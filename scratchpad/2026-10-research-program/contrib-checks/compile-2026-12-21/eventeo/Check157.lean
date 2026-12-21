import F12S.Remaining10
import Audit137
import Audit139
import SweepTable

/-! Check file (ours) for pull request 157: axioms of the contributed theorems, and the audit
structures fed from the projections of `F12S.Remaining10`. -/

#print axioms Lumen.Mixed.c12_46r
#print axioms Lumen.Mixed.c12_45r
#print axioms Lumen.Mixed.c12_46
#print axioms Lumen.Mixed.no_long
#print axioms Lumen.Mixed.finite
#print axioms Lumen.Mixed.table
#print axioms Lumen.FourThree.c12_38
#print axioms Lumen.FourThree.no_long
#print axioms F12S.audit137
#print axioms F12S.audit139

namespace Check157
open F12S

theorem from_r10_46r (R : Remaining10) : type_of% R.c12_46r :=
  (audit137 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩).c12_46r
theorem from_r10_45r (R : Remaining10) : type_of% R.c12_45r :=
  (audit137 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩).c12_45r
theorem from_r10_38 (R : Remaining10) : type_of% R.c12_38 :=
  (audit139 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩).c12_38

#print axioms from_r10_46r
#print axioms from_r10_45r
#print axioms from_r10_38
end Check157
