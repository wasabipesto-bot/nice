# Referee report on W3/C4-M12.md (prime bases: Corollary NF′, Lemmas A12, RUN, C12, Lemma H, Corollary H, Corollary NF_k; triples meeting two fibres)

Brief: `W3/BRIEF-C4M12-REF.md`. Files: `W3/c4m12-ref/`. M4 folder: `w3-c4m-ref/m12`.

## 0. What I read

- `W3/BRIEF-C4M12-REF.md`: read whole.
- `W3/C4-M12.md` (345 lines, §5 included): read whole.
- `W3/C4-M11.md`: the five dated notes read whole. The rest was compared, by `diff` on ivory, with `git show 20fba607:W3/C4-M11.md`.
- `W3/BRIEF-C4M.md`: lines 1–32 read (the statement of (M)), plus a grep. `W3/C4-Q.md` §1: read in my C4-M8 job, not
  reread.
- The author's files in `W3/c4m12/`: not read.

**No finding.**
- **The five named triples are exactly what the report says.** I recomputed them from the pinned definition in exact
  128-bit arithmetic: each meets two or three fibres, and each has exactly the stated common columns (8, 7, 8, 20, 24).
- **My exhaustive maxima at s = 2 equal the author's at every p = 7 … 43.**
- **At p = 47, which only I have computed, the maximum is 5.**
- No step fails. Every [P] statement is proved, with two qualifications:
  - Lemma RUN's tested cap (+1) is sharper than the proved one (+2);
  - "cross-fibre alignment needs p ≡ 1 (mod 3)" is proved only for Corollary H's aligned pairs.
- The five dated notes in C4-M11 are right (against commit 20fba607).

## 1. Verdicts

| Statement | Verdict |
|---|---|
| Five dated notes in C4-M11 (vs 20fba607) | Right; nothing else changed. |
| Corollary NF′ | Proved. |
| Lemma A12 | Proved (integer identities). |
| Lemma RUN | Proved with the cap +2 (the gap case needs it). "Run" means consecutive terms of the progression. The author's +1 is tested, not proved. |
| Lemma C12 | Proved; the consequences are [J]. |
| Lemma H | Proved (both directions, boundaries, B ≥ 3, any s, no fibre hypothesis; p ∤ t not even needed). |
| Corollary H | Proved for every t (the clause A ≡ KkB mod t). |
| Corollary NF_k | Proved. The pinned-parameter remark is right ((M) needs an absolute constant; s ≈ b/10). |
| "p ≡ 1 (mod 3)" | Proved for Corollary H's aligned pairs only. |
| Named triples (31, 37, 43, 409, 613) | Confirmed exactly (columns and fibres). |
| Exhaustive maxima, s = 2 | Equal to the author's at p = 7 … 43; p = 47: **5** (mine). |
| Lemma H, Corollary H, Lemma RUN tests | 0 failures; every mutant fails. |

## 2. The notes in C4-M11 (against the public commit 20fba607)

`diff` shows five insertions, each a bracketed note dated "2026-12-25 16:01 UTC", and no other change:
- "Lemma 2C is in `W3/C4-M8.md` §5, not in [M9]", at line 27 (§0 item 1) and line 59 (Step 1). **Right.** Lemma 2C is
  stated in C4-M8 §5, as I refereed it.
- "The best uniform constant of this argument is 29.23, reached at p = 3 (the term 2√2·γ₃·2/√3); 30 rounds it up", at
  line 102. **Right.**
- "The last form needs 6|Y| ≤ (2 + 30c₀)·b^s, i.e. c₀ ≥ 2/15 …; a tidier form is max(30c₀, 108 + 264.6·b^(1/3))·b^s", at
  lines 34 and 123. **Right.**

Nothing in them needs a public correction.

## 3. The proofs, step by step

**Corollary NF′.**
- Two-fibre rectangles: |X| = 2 gives 2|Y|. For |X| ≥ 3, two prefixes in different fibres plus any third form a triple
  meeting two fibres with Y ⊆ Y(triple), so |Y| ≤ c·b^(1/3) by (NF′). Theorem S2 (|Y| ≥ 2, no fibre hypothesis) gives
  |X| ≤ 30·b^s. Product: ≤ 30c·b^(s+1/3).
