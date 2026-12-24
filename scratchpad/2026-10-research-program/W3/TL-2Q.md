# TL2Q: the tail law at b = 2q (q an odd prime)

*One prover of this program, working alone. Started 2026-12-24 06:27 UTC (`date -u`). Working files `W3/tl2q/`.
Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] a lead from elsewhere not re-proved
here (source named). Section 3 of the outside paper on conjecture 3 is cited as "S3", in the step numbering of our
referee's report `Z3/REFEREE-P2.md` §2.1 (steps 1–9).*

## State and next step

(Rewritten at 06:51 UTC 2026-12-24, `date -u`.) The written work is complete: §§0–5. What is left is one run whose results only
extend the tables of §1.2. **Running:** eventeo, `~/research/w3-tl2q/`, `run3.sh`, **PID 59392, started 06:49:15 UTC**
(`date -u` in the same call; uptime load 4.05 read in the call before): `tlbig` to depth 4 for the 17 primes
67 ≤ q ≤ 149 (q ≤ 103 done and in §1.2; 206 running at 06:51 UTC), to depth 3 for q = 199, 211, 251, 257, 307, 311,
401, 409, 499, 503, then `tl 34 8` and `tl 58 6`; expected end about 07:50 UTC; end marker `run3.done`; hold
file `~/research/keep-up.w3-tl2q` exists. (run2, PID 55564, was stopped by me at 06:49:03 UTC with its child
PID 57597; nothing of run1/run2 runs.) **Next when resumed:** copy `big_*.txt`, `tl_34_8.txt`, `tl_58_6.txt` to
`W3/tl2q/`; run `summ.py` and `cmax.py` (they read `tl_*` and `big_*`); add the rows to §1.2 and the ranges to §0
and §2; remove `~/research/keep-up.w3-tl2q` on eventeo; check `ps -u claude` there and on ivory.

## 0. Results in short

