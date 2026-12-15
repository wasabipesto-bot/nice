import F6A.Main

/-!
# F6X.Defs: two more digit families on the rows of `F6A`, and the count that the kernel evaluates
(BLUEPRINT-F6X §2). Nothing is defined in namespace `Niceness` or `F6A`. Every definition here is
mirrored by `F6X/f6x_check.py`. No `Nat.choose` occurs in a definition that the kernel evaluates.
-/

namespace F6X

open F6A Finset

/-- the rows of F6A's thirds 0 and 2 (`r ≡ 1, 2 mod 4`) and of its middle third (`r ≥ 1`) -/
def rows12 (k : ℕ) : Finset ℕ := (rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)
def rows1 (k : ℕ) : Finset ℕ := (rowsC k).filter (fun r => 1 ≤ r)
/-- the rows of the two new families -/
def rows00 (k : ℕ) : Finset ℕ := (rowsC k).filter (fun r => r % 4 = 0)
def rows23 (k : ℕ) : Finset ℕ := (rowsC k).filter (fun r => r % 4 = 3)

/-- `PhiT0 k 0 r` for `r ≡ 0 (mod 4)` -/
def base00 (k r : ℕ) : ℤ :=
  3 * (aa k : ℤ) + (r / 4 : ℕ) * e0 k + 3 * ((r * (r - 1) / 2 : ℕ) : ℤ)
/-- `PhiT2 k 0 r` for `r ≡ 3 (mod 4)` -/
def base23 (k r : ℕ) : ℤ :=
  3 * (cc k : ℤ) + (r / 4 : ℕ) * e2 k + 9 * (v2 k : ℤ) + 3 * ((r * (r - 1) / 2 : ℕ) : ℤ)

/-- family T00, row `r`: the blocks `lo00 ≤ i < hi00` are those with `bT1hi < base00 - 6 i < bS0lo` -/
def lo00 (k r : ℕ) : ℕ := ((base00 k r - bS0lo k) / 6 + 1).toNat
def hi00 (k r : ℕ) : ℕ := min (ss k) ((base00 k r - bT1hi k + 5) / 6).toNat
/-- family T23, row `r`: the blocks with `bS1hi + p < base23 + 3 i` and `base23 + 3 i + 3 < lowT1 1 + p` -/
def lo23 (k r : ℕ) : ℕ := ((bS1hi k + pp k - base23 k r) / 3 + 1).toNat
def hi23 (k r : ℕ) : ℕ := min (ss k) ((lowT1 k 1 + pp k - 1 - base23 k r) / 3).toNat

/-- index sets `(block, row)` of the new families -/
def IT00 (k : ℕ) : Finset (ℕ × ℕ) :=
  (range (ss k) ×ˢ rows00 k).filter (fun x => lo00 k x.2 ≤ x.1 ∧ x.1 < hi00 k x.2)
def IT23 (k : ℕ) : Finset (ℕ × ℕ) :=
  (range (ss k) ×ˢ rows23 k).filter (fun x => lo23 k x.2 ≤ x.1 ∧ x.1 < hi23 k x.2)

/-- **The extended digit set**: F6A's five families and the two new ones. -/
def GsetX (k : ℕ) : Finset ℕ := Gset k ∪ (IT00 k).image (fT0 k) ∪ (IT23 k).image (fT2 k)

/-- the number of digit values that the proof delivers; a closed expression in `k` -/
def boundX (k : ℕ) : ℕ :=
  ss k * (2 * (rowsS k).card + 2 * (rows12 k).card + (rows1 k).card) - 3 * Lam k
    + ∑ r ∈ rows00 k, (hi00 k r - lo00 k r) + ∑ r ∈ rows23 k, (hi23 k r - lo23 k r)

/-- everything that is evaluated at one exponent -/
structure Cert (k : ℕ) : Prop where
  side : Side k
  big : Big k
  head : HeadOK k
  t1 : 0 ≤ bT1hi k
  cnt : 3 * 2 ^ k ≤ 4 * boundX k

end F6X
