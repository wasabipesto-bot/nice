# Check A of pull request 340 (`contrib/lumen/wide-count/`, claim 339), referee A

Method A: every line of the four Lean modules read against the notes and the recorded statements; each step derived
by hand first (`A/FIRST.md`, written before the proofs were read); numbers recomputed in exact arithmetic by my own
programs (`A/a1_arith.py`, `A/a2_witness.py`, outputs `A/*.out`, run on ivory under `timeout 20`, a few seconds
each). Lean not compiled by me. Contributed scripts read, not run. Conjecture 4 is OPEN; nothing here decides it.

## Verdicts first

- **`original`: PROVED AS STATED** (by reading; given C4.96 `CleanStep.step` and C4.97 `prob_eq`, `next_mass`,
  `cost_eq`, `accumulate`, `ratio_bounds`, `rate`). Content only above B₀ = ⌈16^(4/γ)⌉ > 2^8000.
- **`wide_lower`: PROVED AS STATED, a CONDITIONAL implication.** Its two analytic hypotheses (the start at depth T
  and the one-step increments, on [1/2, 199/200), for all alphabets with 7s digits and all ξ in [0, 1)) are
  assumed, not proved anywhere. They can hold together (exact witness below); the conclusion is non-trivial there.
- The 13 other theorems (`sufficient`, `shrink`, `reserve`, `mass`, `positive`, `normalize_step`, `transfer`,
  `rounding`, `samples`, `propagate`, `count`, `threshold_ok`, `enough`): **proved as stated**, generic.
- No error, no gap, no counterexample, no hypothesis that nothing satisfies. One point against the assignment's
  range paragraph (section "Range"): `wide_lower` carries no gap condition on γ, so `startBase γ ≤ b` does NOT
  force b > 2^8000 there; at reachable sizes it holds only in the degenerate case T = s, where it is the
  counting step alone.

## The statements, as I read the Lean source (namespace `Lumen.WideCount`; 15 theorems, 5 definitions: counted)

- `room b n d` :⇔ b + 4d ≤ 2n + 2 (naturals) ⇔ 2(n − 2d + 1) ≥ b: the last factor (n − 2d + 1)/b of (n)_(2d)/b^(2d)
  is ≥ 1/2. `sufficient`: 7b ≤ 10n, d ≤ b/10 ⇒ room. `shrink`: room at d ⇒ room at i ≤ d.
