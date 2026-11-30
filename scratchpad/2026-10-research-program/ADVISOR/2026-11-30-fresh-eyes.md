# Outside consultation, 2026-11-30: fresh eyes on the two-missing deficit and on new directions

## Model, and why

- **Benchmarks looked up 2026-11-30 04:25 UTC** (aggregator pages, inconsistent snapshots; the official boards were
  not read): FrontierMath v2 tiers 1–3: Claude Fable 5.2 95.1 %, GPT-6 Astra and GPT-6.1 Sol 93.7 %, Gemini 4 Neon
  and Carbon about 91 %; tier 4: Fable 5.2, GPT-6.2 Astra and GPT-6.1 Sol all listed at 100 %. Artificial Analysis
  index (27 November listing): Fable 5.2 64.8, GPT-6.2 Astra 62.2, Gemini 4 Neon 61.5. LiveBench: Fable 5.2 and
  GPT-6.2 Astra tied at 84.9 on one listing, Gemini 4 Neon first on another version.
- **Chosen: `openai/gpt-6.2-astra`** through OpenRouter ($8 / $40 per million tokens), the best non-Anthropic model
  on the research-mathematics sets; reasoning effort high; output capped at 30,000 tokens. Gemini 4 Neon is the
  next choice and the natural second opinion (a different lab again).
- **Cost: $0.39** (1957 tokens in, 9260 out, of which 7888 reasoning; 298 s). Key
  balance before: $9.41 of a $50 limit.
- Sent: the mathematics and the state of the search only (`2026-11-30-fresh-eyes.prompt.txt`); nothing about the
  user, the machines or unpublished code. Raw response: `2026-11-30-fresh-eyes.astra.json`.

## My reading (the director), point by point

