# TL2Q: the tail law at b = 2q (q an odd prime)

*One prover of this program, working alone. Started 2026-12-24 06:27 UTC (`date -u`). Working files `W3/tl2q/`.
Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] a lead from elsewhere not re-proved
here (source named). Section 3 of the outside paper on conjecture 3 is cited as "S3", in the step numbering of our
referee's report `Z3/REFEREE-P2.md` §2.1 (steps 1–9).*

## State and next step

[Director's note, 2026-12-24 09:55 UTC: the label [L] in this report stands for the outside paper's
total-variation estimate, which that paper proves only in its prime-power section. It is now proved here for every
base b ≥ 3: Proposition TV, `W3/TL-2Q-PE-REFEREE.md` §3 (the referee's), read a second time line by line by an
independent reader, `W3/TL-2Q-TV-READER.md` ("proved as stated", no repair). So the statements labelled
"[P given L]" below (Theorem R, Corollary R and the chain) hold without [L], with Proposition TV's constant 16 in
place of the paper's: Corollary R for ln b ≥ 10,106 at d ≥ 12 and for ln b ≥ 2,586 at d ≥ 42 (the reader's §4,
`W3/tl2q-tv-reader/corR_thresholds.txt`). The labels in the text are left as the author wrote them.]

(Rewritten at 07:57 UTC 2026-12-24, `date -u`.) **Complete; nothing of mine runs anywhere.** run3 ended (marker `run3.done`); its
outputs and `run3.log` are in `W3/tl2q/`; the hold file `~/research/keep-up.w3-tl2q` was removed at 07:54:55 UTC
(`date -u` in that call; the other hold files were left).

**Repairs of the referee's defects (`W3/TL-2Q-REFEREE.md` §9), made at 07:57 UTC 2026-12-24, for quick confirmation:**
- D1: §3.3 Corollary R, "*Telescoping*": full telescoped formula with the partial products; hypothesis (H) (bounded
  partial products) stated where the error term is used.
- D2: §0 bullet 6 and §3.3 Corollary R, "*What is proved about the chain*": "equivalent" removed; chain
  tail law (a) ⇒ η = O(1/b + b^(−T/300)) ⇒ (PE) ⇒ weak tail law, with the unproved arrows listed.
- D3: §3.2 paragraph after Lemma F rewritten ("What follows from Lemma F"): [P] for the chain arithmetic, [J] for the
  size of the 2-adic mass, the data clause dropped, S3's conclusion stated as not contradicted; §0 bullet 5 likewise.
