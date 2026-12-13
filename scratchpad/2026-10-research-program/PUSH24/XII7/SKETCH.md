# XII-7: a uniform closing argument for conjecture 12: sketch (2026-12-13, started 14:47 UTC, written 15:30 UTC)

Not a proof. Data first, then the mechanism, then what I will try and when I stop.
Notation as in `PUSH24/XII5/PROOF.md` §0: m = b − 1, X = x³, s = x² mod m, g = gcd(x², m), L = ⌈b/5⌉.

## 1. Data (exact enumeration, `PUSH24/XII5/enum_101_30001.out`: every digit with an end ≥ 3m/40, every base ≤ 30,001)

For b ≥ 3,000 there are 4,628 such digits. Classified by g and by the least |τ| with q·X ≡ τ **modulo g·m** (not m):

| class (g; q; τ mod gm) | digits | largest end/m | law (g − 2q)/\|τ\| | 1/g |
|---|---|---|---|---|
| (4; 1; ±8) | 3,127 | 0.127 | 0.250 | 0.250 |
| (3; 1; ±9) | 479 | 0.131 (b = 3,679), 0.124 (10,939), 0.121 (18,238) | 0.111 | 0.333 |
| (4; 1; ±16) | 305 | 0.126 | 0.125 | 0.250 |
| (9; 2; ±27) | 177 | 0.112 | 0.185 | 0.111 |
| (5; 1; ±25) | 164 | 0.100 | 0.120 | 0.200 |
| (4; 1; ±24) | 159 | 0.095 | 0.083 | 0.250 |
| (6; 1; ±36) | 56 | 0.083 | 0.111 | 0.167 |
| (9; 1; ±27) | 22 | 0.112 | 0.259 | 0.111 |
| (4; 2; ±16) [X ≡ 2m ∓ 8 mod 4m] | 117 | 0.096 | 0 | m/4 prime in 1 of the 117 (b < 10,000) |
| 14 smaller classes | 22 | ≤ 0.092 | | all g ≥ 3 |

Facts read off (each is a statement about this file, not a theorem):

1. **No digit with g ≤ 2 has an end ≥ 3m/40 for b ≥ 3,000.** In particular none for prime m.
2. **Every class has g | τ and X ≡ τ/q modulo g·m**, i.e. the congruence holds one level deeper than mod m.
3. **Shapes of m:** in every class above m/g is a prime times at most 4 (1,266 of 1,266 bases for (4;1;−8)); (9;1;±27)
   occurs only for m/9 composite. Composite m/g kills ends (the reflection walls of `XII2`).
4. **For m/g prime the end never exceeds min(1/g, (g − 2q)/|τ|)·m by more than 0.0144·m at b ≥ 10,000**, and the
   excess shrinks with b (0.131 → 0.124 → 0.121 for (3;1;±9), whose law is 1/9 = 0.111).
5. **End-passing pairs (both ends ≥ 3m/40; 1,318 pairs, b ≥ 3,000; counts corrected 16:05 UTC):** 1,301 are g = 4 with τ ∈ {±8, ±16, ±24, ±32}
   (m = 4P or 8P), 14 are (3;1;±9) with m = 3P or 6P, 3 are (9;2;±27) with m = 9P. Nothing else.
   This is exactly the set of classes whose two laws can add up to 1/5 with a common prime m/g
   (1/8 + 1/12 > 1/5 > 1/8 + 1/16; 2/9 > 1/5).

## 2. Mechanism

Write X = P·m + X₀. The square digits of an end are y ≡ A + [l + p·s]_m (mod b): an arithmetic progression modulo m,
so they stay in **one coset of gℤ** (two cosets: the residue drops by one below the point y = s, because digits live
mod b = m + 1). The cube digit at position k is D_k = ι_k + [carry], ι_k = (X₀·C(k,2) + ⌊Ω_k⌋) mod m with
Ω_k = X(km + 1)/m² (from Lemma N(i) of `XII2/PROOF.md`). Hence, exactly,

  D_k ≡ ⌊Ω_k + ξ_k⌋ (mod g),  ξ_k = {F(k)/m} = the position of D_k on the digit circle,

because g | X₀. Ω_k mod g moves at the rate X/m mod g = (X mod gm)/m per step. So the residue of a cube digit mod g is
decided by a point θ_k = Ω_k mod g on a circle of length g that **rotates at speed (X mod gm)/m**, and for each θ the
cube digits occupy two adjacent cosets (⌊θ⌋ below the line ξ = 1 − {θ}, ⌊θ⌋ + 1 above).

