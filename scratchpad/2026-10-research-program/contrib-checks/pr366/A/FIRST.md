# FIRST (referee A, pull request 366), written after the notes' "Results" section, before the Lean proofs

## Statement in my own words (from the notes' account)

Fix naturals b, T, n; reals A, B; q in {3/2, 2/3}; a finite set D of naturals (omitted digits). Assume T >= 1,
(32T^4)^5 <= b <= B, B/8 <= A, A + 1 <= B, A + n <= B. For a parent j < n put P = A + j, m = bB, and for an
offset r (natural, u <= r < v, 0 <= u <= v <= b) the fast unit k = bP + r with slow curve Y(t) = m((k+t)/m)^q.
`kept r`: r not in D and the 356 predicate `Long` holds on the unit.

(allowed_lower) There is E in [0, n) with 4T^2 #E <= B such that for all j < n not in E, all u <= v <= b, all
z in [P/B, (P+1)/B] with a = q z^(q-1) in [2/3, 1], and the unit-slope hypothesis `Block`:
  #{u <= r < v : kept r} >= p_a (v - u - #D) - 12b/T - 64,   p_a = 2/5 + 19a/50.
Quantifier order: E chosen after b, T, n, A, B, q, D and before j, u, v, z.

(joint) Add a second row (C, N, power q', same b, B, same D) and 364's slow count S for w = 1_D with any slow
cut. For T >= 60000, #D <= 3b/10, v - u >= b d(a) - 2 (d(a) = 31/100 + 3/(10a)): F - S >= 6b/1000, outside two
exceptional sets of total size at most B/(2T^2).

## My own derivation of the surplus (exact)

F - S >= p_a(v-u) - p_a #D (1 + 1/a) - 24b/T - 64 - 128/5
      >= p_a (b d(a) - 2) - p_a (3b/10)(1 + 1/a) - 24b/T - 448/5
       = p_a b/100 - 2 p_a - 24b/T - 448/5              [since d(a) - (3/10)(1+1/a) = 1/100]
p_a increasing in a, so the worst a is 2/3: p_a = 49/75; 24b/T <= b/2500 at T >= 60000:
  >= 46b/7500 - 98/75 - 448/5, and 46b/7500 - 6b/1000 = b/7500, so b >= 7500(98/75 + 448/5) = 681,800 suffices.
Notes' constants (64 and 128/5) appear as given; I expect 64 = 4 eps b with eps = 16/B and b <= B.
Requirement on signs: F's bound needs p_a - 4 eps >= 0 and the subtraction of (p_a/a)#D uses p_a/a >= 0.

## What would refute it / what to test

- A `Long` unit counted twice or a non-`Long` unit counted (the sufficient phase test wrong at a tie).
- The phase arc: test phases <= 1 - a d(a) - 2 eps or >= 1 - a(1 - d(a)) + 2 eps really give a long child for the
  actual curve (drift <= 16/B) - test on exact power curves at small b, B (hypotheses fail there, test inner lemmas).
- E depending on u, v, z, or on the weights after the fact (must be fixed before).
- The arc length: complement of the test is an arc of length 1 - p_a + 4 eps? Check: 1 - a d(a) - (1 - a(1-d(a)))
  = a(1 - 2 d(a)) ... the good set length = (1 - a d(a) - 2eps) + (a(1-d(a)) - 2eps) = 1 - a(2d(a) - 1) - 4 eps;
  with a d(a) = 31a/100 + 3/10: 1 - 62a/100 - 6/10 + a - 4 eps = 2/5 + 38a/100 - 4 eps = p_a - 4 eps.  Matches p_a.
- Threshold: (32*60000^4)^5 ~ 1.22e103; below that joint is empty; allowed_lower at T = 1 needs b >= 32^5.

## Where I expect a proof of this shape to be weakest

1. The freezing: slope of the actual curve on the unit vs the parent slope a at z (drift inside a parent of length
   1/B in the z-variable; units of length 1/m): the 16/B bound, and the use of d(a) at the parent slope versus
   d(H(s)) at the local slope in `Long`.
2. Whether C4.109's count (circular interval, error 12b/T) is applied to an arc that is an interval of the circle
   with the correct closedness, and to phases that are exactly the ones C4.109 counts (same A, same grid).
3. Whether 364's `bad` count S is for the same D and for a slow cut whose hypotheses are met in `joint`.
4. Natural subtraction v - u and #D casts.
