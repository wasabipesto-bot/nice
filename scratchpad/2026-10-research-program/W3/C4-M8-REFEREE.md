# Referee report on W3/C4-M8.md (e = 1: fibres of x ↦ x³ mod b; Lemmas W, W0, FS, LYF, 2C; Theorem F1; Theorem CL′)

Brief: `W3/BRIEF-C4M8-REF.md`. Files: `W3/c4m8-ref/` (my programs and outputs). M4 folder: `w3-c4m-ref/m8`.

## 0. What I read

- `W3/BRIEF-C4M8-REF.md`: read whole.
- `W3/C4-M8.md` (286 lines): read whole.
- `W3/C4-M7.md`: the three dated notes read whole. The rest was compared by diff with the text I refereed (§2).
- `W3/C4-Q.md` §1 (definitions, lines 91–121): read whole.
- `W3/C4-QW.md`: read in part, through grep (the definitions of (W) and (W\*), lines 54–57).
- `W3/C4-M.md`: Lemma 0 and §4 (the identity and Lemma LY, lines 74–80 and 132–145) read whole.
- `W3/C4-M5.md` §4 (LY0c, Lemma Kc, LTc, Theorem C1 and their notes; lines 115–164): read whole.
- Not reread: `C4-M7.md` (C2′, E1), which I refereed in my last job.
- `W3/BRIEF-C4M-REF.md`: not reread in this job.
- The author's files in `W3/c4m8/`: not read.

**No finding of the kind the brief asks to report first.** In my exact enumerations (52 sets, s = 1 to 8), no
rectangle with |X|, |Y| ≥ 2 meeting several fibres comes near b^(s+1/3). The largest is 0.945 at b = 4, s = 1; at s ≥ 2
it is 0.394. Its ratio falls with b and with s, so I see no growing family. The same holds for one-fibre rectangles in
non-unit fibres (largest at s ≥ 2: 0.473·b^(s+1/3)).

**Every [P] statement is proved,** with one wording defect. Corollary W0's "for a (W\*) rectangle: 0 ∈ Y iff X lies in
one fibre" is false in the direction ⇐ for rectangles that are not maximal in Y. The true statement is in §3; nothing
built on W0 is affected. The proved statements were tested on up to 2.3·10⁷ cases per set: 0 failures.

The author's refutation of (PT) on 0-fibres is confirmed, including b = 125, which he did not run. His two-column counts
are confirmed number for number.

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| Three dated notes in C4-M7 | confirmed | as my report said; the rest unchanged (diff with the refereed text) |
| Setting; y = 0 | right | y = 0 is admissible for (W\*) at every (b, s, e); it never passes `JoinPasses` (E(0) repeats 0), which is harmless |
| Lemma W | proved | — |
| Corollary W0 | proved, **wording to fix** | "0 ∈ Y ⇔ one fibre" only for Y = Y(X); in general 0 ∈ Y ⇒ one fibre, one fibre ⇔ 0 ∈ Y(X), and 0 may be added |
| Lemma FS | proved | verified on every fibre of every b ≤ 2000 |
| Theorem F1 | proved | (a) b = p^a, s ≥ 2, any c; (b) any base; covers b = 7, 13 and pinned 25 by (a); pinned 24 only by (b) |
| Lemma LYF | proved | — |
| Lemma 2C | proved | with the columns 0 and δ it is LYF with the half-width bound |
| (PT) for class triples, C = 61.1 | proved | — |
| [C] (PT) false on 0-fibres | confirmed | \|Y\| = 2 at b = 8, 25, 27, 32, 64, 125; ratio up to 10 |
| [C] two-column count | confirmed | 7.33·b^s at b = 12 (true \|X\| = 11) |
| [C] the unit is the fibre; nothing beats b^(s+1/3) | confirmed in my reach | pinned 22–26 not reached by my enumeration |
| Theorem CL′ | the implication is exact | (MF), (F0) well-formed and sufficient; open |

## 2. The notes in C4-M7

All three notes are dated "2026-12-25 11:31 UTC". `c4m8-ref/C4-M7.notes.txt` holds them verbatim.
- At the [J] "why not at 3^k" (line 105): the remark is wrong. At c = g − 1 the symmetry holds for every g, and nothing
  proved depends on the remark. This is my §6 correction, stated exactly.
