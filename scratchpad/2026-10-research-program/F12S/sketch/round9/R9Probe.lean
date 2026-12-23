import F12S.Remaining11
import R9Defs

/-! Round 9 sketch, part 0 (no `sorry`): `Field62` is definitionally the type of the field `c12_62`;
`aTL` is layer I's `aR`. -/

namespace F12S.R9

example (R : Remaining11) : Field62 := R.c12_62

example : aTL = LayerI.C62.aR := by
  unfold aTL LayerI.C62.aR; norm_num [LayerI.C62.M]

end F12S.R9
