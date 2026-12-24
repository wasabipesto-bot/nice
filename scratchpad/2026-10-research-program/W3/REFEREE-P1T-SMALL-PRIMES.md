# Referee report: `W3/P1T-SMALL-PRIMES.md` (Theorem 3, Lemma D, Proposition H; §3, §4)

*Independent referee, working alone. Evidence in `W3/pt2-ref/`. Labels [P], [C], [J], [L].*

## State and next step

State at Thu Dec 24 06:22:14 AM UTC 2026 (`date -u` in the same call). Started 06:15:02 UTC.
- Done: Lemma D, Proposition H read line by line (§2: proved as stated, no error or gap); Lemmas V, W, W4 read in
  full (proved as stated). Own program `W3/pt2-ref/rref.c` + `beval.py`: all 144 integers of the §2.3 table and the
  author's letter tallies at J = 4 agree at all 16 primes 5 ≤ q ≤ 61; B°_k ≤ T_1P_k exact at every 5 ≤ k ≤ q, ratios
  as the author's to four places (`beval_J4.txt`; J = 3, 2 in `beval_J3.txt`, `beval_J2.txt`, also as the author's).
- Parts of B_k vs true class sizes, J = 2, 3, 4: b = 10, 14 (full), 22 (depth ≤ 7): 186 comparisons, 0 below.
- Full tree b = 22 (own program, direct digit check, M4, 7 s): T_1 … T_11 equal to MID §6; file
  `W3/pt2-ref/tree_22_K11.txt` fetched; its parts comparison NOT yet run (ivory load was 3.53 at 06:22 UTC).
- **Runs on the M4** (`~/claude/w3-pt2-ref/`): PID 7608, started Thu Dec 24 06:20:23 UTC 2026 (`date -u` in the
  starting call; busy count 0 read in the call before): `nohup nice -n 19 sh run_m4.sh` = compile, `rref 22 11 -1
  check` (done), then `rref 26 13 r0` for r0 = 0..25, one after the other, resumable per residue (r0 = 2 took 36 s).
  End marker `~/claude/w3-pt2-ref/ALLDONE`. Nothing of mine runs on ivory or eventeo; eventeo never used.
- **Next step** (when ALLDONE exists): fetch `out26_*.txt`, sum T_1 … T_13 and the class sizes of b = 26, compare
  with the author's §4 table; run `beval.py --parts J` (J = 2, 3, 4) on `tree_22_K11.txt` and the summed b = 26
  file (load ≤ 2.5); fill §§3–6 below (numbers side by side, §3/§4 verdicts, what Theorem 3 rests on, not covered).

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
| §3.4 | not refereed (computed remarks; (iii) floating point); J = 3 and J = 2 figures of §2.3 confirmed | partly [C] |
| §4: T_1 … T_9 of b = 26 | agree with the record (T_1 … T_8) and `W3/pt-ref/rt_26_K8.txt` (T_9) | read |
| §4: T_10 … T_13 of b = 26 | see §5 below (own count on the M4) | [C] |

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