- One fibre: Theorem F1 (a) with c ≤ 3 (prime base, s ≥ 2).
- The last form is the sum of the three bounds with |Y| ≤ b^s, so (8 + 102 + (264.6 + 30c)b^(1/3))·b^s. **Proved.**
- What it uses: Theorem S2 (s ≥ 2, prime b) and F1 (a). It needs (NF′) only for triples.

**Lemma A12.** E telescopes. B²E_ij + F_ij(y) = (n_j³ − n_i³)/B (the identity of Lemma P's proof, which I rechecked)
telescopes, and r_ij telescopes by definition. **Proved** (identities of integers).

**Lemma RUN.**
- **"Run"** means consecutive terms y, y + q, …, y + (L − 1)q of one progression, all common columns. No gaps are
  allowed. That is how the proof uses it, since Δ² is taken over consecutive terms.
- Δ²r ≡ Δ²(B²E + F) = 3d·2q² (mod pB²): F(y) = 3dBmy + 3dy² has second difference 6dq² with step q. And |Δ²r| < 4pB,
  because |r| < pB at three points.
- **The hypothesis 6dq² + 4pB < pB²** excludes 6dq² − pB² from (−4pB, 4pB); 6dq² + pB² > 4pB always. So Δ²r = 6dq²
  exactly, or there is no run of length 3. The values are then an exact quadratic with leading coefficient c = 3dq².
- Case m₀ ≥ −pB: L ≤ 2√(2pB/c) + 1.
- Case m₀ < −pB (an annulus):
  - one side gives L ≤ R − ρ + 1 ≤ √(2pB/c) + 1;
  - **the gap case**: consecutive integers on both sides force the closed gap to hold no integer, so 2ρ < 1, and
    L ≤ 2R + 1 with R² = ρ² + 2pB/c < 2pB/c + 1/4, hence L ≤ 2√(2pB/c) + 2.
  - **The "+2" is needed only in the gap case.**
- **Proved, with the cap +2.** The author's tests check the sharper cap +1, which is **not proved** (it can fail only in
  the gap case). "0 failures against +1" is stronger data than the lemma needs. My tests check both (§4).
- For q = 1 the hypothesis holds when B > 10. **Right.**
- What it does not give (the number of runs) is correctly stated.

**Lemma C12.**
- p odd and pB odd, so a, a′ are odd and n = (N + t)/2 with t = aB + 2y.
- 8(n′³ − n³)/B = 3N²(a′ − a) + 3N(a′ − a)(t + t′) + (t′³ − t³)/B ≡ Ĝ (mod N). Ĝ is an integer because t′ ≡ t (mod B).
- 8 is invertible mod pB². If 8 | a′ − a, then 8 | Ĝ, and the condition becomes "within 1/B of an integer".
- **Proved.** The general "shift by j/8" sentence is right as stated. The consequences are labelled [J] and are [J].

**Lemma H.**
- t·n = (tx + k)B + ε (with ty = kB + ε). Cubing and dividing by t³N gives the four terms.
- The difference: 3(u′² − u²) = 3td(2u + td) and 3(u′ − u) = 3td. I recomputed both. My program checks the integer
  identity t³(n′³ − n³) = (u′³ − u³)B³ + 3td(2u + td)εB² + 3tdε²B (§4).
- **The criterion.**
  - ⌊n′³/N⌋ = LB + ⌊n³/N + δ⌋, so the windows are equal iff ⌊f + δ⌋ ∈ Bℤ, with f = {n³/N}.
  - ⌊f + δ⌋ ∈ (δ − 1, δ + 1) ⊂ (−B/2 − 1, B/2 + 1). For B ≥ 3 this holds no nonzero multiple of B.
  - So the windows are equal iff ⌊f + δ⌋ = 0, i.e. 0 ≤ f + δ < 1. Both directions hold.
  - Boundaries: δ = 0 always gives a common column; f + δ = 0 gives a common column; f + δ = 1 does not.
  - **Right.**
- It uses neither the fibres nor p ∤ t (any t with ty ≡ kB (mod t) works; p ∤ t is harmless), nor any s beyond B ≥ 3.
  So it holds for every s ≥ 1 at p ≥ 3, and for s ≥ 2 at p = 2.
- **Proved.**