- `reserve`: room b n d, k ≤ 2d ⇒ b^k ≤ 2^k·n.descFactorial k. `mass`: b ≥ 2, room ⇒ 1/4^d ≤ `normalizer b n d`
  (C4.83's definition, unchanged: n.descFactorial(2d)/b^(2d)). `positive`: 0 < normalizer.
- `normalize_step`: b ≥ 2, room b n i, 0 < i, |x − factor b n (i−1)·y| ≤ M·(4^i·`Redraw.cost b i γ`) ⇒
  |x/p_i − y/p_(i−1)| ≤ M·(C·ratio b γ^i), with `factor b n k = choices n (2k)/b²`, `choices z m = (z−m)(z−m−1)`
  (C4.96), C and ratio = 16/b^(γ/2) of C4.97.
- `increments b n T d γ M f` :⇔ ∀ i, T < i → i ≤ d → |f i − factor b n (i−1)·f (i−1)| ≤ M·(4^i·cost b i γ).
- `transfer`: b ≥ 2, room b n d, γ > 0, **M > 0**, startBase γ ≤ b, ⌈100/γ⌉ ≤ T ≤ d, increments ⇒
  |f d/p_d − f T/p_T| ≤ 2MC/b^25.
- `original`: b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ d ≤ b/10, b^((1−c+6γ)d) ≤ N, any ξ, Z ⊆ range b,
  room b #Z d, startBase γ ≤ b ⇒ with T = ⌈100/γ⌉: |A_d/p_d − A_T/p_T| ≤ 2C/b^25 (A of C4.97, window [1/2, 3/4)).
- `share b Z N ξ i = #(good b i Z N ξ)/#(wide N ξ)` (338's `good`, `wide`; x/0 = 0). `rounding`: N > 0 ⇒
  |#wide − 99N/200| < 1. `samples`: N ≥ 5 ⇒ N/4 ≤ #wide. `propagate`: transfer's hypotheses, δ > 0,
  2MC/b^25 ≤ δ/2, δ ≤ f T/p_T ⇒ (δ/2)(1/4^d) ≤ f d. `count`: N ≥ 5, δ > 0, (δ/2)(1/4^s) ≤ share(s) ⇒
  δN/(8·4^s) ≤ #good(s).
- `threshold M δ = ⌈(4MC/δ)^(1/25)⌉₊`; `threshold_ok`: b ≥ 2, M, δ > 0, threshold ≤ b ⇒ 2MC/b^25 ≤ δ/2.
  `rowsNeeded δ N s = ⌊δN/(8·4^s)⌋₊`; `enough`: 8·4^s ≤ δN ⇒ 0 < rowsNeeded.
- `wide_lower`: b = 10s, 0 < s, 5 ≤ N, γ, M, δ > 0, startBase γ ≤ b, threshold M δ ≤ b, ⌈100/γ⌉ ≤ T ≤ s, and
  ∀ Z ⊆ range b, 7s ≤ #Z → ∀ ξ, 0 ≤ ξ → ξ < 1 → (δ ≤ share b Z N ξ T / normalizer b #Z T ∧
  increments b #Z T s γ M (share b Z N ξ)) ⇒ `lowerCount b s (rowsNeeded δ N s) N`.
  M, δ, N, γ, T are fixed before ∀ Z, ξ: the uniformity is in the hypothesis and is what the conclusion needs.

Scan (rule 5 words, `#eval`/`#print`/`#check`, `set_option`, `private`, `instance`, `attribute`): no hit. One
`let : NeZero b := ⟨by omega⟩` local instance in `original` (as in C4.97). Imports: `UTRecord` (C4.97), `GRRecord`
(338) and the chain; nothing of Mathlib by name.

## 1. Proved as stated? (each step re-derived)

- `sufficient`: b + 4⌊b/10⌋ ≤ 1.4b ≤ 2n. `shrink`: trivial. `reserve`: induction, the new factor n − k with
  k + 1 ≤ 2d: room gives b ≤ 2n + 2 − 4d ≤ 2(n − k) (k ≤ 2d − 1); b = 0 harmless. `mass`: b^(2d) ≤ 4^d (n)_(2d)
  ⇔ p_d ≥ 4^(−d). Correct.
- `normalize_step`: p_i = factor(i−1)·p_(i−1) (`next_mass`, no hypothesis) turns y/p_(i−1) into factor·y/p_i; then
  |x − factor·y|/p_i ≤ M·4^i·cost·4^i = M·C·(16/b^(γ/2))^i (`cost_eq`). The nonnegativity of the bound comes from
  h itself. Correct; uses room only for p_i ≥ 4^(−i) and p_(i−1) > 0.
- `transfer`: g_i = f_i/(p_i M); |g_i − g_(i−1)| ≤ C q^i; `accumulate` (q ≤ 1/2): |g_d − g_T| ≤ 2C q^(T+1);
  `rate` at T + 1 ≥ ⌈100/γ⌉: q^(T+1) ≤ b^(−25); multiply by M > 0. Correct. The first increment is i = T + 1,
  the last i = d: none dropped.
- `original`: `increments` with M = 1 for f i = A b i Z N ξ is exactly `CleanStep.step` (after `prob_eq`, which
  needs only NeZero b and N > 0; N > 0 from b^(…) ≤ N): same factor `factor b (#Z) (i−1)`, same cost, same
  weight, range ⌈100/γ⌉ ≤ i ≤ d ⊇ T < i ≤ d. Then `transfer` with T = ⌈100/γ⌉, M = 1. **No use of 3b ≤ 4#Z**:
  `step` has only `Z ⊆ range b`; the C4.97 lemmas that carry 3b ≤ 4n (`lower`, `normalize`, `ratio_identity`,
  `ordinary`, `normalizer_lower`) are not used; `mass` replaces `normalizer_lower`.
- `rounding`: `wide N ξ` is literally C4.76's `window ξ N (1/2) (99/200)` (N·(1/2 + 99/200) = 199N/200), and
  C4.76's `window_card` (N > 0, w > 0) gives |#window − Nw| < 1. `samples`: #wide > 99N/200 − 1 ≥ N/4 ⇔
  N ≥ 200/49 ≈ 4.08; N ≥ 5 suffices. `count`: #wide ≥ N/4 > 0 (so the division in `share` is by a positive
  number) and #good = share·#wide ≥ (δ/2)4^(−s)·N/4 = δN/(8·4^s). `propagate`: f_d/p_d ≥ δ − δ/2; times
  p_d ≥ 4^(−d). `threshold_ok`: b ≥ x^(1/25) ⇒ b^25 ≥ x = 4MC/δ ⇒ 2MC/b^25 ≤ δ/2 (x > 0, so rpow is the real
  root). `enough`: ⌊y⌋₊ ≥ 1 ⇔ y ≥ 1.
- `wide_lower`: room b #Z s from `sufficient` (70s ≤ 10#Z; s ≤ 10s/10); `propagate` at d = s with f = share;
  `count`; ⌊δN/(8·4^s)⌋ ≤ δN/(8·4^s) ≤ #good. Its conclusion matches 338's `lowerCount` word for word (Z ⊆ range b,
  7s ≤ #Z, 0 ≤ ξ < 1, L ≤ #good b s Z N ξ).

## 2. The record's object?

The digit event is C4.97's `event` (via 338's `good`); p_i is C4.83's normaliser unchanged (kill rule met); the
factor and cost are C4.96's and C4.95's definitions; the window of `original` is C4.97's [1/2, 3/4) (A, `chance`);
the wide window is [1/2, 199/200) with the right end excluded (338's `wide`, C4.41 §5's I). The constant C =
(64+36π²)+(32+40π+36π²)+√(16π²+1024π+837) = 96+40π+72π²+√(…) ≈ 997.1744 (the notes' form; C4.96's C₀; the
value of C4.94's constant).

## 3. Hypotheses; can they hold together? (points (c), (e), (h))

**(c) `increments` against C4.96's `step`.** Same factor (`CleanStep.factor b (#Z) (i−1)`), same cost
(`Redraw.cost`, C·b^(−γi/2)), same weight 4^i, a free M > 0 in front where `step` has 1, the range T < i ≤ d.
`original` instantiates it from `step` with no adaptation, which shows the type is the one C4.96 delivers. A
wide-window version would have to be stated for `share` over `wide` (a new sample, not `prob` over `window ξ N
(1/2)(1/4)`); otherwise the type is exactly this, and `step`'s own side conditions (gap, N ≥ b^((1−c+6γ)d),
d ≤ b/10) are not part of `increments`: they belong to whatever proves it. It is the shape C4.41 §5 (2) names
("one-step absolute error ≪ 4^i b^(−γi/2)", the implied constant = M), with "the enlarged band" and 7s digits.
M must satisfy 4MC/δ ≤ b^25 (threshold); the trivial M (shares in [0, 1], factor ≤ 1, so
M ≈ b^(γi/2)/(4^i C) at i = s) is excluded by that for s = b/10: the hypothesis is not vacuously true.

