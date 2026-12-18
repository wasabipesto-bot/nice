# PR 62 (`smooth-bridge`, issue 61): referee B

Referee B (Claude Opus 5.5), 2026-12-18, started 02:44 UTC, finished 05:20 UTC. Contribution read at `3184abf` in
`~/projects/niceness-conjectures/contrib/lumen/smooth-bridge/`. Working files: `contrib-checks/pr62/B/` on ivory (M4 outputs copied to `B/m4out/`) and
`~/claude/contrib-check-pr62-b/` on the M4 (all programs my own; no contributed program was run or copied).
Statement and expectations written before reading the proof: `B/FIRST.md`.

## Verdict

**PROVED AS STATED.** I found no gap and no error that changes anything. The finite part is independently confirmed:
my own list enumeration reproduces the contribution's digit counts exactly at all 591 bases, and my own certifier
finds two equal digits inside the window for both ends of every listed digit at 19 bases spread over the range
(a 300,000-digit sample at a 20th), with every cube-cube witness and a sample of the square-cube ones re-checked
with Python big integers. All-digit brute force with my own program at the four smallest
members I could afford (17,006,112; 17,915,904; 28,311,552 = smallest j = 3; 38,263,752 = smallest i = 3) finds no
digit with an end ≥ E.

## Statement that may be recorded

For every b with b − 1 = m = 2^i·3^j, i, j ≥ 3, 16,000,000 < m < 10¹⁶ (591 bases; smallest 17,006,112 = 2^5·3^12,
largest 9,882,774,340,543,152 = 2^4·3^31), every digit 0 ≤ x ≤ m has J(x) < E and K(x) < E, E = ⌈0.0888·m⌉; hence
(by [C12], XII2 §0) there is no nice two-run number in these bases. Inputs: [C12]; XII5 §0 and Lemmas 1–9;
XII16 Lemmas 1–2 and Corollary 5(a), (b), (d); a finite computation (lists + witnesses). It does not use pull
request 60, the exact run, or the five rows.

## Coverage of the family 2^i·3^j (i, j ≥ 0) if pull request 60 also stands

- m ≤ 15,999,999 (b ≤ 16,000,000): the exact run C12.44 (includes the 97 members with i, j ≥ 3 up to 15,925,248, and
  the base-10 exception m = 9).
- i ≥ 3, j ≥ 3: 16,000,000 < m < 10¹⁶ this PR (591 bases); m ≥ 10¹⁶ PR 60. No member equals 10¹⁶ (5 ∤ m).
- i = 0: 3^e, e ≥ 16 C12.35 (3^15 = 14,348,907 in the run). i = 1: m ≡ 2 (mod 4), XII14 Proposition V.
  i = 2: 4·3^j, j ≥ 14 C12.38 (4·3^13 in the run). j = 0: 2^e every e, C12.37 (2^24 = 16,777,216 is its first
  member above the run). j = 1: 3·2^i, i ≥ 23 C12.41 (3·2^22 = 12,582,912 in the run). j = 2: 9·2^i, i ≥ 21
  C12.39/C12.40 (9·2^20 = 9,437,184 in the run).
- Nothing is left over: every (i, j) with m > 16,000,000 falls in exactly one of these. (b ≡ 1 mod 5 never occurs:
  5 ∤ m.)

## The exclusion

[C12] gives u + v = L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c), so max(K(a), J(c)) ≥ ⌈L/2⌉ ≥ (m + 1)/10 > 0.0888·m, and since
⌈L/2⌉ is an integer, ⌈L/2⌉ ≥ ⌈0.0888·m⌉ = E (E as computed, (888m + 9999) div 10000, is exactly this ceiling). So
"both ends < E for every digit" excludes every two-run word. Digits 0 and m: XII5 §0 (J(0) = 0, J(m) ≤ 1, K(m) = 2).

## Completeness of the necessary list (my derivation)

