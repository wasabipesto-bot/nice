# Check of pull request 324 (`uniform-transfer`, claim 323), referee A

Method A: the eight Lean modules (374 lines), `NOTES.md`, `check.py`, `reproduce.sh` read in full in the working
copy (merged tree; `git diff ea433b91 HEAD` empty for the four topic folders involved, and `TRANSFER.md`,
`clean-step/`, `stable-endpoint/` unchanged since the commit `6c26a59a` the notes audited against); every named
statement set beside §§1 and 4 of C4.37 and re-derived by hand; the statements of C4.96 (`CleanStep.step`,
`prob`, `passAt`, `factor`, `choices`, `Redraw.cost`) and C4.83 (`letter`, `agrees`, `stable`, `chance`,
`normalizer`, `normalizer_lower`, `normalized_loss`) read in their sources and in `compile-2027-01-01/logs/
Check322.log`, not their proofs. **Lean not compiled by me.** Own programs: `pr324/A/checks.py`, output
`pr324/A/checks_out.txt` (run on the M4, about two minutes). `FIRST.md` written before the argument was read.

## Verdict

**PROVED AS STATED, given the recorded statements it uses** (C4.96 `step`; C4.83 `normalizer_lower`,
`normalized_loss`; C4.92 `record_params` and C4.93 `end_cost` for `defined` only). No error, no gap, no
counterexample, no hypothesis that nothing satisfies. All 23 theorems: 13 generic (proved outright from Mathlib
and definitions), 10 that use recorded statements. Definitions: 9 by my count (`C`, `ratio`, `written`,
`startBase`, `event`, `A`, `stableA`, `K`, `baseFor`); theorems 23 (3+3+4+3+2+3+3+2 by module). Scan of rule 5
(`#eval`, `IO`, `unsafe`, `extern`, `macro`, `native_decide`, `sorry`, `axiom`, `opaque`, …): no hit. Nothing
suspicious in the files; `reproduce.sh` offers `lake exe cache get` behind `GET_CACHE=1` and uses `mktemp -d`;
its last line runs `check.py` from the topic folder (the function `check_modules` changes directory in the
current shell), so the slip of the two earlier topics is not repeated here.

**Range and size.** Content only from b ≥ B₀ = ⌈16^(4/γ)⌉ = ⌈2^(16/γ)⌉; admissible γ is exactly 0 < γ < 1/500, so
B₀ > 2^8000 ≈ 10^2408.2 always (2^8016 at γ = 1/501, 2^8192 at γ = 1/512, 2^16000 at γ = 1/1000; exact integer
roots, `checks_out.txt` T1). There K/b^25 ≤ about 10^(−60202.7) (the supremum as γ → 1/500, not attained;
10^(−60323.09) at γ = 1/501), far below the trivial bound max(1/p_d, 1/p_T) ≤ 4^d. **Below B₀ nothing is stated**:
every end statement has `startBase γ ≤ b` (or `baseFor γ η ≤ b`) as a hypothesis; the coordinator's expectation
is right.

## Per theorem (A = proved as stated on my reading of every line)

- `UTSum`: `C_pos` A. `cost_eq` A: `Redraw.cost b i γ` is, as printed in Check322.log, (64 + 36π² + (32 + 40π +
  36π²) + √(16π² + 1024π + 837))·b^(−(γi/2)), the same expression as `C` (so `change` is a definitional
  unfolding), and 4^i·C·b^(−γi/2)·4^i = C·(16/b^(γ/2))^i. `accumulate` A (below).
- `UTLetters`: `remove`, `place` A: ⌊⌊b^(j+k)x⌋/b^k⌋ = ⌊b^j x⌋ for x ≥ 0; digit k of ⌊b^i x⌋ from the right is
  ⌊b^(i−k)x⌋ − b⌊b^(i−k−1)x⌋ = `letter b (i−1−k) x`. `read_eq` A: C4.96's `readPair` (Bins.digits: position j
  reads (u if j even else v)/b^⌊j/2⌋ mod b, u = ⌊b^i t²⌋, v = ⌊b^i t³⌋) equals `written`, for t ≥ 0.
- `UTNorm`: `next_mass` A (exact for all n, natural subtraction included). `lower`, `normalize`, `relative` A,
  given `normalizer_lower` (C4.83) and, for `relative`, `step` (C4.96).