**Corollary H.**
- The non-R parts sum to (B/t)(A + Kε) with A = (u′³ − u³)/(t²p). This is an integer by the hypothesis u′³ ≡ u³
  (mod t²p).
- Kε ≡ −KkB (mod t). So **the parity clause, for every t, is A ≡ KkB (mod t)**, and then the sum is a multiple of B.
- **Proved for every t**, not only t = 2. At t = 2 it reads "A and KkB of the same parity".
- The hand checks at p = 31 are in §4.

**Corollary NF_k.**
- |X| ≤ k − 1 gives |X||Y| ≤ (k − 1)·B. For |X| ≥ k, X contains k prefixes including two in different fibres, so (NF_k)
  gives |Y| ≤ c·b^(1/3), and S2 gives |X| ≤ 30·b^s. One fibre: F1 (a).
- **Proved.** For |X| < k only the trivial (k − 1)·b^s is used.
- **The remark on the pinned parameters.**
  - (M) = (T′_carry) in `W3/BRIEF-C4M.md` asks for |X||Y| ≤ C·b^(s+e/3) with "**some absolute constant**", for all
    (W\*) rectangles, uniformly in b and s.
  - The pinned parameters (C4-Q §1) have L = ⌊(b + 3)/5⌋ and s = ⌊L/2⌋, i.e. s ≈ b/10.
  - So (s + 1)·b^s ≤ C·b^(s+1/3) would need s + 1 ≤ C·b^(1/3), which fails for large pinned b.
  - **The author's sentence is right**: (NF_(s+2)) gives (MF) only with a constant depending on s, which (M) does not
    allow at the pinned parameters.

**"Cross-fibre alignment needs a cube root of unity, so p ≡ 1 (mod 3)."**
- **What is proved:** for a pair in different fibres at a prime base, x ≢ x′ (mod p), so p ∤ d. If also p ∤ t, then
  u′ − u = td ≢ 0 (mod p). If such a pair satisfies Corollary H's hypothesis u′³ ≡ u³ (mod p), then u ≢ 0, and u′/u is a
  primitive cube root of unity mod p, which exists only for p ≡ 1 (mod 3).
- So: **Corollary H's aligned pairs in different fibres exist only at p ≡ 1 (mod 3).**
- **Not proved, and false as a general statement:** that common columns of two-fibre pairs or triples need p ≡ 1 (mod 3).
  At p = 29 and 41 (≡ 2 mod 3) there are two-fibre triples with 5 and 4 common columns (§4).
- The record should attach the claim to Corollary H only.

## 4. Tests and data

My programs, all my own and run on the M4 from the pinned definition:
- `named.c`: exact windows through a 128-bit mulmod, giving the common columns and fibres of a triple.
- `trimax.c`: the exact maximum of common columns over two-fibre triples. It uses window-class tables per column and a
  threshold that rises with the best found, which keeps the result exact.
- `lh.c`: Lemma H, Corollary H, the hand checks, and Lemma RUN.

**The five named triples** (`runB.out`; every y < B, exact):

| p (s = 2) | triple | fibres x³ mod p | common columns (exact) | count |
|---|---|---|---|---|
| 31 | 6826, 7038, 7540 | 30, 1, 2 | 475 … 482 | **8** |
| 37 | 48633, 48926, 49625 | 8, 26, 31 | 909 … 915 | **7** |
| 43 | 5507, 6081, 6449 | 27, 27, 42 (two fibres) | 919, 921 … 927 | **8** |
| 409 | 16010361, 16089199, 16132991 | 155, 248, 119 | 55739–40, 55742–45, 55747, 55749–50, 55753, 55756–65 | **20** |
| 613 | 34970939, 34982160, 35207662 | 376, 19, 343 | 250504, 250508, 250510–16, 250518–19, 250521, 250524–28, 250531, 250533, 250536–39, 250542 | **24** |

All prefixes are valid. **Each triple is what the report says.** At 613 the columns run from 250504 to 250542, so all 24
lie within 30 of 2B/3 = 250512.7. The report's "22 of them within 34" undercounts: all 24 are. This is harmless.

**My exhaustive maxima at s = 2** (`runA.out`; the largest number of common columns of a triple meeting two fibres):