| what it said | my check | verdict |
|---|---|---|
| The d ≥ 3 ratios are "close to one, not consistent with one": d = 5 is off by about 15 Poisson standard deviations | right: 52,904,966 against 53,012,410 is −14.7 σ (ratio 0.998) | accepted: the model is good to 0.2 %, not exact |
| The contrast between bases with and without admissible residues (0.846 against 0.971) is only 1.4 σ | right (standard error 0.096 on the log ratio) | accepted: no mechanism has to switch on with R_b |
| **Hypothesis 1: the fourth low-digit pair of (n², n³) lies on a line as the fourth digit of n varies, not two independent draws** | the earlier tables already hold the model with four low digits exact (`L8/data/models.csv`, column `E_M1_4`): at d = 2 it predicts 598.3 against 598.6 for three digits (ratio 0.998–1.000 in every base group), and nothing changes at d = 3 | **killed the same hour**: the fourth pair explains 0.05 % |
| Hypothesis 2: the model conditions on the combined digit sum and loses the split between the two powers (each power's digit sum is fixed by n separately) | not in the model (it conditions on n² + n³ only). An exact computation exists (a dynamic programme over symbols with both residues) | **open, cheap: REP.1.** Its prior is low (its own words, and mine: subset sums mix) |
| Hypothesis 3: the product of marginals misstates how many n share a leading-digit interval, a low suffix and a residue | the earlier model takes the low and leading digits jointly from the real numbers; only the residue class is multiplied in, and it is independent of the low digits by the Chinese remainder theorem | low; folded into REP.1's exact joint model |
| How to call it noise: freeze the model first; require it to predict the shortfall and the composition of the 512 without spoiling d = 3; otherwise report a simulated maximum-residual p-value over the bins and splits that were inspected | sound, and it is what the earlier test lacked | **adopted as REP's stop rule** |
| **A work-reduction idea: a replicated signature join** (assign each bottom to a short signature of its digits; per signature keep a packed list of only the tops compatible with it; replication across lists; an oracle that skips words in the original packing does not bound it) | the pairing studies of 11-17 and 11-20 measured orders, keys, hybrids and skips in one packing; neither file names replication or repacking. My first estimate: 8-digit signatures leave 4 % of the other side, so the pair term could fall 5–20 times if groups of 10 or more share a signature; inside one job the tops share only 2–4 leading output digits, which would cap it near ×2 | **a lead with its own one-day kill test (SIG in the ledger)**; its own survival estimate is 10 % |
| A loophole in "every certificate is a node of the top tree or the bottom tree": a joint two-end certificate. Base 64, n = 64⁵·H + 64³·x + 19: digit 5 of n² is 38·H mod 64 for every x | verified numerically on 2,000 random (H, x). It needs zeros in the low digits so that the cross terms vanish | accepted as a correction to the wording of the closed argument (certificates from contiguous ends are not the only ones); whether such patterns are frequent enough to matter is a counting question (a rider on REP/SIG, low priority) |

## The answer, verbatim

Two premises are too strong. The \(d\ge3\) ratios are close to one, not statistically consistent with one throughout: at \(d=5\) the discrepancy is about 15 Poisson standard deviations. And the evidence for an **\(R_b\)-specific** deficit is weak: the contrast \(\log(0.846/0.971)\) has standard error about \(\sqrt{1/356+1/156}=0.096\), only a \(1.4\sigma\) effect. I would not require a mechanism to switch on at \(R_b>0\).

### A. Deficit

I rank post-selection noise on top of a slightly imperfect model first. Among real mechanisms I would test these, in order:

1. **The fourth low-digit pair is a line, not two draws.** Given \(u=n\bmod b^3\), the pair is
   \[
   \big(\lfloor u^2/b^3\rfloor+2ut,\ \lfloor u^3/b^3\rfloor+3u^2t\big)\pmod b,
   \quad t=0,\ldots,b-1.
   \]
   The prediction is quantitative: weight each point by the old model’s number of \(d=2\) completions, and replace the average over the square by the average over the line. Do this also at \(d=3\); a 10% correction there kills the explanation. The informative mark in the 512 cases is **not** whether the pair lies on the line (tautological), but the frequency of suffix classes, e.g. by \(\gcd(6u,b)\), for which the line loses the most completion weight. This mechanism need not track \(R_b\); it should track the factorization of **\(b\)**. Enumeration through \(b^4\) at base 50 is cheap.

2. **Conditioning on the combined digit sum loses the split.** If the DP already imposes the two power sums separately, strike this one. Otherwise draw from the old model conditional on \(d\), retaining the latent residue \(r=n\bmod(b-1)\). Reweight by the indicator that the square’s digit sum is \(r^2\bmod(b-1)\), divided by its probability under the same end conditions and total-sum condition *without* fixing \(d\). That gives the predicted correction, not a fitted suppression coefficient. Stratify by total digit-sum displacement from pandigital, \(\Delta\bmod(b-1)\): an explanation specifically involving the nice-admitting roots should lose substantial mass at \(\Delta=0\). Check first whether that stratum even contains 65 expected cases in the \(R_b>0\) pool, the approximate shortfall there. My prior is low: a random allocation of nearly distinct digits to the two powers should mix the partial sum quite well.

3. **Product-of-marginals error in the certified ends.** For each joint leading-digit interval \(I\), low suffix \(u\), and residue \(r\), the correct exposure is the count of one CRT progression in \(I\), computable by two floors. Use the actual searched intervals, including the partial base. Substitute those exposures for the product weights without changing the completion model. Prediction: the correction is concentrated where \(|I|/[b^3(b-1)]\) is small, hence predominantly at smaller bases for one leading digit. The 35–44 result argues against this already. Increasing the number of leading digits while still multiplying marginals is not this test.

For a noise decision, freeze these models before comparing marked counts. Require one to predict **both** a material absolute shortfall and the conditional composition of the 512, without spoiling \(d=3\). Otherwise I would treat the deficit as noise for forecasting \(\lambda_b\), and report a simulated maximum-residual \(p\)-value over the bins and splits originally inspected, not the nominal single-bin value. The existing counts cannot independently confirm the discovery.

### B. One work-reduction experiment

**Replicated signature join, not skipping packed words.** Assign each bottom mask to one of a dictionary of eight-digit signatures contained in it; for signature \(S\), build a fresh packed list of just the compatible tops \(A\) with \(A\cap S=\varnothing\), allowing replication across lists. Test only the residual bottom mask against this list: a random weight-18 top passes a fixed signature with probability \(\binom{46}{8}/\binom{64}{8}\approx0.06\). The opportunity is to amortize repacking over many bottoms sharing a signature; it requires no new digit certificate, and an oracle that skips words in the *original* packing does not bound it.

**One-day kill test:** on actual residue/overlap buckets, greedily mine frequent eight-subsets from sampled bottoms, peeling assigned bottoms and sending leftovers to the old join. With \(m_S\) assigned bottoms and \(a_S\) compatible tops, price the residual word tests as \(\sum_S m_S\lceil a_S/64\rceil\), weighted by residual mask length; then charge separately for constructing the lists and for leftovers. Kill it if even free list construction misses \(10\times\), or measured construction bandwidth eats the margin. **Survival probability: 10%.** Small buckets and poor signature reuse are the likely killers; the single-signature selectivity alone is not a speedup estimate.

### C. Specific loophole

The “every certificate is an end-tree node” proof confuses a sufficient representation for a digit with a necessary information set. In base 64 take
\[
n=64^5 H+64^3 x+19,\qquad 0\le x<64.
\]
Digit 5 (units numbered 0) of \(n^2\) is **\(38H\bmod64\) for every \(x\)**: modulo \(64^6\) the other terms are \(361+38x\,64^3<64^5\). Neither the top interval alone nor the three-digit suffix alone certifies it. Even the six low output digits for suffix 19 are distinct.

The loophole is a *joint* two-end certificate: the unknown gap moves the square along a short modular progression that misses a digit boundary. This refutes the claimed necessity, not the measured search cost; such favorable slopes could easily be too rare to matter.

## The prompt, verbatim

You are being consulted as an outside research partner on a computational number theory search. I want a fresh, critical pair of eyes, not encouragement. Be concrete and brief; no generic advice. If you think a premise below is wrong, say so first.

## The problem

For a base b, call n "nice" if the base-b digits of n^2 followed by the base-b digits of n^3 use every digit 0..b-1 exactly once (so the two together have exactly b digits). Example: base 10, n = 69: 69^2 = 4761, 69^3 = 328509. No other nice number is known in any base. Every base up to 60 has been searched exhaustively (a few by proof-checked computation); base 62 is half done; bases 64 and 65 are next.

Facts:
- n has L ~ b/5 digits, n^2 about 2b/5, n^3 about 3b/5. The n with the right total length form one interval per base, of size N_b ~ b^(b/5) up to a constant; bases b = 1 mod 5 have none.
- Digit sum: a pandigital string has digit sum b(b-1)/2, so n^2 + n^3 = b(b-1)/2 (mod b-1). Let R_b be the number of residues n mod (b-1) satisfying this. R_b = 0 exactly when b = 3 mod 4 (no nice number possible); R_64 = 8, R_65 = 1.
- Heuristic expected count per base: lambda_b = N_b * (b!/b^b) * R_b * (low-digit factor) * (leading-digit factor), where the low-digit factor is exact (the fraction of residues n mod b^3 whose three lowest digits of n^2 and of n^3 are six distinct digits, relative to independent uniform digits; 0.8-1.0) and the leading-digit factor comes from the real joint distribution of the top digit of n^2 and of n^3 (0.86-1.06). lambda_64 = 8.5e-4, lambda_65 = 3.2e-4; the running total passes 1 between bases 110 and 120. So a second nice number almost surely exists but is far beyond exhaustive search: the work grows like N_b.

## How the search works today

- The lowest k digits of n fix the lowest k digits of n^2 and of n^3. A prefix of n (an interval) fixes ("certifies") the leading digits of n^2 and n^3 that are constant on the interval. Nothing else is known to fix a digit before n is complete: fixing all of n's digits from the two ends certifies only about 40 % of the b output digits; the other 60 % (the middle of n^2 and of n^3) depend on every digit of n.
- The search is a meet-in-the-middle join: enumerate top prefixes and bottom suffixes with their certified digit sets as bit masks (popcounts about 17-20 of 64), and pair those that are disjoint and in a compatible residue class mod b-1 (an orthogonal-vectors problem at dimension b); survivors get the full digit test. At base 64: 4.8e21 admissible n, about 1.7e19 pair tests, 1.3e16 survivors, about 56 days of one fast GPU. Base 65 costs about three times that. Base 68 is about 19 times worse per unit of expected yield than base 65. So bases 64 and 65 are the realistic horizon: about 0.12 % total chance of a find.

## What has been tried and closed (please do not re-propose these without a new angle)

1. "Below exhaustive": every certificate available before n is complete is a node of the top-digit tree or the bottom-digit tree (argued as a proof: a digit of n^2 at position p is a function of n^2 mod b^(p+1) or of n^2 to relative precision, and each is an end of n). Middle digits measured to behave as random functions of all digits of n. Prescribing middle digits and solving for n loses by a counting identity. Exact-cover, SAT/CP and inclusion-exclusion formulations were no better; counting without visiting (Ryser/Fourier-type identities) needs about 2^64 exactly cancelling counts.
2. Construction instead of search: n with periodic digits makes n^2 with no repeated digit at all (understood: arithmetic runs of digits), but the cube's digits are independent of that; the best structured families at bases 100-160 still miss 22 % of digits; carry-free forms run into an elliptic-curve digit-sum identity; sparse (few nonzero digit) n cannot be pandigital.
3. The pairing step: bit-sliced, 64 tops per machine word; exact counts show no ordering or skip test beats it by more than x1.18; a perfect oracle skip would give x2.
4. Extra modular filters (mod b+1, b^r+1), Hall-type matching cuts on the remaining digits: no gain.

## An unexplained measurement

Exhaustive data exist for bases 12-49 (and 24 % of base 50): for every n, K = number of distinct digits in n^2||n^3, d = b - K = number of missing digits. Model = (three lowest digits of each power exact, by enumeration of n mod b^3) x (digit-sum class of n mod b-1, exact dynamic programme over strings conditioned on their digit sum) x (top digit of each power from the real numbers); all other digits independent uniform. Pooled over bases 12-50, observed / model:

  d = 6: 1.094e9 / 1.096e9  (1.00)
  d = 5: 5.290e7 / 5.301e7  (1.00)
  d = 4: 1,767,568 / 1,770,168 (1.00)
  d = 3: 39,150 / 39,368 (0.99 [0.98-1.00])
  d = 2: 512 / 582 (0.88 [0.81-0.96])
  d = 1: 7 / 5.7
  d = 0: 0 / 0.05

The d = 2 deficit is uniform across bases (chi-square 30 on 31 d.f.). Split by whether a nice number is possible at all: bases with R_b > 0: 356 observed, ratio 0.846; bases with R_b = 0 (b = 3 mod 4): 156 observed, ratio 0.971. By base group: 12-24: 0.877 (79 numbers); 25-34: 0.860 (105); 35-44: 0.820 (165); 45-50: 0.969 (163). Caveat: the d = 2 bin was first singled out post hoc on most of the same data, so it may be a 3-sigma fluctuation. Fixing the top three digits of each power instead of one does not change it (569 expected instead of 582). Getting more d = 2 data by brute force is out of reach (each further base costs more than all previous ones together). The list of the 512 numbers themselves (with their digits) is available.

## What I am asking

A. The d = 2 deficit. Give your ranked hypotheses for a real mechanism that leaves d >= 3 at 1.00 but removes about 12-15 % at d = 2 in the bases where R_b > 0 (and little where R_b = 0). For each: the precise prediction, and a test that uses only the 512 listed numbers, the exact per-base counts at each d, or cheap computation (exact enumeration at bases up to about 30, or a sharper model). Also say how you would decide it is noise.

B. New directions. Propose up to five research directions, not in the closed list, that could (i) change what is reachable (find a nice number at some base, even a large one, without exhausting it) or (ii) cut the exhaustive work at bases 64-65 by an order of magnitude, or (iii) prove something new and non-trivial (existence, or non-existence in a family of bases). For each: the idea in three sentences, why it might evade obstruction 1 above, the first experiment that would kill it in under a day of CPU, and your honest probability that it survives that experiment.

C. Attack my premises. Which statement in "tried and closed" do you find least convincing as stated, and what is the specific loophole?

Answer in at most about 1,200 words, ranked, with formulas where they make a prediction precise.

