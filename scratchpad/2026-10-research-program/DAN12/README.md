# DAN12: the twelve "niceness conjectures" as a standing set of subproblems

**Direction (the user, 2026-11-30, verbatim in `DECIDED.md`):** "Keep this on your radar as a good set of
high-quality subproblems to approach from different angles or with advisors."

Source: danstoyell/nice_numbers_research, `conjectures/README.md` (clone at `82620c52` in
`../../2026-11-external/dan-1130/`; my review: `../../2026-11-external/dan-1130-REVIEW.md`). Check the repository
for new commits at each weekly literature sweep and re-clone when it has moved.

How this table is used: when no deep line is open, or one closes, take the next row that has an untried angle.
Each attempt gets a kill criterion before it starts, one line here when it ends (what was tried, by whom, the
verdict, where the evidence is), and its numbers in `EXPERIMENTS.md`. An outside advisor is asked one closed,
checkable question per conjecture, never "any ideas" (rules: `README.md`, "Outside models as advisors").
Nothing is sent to Dan from here: findings worth passing on go in the daily report for the user.

| # | conjecture (short) | kind | state here | angles tried | angles not yet tried |
|---|---|---|---|---|---|
| 1 | Q₀ ≥ Q₁/(m(m−1)): complete a one-swap near miss at a quarter of the fair rate, large b = 2ᵏ | existence | open; one data point from cubes (CUBE.1): hits per one-repeat near miss are 0.975 against the model's 0.995, so the last repeat is repaired at the fair rate there | the cube analogue, by count | calibrate the factor on (n, n²) (his #8); look for an arithmetic identity tying the two missing labels to n (the H4 result says statistics cannot do it) |
| 2 | list all nice numbers of base b in b^((1/2−ε)L) | algorithm | open; the wall of CEIL, BX, N5 | prescribe-and-solve for middle blocks (loses by counting: one input digit buys one output digit, an end digit buys two); exact cover, SAT, counting identities (`LEDGER.md` N5, BX) | a decision or counting method that never lists pairs; ask an advisor one closed question: is there any known problem with a bilinear middle term where meet-in-the-middle was beaten, and by what structure |
| 3 | e^(−0.85b)·\|A_b\| roots with exterior digits distinct and the middle third drawn from the leftover labels | existence | open, no attempt | none | a count at small bases as calibration (cheap from the detailed data only if the per-number digits are stored: check) |
| 4 | list the pairs passing ends + s middle cube digits in M^(2−δ) + Z | algorithm | **mis-accounted as stated** (Z ≈ 10^32 at base 100; `CUBE/conj4_accounting.txt`); the proof-of-principle reading stays open | the two affine blocks (positions s…2s−1 of both powers are (2y)x + c and (3y²)x + c′ mod B): lattice enumeration is output-sensitive only down to one point per box, the same counting loss | restate with a pass test deep enough that Z < M and ask what structure the block at 2s…3s−1 (3yx² + ⌊3xy²/B + y³/B²⌋ mod B) has for fixed y: Hensel lifting solves it for a prescribed block digit by digit; is there a batch version over many y |
| 5 | k-nice numbers exist in a fixed base for all large admissible k | existence | open, out of reach (needs Drmota–Mauduit–Rivat, problem 2) | none | none planned |
| 6 | some root covers θb digits, θ > 1 − 1/e; constructive θ = 3/4 for b = 2ᵏ | existence / construction | open | our structured families reach 78 % at bases 100–160 by search, not by proof (`LEDGER.md`, construction leads) | check whether one of those families gives a provable θ > 0.632 for infinitely many b: that would settle the weak form |
| 7 | pandigital words have no Fourier bias beyond the digit sum | proof | sketch read 2026-11-30: the swap-averaging identity is exact; the pair-by-pair step needs "the unused values are a uniformly random set" (for a fixed bad set, e.g. all even digits at phase difference 1/2, every factor is 1) | reading only | an agent writes the full proof; an advisor reads it as an adversary; state precisely which moduli the stated consequence covers (M = b^j − 1 has only about s/j far phases) |
| 8 | (n, n²): ½ ≤ m(m−1)Q₀/(4Q₁) ≤ 2 at bases 24, 26, 30 | finite count | base 24 done by him (0.97); 26 and 30 open | none | **next count**: own counter checked against his base 24 (Q₀ = 60, Q₁ = 2,040) and bases 18, 20; about a day of the M4 |
| 9 | pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1 | finite count | **settled here 2026-11-30: holds.** 2,349 hits (97 + 1,743 + 509), ratio 1.005; one-repeat near misses 2,408 against 2,348.8 (`EXPERIMENTS.md` CUBE.1; lists `CUBE/runs/hits_b*.txt`) | own counter (validated on his bases 24 and 26), rules fixed before the count, every hit re-verified | an independent recount by his counter would make it two implementations at these bases |
| 10 | c·\|A_b\|/√b roots with exactly b/2 output digits below b/2 | proof (local limit) | open, out of reach as a proof | none | the count itself is cheap at bases ≤ 40 and would test the √b law numerically |
| 11 | collision-free endings for primes p ≡ 13 mod 20 | proof | open; of no use to the search (the bottom lists are counted exactly) | none | exact P_p at small p by enumeration is a table an advisor could fit an exponent to |
| 12 | two-run roots: only 69 | proof | open | none | none planned |

Log (newest first):
- 2026-11-30 20:35 UTC: #9 settled (CUBE.1): on the model, 1.005; a cube data point for #1.
- 2026-11-30: table opened from the review; CUBE (#9) started; #4's accounting found.
