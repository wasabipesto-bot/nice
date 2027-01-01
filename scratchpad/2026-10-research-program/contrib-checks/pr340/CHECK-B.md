# Pull request 340, `wide-count` (claim 339): referee B

Written 2027-01-01, finished 18:13 UTC (`date -u`). Method B: `B/FIRST.md` (18:06 UTC) derived the chain from the
recorded text before the contributed notes, Lean or script were read; then my own exact programs (`B/*.py`, outputs
`B/out_*.txt`), run on the M4 in `~/claude/contrib-check-pr340-b/` (nice 19, one at a time, busy count 1 each time)
and one of a second on ivory (`endpoints.py`, load 0.64). Lean not compiled by me. Contributed scripts read, not run.

## Verdict

**PROVED AS STATED, all 15 theorems (given the recorded statements and 338's definitions taken as given); each is
CONDITIONAL or generic as described below, and every end statement says something only from b > 2^8000.**

- `original`: PROVED AS STATED. C4.97's ordinary transfer on [1/2, 3/4) with 2C/b^25, for every Z ⊆ range b with
  room b #Z d (b + 4d ≤ 2#Z + 2) in place of 3b ≤ 4#Z; strictly wider (see (e)); no 75 % anywhere.
- `wide_lower`: PROVED AS STATED, a conditional implication: start and increments on 338's `wide` (both hypotheses,
  for all Z with ≥ 7s digits and all ξ in [0,1)) give `lowerCount b s ⌊δN/(8·4^s)⌋₊ N`. Nontrivial (L ≥ 1) only when
  δN ≥ 8·4^s (`enough`).
- `transfer`, `propagate`, `count`, `threshold_ok`: proved as stated (generic; `transfer`/`propagate` need startBase).
- `room`-lemmas, `rounding`, `samples`, `enough`: proved as stated, elementary.
No error, no gap, no counterexample. No hypothesis that nothing satisfies; no vacuous hypothesis found (points (c),
(e), (h) below), with the limit that the start and the wide-window increments are unproved and cannot be tested at
any size where the theorem speaks.

The statement that may be recorded: *In Lean (namespace `Lumen.WideCount`), given C4.96 `step`, C4.97's `next_mass`,
`cost_eq`, `ratio_bounds`, `rate`, `accumulate`, `prob_eq`, C4.76 `window_card` and the definitions of C4.83, C4.95 and
338: (i) for b ≥ 2, c, γ > 0, 100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), any ξ, Z ⊆ range b with
b + 4d ≤ 2#Z + 2 and b ≥ ⌈16^(4/γ)⌉: |A_d/p_d − A_T/p_T| ≤ 2C/b^25, T = ⌈100/γ⌉, C = C₀ of C4.96 (ordinary only); (ii)
for b = 10s, N ≥ 5, γ, M, δ > 0, b ≥ max(⌈16^(4/γ)⌉, ⌈(4MC/δ)^(1/25)⌉), ⌈100/γ⌉ ≤ T ≤ s: IF for every Z with ≥ 7s digits
and every ξ ∈ [0,1) the share f_i = #good_i/#wide on [1/2, 199/200) satisfies f_T/p_T ≥ δ and
|f_i − (p_i/p_(i−1))f_(i−1)| ≤ M·4^i·C·b^(−γi/2) for T < i ≤ s, THEN 338's lowerCount holds with L = ⌊δN/(8·4^s)⌋.*
Content only above b > 2^8000. The two hypotheses of (ii) are open (the start: claim 343).

## Dependence (question 3 of the nine, and "what stands if withdrawn")

Used, as Lean prints them (compile log, identical to the sources): C4.96 `CleanStep.step` (in `original` only), the
definitions `CleanStep.factor`, `choices`; C4.95 `Redraw.cost` (definition); C4.83 `Endpoint.normalizer`, `chance`
(definitions; `normalizer_lower` is NOT used: `mass` replaces it); C4.97 `next_mass`, `cost_eq`, `C`, `C_pos`, `ratio`,
`ratio_bounds`, `rate`, `accumulate`, `startBase`, `A`, `prob_eq`; C4.76 `window`, `window_card`; 338 the definitions
`wide`, `good`, `lowerCount` (no theorem of 338; `density` unused: N is free).
Withdraw C4.96 `step`: only `original` falls. Withdraw the C4.97 lemmas: `normalize_step`, `transfer`, `original`,
`propagate`, `wide_lower` fall (`threshold_ok` uses only `C_pos`); `room`, `sufficient`, `shrink`, `reserve`, `mass`,
`positive`, `rounding`, `samples`, `count`, `enough` stand. Withdraw `window_card`: `rounding`, `samples`, `count`,
`wide_lower` fall. Without 338's definitions `share` and the WCCount/WCRecord statements do not exist.

