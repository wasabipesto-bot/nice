# Referee report: `W3/P1T-SMALL-PRIMES.md` (Theorem 3, Lemma D, Proposition H; §3, §4)

*Independent referee, working alone. Evidence in `W3/pt2-ref/`. Labels [P], [C], [J], [L].*

## State and next step

State at Thu Dec 24 06:43:10 AM UTC 2026 (`date -u` in the same call). Started 06:15:02 UTC. **Finished.**
- Lemma D, Proposition H: proved as stated (§2). Lemmas V, W, W4: proved as stated (§5). Theorem 3: proved, on
  Proposition H [P] and exact integers counted by three programs (§3, §7).
- §4 of the text: T_1 … T_13 of b = 26 and all 90 class sizes of depth ≤ 12 recounted by my own program: equal (§4).
- Proposition H part by part against exact trees: b = 10, 14, 22, 26, all to full depth, J = 2, 3, 4: 0 parts below
  the true class size (§4).
- Nothing of mine runs anywhere. M4: PID 7608 (started 06:20:23 UTC) ended; its marker `ALLDONE` holds
  06:38:30 UTC; process gone at the last look. Left on the M4 in `~/claude/w3-pt2-ref/`: 33 files, 256 KB (`rref.c`,
  `rref`, `run_m4.sh`, `run.log`, `START`, `ALLDONE`, `tree_22_K11.txt`, `out26_0..25.txt`); no process.
- Next step (not mine): the director's decision on recording Theorem 3 and Corollary 4.

## 1. Verdicts

