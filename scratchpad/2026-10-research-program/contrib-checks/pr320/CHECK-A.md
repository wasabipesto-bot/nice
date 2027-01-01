# Check A of pull request 320 (`contrib/lumen/clean-redraw/`, claim 319), referee A

Written 2027-01-01 (report begun 06:20 UTC by `date -u`). Method A: the Lean sources and NOTES.md read line by line,
every step re-derived by hand, each statement set beside TRANSFER.md §4 (C4.37); own exact programs in `pr320/A/`.
Lean not compiled by me; the batch compile (`compile-2027-01-01/REPORT.md`, `logs/Check320.log`, `Check318.log`) was
read after my own reading and agrees with it in every statement (see §10). `FIRST.md` was written before NOTES.md was
read (the four Lean files, whose tactic proofs are short, had been read). Conjecture 4 is OPEN; nothing here decides it.

## Verdict

**All seven theorems PROVED AS STATED; `redraw` and `Redraw.paired` given the statement of 318
(`Lumen.Replacement.paired`), taken as given and not refereed.** No error, no gap, no counterexample, no
unsatisfiable hypothesis, no difference from the recorded §4 sentence beyond the explicit constant and the
wider generality listed in §7. The statement has NO content at any size below b = 2^2000 ≈ 1.15·10^602 (§6).

| Theorem | Verdict | Rests on |
|---|---|---|
| `decode_test` | proved as stated, every size | definitions only (C4.85 `Flat`, C4.88 `UnitTest`, `address`) |
| `corner` (0 < b, 0 < m) | proved as stated, every size | C4.88 `child`, C4.81 `point`, C4.87 `combine` |
| `atom` (0 < b, 0 < m) | proved as stated, every size | `corner`; C4.88 `differenceTest`/`residual`/`average`; C4.85 `in_torus` |
| `separate` | proved as stated, every D, F, n, l | C4.46 `Bins.allowed`, `Bins.signs`, `Sep.mul` |
| `transfer` | proved as stated, every D, F, n, l, T | `separate`; C4.46 `Sep.transfer` at E = 1 |
| `redraw` | proved as stated, given 318 | `transfer`, `atom`, `decode_test`, C4.88 `split_gap`, 318 `paired` |
| `Redraw.paired` | proved as stated, given 318 | `redraw`; c ≤ 1 from 100γ < 1 − 4c |

## 1. The statements as I read them (namespace `Lumen.Redraw`; 7 theorems, 5 definitions, counted)

- `delta b m R N ξ p q K` = `empirical N ξ` of K(x, q(address(b^m) z)) − (Σ_{a ∈ nodes b} K(x, q(combine b u a)))/b²,
  x = p(`Shift.digits R t`) = p(⌊Rt²⌋, ⌊Rt³⌋), z = `torus (curve R t)`, u = address(b^(m−1)) z (natural m − 1).
  `empirical` (C4.90) = Σ over Lean's window Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉ of f(t_j), t_j = (j + ξ)/N, divided by its card.
- `functional` = `delta` as an ℝ-linear map (X → Y → ℝ) →ₗ[ℝ] ℂ. `decode b m q f z` = f(q(address(b^m) z)).
- `clean F x y` = 1 iff `ok F x` ∧ `ok F y` ∧ `apart x y` (ok = injective and no letter in F; apart = no common
  letter); `cost b i γ` = C₀·b^(−γi/2), C₀ = (64 + 36π²) + (32 + 40π + 36π²) + √(16π² + 1024π + 837).
- `redraw`: b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ i ≤ d ≤ b/10 (natural division), b^((1−c+6γ)d) ≤ N,
  any ξ, any finite D with decidable equality, any F ⊆ D, any n, l, any p: ℤ² → D^n, q: ℕ² → D^l:
  ‖delta b m R N ξ p q (clean F)‖ ≤ 2^(n+l)·cost b i γ, with m = ⌊ci⌋₊, R = b^(i−m) (real power).
