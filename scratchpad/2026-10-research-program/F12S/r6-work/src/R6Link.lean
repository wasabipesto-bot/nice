import F12S.Remaining11
import R6Base
import R7Defs
import R8SDefs

/-!
# The link of rounds 6, 7, 8 to the package (builder D, leg D-LINK)

`F12S.Remaining11` is the package module (source `F12S/conj12s/F12S/Remaining11.lean`, sha256
`0a16a7e23bfc0c8ccd7a94726c373a38569a2d09ff8be7b16434550b190d945b`; on eventeo `build/F12S/Remaining11.olean` of
`~/research/f12s-r6`, byte-identical to `~/research/f12s-audit10/build/F12S/Remaining11.olean`, built from the same
source). Each round's field type is DEFINITIONALLY the type of its field of `Remaining11`: both directions are
accepted by the elaborator and the kernel with no lemma (`R.field : FieldXX` and `{ R with field := h }`).
-/

namespace F12S

/-- round 6: the field `c12_69` is `Field69`, both ways -/
theorem link69 (R : Remaining11) : R6.Field69 := R.c12_69
theorem link69' (R : Remaining11) (h : R6.Field69) : Remaining11 := { R with c12_69 := h }

/-- round 7: the target `c12_63i` is `Field63`; its inputs `c12_67`, `c12_68` are `Field67`, `Field68` -/
theorem link63 (R : Remaining11) : R7.Field63 := R.c12_63i
theorem link63' (R : Remaining11) (h : R7.Field63) : Remaining11 := { R with c12_63i := h }
theorem link67 (R : Remaining11) : R7.Field67 := R.c12_67
theorem link68 (R : Remaining11) : R7.Field68 := R.c12_68

/-- round 8: the field `c12_55s` is `Field55s` -/
theorem link55s (R : Remaining11) : R8.S.Field55s := R.c12_55s
theorem link55s' (R : Remaining11) (h : R8.S.Field55s) : Remaining11 := { R with c12_55s := h }

end F12S

#print axioms F12S.link69
#print axioms F12S.link69'
#print axioms F12S.link63
#print axioms F12S.link63'
#print axioms F12S.link67
#print axioms F12S.link68
#print axioms F12S.link55s
#print axioms F12S.link55s'
