# PR 58 (three-dyadic), referee B: before the proof

Written after reading the claim, the assignment, XII2 §0 (definitions) and, before I stopped, the first screen of
PROOF.md (§1 and the start of §2); nothing after that.

## Statement (my words)

For every i ≥ 23, with b = 3·2^i + 1, m = b − 1, L = ⌈b/5⌉: there are no digits a ≠ c, a ≠ 0, 0 ≤ c ≤ m, and no
u, v ≥ 1 with u + v = L such that n = [a]^u[c]^v is nice. Via XII2 §0 [C12] it suffices: no a ≠ c, u + v = L with
u ≤ K(a), v ≤ J(c).

## Two-threshold logic (derived by me before reading the contribution's)

E = ⌈.084m⌉, E′ = ⌈.116m⌉. Always E + E′ ≤ ⌈.2m⌉ + 1 ≤ L + 1 (sum of two ceilings ≤ ceiling of the sum + 1;
L = ⌈(m+1)/5⌉ ≥ ⌈m/5⌉). Exact slack L + 1 − E − E′ is 0 or 1 for every i checked (1 … 23, 57, 58, 63, 100).
- (P1) If every digit x has J(x) < E′ and K(x) < E′, then for a nice two-run word u = L − v ≥ L − E′ + 1 ≥ E and
  v ≥ E, so K(a) ≥ E and J(c) ≥ E.
- (P2) So it suffices: (i) the set 𝒦 = {a : K(a) ≥ E} and 𝒥 = {c : J(c) ≥ E} are known (completeness of a
  necessary list); (ii) every member of 𝒦 ∪ 𝒥 has its long end(s) < E′; (iii) no a ∈ 𝒦, c ∈ 𝒥 with a ≠ c (and,
  optionally, K(a) + J(c) ≥ L).
- (P1) needs (ii) for EVERY digit, so completeness at threshold E is load-bearing twice: a digit outside the list
  with an end ≥ E′ would break (P1) itself, not only (P2).
- a = c is not a two-run word (definition, a ≠ c); the repdigit [a]^L is excluded in every base by Dan's
  computer-assisted proof (cited in C12/SKETCH.md), not by this argument.

## What would refute it

A digit with an end ≥ E outside the list; a retained digit with an end ≥ E′; an unequal retained pair (a ∈ 𝒦,
c ∈ 𝒥) with K(a) + J(c) ≥ L; for i ≥ 58 a digit that is not an odd multiple of three with a long end, or two
distinct odd multiples of three both with long ends.

## Small exact tests

Exact J, K of every digit of b = 3·2^i + 1 from the definitions (b-adic recurrence and long division), i ≤ ~19;
compare with the list. At i ≥ 23 (in claim range): exact ends of every listed digit at a few exponents; sampled
digits near the list's congruences but outside it.

## Expected weak points

Completeness (the list is derived by Fourier/subgroup arguments with explicit constants that must hold at
m₀ = 3·2^23 exactly); the "spacing three" remark in the abstract (so certain centres need E′ windows); the
period-one argument for i ≥ 58; which digits are retained and whether their ends really stay below E′ (a digit
like m/3 ± small, 2m/3 ± small, m − 2, m − 3 with an end ≈ m/12 or m/9 type value: m/12 + 4 < E′ but > E).