- `Redraw.paired`: the same with n = 2(i − m), l = 2m and bound 4^i·cost b i γ.

## 2. Step by step (question 1; every step re-derived)

- **`decode_test`.** UnitTest: ‖(f(…) : ℂ)‖ = |f(…)| ≤ 1 (needed only on [0,1)²; holds everywhere). Flat(b^m): equal
  floors ⌊b^m z_i⌋ = ⌊b^m w_i⌋ give equal `address` (same `toNat`), hence equal values. Sound for every b, m.
- **`corner`.** child(b^(m−1)) b φ u a = φ(point(b^(m−1)·b)(combine b u a)); b^(m−1)·b = b^m needs m ≥ 1 (natural
  subtraction); address(b^m)(c₁/b^m, c₂/b^m) = (⌊c₁⌋.toNat, ⌊c₂⌋.toNat) = (c₁, c₂) since (b:ℝ)^m ≠ 0 (b > 0). The
  corner lies in its own half-open child exactly (no floor at a boundary is misread: the point IS the grid point).
- **`atom`.** The torus point is in [0,1)² (`in_torus`), so `residual` takes its first branch; `average` is the
  b^(−2)-mean of the child values, which `corner` turns into f(q(combine b u a)); g(p(k)) is a common factor of the
  observed and the refreshed term: g·φ(z) − Σ g·φ(child)/b² = g·(φ(z) − Σφ(child)/b²); the observed value
  g(x)f(q(address(b^m) z)) is g(x)·decode(z) by definition. Same window, same division by the card on both sides.
  Exact equality; checked in exact rationals on 336 samples × 2^b leaves (`sample_delta.out`: atom_bad 0).
- **`separate`.** (allowed F).mul signs is Sep of [ok x][ok y]·[apart]/2^(n+l) (C4.46 as Lean prints it, below),
  which equals clean/2^(n+l) pointwise (8 cases of the three propositions). Valid for every D (empty included),
  every F, every n, l (0 included: then ok and apart are true, clean = 1 = 1/2^0·1).
- **`transfer`.** clean = 2^(n+l)•K with K = clean/2^(n+l); Sep.transfer with E = 1 gives ‖T K‖ ≤ ε; map_smul over
  ℝ and |2^(n+l)| = 2^(n+l) give ‖T clean‖ ≤ 2^(n+l)ε. The hypothesis asks ε for ALL real g, f with |g|, |f| ≤ 1.
- **`redraw`.** T = `functional`; on g⊗f its value is `delta` on g⊗f (definitional); `atom` with b > 0 (from b ≥ 2)
  and m > 0 (`split_gap` of C4.88, first conjunct, same hypotheses); `decode_test` gives UnitTest and
  Flat(b^⌊ci⌋₊); 318's `paired` with U = (g∘p : ℤ² → ℂ), whose `Shift.bounded` needs ‖U(digits R t_j)‖ ≤ 1 for j in
  the window: given for every j by |g| ≤ 1. The `have m`, `have R` of 318's statement are the same terms. Sound.
- **`Redraw.paired`.** 100γ < 1 − 4c and γ > 0 give c < 1/4 ≤ 1, so ⌊ci⌋₊ ≤ i; then 2(i − m) + 2m = 2i in ℕ and
  2^(2i) = 4^i. Sound.

## 3. Against §4 of the record, sentence by sentence (point (a)), and the record's cost at this step

