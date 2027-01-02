# FIRST (referee A, pull request 354), written before reading any proof

Source of the statement: the coordinator's reading (ASSIGNMENTS-2027-01-02, paragraph 354), the notes'
"Result" section (lines 11 to 40) and the statement `first_level` (FLCount, pull request 352) as given.

## The statement, with every quantifier

For every natural K ≥ 1, every real b ≥ (700K^8)^2, every real A with b/8 ≤ A, every natural n with
A + (n − 1, natural subtraction) ≤ b, q ∈ {3/2, 2/3}, and every sequence (a_i)_{i<n}, monotone (non-decreasing
or non-increasing, plateaus allowed) with 2/3 ≤ a_i ≤ 1: put x_i = b((A+i)/b)^q, u_i = fract(x_i),
d(a) = (3/10)(1 + 1/a) + 1/100, p(a) = 2/5 + (19/50)a. Then
|#{i < n : u_i ≤ 1 − a_i d(a_i) or u_i ≥ 1 − a_i(1 − d(a_i))} − Σ_{i<n} p(a_i)| ≤ 50b/K.
Shifted form: left cutoff + z, right cutoff − z, |z| ≤ 1/10, against Σ(p(a_i) + 2z).

## My own derivation (before the proof)

a·d(a) = 0.31a + 0.3. Left cutoff c1(a) = 0.7 − 0.31a, right cutoff c2(a) = 1.3 − 0.69a. On [2/3, 1]:
c2 − c1 = 0.6 − 0.38a ∈ [0.22, 0.3467] > 0, so the two tests are disjoint; with the shift the gap is
0.6 − 0.38a − 2z ≥ 0.02 > 0. The hit set is the closed arc [c2, 1 + c1] mod 1 of length
1 − c2 + c1 = 0.4 + 0.38a = p(a) (shifted: p + 2z). Both ends of the arc DEcrease in a at rates 0.31 and 0.69:
monotone a_i give monotone arc ends. For a fixed arc, `first_level` with T gives error 12b/T; the indicator of a
closed arc satisfies `Arc c2 p f` (ties at either end are free in `Arc`). Sandwich on bands of consecutive
indices with a in one of K slope intervals of width 1/(3K): per band, a fixed inner and a fixed outer arc;
the outer minus the inner length is at most (0.31 + 0.69)/(3K) = 1/(3K); per band one application of
`first_level` per side. Expected error: (number of bands)·E + n·(length loss) with E = 12b/T. With T = K²:
`first_level` needs b ≥ (700T^4)^2 = (700K^8)^2 (matches). Error about (K+1)·12b/K² + n/(3K) ≤ 25b/K, so 50
has room if n ≤ b (from the window and b ≥ 8).

## What would refute it; small tests

- A non-consecutive band (monotonicity lost in a direction), a non-monotone sequence (should be able to break
  the bound only at large error, not at the claimed sizes, since n ≤ b and 50b/K ≥ n for K ≤ 50).
- The tests overlapping for a ∈ [2/3, 1] under |z| ≤ 1/10 (my arithmetic says no; gap 0.02 at a = 1, z = 1/10).
- Ties u_i = cutoff exactly: possible with rational b, A (b = m², A + i = k²: x = k³/m). `Arc` leaves ties
  free, so both ≤ and ≥ are covered only if the Lean indicator uses weak signs at both ends.
- Degenerate: n = 0, n = 1, K = 1, a constant, a at 2/3 or 1 exactly, a on band boundaries.

## Content

The count and Σp both lie in [0, n], n ≤ b: the bound 50b/K says something only when 50b/K < n ≤ b, so
K ≥ 51, b ≥ 490000·51^16 (about 10^33). No instance of the end statement with content is within reach. The
inner lemmas (bands, sandwich, separation, the arc identity) are testable at any size.

## Where I expect it weakest

The band construction (does a band index set come out consecutive in BOTH directions, with ties at level
boundaries), the use of a fixed arc per band (the inner arc may be empty or of negative length if the band's
slopes span too much), the passage from Σ over bands of p(level) to Σ p(a_i), the shift (the Arc length
p + 2z ≤ 1 must hold: p(1) + 0.2 = 0.98 fine), and natural subtraction n − 1 at n = 0.
