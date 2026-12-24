# REFEREE-P4-TBA: referee report on `W3/P4-TBA.md` (Lemma AC, Lemma ME, Theorem U4, Corollary U4, Proposition 5.1, Theorem TBA)

*Independent referee of this program, working alone. Working files: `W3/pa-ref/`. Labels: **[V]** verified by me
(re-derived line by line or recomputed by my own program), **[R]** read and found plausible but not re-derived,
**[N]** not covered.*

## State and next step

- **State at 06:39 UTC (2026-12-24): finished, the confirmation of the author's repairs included** (last
  section). Nothing of mine runs anywhere: ivory checked with `ps` at 06:39 UTC (no process of mine); the M4 was
  last used and checked at 06:03 UTC (my two recorded PIDs, 6390 and 6523, had ended) and was not used for the
  confirmation; eventeo was never used.
- No next step of mine. Open for the author, if he wishes: the upper end of the range in the size statement
  for b_5(delta) (last section, point 2). Left behind on the M4: `~/claude/w3-paref/` with three programs and
  three outputs (43 kB); copies are in `W3/pa-ref/`.

## Verdicts

**This table and the two defects below are for the text as it stood before the author's repair of 06:21 UTC.
The verdicts for the repaired file are in the last section, "Confirmation of the repairs".**

Reading: every line of sections 2-5, against the record's statements and their referees' verdicts; section 2,
Lemma ME, Steps 2-3 of 4.3, Lemma PL and 5.3 twice.

| Statement of `W3/P4-TBA.md` | Verdict |
|---|---|
| Lemma AC, Lemma AC' (section 2) | **proved as stated** |
| Marks (psi1)-(psi4); Proposition X' | **proved as stated** (X': on line E's Proposition X, whose proof I read for this, not re-derived) |
| Lemma ME (3.4) | **proved as stated** |
| Lemma EN, the window count, 4.3 (c) | **proved as stated** |
| Theorem U4 (4.2) | **proved after the stated repair** (defect 1): add "mu* >= eps/3" to (S4). As written, "under (S4)", it is **false at extreme parameter sets**: counterexample below |
| Corollary U4 (4.2, proof 4.4) | **proved as stated** (it is for b >= b_5(delta), where mu* = 1 - o(1); constant 7 recomputed: 2.34 for prime b, 3.34 for composite b in the limit b -> infinity at fixed delta; largest values from the threshold on: 4.36 and 6.36, as delta -> 1/3) |
| Proposition 5.1 | the bound "<= 3 b^(-delta/2) P_b(1_J) for b >= b_5(delta)": **proved as stated**, for a b_5(delta) large enough for it (for delta >= 0.28 larger than Corollary U4 needs; last section, point 2); its first display "under (S4)": the same repair as Theorem U4; the weighted form in the parenthesis is not written out and stays [J] |
| Lemma TOP-k', Lemma TOP-low, Lemma PL with its addendum (5.2) | **proved as stated** |
| Theorem TBA (5.3) | **proved after the stated repair** (defect 2): in (S5) replace "rho_2' <= rho_2" by its two uses, and read "under (S5)" as "for b >= b_6(delta)", as the proof does. As written it does not cover 1 <= q < ceil(2/delta) |
| "(TBA) of P4T 5.1 holds with C_A = 6" | **proved after the same repair**; the statement proved is exactly the record's (TBA) (every q <= b^(1/3-delta), every p in Theta_1, every w in J, no condition on omega(b)) |

**No error was found in the mathematics of the route** (Lemma AC, Lemma ME, the ladder in kappa, Lemma PL, the
empty-window split). Both defects are in the lists of size conditions, and both repairs are one line.

### Defect 1 (the first in the order of reading): (S4) does not give mu* > 0

- **Place.** 4.1, the list (S4) and the line after it (mu*, calK); used in 4.3 Step 2 at "Lemma W: (f) ...; (c)
  P_g(y) >= e^(-q) mu*", where P_g(y) + (eps/3) e^(-q) <= (1 + eps/(3 mu*)) P_g(y) is drawn. This needs mu* > 0. Step 3
  (d) then uses calK P_b F <= 2, which also does not follow from (S4).
- **Why (S4) does not give it.** (v) gives beta* + q <= b/4, so q(beta* + q)/b <= q/4 only.
- **Counterexample to the theorem as written [C, `mu_sign.py`; P for the sign].** b = 2^(10^14 + 1) (so b = 2 mod 5),
  delta = 2.46 * 10^-13 (eps = 2^-12.3), q an integer with q = 0.98967 * b^(1/3-delta): (S4)(i)-(vii) all hold,
  mu* = -2.49 * 10^-5 = -0.126 eps, 1 + eps/(3 mu*) = -1.65, calK = -12.2. The bracket after calK is >= 1 and
  b^-4 e^-q <= 2 b^-4 P_b(1_J), so the right side of Theorem U4 is negative, while the left side is >= 0.
  (Such sets need q beta*/b near 1, i.e. about 33,660 T/delta >= 2^(2.5 T) with T = delta * log2 b >= 24.07, hence
  delta below about 10^-12 [from the sizes of C1]; none is in the range of Corollary U4.)
- **Repair.** Add to (S4): "(viii) mu* >= eps/3". Then 1 + eps/(3 mu*) <= 2, and
  calK F P_b(1_J) <= 2 exp(4 q beta*/b + 2 q^2/b - q + q^2/b) <= 2 exp(-q^2/b) <= 2 by (v) and
  P_b(1_J) <= (1 - q/b)^(b-q) <= e^(-q + q^2/b). With (viii) every step of 4.3 follows. 4.4 already shows
  mu* = 1 - O(b^(-3 delta/2) ln b) for b >= b_5(delta), so Corollary U4 and the second half of Proposition 5.1 stand
  as stated.

### Defect 2: (S5) is false for small q, and is not what the proof of Theorem TBA uses