| p | 7 | 11 | 13 | 17 | 19 | 23 | 29 | 31 | 37 | 41 | 43 | **47** |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| mine | 3 | 3 | 3 | 4 | 5 | 3 | 5 | 8 | 7 | 4 | 8 | **5** |
| author / C4-M9 | 3 | 3 | 3 | 4 | 5 | 3 | 5 | 8 | 7 | 4 | 8 | (running) |

- The examples: p = 29: (7597, 7978, 9934), Y = 641 … 645; p = 41: (6767, 7271, 10179), Y = 1222 … 1225; **p = 47:
  (3953, 5237, 10212), fibres 31, 10, 35, Y = {1075, 1076, 1077, 1079, 1080}**.
- At 31, 37 and 43 my search finds the author's triples.
- p = 47 ≡ 2 (mod 3), like 41 (4) and 29 (5). The large values 8, 7, 8 are all at p ≡ 1 (mod 3).

**Lemma H and Corollary H** (`lh H`; every k ∈ [1, t), every pair with d ≤ cap, every y; exact integers):

| (p, s, t, cap) | (pair, column, k) cases | expansion | criterion | mutant: no fractional part | aligned pairs (Corollary H) | Corollary H cases | failures | mutant: no quadratic term |
|---|---|---|---|---|---|---|---|---|
| (7, 2, 2, all) | 2,110,479 | 0 | 0 | 20,939 | 4,091 | 200,459 | 0 | 199,741 |
| (7, 2, 3, all) | 4,220,958 | 0 | 0 | 41,878 | 11,046 | 541,254 | 0 | 539,920 |
| (7, 2, 5, all) | 8,441,916 | 0 | 0 | 83,756 | 2,624 | 128,576 | 0 | 128,488 |
| (13, 2, 2, 400) | 123,539,000 | 0 | 0 | 362,087 | 39,549 | 6,683,781 | 0 | 6,677,373 |
| (13, 2, 3, 400) | 247,078,000 | 0 | 0 | 724,174 | 105,777 | 17,876,313 | 0 | 17,864,083 |
| (13, 2, 4, 300) | 285,567,750 | 0 | 0 | 836,046 | 45,069 | 7,616,661 | 0 | 7,611,027 |
| (13, 2, 5, 300) | 380,757,000 | 0 | 0 | 1,114,728 | 18,935 | 3,200,015 | 0 | 3,200,015 |
| (31, 2, 2, 15) | 415,469,130 | 0 | 0 | 216,874 | 6,537 | 6,282,057 | 0 | 6,282,057 |

- So Lemma H and Corollary H hold, with the general-t clause, at t = 2, 3, 4, 5.

**The hand checks at p = 31, t = 2, k = 1** (`lh C`):
- (6826, 7038): u ≡ 13, u′ ≡ 3 (mod 31), u′ ≡ 5u, both cubes ≡ 27, u′³ ≡ u³ (mod 4p); **R = 8**, K = 296 even, A even,
  so the clause holds.
- (7038, 7540): u ≡ 3, u′ ≡ 15 ≡ 5u, cubes 27; **R = 14, K = 737 odd, A odd**, so the clause holds.
- **Both are as the report says.** 5 is a primitive cube root of unity mod 31 (5³ = 125 ≡ 1).

**Lemma RUN** (`lh R`; every pair, d ≤ cap; q = 1 … 6; every maximal run of ≥ 3 consecutive terms):

| (p, s), cap | runs | outside the hypothesis | 2nd difference ≠ 6dq² | above the proved cap (+2) | above the unproved +1 cap | mutant (no factor 2) fails |
|---|---|---|---|---|---|---|
| (7, 2), all | 414 | 43 | 0 | 0 | 0 | 3 |
| (13, 2), all | 4,663 | 19 | 0 | 0 | 0 | 41 |
| (19, 2), 300 | 9,579 | 0 | 0 | 0 | 0 | 144 |

- The 62 runs outside the hypothesis (6dq² + 4pB ≥ pB², large d·q² at small p) are not covered by the lemma and are not
  counted as failures. The largest L/cap printed (2.08 at p = 7) comes from them. Inside the hypothesis every run is
  ≤ cap.
- Within reach, no run crosses the gap, so +1 never fails either.

