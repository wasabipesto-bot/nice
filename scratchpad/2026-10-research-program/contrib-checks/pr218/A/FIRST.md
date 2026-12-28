# PR 218, referee A: statement and expectations, written before reading the proofs (§2 to §8)

Written 2026-12-28 11:50 UTC (date -u), after reading NOTES.md §1 and the record W3/C4-QS.md §0 to §3 only.

## The claim in my words

Bases: 10 | b, s = b/10, so L = b/5, e = 0, B = U = b^s. b = PQ, gcd(P, Q) = 1, P ≥ 3, log P = o(log b).
Modulus Mx = P^(2s) (family G with e = 0). For every residue r mod b − 1 the grid is
X_r = {x : P^(2s) | x, x ≡ r (mod b − 1), x/B ∈ [1/2, 199/200)}; its size is N ≈ (199/200 − 1/2)·B/((b − 1)P^(2s)).

There is b₀ such that for every such b ≥ b₀:
- a set Z ⊆ [0, b) with |Z| = (3/4 + o(1))b is computed deterministically in poly(b) operations;
- for EVERY set M of d = ⌊b/100⌋ letters outside Z (chosen after Z, adversarially),
- for EVERY residue r, and EVERY A ⊆ M,
- a randomised poly(b) trial T(Z, M, r, A) outputs FAIL or x ∈ X_r with D(x) repeat-free and
  A ⊆ set(D(x)) ⊆ Z ∪ A, and Pr[T ≠ FAIL] ≥ 2^(−f(b)) with one function f(b) = o(b) for all (M, r, A).
Claimed to give (P1) to (P3) of Proposition E (C4-QS §3) with Z_D = Z, markers M, PRE(u) = T(…, A_u).
Explicit: P = 3, b = 90⌈100d′/90⌉ + 30 (so b ≡ 30 mod 90, Q = b/3 = 10(3k + 1), 3 ∤ Q, b ∈ [100d′ + 30, 100d′ + 120)).

What (P1) needs and this must supply: U/b ≤ x < U (true for x/B ∈ [1/2, 1)), Mx | x with (Mx, My) satisfying the
family conditions (Mx = P^(2s), e = 0: the conditions for primes of P are 3α ≥ 0, 2α ≥ as, α ≥ 2as … to recheck
with My = Q^s), x ∈ I (n_lo ≤ xB, xB + B − 1 < n_hi: the "full-length band" sentence), and r₁ fixed by the data.
Proposition E's success bound is 2^(−ε(d)d) "for every u": here every A ⊆ M, with Z, M, r public and fixed.

## What would refute it

- a base (or a family of bases) where for some admissible M, r, A no x ∈ X_r satisfies (1) at all, or only a
  2^(−Θ(b)) proportion of the trial's paths do;
- a cited input (transfer estimate, band extension, fixed-depth bound) stated for b = p·2^α·5^γ with p a large
  prime and a different modulus / grid, used here at b = 3Q with grid modulus 3^(2s)(b − 1): if a hypothesis is not
  met (e.g. the size of the prime factor, the grid step's coprimality to b, the band), the step is unsupported;
- a hidden union over marker sets: Z is chosen before M; if a regularity property of Z is needed relative to M
  (e.g. counts of extensions avoiding M), it must hold for all C(|Z^c|, d) = e^(Θ(b)) choices of M at once.

## Small exact tests

- the family conditions for (P^(2s), Q^s) at e = 0, exactly;
- x/B ∈ [1/2, 199/200) inside I for 10 | b: compare with n_lo, n_hi of the pinned definitions at small b;
- grid size N and the claimed exponent s − R = 2s·log_b P + O(1);
- the explicit base formula: 10 | b, 3 ∤ Q, d′ ≤ ⌊b/100⌋, b ≤ κd′;
- any numerical inequality between explicit constants (c = .24, γ = .0001, 1 − c + 6γ, the ranges [s/3, 2s/3],
  3/4 + o(1), d = b/100) in exact fractions.

## Where I expect such an argument to be weakest

1. The cited equidistribution inputs (C4.37/C4.38) at P as small as 3: the grid has N ≈ b^(s(1 − 2log_b 3)) points
   and the needed depth; the inputs were proved for a prime p growing with b, so the constants may hide p.
2. "One Z for all vectors": a deterministic derandomisation (moments of order 200) of a statement over O(b^23)
   tests; then markers chosen after Z: whether the marker set enters a test.
3. The cube list: the square slots are designed, the cube digits only counted; the cost of cube collisions and of
   staying in Z ∪ A is where an e^(−Θ(b)) loss would hide (as C4-QS (C) predicts heuristically for random R).
4. Uniformity in the residue r and in A (the |A| = 0 and |A| = d extremes), and the factorial cost of slots.
5. The o(b) total in §8 at the edge log P = o(log b): 2s·log_b P levels beyond resolution, each at constant cost.
