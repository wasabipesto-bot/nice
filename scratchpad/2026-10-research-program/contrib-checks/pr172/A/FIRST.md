# PR 172, referee A: statement before the proof

Claim: for all integers b >= 210, s >= 8, B = b^s, all finite X in [B, bB), Y in [0, B), m = |X| >= 1,
n = |Y| >= 2, if for each y in Y the value floor((xB+y)^3/(bB^2)) mod B is the same for all x in X (W* at e = 1,
no fibre hypothesis), then m*n <= 1000 b^(1/3) B. No dependence on omega(b), no further threshold on B.

The object is (W*) at e = 1 as defined in W3/C4-Q.md section 1 (to confirm against the text).

Refutation: a closed rectangle with m*n > 1000 b^(1/3) B at some b >= 210, s >= 8. Out of computational reach
directly (B >= 210^8 ~ 3.8e18); trivial bounds m <= (b-1)B, n <= B give m*n <= b B^2, so the claim is never empty
in principle, but no exhaustive data at b >= 210, s >= 8 is possible. Only lemmas (covering lemma, gcd identities,
near-integer counts, numeric inequalities) can be tested on small instances.

Expected weak points: (i) the removal of F = (3/2)^(omega-2) and of the threshold B >= 2^60 b^(19/3) of C4.21
(where is C4.21 cited outside its range, e.g. its threshold?); (ii) gcd identities with many primes and capped
valuations; (iii) "charges flat triples once across the union"; (iv) the step approximation -> exact
divisibility at denominator <= b; (v) constants absorbed by t = b^(1/3) at b = 210 exactly.
