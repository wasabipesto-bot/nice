# C6A, referee C: findings written before reading CHECK.md / CHECK-B.md / F6A

## Part 1 (before reading the proof body; written after reading §0 and the correction note only)

**Statement in my words.** b = 2^k, k >= 27, 4 does not divide k. A specific integer n_k (defined in §1 by explicit
arithmetic from k: block length m = mu*2^j, block count s, offsets, prefix residues T, etc.) satisfies
(i) l(n^2) + l(n^3) = b, where l = number of base-b digits (so n has L = floor((b+3)/5) digits), and
(ii) 4*D(n) >= 3b, where D(n) = |{digit values of n^2} U {digit values of n^3}| (all positions below each length).
(iii) n_k computable in poly(b) bit ops. No other quantifier: "for every k >= 27, 4 !| k", one explicit n per k.

**What would refute it.** One k >= 27 (4 !| k) where n_k is outside I_b, or D(n_k) < 3b/4; or the definition of
n_k being ill-posed (J(k) empty, s < 2, a non-divisible numerator when k even).

**Small exact cases.** k = 27 itself (b = 1.3e8: n has ~2.7e7 base-b digits, n^2/n^3 ~ 1e9 bits; big-int multiply
is feasible with gmpy/Python only slowly; Python int mult of ~1e9 bit numbers: too slow on ivory; maybe on eventeo
with care). Smaller k (9..26) where the construction exists but the claim is not made: exact D computable for
k <= ~21 cheaply; these test the digit formulas and the lemmas (not the threshold). Parameters (J(k), s, divisibility,
I_b membership via exact length formulas) can be checked for every k up to large bounds cheaply by integer arithmetic.

**Where a proof of this shape is weakest.** (a) The digit formulas: carries between blocks / columns; a claim that a
carry never propagates, proved for "generic" positions but not at block boundaries or the top/bottom ends.
(b) Counting distinct values: disjointness/injectivity claims across lanes ("lanes of one third disjoint"), the
union bound being an inclusion-exclusion that overcounts. (c) The passage from finite computation (29..41) to the
analytic regime (k >= 42): whether the analytic error bound is really valid at k = 42 (constants), and whether the
computed L(k) is the same quantity the lemmas prove D >= L for (same hypotheses checked). (d) Uniformity in k of
side conditions only checked numerically to k = 2000 (note item (1) says so).

## Part 2 (after reading PROOF.md in full; before opening CHECK.md, CHECK-B.md, check2/, checkB/, F6A/)

Written 2026-12-15 ~03:25 UTC. All code mine (c6.py, paramscan.py, smallcheck.py, gen.py, gcount.c, mylane.py,
anabound.py in this directory; copies run on eventeo in ~/research/reading-c6a-c/).

**Verdict I reach: PROVED AS STATED (k0 = 27), given the header note's corrections; no new gap.**

What I recomputed / tested:
1. My own implementation of §1 from the table (c6.py). k = 27 gives exactly the stated parameters (j = 8, m = 1280,
   s = 20234, V = 307, delta = 1785, J = 2, rho = 663). For every admissible 22 <= k <= 2000: canonical member exists
   and is unique, s >= 2, even-k numerators divisible by 3, all Lemma 3.2 side conditions (10(s+1+2c*) < 4b,
   6(v0+m+1) <= 5p, v2+m < p, v1c - 2(m-1) >= 2, o >= 0), H1a step minima (e2+66 >= s, e1+30 >= s), and the
   lengths l(n^2)+l(n^3) = b from exact integer bounds n/b^{L-3} in [c*p^2, c*p^2+b^2) (paramscan.py, no floats).
   No canonical member at k = 9, 10, 11, 13, 17, 21 (consistent with "exists for every k >= 22").
2. Big-integer checks (smallcheck.py) for 26 members at k = 11, 13, 14, 15, 18, 19, four phase pairs each:
   n in I_b, l(n) = L, W_{3s} = 0, Lemmas 2.2, 2.3, 2.4, 4.1 exact (0 mismatches), the digit formula of Lemma 3.2
   equals the true digit at every used position (0 mismatches), G <= D, smallest cube margin p(1-frac) = 0.23 >= 1/6.
