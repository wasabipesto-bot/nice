# Pull request 364 (slow-children), referee B: derivation before reading the proofs

Written after reading only C4.38 §2 (full-heads NOTES lines 79 to 278), the entry C4.109, the assignment paragraph
of 364, and the definitions and end-statement headers of the seven modules (not their proofs).

## What the record asks for (C4.38 §2.1 second half, §2.3 last sentence of the first paragraph, §2.4 "from the slow side")

Slow unit picture. On a piece let S be the slow power and F the fast power; in slow coordinates F = S^q with
q = 2/3 (left piece, S = t³, F = t²) or q = 3/2 (right piece, S = t², F = t³). dF/dS = q S^(q-1) = 1/a(t),
a = min(3t/2, 2/(3t)) in [2/3, 1], so h := 1/a in [1, 3/2]. At level j+1 (m = b^(j+1) = bB, B = b^j) the slow
unit with index bA' + r (A' the slow parent index, 0 <= r < b) carries the graph Y(s) = m((bA' + r + s)/m)^q,
s in [0, 1], and Y'(s) = q((bA' + r + s)/m)^(q-1) = 1/a at that point.

A long child in that slow unit is a cell [s, t] (s = 0 or Y(s) an integer; t = 1 or Y(t) the next integer) with
fast span Y(t) - Y(s) >= d(a(s)), d(a) = 3/10(1 + 1/a) + 1/100 = 31/100 + 3h/10. For the straight line of slope
h and starting fast phase v = frac(Y(0)), my own derivation: the pieces of the fast range [v, v + h) cut at
integers are [v, 1) (length 1 - v), [1, min(2, v + h)) and possibly [2, v + h) (length < h - 1 <= 1/2 < d).
So a long child exists iff v <= 1 - d or v >= 1 + d - h (with ties allowed: "at least d"). Disjoint since
2d - h = 31/50 - 2h/5 > 0 for h < 31/20. Union length 1 + h - 2d = 19/50 + 2h/5 = p_a/a. At most one long child
per slow unit (two would need 2d <= h).

Curved version I expect: if Y is increasing on [0, 1], Y(1) - Y(0) <= h + e and Y' >= h - e, then a long child
(with the threshold at its own left end, d(1/Y'(s)) >= d - 3e/10) forces
  v <= L := 1 - d + 3e/10   or   v >= R := 1 + d - h - 13e/10.
Proof: if floor Y(s) = floor Y(0) then Y(0) <= Y(s) <= Y(t) - d + 3e/10 <= floor Y(0) + 1 - d + 3e/10; otherwise
Y(0) + h + e >= Y(t) >= floor Y(s) + d - 3e/10 >= floor Y(0) + 1 + d - 3e/10. Only monotonicity, the span bound
and a lower bound for the slope are needed; no tangent or curvature bound beyond the drift of the slope.
Complement of the open gap (L, R): length 1 - (R - L) = p_a/a + 8e/5. Need 0 <= L < R <= 1: holds for
h in [1, 3/2] and 0 <= e < 1/80 (R - L = 31/50 - 2h/5 - 8e/5).

Parent drift: the slow coordinate (bA' + r + s)/m runs over [A'/B, (A'+1)/B] for r < b, s in [0, 1]. The slope
q x^(q-1) has derivative at most 3/(4 sqrt(1/8)) = 2.12 (q = 3/2) or (2/9)·16 = 3.56 (q = 2/3) on [1/8, 1], so
the drift over a parent is at most 32/(9B) <= 32/(9b). So e = c/b with any c >= 32/9 works for every reference
z in the parent; e = 16/b gives 8e/5·W <= 128/5 for W <= b.

Then with a fixed mask w (0 <= w <= 1) and the C4.109 exceptional set (Arc form, `all_arcs`, applied to the arc
"open gap (L, R)" of length R - L, values free at the two ends): for j outside E, every cut [u, v) within [0, b),
  sum_r w_r 1[long child in r] <= W - sum w_r 1[frac Y_r(0) in (L, R)] <= (p_a/a + 8e/5) W + 12b/T,
W = sum_r w_r. The order: E depends on the mask only; cut, z and h come after E. This is what I will hold the
Lean text to; the constant 128/5 is what e = 16/b and W <= b give.

## What would refute it / where it could fail

- A slow unit with an actual long child (threshold at its left end) whose starting phase lies strictly inside
  (L, R): would refute the pointwise step. Test: exact rational straight lines and the true power graphs, phases
  near L and R, h = 1 and h = 3/2, both left-end kinds (s = 0 and s an integer crossing).
- The Lean `Supports` must be implied by every actual long child (otherwise the count is of something else): check
  that its s may be any cell left end, that its tie conventions (right end allowed, span >= d) contain the record's.
- E must be quantified before cut, z, h. A dependence of E on z or on the cut would break the use in §2.4.
- The gap must be an `Arc` with the right endpoint freedom (open gap, endpoints in the complementary test).
- Constants: 12b/T from C4.109 unchanged; 128/5 = (8/5)·16; the drift constant 16 vs my 32/9.
- No content below C4.109's size (32·13^4)^5 ≈ 6.4·10^29 at T = 13; below that the bound exceeds W.
- Weakest places I expect: the drift lemma (uniform in r, s, z), the Lean `depth (1/H s)` (Lean's 1/0 = 0), the
  hypothesis h in [1, 3/2] vs the actual slope range on the chosen power, the Row hypotheses (A + 1 <= B) as
  discharged from C4.109's Grid (A + n <= B), and whether the count is of slow units (at most one long child each)
  rather than of long children.