- D4: §3.6 now Lemma Z (the referee's), checked line by line here and numerically [C]; §0 bullet 4; Corollary R's
  third arrow uses it for the fixed depth.
- D5: §3.3 "*The chains*": step count N ≤ 24·ln d + 13, proved; the false "13·ln(d/T) + 2" withdrawn.
- D6: §1.2 observation: "from b = 26 on (b = 10 the exception)".
- D7: §1.4 b = 22, j = 3: −0.0024; §1.2 full-tree table b = 26 unit k = 6: 0.9180.
- D8: Lemma F last clause replaced by the proved comparison (ξ₀ beats √12·b^(−k/2) for k ≥ 2 at b ≥ 14, k ≥ 3 at b = 10).
- D9: §3.4 consequence (b): the hierarchy reduction marked [J, heuristic].
- D10: §2: "attained for even exponents" (the "only" removed).
- D11: §3.3 Corollary R: 2·2^((k+1)/2)·b^(−(k+1)/2); thresholds ≈ 3·10³ (d ≥ 42) and ≈ 10⁴ (d near 17) in ln b.
- D12: §3.3 (PE) list: the landing pairs (T, d − T) added; "*The chains*" defines them.
- Unnumbered: Proposition A proof now states r₀ ≢ 0, 1 (mod q) at every node. Also: §2 conjecture labelled [J]
  ("observed constants [C]"), "exclude" → "do not support"; Theorem R's label names the [L] (TV estimate) only; §0 no
  longer calls b = 10, 14 flat.
- Data: §1.2 now holds b = 34 to depth 8, 58 to depth 6, 202–298 to depth 4 and 398–1006 to depth 3; §0 and §2 ranges
  corrected accordingly.

## 0. Results in short

- **The data [C]** (§1). At every b = 2q counted from b = 22 on (full depth at b = 22, 26; depth 8, 7, 6, 6 at
  b = 34, 38, 46, 58; depth ≥ 4 at 29 bases up to 298; depth 3 at 10 bases from 398 to 1006) the ratio
  T_k(2q)/M_k(2q) is *flat in k* from depth 2–3 on, at a constant c_b = 1 − θ_b/b with 2.58 ≤ θ_b ≤ 3.84
  (2.58 ≤ θ_b ≤ 3.29 for 26 ≤ b ≤ 1006). The small bases b = 10, 14 are noisy (0.61–0.83, 0.77–0.82). At b = 26:
  T_13 = 146,416,039, M_13 = 162,541,964.05 (the director's 1.63·10⁸ is right), ratio 0.90079, and 0.9002–0.9014 at
  every depth 3 ≤ k ≤ 13. Almost all of the deviation is the first digit: T_1/M_1 = (b − 4)/(b − 1), and
  b·|T_k/M_k − (b − 4)/(b − 1)| ≤ 0.56 at every counted depth of every 26 ≤ b ≤ 1006 (≤ 0.28 for
  86 ≤ b ≤ 1006). Unit and even nodes are each about half the tree (E_k/U_k = 0.96 at b = 26, 0.996 at b = 46):
  the even nodes are not a lower-dimensional part.
- **The statement the data support** (§2, a conjecture [J], with observed constants [C]): form (a),
  T_k(2q) = M_k(2q)·(1 + O(1/b)) uniformly in 1 ≤ k ≤ q, more precisely T_k/M_k = (b − 4)/(b − 1) + O(1/b) with a
  small constant. The data do not support form (b) with c ≠ 1, nor a drift with k/b. The tail law at 2q is not
  proved here.
- **Proved [P]** (§3.1): an exact one-step identity T_{j+1} = m_j·T_j + Par_j + Off_j, m_j = M_{j+1}/M_j, where Par_j
  is the correlation of the next digit parities with the state (f₀, f₁) and Off_j the correlation of the offsets
  with the letters; for each node the parity-and-offset average of its number of children is exactly the model's.
  (§3.4) A twin recursion: the parent's imbalance f₀ − f₁ drops out of the next-level parity correlation over every
  complete twin pair.
- **Proved [P], the referee's Lemma Z** (§3.6, re-checked here): each pair of letters collides with probability
  < 6/b, hence 1 − 12k²/b ≤ T_k/M_k ≤ (1 − 2k²/b)^(−1) for 2k² < b. This is the weak tail law T_k/M_k = 1 + o(1) for
  k = o(√b) without any hypothesis, and the fixed-depth estimate Corollary R needs; it is not the tail law in the
  range k ≈ b/5 and says nothing about (PE).
- **Why S3 does not carry over (§3.2).** [P] (Lemma F): S3 step 6 needs every frequency outside the projection to
  have denominator > b^k; at b = 2q the frequency (0, 1/2^(k+1)) lies outside it and survives the z-average for a
  fraction 2^(−⌈(k+1)/2⌉) of the offsets a, so S3's chain of inequalities closes only if the 2-adic Fourier mass of
  the centered test is below about 16^(−d)e^(−4d). [J]: that mass is not that small, so S3's *proof* fails at 2q;
  S3's *conclusion* (a flat ratio) is not contradicted, and whether it holds is (PE).
- **The repair and the missing inequality** (§3.3). Theorem R [P, given S3 steps 2–5 (the total-variation estimate)
  as [L]]: with the projection onto W mod 2^m q^k the S3 step becomes |q_d − q_j·Γ_{j,n}| ≤ (error), where Γ_{j,n} is
  the average over depth-j nodes and their 2-adic lifts of a continuation probability. Corollary R [P given L] and
  the chain: **tail law in form (a) ⇒ η_{j,n} = O(1/b + b^(−T/300)) on every pair of the recursion ⇒ (PE) [η = o(1/log b)] ⇒ weak
  tail law T_d/M_d = 1 + o(1) for every T ≤ d ≤ q, b ≥ b₀**. The arrows (PE) ⇒ η = O(1/b) and weak tail law ⇒ (PE)
  are not proved, nor is (PE) ⇒ form (a) (that needs Σ_steps |η| = O(1/b) and T ≥ 300). **(PE) is not proved.** Its
  one-level case n = 1 is the vanishing of the correlation Σ_v (−1)^(Π₂(v))·(f₀(v) − f₁(v)) (unit) and its analogue
  for even nodes; in the data η_{j,1} and η_{j,2} are of order 10⁻³–10⁻⁴ from j = 3 on (§1.3, §1.4). [Director's note, 2026-12-24 08:01 UTC: the first arrow above was written with η = O(1/b); the referee's N1 (`W3/TL-2Q-REFEREE.md` §12) is repaired here by copying the form of §3.3.] §3.5 shows why
  S3's own z-averaging cannot prove (PE) [J]: the 2-adic frequencies on a "dual line" survive it, one scale down.
- **What it would give** (§4): with the tail law at 2q the next steps of N3 are the joint transfer (paper §4), the
  vertical-mode lattice count (paper §7 §5) and the exterior count (§8); the first two use the prime-power
  hypothesis.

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
| 34 | 1 | 1–8 | 0.9091, 0.9244, 0.9220, 0.9227 | 0.9226 (k = 5…8: 0.92260, 0.92259, 0.92261, 0.92261) | 2.63 | +0.51 | 8.57 |
| 38 | 3 | 1–7 | 0.9189, 0.9194, 0.9215, 0.9213 | 0.9213 (k = 5, 6, 7: 0.92130, 0.92128, 0.92126) | 2.99 | +0.10 | 3.95 |
| 46 | 3 | 1–6 | 0.9333, 0.9315, 0.9323, 0.9326 | 0.9326 (k = 5, 6: 0.93256, 0.93256) | 3.10 | −0.04 | 2.16 |
| 58 | 1 | 1–6 | 0.9474, 0.9521, 0.9525, 0.9528 | 0.9528 (k = 5, 6: 0.95275, 0.95276) | 2.74 | +0.33 | 1.82 |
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
| 202 | 1 | 1–4 | 0.9851, 0.9864, 0.9864, 0.9864 | 0.9864 | 2.75 | +0.27 | 1.06 |
| 206 | 3 | 1–4 | 0.9854, 0.9851, 0.9851, 0.9851 | 0.9851 | 3.07 | −0.06 | 1.06 |
| 214 | 3 | 1–4 | 0.9859, 0.9853, 0.9853, 0.9853 | 0.9853 | 3.16 | −0.14 | 1.06 |
| 218 | 1 | 1–4 | 0.9862, 0.9867, 0.9867, 0.9867 | 0.9867 | 2.91 | +0.11 | 1.06 |
| 226 | 1 | 1–4 | 0.9867, 0.9871, 0.9872, 0.9872 | 0.9872 | 2.90 | +0.11 | 1.06 |
| 254 | 3 | 1–4 | 0.9881, 0.9881, 0.9881, 0.9881 | 0.9881 | 3.03 | −0.02 | 1.05 |
| 262 | 3 | 1–4 | 0.9885, 0.9879, 0.9879, 0.9879 | 0.9879 | 3.17 | −0.16 | 1.05 |
| 274 | 1 | 1–4 | 0.9890, 0.9894, 0.9894, 0.9894 | 0.9894 | 2.91 | +0.11 | 1.05 |
| 278 | 3 | 1–4 | 0.9892, 0.9888, 0.9888, 0.9888 | 0.9888 | 3.12 | −0.11 | 1.04 |
| 298 | 1 | 1–4 | 0.9899, 0.9905, 0.9905, 0.9905 | 0.9905 | 2.83 | +0.18 | 1.04 |
| 398 | 3 | 1–3 | 0.9924, 0.9923, 0.9923 | 0.9923 | 3.06 | −0.05 | 1.01 |
| 422 | 3 | 1–3 | 0.9929, 0.9927, 0.9927 | 0.9927 | 3.07 | −0.06 | 1.01 |
| 502 | 3 | 1–3 | 0.9940, 0.9937, 0.9937 | 0.9937 | 3.15 | −0.15 | 1.01 |
| 514 | 1 | 1–3 | 0.9942, 0.9944, 0.9944 | 0.9944 | 2.88 | +0.12 | 1.01 |
| 614 | 3 | 1–3 | 0.9951, 0.9950, 0.9950 | 0.9950 | 3.05 | −0.04 | 1.01 |
| 622 | 3 | 1–3 | 0.9952, 0.9950, 0.9950 | 0.9950 | 3.12 | −0.11 | 1.01 |
| 802 | 1 | 1–3 | 0.9963, 0.9964, 0.9964 | 0.9964 | 2.91 | +0.10 | 1.01 |
| 818 | 1 | 1–3 | 0.9963, 0.9964, 0.9964 | 0.9964 | 2.93 | +0.08 | 1.01 |
| 998 | 3 | 1–3 | 0.9970, 0.9970, 0.9970 | 0.9970 | 3.02 | −0.02 | 1.01 |
| 1006 | 3 | 1–3 | 0.9970, 0.9969, 0.9969 | 0.9969 | 3.07 | −0.07 | 1.00 |

(b = 134 to 1006: `tlbig`, run3 on eventeo, depth 4 up to b = 298 and depth 3 from b = 398; the depth-3 rows show
k = 1, 2, 3 only. b = 34 K = 8 and 58 K = 6: `tl`, run3. The referee's recount gives T_5(34) = 9,662,240, equal to
`tl_34_8.txt` (4,934,184 unit + 4,728,056 even).) Observation [C]: ε_b > 0 at every q ≡ 1 (mod 4) from b = 26 on
(b = 10, q = 5, is the exception: −0.91), and ε_b < 0 at every q ≡ 3 (mod 4) from b = 86 on except b = 134
(b = 14, 38, 62, 134 positive); the sign of the O(1/b) correction seems to follow (−1/q) at large b. Max of
b·|T_k/M_k − (b − 4)/(b − 1)| over the counted depths (`cmax.py`): 0.56 for 26 ≤ b ≤ 1006 (at b = 26), ≤ 0.28 for
86 ≤ b ≤ 1006, ≤ 0.18 for 274 ≤ b ≤ 1006.

**The full trees, every depth** (T/M; unit U_k/(M_k/2); even E_k/(M_k/2)):

| b | k = 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 22 T/M | 0.8326 | 0.8267 | 0.8237 | 0.8243 | 0.8248 | 0.8249 | 0.8251 | 0.8254 | 0.8257 | 0.8256 | | |
| 22 unit | 0.8602 | 0.8662 | 0.8668 | 0.8656 | 0.8649 | 0.8650 | 0.8650 | 0.8650 | 0.8652 | 0.8646 | | |
| 22 even | 0.8050 | 0.7873 | 0.7807 | 0.7830 | 0.7847 | 0.7848 | 0.7852 | 0.7858 | 0.7862 | 0.7866 | | |
| 26 T/M | 0.8987 | 0.9014 | 0.9009 | 0.9002 | 0.9005 | 0.9004 | 0.9004 | 0.9005 | 0.9005 | 0.9004 | 0.9005 | 0.9008 |
| 26 unit | 0.9232 | 0.9180 | 0.9180 | 0.9179 | 0.9180 | 0.9181 | 0.9181 | 0.9180 | 0.9180 | 0.9180 | 0.9180 | 0.9181 |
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
| 22 | 3 | −0.0024 | −0.0028 | −0.0012 | −0.0002 |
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

**Conjecture TL2Q [J]** (a conjecture; the observed constants below are [C]). There is an absolute C such that for every prime q ≥ 5 and
every 1 ≤ k ≤ q,

  |T_k(2q)/M_k(2q) − (b − 4)/(b − 1)| ≤ C/b   (b = 2q),

in particular T_k(2q) = M_k(2q)·(1 + O(1/b)) uniformly in 1 ≤ k ≤ q: form (a), with the error of the prime case
(S3's prime-power error b^(−1/2) is attained for even exponents, `Z3/REFEREE-P2.md` §6). Observed (`W3/tl2q/cmax.py`, maximum over every
depth counted): C = 0.56 suffices for 26 ≤ b ≤ 1006 (0.28 for 86 ≤ b ≤ 1006, 0.18 for 274 ≤ b ≤ 1006), C = 0.74 from b = 14 on
(b = 10 needs 1.67, at k = 3); the depths are every k ≤ q at b ≤ 26, k ≤ 8, 7, 6, 6, 5, 5 at b = 34, 38, 46, 58, 62, 74,
k ≤ 4 at the other bases up to b = 298, and k ≤ 3 at the ten bases 398 ≤ b ≤ 1006.

What the data do not support [C/J] (data at b ≤ 1006 cannot exclude an asymptotic form): a limit function c(k/b) ≠ 1 (form (b)) — at b = 22 and 26 the ratio is constant over
the whole range 0 < k/b ≤ 1/2 to three decimals, and c_b → 1 like 1 − 3/b; a drift with k — none beyond 10⁻³ at
b = 22, 26 over every depth. The constant 3 in 1 − 3/b is the first digit: r² ≡ r³ (mod 2q) has 4 solutions
(r ≡ 0, 1 mod q), against 1 expected [P: r²(r − 1) is always even, and ≡ 0 mod q iff r ≡ 0, 1].

**Range.** For existence the relevant depths are k ≤ L ≈ b/5; the statement is made for the whole range k ≤ q, and
the reduction of §3.3 covers the whole range as well (it uses p_d ≥ e^(−2d), valid for 2d ≤ b, as in our referee's
extension of S3), but the reduction ends in (PE), which is not proved. Unconditionally, Lemma Z (§3.6) gives the weak tail
law for k = o(√b) only. What is proved is listed in §3; the conjecture itself is not.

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

*Proof.* At every node r₀ ≢ 0, 1 (mod q), since digit 0 already excludes r ≡ 0, 1 mod q (T_1 = b − 4); so r₀,
and for an even node σ = r₀/2, is invertible mod q. (i) d₂(t) = c + 2(r₀t mod q) as residues mod 2q, and r₀ is invertible mod q, while t ↦ t mod q is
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
survives). For ξ₀ the survival fraction exceeds S3's bound √12·b^(−k/2) for every k ≥ 2 when b ≥ 14, and for every
k ≥ 3 when b = 10.

*Proof.* 2^(k+1) ∤ (2q)^k. 3 is odd, so 2^(k+1) | 3a² iff v₂(a) ≥ ⌈(k+1)/2⌉, a fraction 2^(−⌈(k+1)/2⌉) of ℤ/B
(2^m | B). Every frequency (u, v)/B with 2-power denominator Q ≤ 2^m survives for a ≡ 0 mod Q. Last sentence:
2^(−⌈(k+1)/2⌉) ≥ 2^(−(k+2)/2), and 2^(−(k+2)/2) > √12·b^(−k/2) iff (b/2)^(k/2) > 2√12 = 6.93, which holds for k ≥ 2
when b ≥ 14 and for k ≥ 3 when b = 10. ∎ (S3's root count √(12/Q) itself still holds at ξ₀; what fails at 2q is the
implication Q ∤ b^k ⇒ Q > b^k, hence the bound √12·b^(−k/2).)

**What follows from Lemma F [P].** S3's chain bounds the F-term, σ by σ, by 4^d·(TV + Σ_ξ|F̂_σ(ξ)|²·(survival of ξ))^(1/2).
At b = 2q the frequencies of 2-power denominator 2^(k+1) contribute with survival ≥ 2^(−⌈(k+1)/2⌉); with k ≈ d/12 the
factor in front of their Fourier mass is at least 4^d·2^(−d/48)/2 ≥ 1, so the chain gives o(p_d) (p_d ≥ e^(−2d)) only
if that 2-adic Fourier mass of F_σ is below about 16^(−d)e^(−4d). **[J]** That mass is not that small (for a σ whose
negative set is unbalanced in parity, conditioning on parities moves the mean of φ_σ by a constant factor, while
mean(φ_σ)² is of order 16^(−m) ≫ 16^(−d)). So S3's *proof* fails at b = 2q. S3's *conclusion* (q_d/p_d ≈ q_j/p_j,
the flat ratio) is not contradicted by this, nor by the data: by Theorem R below the averaged F-term is exactly
q_j·ḡ·η_{j,n} up to the F*-term, and η is small in the data (§1.4). Whether the conclusion holds is (PE).

### 3.3 The repair, and the reduction to (PE)

Replace Π_k by Π* := the conditional expectation given W mod (2^m·q^k) (componentwise), i.e. given the low k new
digits AND the 2-adic residue of the whole new block. Define, for a node v of depth j and n ≥ 1,

- the lift class cl_n(v, s) := (⌊N²/b^j⌋ mod 2^n, ⌊N³/b^j⌋ mod 2^n), N = R + b^j s; it depends on s mod 2^n only
  (⌊N²/b^j⌋ = ⌊R²/b^j⌋ + 2Rs + b^j s², and likewise for the cube);
- g_n(U; c₂, c₃) := q^(−2n)·#{(X, Y) ∈ [0, b^n)² : X ≡ c₂, Y ≡ c₃ (mod 2^n), the n base-b digits of X and the n of Y
  are 2n distinct values outside U} (there are q^n integers X in [0, b^n) in each class mod 2^n);
