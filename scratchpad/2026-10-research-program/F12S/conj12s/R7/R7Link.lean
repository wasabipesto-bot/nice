import F12S.Remaining11
import R7Defs

/-!
# The link of round 7 to the package (builder D, leg D-LINK, split after audit defect D3)

`F12S.Remaining11` is the package module (source `F12S/conj12s/F12S/Remaining11.lean`, sha256
`0a16a7e23bfc0c8ccd7a94726c373a38569a2d09ff8be7b16434550b190d945b`; on eventeo `build/F12S/Remaining11.olean` of
`~/research/f12s-r6`, byte-identical to `~/research/f12s-audit10/build/F12S/Remaining11.olean`, built from that
source). The field types are DEFINITIONALLY the types of the package's fields (no lemma).
-/

namespace F12S

/-- round 7: the target `c12_63i` is `Field63`; its inputs `c12_67`, `c12_68` are `Field67`, `Field68` -/
theorem link63 (R : Remaining11) : R7.Field63 := R.c12_63i
theorem link63' (R : Remaining11) (h : R7.Field63) : Remaining11 := { R with c12_63i := h }
theorem link67 (R : Remaining11) : R7.Field67 := R.c12_67
theorem link68 (R : Remaining11) : R7.Field68 := R.c12_68

end F12S

#print axioms F12S.link63
#print axioms F12S.link63'
#print axioms F12S.link67
#print axioms F12S.link68