**s = 3 and 4 (runC, all six sets; `runC.out`).** Exact maxima of common columns for two-fibre triples:

| (p, s) | p mod 3 | max | example | p^((s+1)/6) | p^(1/3) |
|---|---|---|---|---|---|
| (5, 3) | 2 | 3 | (260, 569, 618) | 2.9 | 1.7 |
| (7, 3) | 1 | 4 | (750, 770, 810) | 3.7 | 1.9 |
| (11, 3) | 2 | 3 | (1339, 2226, 12721) | 4.9 | 2.2 |
| (13, 3) | 1 | 4 | (4202, 4386, 5158), Y = {1093, 1094, 1098, 1099} | 5.5 | 2.4 |
| (5, 4) | 2 | 3 | (1244, 1713, 2695) | 3.8 | 1.7 |
| (7, 4) | 1 | 5 | (3993, 4479, 4484), Y = {796, 797, 799, 800, 801} | 5.1 | 1.9 |

*My reading:* at the primes ≡ 1 (mod 3) (7 and 13), where Corollary H's aligned pairs exist, the values (4, 4 at s = 3; 5
at (7, 4)) are close to b^((s+1)/6) and above 2·p^(1/3). At the primes ≡ 2 (mod 3) they stay at 3, below the heuristic.
These primes are too small to decide the exponent.

## 5. The data and the exponent