- **Place.** 5.3, the line "(S5): (S4); ...; rho_2' <= rho_2. (True for b >= b_6(delta).)".
- **Why it fails.** rho_2 = 2q + ceil(q/ln b) + 9 and rho_2' = 2 ceil(2/delta) + 10, so rho_2' <= rho_2 fails for every
  q < ceil(2/delta), whatever b is (q = 1..6, 1..9, 1..19, 1..39 for delta = 0.3, 0.2, 0.1, 0.05 [C]). So (S5) is not
  true for b >= b_6(delta) on the whole range 1 <= q <= b^(1/3-delta), and Theorem TBA as written says nothing for
  these q, while "(TBA) holds with C_A = 6 for every J with q <= b^(1/3-delta)" is claimed.
- **Repair.** The clause is used twice only: for the size condition (W) of the marks built with rho_2' (so that
  W <= b in Lemma PL) and for Lemma EN with rho_2' (the window count needs kappa_kmax + rho_2' + 5 <= L/3). Replace
  it by "4 + 1.3 (1 + 2 rho_2') ln b <= b and kappa_kmax + rho_2' + 5 <= L/3"; both hold for b >= b_6(delta) and every
  q. With that I checked the proof of 5.3 for every q >= 1 (for q <= r* there are no large sets; the error terms
  3 b^(2r* - rho_2') + 1.02 b^(3r* - d') do not need q large).
- **Second part of the repair.** Two steps of the proof are "for b >= b_6(delta)" and do not follow from (S5): the
  large sets ("<= b^(-3/2) for b >= b_6(delta)") and calK F c_N^q/(1 - q/R_b) = 1 + o(1) (calK is not controlled by
  (S4), see defect 1). So the hypothesis of Theorem TBA is "b >= b_6(delta)", with b_6 chosen so that the repaired
  (S5), these two bounds and Theta_1's depth >= D_2 hold; this is how "In particular" uses it. [C]: all of them
  hold from log2 b = 1090, 2110, 7657, 30813 on for delta = 0.3, 0.2, 0.1, 0.05 (delta^3 ln b = 20.4, 11.7, 5.3, 2.7).

### Smaller points (none touches a statement)

1. 4.4, "b_5(delta) = exp(O(1/delta))": not uniformly in delta. The requirement q beta*/b = o(eps) needs
   delta * log2 b >= (1/2) log2(1/delta) + O(1), so b_5(delta) = exp(O(delta^-1 ln(1/delta))) [C: least delta * log2 b for
   the bound 1 + 7 eps at the top q, on a scan from 24.5 in steps of 0.5: 24.5 for delta >= 10^-8, then 25, 27, 28.5,
   30, 33.5 at delta = 10^-9, 10^-10, 10^-11, 10^-12, 10^-14]. For 10^-8 <= delta <= 0.2 the binding condition is
   (vi), b^(delta/2) >= 4177, i.e. b_5(delta) about 10^(7.25/delta) for the upper bound; the text's "b^(delta/2) large
   against 10^5" over-estimates. **At the upper end (added with the confirmation, last section, point 2):** this
   form holds for delta <= delta_1 < 1/3 only. As delta -> 1/3 the threshold that serves Proposition 5.1's
   constant 3 and 4.4's "prime b: <= 1 + 2.5 eps" grows like exp(C/(1 - 3 delta)); Corollary U4's constant 7 holds
   up to 1/3 on my grid. So b_5(delta) = exp(O(delta^-1 ln(1/delta) + (1 - 3 delta)^-1)).
2. 3.5: "0.003-0.009 for the pairs" at g = 5, 6, 7 should be 0.003-0.012 (his own output has 0.0118 at H = 2, g = 7).
   Every other number of the table is reproduced by my own code to four decimals (`me_cross.py`).
3. 3.5, "the boundary effect of sharp indicators": with the smooth marks the decay for different powers is the
   same (C3, item 2); it is the geometric dependence of a digit on a digit few levels above, not an artefact of
   sharp marks. No consequence.
4. 5.3, large sets with i < r*: the factor r* ("per i") is not needed, each S belongs to one i. Lemma EN: the two
   windows have length 2 eta, the text says 3 eta. Both harmless.

## Statements taken from the record (part 2 of the brief)

For each: the record's exact statement was compared with the use here, and the referee's verdict was read.

| Used here | Record's statement | Verdict there | Use here |
|---|---|---|---|
| (IT_d), d = 2, 3, exponents (6, 2, 16, 6), (31, 10, 74, 26) | `WeylTop.InvTop`, `invTop` (`LEANC/weyl-top/WeylTop/Main.lean` l. 18-21, 335-339), `expo_table` (`Expo.lean` l. 171-175) | `LEANC/weyl-top/AUDIT.md`: build exit 0, standard axioms | identical (I read the Lean text) |
| (LS) | `linear_sum_bound` (`VanDerCorput.lean` l. 100-101) | same audit | identical |
| (F2), (F7), (F8), D4.1, D4.2, D4.5 | `LEAN610/BLUEPRINT-6.md` D3, D4 | `PUSH24/E/CHECK.md`: correct, with its remark G1 (D4.1, D4.2, D4.5 are stated in D4's setting; their proofs do not use it) | used at top level 0 (m = L - 1): the remark G1 applies here in the same way; D4.1 and D4.2 I re-derived for this setting |
| Lemma B, Lemma F, Proposition X (its proof), Lemma 1.1, #I_b | `PUSH24/E/PROOF.md` | `CHECK.md`: correct | as stated; X's proof read: kappa enters only in "sum of Q over Q <= b^kappa is <= b^(2 kappa)" and in W = 4j + rho + 2 kappa + sigma + 3; it uses neither the top discard nor (S); its family is all position sets of size <= j |
| Lemma W (a), (c), (d), (e), (f) | `W2/P4-SINGLE-LABELS.md` 4.2 | `W2/REFEREE-P4.md`: proved as stated | within its hypotheses (\|y\| <= g <= b, q <= b/2; (e): g - q >= b/2 from (v)) |
| Lemma G, Lemma LOW, Lemma TOP (i), (ii) | same, sections 4, 5 | proved as stated | G as stated; its form restricted to a digit event is re-proved in the text (two lines, correct); TOP (ii)'s proof reused for the window count (checked) |
| Corollary B1 (lower bound, constant 7) | same, l. 194-199 | proved as stated | as stated, same conditions on b |
| Lemma TOP-k | `W2/P4T2-BAND-JOINT.md` l. 187-196 | `W2/REFEREE-P4T2.md`: proved as stated | on [A', B') = I_b, d_1 >= 2; TOP-k' rests on "the proof uses G only through \|G\|": true (read) |
| (TBA), Theta_1, Theorem S | `W2/P4T-TOP-BAND.md` l. 337-348 | `W2/REFEREE-P4T.md`: (TBA) well posed and open, Theorem S proved as stated | Theorem TBA's second form is (TBA) with C_A = 6; Theta_1 inside top_0 with top-distance >= kappa_rec + 4 re-derived |

**Nothing is used more strongly than it is stated and refereed.** The one standing remark is G1 of `CHECK.md`.

## What I verified, what I read, what I did not cover

- **[V] verified by me** (re-derived, the starred ones twice, or recomputed): Lemma AC* and AC'* with every
  exponent; (psi1)-(psi4); Lemma ME* (reduction to the Claim, steps (a)-(d), the conditions of its use in Step 2);
  Theorem U4 Steps 0-5* with Lemma EN, the window count, (c), (d); 4.4's sizes, terms and constants; Proposition
  5.1's proof; Lemma TOP-low; Lemma PL* and its addendum; 5.3* (large sets, small sets, the empty window, the
  counting of the main term, the error terms); Theta_1 inside top_0; every number of 3.5.
