import C6K.Core
/-! C6-KERNEL spike, k = 18, design 2: kernel check of `C6K.ok2` for the contributed PR 6 root (block formula
n = f p² b^(L-3) + (b^E - 1)/p + A b^E + Σ_{i=1}^{s-1} ((B + (i-1)Δ) mod M) b^(E - i m) + C, E = s m). -/
namespace C6K
/-- Σ_{i=1}^{c} ((B + (i-1)Δ) mod M) · b^(E - i m) -/
def lsum (b E m B Δ M : Nat) : Nat → Nat
  | 0 => 0
  | i+1 => lsum b E m B Δ M i + ((B + i * Δ) % M) * b ^ (E - (i+1) * m)
def n18 : Nat :=
  let b := 2^18; let p := b - 1; let L := (b + 3) / 5; let E := 396 * 126
  1782 * p * p * b^(L-3) + (b^E - 1) / p + 20878918117 * b^E
    + lsum b E 126 21860454252 22443897231 22906317483 395 + 1589445764
set_option maxRecDepth 100000 in
theorem ok18 : ok2 18 104858 157286 n18 = true := by decide +kernel
#print axioms ok18
end C6K