**What the tables show.**
- The exhaustive table (s = 2, p ≤ 47, mine and the author's) shows maxima of 3 to 8, irregular in p: 8 at 31 and 43
  (p ≡ 1 mod 3), 5 at 47.
- **It shows no growth law.** Over 7 … 47 it is compatible with c·p^(1/3) with c ≈ 2.5 and with ≈ 1.2·√p, and its last
  value (5 at 47, 1.39·p^(1/3), 0.73·√p) leans to neither.

**What the search table shows.**
- The second table (d ≤ p², |R| ≤ 2t⌈√p⌉, three centres B/2, B/3, 2B/3) gives **lower bounds only**: 0 at p = 509 means
  "not found", not "none".
- It shows at least 24 common columns at p = 613, which is 2.83·p^(1/3) and 0.97·√p.
- It cannot bound anything from above. A fit to lower bounds measures the search as much as the maximum.

**My reading.**
- **"The data do not decide between 1/3 and 1/2" is the right reading.** I would add one sentence: the lower bounds
  already force c ≥ 2.83 in (NF′) at p = 613, and the ratio to p^(1/3) has not stopped rising (2.08, 2.69, 2.83 at 307,
  409, 613). If it keeps rising, (NF′) fails; nothing in the data shows that it stops.
- (The author's least-squares fit was done on ivory, his slip 6. I did not refit.)
- I did not run a search between 100 and 613 (not required).

## 6. My opinions

**(i) The count behind b^((s+1)/6).** *My opinion.*
- As a heuristic for the number of aligned triples it is reasonable. It counts solutions of one congruence modulo tpB in
  a few small unknowns, plus one cube condition per pair.
- But it is an existence count, and the common columns need three more things it does not price:
  - the fractional parts {n³/N} must stay inside [0, 1 − δ) along the whole run;
  - **both** pairs must stay aligned over the same ε-range;
  - the cube conditions survive only through cube roots of unity.
- The data at s = 2 do not separate the two:
  - the exhaustive maxima (3, 5, 3, 5, 8, 7, 4, 8 at p = 7 … 43) sit around √p, at 0.6–1.4·√p;
  - the search's lower bounds at large p sit at 0.8–1.0·√p.
- **At the pinned parameters (s ≈ b/10) the heuristic would give b^((s+1)/6) ≈ b^(b/60) common columns.** That is
  astronomically above b^(1/3), and it would make every (NF_k) with k bounded false. So the heuristic is worth testing
  where it predicts most: at s ≥ 3, where it says b^((s+1)/6) against b^(1/3).
- My own exact maxima from the C4-M9 job, at small primes, compared with (pB)^(1/6) = p^((s+1)/6):
  - s = 3: 2, 3, 4 at p = 3, 5, 7, against 2.1, 2.9, 3.7: they match;
  - s = 4: 2, 3 at p = 3, 5, against 2.5, 3.8;
  - s = 5: 2 at p = 3, against 3.
  - So beyond s = 3 they are lower. Primes this small cannot separate the exponents.
- An exhaustive s = 3 count at p = 11 or 13, or s = 4 at p = 7, would decide more than larger p at s = 2.

**(ii) What to aim at, if (NF′) and the bounded-k (NF_k) are out.** *My opinion.*
- After Theorem S2 the only thing missing for (MF) at prime bases is **rectangles meeting two fibres with
  |Y| > C·b^(1/3)**. For these, |X| ≤ 30·b^s is known, and what is needed is |X| ≤ C·b^(s+1/3)/|Y|.
- I would aim at exactly that statement, **(MF-Y): a two-fibre rectangle with |Y| = r ≥ 2 has |X| ≤ C·b^(s+1/3)/r**,
  rather than at a bound on |Y| through triples.
- The tools, in order:
  - **Lemma H/RUN first**, to show that the columns of such a rectangle are, up to a bounded number of exceptions, a
    bounded number of runs (consecutive, or along a short step) near rational points kB/t;
  - then **a two-dimensional version of Theorem S2** over (x, j), with j running along a run of length r. The phase is
    jointly quadratic, and a Fejér majorant in two variables should give |X|·r ≤ C·(N_x·r/√q + …), i.e. a gain of r
    against the single-pair count.
- The one-column-pair Theorem S2 alone cannot see r. Lemma H alone counts columns, not prefixes. The combination is
  where a factor 1/|Y| can come from.
- Since the data show long common runs of pairs (24 to 28 consecutive columns at p = 31, 37), runs are the natural
  unit.

## 7. What the record may state

- **Corollary NF′** is proved: at prime bases with s ≥ 2, (NF′) with c gives (MF) with constant 30c.
- **Lemma A12, Lemma RUN** (cap 2√(2pB/(3dq²)) + 2, for runs of consecutive terms of one progression, under
  6dq² + 4pB < pB²), **Lemma C12, Lemma H** (any s, B ≥ 3, no fibre hypothesis), **Corollary H** (every t, clause
  (u′³ − u³)/(t²p) ≡ KkB mod t) and **Corollary NF_k** are proved.
- (NF_(s+2)) would give (MF) only with a constant depending on s, which (M) does not allow at the pinned parameters
  (s ≈ b/10).
- Corollary H's aligned pairs in different fibres exist only at p ≡ 1 (mod 3). Common columns of two-fibre triples do
  not need it: p = 29, 41 and 47 have 5, 4 and 5.
- **[C] Exhaustive maxima** of the common columns of a two-fibre triple at s = 2: 3, 3, 3, 4, 5, 3, 5, 8, 7, 4, 8, 5 at
  p = 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47 (two independent programs agree to 43; 47 by the referee).
- **[C] Lower bounds by search:** 20 at p = 409 and 24 at p = 613, verified exactly by the referee.
- **(NF′) is open and in doubt.** The data do not decide between the exponents 1/3 and 1/2.
- [C] Exact maxima at s = 3: 3, 4, 3, 4 at p = 5, 7, 11, 13. At s = 4: 3 and 5 at p = 5 and 7. At p ≡ 1 (mod 3) they
  are near b^((s+1)/6); at p ≡ 2 (mod 3) they are lower. The primes are too small to decide.

## 8. Not covered; slips; what runs

**Not covered.**
- Proofs of (NF′), (NF_k) and the pair count (not my task).
- The [J] consequences of Lemma C12 and the [J] on triples.
- Exhaustive counts beyond the tables.
- A search between p = 100 and 613.
- The author's `W3/c4m12/` files: not read.

**Slips.**
- I looked once at runA and runB, at 18:09:48 UTC, after both due times. Both had finished.
- Nothing was copied to the M4 from outside the program directory, and nothing was computed on ivory (the only ivory
  operation was `diff` and `git show`).

**What runs.**
- runA (driver 59911), runB (59912) and runC (60226): all finished; PIDs in `runA.pids`, `runB.pids`, `runC.pids`.
- My looks: runA and runB once at 18:09:48 UTC; runC once early (18:10:48, unfinished) and once at its due time
  (18:34:45, finished).
- **Nothing of mine runs** (`ps -p` over runC's recorded PIDs, 18:34 UTC).
