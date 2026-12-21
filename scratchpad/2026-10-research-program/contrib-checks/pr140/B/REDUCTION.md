# The reduction of `Boundary.lean`, read as mathematics (referee B)

m = 4·3^j, j ≥ 14, b = m + 1, x a digit with Long(b, x).

1. `long_digit_range` (package): 1 ≤ x < m (the endpoints are the package's proved `endpoints`).
2. x coprime to m: `unit_not_long` (package; C12.64 + C12.65 (b) + the package's C12.65 (a)) gives ¬Long. Every
   unit digit goes there; no unit digit reaches the list.
3. x not coprime: g = gcd(m, x²) > 1; m is admissible (5 ∤ m, 4 | m). `from_table` (package) gives Q, A, τ with
   Q·x³ = g·m·A + τ and (g, Q, |τ|) in ElevenT, or in ResidT when m < 10⁹ (C12.67/68/69 below 10⁹, C12.63 (i)
   from 10⁹; both ranges of j are covered: j ≤ 18 below 10⁹, j ≥ 19 above).
   Possible g for m = 4·3^j: g = 2^α·3^β with α ∈ {0, 2} (2 | x ⇒ 4 | x² ⇒ α = 2), β ∈ {0, 2, 4, …} ∪ {j}.
   Only g ∈ {4, 9} can be in the tables (3: 3 | x² ⇒ 9 | g; 7 ∤ m; 8 ∤ m); every other g (36, 81, 4·81, …) is in
   no row, so for those digits the fields themselves say "not long" (the exhaustive run at j = 14 below shows
   the largest such ends, e.g. x = m/6 ± 6 with g = 36, end 531,444 ≈ m/36, below the bar 1,913,188).
   Row by row (my own derivation; agrees with `reduce`):
   - (4,1,8): x³ = 4mA ± 8 ⇒ 2m | x³ ∓ 8.  (4,2,16): 2x³ = 4mA ± 16 ⇒ 2m | x³ ∓ 8.
   - (4,1,16), (4,1,24): x³ ≡ ∓16 resp. ∓24 (mod 9) since 9 | m; −16 ≡ 2, 16 ≡ 7, ±24 ≡ ±6 (mod 9); cubes mod 9
     are 0, ±1: impossible.
   - (9,1,27): x³ = 9mA ± 27 ⇒ 9m | 2x³ ∓ 54.  (9,2,54): 2x³ = 9mA ± 54 ⇒ the same.
   - (9,1,54): g = 9 ⇒ x odd ⇒ x³ odd, 9mA ± 54 even: impossible.
   - (9,2,27), (9,4,27): Q x³ even, 9mA ± 27 odd: impossible.
   - (9,3,27): x = 3y, m = 9z: 81y³ = 81zA ± 27 ⇒ 81 | 27: impossible.
   - (8,1,64): 8 ∤ m.  (3,·,·), (7,·,·): g ≠ 3, 7.
4. Case 2m | x³ − 8s (x = 2y): 3^j | y³ − s ⇒ y ≡ s (mod 3^(j−1)) (cubing is a bijection on 1 + 3ℤ₃ shifting
   valuations by one) ⇒ x ≡ 2s (mod 2·3^(j−1) = m/6).
   Case 9m | 2x³ − 54s (x = 3y): 54(y³ − s) = 36·3^j·k ⇒ 2·3^(j−1) | y³ − s ⇒ y ≡ s (mod 2) and (mod 3^(j−2))
   ⇒ x ≡ 3s (mod 2·3^(j−1) = m/6).
5. Hence x ≡ d (mod m/6), d ∈ {±2, ±3}, 1 ≤ x < m ⇒ x = (m/6)r + d, 0 ≤ r ≤ 6: 28 pairs, 24 in range
   (r = 0 with d < 0 and r = 6 with d > 0 are out).

Complete: every digit with a long end is either a unit (excluded by the fields), a non-unit with g ∉ {4, 9}
(excluded by the fields), or one of the 24 listed digits.  Note: the list is a necessary condition only; for
listed digits with g = 4 or 9 the class condition is not re-imposed, and all 24 are excluded directly.

Exclusion, as mathematics (`BoundaryGaps`, `ShortStep`, `FourThree.cover`): m = 108t, t = 9·3^(j−5) odd;
2x³ = mA + 2d³ with A = 108t²r³ + 18tr²d + rd² (checked by expansion).  For d = ±2 (H = 18) and for d = ±3, r even
(H = 36) a residue z mod H is chosen (solvable: 2X a unit mod 9 and 4 | X, A for H = 18; X = 9U, U odd, A/9 even
for H = 36) so that at the six cube positions k_n = k₀ + 36n (k₀ ≡ z mod 36, |v|·36·k_n ∈ [.193m, .207m]) the
labels at l·k_n and l·(k_n + m/H) differ by D = (m+1)·2m·l·g·v modulo whole turns, |D| ≤ .76·T (T = 2m³;
|D|/T = (m+1)|v|/(mH) ≤ 27/36·(1 + 1/m)); consecutive raw numerators differ by S with .19T ≤ sign(v)·S ≤ .21T. If
no pair matched, all six residues mod T lie in one interval of width |D| < .76T, so each consecutive difference
equals S exactly and five steps span ≥ .95T > .76T: contradiction. Uniform in t (only m ≥ 19,000,000 is used).
For d = ±3, r odd (A/9 odd) the parity condition fails; the six digits get square–cube matches whose positions
and label are affine in u = (3^(j−5) − 1)/2, proved for all u ≥ 9000 by polynomial positivity in the generated
`OddCert.lean`, which is NOT in the repository (see the report).