## FIRST.md against the contribution

My derivation (FIRST steps 1 to 5) is the contributed proof step for step: room ⇔ last factor n − 2d + 1 ≥ b/2
(`reserve`, `mass`); normalised increment ≤ M·4^i·cost·4^i = M·C·ratio^i using `next_mass` (not `ratio_identity`,
which needs 3b ≤ 4n) (`normalize_step`); geometric sum ≤ 2MC·ratio^(T+1) ≤ 2MC/b^25 (`transfer`); δ/2 reserved
(`threshold_ok`, `propagate`); #wide ≥ N/4 from |#wide − 99N/200| < 1 (`rounding`, `samples`); 8 = 2·4 (`count`). Every
weak place I listed was checked: (i) `original` calls `step` directly with no alphabet hypothesis; (ii) room at d = b/10
holds (with equality allowed) and gives p_d ≥ 4^(−d); (iii) both ceilings controlled; (iv) `share` is #(good b i Z N ξ)
/ #(wide N ξ), 338's `good` at depth i; (v) the start and increments are inside the same ∀ Z, ∀ ξ as `lowerCount`;
(vi) the 25th root is real ((1:ℝ)/25 in the source; `threshold_ok`'s proof needs it); δ ≤ 0 and M ≤ 0 are excluded by
0 < δ, 0 < M (M = 0 would be a stronger hypothesis; excluding it loses nothing since any M > 0 may be used).

## Points (a) to (i)

**(a) room, sufficient, shrink, reserve.** Exact over 2 ≤ b ≤ 300, 0 ≤ d ≤ b/10, 0 ≤ n ≤ b (`out_room.txt`): 381,978
room cases, reserve b^k ≤ 2^k(n)_k for every k ≤ 2d: 0 failures; p_d ≥ 4^(−d): 0 failures. `sufficient`: 281,354
cases with 7b ≤ 10n, all have room, and all even have b + 4d ≤ 2n (10(b+4d) ≤ 14b ≤ 20n): the slack "+2" is not needed
for `sufficient`. The last step d = b/10: included (kill rule met). One digit fewer at b = 10d (n = 7d − 1): room with
equality for every d ≤ 60, as the notes say; two fewer fails for every d. Room is sharp for `mass`: with 2n + 3 in
place of 2n + 2, 145 cases fail p_d ≥ 4^(−d) (first b = 11, n = 6, d = 1). By hand: the last factor is n − 2d + 1 and
room is exactly 2(n − 2d + 1) ≥ b; natural subtraction n − k in `reserve` is never truncated under room.

**(b) mass, positive, normalize_step.** `normalizer` is C4.83's definition unchanged (falling factorial over
b^(2d); kill rule met). `mass` is `normalizer_lower` with room in place of 3b ≤ 4n and d ≤ b/10. `next_mass` exact for
every n ≤ b, i ≤ b/10 + 2, exhausted alphabets included: 1,024,799 cases, 0 failures. `normalize_step` uses `next_mass`
and never `ratio_identity` (which needs 3b ≤ 4n). Room is weaker than 3b ≤ 4n at every d ≤ b/10 (every 3b ≤ 4n case
has room; 146,744 room cases fail 3b ≤ 4n).

**(c) increments against C4.96 `step` (printed side by side in the compile log).** `step`: |prob_i −
factor b #Z (i−1)·prob_(i−1)| ≤ 4^i·Redraw.cost b i γ. `increments`: |f i − factor b n (i−1)·f (i−1)| ≤ M·(4^i·
Redraw.cost b i γ) for T < i ≤ d. Same factor (p_i/p_(i−1) by `next_mass`), same cost, same weight 4^i, a free M; no
c, no N ≥ b^((1−c+6γ)d), no window in the definition (f arbitrary). `original` instantiates it with M = 1 from `step`
and `prob_eq`: the type is exactly what C4.96 delivers. On the wide window f = `share`, whose denominator is `wide` =
`window ξ N (1/2) (99/200)` (`rounding` proves the equality), the C4.96 `prob` with the window widened. So a later
proof of C4.96's kind on [1/2, 199/200) for alphabets with room would have exactly this type, with its own M.
**Not vacuous, not trivially satisfiable:** increments are satisfiable (e.g. f_i = a·p_i gives 0); a large M cannot make
them automatic: |f_i − factor·f_(i−1)| ≤ 2 always, so M ≥ 2b^(γs/2)/(4^s C) would do, but then `threshold` needs
b^25 ≥ 4MC/δ ≥ 8b^(γs/2)/(4^s δ), impossible since γ/2 − log_b 4 ≥ 3γ/8 > 0 (b^(γ/4) ≥ 16) and s = b/10 > 2^8000/10.

