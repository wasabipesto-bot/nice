import C6K.Core
/-! C6-KERNEL spike, k = 19, design 2: kernel check of `C6K.ok` for the C6M root n₁₉. -/
namespace C6K
def n19 : Nat := 53548052343051 * (2^19)^104855 + ((2^19)^104855 - 1) / (2^19 - 1) + 184264388583
set_option maxRecDepth 100000 in
theorem ok19 : ok2 19 209715 314573 n19 = true := by decide +kernel
#print axioms ok19
end C6K
