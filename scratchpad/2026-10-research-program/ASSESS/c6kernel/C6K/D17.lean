import C6K.Core
/-! C6-KERNEL spike, k = 17, design 2: kernel check of `C6K.ok` for the C6M root n₁₇. -/
namespace C6K
def n17 : Nat := 185286452602 * (2^17)^26212 + ((2^17)^26212 - 1) / (2^17 - 1) + 10179642318
set_option maxRecDepth 100000 in
theorem ok17 : ok2 17 52429 78643 n17 = true := by decide +kernel
#print axioms ok17
end C6K
