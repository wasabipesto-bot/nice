# c12x version 4: frozen source for the cluster (2026-12-20)

**Frozen source: `c12x.c`, sha256 `c8bb3af4e0a403f7b5dbbc15ae545b6a499a452e64b4f10a9c4012be14f22326`.**
Version 3 kept as `c12x_v3.c` (`6db5ead2…8bc13de`, reviewed in `REVIEW-V3.md`); v2, v1, v0 as before.
Build and use as for v3 (below). Logs in `v4/`.

## Changes from v3

One addition (REVIEW-V3 H1): in `exact_lin`, immediately after the two products and before any use of the digits
(the verdict indexes a table of size b), every digit of the n² and n³ strings (all 2L and 3L positions) must be
< b. The digits are `uint64_t`, so ≥ 0 holds by type. A violation calls the new `wdigit`: a message naming the base,
the word, the power and the position, then exit 6. Header note for v4. Nothing else changed.

## What is certified at run time for each word, and what is not

For every word that reaches the word check, at every L, the run certifies that the two digit strings are **the base-b
representations of n² and n³**, except with probability about 2⁻¹²². Four checks give this:
- (i) every digit < b;
- (ii) the trimmed lengths are at most 2L and 3L and the top digits are non-zero;
- (iii) and (iv) the strings agree, modulo 2⁶¹ − 1 and modulo 2⁶¹ − 31, with n², n³ computed from (a, u, c, v, b)
  by the closed form.

(i) and (ii) make each string a canonical representation of some integer. (iii) and (iv) make that integer
congruent to the true value modulo both primes. A wrong canonical string would have to differ from the truth by a
multiple of their product, which is about 2¹²².

The aborts inside the product (negative difference, non-zero remainder, carry out) are further checks on the way.

**Not certified at run time:**
- **The verdict logic:** the total-length test and the all-digits-distinct test that turn the certified strings into
  "nice" or "not". It is tested by the selftest (base 10 with 69 nice, the length controls, the reference bases) and
  by the mutants n07, n08, but no run-time check recomputes it.
- **Which words reach the word check** at all: the sieve, the cuts and the word loop. These rest on the proofs and
  the comparisons of REVIEW.md, not on run-time checks (as before).

## Validation of the change

V4TABLE

