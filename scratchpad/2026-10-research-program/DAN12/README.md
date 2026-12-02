# DAN12: the twelve "niceness conjectures" as a standing set of subproblems

**Direction (the user, 2026-11-30, verbatim in `DECIDED.md`):** "Keep this on your radar as a good set of
high-quality subproblems to approach from different angles or with advisors."

Source: danstoyell/nice_numbers_research, `conjectures/README.md` and, since 2026-12-01, `conjectures/lean/` (clone at `7eb2feab` in
`../../2026-11-external/dan-1130/`; my review: `../../2026-11-external/dan-1130-REVIEW.md`). Check the repository
for new commits at each weekly literature sweep and re-clone when it has moved.

How this table is used: when no deep line is open, or one closes, take the next row that has an untried angle.
Each attempt gets a kill criterion before it starts, one line here when it ends (what was tried, by whom, the
verdict, where the evidence is), and its numbers in `EXPERIMENTS.md`. An outside advisor is asked one closed,
checkable question per conjecture, never "any ideas" (rules: `README.md`, "Outside models as advisors").
Nothing is sent to Dan from here: findings worth passing on go in the daily report for the user.

| # | conjecture (short) | kind | state here | angles tried | angles not yet tried |
|---|---|---|---|---|---|
| 1 | Q₀ ≥ Q₁/(m(m−1)): complete a one-swap near miss at a quarter of the fair rate, large b = 2ᵏ | existence | open; two data points: cubes (CUBE.1: hits per one-repeat near miss 0.975 of the model) and (n, n²) at base 30 (C8.1: last step 0.93 of the edge model, 2.1 σ low; every earlier step on the model). No penalty supported; a few percent not excluded; fourfold excluded in both settings | the cube analogue and the (n, n²) analogue, by count against a model frozen beforehand | base 32 for (n, n²); an arithmetic identity tying the two missing labels to n (the H4 result says statistics cannot do it) |
| 2 | list all nice numbers of base b in b^((1/2−ε)L) | algorithm | open; the wall of CEIL, BX, N5 | prescribe-and-solve for middle blocks (loses by counting); exact cover, SAT, counting identities (`LEDGER.md` N5, BX); advisor's literature answer 2026-12-01: no algorithm and no lower bound known for a sparse test on an interior block of a product (`ADVISOR/2026-12-01-middle-join.md`) | a decision or counting method that never lists pairs (hull stepping is out); structure of the lists (see #4) |
| 3 | e^(−0.85b)·\|A_b\| roots with exterior digits distinct and the middle third drawn from the leftover labels | existence | open, no attempt | none | a count at small bases as calibration (cheap from the detailed data only if the per-number digits are stored: check) |
| 4 | list the pairs passing ends + s middle cube digits in M^(2−δ) + Z | algorithm | **mis-accounted as stated** (Z ≈ 10^32 at base 100; `CUBE/conj4_accounting.txt`); **for arbitrary lists the simplest relative is Hopcroft-hard** (2026-12-01: an interval test on frac(xy/B) encodes point–line incidences, so δ > 2/3 is not to be expected without using the lists' structure; `ADVISOR/2026-12-01-middle-join.md`) | the blocks at digits s…2s−1 are the bottom tree continued (the overlap join in other words); leading digits beyond the prefix are one-dimensional ranges in y, equal work to a deeper top list; range searching does not apply to an interior block (periodic strips); counting along an interval of x by hull stepping fails at curvature of order 1 | use what the lists are: prefix-closed digit trees with certificates. Is there a join that walks both trees and prunes on the interior block's possible values over a subtree (interval arithmetic on the block mod B gives nothing until the subtree is one n; is there a p-adic or mixed bound that does)? |
| 5 | k-nice numbers exist in a fixed base for all large admissible k | existence | open, out of reach (needs Drmota–Mauduit–Rivat, problem 2) | none | none planned |
| 6 | some root covers θb digits, θ > 1 − 1/e; constructive θ = 3/4 for b = 2ᵏ | existence / construction | open | our structured families reach 78 % at bases 100–160 by search, not by proof (`LEDGER.md`, construction leads) | check whether one of those families gives a provable θ > 0.632 for infinitely many b: that would settle the weak form |
| 7 | pandigital words have no Fourier bias beyond the digit sum | proof | **closed 2026-12-02: proved in Lean 4** as his own `Niceness.conj7` (`LEAN7/pkg/`, `EXPERIMENTS.md` LEAN7.1; c₀ = 100, C = 1024), after the written proof of 2026-12-01 with (2, 87) for b ≥ 3 (`DAN12/C7/PROOF.md`); the stated corollary on residues corrected there | the swap-averaging sketch completed; numeric check of every lemma; an outside referee; a Lean formalisation rebuilt independently and replayed through the kernel checker | the open part: exponentially small error at exponential moduli for linear splits; the sharper constants are not formalised |
| 8 | (n, n²): ½ ≤ m(m−1)Q₀/(4Q₁) ≤ 2 at bases 24, 26, 30 | finite count | **settled here 2026-12-01: holds** (0.97 his, 0.972, 0.895). Base 26: Q₁ = 3,651; base 30: Q₁ = 50,820, with his Q₀ = 91 and 866 reproduced (`EXPERIMENTS.md` C8.0, C8.1; `DAN12/C8/`) | own counter (his five published bases reproduced); an edge model (low digits and leading digits of n and n² exact) frozen before the base-30 count: total right to 0.2 %, levels 1–7 within 0.6 %, every step of the ladder at the model's rate except the last, which is 2.1 σ low on 866 exact hits | base 32 on a card (3.4 × 10¹⁴ candidates) would add about 1,400 exact hits and decide whether the last step carries a penalty of a few percent |
| 9 | pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1 | finite count | **settled here 2026-11-30: holds.** 2,349 hits (97 + 1,743 + 509), ratio 1.005; one-repeat near misses 2,408 against 2,348.8 (`EXPERIMENTS.md` CUBE.1; lists `CUBE/runs/hits_b*.txt`) | own counter (validated on his bases 24 and 26), rules fixed before the count, every hit re-verified | an independent recount by his counter would make it two implementations at these bases |
| 10 | c·\|A_b\|/√b roots with exactly b/2 output digits below b/2 | proof (local limit) | open, out of reach as a proof | none | the count itself is cheap at bases ≤ 40 and would test the √b law numerically |
| 11 | collision-free endings for primes p ≡ 13 mod 20 | proof | open; of no use to the search (the bottom lists are counted exactly) | none | exact P_p at small p by enumeration is a table an advisor could fit an exponent to |
| 12 | two-run roots: only 69 | proof | open | none | none planned |

Log (newest first):
- 2026-12-02 05:50 UTC: #7 closed in Lean (`conj7_holds : Niceness.conj7`; LEAN7.1).
- 2026-12-02: his Lean statements read at `7eb2feab` (`conjectures/lean/`): `conj7` follows from C7.1 with (c₀, C) = (2, 87); `conj8` and `conj9` are true by C8.1 and CUBE.1; no mis-statement found by reading (not built). The document for him: `DAN12/FOR-DAN.md` and the Claude doc of the same content. Candidate next step: a Lean proof of `Niceness.conj7`.
- 2026-12-01 22:02 UTC: #8 settled (C8.1): holds; edge model confirmed blind on 5 million events; last step 2 σ low at base 30.
- 2026-12-01: #7 proved (C7.1), corollary corrected; #8 base 26 counted (R = 0.972) and base-30 predictions frozen (C8.0).
- 2026-12-01: advisor on #2/#4: nothing known either way in the literature; a Hopcroft-hardness reduction for the general-list interval test (checked); two of my angles shown to be restatements or wrong.
- 2026-11-30 20:35 UTC: #9 settled (CUBE.1): on the model, 1.005; a cube data point for #1.
- 2026-11-30: table opened from the review; CUBE (#9) started; #4's accounting found.
