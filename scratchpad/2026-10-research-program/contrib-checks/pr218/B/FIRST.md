# Pull request 218, referee B: what is claimed, before reading the proofs

Written 2026-12-28 11:51 UTC (date -u in the call before the write), after reading only `NOTES.md` §1 lines 1 to 81,
the pinned definitions (`Basic.lean`, `Statements.lean` §4) and `W3/C4-QS.md`. No proof section read yet.

## The claim in my own words

Pinned setting at 10 | b: L = 2s, s = b/10, e = 0, B = U = b^s; prefixes x with b^(s−1) ≤ x < b^s. Family G with
b = PQ, gcd(P, Q) = 1, P ≥ 3, log P = o(log b) (P = 3 allowed), Mx = P^(2s) (My = Q^s on the other side; with e = 0
the family conditions hold prime by prime: P-primes α = 2sa, γ = 0; Q-primes α = 0, γ = sa).

There is b₀ (not effective) such that for every such b ≥ b₀ there exist, computable deterministically in time
b^O(1) with an ABSOLUTE exponent:
- Z ⊆ [0, b) with |Z| = (3/4 + o(1))b;
and for EVERY set M of d = ⌊b/100⌋ letters outside Z (any choice, not only a constructed one), EVERY residue
r mod b − 1 and EVERY A ⊆ M, a randomized procedure, time b^O(1) in the worst case, returning FAIL or an x with
- P^(2s) | x, x ≡ r (mod b − 1), x/B ∈ [1/2, 199/200);
- the pinned D(x) (commonTop of the squares, then of the cubes, of xB and xB + B − 1, each capped at s) without
  repeat, A ⊆ set D(x) ⊆ Z ∪ A;
and Pr[not FAIL] ≥ 2^(−o(b)), the o(b) uniform over r, M and A (one function of b only).
That is (P1) to (P3) of Proposition E with Z_D = Z, a_j = M, the success bound for every vector, and b = Θ(d).

## What would refute it

- One (b, r, M, A) in the range with success < 2^(−εb) for a fixed ε, or an output violating (P1) to (P3).
- A hypothesis of a cited input (C4.37 `TRANSFER.md`, C4.38 §2 and §3) not met at P = 3 or at b = 2·3·5·m: C4.37
  was stated at b = p·2^α·5^γ with p a large prime; C4.38 was recorded for 3 ≤ P ≤ b^(1/8−ε) and alphabets of at least
  7s letters, with constants c_ε, C_ε, not 1 + o(1).
- A marker at a slot outside the COMMON list (D is a prefix of H, it loses the last entries and every entry after a
  carry run), or a marker of A forced at a level where the grid no longer resolves digits.
- The background depending on A or on the residue (not allowed: public data are fixed before the vector).
- The bound depending on M (the "any d markers" clause) through a union bound that is not paid.

## Small exact cases

- The base-60 control named in the assignment (P = 3, Q = 20, r = 0, Z = digits not ≡ 3 mod 4, grid of 737 points):
  my own transcription of D(x), H(x), the grid, the cells as index intervals, exact counts.
- The trial's forward law at a small base in exact rationals: enumerate the trial's tree, compute the mass of every
  output point, compare with the identity the notes call (15) point by point. Mutants: an off-by-one cell boundary,
  the cube digit taken from the wrong end, D replaced by H, the marker placed in a cube slot, the residue dropped.
- What small bases cannot show: the asymptotic success bound (there s − R, the unresolved levels, is a large share
  of s, and markers d = ⌊b/100⌋ are 0 or 1).

## Where I expect such an argument to break

1. The cited prefix estimate used at these bases and with PRESCRIBED letters at given slots (a one-letter
   alphabet at a slot is not an alphabet of ≥ 7s letters); and beyond the depth the grid resolves.
2. The passage from an estimate for most parents/most backgrounds to EVERY vector with ONE background: a
   derandomised background must be good for all 2^d subsets and all residues and all marker sets at once.
3. The proposal-versus-uniform comparison: a lower bound on success needs the proposal mass of good points not
   to be too small, i.e. the local fractions bounded on typical completed points; "typical" under which law.
4. D versus H at marker slots and the 199/200 end of the band.
5. The count of unresolved levels: s − R = 2s·log_b P + O(1) is o(b) only if log P = o(log b); at that edge the
   cost exp(O(s − R)) must still be o(b) with the constants the argument actually has.
