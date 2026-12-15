# PR 18, referee A — first reading of the statement (written before reading the proof)

Written 2026-12-15 03:10 UTC (`date -u`), after reading only: V2 §0 (statements and conventions), and the
contribution's title, theorem and first paragraph (its §1 heading and the first lines of §2 were on the same
screen; nothing of them is used here).

## The statement in my own words

Fix an integer base b ≥ 2, p := b − 1. For n ≥ 1 let N(n) ∈ ℤ^b count, for each digit c ∈ {0, …, b − 1}, the
occurrences of c in the ordinary base-b digits of n² followed by the ordinary base-b digits of n³ (no leading
zeros). `KNice b k n` ⟺ N(n) = k·(1, …, 1). `KFeasible b k` ⟺ ∃ n ≥ 1 (for k ≥ 1) with ℓ(n²) + ℓ(n³) = kb AND
n² + n³ ≡ k·b(b − 1)/2 (mod b − 1).

**Claim (contribution).** ∀ b ∈ ℤ, b ≥ 20: ∃ K(b) ∈ ℕ: ∀ k ≥ K(b): (`KFeasible b k` ⟹ ∃ n ≥ 1: N(n) = k·**1**).

This is V2's Theorem A with 216 replaced by 20 (V2 itself: Theorem C for b ≥ 20 with IC(b); IC proved for
b ≥ 216 and for b − 1 prime ≥ 19; computed false at 19 bases in [21, 70]). No bound on K(b) is claimed. The
quantifier order is ∀b ∃K ∀k; K may depend on b in any way.

The route claimed: V2's Theorem C is "IC(b) ⟹ conclusion", where IC is a property of the particular vectors
A_*, A_1, …, A_p of V2's Definition 5.2. The contribution does NOT prove IC(b) for the old vectors (it is false
at 19 bases). It replaces Definition 5.2 by other vectors. So the claim is really: **V2's Theorem C remains
true with Definition 5.2 replaced, and the replaced vectors satisfy the replaced interior condition for all
b ≥ 20.** Two separate things have to hold:

 (i) the new vectors satisfy the new interior inequalities for every b ≥ 20 (a finite list of explicit rational
     inequalities for each b, plus an analytic argument for all b);
 (ii) every other place where V2 uses Definition 5.2 (values, support, symmetry c ↔ p − c, the role of
     coordinate 0 and coordinate p, sums equal to one, the mean of the states weighted by widths being the
     target, rank of the linear part, the chamber, the order in which constants are chosen) still holds for
     the new vectors.

## What would refute it

- Mathematically: a base b ≥ 20 and infinitely many feasible k with no k-nice n. Not accessible to computation
  (V2 §10: the smallest instance of the construction is far beyond exact arithmetic).
- What CAN be refuted, and where I shall look:
  1. an entry of a new state vector below 1/(2(p − 1)) (or negative, or the vectors not summing to one) at some
     b in [20, 215], or in the analytic range by a wrong inequality;
  2. the mixture (width-weighted mean of the state vectors, in the form V2 §5/§7 uses) NOT equal to the target
     that makes the ideal count uniform: then the ideal equation is solved at the wrong point;
  3. a use in V2 of a property of the OLD vectors that the new ones lack (e.g. the old outer states uniform on
     nonzero coordinates; the first column's state having a specific coordinate equal to 0; a symmetry used in
     the cube estimate; an explicit numerical value like t_1^0, z, widths; a rank computation done with the
     old vectors);
  4. a use of "b ≥ 216" in V2 outside Proposition IC (then the theorem from 20 fails by citation even if (i),
     (ii) hold); conversely Theorem C is stated for b ≥ 20 with IC, so in principle everything else already
     holds from 20: to be verified, not assumed, and V2's Proposition IC proof for b − 1 prime may use
     primality where the contribution now needs composite p (lifts for composite b − 1 are part of V2);
  5. the bound "(1)" on the cube law u (a one-sided bound at digit 0 and an upper bound on every digit): exactly
     computable for every b and k' ∈ {1, 2} from the definition in V2 Lemma 2.5 / Definition 2.6.

## Small exact cases that can test it or its lemmas

- u^{(k')} for k' = 1, 2 and the averaged law u, by direct enumeration from V2's definition, for every b in
  [20, 400]: check (p − 1)u_c ≤ 1 for all c, p(p − 1)u_0 ≥ p − 3, u_0 = u_p, Σu = 1. Boundary: p odd with
  3 | p (g = 3), p even with 3 | p (g = 6), p = 19, 20, 21, 24.
- The old Definition 5.2 vectors: reproduce the 19 exceptions in [20, 400] exactly (this tests that my reading
  of V2's definitions is right before I use the same reading for the new ones).
- The new vectors: all entries, exact rationals, b = 20 … 215 and a sample above; the minimum of
  (entry)·2(p − 1) over all entries and bases, and where it is attained.
- The mixture identity with exact rationals at every such base.
- Lemma 5.1(a) bounds quoted (237/2000 ≤ s ≤ 1/8, (p − 1)w_l ≤ 67/64) at p = 19 and above, exact.
- The string lemma (V2's, both parts) on its hypotheses with the new marginals: what it needs from the
  marginals beyond the lower bound 1/(2(p − 1)).

## Where I expect a proof of this shape to be weakest

1. "The rest of V2 goes through unchanged" — asserted in one sentence, while V2 is 76 kB and was written around
   the old vectors. The first column (which the brief says is changed) and the count at digit zero (the term
   −(w − ℓ(A_r))·e_0 and the dig(0, ±) convention make 0 and p special).
2. The zero coordinate of the states: "uniform on its nonzero coordinates" means some coordinate is zero or
   treated apart; the string lemma requires every entry ≥ 1/(2(p − 1)) — on which index set?
3. Uniformity in b of the analytic inequalities at the bottom (p = 19): constants like 67/64 and 237/2000 are
   tight-looking.
4. Whether "KFeasible" and the set of k handled are the same as V2's (e.g. a residue class of k silently
   dropped, or K(b) allowed but the lengths/residue step of V2 §8 depending on the old vectors).
5. The Lean file proving only inequalities with hypotheses fed in as inputs, so that it does not certify the
   computation of u or of the widths.
