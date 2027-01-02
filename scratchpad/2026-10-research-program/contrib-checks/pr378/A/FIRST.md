# Referee A, pull request 378: first reading (written before the three modules' proofs were read)

Sources read so far: NOTES.md of `fixed-depth` (statement and proof sketch), C4.38 §2 opening and §2.4
(`contrib/lumen/full-heads/NOTES.md`), the statements of pull request 376 (`PCLevel`, `PCRows` `Budget` and
`exceptions`, `PCPairs` `advance`, `PCPullback` `selected`/`pullback`, `PCAdvance` `grow`, `PCSeeds`
`roots`/`start_count`), `threshold` (C4.113's `FMRecord`), `power` (`CUPowers`).

## The statement in my own words

For every natural n >= 1 put T = max(60000, 20^(n-1)) and b0 = max(threshold, (32 T^4)^5, 1000(1000+4n)),
threshold = (700*10^32)^2 = 4.9*10^69. For every natural b >= b0 and every finite D of naturals with
#D <= 3b/10 there EXISTS q in {3/2, 2/3} such that FOR ALL j with 1 <= j <= n: the level X_j(q, b, D) (X_1 =
roots q b D of 376; X_(j+1) = advance q (b^j) b D X_j) is a `Family q (b^j) j` (every node Live: guard, portion,
#H = 2j; P and Q injective on X_j) and #X_j >= Q_j := b^j/(2*200^j) + b^j/400^j (as reals).

## My own derivation

- Q_1 = b/400 + b/400 = b/200, which is what `start_count` gives (it needs threshold <= b and #D <= 3b/10).
- At the transition j -> j+1 (1 <= j <= n-1) the `Budget T b (b^j) j D` of 376 needs: 60000 <= T (by the max);
  (32T^4)^5 <= b (by b0); b <= b^j (j >= 1, b >= 1); #D <= 3b/10 (given); 1000(1000+4j) <= b (j < n, by b0).
  T does not depend on j: one T for the whole run, chosen by n.
- `grow`: #X_(j+1) >= (#X_j - b^j/(2T^2)) * b/200. With T^2 >= 400^(n-1) >= 400^j (20^(2(n-1)) = 400^(n-1)):
  (Q_j - b^j/(2*400^j)) * b/200 = b^(j+1)/(2*200^(j+1)) + b^(j+1)/(2*400^j*200) = Q_(j+1) exactly
  (2*400^j*200 = 400^(j+1)). Monotone because b/200 > 0; Q_j - b^j/(2*400^j) > 0, so no sign issue.
- Tight case: T^2 = 400^j occurs only if 20^(n-1) >= 60000 and j = n-1, i.e. n >= 5 at the last transition.
- Size of b0: (32T^4)^5 = 2^25 T^20 dominates. n = 1..4: T = 60000, log10 b0 = 25 log10 2 + 20 log10 60000
  ~ 103.1. n = 5: T = 160000, ~ 111.6. n = 10: T = 20^9, ~ 241.7. n ~ 80000: ~ 2.08*10^6 digits.
  1000(1000+4n) never decides for n of any size of interest; threshold never decides.

## What would refute it / where a proof of this shape is weakest

- The orientation: must be chosen once (from `start_count` at level one) and not per j; check that `level`
  takes q as a parameter and that the same q is used in the recursion.
- Scale bookkeeping: `grow` returns scale b*B; the level must be at scale b^j as the statement says (b*b^j vs
  b^(j+1): a rewrite, but the Family predicate must be transported correctly); the subtracted charge is
  B/(2T^2) with B = b^j, not b.
- Casts: b^j as a natural cast to a real; Q_j in reals; a natural division would be a defect.
- `level` indexing: a pattern match on 0, 1, j+2 with the right scale exponent (b^(j+1) for the passage from
  level j+1 to j+2).
- minBase as a natural vs `threshold` as a real: the cast of b0 >= threshold must be proved.
- The budget's history condition uses j of the family being advanced (j <= n-1), so 4n suffices.
- Not delivered (to check against the notes): histories = digits of t^2, t^3 on the spans; nodes = clean words;
  a measure; the hypothesis of C4.106's `continuous_input`; anything at j = 0 or below b0.
- Small tests possible: the recurrence in exact rationals at the tight boundary and adverse rounding (integral
  populations, floors), the sizes of b0 in digits, a small-T control where b^j/(2T^2) >= Q_j.