**Windows.** I derived the digit forms myself (high square A = [B + (j−1)s]_m, digit A + [A + s ≥ m]; low square
digit j ≥ 2 = m − A − [A + s ≥ m], A = [B − (j+1)s]_m, the carry from j = 0 stopping at j ≤ 1 for 0 < x < m; cube
digit at k = ⌊b·[b^k x³]_{m³}/m³⌋) and checked them against big-integer n², n³ for n = x·R_v and long division
(`B/refdigits.py`, `B/val.sh`, `B/val2.sh`: 631 (m, x) cases × 4 rows × 30–40 positions, 0 mismatches; 112,750
positions of the Python forms, 0 mismatches). The contribution's windows (squares j ∈ [2, E−3], cubes k ∈ [−E, −1]
low and [2, E−5] high) are subsets of the true ones (z₂ ≤ 1, z₃ ≤ 2), so a repeat inside them is a valid certificate.

**Case table.** The square positions 2…E−3 give E − 4 ≤ m/g (period m/gcd(s, m) and gcd(s, m) = g), so
g ≤ m/(E − 4) < 11.3. With v₂(g) = min(2v₂(x), i), v₃(g) = min(2v₃(x), j) and i, j ≥ 3: g ∈ {1, 4, 9} or g = 8 when
i = 3 and 4 | x; 36 and 16, 27 excluded. So x is a unit, x = 2y (y prime to 3, odd unless i = 3), or x = 3y (y prime
to 6), and d = gcd(x³, m) = 1, 8, 27. This is exactly §1's table; no class is missing.

**Nonunits (§2).** Re-derived step by step:
- (1): P even: q = 2, D = 1, relation 2·dY = m·dH + dt with t = 2Z − m ≡ 2 (mod 4), H odd; gcd(2t, m/d) ∈ {2, 4}
  divides 2H − t, so integer walls exist with step ≤ m/16; the form used is XII16 Cor 5(b) (pairs c ∓ qD, c ∓ 3qD,
  q·D = 2) — the TRUE form, not the false (2, 4) form at q·D = 2; size |τ|(12 + 4/m) ≤ m ⟸ d(12 + 4/m) ≤ B₀
  (96.000… ≤ 97, 324.000… ≤ 325). P odd (d = 8, i = 3 only): q = 1, D = 3, Cor 5(d) at q·D = 3, 2|τ|·9 ≤ m ⟸
  72w ≤ 1; walls of step P since 3 ∤ t.
- (2): Lemmas 1 (type H, j = 1, q·D odd) and 2 of XII16 at two consecutive centres; the difference of the two
  left phases is (bY(2k + P − 1)/2 + bY/m)/D, whose D-multiple is z + [P even]/2 mod 1, so its distance to ℤ is
  ≥ w/(2D) > η. Correct; gcd(t, P) = 1 holds in every class including i = 3, y even. **Exact test**
  (`B/lemma2_test.py`): 2,049 centre configurations satisfying the hypothesis of (2) at m = 3,456, 5,832,
  17,006,112, 38,263,752 (P odd) and 4,941,387,170,271,576 (i = 3), cube digits by big integers: 0 failures.
