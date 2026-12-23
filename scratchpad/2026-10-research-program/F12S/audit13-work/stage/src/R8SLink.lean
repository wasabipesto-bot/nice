import F12S.Remaining11
import R8SDefs

/-!
# The link of round 8 to the package (builder D, leg D-LINK, split after audit defect D3)

`F12S.Remaining11` is the package module (source `F12S/conj12s/F12S/Remaining11.lean`, sha256
`0a16a7e23bfc0c8ccd7a94726c373a38569a2d09ff8be7b16434550b190d945b`; on eventeo `build/F12S/Remaining11.olean` of
`~/research/f12s-r6`, byte-identical to `~/research/f12s-audit10/build/F12S/Remaining11.olean`, built from that
source). The field types are DEFINITIONALLY the types of the package's fields (no lemma).
-/

namespace F12S

/-- round 8: the field `c12_55s` is `Field55s` -/
theorem link55s (R : Remaining11) : R8.S.Field55s := R.c12_55s
theorem link55s' (R : Remaining11) (h : R8.S.Field55s) : Remaining11 := { R with c12_55s := h }

end F12S

#print axioms F12S.link55s
#print axioms F12S.link55s'