**(e) `original`.** The increments come from `CleanStep.step`, which is stated for every Z ⊆ range b (C4.96's
entry says so: "any Z"); the alphabet condition enters only in p_d ≥ 4^(−d), now from room. Room is implied by
4#Z ≥ 3b when d ≤ b/10 (b + 4d ≤ 1.4b ≤ 1.5b ≤ 2n), so `original` is C4.97's ordinary assertion extended to the
alphabets with 7b ≤ 10#Z (and at b = 10d to #Z = 7d − 1, checked below). Ordinary only: no `stableA`, no 9π²;
its bound 2C/b^25 is the ordinary term of C4.97's K/b^25, K = 2C + 9π². The b^(−25) rate is kept (kill rule met).

**(h) `wide_lower`.** Sizes: b = 10s with startBase γ ≤ b, T ≤ s: in the record's regime (γ < 1/500) b > 2^8000,
s = b/10 ≥ 16^(4/γ)/10, far beyond T = ⌈100/γ⌉; no size conflict. The start asks δ ≤ share(T)/p_T uniformly in
Z (7s digits) and ξ on the grid of the given N: C4.41 §5 (1) promises a uniform positive start in continuous
measure (claim 343, open; not refereed) and a discretisation at cost O(b^T/N) in the fraction, i.e. O(4^T b^T/N)
after division by p_T ≥ 4^(−T). At N = `density b p s` ≥ b^((3/4+ε)s) (C4.41 §5 (3); 342) and fixed T ≪ s
that is O(4^T·b^(T−3s/4)), negligible: a continuous start δ₀ would leave δ = δ₀/2. The conclusion is non-trivial
(L ≥ 1) exactly when δN ≥ 8·4^s (`enough`); at N ≈ b^(3s/4) this holds with enormous room.
**An exact admissible point** (`A/a2_witness.out`): b = 10, s = 1, T = 1, γ = 100 (startBase 100 = ⌈16^0.04⌉ = 2,
⌈100/γ⌉ = 1), M = 1, N = 10^4, δ = 950/2079 ≈ 0.457 (threshold = ⌈1.44⌉ = 2 ≤ 10). Increments is vacuous
(T = s). For all 176 alphabets with ≥ 7 of the 10 digits and EVERY real ξ, share(1)/p_1 ≥ 950/2079 (lower bound
from the 16 pieces of [1/2, 199/200) cut by √(k/10) and (k/10)^(1/3), each piece of length ℓ holding ≥ ⌊ℓN⌋
points; #wide = 4950 for every ξ; root bounds to 10^(−30)); minimum at Z = {0,1,4,5,7,8,9}. Conclusion:
L = 142 ≥ 1; the exact count at ξ = 0 has minimum 952. So the hypotheses are jointly satisfiable and the
conclusion non-trivial; but this is the count step only (T = s), far from the record's regime. With T < s and a
large γ, increments asks |share(i) − factor·share(i−1)| ≤ M4^iC b^(−γi/2) with M ≤ δb^25/(4C), i.e. an almost
exact recursion between grid fractions: I see no way it holds at a reachable size (not proved; a remark).

## 4. Constants re-derived; mutants (A did seven)

2MC/b^25: (2 from `accumulate`) × M × C × q^(T+1) ≤ b^(−25): recomputed. δ/2 reserved: `propagate`. 1/4 from
`samples`, 1/4^s from `mass`, 1/2 from δ/2: 8·4^s. `A/a1_arith.out`:
- room at b = 10d: holds at n = 7d − 1, fails at 7d − 2 (1 ≤ d < 200): the notes' "one fewer digit" is right.
- min of p_d·4^d over room cases (b ≤ 100, d ≥ 1) is 1.02 (b = 100, n = 51, d = 1); 4p_1 → 200/199 at b = 398:
  the bound 4^(−d) is approached (tight in the limit), not improvable to a fixed larger base.
- Mutants: room with 2n + 1: `sufficient` survives (no counterexample, b ≤ 200) but the "one fewer digit" remark
  fails: ROOM, not a pass. d = b/10 + 1: `sufficient` fails (first (b, n) = (10, 7)): killed. 2b ≤ 3n for
  7b ≤ 10n: fails, first (b, n, d) = (51, 34, 5): killed. N ≥ 4 in `samples`: FALSE at N = 201/50, ξ = 0
  (#wide = ⌈3.9999⌉ − ⌈2.01⌉ = 1 < 1.005): killed (true exactly at N = 4 by integrality; the sharp threshold of
  the proof is 200/49). `rowsNeeded` without the 8: at the witness point ⌊δN/4⌋ = 1142 exceeds the exact count at
  ξ = 0 for 4 alphabets: killed. 2^i in place of 4^i in `increments`: a stronger hypothesis, the theorems stay
  true: ROOM. Exponent 1/24 in `threshold`: b^24 ≥ x ⇒ b^25 ≥ x for b ≥ 1: stays true: ROOM.

## 5. The rules of claim 339, one by one

- Unconditional ordinary transfer at C4.97's parameters on its band with 10|Z| ≥ 7b: met (`original`, with room,
  weaker). Band-independent version from a fixed-depth start and one-step absolute errors to 338's `lowerCount`:
  met (`wide_lower`; it is band-independent in `transfer`, tied to [1/2, 199/200) through `share`). Changed fixed
  constant allowed: M. No claim of the wide-band step or the start: met (both hypotheses, the notes say so).
