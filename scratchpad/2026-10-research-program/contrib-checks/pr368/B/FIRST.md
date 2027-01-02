# FIRST.md (referee B, pull request 368, child-match), written before reading any proof of 368

Sources read for this: C4.38 §2 (the record's text, full-heads NOTES lines 79 to 278), the assignments
paragraph on 368, and the STATEMENTS (not proofs) of the imported `joint` (366), `forbidden`, `bad`,
`Supports` (364), `kept` (366), `Span`, `Fits`, `digit`, `portion`, `rise`, `Inside` (360), `Cell`,
`Long`, `depth`, `graph`, `speed`, `height`, `slope` (354/356). The 368 Lean files only as declaration heads.

## What the record asks for (C4.38 §2.4, first paragraph)

In a long parent J at level j (slope a = S'/F' at its left end, fast span l in units of the child grid
divided by b) the long children are the complete fast units r of level j+1 inside J carrying a portion of
fast length d(a) inside one slow unit. The record subtracts two counts:

  #(long, fast digit allowed, slow digit allowed)
     >= #(long, fast digit allowed) - #(long, slow digit forbidden)             (*)

and bounds the second count from the SLOW side: "counting instead from the slow side, at most
(3b/10)p_a/a + o(b) have a forbidden slow digit". That step silently uses an injection: each long child
with forbidden slow digit s lies in the slow unit s, and that slow unit "supports" a portion of fast length
d(a) (the slow-side success condition v <= 1-d or v >= 1+d-1/a of §2.1), and distinct long children give
distinct slow units (two long portions cannot share a whole slow index: a*d(a) > 1/2). Then
    b*p_a*(l - 3/10*(1+1/a)) + o(b) >= b*p_a/100 + o(b)   with l >= d(a).
My constants: p_a = 2/5 + 19a/50 is increasing, so min at a = 2/3: p = 49/75, b*p/100 = 49b/7500 =
0.006533..b. With the two weighted errors 12b/T each and T >= 60000: 24/60000 = 0.0004, leaving
0.006133..b > 0.006b, minus O(1) terms (the 2-unit loss at the cut ends, costing <= 2*p_a units, and the
128/5 of `forbidden`), absorbed for b huge. So 0.006b is the natural constant; the margin is about 1.3e-4*b.

## What a Lean statement of this step must contain

For all q in {3/2, 2/3}, p = 1/q, scale B >= b, a fast parent row index P, a slow parent row index Q, a cut
[u, v) of fast child indices (the children inside the long portion of the parent), under a hypothesis
("cover") saying the fast child units of the cut lie over the slow parent unit Q (so every slow digit of a
kept child, i.e. floor(height at the portion's left end) - b*Q, lies in [0, b)):
 (i) the map r -> slow digit of r is injective on the kept children (no multiplicity) and its image on the
     rejected ones (slow digit in D) lies in `bad p Q B b D 0 b` - the slow units of the WHOLE slow row,
     tested with 364's `Supports` on the full slow unit, not the clipped one;
 (ii) hence #both >= #kept - #bad (natural subtraction must not hide this: as reals or as `#kept <= #both +
     #bad`);
 (iii) labels: the slow label is the actual floor of the slow coordinate over the whole portion (half-open
     floor containment), and the fast label is r;
 (iv) with 366's `joint`: for the non-exceptional pairs (j not in E, k not in F, 2T^2(#E+#F) <= B) and a
     COMMON reference a (slope q z = a with z in the fast parent segment, slope p y = 1/a with y in the slow
     parent segment), and v - u >= b*d(a) - 2, u <= v <= b, the Block hypothesis: #both >= 0.006b.

## What would refute it / small tests

- A kept child whose slow label is outside [0, b) under the cover hypothesis (cover too weak), or two kept
  children with the same slow label (portions overlapping a slow unit), or a rejected child whose slow unit
  fails `Supports` (inversion of the power at the wrong scale bB, the wrong speed: `Supports` uses
  depth(1/H(s)) with H the slow-side speed; must equal the fast depth(slope q at the portion start)).
- Tests: q = 3/2 and 2/3, small bB where the portions can be computed exactly; ties where the portion's
  left end is an exact slow integer; portions ending exactly at a fast or slow integer (Fits.top with
  equality: w.hi = digit + 1); clipped slow units at both ends of the cut.

## Where I expect a proof of this shape to be weakest

1. The inversion height p (bB) (height q (bB) x) = x needs qp = 1 AND x >= 0; the Supports test needs
   1/slope p(height q x / bB) = slope q (x / bB) exactly (reciprocal of the derivative of the inverse).
2. Offset integrality: the slow label is digit(rise) - b*Q in ℕ (natural subtraction): if the cover does not
   force digit >= b*Q, the label truncates to 0 and injectivity or the image claim fails.
3. What `matched` carries of `joint`: whether the slow count range [l, r) is [0, b) and whether the common
   reference a is really common (the same a in both slope conditions) and attainable by a point of the
   segments: the record uses the slope at the left end of the parent, with O(diam) tolerance; `joint` needs
   exact equalities slope q z = a and slope p y = 1/a, which for q = 3/2, p = 2/3 means y corresponds to z
   (y = z^q) only if that lies in the slow segment.
4. Thresholds: T >= 60000 and b >= (32T^4)^5 >= about 1.2e103: no content at any reachable size; the
   inner combinatorial statements (charge, count, labels) should hold for all sizes and are testable.