- **[R] read, not re-derived**: the proofs of the record's lemmas (taken with their referees' verdicts); the counting
  inside Proposition X' beyond the places where kappa enters; section 1; section 6 (the open statement (N) and
  the three losses are the author's [J]); the Remark after 5.3 on the top D_2 levels [J].
- **[N] not covered**: the weighted form in Proposition 5.1's parenthesis (not written out by the author); the
  Lean build (not re-run: no lake or lean under the rules; I rely on `AUDIT.md`); the thresholds b_5, b_6 beyond
  grids of q and a few delta (orders of magnitude only); any numerical test of Theorem U4 or Theorem TBA
  themselves (they are empty below b = 2^100; my tests are of mechanisms at toy size, see C2, C3).

## What each part rests on

- **Corollary U4** (two-sided count for q <= b^(1/3-delta)): upper bound = Theorem U4 with repair 1 = Lemma ME +
  Lemma W, G, LOW, TOP, TOP-k (refereed, `W2`) + line E's Lemmas B, F; lower bound = the record's Corollary B1.
  Lemma ME = Lemma AC' + Proposition X' (line E's Proposition X) + D4.1, D4.2, (F2), (F7), (F8). Lemma AC = the
  Lean statements `invTop` (d = 2, 3) and `linear_sum_bound`. No open hypothesis; for composite b the two
  conditions on omega(b), as in Corollary B1.
- **Theorem TBA** (so (TBA) with C_A = 6): the above (without Lemma LOW and without Pr(E)) + Lemma TOP-k' + Lemma
  TOP-low + Lemma PL (= Lemma AC' again), with repairs 1 and 2. No condition on omega(b).
- With (TBA) proved, the record's Theorem S gives Corollary U4's upper bound a second time; Corollary U4 does not
  need it.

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
  10^(7.25/delta)** for the upper bound when 10^-8 <= delta <= 0.2 (checked on the q-grid for delta >= 0.01, at the top
  q below that; for smaller delta see the last item). The text says "at least 10^(10/delta)" and "b^(delta/2) large
  against 10^5": an over-estimate, harmless. (ratio - 1)/eps at the threshold, for delta <= 0.2: 2.35-2.67 (prime b,
  pi <= 3/b), 3.35-3.67 (composite b with the two omega conditions at equality); for 0.2 < delta < 1/3 from
  b = 2^100 on: up to 4.363 (prime) and 6.363 (composite), both as delta -> 1/3 at q = 1 [`confirm.py` part 3]; limit
  for b -> infinity at fixed delta: **2.343 (prime), 3.343 (composite)**
  = 1/3 (K) + 1 (q/R_b) + 1.01 (leading digit of n^2) [+ 1 (S_B)]. The text's accounting 4.35 uses 2 for S_B. **The
  constant 7 holds.** The remark "prime b: <= 1 + 2.5 eps" of 4.4 holds in the limit, and from the threshold on
  for delta <= 0.15 only; for delta >= 0.2 it needs (1 - 3 delta) ln b of about 50-70 (scan). (An earlier version of
  this item said it holds without this restriction; that was wrong.)
- **Omitted hypothesis in (S4)** [C]: parameter sets with (S4)(i)-(vii) all true and mu* < 0 exist (12 found on a
  small grid; e.g. log2 b = 10^14, delta = 2.41*10^-13, q = b^(1/3-delta): mu* = -1.45). There Theorem U4's right
  side is not what the proof gives, and for -eps/3 < mu* < 0 it is negative (last item). They lie below b_5(delta) as
  4.4 needs it (there q beta*/b = o(eps)), so Corollary U4 is not touched.
- **Section 5.3**: r*, d', rho_2', g_0, D_0, D_2 for delta = 0.3, 0.2, 0.1, 0.05: (10, 34, 24, 51, 8749, 9259),
  (13, 43, 30, 63, 11062, 11881), (23, 73, 50, 103, 18772, 21141), (43, 133, 90, 183, 34192, 42061);
  (delta/2)(r* - 2) >= 1 + delta/2 (equality when 2/delta is an integer); 2r* - rho_2' = -4, 3r* - d' = -4.
  **The clause rho_2' <= rho_2 of (S5) fails for q = 1..6, 1..9, 1..19, 1..39** at these delta, for every b.
  With the clause replaced as in the repair, (S5), Theta_1 inside top_0 and deeper than D_2, Sigma_0 <= 4.4/b and
  the final 5/b hold from log2 b = 1090, 2110, 7657, 30813 (delta^3 ln b = 20.4, 11.7, 5.3, 2.7), and at 1.1x, 2x,
  10x that; the bound b*Pr(E and digit)/P_b there is 4.12. Main term at the limits of (S5): 4.246 (text 4.3);
  5/0.9 = 5.56 < 6. **The constants 4.4, 5 and C_A = 6 hold.** Proposition 5.1: limit 2.01 <= 3 for b -> infinity
  at fixed delta; at the threshold of (S4) the value is 2.02-2.98 for delta <= 0.27 and 3.10-4.03 for
  0.28 <= delta < 1/3, where the bound 3 needs (1 - 3 delta) ln b of about 13-17 (scan) [`confirm.py` part 4].
- **Sign check and small delta** [C, `mu_sign.py`, ivory, a few seconds; output `mu_sign_out.txt`]. (1) The
  counterexample of defect 1: b = 2^(10^14 + 1), delta = 2.46 * 10^-13, an integer q (90 significant digits times
  a power of ten) with q/floor(b^(1/3-delta)) = 0.98967: (S4)(i)-(vii) true, mu* = -2.4931 * 10^-5, mu*/eps = -0.1257,
  1 + eps/(3 mu*) = -1.651, 2 q beta*/b = 2.00005, calK = -12.20, y = 3.2 * 10^-8 < 1. (Quantities are computed to
  about 85 digits; (S4)(i)'s "b mod 5 is not 1" holds because 10^14 + 1 = 1 mod 4.) (2) At delta * log2 b = 24.2
  the value (ratio - 1)/eps at the top q is 2.35, 2.35, 2.36, 2.46, 3.45, 13.3, 114, 5.6 * 10^4 for delta = 10^-2,
  10^-4, 10^-6, 10^-7, 10^-8, 10^-9, 10^-10, 10^-12 (prime b), while (S4) holds in all of them; at delta * log2 b = 40
  it is 2.343 for all. This is smaller point 1.

### C2. Lemma AC at toy size [C, `ac_test.py`, `ac_test2.py`; M4, 13.5 s and 5.7 s]

What is tested: for phi(x) = g1 x + g2 x^2 + g3 x^3 and a sum S over [Y1, Y2) inside [0, X), delta = |S|/X, the
least cost of ONE denominator, C_joint = min over Q <= 4096 of max(Q, max_i ||Q g_i|| X^i), against the cost with a
denominator of its own for each coefficient, C_sep.

- **First test (`ac_test.py`, X = 128, 256): VERDICT FAIL by its own rule** ("fail if delta >= 0.1 and
  log C_joint / log(1/delta) > 4": 413 of 2529). I report this as it happened. The rule was badly made, for two
  reasons that are visible in its output: (1) it allows no constant, so every phase with delta between 0.96 and
  0.996 and Q = 2 "fails" with an exponent up to 190 (the lemma has the constant 2^226); (2) at X = 128, 256 a sum
  with delta between 0.1 and 0.25 is within a factor 3 of sqrt(X) (random coefficients reach delta = 0.25 and 0.18),
  and there every phase has a joint denominator of cost about X^1.5 by Dirichlet's theorem in three dimensions, so
  the exponent 5 seen there says nothing about the lemma. No failure of the first run is a large sum with separate
  small denominators and no common one: the largest difference of the two exponents is 4.04, at delta = 0.84 with
  q = (8, 8, 9), Q = 18.
- **Second test (`ac_test2.py`), rule fixed before the run and written after the first one** (I say so in the
  file): fail if delta >= 0.3 and C_joint > 64 delta^-3. **Result: 2047 phases with delta >= 0.3, none fails; the
  largest C_joint delta^3 is 18.9.**
  - E1, every triple of fractions with denominators <= 12, X = 240 (50,784 phases, 1822 with delta >= 0.3): largest
    C_joint delta^3 = 18.9 at (7/12, 1/8, 5/12), Q = 24, delta = 0.924; largest C_joint = 90 at (1/10, 1/10, 1/9),
    delta = 0.377, where C_sep = 10. So **the common denominator is a real constraint** (up to 9 times the largest
    separate one here), and every large sum obeys it. Largest delta by lcm of the three denominators falls as the
    lcm grows (1.000 at lcm 1, 2, 3, 6; 0.924 at 8 and 24; 0.597 at 36; 0.295 at 60; 0.422 at 72, the largest
    beyond 60).
  - E2, sub-intervals of the same (2488 phases, 21 large): largest 2.23. P1, one planted denominator <= 40 with
    perturbations, X = 1024: 62 large, largest 2.87. P2, three planted denominators <= 16: 93 large, largest 2.45,
    joint/separate up to 7 at q = (6, 8, 14), Q = 56. P3, planted, sub-intervals, X = 1024: 49 large, largest 1.07.
- **What these tests can and cannot support.** They support the SHAPE of Lemma AC and AC' at X <= 1024 and
  delta >= 0.3: a large cubic sum, also over a sub-interval, has one small denominator that serves all three
  coefficients, also where each coefficient separately has a smaller one. They say nothing about the constants and
  exponents (with B_0 = 2^226 delta^-74 the lemma is empty for every X below 2^226), nothing about small delta, and
  they are no substitute for the proof: Lemma AC rests on my line-by-line reading and on the Lean statement `invTop`.

### C3. The mechanism of Lemma ME at toy size [C, `me_ref.py`; M4, 16.4 s; written before I opened the author's test]

Fibre n = H b^m + x b^s + a, 0 <= x < X = b^(m-s). A mark sits at the level e_M m - 1 of n^(e_M) (the first level
below the fixed top), a pattern digit g levels below the corresponding level of n^(e_P); four combinations
(mark power, pattern power). Bases 5, 6, 7; X between 7776 and 117,649.

1. **Sharp marks** (total-variation distance D between the joint law and "law of the mark times a uniform digit",
   divided by X; "noise" = the same with a pseudo-random digit in place of the pattern digit). Different powers:
   D falls by a factor of about b per level and meets the noise at gap 3 to 4. b = 7, six fibres H = 1..6 and one
   more: mark in n^3, pattern in n^2: 0.018-0.144 (gap 1), 0.010-0.024 (gap 2), 0.002-0.004 (gap 3), noise
   0.006-0.009; mark in n^2, pattern in n^3: 0.005-0.036, 0.002-0.005, 0.002-0.005. The same on the sub-interval
   [0.37X, 0.81X) (0.011-0.053, 0.012-0.013, 0.001-0.002; noise 0.004-0.005) and at b = 5 (0.025-0.185,
   0.006-0.026, 0.004-0.006; noise 0.005-0.008). Same power: D is below the noise at gap 1 (the two digits are one
   monotone function of n) and rises to the noise (largest excess over the largest noise value: 0.0066 against
   0.0045, n^3 with n^3 at gap 4 on the sub-interval; the noise is one pseudo-random sample per fibre). b = 6
   (composite, X = 7776, noise 0.02-0.03): the same picture; at gap 6 two columns with the pattern in n^2 show 0.061 and 0.065, twice the noise. There
   the pattern sits only four levels above level 2s, where complete quadratic sums of modulus 6^4 have relative
   size 1/36 = 0.028, above X^(-1/2) = 0.011: an effect of the low end at this size, by this reasoning; I did not
   test it separately.
2. **Smooth marks psi_w of 3.2** with rho_2 = 1 (N = b^3, eta = b^-2; checked: min of psi_0 on its interval 1.098 and
   1.068 >= 1, max <= c_N, mean of psi_1 = c_N (1/b + 2 eta) to six digits). Different powers: as with sharp marks
   (b = 5: up to 0.273, 0.028, 0.005 at gaps 1, 2, 3). **Same power, gap 1: D = 0.242 (b = 5) and 0.207 (b = 7), on
   every fibre**; gap 2: 0.001-0.014, at or below the values at gaps 5 and 6 (0.010-0.029), which are the noise
   level of this section (it has no noise column). This dependence is made by the majorant itself: its margin of width eta
   on each side is one cell of the next digit, so the digits 0 and b - 1 below a mark are counted twice. In Fourier
   terms [P]: the coefficient of psi_w at the frequency h b^g is c_N (1 - h b^g/N) sin(pi h b^g (1/b + 2 eta))/(pi h b^g)
   in modulus, which is 0 when g >= rho_2 + 1 and, for odd b and b not dividing h, only then. Lemma ME keeps the
   patterns at least G_1 >= 2 rho_2 + 6 levels below the marks, so this dependence is outside its range.
3. **Exponential sums** S(g_M, h) = sum over x of e(g_M n^(e_M)/b^(t_M + 1) + h n^(e_P)/b^(t_P + 1)), every mark frequency
   |g_M| < N = b^3 that matters (all resonant candidates and a sample), h in {1, 2, 3, b + 1}, gaps 1 to 6; b = 7
   (H = 3, X = 16,807) and b = 5 (H = 1, X = 15,625). **Large values occur exactly where a stationary point or an
   identically vanishing phase exists, and nowhere else:**
   - same power: |S| = X at g_M = -h b^g, gaps 1 and 2 (b^g < N), in all four cases; at gap 3 the frequency -b^3 is
     outside |g_M| < N, and its neighbour -(b^3 - 1) gives 0.039 at b = 5 (Fejer weight of that frequency: 1/125);
   - mark in n^2, pattern in n^3: stationary point needs g_M in -(3/2) h b^g [H, H+1); found 0.132 and 0.050 at
     g_M = -41, -228 (b = 7, gaps 1, 2; predicted ranges [31.5, 42], [220.5, 294]) and 0.222, 0.131 at -14, -41
     (b = 5; predicted [7.5, 15), [37.5, 75)); from gap 3 on the range is beyond N and the sums are 0.001-0.020;
   - mark in n^3, pattern in n^2: needs g_M in -(2/3) h b^g (1/(H+1), 1/H]; found 0.197, 0.108, 0.040 at
     g_M = -3, -10, -59 (b = 7, gaps 1, 2, 3; predicted range at gap 3: [57.2, 76.2]) and 0.329, 0.166, 0.070 at
     -2, -15, -44 (b = 5, gaps 1, 2, 3); from gap 4 on the range is beyond N and the sums are 0.010-0.019.
   - Everywhere else the largest value is at most 2.6 X^(-1/2), with one exception, 0.0285 = 3.7 X^(-1/2) at b = 7,
     gap 6, same power n^2, where the pattern is again four levels above level 2s (1/sqrt(7^4) = 0.020).
   **My prediction before the run, "resonance only for gap <= 2 rho_2 = 2", was too narrow by one level**: with the
   mark in n^3 and the pattern in n^2 the stationary point survives to gap 3 = 2 rho_2 + 1, because a mark
   frequency smaller than h b^g by the factor (2/3)/(H+1) already reaches the pattern. The proof of Lemma ME allows
   for this: in its terms my marks have omega = 1 and a pattern at gap g has kappa = g - 1, and the part of its
   condition that comes from the marks alone, Omega = 3 r N b^(omega+1) < b^(kappa+1) (step (a): the 3 of the cube, one
   level for n_0 < b^(m+1)), reads g >= 2 rho_2 + 4 = 6 here. The last resonant gap in my runs is 3, the first
   clean one 4: step (a) covers what is seen, with two levels to spare.
- **What this test can and cannot support.** It supports the mechanism: a mark of bounded frequency on a top level
  can meet a pattern only a bounded number of levels below it (about 1 + 2 rho_2 plus a constant from H and the
  powers); below that the mark only shifts the three coefficients of the pattern's cubic phase by a bounded
  amount and the sums are of the size of X^(-1/2). It does not test: patterns of several digits jointly (d of them,
  which is where 74d comes from), the uniformity in the fibre beyond H <= 6, the exceptional set of Proposition X',
  any base of the size the statements are about, or any constant. The lemma rests on the reading, not on this.

### C4. The author's test of 3.5, read after C3 was written [C, `me_cross.py`, ivory, 3 s; output `me_cross_out.txt`]

- His program `W3/pa/me_test.py` (b = 6, m = 8, s = 2, X = 46,656; sharp marks at the levels e*m, one level above
  mine; seven fibres; also two marks with two patterns jointly, which mine does not have) is correct as far as I
  read it: the distance is computed over all cells, unseen cells included.
- **My own code in his convention reproduces every number of his two output files to four decimals**, and so
  the table of 3.5 for g = 1..4. The one slip is in the sentence under the table (smaller point 2).
- The two tests agree where they overlap: different powers decay by about a factor b per level and reach the
  noise at gap 3 to 4; the direction "mark in n^3, pattern in n^2" is the slower one in both (his 0.096-0.351,
  0.038-0.053, 0.007-0.009 at g = 1, 2, 3; mine at b = 7: 0.018-0.144, 0.010-0.024, 0.002-0.004), which C3 item 3
  explains by the stationary point; no leading digit H behaves differently in either. Mine adds: sub-intervals,
  the smooth marks (and the dependence they create at gap <= rho_2 in the same power), three bases, and the sums
  S(g_M, h) themselves. His adds the joint case of two marks and two patterns (0.58-0.81 at g = 1 down to
  0.028-0.049 at g = 4, noise 0.026-0.065).
- Neither test can support more than the picture: the lemma is about bases above 2^100, gaps of 74d + 2 rho_2 + 6
  levels and patterns of up to j digits, and none of that is reachable.

## Rules: what was done where, and the slips

- ivory: `chain.py` (several runs; the three whose outputs are final took 0.02 s, 4.7 s, 0.8 s, the earlier ones
  of part C were of the same size), `me_cross.py` (3 s), `mu_sign.py` (two runs, a few seconds each; the first
  stopped at its last row with an overflow of the exponent range, the row was removed), all as
  `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout ...'`, the load read before each (0.01 to 1.45).
  Nothing under /tmp or /dev/shm. No cargo, lake, npm or lean.
- M4 (`~/claude/w3-paref/` only, `nice -n 19`, nohup): PID 6390 (`ac_test.py`), started 05:41:38 UTC, 13.5 s;
  PID 6523 (`ac_test2.py`, then `me_ref.py`), started 05:46:20 UTC, 5.7 s + 16.4 s. Busy count before each start: 1.
  Each was looked at once after its start. eventeo: not used.
- **Slips.** (1) The second M4 start was one `sh -c` that ran two programs one after the other under one recorded
  PID: one process at a time, but two programs in one start. (2) The M4 busy count before the first start was read
  in the same tool call as the copy of the program to the M4 (as a separate command before the start), not in a
  call of its own; one load reading on ivory shared its call with an edit of this report. (3) The first test of
  Lemma AC returned FAIL by a rule of mine that was badly made (C2); I kept it and wrote a second test, whose
  rule was fixed after the first result was known. (4) `chain_out_C.txt` in `W3/pa-ref/` predates a precision fix
  in `chain.py` and is superseded by `chain_out_ABC.txt`.
- The author's files were read, not edited. Nothing was sent, posted or pushed. No outside model was consulted.
- The confirmation of the repairs (last section) has its own list of what was run.

## Confirmation of the repairs (06:39 UTC, 2026-12-24)

*Asked by the coordinator after the author's repair: a confirmation reading of the changed places only. The file
read is `W3/P4-TBA.md` as modified at 06:21:57 UTC, 692 lines; "l." below means a line of that file.*

**Result.** Every repair asked for in this report is made, and made correctly. Every numbered statement of the
repaired file is proved as stated (table at the end). **One sentence is not confirmed as written: the upper end
of the range in the new size statement for b_5(delta), l. 388-389.** It touches no numbered statement, and the
incompleteness was in my own smaller point 1 first.

### What was compared [C, `pa-ref/diff_repair.py`, output `diff_repair_out.txt`]

The text as I read it before the repair (all 651 lines, rebuilt from my own reads; kept as
`pa-ref/P4-TBA.before-repair.txt`) against the repaired file: 20 changed blocks and an empty last line, at
l. 9-22 and 27-29 (State), 257, 285-289, 292-293, 297, 335-336, 369, 386-395, 424, 434-436, 483-489, 491-492, 495-496,
507-509, 516, 525-526, 529, 540-544, 620-621. Every block is in the author's list and every other line is identical;
I read each block in full. **"No lemma, proposition or theorem changed other than in its hypotheses": confirmed**
(Theorem U4 and Proposition 5.1: "(S4) (i)-(viii)"; Theorem TBA: "b >= b_6(delta) with b mod 5 not 1,
1 <= q <= b^(1/3-delta)" in place of "under (S5)"; the weighted form after Proposition 5.1: from a parenthesis to an
open [J]).

### The five points

1. **(S4) (viii) and its uses: confirmed.**
   - l. 285-288: (viii) mu* >= eps/3 is the repair of defect 1; the parenthesis quotes my counterexample correctly.
   - l. 292-293: both consequences hold [V]. 1 + eps/(3 mu*) <= 2 by (viii); calK F <= 2 exp(4q beta*/b + 2q^2/b);
     P_b(1_J) = (b)_q b^-q (1 - q/b)^(b-q) <= exp(-q + q^2/b); (v) gives 4q beta*/b <= q - 4q^2/b; the product is
     <= 2 exp(-q^2/b) <= 2.
   - l. 297 and 424: "Under (S4) (i)-(viii)". l. 335-336: the step that needs mu* > 0 now has it. l. 369: the
     bound calK F P_b(1_J) <= 2 is taken from 4.1; the total 24 k_max b^-9 e^-q of l. 371 (8 + 2 * 8) is unchanged.
   - l. 434-436: the weighted form is marked [J], "not proved here, and not used anywhere in this report".
     Checked by a search of the file: it occurs at l. 435 only (and is named in the State section, l. 16, 29);
     sections 0, 5.3, 6 and 7 use the unweighted Proposition 5.1.
2. **4.4, the size of b_5(delta), l. 386-394: confirmed, except the upper end of the range in l. 389.**
   - Confirmed: "q beta*/b = o(eps) needs delta * log2 b >= (1/2 + o(1)) log2(1/delta) + O(1)" (at the top q,
     q beta*/(b eps) is about 33,660 b^(-2 delta) log2 b), hence b_5(delta) = exp(O(delta^-1 ln(1/delta))) as
     delta -> 0. The numbers in the bracket are those of my C1.
   - Confirmed: "(viii) holds for b >= b_5(delta) and Corollary U4 is not touched by it". b_5 already requires
     q beta*/b = o(eps), so mu* = 1 - o(1) there; and wherever Theorem U4's right side is <= (1 + 7 eps) P_b(1_J)
     with mu* > 0, the factor 1 + eps/(3 mu*) <= 1 + 7 eps forces mu* >= 1/21. [C, `confirm.py` part 1: at the
     threshold of (S4), mu* >= 1.2 * 10^4 * eps/3.]
   - **Not confirmed as written: "it is exp(O(1/delta)) only for delta in a compact range [delta_0, 1/3)".**
     The range must be compact inside (0, 1/3), that is [delta_0, delta_1] with delta_1 < 1/3, or the size must
     carry a term 1/(1 - 3 delta): **b_5(delta) = exp(O(delta^-1 ln(1/delta) + (1 - 3 delta)^-1))**. (The
     request's wording, "on a compact range of delta", is right; the file's bracket "[delta_0, 1/3)" is not.)
     Reason [P]: two of the terms that 4.4 (l. 396-400, unchanged) calls o(eps) are o(eps) for fixed delta only. At
     the top q, 2 l_3(J)/eps = 2.02 b^(-(1 - 3 delta)/18), and for composite b the term q * 14 * 3^omega * b^(-1/2)
     is up to b^(-(1 - 3 delta)/6) eps. So the right side of Proposition 5.1's first display is <= 3 eps P_b(1_J)
     (l. 427) only when (1 - 3 delta) ln b is at least about 12.8 (1.01 + 2.02 b^(-(1-3 delta)/18) + 1 <= 3), and
     Theorem U4's right side is <= (1 + 2.5 eps) P_b(1_J) for prime b (l. 400) only when it is at least about 46.
     These are statements about the bounds that the proofs give, not about the true counts.
     [C, `confirm.py` parts 2-4; q on a grid of up to 17 values in [1, b^(1/3-delta)]; from log2 b =
     max(100, 24.1/delta) on, at 8 multiples of it up to 10^4; 21 values of delta from 0.05 to 0.333333]:
     - (S4) (i)-(viii) hold at every grid point. **Corollary U4's constant 7 holds at every grid point**: largest
       value 1 + 4.363 eps (prime b) and 1 + 6.363 eps (composite b, both conditions on omega(b) at equality),
       both at b = 2^100, q = 1, delta -> 1/3. (6.363 = 1/3 + 1 + 1 + 1.01 + 2.02 + 1; it uses q Z_2/b = o(eps)
       from Z_2 <= 4^omega b^(1/2), Lemma LOW (iv). 4.4's own accounting, with 2 eps for the Z-terms, would give
       7.37 at that corner, so near 1/3 the text's proof of the 7 also needs ln b >> 1/(1 - 3 delta) as written.)
     - Proposition 5.1's second bound at log2 b = max(100, 24.1/delta): 2.02-2.98 eps for delta <= 0.27, but
       3.10, 3.38, 3.50, 3.70, 4.00, 4.03 eps for delta = 0.28, 0.30, 0.32, 0.33, 0.333, 0.333333; it is <= 3 eps
       from (1 - 3 delta) ln b = 14 to 17 on in five rows of the scan, and by 69 in the two rows nearest 1/3,
       where the steps of the scan are factors of 10.
     - "prime b: <= 1 + 2.5 eps" at that threshold: true for delta <= 0.15 (2.35-2.42), false for 0.2 <= delta < 1/3
       (2.66 to 4.36); true from (1 - 3 delta) ln b of about 50-70 on (scan in coarse steps).
     **No numbered statement is touched**: Corollary U4 and Proposition 5.1 claim "there is an effective
     b_5(delta)" for each delta, and that is proved. If a size of b_5 is recorded, it should be the form above.
     **My own part in this:** smaller point 1 of this report gave exp(O(delta^-1 ln(1/delta))) without the upper
     end, and the author took it over; C1 said 'also "prime b: <= 1 + 2.5 eps"' and "Proposition 5.1: limit
     2.01 <= 3" without saying that these are limits at fixed delta. Smaller point 1, C1 and two rows of the first
     table are corrected in place.
3. **5.3: confirmed.**
   - (S5), l. 483-485: the clause rho_2' <= rho_2 is replaced by its two uses, as asked: (W) for rho_2' (W <= b in
     Lemma PL) and (iv) for rho_2' (the window count of Lemma EN with rho_2'). [V]
   - b_6(delta), l. 486-489: **this is what the second part of the repair asked for, and (B1), (B2) are exactly
     the two steps.** (B1) is the last inequality of the large sets (l. 516); (B2) is the bound
     calK F c_N^q/(1 - q/R_b) <= 1.13 of the main term (l. 507). I looked for a third step "for b large" in the
     proof and found none: e^-q <= 2 P_b(1_J) follows from (i); (B1) gives b^(delta/2) >= 12 r*, which covers
     "y <= 2 gamma x <= 2 b^-delta" and the geometric sum of l. 514; condition (c) of Lemma PL (all levels
     >= 226 r* + 311) follows from (iii) and the second clause of (S5) (it gives r*^2 <= b/78,200).
     **The existence argument holds uniformly in 1 <= q <= b^(1/3-delta)**, delta fixed [V]:
     n* x/eps = O((b^-delta + b^(-1/3) ln b)/delta); n*(D_2 + 1) q/b = O((b^(-1/3-2 delta) + b^(-2/3-delta) ln b)/delta^3);
     16 q (n* + 2) <= b^2; the two clauses with rho_2' contain q only through kappa_kmax = O(b^(2/3-2 delta)/delta);
     (B1) does not contain q; in (B2) the left side is <= (1 + 0.34 eps)(1 + o(eps)) exp(q b^(-2q-10)) and the right
     side is >= 1.13 (1 - eps). None of these contains l_3 or S_B, so the non-uniformity of point 2 does not
     enter b_6. [C, `confirm.py` part 1: for delta = 0.3, 0.2, 0.1, 0.05 and q in {1, 2, 3, 10, sqrt(top), top}, all
     of (S4) (i)-(viii), (S5), (B1), (B2) hold from log2 b = 100, 120.3, 240.7, 481.5 on, which is the threshold of
     (S4) itself, and at 1.1, 2, 10, 100 times that; there (B1) left/right <= 0.124 and (B2) left/right = 0.885.]
   - Theorem TBA's hypothesis and b_A(delta), l. 491-496: confirmed. kappa_rec + 4 >= 39 delta ln b, and
     D_2 = 4 r*^2 + 782 r* + 1039 = O(delta^-2), so "ln b >= C/delta^3" is the right form. [C: kappa_rec + 4 >= D_2 at
     q = 1 is the binding condition of b_A: log2 b >= 1090, 2110, 7657, 30813 for the four delta, as in C1.]
   - The four places of the proof [V]. l. 507-509: 1.13 * 4.4 = 4.972 < 4.98. The other terms are
     (24 k_max b^-9 + 1.01 b^(-5-delta)) e^-q + 2 b^-sigma, divided by 1 - q/R_b; with (vii), e^-q <= 2 P_b(1_J),
     b^-sigma <= b^-6 e^-q and 1/(1 - q/R_b) <= 1.13 they are <= 2.26 (1.5 b^-8 + 1.01 b^-5 + 2 b^-6) P_b(1_J)
     <= b^-3 P_b(1_J). "(B2) gives 1/(1 - q/R_b) <= 1.13": yes, calK, F, c_N >= 1. l. 516: by (B1), with
     delta r* >= 2 + 3 delta. l. 525-526 and 529: the clauses named are the ones needed.
   - q = 1, 2, l. 540-544: confirmed [V]. On E every label of J occurs once, so a mark set has at most q
     elements and for q <= r* there are no large sets. q = 1: the only mark set is {(p_0, w_0)}; Lemma PL with
     m_R empty and the addendum give c/b + 4 b^-rho_2' + 1.02 b^(1-d'). q = 2: r* >= 10 windows and one position
     besides p_0. The error terms do not contain q.
   - Two wordings, no consequence. (a) "fourth clause", "fifth clause of (S5)" (l. 525, 529) count the clauses
     after "(S4) (i)-(viii)"; the parentheses of l. 483-485 say which are meant. (b) "for every b >= b_6(delta)
     ...: (S5) holds" (l. 486) literally includes "b mod 5 not 1" of (S4) (i), which no threshold gives; the
     theorem states that condition itself, so nothing is lost (the same reading as "All hold for
     b >= b_5(delta)", l. 286).
4. **l. 257 and section 8 item 4 (l. 620-621): confirmed.** "0.003-0.012" is what his output and my
   recomputation have (0.0025 to 0.0118). Item 4 now says that the author computed no explicit b_5 and points to
   4.4.
5. **The small points left unchanged: none has to be corrected before the text is recorded; they may stand with
   this report beside it.**
   - "the boundary effect of sharp indicators" (l. 258-259): a reading of the [C] table of 3.5, used nowhere.
     C3 item 2 of this report shows the same decay with smooth marks, so the reading should not be recorded as
     a finding; the table can be.
   - the factor r* "per i" (l. 515): an over-count by the factor r*; (B1) is stated with it, so the proof and
     the hypothesis agree.
   - "two windows of length 3 eta" (l. 350): the two sets have length 2 eta each, so they are inside such
     windows, and nu = 3 eta is what the count uses. Correct as written.

### Final table: the numbered statements of the repaired file

| Statement (repaired `W3/P4-TBA.md`) | Verdict |
|---|---|
| Lemma AC, with Remark (M) (section 2) | proved as stated |
| Lemma AC' (section 2) | proved as stated |
| Marks (psi1)-(psi4) (3.2) | proved as stated |
| Proposition X' (3.3) | proved as stated (on line E's Proposition X) |
| Lemma ME, with its Claim (3.4) | proved as stated |
| Theorem U4 (4.2), under (S4) (i)-(viii) | proved as stated |
| Lemma EN, the window count, 4.3 (c) | proved as stated |
| Corollary U4 (4.2, 4.4) | proved as stated |
| Proposition 5.1, first display, under (S4) (i)-(viii) | proved as stated |
| Proposition 5.1, "<= 3 b^(-delta/2) P_b(1_J) for b >= b_5(delta)" | proved as stated, b_5(delta) being large enough for it (point 2) |
| Weighted form after Proposition 5.1 | [J]: not proved, not used |
| Lemma TOP-k', Lemma TOP-low (5.2) | proved as stated |
| Lemma PL with its addendum (5.2) | proved as stated |
| Theorem TBA (5.3), for b >= b_6(delta) | proved as stated |
| "(TBA) of P4T 5.1 holds with C_A = 6", for b >= b_A(delta) | proved as stated |
| Remark on the top D_2 levels (after 5.3) | [J] of the author, not a statement |
| Size of b_5(delta), l. 388-389 (a remark in 4.4, not a numbered statement) | confirmed as delta -> 0 and on [delta_0, delta_1] with delta_1 < 1/3; **not confirmed at the upper end "[delta_0, 1/3)"** |

### What this confirmation covers, and what was run

- Covered: the changed places, each read in full and re-derived, and the comparison that shows nothing else
  changed. The verdicts on the unchanged statements are those of the first reading. Not covered again: sections
  2 and 3, Lemma PL, the unchanged steps of 4.3 and 5.3.
- The [C] items are on grids of q and a few delta, as in C1: they show orders of magnitude and where the
  thresholds lie, not the thresholds themselves. In these programs b is 2^B with a real B, so they compute the
  size conditions; the congruence of (S4) (i) is not part of what is computed.
- Run, all on ivory, each as `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout ... python3 -I ...'`,
  the load read in a call of its own before each (0.40, 0.43, 0.24, 0.11, 0.43): `diff_repair.py` (06:27 UTC,
  under a second; it reads this session's own record of my earlier reads, nothing else), `confirm.py` four times
  as its parts were added (06:31:20, 06:32:07, 06:33:38, 06:35:31 UTC; 1 s, 2 s, 6 s, 7 s; output
  `confirm_out.txt` is that of the last run, which has all four parts). The M4 and eventeo were not used. Nothing
  under /tmp or /dev/shm. The author's file was read, not edited.
- To note, not computations: the State lines of this report were rewritten by a short `python3 -I` text edit
  without the nice wrapper; one load reading shared its call with an append to `confirm.py` and was read again
  in a call of its own before the run.