- Γ_{j,n} := T_j^(−1)·Σ_{v∈N_j} 2^(−n)·Σ_{s mod 2^n} g_n(U(v); cl_n(v, s)), and
  ḡ_{j,n} := 4^(−n)Σ_{c₂,c₃} g_n(U; c₂, c₃) = (b − 2j)_(2n)/b^(2n) (all pairs (X, Y), for every U of size 2j) = p_{j+n}/p_j.

**Theorem R [P, given the total-variation estimate of S3 steps 2–5, which is [L]: `Z3/REFEREE-P2.md` §2.1, refereed
there for prime powers; none of those steps uses that b is a prime power, `W3/TL-2Q-REFEREE.md` §3 (c)].** Let b = 2q, q ≥ 5 prime,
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
|E_d| ≤ 4^d e^(2d)(C b^(−m/16+o(m)) + 2q^(−(k+1)/2))^(1/2) ≤ b^(−d/300) once ln b exceeds an absolute constant
(2q^(−(k+1)/2) = 2·2^((k+1)/2)·b^(−(k+1)/2), negligible against b^(−m/16); the threshold is about 3·10³ in ln b for
d ≥ 42 by the arithmetic of `Z3/REFEREE-P2.md` §3, and about 10⁴ near d = 17, m = 2, by our referee's arithmetic in
`W3/TL-2Q-REFEREE.md` §3 (e); constants only).