| item | verdict | kind of evidence |
|---|---|---|
| Lemma D (a) | proved as stated | [P] read line by line against P1T §1, Lemma 3′ (a), (b) |
| Lemma D (b) (halving along prescribed levels) | proved as stated, including the node-dependent mixed pattern Proposition H uses | [P] |
| Proposition H (B_k and B°_k) | proved as stated; every depth-k node lies in exactly one part; Theorem C used only at 2m + 3 ≤ j ≤ k − 1 ≤ q − 1, inside its hypotheses | [P]; tested part by part on exact trees [C] |
| §2.3 table (144 integers, 16 primes) | confirmed exactly by my own program | [C] `rref.c`, all 16 primes 5 ≤ q ≤ 61 |
| B°_k ≤ T_1·P_k, 5 ≤ k ≤ q, J = 4 | confirmed exactly at all 16 primes; largest ratios equal the author's to four places | [C] `beval.py`, Fractions |
| Theorem 3 | proved, resting on Proposition H [P] and the 5 + 3 integers per prime [C] counted by three programs (author's two, mine) | [P] + [C] |
| Corollary 4 | follows from Theorem 3 and MID Theorem 1 | as its sources |
| Lemma V (a)–(d) | proved as stated | [P], full reading |
| Lemma W | proved as stated | [P], full reading |
| Lemma W4 | proved as stated | [P], full reading |
| §3.4 | not refereed (computed remarks; (iii) is floating point); only the J = 3 and J = 2 figures of §2.3 were re-evaluated (agree) | partly [C] |
| §4: T_1 … T_9 of b = 26 | agree with the record (T_1 … T_8) and `W3/pt-ref/rt_26_K8.txt` (T_9) | read |
| §4: T_10 … T_13 of b = 26 | confirmed by my own count; the product bound at q = 13 and T_{i+1} ≤ (b − 2i)T_i at b = 26, 1 ≤ i ≤ 12, now by two independent programs | [C] |
| §2.4 / §3.3 per-node tests (`wtest.c`) | not re-run; replaced for Proposition H by my class-level comparison | — |
| Lemma W, W4 as used in §3.4 (ii), (iii) | statements proved; the numbers of §3.4 not re-evaluated | [P] / not checked |

## 2. Lemma D and Proposition H, line by line [P]

Definitions checked at the source: node, letters, children, d₂, d₃ (P1T §1); unit / even node (P1T Lemma 1); Π₂, Π₃
and the bijections τ ↦ d₂ onto E_{Π₂}, τ ↦ d₃ onto E_{Π₃} (P1T Lemma 3′ (a)); m(r) = min(v₂(r mod 2ⁱ), i) and
X_{i,m} (P1T §5; MID §1 adds the capped class m = i, the same as the text's); Theorem C (P1T §5, hypothesis
1 ≤ i < b/2 = q and 1 ≤ m ≤ (i − 3)/2, statement Σ_{X_{i,m}} ch ≤ (b − 2i)|X_{i,m}| for the whole class).
The text's state (f₀, f₁) = (q − e, q − (2i − e)) equals MID's.

**Lemma D (a).** For an even node M of depth j, Lemma 3′ (a) gives d₂(t), d₃(t) as functions of τ = t mod q,
bijective onto E_{Π₂}, E_{Π₃}. Hence every child adds one letter of parity Π₂ and one of parity Π₃: all children have
the same state, as listed. ch ≤ 2·g_{Π₂} and ch ≤ 2·g_{Π₃} (each τ is two digits t). Type (0,0) with g₀ ≤ 1 or a mixed
type with min = 0 has no child (two distinct free letters of the needed parities do not exist), which is the text's
"a child exists only if that state has no negative entry" — for type (0,0) with g₀ = 1 the child state (−1, g₁) is
negative, so the clause is exact. Then ch·D_{n−1}(child state) ≤ the matching term ≤ D_n. Induction on n. Correct.

**Lemma D (b).** t and t + q (t < q) are the two digits of one τ; they are children together or not; q odd gives them
opposite parities; so at a prescribed level exactly ch/2 children are admitted, whatever parity is prescribed and
whatever node it depends on. The prescribed set is a set of LEVELS, so every admitted child sees the same number
p or p − 1 of prescribed levels below it; induction gives 2^(−p). Correct. No property of the prescribed parity
other than "one of the two" is used, so the mixed pattern of Proposition H (stay, …, stay, leave; the parity depends
on x = R/2^j) is covered.

**Proposition H.**
- Units: Lemma 2 gives ch ≤ b − 2j at every unit node; children of unit nodes are unit nodes (r₀ fixed). Correct.
- Transitions: for m(R) = m < j, 2^j | b^j gives v₂(R + t·b^j) = m. For R = 2^j·x (R the representative in
  [0, b^j)), R′ = 2^j(x + t·q^j), and q^j odd: capped at depth j + 1 iff t ≡ x (mod 2), otherwise v₂(R′) = j, class
  X_{j+1,j}. This is MID (1.1). Correct.
- (2.1): Theorem C needs 1 ≤ m ≤ (j − 3)/2 and j < q. In the class m < J the levels used are j = i_m, …, k − 1 with
  i_m = max(J, 2m + 3) ≥ 2m + 3 and k − 1 ≤ q − 1; in the class J ≤ m < k the same with i_m = 2m + 3. Inside the
  hypotheses. Correct.
- Class m < J: X_{k,m} is exactly the set of depth-k descendants of X_{J,m} (both directions by the transition
  rule). Lemma D (a) to depth i = min(k, i_m), then (2.1). n_m ≥ 0 since k > J and i_m ≥ J. Correct.
- Class J ≤ m < k: v₂(R) = m exactly (m < k); the depth-j ancestor R mod b^j has 2^j | it iff j ≤ m; so the
  ancestors at depths J, …, m are capped and the one at depth m + 1 is in X_{m+1,m}, after which the class stays m.
  The prescribed levels are J, …, m (p = m − J + 1); they lie below depth i = min(k, 2m + 3) since m + 1 ≤ k and
  m + 1 ≤ 2m + 3. Conversely every depth-i descendant along such a branch is in X_{i,m}. Lemma D (b) applied to the
  capped nodes of depth J (the set X_{J,J}, so S(J, ·)), then (2.1). Correct.
- Capped class X_{k,k}: k − J levels "stay". Correct.
- Coverage: depth-k nodes = units ⊔ X_{k,1} ⊔ … ⊔ X_{k,k}; the parts are m < J, J ≤ m < k, m = k: each class once.
  (For J = 1 the first sum is empty.) The weights 2^(−(m−J+1)) (J ≤ m < k) and 2^(−(k−J)) sum to 1. Correct.
- B ≤ B°: every even node has e ≥ 2 (its two depth-0 letters r₀², r₀³ mod b are even and distinct), e ≤ 2J, and
  e ≤ q, 2J − e ≤ q (distinct letters), so its D_n is ≤ D°_n. Correct.
- k ≤ q is used (Theorem C's j < q); for k > q both sides of Theorem 3 vanish (T_k = 0 since 2k > b; P_k has the
  factor b − 2q = 0). Correct.

I found no error and no gap in §2.1–§2.2. (Minor, wording only: §2.2's "S°(m, n) = |X_{J,m}|·D°_n ≥ S(m, n)" is
the claim proved at the end of the proof; nothing else.)

## 3. The numbers, independently [C]

**Program.** `W3/pt2-ref/rref.c` (mine; written from P1T §1; no code shared with `W3/pt2/*`, `W3/pt/ptree.c` or
`W3/pt-ref/rt.c`). Method different from the author's two: each node carries R and the exact quotients
⌊R²/b^k⌋, ⌊R³/b^k⌋ reduced mod b^(K−k); a child's quotients are ⌊R²/b^k⌋ + 2Rt + t²b^k and
⌊R³/b^k⌋ + 3R²t + 3Rt²b^k + t³b^(2k), the new digit is their residue mod b; the survival test uses the residue mod b,
and every surviving child's digits are compared with the full quotient (counter M) and, with `check`, with
(R′)² mod b^(k+1), (R′)³ mod b^(k+1) computed directly: M = 0 in every run. Class m = min(v₂(R), k) from the exact R.
Evaluation `W3/pt2-ref/beval.py` (mine; D_n, D°_n, S, S°, B_k, B°_k from the text's §2.1–§2.2 formulas; Python
integers and Fractions; asserts T_k = U_k + Σ_m |X_{k,m}| and Σ_e E = |X_{k,m}|).

**Depth-4 integers** (`d4_<b>.txt`, all 16 primes 5 ≤ q ≤ 61, ivory, each run a few seconds, 29 s in total):
T_1 … T_4, U_4, |X_{4,1..4}| equal to the §2.3 table: 144 numbers, 0 differences (`cmp_author.py`,
`cmp_author_out.txt`). The letter tallies E_4[m][e] and the unit tallies by e are also equal to the author's
`tally_<b>_4.txt` at all 16 primes: the "no second implementation" of §2.4 / §7 is now a second one.

**B°_k at J = 4** (`beval_J4.txt`): B°_k ≤ T_1·P_k for every 5 ≤ k ≤ q at all 16 primes (exact); T_k ≤ T_1·P_k for
k ≤ 4. Largest ratios, mine (exact value truncated / rounded up at the 4th place) beside the author's:

| q | mine: max B°_k/(T_1P_k) | rounded up | author | at k | mine: max B_k/(T_1P_k) | author |
|---|---|---|---|---|---|---|
| 5 | 0.1796875 | 0.1797 | 0.1797 | 5 | 0.1520 | 0.1520 |
| 7 | 0.776875 | 0.7769 | 0.7769 | 7 | 0.3778 | 0.3778 |
| 11 | 0.8877276579 | 0.8878 | 0.8878 | 11 | 0.5690 | 0.5690 |
| 13 | 0.9197533498 | 0.9198 | 0.9198 | 13 | 0.6546 | 0.6546 |
| 17 | 0.8814593081 | 0.8815 | 0.8815 | 17 | 0.7115 | 0.7115 |
| 19 | 0.8710186972 | 0.8711 | 0.8711 | 19 | 0.7270 | 0.7270 |
| 23 | 0.8720396820 | 0.8721 | 0.8721 | 23 | 0.7606 | 0.7606 |
| 29 | 0.8922031658 | 0.8923 | 0.8923 | 29 | 0.8069 | 0.8069 |
| 31 | 0.8936986202 | 0.8937 | 0.8937 | 31 | 0.8148 | 0.8148 |
| 37 | 0.9080494346 | 0.9081 | 0.9081 | 37 | 0.8426 | 0.8426 |
| 41 | 0.9182396026 | 0.9183 | 0.9183 | 41 | 0.8598 | 0.8598 |
| 43 | 0.9164699876 | 0.9165 | 0.9165 | 43 | 0.8611 | 0.8611 |
| 47 | 0.9224969262 | 0.9225 | 0.9225 | 47 | 0.8725 | 0.8725 |
| 53 | 0.9331553145 | 0.9332 | 0.9332 | 53 | 0.8884 | 0.8884 |
| 59 | 0.9353964697 | 0.9354 | 0.9354 | 59 | 0.8963 | 0.8963 |
| 61 | 0.9415432852 | 0.9416 | 0.9416 | 61 | 0.9028 | 0.9028 |

The least room is q = 61 (0.9416) and, among the nine primes, q = 13 (0.9198) and q = 41 (0.9183): about 8 %.
The J = 3 and J = 2 figures of §2.3 also agree (`beval_J3.txt`, `beval_J2.txt`: J = 3, B_k: 0.9170, 0.9092, 0.9036,
0.9063, 0.9245, 0.9251, 0.9360, 0.9448, 0.9421 at the nine primes, passes at all 16; J = 3, B°_k: fails for q ≤ 19,
1.1060 at q = 13, 1.0078 at q = 19; J = 2, B_k: fails at all 16, 1.1558 at q = 13, 1.0034 at q = 43).

**What is shared.** Only the definitions (P1T §1) and the formula of B_k, B°_k (the text's §2.2, which §2 above
checks against the proof). No code; a different digit method from `tally.c` (incremental formula, 128-bit) and
`cert.py` (Python, (R′)² mod b^(i+1)). The earlier referee's `rt.c` was not used for the numbers.

## 4. Exact trees: b = 26 in full, and Proposition H part by part [C]

**b = 26, own count.** `rref 26 13 r0` for r0 = 0..25 on the M4 (PID 7608, one process, nice 19; 06:20:23 to
06:38:30 UTC including the b = 22 run), summed by `merge26.py` into `W3/pt2-ref/tree_26_K13.txt`; digit-check counter
M = 0 in all 26 files. Comparison `cmp26.py` → `cmp26_out.txt`:

| k | T_k(26), mine | author §4 | T_k/(T_1P_k) | T_{k+1}/((b−2k)T_k) | independent programs |
|---|---|---|---|---|---|
| 1 | 22 | 22 | 1 | 0.9034 | record + rt.c + ptree + rref |
| 2 | 477 | 477 | 0.9034 | 0.8101 | same |
| 3 | 8 501 | 8 501 | 0.7318 | 0.7304 | same (+ tally.c, cert.py) |
| 4 | 124 182 | 124 182 | 0.5345 | 0.6533 | same (+ tally.c, cert.py) |
| 5 | 1 460 388 | 1 460 388 | 0.3492 | 0.5771 | record, rt.c, ptree, rref |
| 6 | 13 485 392 | 13 485 392 | 0.2016 | 0.4999 | same |
| 7 | 94 382 112 | 94 382 112 | 0.1008 | 0.4231 | same |
| 8 | 479 208 297 | 479 208 297 | 0.04263 | 0.3462 | same |
| 9 | 1 658 857 420 | 1 658 857 420 | 0.01476 | 0.2692 | rt.c (`rt_26_K8.txt`), ptree, rref |
| 10 | 3 572 862 338 | 3 572 862 338 | 0.003973 | 0.1923 | ptree, rref |
| 11 | 4 122 356 277 | 4 122 356 277 | 7.64·10⁻⁴ | 0.1154 | ptree, rref |
| 12 | 1 902 776 240 | 1 902 776 240 | 8.82·10⁻⁵ | 0.03847 | ptree, rref |
| 13 | 146 416 039 | 146 416 039 | 3.39·10⁻⁶ | — | ptree (children of depth 12), rref |

(rt.c = the earlier referee's, ptree = the first assignment's `W3/pt/ptree.c` as run by the author, rref = mine;
"record" = T_1 … T_8 as quoted in MID §6.) Also the 90 class sizes (units and X_{i,m}, i ≤ 12) of the author's
`tree_26.txt`, summed over r0, equal mine: 0 differences. So T_10 … T_13 no longer rest on one program; the text's
consequences (1), (2) of §4 (product bound at q = 13 by count; Conjecture T level by level at b = 26) now come from
two independent programs [C].

**Proposition H against exact trees** (`beval.py --parts`; my own full trees b = 10 (depth 5), 14 (7), 22 (11),
26 (13)): every part of B_k (unit part U_J·Π(J,k); class m < J; class J ≤ m < k; capped class) against the true size of
that class at every depth J < k ≤ q, for J = 2, 3, 4: 109 (b = 10, 14) + 203 (b = 22) + 284 (b = 26) = 596
comparisons (`parts_small.txt`, `parts_full.txt`), **0 parts below the true count**; largest true/part 0.803 (b = 26,
J = 2, k = 3, unit part); largest T_k/B_k 0.775. Since B°'s parts dominate B's, the same holds for B°. This tests
Lemma D (b) in the mixed pattern at class level (each class J ≤ m < k is exactly that pattern).

## 5. §3 (Lemmas V, W, W4): read in full [P]

Not used by Theorem 3; I nevertheless read every line.
- **Lemma V.** (a) parities; (b) twins t, t + q have equal d₂ (2r₀q = r₀b) and opposite types; bijections by CRT and
  gcd(3r₀², b) = 1; (c) the counts f_π (type A, needs two free letters of parity π) and min(f₀, f₁) (type B);
  (d) for j ≥ 2 the term t²b^(2j) vanishes mod b^(j+2), digits j, j+1 of the child's square are the low digits of
  ⌊R²/b^j⌋ + 2Rt, 2Rt ≡ 2r₀t (mod 2b), w(t + q) = w(t) + r₀b flips ⌊w/b⌋ (r₀ odd); mod 4: b ≡ 2 (mod 4) gives
  ⌊R²/b^j⌋ ≡ c + 2c₁ and w ≡ d₂ + 2Π₂(child). All correct. The remark that at j = 1 the twins have the same next
  parity is right (t² ≡ t mod 2).
- **Lemma W.** Each free ℓ of parity π is d₂ of exactly one twin pair; both alive → opposite next parities →
  ≤ max(α₀ + β₁, α₁ + β₀); at most μ values of ℓ have a live type-B twin; α, β ≥ 0. W_n ≤ Π(j, j + n) since
  μ + f_π ≤ b − 2j. Correct.
- **Lemma W4.** For type A, 2t ≡ 2s (mod 4) so next parity 0 iff d₂ ≡ κ; for type B iff d₂ ≡ κ + 2; G, H partition the
  free residues of parity π; each class mod 4 of [0, 2q) has (q + 1)/2 or (q − 1)/2 elements, so g, h ≤ (q + 1)/2;
  the actual (g, h, x, y) is feasible; W4 ≤ W by regrouping. Correct.
- Verdict: **Lemmas V, W, W4 proved as stated.** Not checked: the numbers of §3.4 (W, W4 ratios; (4.1) margins in
  floating point) and the per-node runs of `wtest.c`; nothing of Theorem 3 depends on them.

## 6. Defects and notes for the author

No defect (no false step, no gap) in §2, §3.1–§3.2 or in the integers of §2.3 / §4. Notes:
- **N1 (wording, §2.2).** "S°(m, n) = |X_{J,m}|·D°_n ≥ S(m, n)" is written into the definition; the inequality is
  proved only at the end of the proof. Suggest "(≥ S(m, n), see the end of the proof)".
- **N2 (out of date, §2.4 and §7).** "The letter tallies E_J[m][e] have no second implementation" and "T_10 … T_13
  of b = 26 come from one program": both now have a second, independent one (this report, §3 and §4; at J = 4 for
  all 16 primes the E_4[m][e] and the unit tallies by e agree exactly; b = 26 T_1 … T_13 and all class sizes agree).
