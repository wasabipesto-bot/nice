import F12S.Remaining11
import R6Base

/-!
# The link of round 6 to the package (builder D, leg D-LINK, split after audit defect D3)

`F12S.Remaining11` is the package module (source `F12S/conj12s/F12S/Remaining11.lean`, sha256
`0a16a7e23bfc0c8ccd7a94726c373a38569a2d09ff8be7b16434550b190d945b`; on eventeo `build/F12S/Remaining11.olean` of
`~/research/f12s-r6`, byte-identical to `~/research/f12s-audit10/build/F12S/Remaining11.olean`, built from that
source). The field types are DEFINITIONALLY the types of the package's fields (no lemma).
-/

namespace F12S

/-- round 6: the field `c12_69` is `Field69`, both ways -/
theorem link69 (R : Remaining11) : R6.Field69 := R.c12_69
theorem link69' (R : Remaining11) (h : R6.Field69) : Remaining11 := { R with c12_69 := h }

end F12S

#print axioms F12S.link69
#print axioms F12S.link69'