- Kill rules: 75 %: not used. Regular masks: none (any Z ⊆ range b). Falling factorial changed: no. Last step at
  d = b/10 dropped: no (d = s = b/10 in `wide_lower`; d ≤ b/10 in `original`; the last increment i = d is summed).
  b^(−25) lost on the original band: no. Asymptotic point count: no; the two roundings are `rounding` (two
  ceilings, C4.76) and the floor in `rowsNeeded`. First and last increments: T + 1 and d, both in. Depleted
  alphabet: b = 10, n = 5, d = 1 fails room and p_1 = 1/5 < 1/4 (recomputed).

## 6. The contributed controls (read, not run)

15,858 room cases (2 ≤ b ≤ 100, 0 ≤ n ≤ b, 0 ≤ d ≤ b/10): reproduced, 15,858, with reserve, mass and the factor
recursion checked on each. 3,080 synthetic increments: the count recomputed (Σ_{s≤20} Σ_{T≤s} 2(s − T) = 3,080),
the synthetic algebra not rerun (it is `accumulate`, a Lean lemma). 1,200 shifted grids, 5 exact left and 4 exact
right endpoints: reproduced with my own enumeration (same N and ξ list), identical numbers.

## 7. Differences from the recorded text

- `original`: WIDER than C4.97's ordinary part (room in place of 4#Z ≥ 3b), same window, bound 2C/b^25 (the
  ordinary term of K/b^25). Stable form: not offered.