- **N3 (§7).** "class sizes of depth 4 are confirmed by a program that is not mine only at b ≤ 34": now confirmed by
  my program at all 16 bases 10 … 122.
- **N4 (labels).** §3.4 is computed remarks, partly floating point, unrefereed numerically; Theorem 3 should be
  recorded without it (as the text itself says).

## 7. What Theorem 3 rests on, if recorded

- **Written proof [P]:** Lemma D (a), (b) and Proposition H (§2 of the text; refereed here, no error), with P1T
  Lemma 1, Lemma 2, Lemma 3′ (a), (b) and Theorem C taken from the refereed record (Theorem C used only at
  2m + 3 ≤ j ≤ k − 1 < q).
- **Exact computation [C]:** per prime 5 ≤ q ≤ 61, the eight integers T_1 … T_4, U_4, |X_{4,1}| … |X_{4,4}|
  (T_1 = b − 4 and T_4 = U_4 + Σ|X_{4,m}| are checks), counted by three programs with no shared code: the
  author's `tally.c` and `cert.py` and my `rref.c` (for q ≤ 17 also the earlier referee's `rt.c`); and the exact
  evaluation of B°_k ≤ T_1P_k for 5 ≤ k ≤ q by two programs (the author's `hybrid.py` / `cert_check.py` and my
  `beval.py`), with the same largest ratios. At q = 13 independently: the full count of b = 26 by two programs.
