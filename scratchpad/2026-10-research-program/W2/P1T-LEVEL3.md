Second assignment; refereed once on 2026-12-23 (`W2/REFEREE-P1T3.md`, scripts `W2/p1t3-ref/`), repairs R1, R2, R4, R5, R6
applied at 17:48:45 UTC (`date -u`); the referee's report has no R3.

# Level 3 for b = 2q (second assignment, refereed once)

*One agent of this program, working alone, 2026-12-23; written at 17:27 UTC (`date -u`). It continues
`W2/P1-CONJECTURE-T.md` (the refereed first report, cited below by section as "P1T §n") and uses its definitions and
results. Programs and outputs: `W2/p1t/level3/`; M4 directory `~/claude/w2-p1t/level3/`.*

## 0. Result in brief

- **[P] Theorem E.** For every prime q ≥ 79, with b = 2q: Σ_{r ∈ R₃(b)} (L(r) − 6) ≥ 0. Hence (with P1T Lemma 2 for the
  unit nodes) **T₄(2q) ≤ (2q − 6)·T₃(2q)**. In fact the stronger statement Σ_{R₃} (Lb(r) − 6) ≥ 0 holds, where Lb depends only on the parities
  of the six letters, on (Π₂, Π₃) of the node, and on whether r₀ is special
  (Lb is defined in §3).
- **[V]** For every prime 5 ≤ q ≤ 149, by exact count (`lev3.c`, all 33 primes; the T₃ and T₄ agree with the first
  assignment's `tk` counts for q ≤ 97): T₄ < (2q − 6)T₃, R₃ is good, and also Σ_{R₃}(Lb − 6) > 0.
- **Level 3 for b = 2q, as it stands after the referee:** T₄(2q) ≤ (2q − 6)·T₃(2q) for every prime q ≥ 5: q ≥ 79 by
  Theorem E (refereed once, proved as stated); 5 ≤ q ≤ 73 by exact count; recounted independently by the referee for
  every prime 5 ≤ q ≤ 199, with every inequality of the proof checked on data at those 44 primes. With P1T Theorems A and B (levels 1, 2, 4), this gives
  **T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i) for k ≤ 5**, with T₁ = 2q − 4. Level 5 and above remain open.
- **2q²:** my first judgement here (that Lemma 6 fails) was wrong (referee, R4). The referee proved level 3 for
  b = 2p², p ≥ 13, with exact counts at p = 5, 7, 11. I refereed that proof: it is proved as stated (§7,
  `W2/REFEREE-P1T3-R4.md`).
- **Margin [V]:** the average slack (T₃(b − 6) − T₄)/T₃ = mean of (L − 6) is 2.83 at q = 5, 5.13 at q = 11, 6.08 at
  q = 23, 6.78 at q = 97, 6.86 at q = 149, increasing towards about 7. So the total margin grows like q³ (about
  51.7·q³ at q = 149). The smallest relative margin is at q = 5.

## 1. What is necessary and sufficient

Level 3 for b = 2q means T₄ ≤ (b − 6)T₃, i.e. Σ_{all depth-3 nodes} (L − 6) ≥ 0 (P1T §1). Split the nodes into unit
nodes and R₃ (the even nodes, P1T Lemma 1). Level 3 is then equivalent to
  Σ_{r ∈ R₃} (L(r) − 6) ≥ −Σ_{unit r} (L(r) − 6),
and the right side is ≤ 0 by P1T Lemma 2. So "R₃ good" (the referee's form) is sufficient but not necessary, and the
displayed inequality is the exact condition. The proof below proves the stronger statement Σ_{R₃}(Lb − 6) ≥ 0, where
Lb ≤ L is a lower bound that depends only on the parities of the six letters, on (Π₂, Π₃) of the node, and on whether
r₀ is special. The units' surplus is not used. (Numerically the units carry about
half of the total slack: `lev3_5_149.txt`, column sum(L−6)units.)

## 2. Why levels 1, 2, 4 fell and level 3 did not, and the attack