**(d) transfer.** Normalised increments ≤ M·16^i·cost(i) = M·C·ratio^i (`cost_eq`), C = C₀ = 96 + 40π + 72π² +
√(16π² + 1024π + 837) ∈ [997.174410595471937, 997.174410595471938] (the bracket recorded in C4.97 (v)); the factor 2
from Σ_(i>T) q^i ≤ 2q^(T+1) at q ≤ 1/2 (`accumulate`, first increment at T + 1); `rate` at T + 1 gives b^(−25) (kill
rule met). Own synthetic test (`chain.py`, `out_chain.txt`): 13,608 exact sequences, 82,080 increments at the extreme
of the hypothesis (all +, alternating, random signs), s ≤ 18, n ∈ {7s−1, 7s, 8s, 10s}, q ∈ {1/2, 1/3, 1/16}, M ∈ {1/3, 2}:
0 failures of the step bound and of the accumulate form. Worst |Δ|/(Mq^(T+1)) = 0.93 (the 2 is sharp only at
p_i = 4^(−i), never attained). The 2 is room as a constant: q^(T+1) ≤ q^T/2 gives MC/b^25.

**(e) original.** The increments come from C4.96 `step`, which is stated for every Z ⊆ range b (printout: no alphabet
hypothesis); 4#Z ≥ 3b is used nowhere (kill rule: no 75 %, met). Ordinary only; 2C/b^25 is C4.97's `ordinary` bound
(2C·ratio^(T+1)) before `bound` adds 9π² for the stable part (K = 2C + 9π²): same constant for the ordinary half.
Its hypotheses are satisfiable: C4.97's recorded point (c = 1/5, γ = 1/512, b = 2^8192, d = T = 51,200, N = b^41560,
Z all digits) has room. **Wider than the notes say**: room at depth d needs only #Z ≥ b/2 + 2d − 1; at b = 10^6 the
least #Z is 500,001 at d = 1, 600,001 at d = 50,001, 699,999 at d = b/10. So for d ≪ b the alphabets reach just over half
the digits; the notes' "70 %" is the case d = b/10. Not vacuous.

**(f) share, rounding, samples, propagate, count.** `wide_formula` = brute enumeration on 26,775 exact rational grids
(N = k/7 from 5 to 65, larger N, ξ = m/61 and both exact endpoints): 0 mismatches; |#wide − 99N/200| < 1 always; #wide ≥
N/4 for every N ≥ 5; 461 grids with the left endpoint attained, 431 with 199/200 on the grid (excluded); no negative
index. N ≥ 5 is needed where used: `count` needs #wide > 0 (Lean's x/0 = 0 would make the start hypothesis unusable).
#wide ≥ N/4 holds from N ≥ 200/49 ≈ 4.08 by the bound; exactly, the failures on [3, 5] end at N = 101/25.
`rowsNeeded` recomputed: (δ/2)·4^(−s)·(N/4) = δN/(8·4^s), floor taken in ℕ after `Nat.floor_le`; both roundings (two
ceilings of `wide`, one floor of L) are controlled (kill rule met).

**(g) threshold, threshold_ok, enough.** `threshold M δ = ⌈(4MC/δ)^(1/25)⌉₊` with real exponent: b ≥ it gives b^25 ≥
4MC/δ, i.e. 2MC/b^25 ≤ δ/2. Exact integer 25th roots (`out_wide.txt`): at M = 1 the threshold is 2 for δ = 1 and
δ = 1/64, 5 at M = 10^6, δ = 10^(−6), 350 at δ = 10^(−60); at B − 1 the inequality fails each time (tight). The
threshold is negligible beside startBase > 2^8000 unless M/δ is astronomically large. `enough`: 8·4^s ≤ δN ⇒ L ≥ 1.