- **Lean:** nothing.
- Corollary 4 then rests on this and MID Theorem 1 (refereed once).

## 8. Not covered

- P1T Lemma 2, Lemma 3′, Theorem C and MID Theorem 1 were not re-derived (taken from the record; I read their
  statements and proofs only to check hypotheses).
- The author's `wtest.c` per-node tests and `xcheck.py` were not re-run; `acc41.py` and the figures of §3.4 were not
  re-evaluated; §4's cost estimates for q ≥ 17 were not checked.
- No second referee of §2 beyond this one.

## 9. Programs and runs (mine, `W3/pt2-ref/`)

`rref.c` (tree), `beval.py` (exact B_k, B°_k, parts), `cmp_author.py`, `merge26.py`, `cmp26.py`, `run_m4.sh`.
Outputs: `d4_<b>.txt` (16 bases, depth 4), `tree_10_K5.txt`, `tree_14_K7.txt`, `tree_22_K7.txt`, `tree_22_K11.txt`,
`tree_26_K13.txt`, `m4out/` (per-residue b = 26 files), `beval_J2/3/4.txt`, `parts_small.txt`, `parts_full.txt`,
`cmp_author_out.txt`, `cmp26_out.txt`. ivory: compilations with `TMPDIR` in my folder (removed), every run under
`nice -n 19 ionice -c3`, `ulimit -v`, `timeout`, load read in a call of its own before each (≤ 2.23).

**Slips against the rules.** (1) The 16 depth-4 runs on ivory took 29 s in total (each a few seconds, one at a time).
(2) Some clock times in this file were typed from the output of an earlier `date -u` call (06:15:02 start, the M4
start 06:20:23, 06:38:30 from the marker's content), not written by the same call. (3) One look at the M4 run's
progress at 06:21:57 UTC to decide whether to hand back (not repeated).