| §4 sentence | Lean | Cost / difference |
|---|---|---|
| "Assign independent fair signs to the b letters." | not literally: the tree of C4.46's `signs` is one fair bit per letter d with leaves pass(count)/miss(count), pass k = 2^(1−k) (k > 0) | equivalent identity on the support (exhaustive check, §4 below); one common tree for both words |
| "first r pairs … repetition-free in Z, all signs positive" = G | g = leaf factor on x = p(⌊Rt²⌋, ⌊Rt³⌋), a function of the first r digits of t², t³ | wider: any p, any alphabet D, any F |
| "remaining m pairs … all signs negative" = φ | f∘q∘address(b^m), constant on half-open squares of side b^(−m) | wider: any q |
| "Multiplying the sign average by 4^i gives the exact clean indicator" | `separate`: clean/2^(n+l) is a fair tree of unit products | same factor 2^(n+l) = 4^i; record's normalisation 2^(−#distinct) equals 2^(−(n+l)) on repetition-free words; Lean's holds for all words |
| "a shared letter cannot receive both signs" | `conflict`/`signs`: a shared letter zeros the product | verified, incl. repeats |
| "holds as well after refreshing the final pair independently uniformly by Π" | `delta`'s refreshed term: b^(−2)Σ over the b² children of the SAME parent u, same x, same K; `transfer` on one linear map | Π = equal-weight mean of child corners; its identity with the area average is 318's point (i), on paper, not here |
| "Hence (5) gives |A_i − (p_i/p_(i−1))A_(i−1)| ≪ 4^i b^(−γi/2)" | bound 4^i·C₀·b^(−γi/2) for observed minus refreshed clean mean | explicit constant C₀ ≈ 997.174; the extension count and the identification with A_i, A_(i−1) are NOT here (322) |

The record's cost at this step is exactly the factor 4^i (two letters per pair, 2i letters), with the implied
constant of (5); Lean pays exactly 2^(n+l) = 4^i times 318's constant. No loss in the alphabet or the shift.

## 4. The recorded separation statements (point (b)) and my exhaustive check

As Lean prints them (Check320.log, matching `bin-signs/Letters.lean`, `Split.lean` in the working copy):
`Bins.allowed (U)`: Sep fun x y => [ok U x]·[ok U y] (no instance arguments); `Bins.signs` ([DecidableEq D],
[Fintype D]): Sep fun x y => [apart x y]/2^(n+m), for ALL words (repeats included: pass(k) = 2/2^k keeps the leaf
bounded by one and produces 2^(−count)); `Sep` inductive: atom g f (|g|, |f| ≤ 1) and half P Q = (P + Q)/2;
`Sep.mul`; `Sep.transfer` at exponent E. 320 uses allowed, signs, Sep.mul (through `Sep.mul` in `separate`) and
Sep.transfer at E = 1. They give exactly what `separate` needs for every alphabet, forbidden set and pair of lengths.

`A/sep_exhaustive.py` (own code; `sep_exhaustive.out`, `sep_exhaustive_k5.out`), exact Fractions, every alphabet
size k = 0..4, every F ⊆ D, every pair of words of lengths 0..3 (129,333 cases = the notes' 129,332 plus the empty
alphabet), and k = 5 with lengths 0..2 (39,375 cases):
- Lean tree (allowed × product over letters of half(pass⊗miss, miss⊗pass)) = clean/2^(n+l): 0 failures;
  every leaf factor bounded by one: 0 failures; `signs` alone = [apart]/2^(n+l) for all words: 0 failures.
