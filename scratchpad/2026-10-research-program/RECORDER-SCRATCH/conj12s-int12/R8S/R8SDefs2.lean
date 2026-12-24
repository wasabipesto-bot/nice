import R8SDefs

/-!
# Round 8, track S: the second shared definitions file (`R8SDefs2`)

The two definitions `E85`, `E115` of the sketch `F12S/sketch/round8/R8S.lean`, copied verbatim (director's decision of
2026-12-23, builder E). No theorem, no `sorry`.
-/

namespace F12S.R8.S

open Real Finset F12S Lumen.Address Niceness

/-- `⌈85m/1000⌉`, `⌈115m/1000⌉` -/
def E85 (m : ℕ) : ℕ := cdiv (85 * m) 1000
def E115 (m : ℕ) : ℕ := cdiv (115 * m) 1000

end F12S.R8.S