- `wide_lower`: the window [1/2, 199/200) of C4.41 §5 with its 7s alphabets; the one-step constant M free (wider
  than C4.96's 1, as claim 339 allows); L = ⌊δN/(8·4^s)⌋ in place of C4.41 §5 (8)'s ⌊c_δ N 4^(−s)⌋ (explicit
  constant: c_δ = δ/8, where δ is the uniform normalised start). C4.41 writes the count as
  c_δ N (7s)_(2s)/b^(2s); here p_s ≥ 4^(−s) is used for every alphabet with 7s digits (narrower in constant,
  same shape as (8)).
- Slips: the PR body says "C as in C4.94"; the Lean constant is `Lumen.UniformTransfer.C` of C4.97 (same value).
  The assignment's account of `transfer` omits b ≥ 2, γ > 0 and M > 0 (strict); its range paragraph's
  "B₀ > 2^8000" holds for `original` (gap condition present) but not for `wide_lower` (see Range).

## Range

`original`: 100γ < min(c, 1 − 4c) forces γ < 1/500, so startBase γ > 2^8000, and ⌈100/γ⌉ ≤ d ≤ b/10 forces
b ≥ 500,010; content only for b > 2^8000, where 2C/b^25 < 1995·2^(−200000). Below: nothing (the hypotheses fail).
`wide_lower`: no gap condition; startBase γ ≤ b holds at b = 10 for γ ≥ 100 (startBase = 2). In the record's
regime (γ < 1/500, needed for increments to be what a C4.96-type step delivers) it says nothing below 2^8000.
Below, it is true and, at T = s, the trivial count step (witness above); the coordinator's "nothing" is right
in substance, not literally. One record point: c = 1/5, γ = 1/501 (100γ = 0.1996 < 0.2), T = 50,100,
startBase = ⌈16^2004⌉ = 2^8016, b = 10s ≥ 2^8016, M = 1, δ = 1/2: threshold = ⌈(8C)^(1/25)⌉ = 2; L ≥ 1 once
N ≥ 16·4^s. Generic lemmas: `sufficient`, `shrink`, `reserve`, `rounding`, `enough` for all sizes; `mass`,
`positive`, `normalize_step` from b ≥ 2 with room; `samples`, `count` from N ≥ 5; `transfer`, `propagate`,
`threshold_ok` from b ≥ max(2, startBase γ) (and for threshold_ok b ≥ 2 only).

## What it uses, and what stands if an input is withdrawn

Recorded: C4.96 `CleanStep.step`, `factor`, `choices`; C4.97 `next_mass`, `cost_eq`, `accumulate`, `ratio_bounds`,
`rate`, `prob_eq`, `A`, `C`, `ratio`, `startBase`; C4.83 `normalizer` (definition only; not `normalizer_lower`);
C4.95 `Redraw.cost` (definition); C4.76 `window_card`, `window`, `sample`. Earlier link: 338's `wide`, `good`,
`lowerCount` (definitions only; no theorem of 338 is used). Without C4.96: `original` falls, all else stands.
Without C4.97's lemmas: `normalize_step`, `transfer`, `original`, `propagate`, `threshold_ok` (it uses
`C_pos`), `wide_lower` fall; `room` to `positive`, `rounding`, `samples`, `count`, `enough` stand. Without C4.76's `window_card`: `rounding`, `samples`, `count`, `wide_lower` fall. Without 338:
`share` and everything from `rounding` on lose their objects; WCReserve and WCSum stand.