*The chains.* Fix T ≥ 12. From d > T, S3's recursion goes d = d₀ > d₁ > … > d_N = T with d_{i+1} = d_i − ⌊m_i/2⌋,
m_i = ⌊d_i/6⌋, except at the last step, where (if d_i − ⌊m_i/2⌋ < T) k is enlarged to T − r and the step lands on T
(a larger k only improves the bound of Theorem R). The pairs (j, n) met are (d_{i+1}, d_i − d_{i+1}); at the landing
step this is (T, d_{N−1} − T). *Number of steps* [P]: while d_i ≥ 24 a step lowers d by ⌊⌊d/6⌋/2⌋ ≥ d/12 − 1 ≥ d/24,
so there are at most ln(d/24)/ln(24/23) + 1 ≤ 24·ln d such steps; below 24 each step lowers d by at least 1, at most
12 more steps. So N ≤ 24·ln d + 13 = O(log b). (The earlier "13·ln(d/T) + 2" is false at T = 12: d = 59 needs 24
steps, per the referee's `steps.py`.)

*Telescoping* [P]. Write a_i := q_{d_i}/p_{d_i} = T_{d_i}/M_{d_i} and η_i for the η of step i. Then

  a₀ = a_N·∏_{i<N}(1 + η_i) + Σ_{i<N} E_{d_i}·∏_{l<i}(1 + η_l).

Unconditionally only 0 ≤ 1 + η ≤ 1/ḡ is known (g_n ≤ 1), which can be exponentially large; so the error term is
controlled only under the **hypothesis (H): the partial products ∏_{l<i}(1 + η_l) are bounded by some K along every
chain**. Under (H): |T_d/M_d − (T_T/M_T)·∏_{i<N}(1 + η_i)| ≤ K·Σ_{d′>T} b^(−d′/300) ≤ 2K·b^(−T/300) for b ≥ b₀, for every
T < d ≤ q (2d ≤ b is all the main-term step needs; p_d ≥ e^(−2d) there).

*What is proved about the chain of statements* (T fixed, b ≥ b₀; "(PE)": |η_{j,n}| ≤ η* = o(1/log b) on every pair met
by the chains from every d ≤ q; "weak tail law": T_d/M_d = 1 + o(1) uniformly in T ≤ d ≤ q):

  **tail law in form (a) ⇒ η_{j,n} = O(1/b + b^(−T/300)) on every pair ⇒ (PE) ⇒ weak tail law.**

- First arrow [P given L]: form (a) gives a_i = 1 + O(1/b) for all i, and 1 + η_i = (a_i − E_{d_i})/a_{i+1}.
- Second arrow: trivial (1/b and b^(−T/300) are o(1/log b)).
- Third arrow [P given L]: (PE) gives (H) with K = 1 + o(1) (N = O(log b) factors) and ∏(1 + η_i) = 1 + o(1); and
  T_T/M_T = 1 + O(T²/b) by Lemma Z (§3.6) [P]. Hence T_d/M_d = 1 + o(1).
- **Not proved:** (PE) ⇒ η = O(1/b); weak tail law ⇒ (PE) (it gives only η = o(1) per pair); (PE) ⇒ form (a). Form (a)
  would follow from Σ_{steps}|η_i| = O(1/b) on every chain together with T ≥ 300 (so that b^(−T/300) ≤ 1/b), which is
  stronger than (PE). The tail law in form (a), the weak tail law (for k beyond o(√b)) and (PE) are all unproved here.
- The weak tail law suffices for the existence of tail-nice residues at large b = 2q; it is the statement the reduction
  can reach from (PE).

**The condition (PE), stated by itself.** For every pair (j, n) met by the chains: (j, n) = (d − ⌊m/2⌋, ⌊m/2⌋) with
m = ⌊d/6⌋ and T < d ≤ q, d − ⌊m/2⌋ ≥ T, and the landing pairs (T, d − T) for the d > T with d − ⌊⌊d/6⌋/2⌋ < T:

  (PE) Σ_{v∈N_j} 2^(−n)Σ_{s mod 2^n} [g_n(U(v); cl_n(v, s)) − ḡ_{j,n}] = η_{j,n}·T_j·ḡ_{j,n},  |η_{j,n}| = o(1/log b).

This is the exact missing inequality. **It is not proved here.**

### 3.4 What is known about (PE) [P, C, J as marked]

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
two classes mod 4 relative to κ. [J, a heuristic, not proved, to the end of this paragraph:] So the n = 1 correlation at depth j + 1 is driven by the correlation of the bit κ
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

### 3.6 Lower bounds: Lemma Z (the referee's) [P]

**Lemma Z [P; stated and proved by the referee, `W3/TL-2Q-REFEREE.md` §2; checked line by line here].** Let b = 2q,
q ≥ 5 prime, k ≥ 1, N uniform mod b^k. Each pair of the 2k letters (digits 0, …, k − 1 of N² and of N³) coincides with
probability < 6/b. Hence T_k/b^k ≥ 1 − 6k(2k − 1)/b, and

  1 − 12k²/b ≤ T_k/M_k ≤ (1 − 2k²/b)^(−1)   (the upper bound for 2k² < b),

with M_k = b^k·(b)_(2k)/b^(2k) = b^k·p_k, the same model count as everywhere in this report.

*Proof (the referee's, with each step re-checked).* Write u = N mod b and t_i for digit i of N; the t_i are independent
and uniform. Fix i ≥ 1 and R = N mod b^i. Modulo b^(i+1), N² ≡ R² + 2R·t_i·b^i and N³ ≡ R³ + 3R²·t_i·b^i (the terms
with t_i² carry b^(2i), and 2i ≥ i + 1), and 2R ≡ 2u, 3R² ≡ 3u² (mod b); so digit i of N² is (⌊R²/b^i⌋ + 2u·t_i) mod b
and digit i of N³ is (⌊R³/b^i⌋ + 3u²·t_i) mod b, while every letter at a position < i is a function of R.
(1) A letter at position i ≥ 1 against a letter at a lower position: given R, the letter at i is an affine function of
t_i with slope 2u (square) or 3u² (cube), and the number of t_i ∈ ℤ/b giving one prescribed value is 0 or gcd(slope, b).
gcd(2u, 2q) = 2 unless q | u (u ∈ {0, q}), where it is b; mean (2(b − 2) + 2b)/b < 4. gcd(3u², 2q) ≤ 2 unless q | u
(3 is prime to q since q ≥ 5), where it is ≤ b; mean < 4. So the probability is < 4/b.
(2) Square against cube at the same position i ≥ 1: the difference is const(R) + (2u − 3u²)t_i = const + u(2 − 3u)t_i.
u(2 − 3u) has the parity of u (2 − 3u is odd iff u is odd), so gcd(u(2 − 3u), 2q) ≤ 2 unless q | u(2 − 3u), i.e.
u ≡ 0 or u ≡ 2·3^(−1) (mod q): four residues mod 2q (q ≥ 5, so 3 is invertible and 2·3^(−1) ≢ 0), where the gcd is ≤ b.
Mean < (2(b − 4) + 4b)/b < 6: probability < 6/b.
(3) Position 0: N² ≡ N³ (mod 2q) iff N ≡ 0, 1 (mod q), four residues of ℤ/b: probability 4/b.
Union bound over the k(2k − 1) unordered pairs (each counted at its higher position, or as in (2), (3)):
Pr[not all distinct] < 6k(2k − 1)/b, i.e. T_k/b^k > 1 − 6k(2k − 1)/b ≥ 1 − 12k²/b. Since p_k ≤ 1, T_k/M_k = (T_k/b^k)/p_k ≥
1 − 12k²/b (trivial when the right side is negative). Since p_k = ∏_{i<2k}(1 − i/b) ≥ 1 − Σ_{i<2k} i/b = 1 − k(2k − 1)/b
≥ 1 − 2k²/b > 0 when 2k² < b, and T_k ≤ b^k: T_k/M_k ≤ (1 − 2k²/b)^(−1). ∎ Both inequalities point the right way.

*Checks [C]* (`W3/tl2q/lemmaZ_check.py`, output `lemmaZ_check_out.txt`, ivory, seconds): (1) by enumeration of all
N mod b^k at (b, k) = (10, 3), (14, 4), (22, 3), (26, 3), (34, 3), the largest pair-collision probability is exactly 4/b
(the pair of the two digits 0), below 6/b; (2) both bounds hold at all 195 pairs (b, k) of exact counts in §1.2
(b = 10 to 1006, the full trees and the run3 rows), the upper one wherever 2k² < b; 0 violations.

**What Lemma Z gives and does not give.** It gives, with no hypothesis, the weak tail law T_k/M_k = 1 + O(k²/b), i.e.
1 + o(1) for k = o(√b), two-sided; in particular the fixed-depth estimate T_T/M_T = 1 + O(T²/b) used in Corollary R
(S3 step 9 at b = 2q). It does not give the tail law in the range that matters (k ≈ b/5, where 12k²/b ≈ b/2), it does
not give the constant (b − 4)/(b − 1) of the conjecture beyond k = 1, and it says nothing about (PE).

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
| `W3/tl2q/tl.c` | exact tree, unit/even counts, Par/Off sums (§1.2, §1.3) | eventeo, `~/research/w3-tl2q/`: run1 (b = 10 K 5, 14 K 7, 22 K 8, 26 K 7; started 06:33:43 UTC, ended within a minute), run2 (46 K 6, 38 K 7, 62 K 5, 74 K 5; started 06:34:54 UTC, stopped by me at 06:49:03 UTC), run3 (34 K 8, 58 K 6; PID 59392, started 06:49:15 UTC, marker `run3.done` present; outputs and `run3.log` copied to `W3/tl2q/`) |
| `W3/tl2q/tlbig.c` | T_k to depth 3–4 for b up to 1006 (letters as a list) | checked on ivory against the record (b = 26 K 4, 94 K 3: equal); eventeo run3 (`big_<b>_<K>.txt`) |
| `W3/tl2q/tlpe.c` | (PE) at n = 1, 2 (§1.4) | ivory: b = 10 K 5, 14 K 7, 22 K 7 (2 s), 26 K 7 (13 s), 34 K 6 (11 s) |
| `W3/tl2q/twin_check.py` | identity (iii) of §3.4 node by node | ivory, seconds |
| `W3/tl2q/lemmaZ_check.py` | Lemma Z: pair collisions by enumeration, bounds against all exact T_k | ivory, seconds (load 0.20 before) |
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
