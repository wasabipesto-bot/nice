# PR 90 (`spaced-lifts`), referee B: attempt to break the non-unit statement; the spaced lift; the synthesis

Working files: `contrib-checks/pr90/B/` (FIRST.md written before reading the proof; my programs `ends.c`, `ref.py`,
`gen.py`, `gen_c.py`, `gen_d.py`, `gen_e.py`, `analyse.py`; job lists, outputs and analyses `jobs_*`, `out_*`,
`analyse_*.txt`). Computation on the M4 in `~/claude/contrib-check-pr90-b/` only, nice 19, at most two processes.
Contributed programs read, not run or copied. Times are from `date -u`.

## Verdicts

**(i) Non-unit statement: NOT REFUTED; PROVED AS STATED in every step I re-derived (listed below), with the
numerical ledger of §§2-6 (the tables "final mu", "margin/cost", the 19,720 bridge combinations, the 2,826 grid
triples) taken from referee A, not from me.** No digit outside the eleven classes with an end >= ceil(m/10) was
found at any modulus tested, from 10^7 to 9.6*10^9. The longest end outside the classes is **0.0761 m** above 10^9
and **0.0836 m** below it, both in the row (g, Q, t) = (4, 1, 6) that §6 treats last, exactly where the proof's
margins are thinnest.

**(ii) Synthesis: the logic is correct (conditional statement).** With PR 88's unit statement (which invokes PR 84
only at h = H in [2, 24], all inside 84's size range at m >= 10^9) and (i), the hypothesis of C12.59 holds for every
base with 10^9 <= m < 9*10^12, 5 not | m, m not = 2 (mod 4); with C12.55 above and XII14 Proposition V for the other
residues, no nice two-run number for m >= 10^9, conditional on 84, 88 and (i).

## Recordable statements

1. (i) For every m = b - 1 >= 10^9 with 5 not | m and m not = 2 (mod 4), every digit 1 <= x < m with
   g = gcd(m, x^2) > 1 and J(x) >= ceil(m/10) or K(x) >= ceil(m/10) satisfies Q x^3 = g m A + tau with gcd(A, Q) = 1
   and (g, Q, |tau|/g) one of (3,1,3), (4,1,2), (4,1,4), (4,2,4), (7,1,7), (8,1,8), (9,1,3), (9,1,6), (9,2,3),
   (9,2,6), (9,3,3) (= the eleven classes (g; Q; |tau|) of XII15 Theorem S(a) and C12.59). Written proof with a
   finite exact calculation; Lean only for two auxiliary lemmas.
2. (ii) Conditional: IF PR 84 (unit digits +-1 + a m/h, m >= 2048(h^2+2)^2) and PR 88 (no unit digit has a long end
   for m >= 10^9) hold, THEN with (i), C12.59, C12.55 and XII14 Proposition V there is no nice two-run number in any
   base with b - 1 >= 10^9.

## Gaps and slips (none fatal)

1. Not a gap in the logic, a warning on margins: the rows outside the classes are not "far" from the bar. The
   row (4,1,6) (x^3 = +-24 mod 4m) has true ends up to 0.0761 m at m = 1.05*10^9 and 0.0836 m at m = 1.44*10^7,
   matching the end-length law of XII15 §13.4, (g - 2Q)/|tau| = 2/24 = 0.0833. So the bar 0.1 is only ~17 % above
   what the row really does; the proof's own §6 margins (21250 vs 18593, 55000 vs 50524 millionths) are of that
   size and are where an arithmetic slip would bite. Referee A's interval recomputation of §6 is the decisive check.
2. §4 for g = 4: the text gives the direction caps for g = 3 only ("(1,1,44), (1,2,15), (1,3,4), (1,6,1), (2,1,2)");
   for g = 4 the caps (and hence the 28 remaining combinations) are only in `first.py`'s output. I re-derived the
   g = 3 bridge from the stated caps (below); g = 4 I did not.