- `UTRate`: `scale`, `ratio_bounds`, `rate` A (generic; below).
- `UTEvent`: `event_iff` A (injective ⇔ #used = 2i by C4.96's `used_full`; membership ⇔ ⊆ Z). `prob_eq` A
  (needs N > 0; uses `mem_window` of C4.76 for t ≥ 1/2 ≥ 0).
- `UTGrid`: `ratio_identity` A. `ordinary` A (given `step`). `endpoint` A (given `normalized_loss`).
- `UTBound`: `K_pos` A. `defined` A (given `record_params`.hn: 8 ≤ N, and `end_cost`: 0 < #W). `bound` A.
- `UTRecord`: `threshold_bound` A. `uniform` A.

## The nine questions

**1. Proved as stated.** Yes, each of the 23, as above. The chain of `bound`: `relative` at every i with
T < i ≤ d (hypothesis `hi.le` gives ⌈100/γ⌉₊ ≤ i, and i ≤ d ≤ b/10, i > 0 from the positive ceiling) gives
|A_i/p_i − A_(i−1)/p_(i−1)| ≤ C·q^i, q = 16/b^(γ/2); `accumulate` with T = ⌈100/γ⌉₊ gives ≤ 2Cq^(T+1);
`rate` at T + 1 gives ≤ 2C/b^25 ≤ K/b^25; `endpoint` gives |A_d^(s)/p_d − A_d/p_d| ≤ 9π²q^d and `rate` at d gives
≤ 9π²/b^25; the triangle inequality gives (9π² + 2C)/b^25 = K/b^25.

**2. The object** (point (a)). `written b i t j` = `letter b (i−1−⌊j/2⌋)` of t² (j even) or t³ (j odd), `letter b k
x` = ⌊b^(k+1)x⌋ − b⌊b^k x⌋ (the (k+1)-th fractional digit by floors). Over j < 2i this is, word for word, the
first i fractional digits of t² and of t³, leading zeros kept, floors at terminating expansions (trailing zeros
read), the deepest pair first, square before cube in each pair; the order does not matter for the event.
`event b i Z t` = `written` injective ∧ every value equals some a ∈ Z: "the 2i digits are pairwise distinct and all
in Z", the record's "jointly distinct and in Z"; `event_iff` turns it into C4.96's cardinality test (letters ⊆ Z
and #letters = 2i). `A b i Z N ξ` = `chance N ξ (event b i Z)` = #{j ∈ W : event at (j + ξ)/N}/#W, W = `window ξ
N (1/2) (1/4)` = Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉ = {j ∈ ℤ : 1/2 ≤ (j + ξ)/N < 3/4}: the record's uniform grid point of the
half-open I; ξ any real (record 0 ≤ ξ < 1: wider, and equivalent by shifting j). `prob_eq`: C4.96's `prob` (the
sum of `passAt` over the same W, divided by #W) equals `A` for every i, with no range condition beyond N > 0, so
the probability in `step` is the probability in `bound` at every depth. `stableA b d Z N ξ s` = chance of (event
∧ `Endpoint.stable b d s t`), `stable` = for every u in `Set.Icc t (t + b^(−s))` (CLOSED) the first d letters of u²
agree with those of t² and those of u³ with those of t³: both strings, real s; exactly C4.83's predicate and the
record's clause. My program (E1): `written` = C4.96's `readPair` = long division, and `event` = the record's
event built from long division, on 77,688 (point, Z) cases, b ∈ {2, 3, 5, 7, 10, 12}, i ≤ 3, four alphabets,
N ∈ {40, 77/2, 1000}, ξ ∈ {0, −5/3, 1/2, 9/4}, 45 exact hits; the window against its real condition: 0 failures.

**3. Hypotheses** (`bound`, as the source states them): 2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1 − 4c),
⌈100/γ⌉₊ ≤ d, d ≤ b/10 (natural division, ⇔ 10d ≤ b), b^((1−c+6γ)d) ≤ N, ξ real, Z ⊆ range b, 3b ≤ 4#Z,
startBase γ ≤ b; `uniform`: the same with `baseFor γ η ≤ b`, 0 < η, and 2 ≤ b dropped (it comes from `baseFor`).
All are the record's (§1: integer b, z_* ≥ 3b/4, T ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), Z ⊆ [0, b)) except the explicit
threshold, which stands for the record's "b sufficiently large". Jointly satisfiable, in exact arithmetic
(T2): c = 1/5, γ = 1/512 (100γ = 25/128 < 1/5), b = 2^8192 = B₀, d = T = 51,200 ≤ b/10, N = b^41560, Z = range b.
The inputs' hypotheses are all discharged inside Lean: `step` needs exactly these (without 3b ≤ 4#Z);
`normalized_loss` needs these with n = #Z and 2d ≤ s; `normalizer_lower` needs 2 ≤ b, 3b ≤ 4n, d ≤ b/10.

**4. Constants re-derived** (points (b), (c), (d), (e)).
- *Normaliser.* `normalizer b n i` = n.descFactorial(2i)/b^(2i) = the record's p_i exactly (the falling factorial of
  a natural number vanishes for 2i > n, as the record's does). descFactorial(2i + 2) = (n − (2i+1))·(n − 2i)·
  descFactorial(2i) in ℕ, so p_(i+1) = `factor b n i`·p_i for EVERY n and i, exhausted alphabets included (both
  sides 0); N1: 77,526 cases (b ≤ 60, all z ≤ b, i ≤ b), 59,081 with 2i + 2 > z, 0 failures. So C4.96's factor
  is p_i/p_(i−1) whenever p_(i−1) > 0: the identification that C4.96 left on paper is now in Lean
  (`next_mass`, `ratio_identity`). Division by p_i is never totalised in the range: `lower` gives p_i > 0 for
  i ≤ d. *Where z ≥ 3b/4 and d ≤ b/10 are used:* only in `normalizer_lower` (C4.83: b^(2d) ≤ 2^(2d)(n)_(2d) by
  induction, each step b ≤ 2(n − k) for k < 2d, from 4n ≥ 3b and 10d ≤ b: n − k ≥ 3b/4 − b/5 ≥ b/2), hence in
  `lower`, `normalize`, `relative`, `ordinary`, `endpoint`; `step` itself needs neither z-condition. My check
  (N2): b^(2i) ≤ 4^i(z)_(2i) on 30,710 admissible (b ≤ 150, all z, i) and at the edge z = ⌈3b/4⌉, i = ⌊b/10⌋ for
  b ≤ 3000: 0 failures, smallest margin 10^0.301 (b = 12, i = 1: 144 ≤ 4·9·8).
- *Summation.* `accumulate`: for 0 ≤ q ≤ 1/2, T ≤ d, |f(i) − f(i−1)| ≤ Cq^i (T < i ≤ d): |f(d) − f(T)| + 2Cq^(d+1) ≤
  2Cq^(T+1). Induction: d = T is 0 + 2Cq^(T+1) ≤ 2Cq^(T+1) (equality: the empty range is fine); the step needs
  Cq^(k+1) − 2Cq^(k+1) + 2Cq^(k+2) ≤ 0, i.e. q ≤ 1/2 (C > 0). First increment index T + 1 (no off-by-one: the
  hypothesis is used exactly at i = k + 1 ∈ (T, d]); f(i − 1) with i ≥ 1 so no truncated subtraction. S1: 960
  rational sequences, extremal/alternating/zero/random increments, q ∈ {0, 1/16, 1/3, 1/2}, C ∈ {1, 997.17441}:
  0 failures, equality in 420 (every d = T, and q = 1/2 with same-sign extremal increments: the constant 2 is sharp
  at q = 1/2).
- *relative.* |x − factor·y| ≤ 4^i·cost, y/p_(i−1) = factor·y/p_i (from `next_mass`), divide by p_i ≥ 4^(−i):
  ≤ 4^i·C₀b^(−γi/2)·4^i = C₀(16/b^(γ/2))^i. The exponent and constant are right; C = C₀ (the same polynomial:
  (64 + 36π²) + (32 + 40π + 36π²) = 96 + 40π + 72π²). T3: C ∈ [997.174410595, 997.174410596], K = 2C + 9π² ∈
  [2083.175260801, 2083.175260802] (π by Machin with alternating remainders, square root by integer roots).
- *endpoint.* `normalized_loss` with A = `event b d Z` gives 9π²(4/b^(γ/2))^d; 4 ≤ 16 gives 9π²q^d. Uses 4n ≥ 3b
  (n = #Z) and 2d ≤ s, both hypotheses of `bound`.
- *Threshold.* b ≥ 16^(4/γ) ⇒ b^(γ/4) ≥ 16 ⇒ q = 16/b^(γ/2) ≤ b^(γ/4)/b^(γ/2) = b^(−γ/4) ≤ 1/16 ≤ 1/2; for i ≥
  ⌈100/γ⌉: γi ≥ 100, q^i ≤ b^(−γi/4) ≤ b^(−25) (b ≥ 1). Exact: T = ⌈100/γ⌉ with γ(T − 1) < 100 ≤ γT and B₀ with
  (B₀ − 1)^p < 16^(4q) ≤ B₀^p (γ = p/q) at seven admissible γ (T1); at γ = 1/512, b = B₀ = 2^8192: q = 1/16 =
  b^(−γ/4) and q^T = b^(−25) EXACTLY (T2: the chain is tight; the stable term at d = T meets it with equality, the
  ordinary term has q^(T+1) = b^(−25)/16). `threshold_bound`: ⌈(2K/η)^(1/25)⌉ ≤ b ⇒ 2K/η ≤ b^25 ⇒ K/b^25 ≤ η/2 < η
  (strict since K > 0), also when the ceiling is attained exactly. T3: ⌈(2K/η)^(1/25)⌉ = 2, 2, 3, 14, 13957, about
  10^40 for η = 1, 10^(−1), 10^(−6), 10^(−25), 10^(−100), 10^(−1000), each fixed by the K bracket, each with
  K/u^25 ≤ η/2. So B(γ, η) = B₀ for every η ≥ 2K/B₀^25 (about 10^(−60323) at γ = 1/501): the η-form has the same
  threshold as the power form at any η one would write.

**5. The rules of claim 323**, one by one: uniform ε-form of (1) on the actual shifted grid, ordinary and stable:
met (`uniform`); T = ⌈100/γ⌉: met (⌈·⌉₊, equal for γ > 0); explicit threshold independent of Z, d, N, ξ, s: met
(`baseFor γ η`; also independent of c); true falling-factorial normaliser: met; existing stable-endpoint estimates
and #322: met (imported, not copied); the integer-word convention against the floor differences: met (`read_eq`,
`event_iff`, `prob_eq`). Kill rules: no stronger range (the z and d conditions are the record's), no loss growing
with depth (K/b^25 for every d), no regularity of Z, stable event (`Endpoint.stable` unchanged), grid, depth and
scale hypotheses unaltered: met. Checks promised (exact recurrence, first and empty ranges, rounding, controls for
a wrong normalisation and an omitted term): present in `check.py`. Application beyond (1) separate: met.

**6. Contributed controls** (`check.py`, read, not run; reproduced by my own code where noted): normaliser
recursion and the b(b − 1) control (mine: N1 with a wider range, 0 failures; the 12,128/5,530 counts not
reproduced number for number, my grid differs); 48 geometric sums with the one-term-late control (mine: S1/M1,
960 sequences, 252 late-start failures); thresholds bracketed at four γ and five η, 2000 < K < 2100 (mine: T1,
T3, seven γ, six η, K to nine decimals); 765 grid points with exact hits and stability (mine: E1 and M2). No
number of theirs contradicted.

**7. Differences from the recorded text.** ξ any real (record 0 ≤ ξ < 1): wider. T = ⌈100/γ⌉ (record: "a fixed T",
this one as its example): the same. "b sufficiently large, constants depending on c, γ" → b ≥ B₀(γ), explicit
constant K independent of c: explicit constant, and wider (no dependence on c). o(1) → K/b^25: explicit
constant (a rate). Stable clause: the same event, s real (the record does not say): wider or equal. Z ⊆ range b,
3b ≤ 4#Z, d ≤ b/10: the same. The record's T-level statement "p_i ≥ 4^(−i) throughout the range": in Lean
(C4.83). The factor identification (C4.96's on-paper item): now in Lean. **Nothing narrower; no error.**

**8. What the record may state.** See the last section.

**9. Anything that should stop the recording.** Nothing. (Remarks, not stops: `defined` is not used by `bound`;
`bound` is true, and trivially so, were the window empty, and `defined` shows it is not.)

## Points (f) and (g): the record's (1) and what the end statements are

(f) §1 of C4.37 states, for fixed 0 < c < 1/4, γ > 0 with 100γ < min(c, 1 − 4c), a fixed T, b sufficiently large,
z_* ≥ 3b/4, T ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d): |A_d/p_d − A_T/p_T| = o(1) uniformly in the other parameters, and the
same with A_d replaced by the stable probability, s ≥ 2d. §4 proves it by dividing the one-step bound by p_i ≥ 4^(−i)
and summing 16^i b^(−γi/2) over T < i ≤ d, plus §2.4 at i = d for the stability requirement. `bound` and `uniform`
are this argument step for step with the same two ratios, the same A_T/p_T on the same sample, the same T, the
same stable event. **Stronger:** an explicit rate K/b^25 and an explicit threshold depending on γ alone; `uniform`
implies (1) in both forms (for ε > 0 take b ≥ B(γ, ε)). **Weaker:** nothing in the statement; the content begins
above 2^8000, where the record also claims nothing effective. **The record's later use** (read only:
`paired-heads/NOTES.md` §4) applies both conclusions with d = ⌊θs⌋, 2d ≤ s, z_* ≥ 3b/4, ξ ∈ [0, 1) a residue
over b − 1, and needs o(1) as p → ∞: covered by `uniform` for all large p; that section's other inputs (§3: A_T/p_T
= 1 + o(1) for the low class, the join of §5) are not touched here.

(g) The end statements are display (1) on the sample for the digit event, with the stable form, from C4.96 and
C4.83 as they stand. **Inherited hypotheses: none.** `step` (C4.96) and `normalized_loss`, `normalizer_lower`
(C4.83) carry only the record's hypotheses (plus 3b ≤ 4n, 2d ≤ s, the record's own), all discharged in `bound`.
The chain C4.84 to C4.96 (finite smoother, corner-mean form of (5), the sampled route) enters only inside the
proof of `step`; its statement is about digits alone, so the non-identification of the finite smoother with the
record's convolution and the corner-mean identification of C4.94 (claim 333) do not affect what `bound` says
(as C4.96's entry already notes for `step`). **What falls with each input:** without `CleanStep.step` (and so
without anything under it: C4.95 `Redraw.paired`, C4.94, C4.93, C4.92, C4.88, C4.46): `relative`, `ordinary`,
`bound`, `uniform` fall. Without `normalized_loss` (and so without C4.82's `fine` under `event_loss`): `endpoint`,
the second conjunct of `bound` and of `uniform` fall, the first conjuncts stand. Without `normalizer_lower`:
`lower`, `normalize`, `relative`, `ratio_identity`, `ordinary`, `endpoint`, `defined`, `bound`, `uniform` fall.
Without `record_params` (C4.92) or `end_cost` (C4.93): `defined` only. Without `used_full` (C4.96) or
`mem_window` (C4.76): `event_iff`, `prob_eq`, and through `prob_eq` `ordinary`, `bound`, `uniform`. Standing in
every case: `C_pos`, `cost_eq`, `accumulate`, `remove`, `place`, `read_eq`, `next_mass`, `scale`,
`ratio_bounds`, `rate`, `K_pos`, `threshold_bound` (Mathlib and definitions only; `read_eq` and `place` use the
definitions `letter` of C4.83 and `readPair`, `full`, `address`, `Bins.digits`). Sizes from which the generic
lemmas hold: `accumulate` every T ≤ d, 0 ≤ q ≤ 1/2; `scale`, `ratio_bounds`, `rate` every b ≥ B₀ (b ≥ 2), i ≥
⌈100/γ⌉; `next_mass`, `remove`, `place`, `read_eq` every b ≥ 1 (x, t ≥ 0); `threshold_bound` every η > 0. Not the
count of heads, not the join, not display (6) as an integral, nothing about conjecture 4 (OPEN).

## Mutants (own code; `checks_out.txt`)

- Sum started one term late (bound 2Cq^(T+2)): **fails** in 252 of the same-sign extremal cases with d > T (M1);
  q = 51/100 in place of q ≤ 1/2: accumulate fails (M1b).
- q = 4/b^(γ/2) in `cost_eq`/`relative`: **fails** for every i ≥ 1 (M4: at b = 2^1024, γ = 1/512 the true value
  is C·8^i, the mutant C·2^i; it would need p_i ≥ 1).
- B₀ = ⌈16^(2/γ)⌉: **fails** (M5: γ = 1/512, b = 2^4096 gives q = 1: no q ≤ 1/2, q^i = 1 > b^(−25)).
- γi just below 100 (i = T − 1 at b = 2^8192): **fails** (M6: q^i = 2^(−204796) > b^(−25) = 2^(−204800)).
- z = ⌈3b/4⌉ − 1: the hypothesis 3b ≤ 4#Z is false, but p_i ≥ 4^(−i) still holds at every b ≤ 3000 (M3):
  **room, not a pass** (C4.83's referees already found 2b ≤ 4n fails, so the margin is finite).
- Stable interval half-open: the events differ (M2: b = 10, d = 2, s = 4, t = 6999/10000, u² = 49/100: closed
  test fails, half-open passes), but the half-open probability lies between A_d^(s) and A_d, so the mutated
  bound **cannot fail**: room. The Lean event is the closed one, as the record's.
- s just below 2d: the proof stops at the hypothesis of `normalized_loss`; the loss only grows as s decreases;
  whether the bound then fails is not decided by me (C4.83's room s ≥ (1 + γ/2)d + log_b 4 suggests it holds
  slightly below 2d).

## What the record may state

C4.97 (pull request 324, claim 323, `contrib/lumen/uniform-transfer/`, namespace `Lumen.UniformTransfer`):
display (1) of C4.37, ordinary and stable, on the shifted grid, in Lean with an explicit constant and threshold:
for integers b ≥ 2, reals c, γ > 0 with 100γ < min(c, 1 − 4c), T = ⌈100/γ⌉ ≤ d ≤ b/10, real N ≥ b^((1−c+6γ)d),
any real ξ and any Z ⊆ {0, …, b − 1} with 4#Z ≥ 3b, with A_i the share of the grid points t = (j + ξ)/N of
[1/2, 3/4) whose first i fractional base-b digits of t² and of t³ (floors, leading zeros kept) are 2i pairwise
distinct digits of Z, A_d^(s) the same at depth d with both d-digit strings unchanged on the closed
[t, t + b^(−s)], real s ≥ 2d, and p_i = (#Z)_(2i)/b^(2i): if b ≥ B₀ = ⌈16^(4/γ)⌉ then |A_d/p_d − A_T/p_T| ≤ K/b^25
and |A_d^(s)/p_d − A_T/p_T| ≤ K/b^25, K = 2C₀ + 9π² ∈ [2083.175260, 2083.175261]; both are < η once b ≥
max(2, B₀, ⌈(2K/η)^(1/25)⌉) (given C4.96 and C4.83, and through them C4.95 to C4.82; the factor of C4.96 is
p_i/p_(i−1) in Lean; content only above b > 2^8000, nothing stated below B₀; nothing about conjecture 4).
**Must not state:** that conjecture 4 is proved, disproved or advanced in its truth; a bound at a reachable base;
the application of (1) (paired-heads §§3 to 5, the count of heads); display (6) as an integral; the finite
smoother as the record's convolution.

## Compile report

Read after the verdicts above were written (`compile-2027-01-01b/REPORT.md`, section on 324, and
`logs/Check324.log`): the eight modules exit 0 with 0 warnings, 23 theorems and 9 definitions (my counts), all 23
on `propext`, `Classical.choice`, `Quot.sound`. The printouts of `C`, `ratio`, `written`, `startBase`, `event`,
`A`, `stableA`, `K`, `baseFor`, `bound`, `uniform`, and of the cited `prob`, `passAt`, `choices`, `factor`, `full`,
`stable` (Set.Icc), `normalizer`, `chance`, `letter`, `step`, `normalizer_lower` (1/4^d ≤ normalizer),
`normalized_loss` agree with my reading above word for word; no difference. One note from that report for the
record, not a defect of 324: its import closure holds `CRRecord` of clean-redraw (320), which collides by name
with `CRRecord` of continuous-response (330), so 324 cannot be imported with 330 or 332 into one environment
until one is renamed.
