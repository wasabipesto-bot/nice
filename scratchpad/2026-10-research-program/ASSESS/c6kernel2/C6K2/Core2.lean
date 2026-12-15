/-! C6-KERNEL2: a certificate-driven permutation network for the lower bound on the number of distinct base-2^k
digits of n² and n³. Core Lean only (no Mathlib), so that the heavy kernel checks run without the Mathlib oleans.

Fields: a natural number `x` is read as fields of width `w` (field i = x / 2^(w*i) % 2^w).
1. `word2` writes the digits of n² then n³ in fields of width k and spreads them to width w = k+1 (guard bit).
2. `runL` applies a list of conditional-swap stages `(j, m)`: at distance 2^j, field i (with bit j of i equal to 0)
   is exchanged with field i + 2^j when the bottom bit of field i of the certificate mask `m` is set. The masks
   are untrusted data (a Beneš routing of the sorting permutation, computed outside). For soundness only one
   fact is used: every stage is a conditional swap of fields, whatever the mask.
3. `fin` checks the lengths, the root bound, that the output is sorted and that it has enough value changes.
No `Nat.pow` with a large result appears (the kernel refuses to evaluate `Nat.pow` beyond 2^24 result bits);
large powers of two are shifts. -/

namespace C6K2

/-- `2^t` copies of the `c`-bit pattern `x`, side by side. -/
def rep (c x : Nat) : Nat → Nat
  | 0 => x
  | t+1 => rep c x t + (rep c x t <<< (c * 2 ^ t))

/-- 1 at the bottom bit of every field (width w) of index i < 2^k with bit j of i equal to 0. -/
def bot (k w j : Nat) : Nat := rep (w * 2 ^ (j+1)) (rep w 1 j) (k - (j+1))

/-- 1 at the bottom bit of every field of index i < 2^k. -/
def ones (k w : Nat) : Nat := rep w 1 k

/-- One conditional-swap stage at distance 2^j with certificate mask `m` (only its bits at the bottoms of the
lower fields of each pair are used). The identity when j ≥ k. -/
def cstage (k w j m x : Nat) : Nat :=
  if j < k then
    let s := w * 2 ^ j
    let c := (m &&& bot k w j) * (2 ^ w - 1)
    let t := (x ^^^ (x >>> s)) &&& c
    x ^^^ t ^^^ (t <<< s)
  else x

/-- Apply the stages of a list, left to right, at width k+1. -/
def runL (k : Nat) : List (Nat × Nat) → Nat → Nat
  | [], x => x
  | p :: L, x => runL k L (cstage k (k+1) p.1 p.2 x)

/-- `sorted2` checks y₀ ≤ y₁ ≤ … (with y₋₁ = 0) word-parallel; `changes2` counts the i with yᵢ ≠ yᵢ₋₁
(casting out 2^w − 1). -/
def prev2 (k w y : Nat) : Nat := (y <<< w) &&& ((1 <<< (w * 2^k)) - 1)

def sorted2 (k w y : Nat) : Bool :=
  let g := ones k w <<< k
  (((y ||| g) - prev2 k w y) &&& g) == g

def changes2 (k w y : Nat) : Nat :=
  let g := ones k w <<< k
  let e := y ^^^ prev2 k w y
  ((((e ||| g) - ones k w) &&& g) >>> k) % ((1 <<< w) - 1)

/-- Re-packing: step t moves, in every group of 2^(t+1) fields, the upper half up by 2^t bits. -/
def sprMask (k t : Nat) : Nat :=
  rep ((k+1) * 2^(t+1)) (((1 <<< (k * 2^t)) - 1) <<< (k * 2^t)) (k - (t+1))

def spread (k : Nat) : Nat → Nat → Nat
  | 0, x => x
  | t+1, x => spread k t (x + (x &&& sprMask k t) * ((1 <<< 2^t) - 1))

/-- The word: digits of n² (l2 of them) then of n³, in fields of width k, spread to width k+1. -/
def word2 (k l2 n : Nat) : Nat := spread k k (n * n + ((n * n * n) <<< (k * l2)))

/-- The final check on the network output y. -/
def fin (k l2 l3 n y : Nat) : Bool :=
  l2 + l3 == 2^k &&
  n < 1 <<< (k * ((2^k - 2) / 5 + 1)) &&
  1 <<< (k * (l2 - 1)) ≤ n * n && n * n < 1 <<< (k * l2) &&
  1 <<< (k * (l3 - 1)) ≤ n * n * n && n * n * n < 1 <<< (k * l3) &&
  sorted2 k (k+1) y && 3 * 2^k ≤ 4 * changes2 k (k+1) y

/-- Roots. The block formula of the contributed rows, with shifts for the powers of b = 2^k:
n = f p² b^(L-3) + (b^E − 1)/p + A b^E + Σ_{i=1}^{s-1} ((B + (i−1)Δ) mod M) b^(E − i m) + C, E = s m, p = b − 1,
L = (b+3)/5. The interior sum is built by a balanced tree (fuel 64). -/
def itree (k m B Dl M : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | f+1, lo, cnt =>
    if cnt ≤ 1 then (if cnt = 1 then (B + (lo - 1) * Dl) % M else 0) else
    (itree k m B Dl M f lo (cnt - cnt / 2) <<< (k * m * (cnt / 2))) + itree k m B Dl M f (lo + (cnt - cnt / 2)) (cnt / 2)

def rowRoot (k m s f A B Dl M C : Nat) : Nat :=
  let p := 2^k - 1; let L := (2^k + 3) / 5; let E := s * m
  ((f * p * p) <<< (k * (L - 3))) + ((1 <<< (k * E)) - 1) / p + (A <<< (k * E))
    + (itree k m B Dl M 64 1 (s - 1) <<< (k * m)) + C

/-- The C6M form a b^E + (b^E − 1)/(b − 1) + c. -/
def c6mRoot (k a E c : Nat) : Nat := (a <<< (k * E)) + ((1 <<< (k * E)) - 1) / (2^k - 1) + c

end C6K2