At levels 2 and 4 the proof paired each even node with a node that has the **same letters** and the opposite parity of
one new digit (P1T Theorem B). The loss bound 2|S| (or 2|K|) then averages to exactly 2i. Level 1 needed no pairing:
both letters are even. At level 3 such a partner does not exist: on R₃ the parities are functions of the letters
(P1T Proposition D). The reason is 2-adic: the change of a square digit is h(2R + h)/b³, and its valuation is even or at
least i + 2 when i = 3.

**The attack:** do not pair the depth-3 nodes. Pair their **parents** at depth 2, where P1T Theorem B (i) does supply a
letter-preserving flip. Then bound each *family* of siblings (P1T Proposition 9) as a whole. Two facts make this work:
- the parents' flip changes the parity of one letter of every member;
- Lemma 8 of P1T caps the deficit members of a family at about half of the family.

## 3. The proof of Theorem E

Notation as in P1T. b = 2q, q ≥ 5 prime. For an even depth-2 node p (the *parent*) with representative P and letters
W = (s₀, s₁, k₀, k₁), its *family* F(p) consists of the even depth-3 nodes r = P + t·b² (t mod b), the members. Every even
depth-3 node belongs to exactly one family (its parent is r mod b²). Write x = Π₂(p), y = Π₃(p) for the parities of the
members' new letters s₂, k₂ (the parities of c and c′ at depth 2), w₁ = number of odd letters among s₁, k₁, ev = number
of even letters in W (= 4 − w₁, since s₀, k₀ are even), and o = w₁ + x + y. Then o is the number of odd letters of every
member (P1T Proposition 9). Call r₀ = 2s *special* if 3s ≡ 1 (mod q): one residue mod 2q.

**Step 1 (τ-units).** The members r and r + q·b² (t and t + q) have the same letters and the same (Π₂, Π₃). This is
P1T Lemma 5 with h = q·b² = 4q³: q³ | h and b | h; v₂(h(2R + h)) ≥ 2 + 2 > 3 and v₂(h(3R² + 3Rh + h²)) ≥ 2 + 2 > 3, so
neither parity flips. So sums over a family are twice sums over τ = t mod q. Below, N is the number of surviving τ,
and m₁₁ (resp. m₀₀) the number of surviving τ whose member has (Π₂, Π₃) = (1, 1) (resp. (0, 0)).

**Step 2 (a parity lower bound for the loss).** For an even depth-3 node with o odd letters (e = 6 − o even ones) and
parities (Π₂, Π₃), set
- Lb = 2·max(e, o) if Π₂ ≠ Π₃;
- if Π₂ = Π₃ = Π, with u = e (Π = 0) or u = o (Π = 1): Lb = 6 if u = 2; Lb = 2u if u ≥ 3; Lb = 2 if u ≤ 1 and the node is not
  special; Lb = 4 if u = 1 and it is special; Lb = 0 if u = 0 and it is special.

Then **L ≥ Lb** [P]:
- Π₂ ≠ Π₃: P1T Corollary 4.
- u = 2: P1T Lemma 6, which covers special nodes too.
- u ≥ 3: L ≥ 2|S| = 2u (P1T Lemma 3′ (b)).
- u ≤ 1, not special: |C| = 1 (P1T Lemma 3′ (c)).
- u = 1, special: either C = ℤ/q (L = b), or C = ∅ and d₃ = d₂ + w with w ≢ 0, so S ≠ K and |S ∪ K| = 2.
- u = 0, special: L ≥ 0.

[V] Lb ≤ L at every even depth-3 node for every prime 5 ≤ q ≤ 149 (`lev3.c`, column Lbviol = 0).

Hence Lb − 6 is:
- −4 only for (1, 1) members with o ≤ 1 (non-special);
- −6 / −2 for special (1, 1) members with o = 0 / o = 1;
- 0 or more for all other members: +6 if o = 0 and not (1, 1); +4 if o = 1 and not (1, 1); +2 if o = 2 and not (1, 1),
  or o = 4 and not (0, 0).

**Step 3 (sizes in a family).**
- (a) **N ≥ q − E**, where E = |W ∩ E_x| + |W ∩ E_y| + [x = y and r₀ not special].
- (b) For special r₀ with x = y: either N = 0, or the last term is absent.
- (c) **m₁₁ ≤ (q + 1)/2 and m₀₀ ≤ (q + 1)/2.**

