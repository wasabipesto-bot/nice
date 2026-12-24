# The product bound of Conjecture T at b = 2q for the nine primes 13 ≤ q ≤ 43 (wave 3, assignment PT, second part)

*One agent of this program, working alone. Started Thu Dec 24 05:35:13 AM UTC 2026 (`date -u` in the same call). Working files `W3/pt2/`.
Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] a lead not re-proved, [T] taken from
the refereed record. "MID" = `W3/P1T-MIDDLE.md` (refereed once, `W3/REFEREE-P1T-MIDDLE.md`); "P1T", "ALL" as there.
Refereed once: `W3/REFEREE-P1T-SMALL-PRIMES.md` (the dated line is in the State section); §3.4 is not refereed numerically.*

## State and next step

State at Thu Dec 24 06:46:30 AM UTC 2026 (`date -u` in the same call). The assignment is handed back with this state.

- **Written, computed, refereed:** Theorem 3 (§0, §2): the product bound T_k(2q) ≤ T_1·P_k at every depth
  for every prime 5 ≤ q ≤ 61, in particular the nine primes 13 ≤ q ≤ 43. Proof: Proposition H [P] (Lemma D of this
  file plus P1T Lemma 2, Lemma 3′, Theorem C) and, per prime, five exact integers of the nodes of depth 4 [C],
  counted by three programs without shared code (`tally.c` at all 16 primes, `cert.py` at the 12 primes q ≤ 43,
  the referee's `W3/pt2-ref/rref.c` at all 16 primes). With MID Theorem 1: every prime q ≥ 5 (Corollary 4).
- **Item 1:** Lemma V, Lemma W, Lemma W4 [P] (§3): value functions for unit nodes from the twin rule and from
  the rule mod 4; tested per node and per class; the three lemmas are refereed. With W4 the hybrid closes from the
  nodes of depth 2 alone at all nine primes, and the accounting (4.1) of MID closes at eight of them, not at
  q = 13 (−0.26; §3.4; these numbers are not refereed).
- **Item 2:** §4: the full exact tree of b = 26 is counted (T_1, …, T_13; the product bound and Conjecture T level
  by level at b = 26 by count; recounted by the referee's own program, equal); cost of direct counts for the
  other primes.
- **Item 3:** §5.
- **Refereed** (this line written Thu Dec 24 06:46:30 AM UTC 2026, `date -u` in the same call): `W3/REFEREE-P1T-SMALL-PRIMES.md`, evidence
  `W3/pt2-ref/`: no error or gap; Lemma D (a), (b), Proposition H, Theorem 3, Corollary 4 and Lemmas V, W, W4 are
  proved as stated; §3.4 is not refereed numerically (Theorem 3 is recorded without it). Changed after the report,
  wording and status only, no statement: the header; this section; §0 (the status words at Corollary 4, at "What
  W and W4 give" and at "What stays open"); §2.2 (note N1: where S° ≥ S is proved); §2.4 (N2, N3: the counts by
  other programs); §3.4 (one line added on top, the rest as it was); §4 (N2: the recount of b = 26); §5 (status);
  §6 (one row: which referee's files); §7 (N2, N3, status). Nothing of mine is left to run.
- **Slips:** (1) at the first run on ivory the load read 2.65 (above the 2.5 of IVORY-RULES) and five instant
  runs were started in the same call all the same; (2) three runs of `wtest` on ivory (b = 22 to depth 8, b = 26
  to depth 7, b = 34 to depth 6; 3.5·10⁷, 1.1·10⁸, 1.7·10⁸ nodes) were not timed; by the rate measured later
  (2·10⁷ nodes per second) they took about 2, 6 and 8 seconds, the last two more than "a few seconds";
  (3) the last two compilations on ivory (`wtest.c`) used `TMPDIR=$PWD` (the working folder itself) instead of a
  folder `tmpcc` removed afterwards, after a tool check refused a command that contained the removal; nothing was
  written under /tmp and no folder was left; (4) while the tree of b = 26 ran on the M4 its progress was read
  about ten times in twenty minutes (the rule is no status polling).

## Remote processes

Entry written at Thu Dec 24 06:13:24 AM UTC 2026 (`date -u` in this call). **Nothing of mine runs**, on ivory or on the M4 (process lists of both read in this call's predecessor, 06:13 UTC).

- **Ended:** M4 PID 6621 (`sh run26.sh`: the exact tree of b = 26 to depth 12, children of depth 12 counted). It
  ran from the creation time of `~/claude/w3-pt/full26/run26.log` to the time in `~/claude/w3-pt/full26/ALLDONE`
  (20 minutes 15 seconds); the 22 files `out_<r0>.txt` are copied to `W3/pt2/tree_26.txt`.
- **Ended:** M4 PID 7336 (`sh run_cert.sh` in `~/claude/w3-pt/`, nice 19, detached; busy count read in a call of
  its own just before the start: 0). By the file times there it ran 31 seconds, to the time in
  `~/claude/w3-pt/CERTDONE` (Thu Dec 24 06:08:48 UTC 2026): `cert.py 46 58 62 74 82 86` (23 seconds), then
  `wtest 22 8`, `wtest 26 7`, `wtest 34 6` (8 seconds). Outputs copied to `W3/pt2/` (`cert_out_m4.txt`,
  `wtest_22_8.txt`, `wtest_26_7.txt`, `wtest_34_6.txt`).
- Left on the M4, in `~/claude/w3-pt/` only: the programs and outputs of both assignments (0.4 MB); no
  process.

## 0. Main statements

Throughout b = 2q with q ≥ 5 prime, T_k = T_k(b), T_1 = b − 4, P_k = ∏_{1≤i<k}(b − 2i).

**Theorem 3 [P for Proposition H; C for the numbers].** For every prime q with 5 ≤ q ≤ 61, in particular for
q ∈ {13, 17, 19, 23, 29, 31, 37, 41, 43}, and every 1 ≤ k ≤ q,

  T_k(2q) ≤ T_1(2q)·∏_{1≤i<k}(2q − 2i).

(For k > q both sides are 0.) The proof has a written part and a computed part.
- [P] Proposition H (§2): for 1 ≤ J < k ≤ q, T_k is at most an explicit expression B°_k in the J + 1 integers
  U_J (unit nodes of depth J) and |X_{J,m}|, 1 ≤ m ≤ J (even nodes of depth J by valuation class). Its proof uses
  Lemma D (§2.1, proved here) and three statements of the refereed record: P1T Lemma 2, P1T Lemma 3′ (a), (b),
  P1T Theorem C. Nothing of §3 (the new unit lemmas) is used.
- [C] For J = 4: the five integers U_4, |X_{4,1}|, …, |X_{4,4}| and T_2, T_3, T_4 of each prime (table in §2.3;
  program `W3/pt2/tally.c`), and the evaluation in exact integer and rational arithmetic of B°_k ≤ T_1·P_k for
  every 5 ≤ k ≤ q (`W3/pt2/hybrid.py`); for k ≤ 4 the exact T_k ≤ T_1·P_k. Largest B°_k/(T_1P_k) over k at the
  nine primes (rounded up): 0.9198, 0.8815, 0.8711, 0.8721, 0.8923, 0.8937, 0.9081, 0.9183, 0.9165, each at k = q.

**Corollary 4 [as its two sources].** With Theorem 1 of MID (every prime q ≥ 47, refereed) and Theorem 3 (refereed,
`W3/REFEREE-P1T-SMALL-PRIMES.md`): for every prime q ≥ 5 and every k ≥ 1, T_k(2q) ≤ T_1(2q)·∏_{1≤i<k}(2q − 2i). At q = 47, 53, 59, 61 both
proofs apply. The level-by-level inequality T_{i+1} ≤ (b − 2i)·T_i (Conjecture T itself) is not claimed anywhere.

**Lemma V, Lemma W, Lemma W4 [P]** (§3, the assignment's item 1). The b children of a unit node come in q twins
{t, t + q} with the same square digit; one twin has its cube digit of the same parity (type A), the other of the
opposite parity (type B); a unit node has at most f_π + min(f₀, f₁) children; and at depth ≥ 2 the two twins have
next square digits of opposite parity, which one being decided by d₂ mod 4. From this two explicit value
functions bound the number of descendants n levels below a unit node of depth ≥ 2: W_n(f₀, f₁, π) (twin rule
only) and the smaller W4_n(f₀, f₁, π) (with the rule mod 4).

**What W and W4 give [C; not refereed numerically]** (§3.4). (i) The unit part of every bound drops by a factor θ: with W between 0.99
and 0.85 (it stalls near 0.875 for large q); with W4 it goes on falling, to 0.75 at q = 13 and 0.58 at q = 43 at
k = q − 1. (ii) With W4 the hybrid closes with the tallies of depth J = 2 alone at every prime 11 ≤ q ≤ 61, so at
all nine primes (largest ratio 0.9954, at q = 13, k = 12); with W only for 19 ≤ q ≤ 61; with Lemma 2 at no prime.
(iii) The accounting (4.1) of MID with its unit term replaced by W4 closes at eight of the nine primes
(q = 17, …, 43: least margins 1.15 to 3.04 instead of −1.47 to −0.11) and fails at q = 13 only, at k = 8, 9, 10, 11
(least margin −0.26 at k = 8, instead of −3.91).

**Direct exact counts (item 2)** [C, J]: §4. A full exact count is feasible for q = 13 only, and it is done:
T_1, …, T_13 of b = 26 are in §4 (1.2·10¹⁰ nodes, 20 minutes of one M4 core); they give the product bound at
q = 13 at every depth without any lemma, and also T_{i+1} ≤ (b − 2i)·T_i at every level 1 ≤ i ≤ 12 of b = 26.
For q ≥ 17 only the first 6 to 10 levels are within a day.

**What stays open (item 3):** for the product bound at b = 2q, q ≥ 5 prime: no prime and no depth; Theorem 3
is refereed (§5).

## 1. Setting, notation, and what is taken

As in P1T §1–§2 and MID §1. A *node of depth i* is a residue R mod bⁱ whose low i digits of R² and R³ are 2i
distinct values, its *letters* U; r₀ = R mod b is fixed along a branch and is odd and prime to q (*unit node*) or
even and prime to q (*even node*) (P1T Lemma 1). With R ∈ [0, bⁱ) the representative, c = digit i of R² and
c′ = digit i of R³, the child t ∈ {0, …, b − 1} is R + t·bⁱ; its new letters are

  d₂(t) = (c + 2r₀t) mod b,  d₃(t) = (c′ + 3r₀²t) mod b,

and t is a child iff d₂(t) ∉ U, d₃(t) ∉ U, d₂(t) ≠ d₃(t). ch = number of children. E₀, E₁ = the even and the odd
residues mod b (q each). The *state* of a node of depth i with e even letters is (f₀, f₁) = (q − e, q − (2i − e)),
the numbers of free even and free odd residues; f₀ + f₁ = b − 2i. Π₂ = c mod 2 (the parity of the next square
digit; it does not depend on the representative, since c changes by multiples of 2r₀); for an even node also
Π₃ = c′ mod 2. For an even node m(R) = min(v₂(R), i) and X_{i,m} = the even nodes of depth i with m(R) = m
(1 ≤ m ≤ i; the nodes of X_{i,i} are called *capped*: 2ⁱ | R). U_i = the number of unit nodes of depth i.
Π(i, k) = ∏_{i≤j<k}(b − 2j), equal to 1 when i ≥ k.

| Statement | Source | Status | Used in |
|---|---|---|---|
| r₀ is fixed; unit or even node (P1T Lemma 1) | `W2/P1-CONJECTURE-T.md` §2 | [T] | everything |
| a unit node of depth i has ch ≤ b − 2i (P1T Lemma 2) | same | [T] | Proposition H |
| even node: d₂, d₃ depend on t mod q only; t mod q ↦ d₂ is a bijection onto E_{Π₂}, ↦ d₃ onto E_{Π₃} (P1T Lemma 3′ (a), (b); = MID Lemma P (a), (b)) | same | [T] | Lemma D |
| Σ_{X_{i,m}} ch ≤ (b − 2i)·\|X_{i,m}\| for 1 ≤ m ≤ (i − 3)/2, 1 ≤ i < q (P1T Theorem C; refereed, `W2/REFEREE-P1T.md` D4) | same, §5 | [T] | Proposition H |
| Lemma D, Proposition H | §2 here | [P] | Theorem 3 |
| the integers U_J, \|X_{J,m}\|, T_k (k ≤ J) | `tally.c` | [C] | Theorem 3 |
| Lemma V, Lemma W, Lemma W4 | §3 here | [P] | §3.4 only |
| MID Theorem 1 | `W3/P1T-MIDDLE.md` | [T] | Corollary 4 only |
| MID (4.1) with Excess_k, Savings_k | same, §4 | [T] | §3.4 (iii) only |

## 2. The hybrid bound (item 2)

### 2.1 The value function of an even node

Define for integers f₀, f₁ ≥ 0: D_0(f₀, f₁) = 1 and for n ≥ 1

  D_n(f₀, f₁) = max{ 2f₀·D_{n−1}(f₀ − 2, f₁) [if f₀ ≥ 2],  2f₁·D_{n−1}(f₀, f₁ − 2) [if f₁ ≥ 2],
           2·min(f₀, f₁)·D_{n−1}(f₀ − 1, f₁ − 1) [if f₀, f₁ ≥ 1] },

the maximum of the terms whose condition holds, and 0 if none does.

**Lemma D [P].** Let N be an even node of depth i with state (f₀, f₁), and n ≥ 0.
(a) N has at most D_n(f₀, f₁) descendants of depth i + n.
(b) Let a rule prescribe, at p of the n levels i, i + 1, …, i + n − 1 and for every node of such a level, a
parity for the digit t (it may depend on the node); call a child *admitted* if its parent's level is not
prescribed or its digit t has the prescribed parity. Then N has at most 2^(−p)·D_n(f₀, f₁) descendants of depth
i + n that are reached from N through admitted children only.

*Proof.* Induction on n; n = 0 is clear. Let n ≥ 1 and let M be an even node with state (g₀, g₁). By P1T
Lemma 3′ (a) its digits d₂(t), d₃(t) depend only on τ = t mod q, τ ↦ d₂ is a bijection ℤ/q → E_{Π₂} and
τ ↦ d₃ a bijection ℤ/q → E_{Π₃}. Hence: (1) t and t + q are children together or not at all, and they have
opposite parity (q is odd): exactly half of the children of M have a prescribed parity. (2) A child needs
d₂(τ) ∉ U and d₃(τ) ∉ U; by the bijections at most g_{Π₂} values of τ have d₂(τ) ∉ U and at most g_{Π₃} have
d₃(τ) ∉ U, and each τ comes from two digits t: ch(M) ≤ 2·g_{Π₂} and ch(M) ≤ 2·g_{Π₃}. (3) Every child of M has
the letters U ∪ {d₂, d₃} with d₂ ∈ E_{Π₂}, d₃ ∈ E_{Π₃}, d₂ ≠ d₃: all children have one state, namely (g₀ − 2, g₁) if (Π₂, Π₃) = (0, 0), (g₀, g₁ − 2) if
(1, 1), (g₀ − 1, g₁ − 1) if Π₂ ≠ Π₃; and a child exists only if that state has no negative entry. So in each of
the three cases ch(M) times D_{n−1}(state of the children) is at most the corresponding term of D_n(g₀, g₁), or
ch(M) = 0. Now apply this to M = N: the descendants counted are those of the admitted children; there are ch(N)
of them (level i not prescribed) or ch(N)/2 (prescribed), each an even node of depth i + 1 with the common state,
to which the induction hypothesis applies with n − 1 levels and p resp. p − 1 prescribed levels. The count is at
most 2^(−p)·ch(N)·D_{n−1}(state of the children) ≤ 2^(−p)·D_n(f₀, f₁). ∎

### 2.2 Proposition H

Fix J ≥ 1. For 1 ≤ m ≤ J and 2 ≤ e ≤ 2J let E_J[m][e] be the number of nodes of X_{J,m} with e even letters (an
even node has e ≥ 2: its two letters of digit 0, r₀² and r₀³ mod b, are even). Put

  S(m, n) = Σ_e E_J[m][e]·D_n(q − e, q − (2J − e)),
  D°_n = max{ D_n(q − e, q − (2J − e)) : 2 ≤ e ≤ 2J, e ≤ q, 2J − e ≤ q },  S°(m, n) = |X_{J,m}|·D°_n

(S° ≥ S; this is proved at the end of the proof of Proposition H), and for 1 ≤ m < k: i_m = max(J, 2m + 3),
n_m = min(k, i_m) − J.

**Proposition H [P].** For 1 ≤ J < k ≤ q,

  T_k ≤ B_k := U_J·Π(J, k) + Σ_{1≤m<J} S(m, n_m)·Π(i_m, k)
         + Σ_{J≤m<k} 2^(−(m−J+1))·S(J, n_m)·Π(i_m, k) + 2^(−(k−J))·S(J, k − J),

and B_k ≤ B°_k, the same expression with S° in place of S. B°_k depends only on q, J, k, U_J and |X_{J,1}|, …,
|X_{J,J}|.

*Proof.* The nodes of depth k are the unit nodes and the classes X_{k,m}, 1 ≤ m ≤ k; each is bounded by one term.

*Unit nodes.* Children of unit nodes are unit nodes, and a unit node of depth j has at most b − 2j children
(P1T Lemma 2): U_k ≤ U_J·Π(J, k).

*Classes and levels.* Let R be an even node of depth j and R′ = R + t·b^j a child. If v₂(R) = m < j then
v₂(R′) = m (2^j | b^j): for m < j the class X_{j+1,m} is exactly the set of children of X_{j,m}. If R is capped,
R = 2^j·x, then R′ = 2^j(x + t·q^j) is capped iff t ≡ x (mod 2), and lies in X_{j+1,j} otherwise: at a capped
node the parity of t decides between the two, and it is prescribed in either case. (This is MID (1.1).)
Consequently, for j ≥ 2m + 3 and j < q, P1T Theorem C (its hypothesis is 1 ≤ m ≤ (j − 3)/2, 1 ≤ j < q) reads

  |X_{j+1,m}| = Σ_{X_{j,m}} ch ≤ (b − 2j)·|X_{j,m}|.  (2.1)

*Class m < J.* X_{k,m} is the set of descendants of depth k of the nodes of X_{J,m}, with no restriction. Put
i = min(k, i_m). By Lemma D (a), |X_{i,m}| ≤ S(m, i − J) = S(m, n_m). If k > i_m, apply (2.1) at the levels
j = i_m, …, k − 1 (all ≥ 2m + 3 and ≤ q − 1): |X_{k,m}| ≤ S(m, n_m)·Π(i_m, k).

*Class J ≤ m < k.* A node of X_{k,m} has v₂ = m ≥ J, so its ancestor of depth j is capped for J ≤ j ≤ m and lies
in X_{j,m} for m < j ≤ k. So X_{k,m} is the set of descendants of depth k of the capped nodes of depth J along
branches whose digit t has the prescribed parity "stay capped" at the levels J, …, m − 1 and the prescribed
parity "leave" at level m: p = m − J + 1 prescribed levels, all among the first m + 1 − J levels below J. With
i = min(k, i_m) (note m + 1 ≤ i, since m + 1 ≤ k and m + 1 ≤ 2m + 3), Lemma D (b) gives
|X_{i,m}| ≤ 2^(−(m−J+1))·S(J, n_m), and (2.1) at the levels i_m, …, k − 1 gives the factor Π(i_m, k) when k > i_m.

*The capped class X_{k,k}.* All k − J levels are prescribed: |X_{k,k}| ≤ 2^(−(k−J))·S(J, k − J) by Lemma D (b).

Adding up gives T_k ≤ B_k. Finally S ≤ S° termwise, since every node of X_{J,m} has a state
(q − e, q − (2J − e)) with e in the range over which D°_n is the maximum. ∎

*Remark.* The fractions 2^(−(m−J+1)), J ≤ m < k, and 2^(−(k−J)) add up to 1: the capped class of depth J is not
counted more than once, it is only allowed the larger of the possible continuations.

### 2.3 Theorem 3: the numbers [C]

`W3/pt2/tally.c` enumerates every node of depth < J (each new digit from R² and R³ mod b^(i+1) in 128-bit
arithmetic), counts the nodes of depth J as surviving children and prints T_1, …, T_J, U_J, the E_J[m][e] and
the class sizes per residue. `W3/pt2/hybrid.py` evaluates B_k, B°_k (and B′_k, B″_k of §3.2) for J < k ≤ q with Python
integers and `Fraction`s and compares with T_1·P_k exactly; no floating point enters a decision.

The certificate for J = 4 (every number below is exact; T_4 = U_4 + Σ_m |X_{4,m}|):

| q | T_1 | T_2 | T_3 | T_4 | U_4 | \|X_{4,1}\| | \|X_{4,2}\| | \|X_{4,3}\| | \|X_{4,4}\| | T_4/(T_1P_4) | max B°_k/(T_1P_k) | max B_k/(T_1P_k) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 5 | 6 | 36 | 126 | 147 | 87 | 28 | 16 | 8 | 8 | 0.1277 | 0.1797 | 0.1520 |
| 7 | 10 | 97 | 628 | 2546 | 1258 | 684 | 302 | 151 | 151 | 0.2653 | 0.7769 | 0.3778 |
| 11 | 18 | 302 | 4171 | 45337 | 23853 | 10632 | 5426 | 2713 | 2713 | 0.4373 | 0.8878 | 0.5690 |
| **13** | 22 | 477 | 8501 | 124182 | 63270 | 30708 | 15102 | 7551 | 7551 | 0.5346 | 0.9198 | 0.6546 |
| **17** | 30 | 890 | 22716 | 505490 | 258082 | 123120 | 62144 | 31072 | 31072 | 0.6269 | 0.8815 | 0.7115 |
| **19** | 34 | 1128 | 33380 | 871201 | 436913 | 216932 | 108678 | 54339 | 54339 | 0.6542 | 0.8711 | 0.7270 |
| **23** | 42 | 1724 | 64599 | 2191292 | 1097748 | 548780 | 272382 | 136191 | 136191 | 0.7059 | 0.8721 | 0.7606 |
| **29** | 54 | 2882 | 142260 | 6506900 | 3281668 | 1611352 | 806940 | 403470 | 403470 | 0.7663 | 0.8923 | 0.8069 |
| **31** | 58 | 3313 | 176671 | 8778101 | 4388813 | 2199188 | 1095050 | 547525 | 547525 | 0.7767 | 0.8937 | 0.8148 |
| **37** | 70 | 4842 | 316133 | 19464924 | 9751564 | 4856628 | 2428366 | 1214183 | 1214183 | 0.8114 | 0.9081 | 0.8426 |
| **41** | 78 | 6039 | 442445 | 30757917 | 15469357 | 7644088 | 3822236 | 1911118 | 1911118 | 0.8316 | 0.9183 | 0.8598 |
| **43** | 82 | 6638 | 512855 | 37687879 | 18871975 | 9410908 | 4702498 | 2351249 | 2351249 | 0.8341 | 0.9165 | 0.8611 |
| 47 | 90 | 8007 | 682258 | 55568412 | 27831448 | 13878988 | 6928988 | 3464494 | 3464494 | 0.8474 | 0.9225 | 0.8725 |
| 53 | 102 | 10327 | 1003907 | 93761165 | 47001285 | 23372436 | 11693722 | 5846861 | 5846861 | 0.8666 | 0.9332 | 0.8884 |
| 59 | 114 | 12858 | 1403787 | 147896109 | 74122145 | 36887524 | 18443220 | 9221610 | 9221610 | 0.8760 | 0.9354 | 0.8963 |
| 61 | 118 | 13840 | 1566555 | 171295232 | 85814588 | 42742488 | 21369078 | 10684539 | 10684539 | 0.8838 | 0.9416 | 0.9028 |

The last three columns are exact rationals shown as decimals rounded up at the fourth place; the maxima over
5 ≤ k ≤ q are attained at k = q in every row. In every row and for every 5 ≤ k ≤ q: B°_k ≤ T_1·P_k (decided exactly), and
T_k ≤ T_1·P_k for k = 2, 3, 4 (T_2/(T_1P_2) ≤ 0.978, T_3/(T_1P_3) ≤ 0.938). With Proposition H this is Theorem 3. ∎

The same with other choices, as a measure of the room [C] (`W3/pt2/hybrid_summary.txt`, per-k tables
`W3/pt2/hybrid_<b>_<J>.txt`):
- J = 3, with the letter tallies (B_k): passes at every prime 5 ≤ q ≤ 61; the largest ratio at the nine primes is
  0.9170, 0.9092, 0.9036, 0.9063, 0.9245, 0.9251, 0.9360, 0.9448, 0.9421. J = 3 without the letter tallies (B°_k):
  passes for 23 ≤ q ≤ 61, fails at every q ≤ 19 (ratio up to 1.106 at q = 13; 1.008 at q = 19).
- J = 2 (B_k): fails at every prime 5 ≤ q ≤ 61 (at the nine primes the largest ratio is between 1.156 at q = 13
  and 1.0034 at q = 43): the first levels must be counted, or the unit nodes bounded better (§3.4).

### 2.4 Tests of §2 on exact trees [C]

- The tallies against programs that are not mine. (i) T_i, U_J and the class sizes above every residue r₀ at
  J = 2, 3, 4 agree with the exact trees `W3/pt-ref/rt_<b>*.txt` of the referee of MID (program `rt.c`, read only)
  at b = 10, 14, 22, 26, 34: 444 numbers compared, 0 differences (`W3/pt2/xcheck.py`, `xcheck_out.txt`). (ii) The
  referee of this file counted with a program of its own (`W3/pt2-ref/rref.c`: another digit method, no shared
  code; `W3/REFEREE-P1T-SMALL-PRIMES.md` §3) at all 16 primes 5 ≤ q ≤ 61: T_1, …, T_4, U_4 and the |X_{4,m}|
  equal the table of §2.3 (144 numbers, 0 differences), and the letter tallies E_4[m][e] and the unit tallies by
  e equal the lines of `tally_<b>_4.txt`. At J = 2, 3 the referee's evaluation of B_k from its own tallies gives
  the ratios of §2.3 to the four places printed (its `beval_J2.txt`, `beval_J3.txt`); the tallies of J = 2, 3
  were not compared line by line. The split of the unit tallies by Π₂ (P_J[e][π], used in §3 only) has no second
  implementation. B°_k uses no letter tally.
- The certificate by a second pair of programs of mine, sharing no code with the first: `W3/pt2/cert.py` counts
  T_1, …, T_4, U_4 and the |X_{4,m}| from the definitions (every digit from (R′)² and (R′)³ mod b^(i+1) in Python
  integers, letters as sets, no linear digit formula), and `W3/pt2/cert_check.py` evaluates B°_k ≤ T_1·P_k from
  those nine integers with a tabulated D. `cert_check.py` on the numbers of the table: PASS at all 16 primes, with
  the same largest ratios as `hybrid.py` to the six places printed (`cert_check_out.txt`). `cert.py`:
  agrees with the table at b = 10, 14, 22, 26, 34, 38 (ivory, `cert_out_ivory.txt`) and at b = 46, 58, 62, 74, 82,
  86 (M4, `cert_out_m4.txt`): all twelve lines are equal to the lines made from `tally.c`, so at the nine primes
  every integer of the certificate is counted twice by me (and a third time by the referee, see above). `cert_check.py` on the six lines of the M4: PASS six times
  with the ratios of the table (`cert_check_m4_out.txt`). The rows q = 47, 53, 59, 61 (not among the nine primes)
  are from `tally.c` and from the referee's `rref.c`. The evaluation of B°_k ≤ T_1·P_k was repeated by the
  referee's `beval.py` at all 16 primes: same largest ratios (its report §3).
- Lemma D per node (`W3/pt2/wtest.c`: every node returns its exact numbers of descendants n levels below;
  compared with D_n of its state for every n): b = 10 (depth ≤ 5), 14 (≤ 7), 22 (≤ 8), 26 (≤ 7), 34 (≤ 6): 141,
  6 987, 16 828 261, 53 654 703, 81 744 267 even nodes, 0 violations of (a); the capped nodes among them
  (31, 489, 205 876, 973 645, 2 739 668) tested for (b) with all levels prescribed (capped descendants):
  0 violations. (A comparison at n = 0 is trivial; the comparisons at n ≥ 1 number 226, 13 046, 7 160 493,
  8 243 782, 5 257 991 for (a).) Lemma D (b) in the mixed pattern that Proposition H uses (from a capped node of
  depth i: d levels "stay capped", one level "leave", then free; the descendants n levels below with
  v₂ = i + d exactly, against D_n/2^(d+1)), for every capped node and all 0 ≤ d < n: b = 10 (depth ≤ 5), 14 (≤ 7),
  22 (≤ 8), 26 (≤ 7), 34 (≤ 6): 119, 2 659, 274 515, 395 092, 409 113 comparisons, 0 violations.
- Proposition H per class: every one of the parts of B_k (unit; class m for each m; capped) against the true number
  of nodes of that class at every depth of the exact trees (b = 10, 14, 22 to full depth,
  `W3/pt/out_<b>.txt`; b = 26 to full depth, `pt2/tree_26.txt` of §4; b = 34 to depth 6, from
  `rt_34_K5.txt` of the referee of MID converted to `pt2/tree_34.txt`), for J = 2, 3, 4: 805 comparisons
  (the unit part three times: Lemma 2, W, W4), none below the true count; the largest true/part ratio is
  0.85 (`hybrid_summary.txt`). The referee of this file repeated the comparison for the parts of B_k with its own
  trees (b = 10, 14, 22, 26 to full depth; 596 comparisons, none below the true count; its report §4).

## 3. Unit nodes (item 1)

### 3.1 Lemma V

**Lemma V [P].** Let N be a unit node of depth j ≥ 1 with representative R ∈ [0, b^j), digits c, c′ as in §1,
state (f₀, f₁), π = c mod 2, π′ = 1 − π. Call the digit t ∈ ℤ/b *of type A* if t ≡ c + c′ (mod 2) and *of type B*
otherwise.
(a) d₂(t) ≡ π (mod 2) for every t; d₃(t) ≡ π for t of type A and d₃(t) ≡ π′ for t of type B.
(b) (*twins*) d₂(t + q) = d₂(t), and t, t + q have opposite types. On the q digits of type A, t ↦ d₂(t) is a
bijection onto E_π and t ↦ d₃(t) is a bijection onto E_π; on the q digits of type B, t ↦ d₂(t) is a bijection
onto E_π and t ↦ d₃(t) a bijection onto E_π′.
(c) N has at most f_π children of type A, and none if f_π < 2; at most min(f₀, f₁) children of type B;
ch(N) ≤ f_π + min(f₀, f₁) (which is b − 2j when f_π ≥ f_π′ and b − 2j − (f_π′ − f_π) otherwise). A child of type
A has the state of N with f_π lowered by 2, a child of type B the state (f₀ − 1, f₁ − 1).
(d) (*twin rule*) Let j ≥ 2 and w(t) = ((⌊R²/b^j⌋ mod 2b) + 2r₀t) mod 2b ∈ [0, 2b). Then d₂(t) = w(t) mod b and the
child t has next square digit of parity Π₂(child t) = ⌊w(t)/b⌋. Consequently Π₂(child t + q) ≠ Π₂(child t)
whenever both twins are children; and, with c₁ the digit j + 1 of R² and a = (c + 2c₁) mod 4,
Π₂(child t) = 0 iff d₂(t) ≡ a + 2t (mod 4), d₂(t) taken in [0, b).

*Proof.* (a) 2r₀t is even and b is even, so d₂(t) ≡ c; 3r₀² is odd, so d₃(t) ≡ c′ + t (mod 2), which is ≡ c
iff t ≡ c + c′. (b) 2r₀q = r₀·b ≡ 0 (mod b), and q is odd. By the Chinese remainder theorem t ↦ t mod q is a
bijection from the digits of one parity onto ℤ/q; d₂(t) = c + 2·(r₀t mod q) as residues mod 2q, and r₀ is
invertible mod q: d₂ is a bijection from the digits of one type onto E_π. gcd(3r₀², b) = 1, so t ↦ d₃(t) is a
bijection of ℤ/b; by (a) it maps the q digits of type A into E_π, hence onto, and those of type B onto E_π′.
(c) Children of type A have distinct d₂ ∈ E_π ∖ U (at most f_π of them) and need two different free residues of
parity π, d₂ and d₃; children of type B have distinct d₂ ∈ E_π ∖ U and distinct d₃ ∈ E_π′ ∖ U. The states are
read off (a). (d) (R + t·b^j)² = R² + 2Rt·b^j + t²·b^(2j) and 2j ≥ j + 2: modulo b^(j+2) the last term vanishes.
With Y = ⌊R²/b^j⌋, the digits j and j + 1 of the child's square are therefore the two low base-b digits of
Y + 2Rt: the digit j is (Y + 2Rt) mod b = d₂(t), and the digit j + 1 has the parity of ⌊((Y + 2Rt) mod 2b)/b⌋
(b is even). Since R ≡ r₀ (mod b), 2Rt ≡ 2r₀t (mod 2b): (Y + 2Rt) mod 2b = w(t). The digit j + 1 of the square
of the child's representative R + t·b^j ∈ [0, b^(j+1)) is the child's own c, so its parity is Π₂(child t).
w(t + q) = w(t) + r₀·b ≡ w(t) + b (mod 2b) (r₀ odd): the quotient ⌊w/b⌋ flips. Finally 4 | 2b and b ≡ 2 (mod 4)
give w(t) ≡ c + 2c₁ + 2t (mod 4), and w(t) = d₂(t) + b·Π₂(child t) ≡ d₂(t) + 2Π₂(child t) (mod 4). ∎

At depth j = 1 the term t²b² reaches the digit j + 1 = 2 and adds t² ≡ t to its parity: the two twins then have
the *same* next parity. This is why (d) and Lemma W start at depth 2.

### 3.2 Lemma W

Define W_0(f₀, f₁, π) = 1 and, for n ≥ 1, with f_π, f_π′ the entries of (f₀, f₁) of parity π and 1 − π,
μ = min(f₀, f₁),

  α_p = W_{n−1}(the state with f_π lowered by 2; p) if f_π ≥ 2, else 0;  β_p = W_{n−1}(f₀ − 1, f₁ − 1; p) if μ ≥ 1, else 0  (p = 0, 1);
  W_n(f₀, f₁, π) = μ·max(α₀ + β₁, α₁ + β₀) + (f_π − μ)·max(α₀, α₁).

**Lemma W [P].** A unit node of depth j ≥ 2 with state (f₀, f₁) and Π₂ = π has at most W_n(f₀, f₁, π) descendants
of depth j + n, for every n ≥ 0. Moreover W_n(f₀, f₁, π) ≤ Π(j, j + n) for a state of depth j (f₀ + f₁ = b − 2j).

*Proof.* Induction on n; n = 0 is clear. Let n ≥ 1. By Lemma V (b) every child has its d₂ among the f_π free
residues ℓ of parity π, and each such ℓ is the value of d₂ at exactly one digit of type A and one of type B (a
pair of twins). For a fixed ℓ: if both twins are children, they have opposite next parities (Lemma V (d),
j ≥ 2), say p and 1 − p, and the states of Lemma V (c); by induction (the children have depth j + 1 ≥ 2) they
have together at most α_p + β_{1−p} ≤ max(α₀ + β₁, α₁ + β₀) descendants of depth j + n. If only the twin of
type B is a child: at most max(β₀, β₁) ≤ max(α₀ + β₁, α₁ + β₀). If only the twin of type A: at most
max(α₀, α₁). The number of ℓ whose twin of type B is a child is at most μ (Lemma V (c)), and
max(α₀ + β₁, α₁ + β₀) ≥ max(α₀, α₁) ≥ 0: the total is at most μ·max(α₀ + β₁, α₁ + β₀) + (f_π − μ)·max(α₀, α₁).
(When f_π < 2 no child of type A exists and α = 0 is correct; when μ = 0 no child of type B exists.)
The last assertion: by induction α_p, β_p ≤ Π(j + 1, j + n), so W_n ≤ (μ + f_π)·Π(j + 1, j + n) ≤
(b − 2j)·Π(j + 1, j + n). ∎

For 2 ≤ J < k ≤ q let P_J[e][π] be the number of unit nodes of depth J with e even letters and Π₂ = π. Then

  U_k ≤ UW_k := Σ_{e,π} P_J[e][π]·W_{k−J}(q − e, q − (2J − e), π) ≤ U_J·Π(J, k),

and Proposition H holds with its unit term replaced by UW_k; call that bound B′_k.

**Lemma W4 [P].** Define W4_0(f₀, f₁, π) = 1 and for n ≥ 1, with α_p, β_p defined as above from W4_{n−1} in place
of W_{n−1}, μ = min(f₀, f₁) and λ = max(0, f_π − (q + 1)/2),

  W4_n(f₀, f₁, π) = max{ g·α₀ + h·α₁ + x·β₁ + y·β₀ : g + h = f_π, g ≥ λ, h ≥ λ, 0 ≤ x ≤ g, 0 ≤ y ≤ h, x + y ≤ μ }

(g, h, x, y integers). A unit node of depth j ≥ 2 with state (f₀, f₁) and Π₂ = π has at most W4_n(f₀, f₁, π)
descendants of depth j + n, for every n ≥ 0; and W4_n ≤ W_n.

*Proof.* Induction on n. Let s = (c + c′) mod 2, the parity of the digits of type A, and κ = (a + 2s) mod 4 with
a as in Lemma V (d); κ ≡ c ≡ π (mod 2). By Lemma V (d) a child t has next parity 0 iff d₂(t) ≡ a + 2t (mod 4):
for a child of type A (2t ≡ 2s mod 4) iff d₂(t) ≡ κ, for a child of type B (2t ≡ 2s + 2) iff d₂(t) ≡ κ + 2
(mod 4). Split the f_π free residues ℓ of parity π, taken as integers in [0, b), into G = {ℓ ≡ κ (mod 4)} and
H = {ℓ ≡ κ + 2 (mod 4)}, g = |G|, h = |H|, g + h = f_π. For ℓ ∈ G the twin of type A with d₂ = ℓ, if it is a
child, has next parity 0 and so at most α₀ descendants of depth j + n (induction; its depth is j + 1 ≥ 2, its
state is that of Lemma V (c)), and the twin of type B, if a child, has next parity 1 and at most β₁; for ℓ ∈ H
the two bounds are α₁ and β₀. Let x, y be the numbers of ℓ in G, in H whose twin of type B is a child;
x + y ≤ μ by Lemma V (c). So N has at most g·α₀ + h·α₁ + x·β₁ + y·β₀ descendants of depth j + n. Each residue
class mod 4 contains at most (q + 1)/2 of the integers 0, …, b − 1 (b = 2q ≡ 2 mod 4: the classes of 0 and 1
have (q + 1)/2 elements, those of 2 and 3 have (q − 1)/2); so g, h ≤ (q + 1)/2 and hence g, h ≥ f_π − (q + 1)/2:
the bound is one of the numbers over which W4_n is the maximum. W4_n ≤ W_n: by induction the α, β of W4 are at
most those of W, and g·α₀ + h·α₁ + x·β₁ + y·β₀ = x(α₀ + β₁) + y(α₁ + β₀) + (g − x)α₀ + (h − y)α₁ ≤
(x + y)·max(α₀ + β₁, α₁ + β₀) + (f_π − x − y)·max(α₀, α₁) ≤ μ·max(α₀ + β₁, α₁ + β₀) + (f_π − μ)·max(α₀, α₁). ∎

(For a fixed g the best x, y are found greedily: the larger of β₁, β₀ first; the programs do this.) Put
UW4_k := Σ_{e,π} P_J[e][π]·W4_{k−J}(q − e, q − (2J − e), π) ≤ UW_k, and B″_k for Proposition H's bound with the unit
term UW4_k.

### 3.3 Tests of §3 on exact trees [C]

- Lemma V (c), (d) per node (`tally.c`, line V): at every base b = 2q, 5 ≤ q ≤ 61, every unit node of depth < 4:
  0 nodes with more than f_π children of type A, 0 with more than min(f₀, f₁) of type B, 0 with
  ch > f_π + min(f₀, f₁); every child of a unit node of depth 2 or 3 tested for the formula
  Π₂(child) = [d₂ ≢ a + 2t (mod 4)] of (d): 0 violations (for example b = 86: 260 170 unit nodes, 19 128 780
  children; b = 26: 4 585 and 67 599).
- Lemma W per node (`wtest.c`): the exact number of descendants n levels below every unit node of depth ≥ 2
  against W_n of its state and parity, for every n: b = 10 (depth ≤ 5), 14 (≤ 7), 22 (≤ 8), 26 (≤ 7), 34 (≤ 6):
  193, 7 114, 18 542 217, 55 806 360, 85 315 020 unit nodes, 0 violations (comparisons at n ≥ 1: 293, 13 181,
  7 894 877, 8 571 387, 5 487 012). For the unit nodes of depth 1, which the lemma does not cover, the
  inequality was looked at as well: it held at all 43 unit nodes of depth 1 of these five bases (289 comparisons;
  not claimed).
- Lemma W4 per node (`wtest.c`): the same comparison with W4_n at the same unit nodes (b = 10 to depth 5, 14
  to 7, 22 to 8, 26 to 7, 34 to 6: 193, 7 114, 18 542 217, 55 806 360, 85 315 020 unit nodes): 0 violations.
  W4_n < W_n needs n ≥ 2; the comparisons with W4_n < W_n number 4, 123, 36 817, 338 305, 281 906.
- UW_k and UW4_k against the true number of unit nodes at every depth of the exact trees (the trees listed in §2.4), J = 2, 3, 4:
  never below (these comparisons are among the 805 of §2.4). This is the stronger test of W4: deep levels,
  where W4 is far below W.

### 3.4 What W gives [C]

*Not refereed numerically: the referee read Lemmas V, W, W4 (proved as stated) and did not re-evaluate the numbers
of this subsection (its note N4); Theorem 3 is recorded without it.*

(i) *The size of the saving.* θ_k = UW_k/(U_J·Π(J, k)) and θ4_k = UW4_k/(U_J·Π(J, k)) for J = 2
(`hybrid_<b>_2.txt`):

| q | | k = 3 | 6 | 9 | 12 | q − 1 | q |
|---|---|---|---|---|---|---|---|
| 13 | θ | 0.9644 | 0.9074 | 0.8643 | 0.8490 | 0.8490 | 0.5932 |
| 13 | θ4 | 0.9644 | 0.8628 | 0.7904 | 0.7505 | 0.7505 | 0.5269 |
| 17 | θ | 0.9768 | 0.9394 | 0.9076 | 0.8864 | 0.8801 | 0.6137 |
| 17 | θ4 | 0.9768 | 0.8952 | 0.8194 | 0.7646 | 0.7317 | 0.5118 |
| 43 | θ | 0.9883 | 0.9673 | 0.9473 | 0.9284 | 0.8749 | 0.6096 |
| 43 | θ4 | 0.9883 | 0.9471 | 0.8987 | 0.8467 | 0.5848 | 0.4076 |

With W the ratio stops falling near 0.875 at large q (q = 43: 0.8749 at k = 42); with W4 it falls for about
three quarters of the levels (q = 43: 0.606 at k = 30, 0.585 at k = 42). In the unit of (4.1) (one unit = P_k
nodes; the unit residues weigh q − 2) the unit part of the bound is UW_k/P_k resp. UW4_k/P_k in place of
(q − 2) − n₁/(q − 1); over the nine primes its distance from q − 2 is, at k = 6, 1.7 to 2.7 with W and 2.2 to 3.5
with W4, and at k = q − 1, 2.3 to 6.4 with W and 3.3 (q = 13) to 17.9 (q = 43) with W4, against
n₁/(q − 1) = 0.25 to 0.48 in (4.1) (`acc41_out.txt`; of this, the exact count of the unit nodes of depth 2 alone
contributes (q − 2) − U_2/(b − 2), which is 0.79 at q = 13).

(ii) *The hybrid at J = 2* (`hybrid_summary.txt`). With W4 (B″_k): B″_k ≤ T_1·P_k for every 3 ≤ k ≤ q at every
prime 11 ≤ q ≤ 61; at the nine primes the largest ratio is 0.9954 (q = 13, at k = 12), 0.9581, 0.9450, 0.9496,
0.9666, 0.9624, 0.9685, 0.9764, 0.9701 (q = 17, …, 43, at k = 5 or 3); it fails at q = 5 (k = 5) and q = 7
(k = 6, 7). With W (B′_k): passes for 19 ≤ q ≤ 61, fails at q = 13 for k = 9, …, 12 (1.0411 at k = 12), at q = 17
for k = 14, 15, 16 (1.0113 at k = 16), and at q ≤ 11. With Lemma 2 (B_k): fails at every prime (§2.3). So, at the
price of Lemmas V and W4, the product bound at every depth of the nine primes also follows from the tallies of
the nodes of depth 2 alone (fewer than 4q² nodes); at q = 13 with little room.

(iii) *The accounting (4.1) of MID with W, W4.* (4.1) bounds the unit residues by P_k·[(q − 2) − n₁/(q − 1)] and
the even residues by P_k·[(q − 2) + Excess_k − SavingsEven_k]; its margin is
SavingsEven_k + n₁/(q − 1) − Excess_k. Replacing the unit bound by UW_k or UW4_k (J = 2) gives the margin
SavingsEven_k + (q − 2) − UW_k/P_k − Excess_k, resp. with UW4_k (`W3/pt2/acc41.py`; the even part in floating
point exactly as `W3/pt/thm1.py`, whose least margins it reproduces to the four places printed; the unit part
exact):

| q | least margin of (4.1) (MID) | with W | with W4 | closes with W4 |
|---|---|---|---|---|
| 13 | −3.9087 (k = 13) | −1.0761 (k = 11) | −0.2616 (k = 8) | no: margins for k = 6, …, 13: +0.34, +0.28, −0.26, −0.12, −0.04, −0.13, +0.25, +1.38 |
| 17 | −1.4728 (k = 10) | +0.5193 (k = 6) | +1.1467 (k = 6) | yes |
| 19 | −1.1974 (k = 11) | +1.1521 (k = 6) | +1.7610 (k = 6) | yes |
| 23 | −0.1999 (k = 7) | +2.0994 (k = 7) | +3.0392 (k = 7) | yes |
| 29 | −0.4776 (k = 9) | +1.2926 (k = 6) | +2.0669 (k = 6) | yes |
| 31 | −0.6157 (k = 9) | +1.7982 (k = 6) | +2.5413 (k = 6) | yes |
| 37 | −0.2475 (k = 6) | +1.8473 (k = 6) | +2.6302 (k = 6) | yes |
| 41 | −0.3888 (k = 7) | +1.4847 (k = 6) | +2.3177 (k = 6) | yes |
| 43 | −0.1070 (k = 6) | +2.1398 (k = 6) | +2.9374 (k = 6) | yes |

So the unit saving asked for in item 1 exists and is of order 2 to 18 units; it closes (4.1) at eight of the nine
primes. At q = 13 it leaves −0.26 at worst (k = 8, …, 11): there the excess of the even residues (4.47 units at
k = 11, `acc41_out.txt`) is larger than what the 11 unit residues can give back in this accounting. This item
is a computed remark in floating point; where a sign matters the margins are at least 0.04 in absolute value
(q = 13, k = 10), and nothing is deduced from it: Theorem 3 does not depend on it.

### 3.5 What the unit lemmas do not give [J]

- The bound ch ≤ f_π + min(f₀, f₁) alone, with the next parity left free, saves nothing after the first level:
  an adversary gives every child the parity of its majority side. The twin rule forces one twin of each pair
  onto the other side, but leaves the choice of which; this is why W saves a bounded fraction only (θ near
  0.875). The rule mod 4 takes the choice away for all but (q + 1)/2 of the free residues; W4 uses it only through
  the sizes of the classes mod 4, and its constraint λ = f_π − (q + 1)/2 disappears once (q − 1)/2 residues of the
  parity are used: from there on W4 is W started from a more unbalanced state.
- Not built [L]: a value function on the four numbers of free residues mod 4 (the state would record which class
  the used letters came from). It would keep the constraint at every depth. I do not know how much it gains.
- At q = 13 the accounting (4.1) stays open by 0.26 with W4; these routes fail there because the deficit of
  (4.1) at q = 13 sits in the even residues (few residues, large excess), which no bound for unit nodes repays
  beyond their weight q − 2 = 11.

## 4. Direct exact counts: what is feasible, and b = 26 in full (item 2)

**Done [C]: the full tree of b = 26.** `ptree 26 12 0 <r0>` (the program of the first assignment, `W3/pt/ptree.c`:
every node of depth ≤ 12 with its children counted), one residue r₀ after the other on one M4 core: 20 minutes
15 seconds, 11 845 521 646 nodes of depth ≤ 12 visited (9.7·10⁶ per second). Output `W3/pt2/tree_26.txt` (lines
"T i r0 m N sumch"; m = −1 for unit residues). The exact level totals:

| k | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| T_k(26) | 22 | 477 | 8 501 | 124 182 | 1 460 388 | 13 485 392 | 94 382 112 |
| T_k/(T_1P_k) | 1 | 0.903 | 0.732 | 0.535 | 0.349 | 0.202 | 0.101 |

| k | 8 | 9 | 10 | 11 | 12 | 13 |
|---|---|---|---|---|---|---|
| T_k(26) | 479 208 297 | 1 658 857 420 | 3 572 862 338 | 4 122 356 277 | 1 902 776 240 | 146 416 039 |
| T_k/(T_1P_k) | 0.0426 | 0.0148 | 0.00397 | 0.000764 | 8.82·10⁻⁵ | 3.39·10⁻⁶ |

T_1, …, T_8 agree with the record and T_9 with `W3/pt-ref/rt_26_K8.txt` of the referee of MID. T_10, …, T_13 were
first counted by this one program (the sum of the children counted at depth i equals T_{i+1} at every depth, an
internal check only) and then recounted by the referee of this file with a program of its own
(`W3/pt2-ref/rref.c`, output `W3/pt2-ref/tree_26_K13.txt`; its report §4): T_1, …, T_13 and all 90 class sizes of
depth ≤ 12 are equal, so the consequences below rest on two independent programs.
Consequences [C]: (1) the product bound at q = 13 at every depth, by count alone; (2) Conjecture T level by level
at b = 26: T_{i+1} ≤ (b − 2i)·T_i for every 1 ≤ i ≤ 12, with quotients T_{i+1}/((b − 2i)T_i) = 0.903, 0.810, 0.730,
0.653, 0.577, 0.500, 0.423, 0.346, 0.269, 0.192, 0.115, 0.0385 (from i = 6 on within 10⁻⁴ of (b − 2i − 1)/b, the
value for independent uniform digits); (3) every part of B_k, B′_k, B″_k for J = 2, 3, 4 is at least the true size
of its class at every depth 5 ≤ k ≤ 13 (§2.4).

**The other primes** (estimates [J]; measured rates [C]: 7·10⁶ to 10⁷ nodes per second on one M4 core at b = 26; a
node costs b child tests, about 2·10⁸ child tests per second; the exact T_k costs about T_{k−1}·b child tests;
the T_k beyond the counted depths are extrapolated from the level quotients):

| q | full depth q | within about a day of one core |
|---|---|---|
| 17 | not feasible: the levels grow to about 10¹⁵ nodes each for k between 13 and 16 | T_8 in about 10 minutes, T_9 in about 3 hours, T_10 in about a day |
| 19 | not feasible | T_8 in about 40 minutes, T_9 in about 11 hours |
| 23 | not feasible | T_7 in about 10 minutes, T_8 in about 5 hours |
| 29 to 43 | not feasible | q = 29: T_7 in about an hour; q = 43: T_5 in 20 seconds, T_6 in about 25 minutes, T_7 in about 28 hours |

So an exact count settles q = 13 by itself and nothing else; for the other eight primes the hybrid of §2 is the
computation that closes, and it needs depth 4 only (a few seconds per prime at most on one core of ivory, not
timed one by one; the largest, b = 122, enumerates 1.6·10⁶ nodes of depth 3). A deeper J is not needed anywhere.

## 5. What stays open (item 3)

- Product bound at b = 2q, q ≥ 5 prime, every depth: nothing. Theorem 3 is refereed (`W3/REFEREE-P1T-SMALL-PRIMES.md`);
  the referee confirmed the three narrowest points: Lemma D (b) (the halving along prescribed levels), the
  bookkeeping of the classes in Proposition H (which levels are prescribed, and that P1T Theorem C is applied only
  at levels j ≥ 2m + 3, j < q), and the 5 integers per prime of the table in §2.3 (by its own count).
- A proof without the depth-4 count: (a) the hybrid at J = 2 with Lemmas V and W4 closes at every prime
  11 ≤ q ≤ 61 (§3.4 (ii)); it needs the nodes of depth 2 only and is open only in the sense that its
  numbers are not refereed (Lemmas V, W4 are); it fails at q = 5, 7, which are exact counts in the record. (b) The accounting (4.1) with W4
  closes for 17 ≤ q ≤ 43 and stays open at q = 13 for k = 8, 9, 10, 11 by 0.26, 0.12, 0.04, 0.13 (§3.4 (iii)).
- Not touched here: Conjecture T level by level (T_{i+1} ≤ (b − 2i)·T_i) at any level beyond those of the record;
  composite bases other than 2q.

## 6. Programs and runs

All in `W3/pt2/`; every run on ivory under `nice -n 19 ionice -c3`, a memory limit and a timeout, one at a time.

| Program | What it does | Runs |
|---|---|---|
| `tally.c` (`tally b J`) | exact tallies at depth J (lines T, U, P, E, X) and the per-node checks of Lemma V (line V) | b = 2q for the 16 primes 5 ≤ q ≤ 61, J = 2, 3, 4: `tally_<b>_<J>.txt`; each a few seconds at most |
| `hybrid.py` | D, W, W4, the parts of B_k, B′_k, B″_k, B°_k, exact comparison with T_1P_k; comparison of every part with the exact trees (`W3/pt/out_<b>.txt`, or `tree_<b>.txt` here) when present | `hybrid_<b>_<J>.txt`, `hybrid_summary.txt` |
| `wtest.c` (`wtest b K`) | per-node test of Lemma D (a), (b), Lemma W and Lemma W4 on the exact tree to depth K | `wtest_<b>_<K>.txt` for (10, 5), (14, 7), (22, 6), (22, 7), (26, 6), (34, 5) on ivory; (22, 8), (26, 7), (34, 6) on the M4 (1, 3, 4 seconds; these replace the files of an earlier version of the program run on ivory, whose lines for Lemma D (a), (b) and Lemma W they repeat exactly) |
| `W3/pt/ptree.c` (first assignment) | the exact tree of b = 26 to depth 12 with children (M4, `~/claude/w3-pt/full26/`, script `run26.sh`) | `tree_26.txt` |
| `xcheck.py` | tallies against `W3/pt-ref/rt_<b>*.txt` of the referee of MID | `xcheck_out.txt` |
| `cert.py` (`cert.py b …`) | second count of T_1..T_4, U_4, \|X_{4,m}\| from the definitions | `cert_out_ivory.txt` (b = 10, …, 38), `cert_out_m4.txt` (b = 46, …, 86; 23 seconds on the M4 for the six) |
| `cert_check.py` | second evaluation of B°_k ≤ T_1P_k (J = 4) from the lines of `cert.py` | `cert_check_out.txt` (input `cert_from_tally.txt`, the numbers of the table), `cert_check_m4_out.txt` (input `cert_out_m4.txt`) |
| `acc41.py` | (4.1) with the unit term replaced by W and by W4 (floating point for the even part) | `acc41_out.txt` |

To reproduce Theorem 3's computed part: `cc -O2 -o tally tally.c`; `./tally 86 4 > tally_86_4.txt` (and the other
bases); `python3 -I hybrid.py tally_86_4.txt` prints "without letter tallies: max … ALL k PASS". Or, without any
of these: `python3 -I cert.py 86 > c.txt; python3 -I cert_check.py c.txt` (seconds for b = 86 in Python).

## 7. Not checked

Refereed once (`W3/REFEREE-P1T-SMALL-PRIMES.md`, evidence `W3/pt2-ref/`): Lemma D (a), (b), Proposition H, Theorem 3,
Corollary 4, Lemma V, Lemma W, Lemma W4 are proved as stated, no error or gap. Three items of the first version
of this section are now checked by the referee's own programs (no code shared with mine):
- the class sizes of depth 4, with T_1, …, T_4 and U_4, at all 16 bases b = 10, …, 122 (its §3); before, a program
  not mine (`rt.c` of the referee of MID) had confirmed them at b ≤ 34 only;
- the letter tallies E_4[m][e] and the unit tallies by e at all 16 bases (its §3); before, they had no second
  implementation;
- T_1, …, T_13 of b = 26 with the 90 class sizes of depth ≤ 12 (its §4); before, T_10, …, T_13 came from `ptree`
  alone.

Still not checked:
- §3.4 is not refereed numerically: θ and θ4, the hybrid at J = 2 with W and W4, and the margins of (4.1) are my
  computations alone. `acc41.py` is floating point for the even part; its margins were not enclosed rigorously
  (the smallest in absolute value is 0.04, at q = 13, k = 10, with W4). Nothing is deduced from it.
- The letter tallies at J = 2, 3 were not compared line by line with another program (the referee's ratios of
  B_k at J = 2, 3, from its own tallies, agree with mine); the split P_J[e][π] of the unit tallies by Π₂ (used by
  B′_k, B″_k only) has no second implementation; `wtest.c` computes states independently of `tally.c` only in the
  sense of a second program of mine.
- The per-node tests of `wtest.c` and `xcheck.py` were not re-run by the referee.
- P1T Lemma 2, Lemma 3′, Theorem C and MID Theorem 1 are taken as refereed; I did not re-derive Theorem C
  (it rests on TB.3 Lemma 3), nor did the referee.
- The estimates of §4 for the other primes are extrapolations, not checked by the referee.
