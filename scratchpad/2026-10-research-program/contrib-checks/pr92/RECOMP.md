# PR 92 (`contrib/lumen/unit-list/`, C12.64): third recomputation of the ledger

Written 2026-12-20 02:45 UTC (`date -u`). Independent program derived from `PROOF.md` (with TL §§1–3, 5 and
spaced-lifts (13) for the forms it cites). No contributed program was run, copied or opened; referee A's code was
not opened; `CHECK-A.md` was read only after the numbers below were final. Files: `contrib-checks/pr92/R/`
(`rig.py` rigorous primitives, `rowdp.c` row DP, `test_dp.py` DP control, `ledger.py` the ledger, `sweep.py` the
same with M as a parameter, logs `run45.log`, `run.log`, `sweep_*.log`, numbers `ledger_out.json`). Run on eventeo
in `~/research/recomp-pr92/`, one process, `nice -n 15`.

## Verdict

**THE LEDGER HOLDS.** Every inequality of §§4–6 holds in rigorous arithmetic at M = 16,000,000, and every table of
the text is reproduced: same caps, same D sequence, same pair counts, same resultant bounds, 865 phase cases.
Tightest case: §6, line (L,N) = (1,6), r = 1, u₀ = 0, ratio in **[0.97501282311, 0.97501282312]** (claimed ≤ .975107).

## Arithmetic

Exact rationals rounded outward to the grid 10⁻³⁰ after each step; π by Machin with alternating partial sums;
|sin πq| upper bounds by reduction to [0, 1/2], the upper π, value 1 when the argument may reach π/2, and a
17-term alternating Taylor sum with directed rounding; square, fourth and sixth roots by integer roots or
bisection; no floating-point value enters any decision. Row maxima are an exact integer DP (last two chosen
positions, prefix maxima) on weights x_j rounded up at 10⁻¹⁵; it agrees with subset enumeration on 300 random
instances that test all triples, not only consecutive ones. The accumulated rounding is below 10⁻¹⁸, so the interval
above is that of the ledger's own expression; the heights (mesh 10⁻¹², step 1.03, stop at Mt⁴ ≥ I² + J²) are the text's.

## What was computed (case list)

- Constants: u, H₁, K (as in §7), C = S(w+u−wY₀) + axis tails (axis condition 18/√M + b₀ ≤ S checked), §3 tails.
- §4: three row boxes (B = 1, 8, 20; polynomial test B²|i|³+|j|³ > Mt²; no D), surcharges for N′ = 1, 4, then
  condition (4) over all coprime L, N ≤ 64 (with the L, N > 64 discard checked), the resultant bound, and the two
  coprime-to-10 caps.
- §5: O for t₀ ≥ 21, then passes with W = min(box(D) + tails, determinant(D)) until D repeats.
- §6: every (L,N) of the final §5 list, every r up to its cap except r = 1 for L = 1, N ≤ 5, every reduced u₀:
  **865 cases**, the contributor's number; per case C + determinant(D on the menu 10, 18, 36, 60) + the line sum
  k = 0…24, j = −80…80 (rates (10), zero handling for c = 1, 2, 3, coherence charge over q with
  100 (64) < rq ≤ 1500) + both tails, divided by w a².

## Results (millionths; mine are upper bounds, claimed in parentheses)

- C 6602 (≤ 6603); tails 843 (≤ 845); surcharges 980, 991 (≤ 1000); O 11666 (≥ 11666), 15937 (≥ 15937).
- §4: B = 1: W 2164 (2166), μ 2901 (2898), bound 33,858 (=), 33 pairs; B = 8: W 2788 (2790), μ 2277 (2274),
  101,400 (=); B = 20: W 3397 (3400), μ 1667 (1665), 360,900 (=). All < M. Caps coprime to 10: **231, 159** (=).
- §5: W 5645 / 3394 / 2195 / 1747 / 1574 (5648 / 3396 / 2198 / 1750 / 1577); μ 3691 / 5942 / 7141 / 7588 / 7761;
  D 288 / 108 / 72 / 60 / 60 (=); pairs 18 / 14 / 12 / 12 / 12 (=). Final caps L = 1, N = 1…10:
  36, 26, 20, 14, 10, 7, 5, 3, 2, 1; (2,1): 2; (2,3): 1 (all =).
- §6 worst per line: (1,1) 890173 (34,15), (1,2) 672396 (26,9; text names 26,1 at 673437), (1,3) 593296 (20,9),
  (1,4) 902178 (11,6), (1,5) 523854 (10,7), (1,6) 975013 (1,0), (1,7) 899555, (1,8) 817101, (1,9) 831044,
  (1,10) 657836, (2,1) 402297 (2,1), (2,3) 400685 (1,0). Case counts per line as in the text.
- Five tightest: (1,6) r=1 u₀=0 .975012823; (1,4) 11,6 .902177516; (1,4) 12,7 .901750113; (1,7) 1,0 .899554347;
  (1,4) 10,7 .893072305.

No case fails and none is undecided.

## Where the ledger first fails in m

Same program at square M (caps and D recomputed; D menu extended by the exact value when needed): holds at
15,210,000 (1,165 cases, worst .985271) and 14,440,000 (1,407 cases, worst .996068); **fails at 13,690,000**
(worst 1.007450, again (1,6), r = 1, u₀ = 0). Below about 15.5·10⁶ the rounded surcharge .001 no longer covers
the c = 2 surcharge (1.0035·10⁻³ at 15,210,000), and the cube caps grow (273/193 at 15,210,000), so the stated
numbers are specific to M = 16,000,000.

## Not done

The written steps (only the computation was redone); `Spacing.lean`; the contributor's sampled controls; no
optimisation of the discretisation.

## Against the first recomputation

Read after the above was final. Agreement everywhere: C 6601, tails 842, W and μ of §4 and §5 to within one
millionth (truncated vs my rounded-up values), identical caps, D sequence, pair counts, resultant bounds, case
counts, worst cases per line (including 26,9 for (1,2)), and worst ratio [0.975012, 0.975013] on the same case.
Their failure point (holds at 14,200,000, fails at 14,100,000) is consistent with my bracket (holds at
14,440,000, fails at 13,690,000), and so is their surcharge remark. No difference found.

Nothing of mine is left running on eventeo or ivory.