## 8. What the record may state / must not state

May: "In Lean (given C4.96, C4.97, C4.83, C4.76 and the definitions of 338): C4.97's ordinary transfer on
[1/2, 3/4) for every Z ⊆ range b with b + 4d ≤ 2#Z + 2 (in particular 10#Z ≥ 7b, d ≤ b/10 included), bound
2C/b^25, above B₀ > 2^8000; and, as a CONDITIONAL implication, from a uniform normalised start δ ≤ share(T)/p_T and
the one-step increments with a constant M on [1/2, 199/200), both for all 7s-digit alphabets and all ξ ∈ [0, 1),
with b = 10s ≥ max(startBase γ, ⌈(4MC/δ)^(1/25)⌉), N ≥ 5, to 338's lowerCount with L = ⌊δN/(8·4^s)⌋."
Must not: that the start, the wide-window step, the count of heads of C4.41 §5, (b), (Q) are proved; that N is
tied to `density` here (that is 342); anything about conjecture 4.

## 9. Anything that should stop the recording

Nothing mathematical.

## Compile report

At 18:10 UTC (`date -u` 18:10:45) `REPORT.md` of `compile-2027-01-01c` did not exist; its logs did. `WCReserve`,
`WCSum`, `WCCount`, `WCRecord`: exit 0, warnings as errors; `Check340.log`: exit 0, every one of the 15 theorems on
a subset of {propext, Classical.choice, Quot.sound}. The printed definitions and statements of all 20 declarations
and of the cited `C`, `K`, `startBase`, `ratio`, `A`, `factor`, `normalizer`, `Redraw.cost`, `bound`,
`next_mass`, `accumulate`, `rate`, `CleanStep.step`, `normalizer_lower` agree with my reading above, hypothesis
for hypothesis (`threshold` prints the exponent as `1 / 25` in ℝ, the real 25th root). No difference found.