3. Slip of wording: §1 says "XII15 Lemma B gives E - 4 <= m/g"; Lemma B(c) gives E - 4 <= M = m/g for an end >= E
   with E >= 8 (as used). Confirmed on data: 0 violations of end - 4 <= m/g over every end >= 8 in all my runs, and
   the bound is attained (ratio 1.0000, e.g. m = 2^30, x = 2^29 + 4, g = 16, J = m/16 + 1).

## (c) What I derived myself

- **The spaced lift, (7).** With P(t) = (1 - |t - 1/2|/a)_+, P^(xi) = e(-xi/2) a sinc^2(a xi). By Poisson,
  sum_b e(j g R b/m) P(y - g b) = (1/g) sum_{s'} P^(xi) e(xi y), xi = jR/m + s'/g: coefficients P^(xi)/g. Splitting
  jR/m + Z/g into g translates alpha + Z and using that P is supported in (0, 1), sum_n H0(n + alpha) H0(i - n - alpha)
  = int T(u)^2 e(-iu) du (T the centred tent), independent of alpha: so (1/g) sum = Y_i with Y_0 = 2a/3,
  Y_i = (1 - sinc(2ai))/(pi^2 a i^2) (I integrated by parts and get exactly this), sum_i Y_i = T(0)^2 = 1, and
  |sin(2 pi a i)| <= pi |i| (1 - 2a) gives Y_i <= 1/(2 pi^2 a^2 i^2). **What is lost:** the total absolute weight
  is 1 for every g and every shift, but the constant term (i = j = 0, s' = 0) is w a^2/g instead of w a^2; the
  other s' at i = 0 carry Y_0 - a^2/g and only linear phases s' beta (g | X makes the binomial term integral), which
  the Fejer average kills under ||j beta|| > t0/m. Loss bound re-derived: kernel <= (m/(2 T t0))^2 <= (M/(2 T0 t0))^2
  (m/T decreasing; T = floor((E-5)/2) >= m/20 - 3), tail (1/g) sum_{|s'|>Q0} H0(s'/g)^2 <= 2 g^3/(3 pi^4 a^2 Q0^3).
  Matches the "loss" line. w = .08 g makes the origin .08 a^2 = 19999.99 millionths for every g (table: 19999).
- **Lemma G divisibilities and d+:** from v_p(g) = min(v_p(m), 2 v_p(x)): v_p(tau) >= v_p(g) + 1 always; g = 8
  forces v_2(m) = 3, v_2(x) >= 2, so 64 | tau (8 | t); d in {4, 8} for g = 4, {9, 27} for g = 9. g = 2, 6 need
  v_2(m) = 1 (excluded by m not = 2 mod 4), 5 and 10 by 5 not | m. Table of §1 confirmed.
- **(4,2,2) impossible:** both 2-adic cases give 16 | tau, |tau| = 8. Confirmed (Lean `parity` states the same).
- **(11):** re-derived (m | r q^2 (l + nR) X; gcd(q^2, m) | gcd(q, m)^2; R X = g x; sum of cubes; cancel X at cost d;
  Q^2 X^2 = tau^2 mod m). The test with L^3 t^2 + N^3 g Q^2 bounds |l^3 t^2 + n^3 g Q^2| for either sign of n.
- **g = 3 bridge (§4) from the stated caps:** worst d+ g^2 r (L^3 t^2 + N^3 g Q^2) at Q = 40, t = 150 is
  32,432,400 (1,1,44), 24,664,500 (1,2,15), 16,426,800 (1,3,4), 28,601,100 (1,6,1), 9,979,200 (2,1,2), all < 10^9;
  so L^3 t^2 = N^3 g Q^2, possible only for (L,N) = (1,3), t = 9Q: Q = 9..16, i.e. **8 combinations** (as stated).
  Counts: g = 3: 1584 pairs x 5 directions = 7,920; g = 4: 2360 x 5 = 11,800; §5 pairs 416, 640, 420, 360, 990
  (Q <= Q0, t <= t0 with the t-divisibility): all as stated; kept 1+3+1+1+5 = the eleven.
- **(10) and `Translate.lean`:** G_i = s gcd(r, A + C i) re-derived (R a unit mod Z, gcd(h0/s, A) = 1,
  gcd(r, A, C) = 1); `translate` states exactly gcd(r, a + c i) | i - b under a three-term Bezout identity, which
  gives (10). Scan of `Translate.lean`: only `#print axioms` (twice); no sorry, axiom, native_decide, IO, extern,
  macro, elab. Not compiled (referee B does not compile).
- **Synthesis inputs.** PR 88 §4 calls PR 84 for x = Z + j m/H, gcd(j, H) = 1, H | m, 2 <= H <= 24, gcd(x, m) = 1:
  84's hypotheses hold and 2048(H^2 + 2)^2 <= 2048*578^2 = 684,204,032 < 10^9 for every H <= 24 (H = 1 goes to Lemma
  T, the ±2 case to 88's own progression, not to 84). C12.59's range 16,000,000 < m < 9*10^12 contains
  [10^9, 9*10^12); its eleven classes are the eleven triples with t = |tau|/g and the same gcd(A, Q) = 1; units by 88,
  non-units (g > 1) by (i) cover every digit. The proof of (i) uses m >= 10^9 only through monotone quantities
  (S, a1 = e+/M with 1/Z <= a1, T >= m/20 - 3) and XII15 Lemmas A-H, whose own size uses are XII15 ledger lines 0a-0c
  (m >= 3.6*10^6 at most): in range. I did not re-verify 84 or 88 themselves.

## Controls and attempts to break (all exact, own code)

**Digit code.** `ends.c`: high digits by long division with b = 1 + m on base-m remainder vectors; low cube digits by
the backward orbit r -> r b^(-1) mod m^3; low square digits by the b-adic recursion in 128-bit; distinctness by a
bitmap. Validated: identical to a plain-rational reference (`ref.py`) on all 4,005 digits with m <= 90; 5,002 of
5,002 sampled lines of `XII11/data/elines_1001_1e6.txt` reproduced exactly; full scans of 5 bases (b = 1017, 2049,
2187, 3457, 4097) give exactly the listed long ends. Positive control (class digits capped at ceil(m/10)): of 162 class digits at
1.2*10^7-6.1*10^8, six reach ceil(m/10): x = m - 2 at four 4P/8P moduli (class (4,1,2), tau = -8) and x = 2m/3 at
3^15, 3^17 (class (9,1,3)); so the code does see long ends where the classes predict them.

**(a) 10^9 <= m <= 9.6*10^9** (shapes: 2^30, 2^33, 3^19, 3^20, 7^11, 2^10 3^13, 2^20 3^7, 2^10 3^6 7^4, 7*3*2^26,
7*3*2^28, 3P, 4P, 8P, 9P, 7P, 16P, 27P, 12P, 56P, 36P, 63P, 84P, 28P, 24P, 72P, 4P ~ 7.9*10^9, 9P ~ 9.6*10^9, 39P,
44P, 196P, and G*q*P with q ~ 10^3 for G = 3, 4, 8, 9; P prime, P not = 1 mod 9). Digits: every g | m with g <= 81,
Q <= 8, all 0 < |tau| <= 40g (12g for g > 9): roots of Q x^3 = tau (mod g m) by Hensel lifting and CRT (random
subsets), those outside the eleven; neighbours x +- c (|c| <= 8) and x +- m/g' of class digits; x = a m/g' + c
(|c| <= 40, g' | m, g' <= 400); 6,000 random draws per modulus kept when non-unit. Plus targeted sweeps of the rows
nearest the classes: (4,1,±24), (4,3,±24), (9,1,±81), (9,1,±108), (9,2,±81), (3,1,±18), (8,2,±64), (8,1,±128),
(7,2,±49), (7,1,±98), (4,1,±32), (4,1,±40), (3,2,±9), (9,3,±54), (9,4,±27), (3,1,±27) at 30 moduli, and all roots
of (4,1,±24), (9,1,±81), (9,1,±108), (3,1,±18) at 36 further moduli spread log-uniformly over [10^9, 10^10].
**Covered:** 171,152 non-unit digits outside the classes at 34 moduli >= 10^9 (main run, 212,728 digits with the two
smooth moduli below 10^9), plus 196 + 141 targeted digits at about 40 + 36 further moduli, every end computed exactly to its
first collision (cap L - 1). **No end >= ceil(m/10) outside the classes.** Longest end outside the classes above
10^9: **0.076123 m**, m = 1,050,002,236 = 4P, x = 214,011,470, x^3 = -24 (mod 4m), J = 79,929,463, K = 6,687
(row (4,1,6)); then 0.071592 (m = 7.9*10^9, 4P, x^3 = 24), 0.0696, 0.0681, 0.0662 (all (4,1,6)). Best per g (main
run): g = 3 0.0449 ((3,1,6)), g = 7 0.0455, g = 8 0.0602 ((8,2,8)), g = 9 0.0583 (2x^3 = -81 mod 9m, (9,2,9));
targeted: (9,1,12) 0.0554, (9,1,9) 0.0466, (3,1,6) 0.0486, (7,2,7) 0.0467, (8,1,16) 0.0417. Neighbours of class
digits: <= 0.0625 (g = 16 digits at m = 2^30, exactly m/16 + 1, Lemma B(c)); x = a m/g' + c: <= 0.0515; random
non-units: <= 0.0008. 12,728 digits were computed twice by separate processes with identical output.

**(b) 10^7 <= m < 10^9** (36 moduli of shapes 3P, 4P, 8P, 9P, 7P, 12P, 36P, 27P, 56P at 1.2*10^7, 4.5*10^7,
1.7*10^8, 6.1*10^8, plus 2^24, 2^27, 3^15, 3^17, 7^9, 7*3*2^20, 7*3*2^24, 2^12 3^10, and the smooth 2^8 3^9, 2^6 3^4 7^3
(below 10^7); same digit families; 199,856 digits; also, from the set (a) job list, 2^4 3^4 7^3 13^2 = 75,125,232 and
2^2 3^12 7 13 = 193,444,524, 41,576 digits) and a sweep of all roots of (4,1,±24), (9,1,±81), (9,1,±108), (3,1,±18)
at 209 moduli in [10^7, 10^9] (526 digits). **No end >= ceil(m/10) outside the classes.** Longest: **0.083633 m**,
m = 14,447,564 (4P), x = 770,710, x^3 = 24 (mod 4m), J = 1,208,299; next 0.0801 (m = 39,046,492), 0.0751
(m = 2.07*10^8), all in the row (4,1,6). Other rows: (3,1,6) 0.0556, (9,1,12) 0.0555, (9,1,9) <= 0.054, (8,2,8)
0.0627, g = 16 digits exactly m/16 (Lemma B(c)). So below the claim the rows outside the classes stay under the
law (g - 2Q)/|tau| plus a small excess (0.0836 vs 0.0833 at 1.4*10^7) and no long end outside the classes appears in
my sample; this is consistent with the exact run (`ends_by_class.txt`: to 1.6*10^7 only (4,1,8), (3,1,9), (4,1,16),
(9,2,27), (9,1,27) occur among ends >= ceil(L/2)). It does not show that 10^9 is needed; it shows the closest
competitor row, (4,1,6), is at ~0.084 m for all sizes tested.

## Not checked

The numerical ledger of §§2-6 (every "final mu", margin and cost, `first.py`/`grid.py`/`fourier.py` outputs, the
g = 4 direction caps and the 28 g = 4 combinations, §6's Lemma C two-range bound (13) as computed); XII15 Lemmas A,
B(d), C, E, F, H and Corollary A as used in (6), (9) and §5 (cited, not re-derived; only their size hypotheses
checked); PR 84 and PR 88 themselves. My samples are not exhaustive: moduli of other shapes (e.g. 9*2^i*7, 49*P),
other relations with Q > 8 or |tau| > 40g, and digits without any small relation were covered only by random draws.

## Rule breaches

None known. Nothing on ivory beyond seconds-long niced analyses; nothing under /tmp or /dev/shm; at most two compute
processes on the M4 at any time (the generator ran before the digit process in each pipeline).
