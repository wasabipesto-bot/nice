# PR 140, referee B: the statement before the proof

Written after reading only `FourThree.lean` (statements), `F12S/Defs.lean` and the `Given` structure of
`Lumen/DigitInputs.lean`; before NOTES.md and the other contributed files.

## The statement

`Lumen.FourThree.c12_38 (I : Given) : ∀ j ≥ 14, NoTwoRun (4·3^j + 1)`.

Ordinary mathematics: assume the six recorded statements C12.64, C12.65 (b), C12.67, C12.68, C12.69, C12.63 (i)
(exactly as typed in `Lumen.Dyadic.Given`). Then for every integer j ≥ 14, with m = 4·3^j and b = m + 1, no
natural n is nice in base b with digit string (most significant first) u ≥ 1 copies of a ≠ 0 followed by
v ≥ 1 copies of c ≠ a.

The route: `long_digit` (package, proved) turns a nice two-run n into a digit x ≤ m with `Long b x`, i.e.
J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, where
- J(x) ≥ E iff some v with E ≤ v ≤ L − 1 (L = ⌈b/5⌉) has the low v base-b digits of y = x²/m² and of
  z = −x³/m³ (b-adic; m ≡ −1 is a unit) forming 2v distinct values; since the digits of the residue mod b^v are
  a prefix of the b-adic digits, this is a prefix property: J(x) = first collision index (capped at L − 1);
- K(x) ≥ E iff E ≤ 7 or some u, E ≤ u ≤ L − 1, has the fractional digits z₂+1 … u−3 of x²/m² and z₃+1 … u−4 of
  x³/m³ (z₂, z₃ leading zeros, capped) jointly distinct; again a prefix property in u.

`no_long`: for j ≥ 14 and every 0 ≤ x ≤ m, ¬Long(b, x). This is the real content.

## What would refute it

A single j ≥ 14 and x ∈ [0, m] with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉ (with ⌈m/10⌉ ≤ L − 1, true here),
provided the six fields are true (they are recorded as checked; if a long digit existed it would contradict
either this proof or a field).

## Small exact cases that can test it

- j = 14 (m = 19,131,876): all digits x, J and K by early-abort first collision (the typical collision is
  near √b ≈ 4,400 positions in), to look for any long end at all, and in particular any outside the list
  x = (m/6)r + d, r = 0…6, d ∈ {±2, ±3}.
- j = 14 … 24: the listed digits, exact first-collision positions at both ends, compared with ⌈m/10⌉; also
  their growth in j (a uniform argument must explain how they scale; the certificate in `cover` uses
  D = 3^(j−5), t = (D−1)/2, so collisions presumably sit at positions affine in t, i.e. linear in m).
- Smaller j (below 14, outside the claim) as controls for the classification shape.

## Where a proof of this shape is weakest

1. The reduction from the six fields to the finite list: m = 4·3^j is not Adm-free of trouble (Adm: 5 ∤ m and
   m ≢ 2 mod 4 — both hold); non-units have g = gcd(m, x²) ∈ divisors built from 2² and 3^·; the fields
   classify long non-units into (g, Q, |τ|) triples; for g a high power of 3 (g ∉ {3,4,7,8,9}) the tables must
   exclude them — does the reduction handle g = 12, 36, 27·4, … (C12.67/68 apply with any g > 1; InTable has rows
   only for g ∈ {3,4,7,8,9}, so InTable with other g is false, which gives exclusion; check that this is how it
   is used). c12_69 only applies for m < 10⁹ (j ≤ 18), c12_63i from 10⁹ (j ≥ 19): both ranges must be covered.
2. The passage from "x³ in a class" to "x = (m/6)r + d": the residual triples and the Q > 1 classes must all
   land on the list; a missed solution of a congruence mod 2m or 9m would leave a digit unexamined.
3. Uniformity in j of the exclusion of each listed digit: a certificate (collision witness) parametrised by t
   must be valid for every t ≥ 9841 (or every odd D = 3^(j−5)), with the collision position < ⌈m/10⌉ at both
   ends; a formula proved for one residue class of t, or a position that exceeds the bar for small j, would be
   the failure point.
4. Unit digits: handled by `unit_not_long` (C12.64 + C12.65 (b) + package C12.65 (a)), applies to every x
   coprime to m with m ≥ 16,000,000 — check that no unit digit is routed elsewhere.