**(h) wide_lower as printed.** Hypotheses jointly satisfiable in principle: b = 10s with s = ⌈2^8192/10⌉, γ = 1/512
(startBase = 2^8192 ≤ b), T = 51,200 ≤ s, M = 1, δ ≤ 1/4 (threshold 2), N ≥ 5: the arithmetic hypotheses hold; the
start and the increments are statements about the actual shares there and are neither provable nor testable now.
Nothing makes them contradictory (f_i = a·p_i with a ≥ δ satisfies both exactly; on the start, share ≤ 1 only needs
δ ≤ 1/p_T). **What the start asks**: a lower bound δ > 0 for f_T/p_T uniform over all Z with ≥ 7s digits and all ξ,
at a fixed depth T ≥ 50,001; that is C4.41 §5 (1) discretised. A continuous start c₀ with discretisation O(b^T/N) in
f_T gives δ = c₀ − O(b^T/(N p_T)) ≥ c₀ − O((4b)^T/N); at N = density b p s = b^s/((b−1)p^(2s)) with p ≤ b^(1/8−ε) (C4.41
§5 (3)), N ≥ b^((3/4+2ε)s − 1) and T ≪ s = b/10, so the loss is negligible and δ ≈ c₀/2 is available IF claim 343's start
holds. Small analogues (`smallgrid.py`, real event, every alphabet, three ξ; not the theorem's range): min f_T/p_T =
0.4570 at b = 10, T = 1 (Z missing {2, 3, 6}); 0.3363 (T = 1) and 0.3397 (T = 2) at b = 20, N = 4000 (181,380 pairs);
positive, with the exact telescoping identity a_s/p_s − a_0/p_0 = Σ(a_i − factor·a_(i−1))/p_i holding in every case.
**Increments** are C4.41 §5 (2) with an explicit constant (the record's o(1) becomes 2MC/b^25). **Conclusion
non-trivial?** At N = 5 (allowed) L = 0 and the conclusion is empty; L ≥ 1 needs N ≥ 8·4^s/δ, which N = density
satisfies by a huge margin (log_b 4^s = s·log_b 4 ≤ γs/8 ≪ 3s/4). So: non-trivial at the record's N, trivial at small N.
`wide_lower` does not itself fix N = density; that is 342's `prefix_rows`. L = ⌊δN/(8·4^s)⌋ is C4.41 (8)'s
⌊c_δ N 4^(−s)⌋ with c_δ = δ/8; C4.41's (7s)_(2s)/b^(2s) ≥ 4^(−s) is `mass` at n = 7s, d = s.

**(i) Rules of claim 339.** Still needs 75 %: no. Regular masks: no condition on the arrangement of Z. Falling
factorial changed: no. Last step at d = b/10 dropped: no (`original` allows d = b/10; `wide_lower` runs to s = b/10).
b^(−25) rate lost on the original band: no (2C/b^25). Asymptotic point count without the two roundings: no (`rounding`).
Integer edge cases, first and last increments, exact shifted endpoints, depleted alphabet, missing normalisation: all
checked here (above, and (6)). Met, every one.

## The nine questions

1. Proved as stated: yes, all 15 (cases above; every inequality between explicit quantities recomputed exactly).
2. Objects: `share` uses 338's `wide`, `good` (C4.97's `event` at the sample (j+ξ)/N, depth i), C4.83's normaliser,
   C4.96's factor and C4.95's cost unchanged; the window [1/2, 199/200) half-open as 338 defines it.
3. Hypotheses as printed (compile log) listed above; can hold together (points (c), (e), (h)); the record's choices
   meet the arithmetic ones above 2^8000; the analytic ones of `wide_lower` are C4.41 §5 (1), (2), not proved.
4. Mutants (B all seven, own code): room with 2n + 1: **room** for `sufficient` (even 2n follows) and for
   `reserve`/`mass` (a stronger hypothesis), but it breaks the notes' "one digit fewer" (fails for every d ≤ 60);
   d = b/10 + 1: fails (59 cases, first b = 10, n = 7, d = 2); 2b ≤ 3n in `sufficient`: fails (1,834 cases, first
   b = 51, n = 34, d = 5); 2^i in place of 4^i in `increments`: **room** (a stronger hypothesis; the conclusion cannot
   fail; but C4.96 does not deliver that type: every one of the 82,080 extreme increments violates it); exponent 1/24 in
   `threshold`: **room** (⌈x^(1/24)⌉ ≥ ⌈x^(1/25)⌉ for x ≥ 1, and b ≥ 2 > x otherwise; 0 failures); its converse 1/26 fails
   (x = 2^25 + 1: ⌈x^(1/26)⌉ = 2, 2^25 < x); `rowsNeeded` without the 8: fails at the arithmetic level (195 of 336
   cases with the least #good the proved inequalities allow, first N = 11/2, s = 1, δ = 3/2: least #good 1 < 2); with 4:
   fails (87; N = 4099, s = 1, δ = 1/2: 127 < 128); with 7: 0 failures in my cases (the 8 has slack from #wide ≈ 0.495N;
   room as a constant); N ≥ 4 in `samples`: fails (N = 4.02, ξ = 0: #wide = 1 < 1.005; failures from N = 4.001 to 4.04;
   N = 4 itself passes with #wide ≥ 1). Plus: factor(i) in place of factor(i−1): fails (10,481 sequences); no division
   by p_i: fails (64,038 steps); room with 2n + 3: `mass` fails (145).
5. Rules of the claim: met (point (i)).
6. Contributed controls reproduced with own code: 15,858 room cases for 2 ≤ b ≤ 100 (`out_room100.txt`: 15,858,
   equal); depleted b = 10, n = 5, d = 1: p_1 = 1/5 < 1/4 and room fails (equal); 3,080 synthetic increments: the count
   Σ_(s≤20) s(s+1) = 3,080 for their design (their design, not rerun; my own 82,080 cover it); 1,200 grids with 5 exact
   left and 4 exact right endpoints (`endpoints.py`: 1,200, 5, 4, equal). `check.py` computes only (reads nothing,
   writes nothing, no subprocess).
7. Differences from the recorded text: `original` **wider** (room in place of 3b ≤ 4#Z; ordinary only, the stable half
   not offered); `wide_lower` **explicit constant** (C4.41 §5 (2)'s o(1) as 2MC/b^25; c_δ = δ/8) and **narrower** in
   being conditional on (1) and (2) of §5 (it proves neither).
8. May state: the recordable statement above. Must not state: that the count of heads, the one-step estimate on
   [1/2, 199/200), the uniform start, (b), (Q) or anything about conjecture 4 follows; a bound below b > 2^8000; that
   `wide_lower` fixes N = density or yields L ≥ 1 by itself; the stable form on the wider alphabet range.
9. Nothing should stop the recording.

## The range

`original`, `transfer`, `propagate`, `wide_lower`: only from b ≥ startBase γ = ⌈16^(4/γ)⌉ > 2^8000 (γ < 1/500); for
`wide_lower` also b = 10s, so s > 2^8000/10 ≈ 10^2407, T ≥ 50,001; at b = 2^8192-scale 2C/b^25 < 10^(−61600). Below:
the hypotheses fail and the statements say nothing (as the coordinator expected). Generic lemmas: `room`-lemmas for
every b (mass, positive, normalize_step for b ≥ 2); `rounding` for N > 0; `samples`, `count` for N ≥ 5, δ > 0;
`threshold_ok` for b ≥ 2; `enough` always. `normalize_step`'s bound M·C·ratio^i is below the trivial only when
ratio^i < 1/(MC), i.e. b^(γ/2) > 16 roughly, again only at astronomically large b.

## What stays outside Lean

Checked on paper: (i) `wide_lower` is CONDITIONAL; the start (δ ≤ f_T/p_T uniformly) and the increments on
[1/2, 199/200) for alphabets with 7s of 10s digits are hypotheses; nothing in 340 proves either; claim 343 is about the
start. (ii) The choice N = density and the link to `prefixCount` are not here (338, 342). (iii) Not the count of heads,
not (b), not (Q). **Conjecture 4 is OPEN; nothing in this pull request decides it.**

## Slips

- Assignment: the account of `transfer` and `wide_lower` omits 0 < γ, 0 < M (and 0 < δ for `wide_lower`), which the
  printouts carry; harmless. Its mutant "room with 2n + 1" cannot fail `sufficient` (room), and "2^i in increments" and
  "1/24 in threshold" are room, not failures.
- Notes: "10n ≥ 7b suffices" is right but undersells `original` (≈ b/2 + 2d digits suffice, (e)). The notes' checks
  "15,858", "5 left, 4 right" reproduced; nothing false found.
- Notes, Reproduction: suggests `git fetch` of a pull-request head; not done (338 is merged in the working copy).

## Lean and the compile

Scan of the four files for the rule-5 words: no hit. 15 theorems and 5 definitions (my count from the sources; equal
to the assignment's). The compile report `compile-2027-01-01c/REPORT.md` did not exist when this was written; its log
`logs/Check340.log` did (18:10 UTC, exit 0): every statement as printed agrees with my reading, word for word for
`room`, `increments`, `share`, `threshold` (real exponent in the source), `rowsNeeded`, `transfer`, `original`,
`wide_lower`; all 15 on a subset of propext, Classical.choice, Quot.sound; the cited `step`, `next_mass`,
`accumulate`, `rate`, `normalizer_lower`, `bound`, `cost`, `C` as I read them.

## Own conduct

No rule breach that I know of. Nothing of mine left running on the M4 or ivory (all runs foreground and finished).
Outputs copied back and masked; no login, model name or home path in this folder.
