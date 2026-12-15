import C6K.Core
namespace C6K
def n15 : Nat := 69105250213 * (2^15)^6551 + ((2^15)^6551 - 1) / (2^15 - 1) + 480858997
set_option maxRecDepth 100000 in
theorem p : Nat.ble 1 (pack 15 15 64 19661 (n15^3)) = true := by decide +kernel
end C6K