*Why a stretch of length ∝ m is free of collisions.* If X ≡ τ (mod gm) with g | τ and τ small, θ_k hardly moves:
the cubes sit in two cosets, the squares in two others, for about (g − 2)·m/|τ| steps (g − 2 = the length of the arc of
θ on which the two cube cosets avoid the two square cosets). With q·X ≡ τ (mod gm), θ visits q points spaced g/q apart
and the free arc shrinks to g/q − 2: about (g − 2q)·m/|τ| steps.

*What limits the stretch.* (i) the drift: θ_k leaves the free arc; (ii) the period m/g of the square progression;
(iii) cube–cube reflections (walls), about m/(2g) when m/g is prime; and **(iv) once a positive share of the cube
digits lie in the squares' coset, collisions occur at the random rate**: modulo the prime M = m/g the square digits
are an arithmetic progression and the cube digits a quadratic sequence with non-zero leading coefficient, and
complete Gauss sums mod M make "quadratic value lands in a progression" equidistributed with error O(√M) per
frequency. (iv) is why g ≤ 2 never occurs (no free arc: g − 2q ≤ 0), why prime m has no long end, and why every
long-end class has its congruence mod g·m.

So the classes are not a zoo: **a long end ⇔ coset separation ⇔ (g ≥ 3, q < g/2, q·X ≡ τ mod gm, |τ|·N/m ≲ g − 2q)**.

## 3. What I will try

**T1 (prime m; version "(A) for m prime").** For prime m ≥ B_P no digit has an end ≥ m/10; hence no nice two-run
word in base m + 1. Route: `XII5` Corollary P′ leaves x³ ≡ τ, 0 < |τ| ≤ 10 (m ≥ 6,880,923); for these the cube digits
are exactly ι_k + e_k with ι_k an integer quadratic mod m (leading coefficient τ/2) on stretches where the carry
⌊(τk + P₀)/m⌋ is constant; count collisions on a "clean rectangle" (a window of k times an arc of digit values on which
e_k and the square wrap are constant) with Fejér weights in all three variables, so that no logarithm appears:
  collisions ≥ (T₁²/m)·Σ_p w₂(p)·w₃(y_p − e) − √m·T₁·T₂·T₃.
The small digits x ≡ ±1, ±2 (where the squares cluster on the circle) need explicit handling.

**T2 (structure theorem, version (B)).** m = gM, M prime: an end N of a digit with gcd(x², m) = g forces g ≥ 3 and
q < g/2 with q·X ≡ τ (mod gm), |τ| ≤ (g − 2q)·m/N·(1 + error). Then the classes that can take part in an end-passing
pair are an explicit short list (item 5 above), all inside or adjacent to the families of `XII2`.

**T3 (the middle, version (C)), only if T1/T2 go quickly.** The same equidistribution applies to every pair
(square segment, cube segment) of the whole word when m = hM: a nice word needs each residue class mod h to be all
square digits or all cube digits up to o(M), and 2L/M is not an integer unless 5 | h. This would close m = hM,
5 ∤ h, M prime in one stroke, including the F and G3 cores. It needs the fifteen segment formulas of
`XII/NOTES.md` Lemma M with their junctions, and resonances between segments must be excluded.

## 4. Kill criteria

- T1: if the explicit threshold cannot be brought below 10⁹ (beyond that the class-restricted bridge over primes is
  not cheap), I report the inequality and the threshold and stop polishing constants.
- T2: if exact enumeration shows a digit with m/g prime, b ≥ 10,000 and end > min(1/g, (g − 2q)/|τ|)·m + 0.03m, the law
  is wrong and I say so. (Largest excess seen so far: 0.0144.)
- T3: if a single resonant pair of segments (two progressions with steps in a fixed small ratio mod M, or a cube
  segment and its reflection) carries a positive share of the alphabet in real candidate words, the counting
  argument does not close and I state the counter-mechanism.

## 5. Outcome (added 16:26 UTC; details in `PROOF.md`, `NOTES.md`)

- T1 done: every prime m ≥ 6,880,923 (analytic from 14,287,922; exact computation below). The route changed: not
  clean rectangles but XII5's certificate with the three resonant frequencies summed exactly, plus a bound for
  half-samples of an arithmetic progression (Lemma H).
- T2: the certificate gives only a lossy law (drift ≤ g − 2 + 0.9); the sharp law stays data. Kill criterion not met.
- T3 in the form above is wrong (territories are residue class × arc, with fractional measures; no integrality).
  What replaces it: `NOTES.md` §4 (fast middle cube segments collide at the random rate in every candidate word).
