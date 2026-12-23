# Addendum to the referee report on Q5: the rerun (second search, `EX/q5/DECISION-RULE-2.md`)

Written 2026-12-23 (final edit 16:56 UTC, from `date -u`) by the referee of `EX/REFEREE-Q5.md`, alone, at the
coordinator's request: a short second pass on the rerun only. Scripts and outputs: `EX/q5-ref/rerun/` (`phi.py`,
`phi2.py`, `phi.out`, `ref2.c`, `runA.sh`, `runA.log`, `runB.sh`, `runB.log`). M4 runs in `~/claude/exq-q5ref/rerun/`,
nice 19, one process at a time. Labels as in the first report ([comp], [read], [proved], [J]). Nothing in
`EX/Q-ADVERSARY.md` or `EX/q5/` was changed.

## Verdict per item

1. **The rule is fair and was fixed before the runs** (file times: `DECISION-RULE-2.md` 16:05:35, `opt2.c` 16:06:18,
   `run2-29.sh` 16:06:43, outputs 16:15:20 and 16:24:31 UTC) [read]. Φ is H1's F as defined (sup over real β, mean
   normalisation, β = 0 included), with C = 1 [read, `opt2.c` Fq; recomputed]. The statistic is generous to the null.
   Φ is 1.6–2.1 times b^(−1/2) per flat position, while the independent-digit maximum is b^(−1/2). So E_F < 1 only
   shows that nothing exceeds H1's in-model bound. It would not reveal a moderate correlation beyond the (R)-twist:
   an excess of up to about 5 % over the twist at b = 29, |S| = 1, or 2 % at b = 37, would still give E_F < 1. The sharper evidence is the rule's
   second number, real gain over the twist start against the null gain G and against C3, and that is also null. C = 1
   cannot hide a violation; any C > 1 would only enlarge the margin.
2. **Φ: all 28 cells reproduced** (relative differences ≤ 1.3·10⁻⁴, the rounding of the 5-digit table) [comp, `phi.out`].
   **Best values reproduced** with my own optimiser, from my own starts. b = 29, all of A_29: |S| = 1 (S = {3}, c = 1) 0.2961409 (author 0.29614); |S| = 2 (S = {2, 3}, c = (1, 1)) 0.0884967 (author 0.08850); (S = {3, 2}, c = (14, 4)) 0.0837501 (author 0.08375). b = 37, my own independent 6·10⁶-root sample of A_37: S = {4}, c = 31: 0.247675, E_F = 0.981 (author 0.979 on his sample; the difference is sampling noise of size (2N)^(−1/2) ≈ 3·10⁻⁴); S = {3, 4}, c = (1, 1): 0.067069, E_F = 0.924 (author 0.924). **No cell pushed to E_F ≥ 1.** Four further families add nothing:
   - a common real frequency β, not only a/(b − 1);
   - two frequencies, one on the square digits and one on the cube digits;
   - a mod (b − 1) character combined with a mod b one;
   - a start with two non-equivalent frequencies.
   Every best point of these families is the (R)-twist itself or an exact equivalent of it. Largest E_F reached:
   b = 29: 0.950 (|S| = 1), 0.911 (|S| = 2), 0.861 (|S| = 3, from the twist start only, no maximisation by me); b = 37: 0.981 (|S| = 1), 0.924 (|S| = 2); all from the (R)-twist followed by alternating maximisation.
3. **"Exactly the (R)-twists"**: true to the precision measured in the cells I ran, but not shown by the author for
   every cell. The author's `structure` line gives only the minimum fit over free positions. In every |S| ≤ 3 cell that
   minimum sits at position 0, the square's units digit, whose off-residue values are free, so the line says nothing
   about the other positions. The per-position check (`twistfit.py`) covers only the four surviving dumps. In my runs
   every free position except position 0 has fit |mean_d f_j(d)·conj(f_j^start(d))| ≥ 0.999 after maximisation
   (b = 29: S = {3}, c = 1; S = {2, 3}, c = (1, 1); S = {3, 2}, c = (14, 4). b = 37: S = {4}, c = 31; S = {3, 4}, c = (1, 1), where the top cube digit has 0.9986, a digit with restricted range) [comp]. Suggested wording: "the maximisers found are the (R)-twists (one common a), to within the
   null-gain refinement; checked position by position in [cells]".
4. **"Null result" is right** in the rule's sense. The record must say what was tried and that it says nothing where H1
   has content (sentences below).
5. **Omissions are unlikely to matter** [J]. |S| = 3 at b = 37 and 53 would be uninformative. The best twist start
   there, about 0.95³·Φ (≈ 0.016 at b = 37 for c = 1), is near or below the random-start floor of the first search
   (0.018 at b = 37). The "cube" and "ext" restrictions cannot carry the full twist. Other families might matter in
   principle, but the ones I tried all collapse to (R).

