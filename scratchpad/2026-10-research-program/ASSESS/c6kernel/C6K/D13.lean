import C6K.Core
/-! C6-KERNEL spike, k = 13, design 2: kernel check of `C6K.ok` for the C6M root n₁₃. -/
namespace C6K
def n13 : Nat := 425491602 * (2^13)^1636 + ((2^13)^1636 - 1) / (2^13 - 1) + 24794972
set_option maxRecDepth 100000 in
theorem ok13 : ok2 13 3277 4915 n13 = true := by decide +kernel
#print axioms ok13
end C6K
