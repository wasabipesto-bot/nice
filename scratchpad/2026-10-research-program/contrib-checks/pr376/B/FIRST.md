# FIRST.md (referee B, pull request 376), written before reading any proof of the contribution

Written 2027-01-02 from C4.38 §2.3 and §2.4 (full-heads/NOTES.md), the entries C4.114 and C4.120, and the
coordinator's one-paragraph reading of 376 only. No NOTES.md proof and no Lean proof read yet.

## What the record asks for at this point (one induction step of §2.4, plus its start)

Record, §2.4 last paragraph: "Starting from §2.2 we obtain ≫_T b^T clean long cells at depth T, since at each of
the fixed number of steps the total number of exceptional parents is o(b^j), even if all of them were clean."

In quantifiers, for one step j → j + 1 (fixed j ≥ 1, b large, D with #D ≤ 3b/10 fixed FIRST):
(S1) there is an exceptional set X_j of level-j parents with #X_j = o(b^j) (the set may depend on D and b, on the
     weights used in §2.3, but NOT on the particular parent, nor on its ancestors' digit history chosen later);
(S2) every clean long parent outside X_j has ≥ 0.005b clean long children (two new digits each, distinct, outside D
     and outside the 2j digits already used by its ancestors);
(S3) children of distinct parents are distinct cells (they are disjoint subintervals), and the children are again
     clean long cells of level j + 1, so the step can be repeated;
(S4) hence #(clean long, level j + 1) ≥ (#(clean long, level j) − #X_j)·0.005b.
Start (§2.2): ≥ 0.007b clean long cells at level one (recorded here as C4.114: 0.015b clean long cells, both labels
injective on the pool, b ≥ 4.9·10^69, #D ≤ 3b/10).

## What a finite Lean statement must contain to do that work

(a) A node type carrying the two labels (fast floor P, slow floor Q at scale B = b^j), the span, and the history
    H of used digits, with #H = 2j (or ≤ 2j) so that the local step's budget 1000(K + 2#H) ≤ b is met.
(b) The exceptional sets must be chosen before the parent: C4.120's `branching` gives E (fast rows), F (slow rows)
    with 2T²(#E + #F) ≤ B, quantified before j, k, the portion, K and H. So E, F may depend on D, b, B, T, the two
    row origins, but not on H. The pullback to parents: a parent is lost only if P ∈ E or Q ∈ F; with P, Q each
    injective on the family, #lost ≤ #E + #F ≤ B/(2T²). This is where injectivity of BOTH columns is needed.
(c) The child update: fast label bP + i, slow label bQ + s_i; history H ∪ {i, s_i} with two new elements (i ≠ s_i,
    both ∉ D ∪ H), so #H' = 2(j + 1).
(d) Injectivity at the next level: fast labels bP + i distinct because i < b and P injective (radix); slow labels
    bQ + s_i: across parents with distinct Q by the radix (s_i < b); within ONE parent by strict increase of s_i in
    i on one covered cut (C4.118). Across two different parents with the same Q? excluded because Q is injective.
(e) A count of distinct children: #next ≥ (#X − B/(2T²))·(b/200), where b/200 = 0.005b.
(f) A start: a family at B = b, j = 1 with both labels injective, of size ≥ c·b. The record has ≥ 0.007b on both
    sides of 2/3 together; a Lean family of one orientation q (q = 3/2 or 2/3) can only be one side, so half of
    374's b/100 gives b/200 for the larger side.

## What would refute it, and small cases

Refute: two children with equal slow labels (e.g. two parents with the same Q, or non-monotone s_i); a parent
lost that is neither in E nor F's preimage; a history larger than 2j (budget fails); the guard/row range failing
for a child (label below B/8 at scale bB, or label + 1 > bB); E, F depending on H. Small exact tests: the row
origin ⌈B/8⌉ at 8 ∤ B; the child labels bP + i at i = 0 and i = b − 1 against [bB/8, bB − 1]; preimage counts
with overlapping E, F preimages; a two-parent toy with equal Q to show the need for slow injectivity.

## Where I expect the weak points

1. Whether "Live" fixes #H = 2j exactly and whether the step needs H to be the ancestors' actual digits (it
   should not: C4.120 accepts any finite H with the budget).
2. Whether the family at the next scale is still in the rows' ranges (`Row` of C4.116 at scale bB, origin ⌈bB/8⌉),
   and whether the rows' length parameters n, N (P + n ≤ B) are chosen consistently for all j.
3. The first level: C4.114's seeds come with both labels injective on the whole pool; after splitting by side, each
   side is injective; but the guard of 374 (cube digit ≥ B/8, the split trims) must make them `Portion`s with
   slope in [2/3, 1] on the closed span: a seed near t = 2/3 or near the ends of I is the risk.
4. The count is negative when #X < B/(2T²): the statement then says nothing; at B = b^j with T fixed the loss
   B/(2T²) = b^j/(2T²) is a FIXED fraction of b^j, not o(b^j) as in the record: the family must be at least
   b^j/(2T²) for the step to give anything; with #X ≈ c·b^j and c shrinking by 1/200 per level, T² must grow like
   200^j (this is 378's business, but 376 must not hide it).
5. The record's "o(b^j) exceptional parents" is replaced by B/(2T²) with T fixed: a narrower-but-explicit form.
