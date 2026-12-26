# PR 164, referee B: before reading the proof

## The statement in my words

Objects: for a base b ≥ 3 and i ≥ 1, a node at depth i is a residue r mod b^i such that the i low base-b digits of
r² and the i low digits of r³ (zero padding) are 2i pairwise distinct values. T_i = number of such nodes. Children
of r: r + b^i z, 0 ≤ z < b. Then b·T_i − T_(i+1) = number of (live parent, z) whose child dies (every node at depth
i+1 has a live parent, since its truncation keeps the old 2i letters).

Claim: for every ε > 0 there is b₀(ε) such that for every integer b ≥ b₀ and every integer i with 1 ≤ i ≤ ⌈ln b⌉,
b·T_i − T_(i+1) ≥ (4i − ε)·b^i. Uniform in the shape of b (no hypothesis on factorisation). Not effective
as far as the headline goes (o(1)).

Consequence claimed: Conjecture T at those levels, since 2i·T_i ≤ 2i·b^i < (4i − ε)b^i.

## What would refute it

A sequence of bases b → ∞ and levels i ≤ ⌈ln b⌉ with losses ≤ (4i − c)·b^i, c > 0 fixed. Candidates: bases with
many small prime factors (primorials, 2^a·3^c, highly composite), where the new letters X = A + 2uz and
Y = B + 3u²z run over cosets of large subgroups for many u, and old letters may be congruent to A mod gcd(2u, b)
less often than 1/gcd (a bias in digits of squares mod small divisors). Small exact cases cannot refute an
asymptotic claim, but the per-term ratios (loss per parent per (new letter, old position) pair) at small bases of
each shape show whether a deficit is shrinking or stable.

## Exact tests I can run

- b·T_i − T_(i+1) over 4i·b^i and over (4i+1)·T_i for i = 1..4 at primes, 2q, prime powers, 12, 30, 60, 210, 2^a·3^c.
- The split: for live parents, Σ single hits (X = an old letter, Y = an old letter), double hits within one word
  (must be zero on live parents), opposite-word overlaps (X and Y both old), X = Y collisions; each hit pair
  (word, old position) separately averaged, to see whether every one of the 4i pairs is ≈ 1 per parent.
- The truncated count g·[A ≡ d mod g] restricted to g ≤ G, and what is discarded.

## Where a proof of this shape is weakest (expectation)

1. Lower bound by inclusion–exclusion: losses ≥ Σ single hits − overlaps; needs the single-hit sums LOWER
   bounded over LIVE parents (averages over all b^i parents minus an UPPER bound on dead parents' hits) and the
   overlaps UPPER bounded. Watch the direction of every correction.
2. Level 1 (b parents only: no averaging over higher digits): digits of u² and u³ and ⌊u²/b⌋ mod g need an
   equidistribution statement in residue classes with modulus up to b — a Weyl/complete-sum estimate whose error
   must be o(1/ln b) relative, uniformly in the shape of b. Bases with τ(b) large: the truncation threshold G = b^0.001
   vs τ(b) = b^(O(1/lnln b)) — only asymptotic.
3. Uniformity in i up to ⌈ln b⌉: error per (letter, position) pair must be o(1/ln b), with 4i pairs.
4. The opposite-word overlaps: structured targets (old letters are themselves digits of r², r³), so the "1/b
   probability" heuristics need an argument; special u (gcd(u, b) large) give per-parent overlaps up to b.
