# PR 338 (grid-rows), referee A: first notes (written 2027-01-01 18:04 UTC, before reading the Lean proofs)

Read so far: NOTES.md of grid-rows, issue 337, PR body and comment, C4.41 §5 (cube-lifts/NOTES.md 265-326),
the statements of `row`, `prefixCount`, `passes`, `from_counts` (Product.lean), `leftWord`, `low` (Join.lean),
`win`, `word`, `start` (LiftsGrid.lean), `admissible` (Pick.lean), `common`, `key` (Selected.lean),
`event`, `event_iff` (UTEvent.lean), `written`, `place` (UTLetters.lean), `letter` (EPCarry.lean).

## The step, from the record (C4.41 §5)

Fix b = pQ = 10s, s > 0, B = b^s, M = p^(2s), D = (b-1)M, N = B/D (real). For every h < p^s and every eta in S:
r = least residue of -Q^s eta mod (b-1); x0 = least solution mod D of x0 = p^s h (mod M), x0 = r (mod b-1)
(exists since gcd(p, b-1) = 1 as p | b); xi = x0/D in [0,1). Rows x = x0 + D j with x/B in I = [1/2, 199/200)
correspond exactly to integers j with (j+xi)/N in I. Each such x is p^s h + M m with m >= 0, x = r mod (b-1),
B <= 2x, x < B. For t = x/B in I the top s digits of (xB)^k (k = 2, 3) are the first s fractional digits of t^k,
because (xB)^k = b^(2sk) t^k has exactly 2sk digits when t^k >= 1/b (t^2 >= 1/4, t^3 >= 1/8: needs b >= 8).
With Z = [0,b) minus (E u W), E = set of `low b (Q^s eta) s` (<= 2s letters), W = set of `win b Q s eta h`
(<= s letters), #Z >= 7s; the event "the 2s first digits of t^2, t^3 are pairwise distinct and in Z" is
exactly: leftWord nodup and disjoint from E and from W, i.e. the last three clauses of `row`.
So a lower count of good j (for this Z and this xi) gives L distinct rows (j -> x0 + Dj injective).

What the Lean statement must contain to do this work: the quantifier "every h < p^s" (not h = 0), the residue
r with r + Q^s eta = 0 mod (b-1), the same endpoint conventions ([1/2 closed, 199/200 open), no loss of rows,
the digit order reversed consistently (Nat.digits is least significant first; `written` reads indices
i-1-j/2, interlacing t^2 and t^3), leading zeros impossible on the band (lengths full), repeated digits
kept as failures, no disjointness of E and W assumed.

## What would refute it / where I expect weakness

1. **The quantifier over Z in `lowerCount`.** If Z ranges over all finite sets of naturals of card >= 7s
   (not only subsets of [0,b)), then Z = {b, ..., b+7s-1} admits no good point at all and `lowerCount ... L`
   with L >= 1 is FALSE for every size: the hypothesis would be unsatisfiable and `input_two`, `rectangle`
   worth nothing for L >= 1. Check the definition first.
2. **Quantifier over xi in [0,1)** (all reals): for L >= 1 the hypothesis needs `wide` nonempty for every xi,
   i.e. roughly 0.495 N >= 1, and for every Z with 7s digits a point whose 2s digits avoid the 3s removed
   digits. A hitting-set argument: if the number of wide points with nodup words is <= 3s, some Z kills all.
   I expect `lowerCount b s 1 (density b p s)` to FAIL at b = 20, 30, 40 (explicit witnesses Z, xi), and to
   be undecidable by exhaustion beyond (min over Z is a hitting-set problem). Smallest sizes:
   b=20,s=2: p in {2,5,10,20}; N = 400/(19 p^4), p=2: 1.32. b=30,s=3: p=2: N = 27000/(29*64) = 14.5;
   p=3: 1.28. b=40,s=4,p=2: N = 10^4/39 = 256.4. b=50,s=5,p=2: N = 12.5^5/49 = 6228. b=60,s=6,p=2: 193,061.
3. N is real: the ceilings in `wide` must use N, not an integer part; j negative must be excluded or shown
   impossible (x0 < D and x >= B/2 > 0 force j >= 0 when D > 0); `toNat` of negatives is 0.
4. `headBlock`/`leftWord` vs `written`: an off-by-one in the index 2sk-1-j, or a length 2sk-1 case
   (impossible for b >= 8 on the band; b = 7 fails for cubes near t = 1/2: (1/2)^3 = 1/8 < 1/7).
5. #E <= 2s, #W <= s: card of toFinset <= length; lengths of `lowDigits` must be exactly s (from Pinned).
6. `rectangle` must keep from_counts' hypotheses (p > 0, coprime p Q, S nonempty, admissible, L > 0) and its
   conclusion verbatim.

Small exact tests planned: CRT origin and the bijection j <-> rows by enumeration of x in [B/2, 199B/200)
at (p,Q) = (2,5),(5,2),(2,10),(5,4),(2,15),(3,10); the digit identity leftWord vs written for all such x;
explicit witnesses against `lowerCount b s 1 N` at b = 20, 30, 40 (and a greedy attempt at 50).
