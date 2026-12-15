# PR 20, referee A: first notes

**Breach (own):** the contribution's PROOF.md was opened in one read, so this file was written after a first
pass over the whole proof, not before it. Stated here; the content below is the statement-level analysis anyway.

## Statement, all quantifiers

For every integer b >= 2 there is K_b such that for every k >= K_b with `KFeasible b k` (pinned:
exists n with len(n^2)+len(n^3) = kb and n^2+n^3 == k*(b(b-1)/2) mod (b-1)) there is n with `KNice b k n`
(every digit d < b occurs exactly k times in digits(n^2) ++ digits(n^3)). This is conj5's inner clause with b0 = 2,
i.e. it implies `Niceness.conj5` (any b0 works) and extends it to every base.

The paper additionally claims (11): for large k, KFeasible b k  <=>  kb != 1 mod 5 and (b != 3 mod 4 or k even).
The proof of sufficiency uses (11)'s right side as the hypothesis, so the theorem as stated needs
KFeasible => RHS(11) for large k (necessity direction).

## What would refute it

* a b and infinitely many feasible k with no k-nice number (not testable by computation: no witness is built);
* the criterion (11) not matching KFeasible for large k (testable exactly: compute both sets);
* the construction requiring a digit/length/residue that is impossible at b = 2 or 3.

## Small exact tests

* KFeasible vs (11): b = 2..30, k up to a few hundred, exact integer roots.
* square pair words (1): for small b, small L, compute 2c/d expansions exactly.
* cube grid (2): orbits mod d^2 for small b, L.
* §2 chamber: separations of <=3-sums, t_q < 2 t_1, 3 t_q < 1 - e/2, positivity of v_l, sum w_l v_l = u.
* §5 collision counts (9) for small b with compressed h.
* lattice decomposition into d_c.
* §6 length intervals and the residue choice r.

## Expected weak points

* the bulk upper-mass identity (5) reused from V2 with a different d (V2 had a specific d); sign of the
  preceding cluster's coefficient in gaps where coefficients may vanish;
* the order of choices: Delta (3) must be fixed before V, high part; B_* must be fixed before the switch count;
* binary: p = 1, q = 1 offsets, digit words of 3 places, the collision coefficient at b = 2.