[P] Proof of (a) and (b). A τ is lost iff s₂ ∈ W, or k₂ ∈ W, or s₂ = k₂. τ ↦ s₂ is a bijection onto E_x and τ ↦ k₂ a
bijection onto E_y (Lemma 3′ (a) at depth 2), so the first two conditions remove |W ∩ E_x| and |W ∩ E_y| values of τ.
s₂ = k₂ needs x = y, and then holds for exactly one τ (not special) or for none or all (special) (Lemma 3′ (c) at
depth 2).

[P] Proof of (c). By P1T Lemma 8 (i = 2), Π₂(member) = 1 iff s₂ ≢ C (mod 4), with C = ⌊P²/b²⌋ fixed in the family. As τ
varies, s₂ runs injectively through integers in [0, 2q), and each residue class mod 4 has at most (q + 1)/2 elements
there (2q ≡ 2 mod 4). The same holds for Π₂ = 0.

**Step 4 (family bounds).** Let A = (q + 1)/2 and Φ(p) = Σ_τ (Lb − 6) over the surviving τ of F(p). Step 2 gives
Φ = 6N − 10m₁₁ (o = 0), 4N − 8m₁₁ (o = 1), 2(N − m₁₁) (o = 2, lower bound), Φ ≥ 0 (o = 3), and 2(N − m₀₀) (o = 4, lower
bound). For special r₀ the first two become 6N − 12m₁₁ and 4N − 6m₁₁. The positive coefficient multiplies N and the
negative one multiplies m₁₁ (or m₀₀), so Step 3 gives the bounds in the table. E is computed from ev = 4 − w₁ (W has ev
even and w₁ odd letters).

| r₀ | w₁ | (x, y) | o | E | bound on Φ |
|---|---|---|---|---|---|
| not special | 0 | (0,0) | 0 | 4+4+1 = 9 | 6(q−9) − 10A = q − 59 |
| not special | 0 | (1,0), (0,1) | 1 | 4+0 = 4 | 4(q−4) − 8A = −20 |
| not special | 0 | (1,1) | 2 | 0+0+1 = 1 | 2(q−1) − 2A = q − 3 |
| not special | 1 | (0,0) | 1 | 3+3+1 = 7 | 4(q−7) − 8A = −32 |
| not special | 1 | (1,0), (0,1) | 2 | 1+3 = 4 | 2(q−4) − 2A = q − 9 |
| not special | 1 | (1,1) | 3 | | ≥ 0 |
| not special | 2 | (0,0) | 2 | 2+2+1 = 5 | q − 11 |
| not special | 2 | (1,1) | 4 | 2+2+1 = 5 | 2(q−5) − 2A = q − 11 |
| not special | 2 | mixed | 3 | | ≥ 0 |
| special | 0 | (0,0) | 0 | 8, or N = 0 | 6(q−8) − 12A = −54, or 0 |
| special | 0 | (1,0), (0,1) | 1 | 4 | 4(q−4) − 6A = q − 19 |
| special | 0 | (1,1) | 2 | 0, or N = 0 | ≥ 0 |
| special | 1 | (0,0) | 1 | 6, or N = 0 | 4(q−6) − 6A = q − 27, or 0 |
| special | 1 | other | 2, 3 | | ≥ q − 9 or ≥ 0 |
| special | 2 | any | ≥ 2 | | as not special, ≥ 0 for q ≥ 11 |