## Details

**Φ** (`phi.py`, `phi2.py`, pure Python on ivory under the wrapper, seconds, load 0.8). F is computed independently of
`opt2.c`: a β-grid with step 1/(64b) on [0, 1), then golden-section refinement around the 12 best grid points. Every
one of the 28 Φ values of the author's table agrees, and so does every E_F printed there (`phi.out`) [comp].

**Families of free factors tried** (`ref2.c` mode `hist`, exact by histograms of the free digit sums weighted by the
flat product; `runA.log`) [comp]. Each row gives the best value of one family. Nine configurations at b = 29
(exhaustive), five at b = 37 (own sample, seed 37).

| family | result |
|---|---|
| (R)-twist e(a·d/(b − 1)), a scanned | the author's twist start values, to all printed digits, at b = 29 |
| common real β at every free position (grid 1/(64(b − 1)), refined) | optimum at β = a/(b − 1) to within 5·10⁻⁴/(b − 1); value higher by at most 1.2·10⁻⁶ (the fit of one extra real parameter) |
| a/(b − 1) + h/b (character mod b − 1 times character mod b) | best h = 0 in every configuration |
| β₁ on the square digits, β₂ on the cube digits (grid 1/(8(b − 1)) each) | best value equal to the (R)-twist's to all digits; the best (β₁, β₂) differ by 1/4 or 1/2 (b = 29) or 1/4 (b = 37), which is an exact equivalence on A_b |

Why the two-frequency family collapses [proved]. Σ_(square digits) ≡ n² mod 4 when 4 | b − 1, since the digit sum is
≡ the number mod b − 1. On A_b, n²(n + 1) ≡ b(b − 1)/2 ≡ 2 mod 4 for b = 29 and b = 37. That forces n ≡ 1 mod 4, so
n² ≡ 1 mod 4. Hence e(Σ_sq/4) is a constant on A_b, and shifting β₁ by 1/4 or 1/2 changes only the phase. A start with
genuinely different frequencies ((β₁, β₂) = (0.25, 15/28) at b = 29, difference −2/7; (0.25, 21/36) at b = 37, difference −1/3) ends at
0.1849 and 0.1642: near the plain value, far below the twist (`runB.log`).

**Alternating maximisation** (40 sweeps, the first pass's stop rule; `runB.log`). It moves the (R)-twist only by the
null overfit, at most 7·10⁻⁴ at |S| = 2. Both the common-real-β start and the twist start end at the same value
(0.2961409; 0.0884967).

**What I did not check.** I did not run C3 myself or read `opt2.c` beyond Fq and the structure line. I did not cover
b = 53 at all: my generator cannot form n³ in 128 bits there, so nothing of the author's b = 53 rows except Φ is
re-measured. I did not maximise at |S| = 3, and I ran no |S| = 4 cells. I did not run families beyond the four above,
for example factors tied to n mod (b + 1) through the alternating digit sum. Those are not constant on A_b, and I
judge them unpromising [J].

## For the record (suggested)

"Q5 rerun (2026-12-23, refereed): on all of A_29 and on samples of A_37, A_53, with one to three middle quadratic digit
phases, the best products of single-digit factors found are the relation-(R) twists e(a·d/(b − 1)) plus the null
overfit. They stay below H1's in-model ceiling ∏ F(φ_i), with a margin of at least 5 % at b = 29 and 2 % at
b = 37, 53, and further families (a common real frequency, separate frequencies on square and cube, characters mod b;
tried at b = 29, 37) gave nothing more. This is no evidence about H1 where it has content (c\*L flat positions, saving e^(−Kb), b → ∞), and
the margin is a statement about the twist family only, not a bound on all products."

Repairs to the author's wording. (a) "exactly the relation-(R) twists" should become "the (R)-twists to within the
null-gain refinement, checked position by position in [the cells listed in item 3]". (b) Item 1 of the author's
verdict says "in every informative cell"; it should say "in every cell run (|S| ≤ 3 at b = 29, |S| ≤ 2 at b = 37, 53)".

## Rules

Followed: the busy count was read in a separate call before each M4 launch (4, 4, 4). There was one process at a time
on the M4, detached with `nohup` and a recorded PID. There was no `sleep`, no waiting loop, nothing under `/tmp`, and
ivory Python ran only inside the wrapper. All times are from `date -u`. Not followed: none that I know of. End state
(16:55 UTC): no process of mine on the M4 or on ivory. The binary was removed on the M4; only source, scripts and logs
are left in `~/claude/exq-q5ref/rerun/`. My program keeps all data in memory, so there were no data files to delete.
