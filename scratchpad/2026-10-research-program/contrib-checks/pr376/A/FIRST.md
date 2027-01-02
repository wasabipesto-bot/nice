# Pull request 376 (parent-count, claim 375), referee A: first reading

Order, stated plainly: this file was written after one reading of NOTES.md and of the six Lean files as text
(their proofs are short and interleaved with the statements), and before any step was worked through or
recomputed. The derivation below is from the notes' account and C4.38 §2.4 only.

## What §2.4 needs at one level (from the record)

Fix the orientation q (3/2: square fast; 2/3: cube fast) and the level j (scale B = b^j). A set X of parents,
each a long portion with fast label P and slow label Q and a history of 2j earlier digits. C4.120 gives, for
the rows of one fast and one slow parent range, exceptional sets E (fast rows), F (slow rows), chosen after D,
T, b, B, q and the two row ranges and BEFORE the portion, K and H, with 2T²(#E + #F) ≤ B; off them every
portion with K(a + 16/B) ≤ K − 1 and 1000(K + 2#H) ≤ b has at least 0.005b children, each a Descendant.

My own derivation of the step:
1. Rows: a live parent has B/8 ≤ P, P + 1 ≤ B (and the same for Q). The natural row range is
   o = ⌈B/8⌉ ≤ P ≤ B − 1, so C4.120 is applied with origin o and n = N = B − o offsets; E, F are offsets,
   translated by o.
2. K = 1000 needs 1000(a + 16/B) ≤ 999, i.e. a ≤ 999/1000 − 16/B; with 374's a ≤ 2000/2003 on guarded
   portions: 2000/2003 + 16/B ≤ 999/1000 ⇔ 16/B ≤ 999/1000 − 2000/2003 = 997/2003000 ⇔ B ≥ 32048000/997
   ≈ 32144.4. So B ≥ 100000 suffices (room).
3. History: #H = 2j gives 1000(1000 + 2·2j) = 1000(1000 + 4j) ≤ b: exactly C4.120's condition at K = 1000.
4. Loss of parents: X \ Ready ⊆ {x : P ∈ E} ∪ {x : Q ∈ F}; with P and Q each injective on X, the two sets have
   at most #E and #F elements: 2T²(#X − #Ready) ≤ 2T²(#E + #F) ≤ B.
5. Children: the map (x, i) ↦ (bP + i, bQ + s_i, child span, H ∪ {i, s_i}). Fast label injective on pairs by
   the radix (i < b) and injectivity of P on X; slow label: radix (s_i < b) gives Q and s_i, injectivity of Q
   gives the parent, and then s_i determines i only if the slow labels of one parent's children are distinct:
   this needs C4.118 (strictly increasing labels on one cut) and that the cut is the same for every child of
   that parent. #X' = Σ_{Ready} #children ≥ (b/200)#Ready ≥ (b/200)(#X − B/(2T²)).
6. New history: size 2j + 2 needs i ≠ s_i, i ∉ H, s_i ∉ H: all three are in Descendant.
7. First level: 374 gives #seeds ≥ b/100; splitting by orientation, one side has ≥ b/200; injectivity of
   both labels within one side from C4.114's injective labels on the pool.

## What would refute it / where a proof of this shape is weakest

- E, F depending on the node or its history (C4.120's order must be kept: E, F before w, K, H).
- The row range of the guard not inside the range to which C4.120 was applied (8 ∤ B: ⌈B/8⌉ vs B/8).
- A collision of slow labels among children of one parent (cut not fixed by the parent), or a digit equal
  to b (radix failure), or a parent counted twice.
- Budget hypotheses that the first-level family cannot meet (b ≥ (32·60000⁴)⁵ ≈ 1.2·10^103 is far above
  4.9·10^69: compatible, the larger wins).
- A lower bound that is negative for sparse families: not an error, but the induction needs #X ≫ B/(2T²).

Small exact cases: row ranges for every B up to a few thousand, the radix with digit b (must collide), loss
counts with overlapping E, F, root and child labels on the actual curves at small b (geometry only; the
counts ≥ b/200 have no content below ≈ 1.2·10^103).