**Step 5 (pairing the parents).** Fix r₀ and w₁ and let n_{xy} = n_{xy}(r₀, w₁) be the number of even depth-2
nodes p ≡ r₀ (mod b) with w₁(p) = w₁ and (Π₂(p), Π₃(p)) = (x, y) (these count *parents*; m₁₁, m₀₀ above count members
of one family). By P1T Theorem B (i) at i = 2, θ(p) = p + 2q² (mod b²) is a bijection of the even depth-2 nodes.
It keeps r₀ and the letters W (so w₁), flips Π₂(p) and keeps Π₃(p) (cube valuation ≥ 3i/2 = 3 > 2). Hence
**n_{0y}(r₀, w₁) = n_{1y}(r₀, w₁)** [P] (θ keeps W, hence w₁). Summing the table over the parents in each class
(r₀, w₁):
- not special, w₁ = 0: Σ Φ ≥ (q − 59)n₀₀ − 20n₁₀ − 20n₀₁ + (q − 3)n₁₁ = (q − 79)n₀₀ + (q − 23)n₁₁;
- not special, w₁ = 1: Σ Φ ≥ −32n₀₀ + (q − 9)(n₁₀ + n₀₁) ≥ (q − 41)n₀₀;
- not special, w₁ = 2: Σ Φ ≥ 0 for q ≥ 11;
- special, w₁ = 0: each (0,0) parent p (Φ ≥ −54, or 0 if its family is empty) is paired by θ with the (1,0) parent θ(p).
  The family of θ(p) is never empty, because its new letters have different parities so no τ collides; its Φ ≥ q − 19.
  So Σ Φ ≥ (q − 73)n₀₀;
- special, w₁ = 1: Σ Φ ≥ 0 for q ≥ 27; special, w₁ = 2: ≥ 0.