- At the tests (line 135): runT used draft constants. The proved constants were tested by me and by the audit, not by
  the author. **True.**
- At (CL) (line 145): read "with |X|, |Y| ≥ 2". This is my suggestion. One small point: the note says that with |Y| = 1
  the statement "is not meaningful". It is well-formed but probably false. The b = 13824 example shows that the size
  bound fails at |Y| = 1, and that is why the restriction is needed.

**How I checked that nothing else changed.** My C4-M7 job read C4-M7.md whole with the Read tool, so the text I refereed
is in my session transcript. I extracted it to `c4m7-asrefereed.txt`. I removed the three notes from the current file,
matching nested brackets, to get `C4-M7.notes-stripped.txt`. Both steps were text extraction with `python3 -I -B` on
ivory, a file operation. `diff` shows no difference except a final newline.

## 3. The proofs, step by step

**The setting against the pinned definitions.**
- C4-Q §1 defines: U = b^(L−s); valid prefixes U/b ≤ x < U; suffixes y < B = b^s; the window W(x, y) = ⌊n³/b^L⌋ mod B.
- At e = 1, L = 2s + 1, so U = bB, b^L = bB² = N, and the valid prefixes are [B, bB). The report's setting is exactly
  this. **Right.**
- **Is y = 0 an admissible column?** Yes, for (W\*):
  - The valid list (`JoinInput`) asks only y < b^s, and (W\*) asks only that w(·, y) be constant on X for each y ∈ Y
    (C4-QW §1). So y = 0 is admissible at every (b, s, e), pinned or virtual.
  - But y = 0 never passes `JoinPasses`. E(0) = lowDigits(0) ++ lowDigits(0) has 2s zeros, so condition (iii) fails.
  - So the column 0 exists only in the (W\*) relaxation, never in an all-pass rectangle. This is harmless, because the
    target (M) and every theorem of the line concern (W\*) rectangles, and adding a column only enlarges a (W\*)
    rectangle. Anything proved about one-fibre (W\*) rectangles "with the column 0" bounds all-pass rectangles through
    their (W\*) envelope.
- The record should say this once: **y = 0 is a (W\*) column, not a valid all-pass column.**

**Lemma W.**
- n³ = x³B³ + 3x²yB² + 3xy²B + y³, and x³B³/N = x³b^(s−1) is an integer for s ≥ 1. So ⌊n³/N⌋ = x³b^(s−1) + ⌊φ⌋.
- x³b^(s−1) = ⌊x³/b⌋·B + κb^(s−1). **Proved** (s ≥ 1).

**Corollary W0.**
- w(x, 0) = κb^(s−1). The values are distinct because κb^(s−1) < B. **Right.**
- **The wording "for a (W\*) rectangle X × Y: 0 ∈ Y iff X lies in one fibre" is false for the direction ⇐.** X × {y} with
  X in one fibre and y ≠ 0 is a (W\*) rectangle without 0 in Y. (Example: any one-fibre maximal rectangle with its
  column 0 removed.)
- The exact true statement:
  - (a) 0 ∈ Y ⇒ X lies in one fibre, for every (W\*) rectangle.
  - (b) X lies in one fibre ⇔ 0 ∈ Y(X) := {y : w(·, y) constant on X}. Equivalently, for rectangles maximal in Y
    (Y = Y(X)), and in particular for maximal rectangles, 0 ∈ Y ⇔ X in one fibre.
  - (c) If X lies in one fibre, X × (Y ∪ {0}) is (W\*).