- Record's sign average (x all +, y all −, with the ok factors) = clean/2^(n+l): 0 failures.
- **Negative control** (point (g)), independent colourings / independent leaves for the two words: 2,653 failures
  at k ≤ 4 (both routes; the notes' number), 2,637 at k = 5, lengths ≤ 2. The notes' example (two one-letter
  words with the same allowed letter: value 2^2·(1/2)(1/2) = 1 instead of 0) is among them.

## 5. Linearity of `functional` (point (c))

`delta` is, for fixed b, m, R, N, ξ, p, q, a finite sum over the window of [K(x_j, y_j) − b^(−2)Σ_a K(x_j, y_ja)],
cast to ℂ and divided by the card: a composition of evaluations, real-to-complex casts and finite sums, hence
ℝ-linear into ℂ with the standard real scalar action (`Complex.real_smul`: a•z = (a:ℂ)z). `map_add'`: ofReal_add,
sum_add_distrib, add_div, add_sub_add_comm: (A + B) − (C + D) = (A − C) + (B − D), then the outer sum splits.
`map_smul'`: ofReal_mul, real_smul, the common factor (a:ℂ) out of the child sum (mul_sum, mul_div_assoc) and of the
difference (mul_sub), then out of the window sum. Both correct against the printed definition. Observed and
refreshed terms are inside ONE map, so each leaf g⊗f of the tree is evaluated in both; my sample check confirms
delta(clean) = 2^(n+l)·(leaf mean of delta(g_c⊗f_c)) exactly (336 samples, transfer_bad 0). Nothing is assumed
about independence of prefix and tail; the window is 318's, unmodified.

## 6. Size (point (f), "The range")

`A/size.py` (60-digit decimal, `size.out`): C₀ = 997.174410595… (932.275… + 64.899…).
- Range: 100γ < min(c, 1 − 4c) ≤ 1/5 forces γ < 1/500, so ⌈100/γ⌉ ≥ 50,001 ≤ i ≤ d ≤ b/10: b ≥ 500,010, i ≥ 50,001.
  At the smallest admissible point (b = 500,010, i = 50,001, γ = 100/50,001) the bound 4^i·C₀·b^(−γi/2) is
  10^29,821.65.
- For b ≤ 2^2000 every admissible γ has b^(γ/2) < b^(1/1000) ≤ 4, so the bound exceeds C₀ > 2 at EVERY admissible
  point. For b > 2^2000 it is below 2 at admissible points with γ close to 1/500 and i large enough. The threshold
  is b > 2^2000 = 10^602.0600 (approached, not attained; the coordinator's "about 10^602" is right). At the
  smallest i = 50,001 (γ = 100/50,001) it needs log₁₀ b > 602.126 (below 2) and > 602.132 (below 1). With smaller
  γ it is 16^(1/γ): e.g. γ = 10^(−4) needs log₁₀ b > 12,041.25.
- What it is worth below that size: nothing. For clean, |delta| ≤ 1 trivially (both terms lie in [0, 1]); for any
  kernel bounded by one, ≤ 2. At every admissible b ≤ 2^2000 the statement is implied by the trivial bound.
- The next use (division by p_i ≥ 4^(−i), errors 16^i·b^(−γi/2)) needs b > 2^4000 ≈ 10^1204. Not claimed here.
- Generic lemmas: `decode_test`, `separate`, `transfer` at every size; `corner`, `atom` for b ≥ 1, m ≥ 1.

## 7. Differences from the recorded text (question 7)

- **explicit constant**: 4^i·C₀ in place of ≪ 4^i (C₀ is 318's constant, exactly).
- **wider**: any finite alphabet D, any forbidden set F, any decoders p (on the prefix floors) and q (on the
  b^(−m) address), any lengths n, l (`redraw`).
- **different route, same identity**: C4.46's per-letter pass/miss tree instead of the record's sign average;
  normalisation 2^(n+l) for all words instead of 2^(−#distinct) on repetition-free words; equal on the support.
- **narrower / on paper elsewhere**: the refreshed term is the equal-weight mean over the b² child corners, not
  the area average Π (318's point (i)); the passage from observed/refreshed clean means to A_i and
  (p_i/p_(i−1))A_(i−1) (word slicing, extension count) is not here. No error.

## 8. Mutants (question 4)

| Mutant | Result |
|---|---|
| independent colourings (the two words get separate trees) | FAILS: 2,653 word cases (k ≤ 4), 2,637 (k = 5); 38 of 336 samples give delta ≠ 2^(n+l)·(product-of-averages value) |
| forbidden set differing between the terms (F in the observed, D∖F in the refreshed) | FAILS: not delta of one kernel; differs in 92 of 336 samples; with n = 0, l = 1, F_obs = ∅, F_ref = D the value is exactly 1 on every sample, above 2·C₀·b^(−γi/2) ≤ 1995·500,010^(−50) at every admissible point |
| cost 2^(n+l−1) | `separate` fails at n + l = 0 (clean/2^(−1) = 2 is not Sep: Sep implies |P| ≤ 1; 31 cases); `transfer` fails at n + l = 0 (T = evaluation: products bounded by 1, T(clean) = 1 > 1/2). In `redraw` at n = l = 0, delta(1) = 0, so it cannot fail there; at n = l = 1, F = ∅, clean = J − I = 2·half(1⊗1, −E_s s⊗s) has tree norm 2 = 2^(n+l−1): it cannot fail either. At n + l = 2i I do not decide it: **room, not a pass** (the true constant is a projective-norm question) |
| m = 0 | FAILS: `corner` and `atom` false at m = 0 (b^(0−1)·b = b ≠ 1): 60 of 336 samples with both sides unequal; `redraw` excludes it through `split_gap` (m ≥ 1) |

## 9. Which statements are used, and what falls with each

- 318: `Lumen.Replacement.paired` with all eight record hypotheses, ξ, `UnitTest φ`, `Flat (b^⌊ci⌋₊) φ`,
  `Shift.bounded (level b i c) N ξ U`, at φ = decode, U = g∘p. If withdrawn: `redraw` and `Redraw.paired` fall;
  `decode_test`, `corner`, `atom`, `separate`, `transfer` stand.
- C4.46 (recorded): `Bins.ok`, `apart`, `allowed`, `signs`, `Sep`, `Sep.mul`, `Sep.transfer` (E = 1). If withdrawn:
  `separate`, `transfer`, `redraw`, `Redraw.paired` fall; `decode_test`, `corner`, `atom` stand.
- C4.88: `split_gap` (first conjunct, m > 0; hypotheses hγ, hgap, hi) used by `redraw`; definitions
  `differenceTest`, `residual`, `average`, `child`, `address`, `UnitTest`. If `split_gap` were withdrawn, `redraw`
  and `Redraw.paired` fall. C4.87: `combine`, `Idx` (definitions). C4.90: `empirical` (definition). C4.85: `Flat`,
  `InSquare`, `in_torus`. 316: `Shift.digits`, `Shift.bounded` (definitions only). `Lumen.PolyTest` (polynomial-tests): `torus`, `curve`,
  `nodes`, `point`; `Lumen.Saving` (finite-saving): `splitIndex`, `level`.
- One line on 318 (not refereed): I see no doubt in its statement as printed; its bound carries point (i) on paper.

## 10. The compile report against my reading

`compile-2027-01-01/REPORT.md`: 7 theorems, 5 definitions (my count agrees), exit 0, no warnings, axioms propext,
Classical.choice, Quot.sound only. `Check320.log` prints `delta`, `clean`, `cost`, `redraw`, `Redraw.paired`,
`decode_test`, `corner`, `atom`, `separate`, `transfer`, `Bins.ok`, `apart`, `Sep`, `allowed`, `signs`,
`Sep.transfer`, `Sep.mul`, `address`, `nodes`, `combine`, `Idx`, `child`, `average`, `residual` exactly as I read
them (namespaces as reported: `address`, `child`, `average`, `residual` in `Lumen.DigitCenter`; `combine`, `Idx` in
`Lumen.Parent`; `nodes` in `Lumen.PolyTest`). `Check318.log` prints 318's `paired` exactly as its source. My scan of
the four files (rule 5 list): no hits.

## 11. Rules of the claim (issue 319), one by one (question 5)

- Reuse Bins.signs and Bins.allowed for unweighted words: MET. Transferred bound on the actual shifted sample:
  MET (318's window and `empirical`). Same paired prefix and same parent on every child: MET (x read once; u for all
  children). Arbitrary common finite alphabet, fixed forbidden set, decoder on prefix floors and on fine squares:
  MET. Exact cost 2^(n+l) = 4^i, no loss in alphabet or shift: MET.
- Kill rules: cost does not grow; no extra independence hypothesis, no modified sample; the identical clean test
  is used on observed and refreshed words (one K in `delta`); no product-test estimate stronger than 318 is assumed
  (exactly `Replacement.paired`, used with real g). Not triggered.
- Checks promised: all small word pairs with repeats, empty parts and forbidden digits (done in check.py; I
  reproduced 129,332 and 2,653 with own code); sample comparisons including boundary hits (reproduced below);
  negative control (reproduced). Lean statement/axiom audit: done by the compile.

## 12. Contributed controls (question 6; check.py read, not run)

Word tests: 129,332 cases and 2,653 independent-colour failures, reproduced exactly (§4). Sample control: 40 cases,
"18 boundary hits and 20 nonzero gaps", reproduced exactly with own code from the definitions
(`A/contrib_controls.py`, `.out`: 40, 18 points on a b^(−m) grid line, 20 cases with delta ≠ 0). My own sample set
(`sample_delta.py`: 7 configurations (b, r, m) up to b = 4, m = 2; 4 samples; intended and arbitrary decoders;
empty words) has 9 boundary points and 80 nonzero deltas; observed child always among the b² children.

## 13. Question 2 (the record's object), question 3 (hypotheses), question 8, question 9

- **Object**: the sample t_j = (j + ξ)/N in [1/2, 3/4) with Lean's ceilings; prefix digits ⌊b^r t²⌋, ⌊b^r t³⌋ (the
  first r digits, leading zeros kept, since t² < 1); z = b^r P(t) mod 1; the fine square at b^(−m); the parent at
  b^(1−m) via floors; each average normalised by its own count (#window, b²). The record's object, given 318's (i).
- **Hypotheses** (as printed): 2 ≤ b, 0 < c, 0 < γ, 100γ < min c (1 − 4c), ⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10,
  b^((1−c+6γ)d) ≤ N; they hold together from b = 500,010, i = 50,001 (e.g. c = 1/5, γ = 100/50,001, d = i); the
  record's §1 gives each (T = ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), m = ⌊ci⌋, R_* = b^(i−m)).
- **The sentence the record may state**: "In Lean (contributed, compiled here unmodified, statements audited),
  under the record's hypotheses and given the statement of pull request 318 (display (5) in the child-corner form
  on the sample), for any finite alphabet D, forbidden set F ⊆ D and decoders p of the prefix floors ⌊b^(i−m)t²⌋,
  ⌊b^(i−m)t³⌋ into words of length n and q of the b^(−m) address into words of length l, the sample mean of
  C_F(p, q(observed child)) − b^(−2)Σ over the b² children of the same parent of C_F(p, q(child)) is at most
  2^(n+l)·C₀·b^(−γi/2), C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837), hence 4^i·C₀·b^(−γi/2) for n + l = 2i; this is
  §4 of C4.37 from (5) up to, not including, the extension count; below b = 2^2000 (≈ 10^602) it is weaker than the
  trivial bound." It must NOT state: that A_i, p_i/p_(i−1), the recursion, (1), the stable form or any threshold is
  in Lean; that the child-corner mean is Π in Lean; anything about conjecture 4.
- **Anything that should stop the recording**: nothing in 320 itself. It rests on 318, merged and not yet recorded:
  320 can be recorded only after 318 is (or with "given 318" in its entry).

## 14. Not checked, and rule breaches

Not checked: 318's proof (out of scope); the Lean compile (not mine). Contributed scripts were read, not run. All
my computation: ivory (size and the 40-case control, a second each, niced, under timeout 20) and the M4 (the folder
assigned to referee A, nice 19, one process at a time after a busy count of 0). Rule breaches: none.