- **The data [C]** (§1). For every b = 2q with an exact tree (full depth at b = 10, 14, 22, 26; depth ≥ 4 at 23
  bases up to 194) the ratio T_k(2q)/M_k(2q) is *flat in k* from depth 2–3 on, at a constant c_b, and
  c_b = 1 − θ_b/b with 2.57 ≤ θ_b ≤ 3.94 at every base counted (2.58 ≤ θ_b ≤ 3.29 for 26 ≤ b ≤ 194). At b = 26:
  T_13 = 146,416,039, M_13 = 162,541,964.05 (the director's 1.63·10⁸ is right), ratio 0.90079, and 0.9002–0.9014
  at every depth 3 ≤ k ≤ 13. Almost all of the deviation is the first digit: T_1/M_1 = (b − 4)/(b − 1), and
  b·|T_k/M_k − (b − 4)/(b − 1)| ≤ 0.56 at every counted depth of every 26 ≤ b ≤ 194 (≤ 0.25 from b = 134). Unit and even nodes are each about half the tree
  (E_k/U_k = 0.96 at b = 26, 0.996 at b = 46): the even nodes are not a lower-dimensional part.
- **The statement the data support** (§2): form (a), T_k(2q) = M_k(2q)·(1 + O(1/b)) uniformly in 1 ≤ k ≤ q, and
  more precisely T_k/M_k = (b − 4)/(b − 1) + O(1/b) with a small constant. Not form (b) with c ≠ 1, and no drift
  with k/b. [C] in the ranges above, [J] beyond them.
- **Proved [P]** (§3.1): an exact one-step identity: T_{j+1} = m_j·T_j + Par_j + Off_j, m_j = M_{j+1}/M_j, where
  Par_j measures the correlation of the next digit parities with the state (f₀, f₁) and Off_j the correlation of the
  offsets with the letters; for each node the parity-and-offset average of its number of children is exactly the
  model's. And (§3.4) a twin cancellation: the parent's imbalance f₀ − f₁ drops out of the next-level parity
  correlation over every complete twin pair.
- **The failing step of S3 at b = 2q [P]** (§3.2): S3 step 6 (centered estimate) needs every frequency outside the
  projection to have denominator > b^k; at b = 2q the frequency (0, 1/2^(k+1)) lies outside it and survives the
  z-average for a fraction 2^(−⌈(k+1)/2⌉) of the offsets a; the 2-adic Fourier mass of the centered test then
  enters the step bound with a factor 4^d·2^(−(k+1)/4) ≥ 1, so the bound is o(p_d) only if that mass almost vanishes,
  which it does not in the data.
- **The repair and the exact missing inequality [P given S3 steps 1–5, 7 as refereed, L]** (§3.3, Theorem R):
  project also onto the 2-adic part (W mod 2^m q^k instead of W mod b^k); S3's steps 1–8 then go through at
  b = 2q (root count mod q^β, q ≥ 5, re-proved here; step 9, the fixed depth, is prime-power specific and is only
  sketched for 2q), and the main term is no longer q_j·p_d/p_j but q_j·Γ_{j,n},
  the average over the depth-j nodes and their 2-adic lifts of a conditional continuation probability. Hence
  **the tail law at b = 2q, uniformly in T ≤ k ≤ q for b ≥ b₀, is equivalent (up to S3's error terms) to the
  parity-equidistribution statement (PE): Γ_{j,n} = (b − 2j)_(2n)/b^(2n)·(1 + η_{j,n}) with η_{j,n} = o(1/log b)
  along the recursion** (j ≈ 11d/12, n ≈ d/12). (PE) is not proved. Its one-level case n = 1 is the vanishing of
  the correlation Σ_v (−1)^(Π₂(v))·(f₀(v) − f₁(v)); in the data η_{j,1} and η_{j,2} are of order 10⁻³–10⁻⁴ from
  j = 3 on (§1.3, §1.4). §3.5 shows why S3's own z-averaging cannot prove (PE): the 2-adic frequencies on a "dual
  line" survive it, one scale down.
- **What it would give** (§4): with the tail law at 2q the next steps of N3 are the joint transfer (paper §4), the
  vertical-mode lattice count (paper §7 §5, prime-power specific) and the exterior count (§8); the first two use
  the prime-power hypothesis.

## 1. The data [C]

### 1.1 Sources and programs

- Existing exact trees: `W3/pt2/tree_26.txt` (full tree of b = 26, one program, lines "T i r0 m N sumch");
  `W3/pt2-ref/tree_10_K5.txt`, `tree_14_K7.txt`, `tree_22_K11.txt` (the referee's full trees of 10, 14, 22) and
  `W3/pt2-ref/d4_<b>.txt` (depth 4 at 16 bases, totals T and unit counts U).
- Mine: `W3/tl2q/tl.c` (DFS on the tree with 128-bit residue arithmetic modulo b^K; shares no code with
  `ptree.c`, `tally.c`, `rref.c`; it is a fourth independent counter). Per depth it prints the unit and even node
  counts and, per depth j < K, the sums needed for §1.3. **Cross-checks:** at b = 10 (K = 5), 14 (K = 7) its
  T_k and U_k equal the referee's at every depth; at b = 22 (K = 8) and b = 26 (K = 7) its T_k and U_k equal the
  referee's and `tree_26.txt` at every depth. Runs on eventeo (`~/research/w3-tl2q/`), copies of the outputs in
  `W3/tl2q/tl_<b>_<K>.txt`. Analysis scripts `W3/tl2q/agg26.py`, `tab.py`, `ana.py`, `summ.py`.
- M_k(b) = b^k·(b)_(2k)/b^(2k) = (b)_(2k)/b^k, exact rationals throughout.

### 1.2 T_k/M_k, every base and depth available

(`summ.py`; θ_b = b(1 − c_b) and ε_b·b = b·(c_b/((b − 4)/(b − 1)) − 1), c_b = T_k/M_k at the deepest k counted;
last column = how far the record's product bound T_1·∏_{1≤i<k}(b − 2i) is above M_k at that depth.)

| b | q mod 4 | depths | T_k/M_k, k = 1, 2, 3, 4 | deepest k: T_k/M_k | θ_b | ε_b·b | T_1P_k/M_k at deepest k |
|---|---|---|---|---|---|---|---|
| 10 | 1 | 1–5 | 0.6667, 0.7143, 0.8333, 0.8102 | 0.6063 | 3.94 | −0.91 | 63.5 |
| 14 | 3 | 1–7 | 0.7692, 0.7914, 0.7970, 0.8078 | 0.8162 | 2.57 | +0.85 | 557 |
| 22 | 3 | 1–11 | 0.8571, 0.8326, 0.8267, 0.8237 | 0.8256 | 3.84 | −0.81 | 3.48·10⁴ |
| 26 | 1 | 1–13 | 0.8800, 0.8987, 0.9014, 0.9009 | 0.9008 | 2.58 | +0.61 | 2.66·10⁵ |
| 34 | 1 | 1–4 | 0.9091, 0.9244, 0.9220, 0.9227 | 0.9227 | 2.63 | +0.51 | 1.47 |
| 38 | 3 | 1–7 | 0.9189, 0.9194, 0.9215, 0.9213 | 0.9213 (k = 5, 6, 7: 0.92130, 0.92128, 0.92126) | 2.99 | +0.10 | 3.95 |
| 46 | 3 | 1–6 | 0.9333, 0.9315, 0.9323, 0.9326 | 0.9326 (k = 5, 6: 0.93256, 0.93256) | 3.10 | −0.04 | 2.16 |
| 58 | 1 | 1–4 | 0.9474, 0.9521, 0.9525, 0.9528 | 0.9528 | 2.74 | +0.33 | 1.24 |
| 62 | 3 | 1–5 | 0.9508, 0.9512, 0.9513, 0.9515 | 0.9514 | 3.01 | +0.04 | 1.43 |
| 74 | 1 | 1–5 | 0.9589, 0.9602, 0.9604, 0.9605 | 0.9605 (k = 5: 0.96048) | 2.92 | +0.12 | 1.35 |
| 82 | 1 | 1–4 | 0.9630, 0.9673, 0.9676, 0.9677 | 0.9677 | 2.65 | +0.40 | 1.16 |
| 86 | 3 | 1–4 | 0.9647, 0.9633, 0.9636, 0.9636 | 0.9636 | 3.13 | −0.10 | 1.16 |
| 94 | 3 | 1–4 | 0.9677, 0.9667, 0.9666, 0.9666 | 0.9666 | 3.14 | −0.11 | 1.14 |
| 106 | 1 | 1–4 | 0.9714, 0.9732, 0.9735, 0.9735 | 0.9735 | 2.81 | +0.22 | 1.12 |
| 118 | 3 | 1–4 | 0.9744, 0.9721, 0.9722, 0.9722 | 0.9722 | 3.29 | −0.27 | 1.11 |
| 122 | 1 | 1–4 | 0.9752, 0.9772, 0.9774, 0.9774 | 0.9774 | 2.75 | +0.28 | 1.11 |
| 134 | 3 | 1–4 | 0.9774, 0.9780, 0.9782, 0.9782 | 0.9782 | 2.92 | +0.10 | 1.10 |
| 142 | 3 | 1–4 | 0.9787, 0.9775, 0.9775, 0.9775 | 0.9775 | 3.19 | −0.17 | 1.09 |
| 146 | 1 | 1–4 | 0.9793, 0.9800, 0.9800, 0.9800 | 0.9800 | 2.92 | +0.10 | 1.09 |
| 158 | 3 | 1–4 | 0.9809, 0.9802, 0.9802, 0.9802 | 0.9802 | 3.13 | −0.11 | 1.08 |
| 166 | 3 | 1–4 | 0.9818, 0.9808, 0.9807, 0.9807 | 0.9807 | 3.20 | −0.19 | 1.08 |
| 178 | 1 | 1–4 | 0.9831, 0.9844, 0.9844, 0.9844 | 0.9844 | 2.77 | +0.25 | 1.07 |
| 194 | 1 | 1–4 | 0.9845, 0.9847, 0.9847, 0.9847 | 0.9847 | 2.97 | +0.04 | 1.06 |

(b = 134 to 194: `tlbig`, run3 on eventeo; the bases 202 to 298 at depth 4 and 398 to 1006 at depth 3 are in run3,
see State.) Observation [C]: in this table ε_b > 0 at every q ≡ 1 (mod 4), and ε_b < 0 at every q ≡ 3 (mod 4) from
b = 86 on except b = 134 (b = 14, 38, 62, 134 positive); the sign of the O(1/b) correction seems to follow (−1/q).
Max of b·|T_k/M_k − (b − 4)/(b − 1)| over the counted depths: ≤ 0.25 for every 134 ≤ b ≤ 194 (`cmax.py`).

**The full trees, every depth** (T/M; unit U_k/(M_k/2); even E_k/(M_k/2)):

| b | k = 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 22 T/M | 0.8326 | 0.8267 | 0.8237 | 0.8243 | 0.8248 | 0.8249 | 0.8251 | 0.8254 | 0.8257 | 0.8256 | | |
| 22 unit | 0.8602 | 0.8662 | 0.8668 | 0.8656 | 0.8649 | 0.8650 | 0.8650 | 0.8650 | 0.8652 | 0.8646 | | |
| 22 even | 0.8050 | 0.7873 | 0.7807 | 0.7830 | 0.7847 | 0.7848 | 0.7852 | 0.7858 | 0.7862 | 0.7866 | | |
| 26 T/M | 0.8987 | 0.9014 | 0.9009 | 0.9002 | 0.9005 | 0.9004 | 0.9004 | 0.9005 | 0.9005 | 0.9004 | 0.9005 | 0.9008 |
| 26 unit | 0.9232 | 0.9180 | 0.9180 | 0.9179 | 0.9181 | 0.9181 | 0.9181 | 0.9180 | 0.9180 | 0.9180 | 0.9180 | 0.9181 |
| 26 even | 0.8742 | 0.8847 | 0.8838 | 0.8825 | 0.8830 | 0.8827 | 0.8828 | 0.8829 | 0.8829 | 0.8828 | 0.8830 | 0.8835 |

At b = 26 the per-residue ratios N_k(r₀)/(M_k/b) are also constant in k from k = 2 on (range 0.783–1.178, the
same residues at the extremes at every depth; `agg26.py`): the deviation of each branch is fixed in its first two
digits and then carried along unchanged.

At b = 14 the ratio moves within 0.79–0.82 (k ≥ 2) and at b = 10 within 0.61–0.83: the small bases are noisy (a
level has a few hundred nodes); from b = 22 on the flatness is to 3 or 4 decimals.

### 1.3 The per-level decomposition [C]

By §3.1, T_{j+1} = m_j T_j + Par_j + Off_j exactly. `ana.py` prints act/model = T_{j+1}-part/(m_j·count),
"parity" = Par_j/(m_j·count) and "offset" = Off_j/(m_j·count), separately for unit and even nodes of depth j.

| b | j | unit: act/model, parity, offset | even: act/model, parity, offset |
|---|---|---|---|
| 22 | 1 | 1.0035, +0.0111, −0.0076 | 0.9392, −0.0398, −0.0211 |
| 22 | 2 | 1.0070, +0.0107, −0.0037 | 0.9780, −0.0076, −0.0144 |
| 22 | 3 | 1.0007, +0.0001, +0.0006 | 0.9916, −0.0053, −0.0031 |
| 22 | 5 | 0.9992, +0.00004, −0.0008 | 1.0021, +0.0006, +0.0015 |
| 22 | 7 | 1.00003, −0.0001, +0.0001 | 1.0006, −0.00005, +0.0007 |
| 26 | 1 | 1.0491, +0.0227, +0.0264 | 0.9934, −0.0119, +0.0053 |
| 26 | 2 | 0.9944, +0.0026, −0.0082 | 1.0120, +0.0125, −0.0005 |
| 26 | 3 | 1.0000, −0.0001, +0.0001 | 0.9990, −0.0024, +0.0013 |
| 26 | 4 | 0.9999, −0.0002, +0.0001 | 0.9985, −0.0007, −0.0008 |
| 26 | 6 | 1.00005, +0.0000, +0.00005 | 0.9996, −0.0002, −0.0002 |
| 46 | 1 | 1.0003, +0.0022, −0.0019 | 0.9957, −0.0077, +0.0033 |
| 46 | 2 | 1.0009, +0.0008, +0.0001 | 1.0010, +0.0017, −0.0007 |
| 46 | 3 | 0.9999, −0.0002, +0.00005 | 1.0006, +0.0001, +0.0005 |
| 46 | 5 | 1.00000, −0.0000, +0.0000 | 1.00001, −0.00002, +0.00003 |

Reading [C/J]: both the parity term and the offset term are of order 1/b at the first two levels and fall by one to
two orders of magnitude per level after that; from j = 3 on the per-level quotient T_{j+1}/T_j is the model's to
10⁻³ (b = 22) and 10⁻⁴ (b = 26, 46). This is the mechanism of the flat ratio: c_b is decided at j ≤ 2.

### 1.4 The condition (PE) at n = 1, 2 [C]

`W3/tl2q/tlpe.c` computes, for every node v of depth j ≤ K − 2, the lifted continuation probabilities of §3.3 for
n = 1 and n = 2 (exact counts of digit pairs, summed in long double: a computed indicator, not a certificate) and
their unlifted averages; η_{j,n} = Σ_v(lifted)/Σ_v(unlifted) − 1, and ρ_{j,n} = T_{j+n}/(b^n·Σ_v lifted) − 1 is the
remaining ("q-adic") part of the n-level quotient. The unlifted average equals (b − 2j)_(2n)/b^(2n) per node and
η_{j,1}·m_j·T_j = Par_j (§3.4), which the outputs reproduce (checks of the program against `tl`). Runs on ivory
(b = 14 K = 7, 22 K = 7, 26 K = 7, 34 K = 6; 1 to 13 s each, full wrapper); `anape.py`. Unit and even nodes together:

| b | j | η_{j,1} | η_{j,2} | ρ_{j,1} | ρ_{j,2} |
|---|---|---|---|---|---|
| 22 | 1 | −0.0143 | −0.0123 | −0.0145 | −0.0235 |
| 22 | 2 | +0.0018 | −0.0005 | −0.0089 | −0.0102 |
| 22 | 3 | −0.0025 | −0.0028 | −0.0012 | −0.0002 |
| 22 | 4 | −0.0004 | −0.0004 | +0.0011 | +0.0017 |
| 22 | 5 | +0.0003 | +0.0003 | +0.0003 | +0.0004 |
| 26 | 1 | +0.0054 | +0.0079 | +0.0157 | +0.0162 |
| 26 | 2 | +0.0074 | +0.0072 | −0.0044 | −0.0047 |
| 26 | 3 | −0.0012 | −0.0014 | +0.0007 | +0.0001 |
| 26 | 4 | −0.0004 | −0.0003 | −0.0003 | −0.0001 |
| 26 | 5 | +0.0002 | +0.0002 | +0.0002 | +0.00005 |
| 34 | 1 | +0.0114 | +0.0113 | +0.0054 | +0.0029 |
| 34 | 2 | +0.0004 | +0.0003 | −0.0029 | −0.0021 |
| 34 | 3 | +0.00006 | +0.0001 | +0.0007 | +0.0005 |
| 34 | 4 | +0.0001 | +0.0001 | −0.0003 | −0.0003 |

Separately, unit and even nodes carry larger and opposite η (b = 26, j = 2: unit +0.0026, even +0.0125; b = 14,
j = 5: unit −0.013, even +0.014): the cancellation between the two kinds is part of the picture. Reading [C/J]:
η_{j,2} ≈ η_{j,1} at every j (the second level of a block adds almost no 2-adic bias), and both fall from about
1/b at j = 1, 2 to 10⁻⁴ at j = 4, 5. At b = 14 (K = 7) the values are 10⁻²-sized at every j (a few hundred nodes per
level).

## 2. The statement

**Conjecture TL2Q [C in the ranges of §1.2, J beyond].** There is an absolute C such that for every prime q ≥ 5 and
every 1 ≤ k ≤ q,

  |T_k(2q)/M_k(2q) − (b − 4)/(b − 1)| ≤ C/b   (b = 2q),

in particular T_k(2q) = M_k(2q)·(1 + O(1/b)) uniformly in 1 ≤ k ≤ q: form (a), with the error of the prime case
(S3's prime-power error b^(−1/2) is attained only for even exponents, `Z3/REFEREE-P2.md` §6). Observed (`W3/tl2q/cmax.py`, maximum over every
depth counted): C = 0.56 suffices for 26 ≤ b ≤ 194 (0.25 for 134 ≤ b ≤ 194), C = 0.74 from b = 14 on (b = 10 needs 1.67, at k = 3); the depths
are every k ≤ q at b ≤ 26, k ≤ 7, 6, 5, 5 at b = 38, 46, 62, 74 and k ≤ 4 at the other bases (up to b = 194).

What the data exclude [C/J]: a limit function c(k/b) ≠ 1 (form (b)) — at b = 22 and 26 the ratio is constant over
the whole range 0 < k/b ≤ 1/2 to three decimals, and c_b → 1 like 1 − 3/b; a drift with k — none beyond 10⁻³ at
b = 22, 26 over every depth. The constant 3 in 1 − 3/b is the first digit: r² ≡ r³ (mod 2q) has 4 solutions
(r ≡ 0, 1 mod q), against 1 expected [P: r²(r − 1) is always even, and ≡ 0 mod q iff r ≡ 0, 1].

**Range.** For existence the relevant depths are k ≤ L ≈ b/5; the statement is made for the whole range k ≤ q, and
the reduction of §3.3 covers the whole range as well (it uses p_d ≥ e^(−2d), valid for 2d ≤ b, as in our referee's
extension of S3). What is proved is listed in §3; the conjecture itself is not.

**How far the record's upper bound is** [P for the formula, C for the numbers]: the product bound (TB.11 and the
middle theorem) T_k ≤ T_1·P_k = (b − 4)∏_{1≤i<k}(b − 2i) exceeds M_k by the factor
((b − 4)/(b − 1))·∏_{1≤i<k} b/(b − 2i − 1) = exp((b/2)·[(1 − x)ln(1 − x) + x] + O(log b)), x = 2k/b; at k = b/5
that is e^(0.0468b + O(log b)) (the record's e^(−0.0467b)), at k = b/2 it is e^(b/2 + O(log b)); at b = 26,
k = 13: 2.66·10⁵ (table above).

## 3. Proofs, and the step that fails

Notation as in `W3/P1T-MIDDLE.md` §1 and `W3/P1T-SMALL-PRIMES.md` §1: b = 2q, q ≥ 5 prime; a node v of depth j
is a residue mod b^j (representative R ∈ [0, b^j)), letters U(v) (2j distinct), r₀ = R mod b, unit (r₀ odd) or even;
c, c′ = digit j of R², R³; Π₂ = c mod 2, Π₃ = c′ mod 2; state (f₀, f₁) = numbers of free even, odd residues,
f₀ + f₁ = b − 2j; children t ∈ ℤ/b with d₂(t) = c + 2r₀t, d₃(t) = c′ + 3r₀²t (mod b) (valid for j ≥ 1). N_j = set
of nodes of depth j, T_j = |N_j|; m_j := M_{j+1}/M_j = (b − 2j)(b − 2j − 1)/b.

### 3.1 The one-step identity [P]

Define for a node v of depth j ≥ 1
  A(v) := f_{Π₂}·(b − 2j − 1)/q (v unit),  A(v) := 2·f_{Π₂}·(f_{Π₃} − [Π₂ = Π₃])/q (v even).

**Proposition A [P].** (i) Unit v: A(v) is the average, over c″ ∈ ℤ/b uniform, of the number of t ∈ ℤ/b with
d₂(t) ∉ U, d₃″(t) := c″ + 3r₀²t ∉ U and d₂(t) ≠ d₃″(t) (the child count of v with its cube offset c′ replaced by
c″). (ii) Even v: the same, with c″ uniform on E_{Π₃}. (iii) For every state (f₀, f₁) with f₀ + f₁ = b − 2j:
½Σ_{π} f_π(b − 2j − 1)/q = m_j and ¼Σ_{π₂, π₃} 2f_{π₂}(f_{π₃} − [π₂ = π₃])/q = m_j.

*Proof.* (i) d₂(t) = c + 2(r₀t mod q) as residues mod 2q, and r₀ is invertible mod q, while t ↦ t mod q is
two-to-one on ℤ/b: d₂ takes every value of E_{Π₂} = c + 2ℤ/b exactly twice. So #{t : d₂(t) ∉ U} = 2f_{Π₂}. For
fixed t and c″ uniform on ℤ/b, d₃″(t) is uniform on ℤ/b; given d₂(t) ∉ U, the probability that d₃″(t) avoids the
2j + 1 values U ∪ {d₂(t)} is (b − 2j − 1)/b. Summing: 2f_{Π₂}(b − 2j − 1)/b = A(v). (ii) r₀ = 2σ, d₂(t) =
c + 4σt; 4σ is invertible mod q, so again every value of E_{Π₂} is taken exactly twice. d₃″(t) = c″ + 12σ²t lies in
E_{Π₃} (12σ²t is even) and is uniform on E_{Π₃} when c″ is; given d₂(t) ∉ U, it avoids U ∪ {d₂(t)} with
probability (f_{Π₃} − [Π₂ = Π₃])/q. Summing: 2f_{Π₂}(f_{Π₃} − [Π₂ = Π₃])/q. (iii) ½(f₀ + f₁)(b − 2j − 1)/q =
(b − 2j)(b − 2j − 1)/b; and Σ_{π₂,π₃} f_{π₂}(f_{π₃} − [π₂ = π₃]) = (f₀ + f₁)² − (f₀ + f₁), so the second average
is (b − 2j)(b − 2j − 1)/(2q) = m_j. ∎

**Corollary A [P].** With Par_j := Σ_{v∈N_j}(A(v) − m_j) and Off_j := Σ_{v∈N_j}(ch(v) − A(v)):
T_{j+1} = m_j·T_j + Par_j + Off_j, and

  T_k/M_k = ((b − 4)/(b − 1))·∏_{j=1}^{k−1}(1 + ε_j),  ε_j := (Par_j + Off_j)/(m_j·T_j).

(T_1 = b − 4: r² ≡ r³ mod 2q iff r ≡ 0 or 1 mod q, four residues; M_1 = b − 1.) So the tail law in form (a) is the
statement Σ_j ε_j = O(1/b) (with |ε_j| small); in the data ε_1, ε_2 = O(1/b) and Σ_{j≥3}|ε_j| ≪ 1/b (§1.3). Par_j
vanishes when the next parities are uncorrelated with the state, Off_j when the offsets are uncorrelated with the
letters; Proposition A (iii) says the model is exactly what independent, uniform parities and offsets give.

### 3.2 Where S3 uses that b is a prime power, and why it fails at b = 2q [P]

S3 (A = ∅; d > T, m = ⌊d/6⌋, r = d − m, B = b^m, P = b^r, k = ⌈m/2⌉, root n = x + Pz, a = x mod B,
C(x) = (⌊x²/P⌋, ⌊x³/P⌋) mod B) writes the digits r..d − 1 of n², n³ as W_x(z) = C(x) + (2a, 3a²)z mod B (step 1),
uses the random-sign identity q_d = 4^d·E_σ E_n[S⁺_σ(x)·φ_σ(W_x(z))] (step 7), splits φ_σ = F + Π_kφ_σ with
Π_k = conditional expectation given W mod b^k, evaluates the Π_k part exactly as q_{r+k}·p_d/p_{r+k}, and bounds
the F part by Cauchy–Schwarz and Parseval:

  E_x|E_z F(W_x(z))|² ≲ TV + Σ_ξ |F̂(ξ)|²·Pr_a[ξ·(2a, 3a²) ≡ 0 mod 1],

then uses (step 6, "the only use of the prime-power hypothesis", `Z3/REFEREE-P2.md` §2.1 item 6): every ξ in the
support of F̂ has a denominator Q not dividing b^k, hence Q > b^k, hence survival fraction ≤ √(12/Q) < √12·b^(−k/2).

**Lemma F [P].** Let b = 2q and k ≥ 1, m > k. The frequency ξ₀ = (0, 1/2^(k+1)) ∈ ((1/B)ℤ/ℤ)² has denominator
2^(k+1), which does not divide b^k, so ξ₀ is outside the range of Π_k; and Pr_a[ξ₀·(2a, 3a²) ≡ 0 mod 1] =
Pr_a[2^(k+1) | 3a²] = 2^(−⌈(k+1)/2⌉) for a uniform mod B. Every frequency with denominator a power of 2 larger than
2^k is outside the range of Π_k, and for each of them the survival fraction is at least 2^(−m) (a ≡ 0 mod 2^m
survives), not ≤ b^(−k/2).

*Proof.* 2^(k+1) ∤ (2q)^k. 3 is odd, so 2^(k+1) | 3a² iff v₂(a) ≥ ⌈(k+1)/2⌉, a fraction 2^(−⌈(k+1)/2⌉) of ℤ/B
(2^m | B). Every frequency (u, v)/B with 2-power denominator Q ≤ 2^m survives for a ≡ 0 mod Q. ∎

So the inequality of step 6 is false at b = 2q, and the step bound that S3's chain gives is at best
4^d·(TV + 2^(−⌈(k+1)/2⌉)·Σ_{ξ: 2-power denominator}|F̂(ξ)|² + …)^(1/2); with k ≈ d/12 the factor in front of the
2-adic mass is 4^d·2^(−d/48) ≥ 1, so the bound is o(p_d) (p_d ≥ e^(−2d)) only if that mass is below about
16^(−d)e^(−4d) — that is, unless F̂ essentially vanishes on those frequencies. It does not vanish in general [J, with §1.3–1.4 as evidence]:
F = φ − Π_kφ contains the dependence of the continuation probability on the parities of the digits k, …, m − 1 of
W (which Π_k averages out), and that dependence is the parity term of §3.1, non-zero at every level computed. The
failure is therefore one of substance, not of bookkeeping: the 2-adic part of the new digits is not averaged by z.

### 3.3 The repair, and the reduction to (PE)

Replace Π_k by Π* := the conditional expectation given W mod (2^m·q^k) (componentwise), i.e. given the low k new
digits AND the 2-adic residue of the whole new block. Define, for a node v of depth j and n ≥ 1,

- the lift class cl_n(v, s) := (⌊N²/b^j⌋ mod 2^n, ⌊N³/b^j⌋ mod 2^n), N = R + b^j s; it depends on s mod 2^n only
  (⌊N²/b^j⌋ = ⌊R²/b^j⌋ + 2Rs + b^j s², and likewise for the cube);
- g_n(U; c₂, c₃) := q^(−2n)·#{(X, Y) ∈ [0, b^n)² : X ≡ c₂, Y ≡ c₃ (mod 2^n), the n base-b digits of X and the n of Y
  are 2n distinct values outside U} (there are q^n integers X in [0, b^n) in each class mod 2^n);
- Γ_{j,n} := T_j^(−1)·Σ_{v∈N_j} 2^(−n)·Σ_{s mod 2^n} g_n(U(v); cl_n(v, s)), and
  ḡ_{j,n} := 4^(−n)Σ_{c₂,c₃} g_n(U; c₂, c₃) = (b − 2j)_(2n)/b^(2n) (all pairs (X, Y), for every U of size 2j) = p_{j+n}/p_j.

**Theorem R [P, given S3 steps 1–5 and 7 [L: `Z3/REFEREE-P2.md` §2.1, checked there]].** Let b = 2q, q ≥ 5 prime,
A = ∅, d > T with S3's m, r, k, and j := r + k, n := m − k. Then

  |q_d − q_j·Γ_{j,n}| ≤ 4^d·(C·b^(−m/16 + o(m)) + 2·q^(−(k+1)/2))^(1/2),  q_i := T_i/b^i.

*Proof.* (1) Π* is the orthogonal projection of functions on (ℤ/B)² onto functions of W mod 2^m q^k; on the
Fourier side it keeps the frequencies (u, v)/B with q^(m−k) | u and q^(m−k) | v. So F* := φ_σ − Π*φ_σ has F̂*
supported on frequencies whose reduced denominator Q has v_q(Q) =: β ≥ k + 1; |F*| ≤ 1.
(2) *Survival* [P]. E_{z mod B} e(ξ·W_x(z)) = e(ξ·C(x))·1[ξ·(2a, 3a²) ∈ ℤ]. Write ξ = (u′, v′)/Q in lowest terms
(gcd(u′, v′, Q) = 1). Survival forces q^β | a(2u′ + 3v′a), with (u′, v′) ≢ (0, 0) mod q. Count of a mod q^β: if
q | v′ then q ∤ u′ and 2u′ + 3v′a is a unit (q ≥ 5), so only a ≡ 0: one solution. If q ∤ v′, put a* := −2u′(3v′)^(−1)
mod q^β; a solution with v_q(a) = e < β needs a ≡ a* mod q^(β−e). Solutions with e ≥ ⌈β/2⌉ number at most
q^(⌊β/2⌋); a solution with e < β/2 has β − e > e, so v_q(a*) = e, one value of e, and at most q^e ≤ q^(⌈β/2⌉−1)
solutions. Total ≤ 2q^(β/2): the surviving fraction is ≤ 2q^(−β/2) ≤ 2q^(−(k+1)/2), and a mod q^β is uniform when a is
uniform mod B.
(3) As in S3 (steps 2–6 with (2) in place of the prime-power count): |E_x S⁺(x) E_z F*(W_x(z))|² ≤ E_x|E_z F*|² ≤
TV + Σ_ξ|F̂*(ξ)|²·2q^(−(k+1)/2) ≤ C·b^(−m/16+o(m)) + 2q^(−(k+1)/2) [L for TV: S3 steps 2–5 use r ≥ 5m, B | P and
τ(P) = b^(o(m)); for P = (2q)^r, τ(P) = (r + 1)², nothing prime-power-specific]. Times 4^d from the sign identity.
(4) *The main term* [P]. For a fixed root N mod b^d, Π*φ_σ(W) = 1(the low k new pairs distinct and −)·Pr_{U′}(the 2(m − k)
upper new letters are distinct, −, and distinct from the low new ones), U′ = (U′₂, U′₃) uniform among the
pairs in [0, b^(m−k))² with the residues mod 2^(m−k) fixed by W mod 2^m q^k (given W mod b^k, the upper part
⌊W/b^k⌋ mod b^(m−k) has its residue mod 2^(m−k) fixed and its residue mod q^(m−k) free). Average over σ exactly as in
S3: the old letters +, the low new −, each further label has sign − with probability ½ independently, so for
the root N (written N here, n being the block length m − k) 4^d·E_σ[S⁺_σ·Π*φ_σ] = 1[N mod b^j ∈ N_j]·
g_n(U(N mod b^j); upper class of N). The upper class of N is (⌊N²/b^j⌋ mod 2^n, ⌊N³/b^j⌋ mod 2^n) = cl_n(v, s)
with v = N mod b^j, N = v + b^j s, s uniform mod b^n and hence mod 2^n. Averaging over N mod b^d gives b^(−j)·Σ_{v∈N_j} 2^(−n)Σ_s g_n(U(v); cl_n(v, s)) =
q_j·Γ_{j,n}. ∎

**Corollary R [P given L].** With 1 + η_{j,n} := Γ_{j,n}/ḡ_{j,n}: q_d/p_d = (q_j/p_j)·(1 + η_{j,n}) + E_d, where
|E_d| ≤ 4^d e^(2d)(C b^(−m/16+o(m)) + 2q^(−(k+1)/2))^(1/2) ≤ b^(−d/300) once ln b exceeds an absolute constant (the
arithmetic of `Z3/REFEREE-P2.md` §3; q^(−(k+1)/2) ≤ 2^(k/2)·b^(−(k+1)/2) changes only constants). Along S3's
recursion d → d′ = d − ⌊m/2⌋ (at most 13·ln(d/T) + 2 steps from d down to T ≥ 12):

  **T_d/M_d = (T_T/M_T)·∏_{steps}(1 + η_{j,n}) + O(b^(−T/300)),**

for every T ≤ d ≤ q (2d ≤ b is all S3's main-term step needs; p_d ≥ e^(−2d) there). Hence:
- (PE) ⇒ tail law: if |η_{j,n}| ≤ η for all pairs (j, n) the recursion meets, then T_d/M_d = (T_T/M_T)(1 + O(η log b))
  + O(b^(−T/300)) uniformly in T ≤ d ≤ q; with the fixed-depth estimate T_T/M_T = 1 + O_T(1/b) (not written here; S3
  step 9 is prime-power specific and must be redone for 2q: [J] the four-solution first digit gives the −3/b, the
  higher digits have slopes 2r₀, 3r₀² with fibres of size ≤ 2), form (a) of the conjecture follows for b ≥ b₀;
- tail law ⇒ (PE) along the recursion, up to the same errors: the two are equivalent at large b.

**The condition (PE), stated by itself.** For the pairs (j, n) = (d − m + ⌈m/2⌉, ⌊m/2⌋), m = ⌊d/6⌋, T < d ≤ q:

  (PE) Σ_{v∈N_j} 2^(−n)Σ_{s mod 2^n} [g_n(U(v); cl_n(v, s)) − ḡ_{j,n}] = η_{j,n}·T_j·ḡ_{j,n},  |η_{j,n}| = o(1/log b).

This is the exact missing inequality. It is not proved here.

### 3.4 What is known about (PE) [P, C]

*The line structure [P].* For a unit node (R odd) and j ≥ n: cl_n(v, s) = (Y₂ + 2Rs, Y₃ + 3R²s) mod 2^n with
(Y₂, Y₃) := (⌊R²/b^j⌋, ⌊R³/b^j⌋) mod 2^n (the terms with b^j vanish mod 2^n since 2^n | b^j). So the 2^n lifts of v
run over the affine line through (Y₂, Y₃) with direction (2R, 3R²), which has 2^n points (3R² is odd) among the
4^n classes. For an even node (R = 2σ) the direction (2R, 3R²) is ≡ (0, 0) mod 4: the lifts hit at most
max(1, 2^(n−2)) classes, at n ≤ 2 a single one (at n = 1: both next parities are fixed by v, P1T Lemma 3′). (PE) asks that the
average of g_n(U(v); ·) along these lines, over the nodes, be the average over all classes. Expanding g_n(U; ·) in
characters of (ℤ/2^n)², only the frequencies ζ on the dual line ζ·(2R, 3R²) ≡ 0 survive the average over s; for
n = 1 and unit v the only non-trivial one is ζ = (½, 0). At n = 1, for every node, the lifted average
2^(−1)Σ_s g_1(U(v); cl_1(v, s)) equals A(v)/b exactly (unit: ½Σ_{c₃} f_{Π₂}(f_{c₃} − [Π₂ = c₃])/q² =
f_{Π₂}(b − 2j − 1)/(2q²); even: one class, f_{Π₂}(f_{Π₃} − [Π₂ = Π₃])/q²), and ḡ_{j,1} = m_j/b, so

  **η_{j,1}·m_j·T_j = Par_j** [P],

with Par_j = ((b − 2j − 1)/(2q))·Σ_{v unit}(−1)^(Π₂(v))(f₀(v) − f₁(v)) + (2/q)·Σ_{v even}[f_{Π₂}(f_{Π₃} − [Π₂ = Π₃]) −
(b − 2j)(b − 2j − 1)/4] (since f_{Π₂} − (f₀ + f₁)/2 = (−1)^(Π₂)(f₀ − f₁)/2). (PE) at n = 1 is the statement that the
parity of the next square digit is uncorrelated with the imbalance f₀ − f₁ over the unit nodes, and the pair of next
parities with the state over the even nodes, up to o(1/log b) relatively (separately or with cancellation between
the two kinds: §1.4 shows both happen).

*The twin recursion [P].* Let P be a unit node of depth j ≥ 2, representative R, with parity π := Π₂(P) and
imbalance Δ_P := f₀ − f₁, and let c₁ be digit j + 1 of R², a := (c + 2c₁) mod 4, s := (c + c′) mod 2,
κ := (a + 2s) mod 4 (κ ≡ π mod 2), and χ(ℓ) := +1 if ℓ ≡ κ, −1 if ℓ ≡ κ + 2 (mod 4), for ℓ ∈ E_π taken in [0, b).
Every child has square letter ℓ ∈ E_π; call it an A-child if its cube letter has parity π, a B-child otherwise. Then
(i) an A-child has Δ = Δ_P − 2(−1)^π, a B-child Δ = Δ_P; (ii) (−1)^(Π₂(child)) = χ(ℓ) for an A-child and −χ(ℓ) for a
B-child; hence (iii)

  Σ_{children w of P} (−1)^(Π₂(w))·Δ(w) = Δ_P·(X_A − X_B) − 2(−1)^π·X_A,  X_A := Σ_{A-children} χ(ℓ), X_B := Σ_{B-children} χ(ℓ).

*Proof.* (i): an A-child adds two letters of parity π, a B-child one of each. (ii) (`W3/P1T-SMALL-PRIMES.md`
Lemma V (d), re-derived): the child t has digits j, j + 1 of its square equal to the two low base-b digits of
w := ⌊R²/b^j⌋ + 2Rt (the term t²b^(2j) is beyond digit j + 1 as j ≥ 2), so d₂(t) = w mod b and
Π₂(child) = ⌊(w mod 2b)/b⌋; modulo 4 (4 | 2b, b ≡ 2 mod 4, R odd) w ≡ c + 2c₁ + 2t and w mod 2b ≡ d₂(t) + 2Π₂(child),
so Π₂(child) = 0 iff d₂(t) ≡ a + 2t (mod 4). By Lemma V (a) the cube letter has parity π iff t ≡ s (mod 2), so for an
A-child 2t ≡ 2s and Π₂ = 0 iff ℓ ≡ κ; for a B-child 2t ≡ 2s + 2 and Π₂ = 0 iff ℓ ≡ κ + 2. (iii) Sum (i)·(ii). ∎
[C] Identity (iii) checked node by node (`W3/tl2q/twin_check.py`, plain Python, independent of the C programs): every
unit node of depth 2–4 at b = 14 (1,621 nodes), of depth 2–3 at b = 22 (2,341), b = 26 (4,574) and b = 34 (12,070): 0 violations.

Two consequences. (a) Over a complete twin pair (both children with letter ℓ, Lemma V (b)) the Δ_P-terms cancel:
the pair contributes −2(−1)^π·χ(ℓ). The parent's imbalance reaches the next level's parity correlation only through
lone twins. (b) Averaged over the cube offset c′ of P within its parity class (so that s and κ stay fixed; d₃ of an A-digit is
then uniform on E_π, of a B-digit uniform on E_π′), X_A and X_B become (g − h)(f_π − 1)/q and
(g − h)f_{π′}/q, where g − h := Σ_{ℓ ∈ E_π free} χ(ℓ) is the imbalance of the free letters of parity π between the
two classes mod 4 relative to κ. So the n = 1 correlation at depth j + 1 is driven by the correlation of the bit κ
(which involves c₁, the parity of digit j + 1 of R²: a 2-adic offset of P one level further out) with
(g − h)·(polynomial in Δ_P, f_π): an n = 2 statement at depth j. Iterated, (PE) at (j, n) reduces to (PE)-type
correlations at (j − 1, n + 1), …, down to the root, with test functions that see the free letters modulo 4, 8, …
(a hierarchy that ends at 2^t > b). I have not closed this recursion: each step also carries an offset term (the
lone twins depend on the arrangement of U relative to the affine map d₃ ∘ d₂^(−1)), the same kind of correlation as
Off_j, and I have no contraction estimate for the hierarchy. This route stops at that contraction.

*Data [C].* §1.3 (n = 1, both kinds of node) and §1.4 (n = 2): |η_{j,n}| is about 1/b at j = 1, 2 and 10⁻³–10⁻⁴ from
j = 3 on at b ≥ 22. Nothing in the data contradicts (PE); the data cannot test the long blocks n ≈ d/12 directly
(they need b far beyond 100), except through the flatness of T_k/M_k itself, which by Corollary R is (PE) plus S3's
error terms.

### 3.5 Why S3's z-average does not give (PE) [P for the line, J for the conclusion]

One might try to prove (PE) by S3's own device: write v = x + P′z with a free top block z of m′ digits, so that
(Y₂, Y₃)(v) is a function of W′ = C′(x) + (2a, 3a²)z mod B′2^n (B′ = b^(m′), P′ ≥ B′2^n). But the 2-adic part of
W′ is again confined to a line: for odd a, z ↦ (2az, 3a²z) mod 2^(m′+n) has image of size 2^(m′+n) among 4^(m′+n)
classes (3a² is odd), and the frequencies of 2-power denominator that survive the z-average (z < B′, complete up to
an error 2^(m′+n)/B′) are those on its dual line — the same structure one scale down.
So the 2-adic class at depth j is determined by the 2-adic class at depth j − m′ (on a longer block, m′ + n) together
with the block digits (through the integer value of the block mod 2^(m′+n), i.e. through the q-adic part via the
Chinese remainder theorem). An argument for (PE) must therefore be a statement about a Markov-type process on
2-adic classes driven by q-adic digits that S3 does equidistribute; the first inequality it needs is a contraction
of the non-uniform part of the class law in one step of that process. I have not formulated that contraction in a
form I could prove; this route stops there.

### 3.6 Lower bounds: what exists

None of the statements above gives a lower bound for T_k(2q) at any growing depth without (PE). The trivial ones:
T_1 = b − 4, and Bonferroni (T_k ≥ b^k(1 − Σ_pairs Pr[collision])) gives T_k ≥ M_k(1 − O(k²/b)) only for k = O(√b), and
then only after a pair-collision count (O(1/b) per pair with explicit constant) that is not written here [J].

## 4. What it would give

With the tail law at b = 2q (form (a), every k ≤ q, b ≥ b₀) in hand, the existence argument of the outside paper
for b = 2q would still need, in the order of `Z3/READING-PAPER.md` §2 and `Z12/CONSEQUENCES.md` N3:

1. **Joint transfer with prescribed exclusions, both ends** (paper §4): the low-end part of it is the tail law with a
   forbidden list A, which Theorem R covers verbatim (A enters only through p_d) once (PE) is stated with A;
   its centered grid estimate (4) uses "gcd(3v₀, q₀) | 2u₀, then ≤ 12/q₀" for prime-power denominators —
   **prime-power hypothesis**, and at b = 2q it fails for the same reason as S3 step 6 (2-power denominators).
2. **Pseudo-randomness of the unused alphabet** (paper §5): rationals with denominators coprime to b; no
   prime-power use named by our reading [L].
3. **Central square and cube windows next to the middle** (paper §§6–7): §7 §5's vertical-mode lattice count —
   "at least one of A, L is a unit mod p if d > 1" — **prime-power hypothesis**; at b = 2q the units mod b are
   those prime to 2q, and the count must be redone with both primes.
4. **Exterior count** (§8), Gowers norms through carries (§9: §9.1's "low hits" count roots of y² ≡ 1 mod 2^h and
   y³ ≡ 1 mod 3^h — written for one prime; for 2q both primes enter), dense and sparse middle estimates
   (§§10–17: the p-specific steps §12 §3 and §15 §2 are valuations at one prime).
5. The leading inventories (§2) hold in every base and need nothing.

So of the steps after the tail law, §4's centered grid estimate and §7's vertical-mode count use the prime-power
hypothesis directly, and §§9, 12, 15 use valuations at a single prime; for each the 2-adic part of b = 2q is the
part to redo, and by Lemma F the 2-adic frequencies do not cancel by themselves. [J: the same projection trick as
Π* is the first thing to try at each; each then needs its own (PE)-type statement.]

## 5. Programs, runs, hygiene

| file | what | where run |
|---|---|---|
| `W3/tl2q/tl.c` | exact tree, unit/even counts, Par/Off sums (§1.2, §1.3) | eventeo, `~/research/w3-tl2q/`: run1 (b = 10 K 5, 14 K 7, 22 K 8, 26 K 7; started 06:33:43 UTC, ended within a minute), run2 (46 K 6, 38 K 7, 62 K 5, 74 K 5; started 06:34:54 UTC, stopped by me at 06:49:03 UTC), run3 (34 K 8, 58 K 6; see State) |
| `W3/tl2q/tlbig.c` | T_k to depth 3–4 for b up to 1006 (letters as a list) | checked on ivory against the record (b = 26 K 4, 94 K 3: equal); eventeo run3 |
| `W3/tl2q/tlpe.c` | (PE) at n = 1, 2 (§1.4) | ivory: b = 10 K 5, 14 K 7, 22 K 7 (2 s), 26 K 7 (13 s), 34 K 6 (11 s) |
| `W3/tl2q/twin_check.py` | identity (iii) of §3.4 node by node | ivory, seconds |
| `agg26.py`, `tab.py`, `ana.py`, `anape.py`, `summ.py`, `cmax.py` | analysis | ivory, seconds |

All ivory runs under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`, one at a time, load read before
(0.15–2.37); the two small compiles with `TMPDIR` inside `W3/tl2q/` (folder removed after). eventeo: `uptime` read
in a call of its own before each start (3.25, 3.22, 4.05; below 5); one process of mine at a time (sequential
scripts); hold file `~/research/keep-up.w3-tl2q` created before the first run. Outputs copied to `W3/tl2q/`.

**Slips against the rules.** (i) At 06:49:03 UTC the ssh call that stopped run2 contained a `sleep 1` before its
`ps` check (a foreground sleep inside ssh). (ii) Two ivory runs (tlpe at b = 26 and 34) took 11–13 s, more than "a
few seconds" (under the 300 s timeout, load 1.08 and 1.20 before). (iii) About 06:51 UTC the check `twin_check.py 34 3`
(a few seconds) ran on ivory with `nice -n 19` and `timeout` but without `ionice` and `ulimit`, and without reading the
load in the call before.