- The other sentences ("a maximal one-fibre rectangle contains the column 0, and a rectangle meeting two fibres never
  does") are right.
- Everything built on W0 uses only (a), (b) or (c): the "with one column more" of §5, the fib2 reduction and Theorem
  CL′'s case split. Nothing is affected, but the statement should be reworded.
- The parenthetical B²x³ ≡ B²κ (mod N) is right.

**Lemma FS.**
- (i) The unit solutions of x³ ≡ κ form a coset of μ₃(p^a) or are empty.
  - For odd p, (ℤ/p^a)^× is cyclic of order p^(a−1)(p − 1), so it has gcd(3, p^(a−1)(p − 1)) cube roots of 1: 3 exactly
    when p ≡ 1 (mod 3), or p = 3 and a ≥ 2.
  - For p = 2 the group is a 2-group, so 1 root.
  - **Right.**
- (ii) v_p(x³) = 3v_p(x). If it is < a then v_p(κ) = 3v_p(x); otherwise κ = 0.
  - For v_p(κ) = 3v < a: x = p^v u, and the condition is u³ ≡ κ/p^(3v) (mod p^(a−3v)).
  - x mod p^a is determined by u mod p^(a−v). Each of the |μ₃(p^(a−3v))| solution classes mod p^(a−3v) lifts to p^(2v)
    classes mod p^(a−v).
  - x mod p^(a−2v) = p^v·(u mod p^(a−3v)), so there are at most |μ₃| ≤ 3 classes mod p^(a−2v).
  - **Right.** (With p = 3 the size is |μ₃(3^(a−3v))|, which is 1 when a − 3v = 1; the formula has this.)
- (iii) x³ ≡ 0 ⇔ 3v_p(x) ≥ a ⇔ p^⌈a/3⌉ | x, giving p^(a−⌈a/3⌉) classes. **Right.**
- (iv) **Right.**
- Product over p^a ∥ b by the Chinese remainder theorem. **Right.**
- The consequences:
  - prime b: each fibre has ≤ 3 classes, and the 0-fibre is one class;
  - 0-fibre: p^(a−⌈a/3⌉) ≤ b^(2/3);
  - (ii): 3p^(2v) < 3b^(2/3);
  - b = 24: 0-fibre 6ℤ, 4 classes (2-part 2ℤ mod 8, 4 classes; 3-part 0 mod 3).
  - All **right.**
- My count of every fibre for every b ≤ BMAX is in §4.

**Theorem F1.**
- Each X_r × Y is (W\*): a subset of X keeps every constant column. X_r lies in one class mod b.
- (a) Theorem C2′ of [M7] (b = p^a, e = 1, s ≥ 2, X in one class) gives |X_r||Y| < 2|Y| + (34 + 88.2b^(1/3))·b^s.
- (b) Corollary E1 (any base, one class) gives the stated bound.
- Summing over the c classes met by X: **proved.** No hypothesis beyond those of C2′/E1 is used. c may be any number:
  (a) holds for every fibre at b = p^a, with its c.
- With c ≤ 3: 3·(2|Y| + (34 + 88.2b^(1/3))b^s) = 6|Y| + (102 + 264.6b^(1/3))b^s. **Right.**
- (CL) with K = 3 for a fibre with ≤ 3 classes is immediate (|X| ≤ 3·max|X_r|). It does not even need C2′.
- **Which fibres and bases are covered:**
  - (a) with c ≤ 3, i.e. the displayed bound: every fibre at a prime base (s ≥ 2, so virtual except e.g. pinned b = 23
    (L = 5) and 43 (L = 9)), and every fibre of units at b = p^a, s ≥ 2.
  - (a) with c > 3: every non-unit fibre at b = p^a, with factor c up to b^(2/3). For example, pinned b = 25: the 0-fibre
    5ℤ, c = 5, gives |X||Y| < 5(2|Y| + (34 + 88.2·25^(1/3))·b^s).
  - (b): every fibre at composite b, with factor c and exponent s + 1/2.
- **The cube-root triples at b = 7 and 13 (s = 2, virtual e = 1)** are each one fibre of units with 3 classes: covered by
  the displayed bound.
- **Pinned b = 24 (736 × 2, 4 classes, 0-fibre 6ℤ)** is not a prime power, so only (b) applies, with c = 4:
  |X||Y| < 4(2|Y| + 2(17 + 4.17·24^(1/3) + 25.5·24^(1/2))·b^s) < 8|Y| + 1,232·b^s. This is true but not of the order
  b^(s+1/3).
- **Pinned b = 25 (0-fibre, 5 classes)** is covered by (a) with c = 5.
- The report's sentence "the four-class rectangle at pinned b = 24 … Theorem F1 gives the factor 4 there" should say
  "(b), exponent s + 1/2".

**Lemma LYF.**
- Σcᵢxᵢ = 0 and Σcᵢxᵢ² = Q, with c = (β, −P, α); I recomputed both. So ΣcᵢT(xᵢ, y) = B²Σcᵢxᵢ³ + 3ByQ.
- On one fibre, Σcᵢxᵢ³ ≡ κ(β − P + α) = 0 (mod b), so B²Σcᵢxᵢ³ ≡ 0 (mod N = bB²). **Right.**
- H ≡ T (mod N): n³ mod NB = n³ − kNB, so H = T − kN. And H_y ∈ [λ, λ + U) (Lemma 0). So |z| < PU = PbB. **Right.**
- B | N and z ≡ 3BQy (mod N), so B | z and z′ ≡ 3Qy (mod bB), with |z′| < Pb. **Right.**
- G | z′. If G ≥ bP > |z′| then z′ = 0, so bB | 3Qy, so (bB/G) | y because gcd(3Q/G, bB/G) = 1. **Proved.**

**Lemma 2C.**
- H_y, H_y′ each lie in a half-open interval of length U. So D = H_y′ − H_y lies in (λ′ − λ − U, λ′ − λ + U), an open
  interval of length 2U. **Right.**
- T(x, y′) − T(x, y) = 3Bx²δ + 3x(y′² − y²) = 3δx(Bx + σ): there is no cube term, for any fibres. **Right.**
- The weighted sum ≡ 3δ(BQ + σ·0) = 3δBQ (mod N), and |·| < P·2U. So B divides it, ε ≡ 3Qδ (mod bB) and |ε| < 2Pb.
  **Proved.**
- **The columns 0 and δ.**
  - By W0, 0 ∈ Y forces X into one fibre F_κ.
  - Then H_0(x) = (x³B³ mod bB³)/B = B²κ is constant on X, exactly (not only mod N).
  - So D(x) = H_δ(x) − B²κ lies in a half-open interval of length U, not 2U, and |ε| < Pb.
  - 2C then reduces to LYF with y = δ, with LYF's bound. So 2C adds information only for pairs with 0 ∉ {y, y′}, which
    is the multi-fibre case.
- The report's sentence "the pair treats the whole of X … like one fibre with the columns {0, δ}" is right for the
  congruence but loses the factor 2 in the bound. That factor is real when 0 ∉ Y.

**(PT) for class triples, C = 61.1** ([P] in passing in §4).
- The proof of Theorem C1 gives |Y(triple)| ≤ max(6, 17 + 44.1b^(1/3))·D_t for every class triple:
  - g_c < P or no carry gives < 6D_t;
  - otherwise kub ≤ (17 + 44.1b^(1/3))D_t.
- With D = bD_t, this is ≤ (17b^(−1/3) + 44.1)·b^(−2/3)·D ≤ 61.1·b^(−2/3)D. **Right.**
- The reduction "(PT) ⇒ |X||Y| < 2|Y| + 2C·b^(s+1/3)" is Proposition R's run argument with span < bB. **Right.**

**Theorem CL′.**
- (a) If X meets two fibres, (MF) applies. If X lies in one fibre at a prime base, that fibre has ≤ 3 classes, and the
  0-fibre is the class 0: Theorem F1 (a).
- (b) Fibres of units: F1 (a). Non-unit fibres: (F0).
- **The implication is exact.**
- (MF) and (F0) are well-formed: absolute C; |X|, |Y| ≥ 2; (F0) is restricted to b = p^a, s ≥ 2, p | κ.
- They say what is needed: together with F1 they cover every rectangle with both sides ≥ 2 at prime powers with s ≥ 2.
- The (CL) translation with K = max(3, 2C) (C ≥ 2) is right: 2 + Ct ≤ 2C·max(1, t). So is the (F0) one:
  C(1 + t) ≤ 2C·max(1, t).
- At composite b, CL′ says nothing (stated). At s = 1, nothing (stated).

## 4. Tests

Both programs are my own, written from the pinned definitions; I used none of the author's code. Both ran on the M4.
- **`c4m8-ref/lw8.c`**, with these modes:
  - W: Lemma W and W0 on every (x, y);
  - F: Lemma FS on every fibre of every b ≤ 2000, against the formula, with case (ii)'s side claims;
  - L: Lemma LYF on every one-fibre triple and every common y, and Lemma 2C on every triple and every pair of common
    columns, including the pairs (0, δ); triples with span ≤ cap;
  - T: the 0-fibre triples;
  - S: the two-column count.
- **`c4m8-ref/rect8.c`** is my `rect1.c` from the C4-M5 job with the fibres added. It enumerates every maximal (W\*)
  rectangle (closure of window classes, |X| ≥ 2, Y = Y(X)) and checks:
  - W0 (b) on every maximal rectangle;
  - Theorem F1 on every one-fibre rectangle with |Y| ≥ 2, with c = the number of classes of X;
  - the largest rectangles by the number of fibres, with the non-unit/unit split.
- Each program was started through `perl -e 'alarm …; exec …'`, so the recorded PID is the program itself.

**Results of `lw8` (`runB.out`; every set finished; 0 failures of every proved statement):**

| statement | sets | cases | failures | mutant (fails in) |
|---|---|---|---|---|
| Lemma W | (7, 2), (12, 2), (13, 2), pinned (24, 2), pinned (25, 2), (8, 3), (3, 5), (30, 2): every valid (x, y) | up to 23,490,000 per set | 0 | without the κ term: every set (up to 22,707,000) |
| W0: w(x, 0) = κb^(s−1) | the same | — | 0 | — |
| Lemma FS: count | every b ≤ 2000, every κ | 1,005,013 nonempty fibres | 0 | 0-fibre with p^(a−⌊a/3⌋): 320,006; unit fibres at prime powers one class: 47,780 |
| FS (ii): v_p(x) = v, ≤ 3 classes mod p^(a−2v) | prime powers ≤ 2000 | 157 fibres | 0 | — |
| Lemma LYF (incl. the collinear case G ≥ bP) | (7, 2, cap 294), (5, 2, 100), (4, 3, 192), (9, 2, 300), (12, 2, 150), (13, 2, 150), (8, 3, 60), (2, 8, 300), (6, 2, 180), (27, 2, 20), (3, 4, 162) | up to 2,282,054 (triple, y), collinear up to 589,336 | 0 | z′ ≡ 3Qy mod b²B: every set (56 to 25,243) |
| Lemma 2C (spread < 2U, B \| sum, ε ≡ 3Qδ, \|ε\| < 2Pb) | the same | up to 104,509 (triple, pair) | 0 | \|ε\| < Pb: 9 of 11 sets (1 to 221); not at (8, 3), (27, 2) |
| 2C with the columns (0, δ) on one fibre: spread < U and \|ε\| < Pb (my sharpening, §3) | the same | up to 74,354 | 0 | — |
| Lemma 0's premise (H spread < U) | the same | all | 0 | — |

For **Theorem F1** see §5: every one-fibre maximal rectangle in rect8's ranges passes, and I found **no failing
mutant in reach**. The constants are at least 34·b^s, and no rectangle exceeds b^(s+1/3).

**The author's failure of (PT), rechecked** (mode T, every x ≡ 0 mod b′ in the valid range, windows computed directly):

| b (s) | b′ | 0-fibre triples | with \|Y\| = 2 | example | \|Y\|·b^(2/3)/D |
|---|---|---|---|---|---|
| 4 (2) | 2 | 22 | 0 | — | — |
| 8 (2), 8 (3) | 2 | 222, 1,790 | 2, 2 | x = 72, Y = {0, 21} | 4.00 |
| 9 (2) | 3 | 214 | 0 | — | — |
| 16 (2) | 4 | 958 | 0 | — | — |
| 25 (2) | 5 | 2,998 | 5 | x = 1610, Y = {0, 104} | 3.42 |
| 27 (2), 27 (3) | 3 | 6,316, 170,584 | 6, 6 | x = 3459, Y = {0, 364} | 6.00 |
| 32 (2) | 4 | 7,934 | 3 | x = 7504, Y = {0, 683} | 5.04 |
| 64 (2) | 4 | 64,510 | 11 | **x = 13648, Y = {0, 2731}** (the author's example, confirmed) | 8.00 |
| 81 (2) | 9 | 58,318 | 0 | — | — |
| **125 (2)** | 5 | 387,498 | 17 | x = 162750, Y = {0, 13021} | **10.00** |

- The author's values (4, 6, 5.04, 8, 10) are confirmed, including b = 125, which he did not run (his slip 4): I ran it,
  and it gives |Y| = 2 and 10.
- No triple has |Y| > 2. The growth like b^(1/3) is the growth of b^(2/3)/b′ on the b = p^(3c) and p^(3c+2) sequences.
- So (PT) fails for non-class triples in one fibre. **Refutation confirmed.**

**The two-column count, rechecked** (mode S: every pair y < y′, the cyclic window of 2U − 1 residues). Each entry is
max S₂ ÷ b^s, with the true largest |X| for the maximising pair in brackets.

| set | max S₂/b^s (true \|X\|) |
|---|---|
| s = 2, primes | b = 3: 1.333 (2); 5: 1.120 (2); 7: 1.102 (2); 11: 1.074 (2); 13: 1.065 (2); 17: 1.052 (2) |
| s = 2, prime powers | 4: 1.000; 8: 0.875; 9: 2.667 (24) |
| s = 2, composite | 6: 3.333 = 1.010·b^(s+2/3); 10: 1.800; **12: 7.333·b^s = 1,056 = 1.399·b^(s+2/3) (true \|X\| = 11)**; 14: 1.857; 15: 4.667 |
| s = 3 | 3: 1.333; 5: 0.800 |

- Every value equals the author's number.
- At b = 12 the maximising pair is (24, 120).
- So "the two-column count is too weak at composite b" is confirmed.

## 5. Rectangles meeting several fibres, and non-unit fibres (the data that decide what to prove next)

`rect8` (`runA.out`) enumerates every maximal (W\*) rectangle exactly.

**Reach:**
- (s, e) = (1, 1): b = 4 … 32, 36, 40.
- (2, 1): b = 3 … 14.
- (3, 1): b = 3 … 6.
- (4, 1): b = 3, 4.
- (5, 1): b = 3.
- (6, 1), (8, 1): b = 2.

**Not reached:**
- (2, 1) at b = 15 (time limit 500 s) and at b = 16, 17 (hash table full).
- Pinned b = 22 … 26 (memory guard of 2 GB of bitsets).
- So **my enumeration does not reproduce the author's pinned (2, 1) rows** (22, 23, 24: 0.070, 0.057, 0.569·b^s meeting
  ≥ 2 fibres). The other rows agree with mine (below).

**Corollary W0 (b) on every maximal rectangle of these 52 sets:** 0 failures. The mutant "0 ∈ Y(X) ⇔ X in one class mod b"
fails in 30 of the 52 sets (up to 193,774 rectangles).

**Theorem F1** on every one-fibre maximal rectangle with |Y| ≥ 2, with c = the classes of X: 0 failures.

**Rectangles with |X|, |Y| ≥ 2 meeting two or more fibres (the (MF) data).** Largest |X||Y|, ÷ b^s and ÷ b^(s+1/3):

| s | b | largest meeting ≥ 2 fibres ÷ b^s | ÷ b^(s+1/3) | rectangle |
|---|---|---|---|---|
| 1 | 4, 5, 6, 7, 8 | 1.50, **1.60**, 1.33, 1.29, 1.25 | 0.945, 0.936, 0.734, 0.672, 0.625 | b = 5: 2 × 4 and 4 × 2 (3 fibres) |
| 1 | 9 … 19 | ≤ 1.57 (b = 14, 11 × 2) | 0.32 … 0.65 | — |
| 1 | 20 … 40 | ≤ 1.43 (b = 28, 20 × 2) | **0.18 … 0.47, falling**: 0.295 (20), 0.483 (21), 0.292 (22), 0.214 (23), 0.260 (24), 0.274 (25), 0.312 (26), 0.444 (27), 0.471 (28), 0.180 (29), 0.215 (30), 0.267 (31), 0.295 (32), 0.236 (36), 0.190 (40) | — |
| 2 | 3, 4, 5, 6, 7 | 0.444, **0.625**, 0.480, 0.333, 0.490 | 0.308, **0.394**, 0.281, 0.183, 0.256 | b = 4: 2 × 5; b = 7: 2 × 12 |
| 2 | 8, 9, 10, 11, 12, 13, 14 | 0.250, 0.173, 0.160, 0.149, 0.278, 0.213, 0.245 | 0.125, 0.083, 0.074, 0.067, 0.121, 0.091, 0.102 | b = 12: 10 × 4 (2 fibres); b = 14: 24 × 2; b = 13: 2 × 18 |
| 3 | 3, 4, 5, 6 | 0.296, 0.250, 0.192, 0.093 | 0.205, 0.158, 0.112, 0.051 | 2 × 4, 2 × 8, 2 × 12, 2 × 10 |
| 4, 5 | 3 (s = 4, 5), 4 (s = 4) | 0.198, 0.066, 0.063 | 0.137, 0.046, 0.039 | — |
| 6, 8 | 2 | 0.219, 0.055 | 0.174, 0.043 | — |

- **No rectangle meeting several fibres comes near b^(s+1/3).** The largest is 0.945·b^(s+1/3) at b = 4, s = 1 (3 × 2),
  tied with a one-fibre rectangle.
- At s ≥ 2 the largest is 0.394·b^(s+1/3) (b = 4).
- **The ratio to b^(s+1/3) falls with b** at s = 2, from 0.39 at b = 4 to 0.07–0.12 at b = 8 … 14. At s = 1 it is not
  monotone but stays below 0.5 from b = 9 on. It also falls with s at fixed b.
- **No growing family.** Primes, prime powers and composite bases behave alike. The composite b = 12 (10 × 4, 0.121) is
  the largest at s = 2 with |X| ≥ 3.
- My numbers agree with the author's §2 and §5 wherever both exist:
  - 1.60·b^s at (5, 1);
  - 0.63·b^s at (4, 2);
  - ≤ 0.30·b^s at s = 3;
  - 10 × 4 at b = 12, 24 × 2 at b = 14, 8 × 2 at b = 8, 6 × 2 at b = 6, 2 × 12 at b = 7, 2 × 18 at b = 13.
  - Two small differences in ties. At b = 10 my best has |X| = 8 (8 × 2), against the author's "|X| = 2"; the product is
    the same, 16. At b = 12 my 10 × 4 starts at x = 171, against his 145; there are several rectangles of that size.
- At s = 1 the overall maximum lies in one fibre in every set except b = 6 and 20 (two fibres). At b = 4 and 5 it ties
  between one and two fibres. This is the author's statement. At s ≥ 2 the maximum lies in one fibre in every set.

**One fibre of non-units (the (F0) data)** at prime powers, over ALL |Y| (the author's fib2 counted only |Y| = 2):

| (b, s) | largest ÷ b^(s+1/3) | ÷ b^s | rectangle |
|---|---|---|---|
| (4, 2) | **0.473** | **0.75** | 2 × 6, 2 classes |
| (8, 2) | 0.219 | 0.44 | 14 × 2 |
| (9, 2) | **0.427** | **0.89** | 24 × 3, one class (X = 81 + 27·[0, 24)) |
| (3, 2), (5, 2), (7, 2), (11, 2), (13, 2) | 0.462, 0.281, 0.171, 0.060, 0.050 | — | — |
| (3, 3 … 5) | 0.462 at each s | — | 6 × 3, 18 × 3, 54 × 3 |
| (4, 3), (4, 4) | 0.236, 0.236 | — | — |
| (2, 6), (2, 8) | 0.198, 0.198 | — | — |
| s = 1: (8, 1), (27, 1), (32, 1) | 0.875, 0.593, 0.433 | — | 7 × 2 (4 classes), 24 × 2 (4 classes), 22 × 2 (5 classes) |

- So the author's "always ≤ 0.63·b^s at prime powers" (§0 item 1, §4) is right for |Y| = 2 only. Over all |Y|, one-fibre
  non-unit rectangles reach 0.89·b^s (b = 9, s = 2, 24 × 3) and 0.75·b^s (b = 4, s = 2, 2 × 6).
- This is not a finding: all are below 0.48·b^(s+1/3) at s ≥ 2, constant in s at fixed b, and falling in b.
- The non-unit maximum equals the unit-fibre maximum at (5, 2), (8, 2), (9, 2), (3, 3 … 5), (4, 3), (4, 4) and (2, 6), (2, 8).
  It is smaller at the primes 3, 7, 11, 13 (s = 2). It is **larger at (4, 2)**: 0.473 against 0.315.
- The author's "the non-unit fibres add nothing" (§4) names only b = 8, 9, 16, 27, 32, 64, and is consistent with my data
  there. At b = 4, s = 2 the non-unit fibre gives the larger rectangle.

## 6. What the record may state

- **Lemma W** (e = 1, any b, s ≥ 1) is proved: w(x, y) = (κ(x)b^(s−1) + ⌊φ(x, y)⌋) mod B.
- **Corollary W0**, in the form:
  - for every (W\*) rectangle, 0 ∈ Y ⇒ X lies in one fibre;
  - X lies in one fibre ⇔ 0 ∈ Y(X);
  - adding the column 0 to a one-fibre (W\*) rectangle keeps it (W\*).
  - The wording "0 ∈ Y iff X lies in one fibre" holds only for rectangles maximal in Y.
  - The column 0 is a (W\*) column, never an all-pass one (E(0) repeats the digit 0).
- **Lemma FS** is proved, and verified for every fibre of every b ≤ 2000.
- **Theorem F1** is proved: one fibre meeting c classes gives c times the one-class bound.
  - (a) For b = p^a, s ≥ 2.
  - (b) For any base, with exponent s + 1/2.
  - Hence at prime bases (all fibres) and for fibres of units at prime powers, with s ≥ 2:
    |X||Y| < 6|Y| + (102 + 264.6b^(1/3))·b^s, and (CL) with K = 3 for these one-fibre rectangles.
  - Covered: the cube-root rectangles at b = 7, 13 (part (a)); the pinned b = 25 rectangle (part (a), c = 5); the pinned
    b = 24 rectangle only by part (b) (c = 4, exponent s + 1/2).
- **Lemma LYF and Lemma 2C** are proved. With the columns 0 and δ, 2C reduces to LYF and the factor 2 disappears.
- **Theorem CL′** is a correct conditional. (MF) and (F0) are open, as the author states, and well-formed. (NF) is open.

## 7. Not covered; slips; what runs

**Not covered.**
- Proofs of (MF), (F0) and (NF) (not my task).
- The [J] on the slope with the column 0 (§4 of the report): not checked.
- (NF) data (triples meeting two fibres): not rerun.
- My enumeration did not reach (2, 1) at b ≥ 15 or pinned b = 22 … 26 (time limit, hash table, 2-GB memory guard).
- The author's `W3/c4m8/` files: not read.

**Slips.**
1. Waiting. I did not look at the runs repeatedly. Instead I waited for each driver with one blocking
   `ssh … caffeinate -w <driver PID>`, started as a background task of my session. It ran on the M4 with no CPU use
   (caffeinate is not a compute process), and on ivory the ssh client was idle. I looked once at each run's output when
   its driver ended (runB 12:06:18, runA 12:20:39 UTC).
   - Whether a blocking wait counts as the "waiting" the rules forbid is for the director to say.
   - The session harness wrote these two tasks' tiny outputs (one date line each) under /tmp. That is the harness's
     path, not mine, but it is a file under /tmp.
2. My first busy count was in the same call as a file copy. I repeated it in a call of its own before starting.
3. The text extraction of §2 ran `python3 -I -B` on ivory (a file operation), as in my last job. So did some text
   reshaping of outputs for the tables (grep, sed, awk), also file operations.

**What runs.**
- smoke: driver 52789, programs 52790 … 52801, in `smoke.pids`.
- runA: driver 52885, `cc` and the 52 `rect8` runs, in `runA.pids`.
- runB: driver 52886, `cc` and the `lw8` runs, in `runB.pids`.
- Every program was started through `perl -e 'alarm; exec'`, so its recorded PID is the program itself.
- **Nothing of mine runs.** At 12:21:41 UTC, `ps -p` over all 122 recorded PIDs found none.
