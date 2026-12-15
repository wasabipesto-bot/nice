import C6K.Core
/-! cost probe piece B at k = 15 (C6M n₁₅, not a root) -/
namespace C6K
def n15 : Nat := 69105250213 * (2^15)^6551 + ((2^15)^6551 - 1) / (2^15 - 1) + 480858997
set_option maxRecDepth 100000 in
theorem p : Nat.ble 1 (sortB 15 16 15 (word 15 13107 19661 n15)) = true := by decide +kernel
end C6K
