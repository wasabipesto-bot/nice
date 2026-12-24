# REFEREE-P4-TBA: referee report on `W3/P4-TBA.md` (Lemma AC, Lemma ME, Theorem U4, Corollary U4, Proposition 5.1, Theorem TBA)

*Independent referee of this program, working alone. Working files: `W3/pa-ref/`. Labels: **[V]** verified by me
(re-derived line by line or recomputed by my own program), **[R]** read and found plausible but not re-derived,
**[N]** not covered.*

## State and next step

- **State at 05:35 UTC (2026-12-24):** nothing of mine runs anywhere; no PID to record. First reading pass of
  sections 2-5 finished, line by line, against the record's statements and their referees' verdicts.
- **Findings so far (reading only; programs not yet run):**
  1. Lemma AC, AC': every step follows; exponents re-derived by hand, agree with the text.
  2. Lemma ME (a)-(d), Proposition X', marks (psi1)-(psi4): every step follows.
  3. Theorem U4, Steps 0-5: follow, with ONE omitted hypothesis: (S4) does not imply mu* > 0, and the proof needs
     mu* > 0 (Step 2, Lemma W (c)) and K*F*P_b <= 2 (Step 3 (d)); both hold in Corollary U4's regime. Repair: add
     "mu* >= eps/3" to (S4) (then K*F*P_b <= 1 + eps/(3 mu*) <= 2 by (v)). Corollary U4 is not affected.
  4. Section 5.3: **(S5) as stated is false for small q**: its clause rho2' <= rho2 fails for every
     q < ceil(2/delta) whatever b is (rho2 = 2q + ceil(q/ln b) + 9, rho2' = 2 ceil(2/delta) + 10), so "True for
     b >= b6(delta)" is wrong and Theorem TBA as written does not cover 1 <= q < ceil(2/delta). Repair (small):
     replace the clause by its two uses, "4 + 1.3(1 + 2 rho2') ln b <= b" and "kappa_kmax + rho2' + 5 <= L/3",
     both true for b >= b6(delta). With that the proof of Theorem TBA goes through for every q >= 1.
  5. Record statements: `invTop`, `linear_sum_bound`, Lemma G, Lemma W, Lemma TOP (i), Lemma TOP-k, Lemma B,
     Proposition X (proof), D4.1, D4.2, D4.5, (F2), (F7), (F8), Corollary B1 are used as stated and each has a
     "proved"/"sound"/"correct" verdict of its referee or checker (`W2/REFEREE-P4.md`, `W2/REFEREE-P4T2.md`,
     `PUSH24/E/CHECK.md`, `LEANC/weyl-top/AUDIT.md`). Nothing found used more strongly than stated.
- **05:39 UTC: `chain.py` done** (results in the section "Computations" below; outputs `W3/pa-ref/chain_out_ABC.txt`,
  `chain_out_D.txt`; three runs on ivory, 0.02 s, 4.7 s, 0.8 s, load 0.16-0.27 read first).
- M4 run 1 (`ac_test.py`): PID 6390, started 05:41:38 UTC, ended by itself before 05:44:33 UTC (checked once); output
  copied to `W3/pa-ref/ac_test_out.txt`. **Its rule returned FAIL; the rule, not the lemma, was at fault** (details in
  section C2 below, to be written): the cost has no constant (phases with delta near 1 and Q = 2 "fail"), and
  at X = 128, 256 sums with delta 0.1-0.25 are within a factor 3 of sqrt(X), where Dirichlet's theorem alone gives
  the joint denominator. A second test with a rule fixed before its run: `ac_test2.py`.
- **RUNNING on the M4** (`~/claude/w3-paref/`): PID 6523 (a `sh -c` that runs `ac_test2.py` and then `me_ref.py`, one
  after the other, each `nice -n 19 python3 -I`, outputs `ac_test2_out.txt`, `me_ref_out.txt`), started 05:46:20 UTC
  (2026-12-24; busy count read before in its own call: 1). Expected length about two minutes; I come back once.
- **Next step:** read both outputs; write C2, C3; then read the author's `W3/pa/me_test.py`; then the verdict table.

## Verdicts (filled as the checks finish)

(nothing finished yet)

## Computations (my programs, `W3/pa-ref/`)

### C1. Exponent and constant chains [C, `chain.py`, exact integers / 90-digit decimals]

- **Lemma AC** from the Lean exponents (31, 10, 74, 26), (6, 2, 16, 6): delta_2 >= 2^-79 delta^27; Q' <= 2^164 delta^-54;
  B_0 = 2^226 delta^-74; B_3 = 2^269 delta^-90; B_2 = 2^554 delta^-182; pieces of stage 3 <= 2^558 delta^-182 (558 is
  the least exponent); B_1 = 2^785 delta^-257; B' = 2^786 delta^-257 >= B_1 + 2B_2 + 9B_3; f >= d in Remark (M) and
  f_i >= i in AC'; the three "trivial" cases. **All equal to the text.** b >= 2^100: B_0 <= b^(74d+3), B' <= b^(257d+8)
  (3 = ceil(226/100), 8 = ceil(786/100)).
- **G_1**: 74d + 3 (B_0) + 1 (3r <= b) + 1 + 2 rho_2 (N) + omega + 1 = omega + 74d + 2 rho_2 + 6. Equal to the text.
- **Sizes of 4.4** at q = b^(1/3-delta) (three samples): d/q = 28.17, kappa_B/q = 7239, G_1/q = 2088, gamma/q = 4177,
  kappa_0/q = 9328, nu_0/q = 14479, W_Q/q = 4206, lambda/(q log2 b) = 16830; the three bounds "K' <= ...", "d <= ...",
  "G_1 <= ..." hold (ratios 0.9999, 0.995, 0.995). The text's "about 9,400q", "14,600q", "4200q" are right.
- **(S4) and the constant 7.** With Theorem U4's explicit right side: for delta = 0.30, 0.25 everything holds from
  b = 2^100; for delta <= 0.2 the binding condition is (vi) gamma x <= b^-delta, i.e. b^(delta/2) >= 4177, and
  (S4) holds for every q on a grid of [1, b^(1/3-delta)] from **log2 b = 24.07/delta** on (120.3, 240.7, 481.5,
  1205, 2407 for delta = 0.2, 0.1, 0.05, 0.02, 0.01), and at 1.1x, 1.5x, 2x, 4x, 10x that. So **b_5(delta) is about
  10^(7.25/delta)** for the upper bound (the text says "at least 10^(10/delta)" and "b^(delta/2) large against 10^5":
  an over-estimate, harmless). (ratio - 1)/eps at the threshold: 2.35-2.67 (prime b, pi <= 3/b), 3.35-3.67 (composite
  b with the two omega conditions at equality); limit for b -> infinity: **2.343 (prime), 3.343 (composite)**
  = 1/3 (K) + 1 (q/R_b) + 1.01 (leading digit of n^2) [+ 1 (S_B)]. The text's accounting 4.35 uses 2 for S_B. **The
  constant 7 holds**, also "prime b: <= 1 + 2.5 eps".
- **Omitted hypothesis in (S4)** [C]: parameter sets with (S4)(i)-(vii) all true and mu* < 0 exist (12 found on a
  small grid; e.g. log2 b = 10^14, delta = 2.41*10^-13, q = b^(1/3-delta): mu* = -1.45). There Theorem U4's right
  side is not what the proof gives. They are far below b_5(delta) in the sense of 4.4, so Corollary U4 is not touched.
- **Section 5.3**: r*, d', rho_2', g_0, D_0, D_2 for delta = 0.3, 0.2, 0.1, 0.05: (10, 34, 24, 51, 8749, 9259),
  (13, 43, 30, 63, 11062, 11881), (23, 73, 50, 103, 18772, 21141), (43, 133, 90, 183, 34192, 42061);
  (delta/2)(r* - 2) >= 1 + delta/2 (equality when 2/delta is an integer); 2r* - rho_2' = -4, 3r* - d' = -4.
  **The clause rho_2' <= rho_2 of (S5) fails for q = 1..6, 1..9, 1..19, 1..39** at these delta, for every b.
  With the clause replaced as in the repair, (S5), Theta_1 inside top_0 and deeper than D_2, Sigma_0 <= 4.4/b and
  the final 5/b hold from log2 b = 1090, 2110, 7657, 30813 (delta^3 ln b = 20.4, 11.7, 5.3, 2.7), and at 1.1x, 2x,
  10x that; the bound b*Pr(E and digit)/P_b there is 4.12. Main term at the limits of (S5): 4.246 (text 4.3);
  5/0.9 = 5.56 < 6. **The constants 4.4, 5 and C_A = 6 hold.** Proposition 5.1: limit 2.01 <= 3.