So for q ≥ 79 every residue r₀ contributes Σ Φ ≥ 0. The binding class (the referee's item 5): non-special r₀,
w₁ = 0, a (0,0) parent (all four letters even; bound q − 59) paired by θ with its (1,0) image (bound −20), which
forces q ≥ 79; at q = 73 that coefficient is negative. Summing over r₀: Σ_{R₃}(Lb − 6) = 2·Σ_p Φ(p) ≥ 0, and Σ_{R₃}(L − 6) ≥ 0
by Step 2. With P1T Lemma 2, T₄ ≤ (b − 6)T₃. ∎

**Checks [V].**
- `famcheck.py` (direct big-integer arithmetic; `famcheck_out.txt`), at b = 10, 14, 22, 26, 34, 38, 46, 58, 62, 74, 82, 86,
  94, 106 (q = 5 … 53), checks on every even depth-2 parent: N ≥ q − E, m₁₁, m₀₀ ≤ (q + 1)/2, Φ ≥ the table's bound, and
  n_{0y} = n_{1y} for every r₀. (In `famcheck.py` the member counts are named n11, n00.) Result: no violation. Every r₀'s total Σ Φ is ≥ 0 even at these small q, where the
  proof does not guarantee it.
- `lev3.c`: Σ_{R₃}(Lb − 6) = 2·Σ Φ agrees with famcheck (e.g. 2732 = 2·1366 at b = 22). It is positive at every q ≤ 149,
  and per node of R₃ it is between 0.93 (q = 5) and 1.44.

## 4. Computations

- `level3/lev3.c` (new, mine). For each prime q in a range it enumerates every residue R < b³, keeps the depth-3 nodes,
  counts each node's children by the digit formula in 128-bit arithmetic, and records L, the parity bound Lb, and the
  unit/even split.
  - Run on the M4: `nice -n 19 timeout 3000 ./lev3 5 149` (one process, PID 85133, started 17:23:08 UTC, finished by
    17:26:24 UTC). Output `level3/lev3_5_149.txt`.
  - For q ≤ 97 its T₃, T₄ equal those of the first assignment's `m4out/tk_3_200_K4.txt`.
- `level3/famcheck.py`, output `famcheck_out.txt` (§3).
- `level3/qpoly.py`, output `qpoly_out.txt` (route (c), §5).
- Margins: `level3/margins.txt`. Columns: q; mean(L − 6) over all depth-3 nodes; total excess / q³; mean(L − 6) on R₃;
  mean(Lb − 6) on R₃.

## 5. Routes, and what does not carry over

- **Route (a), letter-changing moves.** Adopted in the form "flip at the parents' level" (§2). No involution on R₃
  itself was needed.
- **Route (b), CRT splitting.** Not needed. My judgement [J]: digits do not split by CRT (a digit of n² mod 2q is not a
  function of n² mod 2 and n² mod q separately), so an exact product formula for ch(r) is not available. Lemma 8 is the
  usable trace of the 2-part.
- **Route (c), quasi-polynomials.** **[V]** T₂(2q) is not a polynomial of degree ≤ 3, and T₃(2q) not one of degree
  ≤ 4, on any residue class of q modulo a divisor of 24. My fits through the d + 1 smallest primes of each class
  (degrees 2, 3 for T₂; 3, 4 for T₃; periods 1, 3, 4, 8, 12, 24) predict no further prime (`qpoly_out.txt`). The
  referee's tail test fits through the d + 1 largest primes to q = 293 (degrees 2–4 for T₂, 3–5 for T₃, same periods)
  and predicts none of the next smaller primes (`W2/p1t3-ref/qtail_out.txt`). That T₂, T₃ are not quasi-polynomials at
  all is my judgement [J] only: the counts involve the carries ⌊r²/b^j⌋.
- **2q².** My first judgement was wrong (the referee's R4). It said Lemma 6 can fail at the nodes with q | 1 − 3s via
  a swap S = K. A swap needs p | 3s + 1, which excludes p | 1 − 3s, so Lemma 6 holds for 2p². The other two changes
  (q special residues instead of one, collision sets of size q) cost only bounded terms; see §7.
- **Levels ≥ 5** (corrected in the referee's wording, R5).
  - [P] (the referee's §8b): the parents of R_i for odd i ≥ 3 are exactly the nodes of Y_{i−1}, and Theorem B (i) flips
    Π₂ on Y_{i−1}. So the parent flip exists at **every odd level, level 7 included**.
  - [P] (same place): for even i ≥ 6 the parents of R_i lie in R_{i−1}, locked by Proposition D. So the flip is
    **missing at every even level ≥ 6**.
  - [J] Whether the family bounds close at odd i ≥ 5 (2i letters, more deficit classes u < i) is open. Level 5 is the
    natural next target.

## 6. Rules and state

- ivory: every run in the full IVORY-RULES form with load1 read first (≤ 0.42): one compile of `lev3.c`, `lev3 5 23`
  (under 1 s), `qpoly.py` (under 1 s), `famcheck.py` (0.06 s and 1.5 s). Nothing under /tmp.
- M4: one process, nice 19, the busy count read in a separate call before the start (2). It finished; checked at
  17:27:07 UTC: no lev3 process.
- `W2/P1-CONJECTURE-T.md` was not changed in this assignment (no pointer line added), per the director's change of
  output file.
- The referee did not check: the step from nice numbers to the tree; TB.4's lemmas beyond re-reading Lemmas 6 and 8
  (refereed there); the code of `lev3.c` and `famcheck.py` (compared by output only); levels ≥ 5; b = 2p² beyond p = 13
  by computation.
- Rules not followed: none known.

## 7. Level 3 for b = 2p² (the referee's proof, checked by the author)

**Theorem (the referee's; `W2/REFEREE-P1T3.md` §8a).** For every prime p ≥ 13 and b = 2p²: T₄(b) ≤ (b − 6)·T₃(b). For
p = 5, 7, 11 (b = 50, 98, 242) it holds by exact count.

The proof is the referee's and is not copied here. It runs Theorem E with q → Q = p², the special residue replaced by the
p residues with p | 1 − 3s ("p-special"), a collision term p in E, and Lemma 6 re-proved for 2p². The threshold 13 comes
from the coefficient p² − 6p − 73 of the p-special, w₁ = 0, (0,0) class.

I refereed it line by line in `W2/REFEREE-P1T3-R4.md`. **Verdict: proved as stated.**
- All class bounds were recomputed independently (`level3/r4table.py`).
- The exact counts at b = 50, 98, 242 were redone with my own program (`level3/tk_2p2_K4.txt`), matching his, and also at b = 338
  (excess 233431172, equal to his).

With TB.4 levels 1, 2, 4 for 2p² (P1T §4a), T_k(2p²) ≤ T₁(2p²)·∏_{1≤i<k}(2p² − 2i) for k ≤ 5 and every prime p ≥ 5.

