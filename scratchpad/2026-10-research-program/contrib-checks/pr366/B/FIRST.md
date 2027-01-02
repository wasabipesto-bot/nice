# FIRST.md, referee B of pull request 366 (written before reading any proof of the contribution)

Read so far: C4.38 §2 (`contrib/lumen/full-heads/NOTES.md`, lines 79 to 278), the "Results" section of
`fast-children/NOTES.md` (statements only, lines 9 to 60), the assignments file's paragraph on 366.

## What the record asks for (C4.38 §2.4, first paragraph, with §2.1 and §2.3)

Fixed depth j, a long level-j parent J, slope a = S'/F' taken at its left endpoint, 2/3 <= a <= 1, fast span
l >= d(a), d(a) = (3/10)(1 + 1/a) + 1/100, p_a = 1 + a - 2a d(a) = 2/5 + (19/50)a. Sentences:

(R1) "There are b*l + O(1) complete fast units at depth j+1."
(R2) "outside the exceptional parents, the number of long children is b*l*p_a + o(b)".
(R3) "Those with a forbidden fast digit number at most (3b/10)p_a + o(b) by the weighted estimate and the fact
     that each index r occurs once in the fast enumeration."
(R4) "Counting instead from the slow side, at most (3b/10)p_a/a + o(b) have a forbidden slow digit."
(R5) "the at most two partial units at the parent ends cost only O(1)."
(R6) Subtraction: b p_a (l - (3/10)(1 + 1/a)) + o(b) >= b p_a/100 + o(b).

Quantifiers: for every fixed T (hence j <= T), b large depending on T; the exceptional parents are o(b^j) in
number; the masks (forbidden fast digits, forbidden slow digits) are fixed before the exceptional set is chosen
(§2.3: "the exceptional parents allowed to depend on them", "finitely many weight choices and both coordinate
orders"); the statement holds for ALL intervals of phases simultaneously, in particular for the moving cutoff
that depends on a (hence on the parent).

## My derivation of what 366 should deliver

Fast unit k = bP + r of a fast parent P; reference a; the slow coordinate at its left end has phase
u_r = {Y(0)}. Linearised, the unit holds a slow-constant portion of length >= d exactly when u_r lies in the
circular arc [1 - a(1-d), 1 - a d + 1) (wrapping), of length p_a. With weights w_r = 1[r not in D] (a mask fixed
before the parents), C4.109 gives, for all parents outside a set of at most B/(4T^2), the weighted count in
every circular interval within 12b/T of (length)*(weight sum). Hence, over a cut u <= r < v,

   F >= p_a * #{u <= r < v : r not in D} - 12b/T - (curvature/threshold tolerance) >= p_a (v - u - #D) - 12b/T - c.

Slow side (364): S <= (p_a/a) #D + 12b/T + c' (for the arcs v <= 1 - d or v >= 1 + d - 1/a, total p_a/a; note
p_a/a may exceed 1 at a = 2/3: p/a = 0.6533/0.6667 = 0.98, so still < 1, but the two slow arcs are one circular
arc only if they are adjacent mod 1; they are: [1+d-1/a, 1) joined with [0, 1-d]).

   F - S >= p_a (v - u) - p_a #D (1 + 1/a) - 24b/T - c - c'
         >= p_a (b d(a) - 2) - p_a (3b/10)(1 + 1/a) - 24b/T - c - c' = p_a (b/100 - 2) - 24b/T - c - c'.

At a = 2/3 (worst, p_a/100 increasing in a, if the error terms do not depend on a): p_a/100 = 0.0065333...;
with T = 60000, 24/T = 0.0004; slack 0.0065333 - 0.0004 - 0.006 = 0.0001333 b, which must pay 2 p_a + c + c'.
So T >= 60000 is about the smallest round T that works with error 12b/T on each side (T >= 45000 is needed:
p/100 - 0.006 = 0.000533 > 24/T iff T > 45000). I expect the numerical lemma to be tight near a = 2/3.

## What would refute it

- A parent outside the exceptional set, a cut [u, v), D, with F < p_a(v - u - #D) - 12b/T - 64 (infeasible to
  exhibit at the stated sizes: b >= (32 T^4)^5 >= 32^5 at T = 1; test the inner lemmas instead).
- An exceptional set that depends on the cut, on a, or on the slow row (rule: "one set per parent").
- The `Long` predicate differing from 356's (a different threshold, a closed instead of half-open interval).
- A numerical comparison that fails at some a in [2/3, 1] (e.g. error terms growing with 1/a).
- Independence of fast and slow digits being used (it is not needed by the count above: two separate counts).

## Small exact cases that can test the statement or its lemmas

- The phase-set lemma: for a line of slope a in [2/3,1], the set of slow phases u at the left end of a full fast
  unit for which a portion of length >= d fits in one slow unit, exactly (rational a, d), including ties
  u = 1 - a d and u = 1 - a(1 - d), and the "at most one portion per unit" (2d > 1/a? no: at most one LONG
  portion per fast unit needs d > 1/2; d(a) >= 0.61).
- The curved version: Y(t) = m((k+t)/m)^q, exact rationals, small m; the actual Long predicate vs the
  linearised arc, counting mismatches near the arc ends (what the 64 must pay).
- The numerical comparison over a in [2/3, 1] in exact rationals (both ends, interior).
- The threshold (32*60000^4)^5 in digits.

## Where I expect a proof of this shape to be weakest

1. Passing from the linearised arc to the curved `Long` predicate: the reference slope a is taken at some z in
   [P/B, (P+1)/B] but the actual slope varies along the parent; the count moves by the number of phases in a
   thin band at each arc end: that band must be counted by the SAME interval estimate (not bounded by "O(1)").
2. The exceptional set being one per parent for all cuts and slopes (C4.109 gives all circular intervals at once
   for one mask: fine if the cut [u, v) is handled through the weights, it is NOT: a cut restricts r, so it must
   be a sub-interval estimate; does C4.109 give all index intervals simultaneously?).
3. The joint statement's pairing: S is computed on a slow row with its own reference 1/a; is a required to be a
   valid slope of that row (hypotheses of 364's `bad`)?
4. Natural subtraction in v - u - #D and cast conventions; #D counting digits outside [u, v).