- Dirichlet + reduction (gcd(k, A) = 1, t ≠ 0 since P > K₀ and gcd(Z, P) = 1), (2) forces gcd(k, 6) > 1;
  `Adjust.lean`'s `adjust` has exactly the hypotheses the text needs (k t < m from |t|/m ≤ 1/(K+1), m ≤ (Q−k)t the
  negation) and its conclusion (0 < q ≤ Q, unit6 q, |qz − mH| ≤ t) contradicts (2); negative t by negation. Read in
  full; scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`,
  `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit (only `#print axioms adjust`). Not
  compiled (referee A's task).
- The W₀ restriction: k·w + 2|t|/m < 2.02dD² + 2 (the text's "+3" is looser and still < W₀ + 1).
- Every scalar comparison (Q > K₀, P > K₀, m/16 + 12 ≤ E − 6, P + 9 ≤ E − 6, ⌈2.02dD²B₀⌉ ≤ K₀ (14,108; 17,726),
  β ≤ 1.01, 2P + QD ≤ E − 6) asserted exactly at all 591 bases by `B/mylist.py all` (`B/all_out.txt`).

**Units (§3).** XII5 Lemmas 5–8 as read; the new Lemma 9 constant c = 2 for units re-derived: with |Δ| ≤ m − 1 and
b/n = D(1 + 1/m), a positive Poisson term needs Δ + vD ∈ {0, ±1}, +1 only if Δ > m/2 and −1 only if Δ < −m/2; with
a_i fixed only one can occur, so at most 2 residues of i′ mod D, and M(D) = 4(1 + D/T)b/m − 1/2 (with n₂ ≥ T/2).
Correct. The bounds B(r), the θ < .01 step (sin πθ ≥ 3.14θ) and the intervals (r odd: q = p, u = t; r even: q = 2p,
u = 2t, H odd) follow. The two deletions are valid uses of Cor 5(d) (D = 27, q·D ≥ 27 odd, step m/27) and Cor 5(a)
(D = 3, q·D ≥ 6, τ ≡ 2 mod 4, step m/12). **Recomputed** with my own weights (chain of divisors, γ by bisection,
exact check of (3) for EVERY divisor r of m, squared comparisons for √): (3) holds at all 591 bases; the bases where
Σu > m are exactly eleven: 17,915,904; 20,155,392; 23,887,872; 26,873,856; 35,831,808; 40,310,784; 53,747,712;
71,663,616; 80,621,568; 107,495,424; 161,243,136 (all i ≥ 10, 6 ≤ j ≤ 9, m < 2·10⁸: a long chain of small prime
powers keeps B(r) above f₀, γ falls to ≈ 0.011–0.016 and r up to 7,776 is listed).

**Reduction to 301,581,546 digits.** No symmetry or congruence beyond the lists themselves: the union of the
intervals per class, cube roots (unique mod 2^i for odd Z, four even residues mod 8 at i = 3, three roots mod 3^j
for Z ≡ ±1 mod 9), x = e·y < m, deduplicated within each class. My enumeration (own root code: 2-adic power,
3-adic Hensel, CRT; validated against direct enumeration of all y at 5 bases, `listcheck`, 0 missing) gives at all
591 bases: units 271,708,482, e = 2 28,807,020, e = 3 1,066,044, total 301,581,546 (`count_all.txt` on the M4),
**identical to the contribution's table**.

## Brute force (own program `B/bf.c`, all digits, true windows and the contribution's windows)

- All 97 members with i, j ≥ 3 below the range (216 … 15,925,248): digits with an end ≥ E (true windows) only at
  m = 216 (31 ends) and 432 (7 ends); none at the other 95 (m = 648 … 15,925,248). (`bf_out.txt`, `chain2_out.txt`
  on the M4.)
- In the claimed range, every digit 1 ≤ x < m at 17,006,112 (559 s), 17,915,904 (591 s), 28,311,552 (1,025 s) and
  38,263,752 (1,463 s): no end ≥ E, in the contribution's windows or in the true ones. This confirms the theorem at
  these four bases independently of the list method.
- So completeness cannot be tested against real long ends here: from m = 648 up no digit of the family reaches the
  bar at all, and the list method's hypotheses (Q > K₀) start only near 8·10⁶. The brute force confirms the theorem
  directly where it runs.
- Exact end lengths (`bf len`) of the PR-60 class x = 3y, y³ ≡ ±1 (mod m/6) (x = k·m/6 ± 3, k = 0…5) at 8 members
  between 1.7·10⁷ and 2.1·10⁹: the longest end is 0.0278·m (= m/36, at i = 3); typical values m/72, m/144; far below
  E. (Output in `chain2_out.txt`.)

## Independent certifier (`B/cert.c`, own lists from `B/mylist.py`)

Bases (i, j): 17,006,112 (5,12, smallest); 17,915,904 (13,7, direct); 20,155,392 (10,9, direct); 28,311,552
(20,3, smallest j = 3); 38,263,752 (3,14, smallest i = 3); 161,243,136 (13,9, largest direct; 300,000-digit random
sample); 509,607,936; 3,057,647,616; 19,591,041,024; 27,894,275,208 (3,20); 28,991,029,248 (30,3);
99,179,645,184; 1,004,193,907,488; 4,518,872,583,696 (the base of the contribution's special record);
10,030,613,004,288; 100,192,997,081,088; 1,014,454,095,446,016; 4,941,387,170,271,576 (3,31);
7,599,824,371,187,712 (48,3); 9,882,774,340,543,152 (4,31, largest). Every listed digit at the other 19 bases.

| m | listed digits | ends | sq–cube | cube–cube (probe) | cube–cube (wall) | uncertified |
|---|---:|---:|---:|---:|---:|---:|
| 17,006,112 | 185,565 | 371,130 | 371,109 | 20 | 1 | 0 |
| 17,915,904 | 6,057,066 | 12,114,132 | 12,114,038 | 94 | 0 | 0 |
| 20,155,392 | 6,796,678 | 13,593,356 | 13,593,253 | 102 | 1 | 0 |
| 28,311,552 | 82,981 | 165,962 | 165,943 | 18 | 1 | 0 |
| 38,263,752 | 145,853 | 291,706 | 291,680 | 24 | 2 | 0 |
| 161,243,136 (sample) | 300,000 | 600,000 | 599,999 | 1 | 0 | 0 |
| 509,607,936 | 54,906 | 109,812 | 109,806 | 4 | 2 | 0 |
| 3,057,647,616 | 51,256 | 102,512 | 102,506 | 3 | 3 | 0 |
| 19,591,041,024 | 51,619 | 103,238 | 103,230 | 2 | 6 | 0 |
| 27,894,275,208 | 97,217 | 194,434 | 194,428 | 0 | 6 | 0 |
| 28,991,029,248 | 50,734 | 101,468 | 101,458 | 0 | 10 | 0 |
| 99,179,645,184 | 51,216 | 102,432 | 102,423 | 4 | 5 | 0 |
| 1,004,193,907,488 | 50,852 | 101,704 | 101,698 | 0 | 6 | 0 |
| 4,518,872,583,696 | 50,040 | 100,080 | 100,074 | 0 | 6 | 0 |
| 10,030,613,004,288 | 51,334 | 102,668 | 102,660 | 2 | 6 | 0 |
| 100,192,997,081,088 | 50,851 | 101,702 | 101,696 | 0 | 6 | 0 |
| 1,014,454,095,446,016 | 51,150 | 102,300 | 102,294 | 0 | 6 | 0 |
| 4,941,387,170,271,576 | 97,473 | 194,946 | 194,938 | 2 | 6 | 0 |
| 7,599,824,371,187,712 | 50,843 | 101,686 | 101,675 | 1 | 10 | 0 |
| 9,882,774,340,543,152 | 50,028 | 100,056 | 100,049 | 1 | 6 | 0 |

The witnesses are positions found by my own search (cube positions + inversion of the square progression; cube
repeats among probed positions; reflection walls over q ≤ 40 and every divisor D of m). Digits by 128-bit base-m
limb arithmetic, validated against Python big integers at 180 random (m, x, k) across the range. Python re-check
(`B/verify_w.py`, big integers, window bounds asserted): all 278 probe and 89 wall cube–cube witnesses and 14,695
sampled square–cube witnesses, 0 failures. In a first pass my wall search capped the divisor at about E/24 and left
2 low ends uncertified at each of four bases with i ∈ {3, 4} (x = 2m/3 ± 3 = 3(2m/9 ± 1), for which x³ ≡ ±27 mod m);
with every divisor allowed they are certified by a cube repeat at gap 3^(j−2) (D = 3^(j−2), the divisor the
contribution's `verify.py` also lists). This was a limit of my search, not of the contribution.

## Slips

None that changes a statement. (§2.3's bound "+3" could be "+2"; harmless.)

## What was not checked

- XII5 Lemmas 2–8, XII16 Lemmas 1–2 and Corollary 5 are relied on as stated in their readings (allowed by the
  assignment); I checked only that each use matches the stated form and hypotheses.
- The full witness replay at all 591 bases (referee A); I certified 20 bases. Lean not compiled (referee A).
- My unit lists use my own γ (bisection); they give the same digit counts as the contribution at every base, but I
  did not compare the lists entry by entry with theirs (their programs were not run).

## Rule breaches

None. Nothing written under /tmp or /dev/shm; computation on the M4 in `~/claude/contrib-check-pr62-b/` (one
process at a time, nice 19); on ivory only checks of seconds (niced, capped). Two of my own M4 processes were
stopped by recorded PID to reorder the queue (runbf.sh 57535 / bf 60965; chain.sh 61130 / bf 62041).