3. **k = 27 (the computational base, no lane bound): exact G by my own C program** (gcount.c), with W_t from a
   DIRECT convolution A^3, A^2 mod p^3 (not Lemma 2.2; the closed forms of 2.2/2.3 agree at all 3s and 2s prefixes)
   and digit = floor(bx/p^e) at each used position, margin checked at every position:
   N_S = 51,434,827, N_C = 76,605,924, |C| = 70,710,183, |S n C| = 20,868,344, **G = 101,276,666 = 0.754570 b
   >= 3b/4**: identical to every number in §6. 0 margin violations (cube min gap 0.9167 p^2 >= p^2/6; square >= p-1).
   gcount was validated against smallcheck (true big-integer digits) at k = 18 (j=6) and 19 (j=4): same G.
4. **Exact G also at k = 29, 30, 31** (closed-form prefixes, validated above): G/b = 0.773507, 0.793241, 0.802439,
   each >= 3/4 and >= the paper's L(k) (0.7628, 0.7842, 0.7933). So 29-31 do not even need §4-5.
5. Own lane bound (mylane.py), written from the statements of Lemmas 4.2-5.4 (pieces reduced mod p, then enlarged
   by one, as in correction (2)): H(k) holds and L(k)/b = 0.762845 (29), 0.784187, 0.793311, 0.768616 (33), 0.789862,
   0.800515, 0.818317 (37), 0.810184, 0.813023, 0.82894 (41), 0.830213 (42): equal to §6/§9 to four decimals;
   L(27) = 0.5839 (paper 0.584). Lemma 4.2's congruence l_a(r) = x_a(r) mod p checked at every row for these k.
6. §7 recomputed by hand: the ideal band picture (15 square-cube meeting pairs, total overlap 30U = p/6, 12 touching
   cube-cube pairs, 8U gaps within a third / among squares), every deviation in (b) (third 0, 1, 2, both halves),
   the constants 342s, 162m^2, 279m, 438, the max 1194.5 of 113.4/x + 162x^2 on [1/6, 8/3], and the threshold
   b^{1/3} >= 2^14. The exact (un-relaxed) bound 5p/6 - 45b/m - 342s - 162m^2 - 279m - 438 >= 3b/4 and 2eta*+2 < p/180
   evaluated for every admissible 41 <= k <= 2000 (anabound.py): true (0.8146 b at 41, 0.81727 at 42, 0.83281 at 61);
   false at 37-39, so the computational range is genuinely needed up to 41.
7. Logic of Lemmas 3.1/3.2 (term positions, exclusion rows m-1-rho, m-1-rho2, the X_hi/X_lo split, tail bound),
   4.1, 4.3, 5.1-5.4 read line by line: correct. Remarks (no effect on the result): in Lemma 5.1 parity is not needed
   -- once a lane extent is shorter than p, lifted disjointness of the columns suffices (so H1b is redundant, as the
   note says); the "-6" for X1 = 0 can be "-3" (one per half-1 lane).

Not checked by me: the true digits of n^2, n^3 by big integers at k >= 22 (my Python attempt at k = 22 did not finish
in 9 min); k = 27..31 therefore rest on Lemmas 1.2, 3.1, 3.2, which I read and tested at small k, plus per-position
margins. Exact G at 33-41 (too large); there the result rests on §4-5 plus my independent L(k).

## Against the earlier reports (written after reading CHECK.md, CHECK-B.md and F6A's blueprint/audit heads)

Agreement: all three readings find no error; the same numbers (G(27) = 101,276,666 with the same decomposition;
L(k) for 29..41 to 4-6 digits; G(29), G(30) exact = 0.773507, 0.793241 in B and here).
They found, I missed: B's GAP 2 (the third-1 margin uses e1 > 0, i.e. s >= 18; I accepted "6(v0+v2) = p+e1 > p"
without noting the needed sign; true for every canonical member, s >= 3495); A/B SLIP "+s" in the third-1 deviation
(already in the header note, which I had read; I did not re-find it independently); k = 3, 5 settled by Lean witnesses
(header note). A computed the true D at k = 26, 27, 29 with GMP (D(27) = 0.757844 b): stronger than my G-only k = 27.
I found, they did not: exact G at k = 31 (0.802439 b) and k = 33 (0.774413 b; run AFTER reading the reports, split in
three runs on eventeo, |C| = N_C there), so with A/B every admissible k in 27..33 has an exact proved count; only 34, 35, 37, 38, 39, 41 rest on the lane bound alone.
Also: the exact form of Theorem 7.1's bound already holds at k = 41 (0.8146 b) though not at 37-39.
