import C6K.Core
namespace C6K
def n13 : Nat := 425491602 * (2^13)^1636 + ((2^13)^1636 - 1) / (2^13 - 1) + 24794972
set_option maxRecDepth 100000 in
theorem p : Nat.ble 1 (word 13 3277 4915 n13) = true := by decide +kernel
end C6K
