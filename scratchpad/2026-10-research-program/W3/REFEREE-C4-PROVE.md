# Referee report on W3/C4-PROVE.md (assignment C4A)

Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] lead from elsewhere.
Evidence: `W3/c4a-ref/`. I wrote none of the text under review and did not edit it.

## State and next step

State at 2026-12-24 07:06 UTC: **complete.** The count run (eventeo PID 53429, started 06:22:02 UTC) ended by itself (marker written 07:02 UTC); outputs copied to `W3/c4a-ref/counts_7_34.txt`, `counts_time.txt` (b = 34 took 1,378 s); hold file `~/research/keep-up.w3-c4a-ref` removed at 07:06 UTC; `ps -u claude` on eventeo shows nothing of mine. An earlier start, PID 52386 at 06:17:51 UTC, ended at once without output (a missing timing tool). Nothing of mine runs on ivory, eventeo or the M4 (the M4 was not used). The author's repairs of 06:31 UTC are confirmed in the last section, which holds the FINAL verdict table.

Next step: none for this report. The table of §1 is the interim one (before the repairs); the final one is at the end.

## 1. Verdicts, statement by statement

| Statement (author's label) | Speaks about the pinned objects exactly? | Verdict |
|---|---|---|
| Lemma 1.1 [P] | yes (order E(y) ++ D(x); window positions L..L+s−1; U/b ≤ x < U; D(x) may be shorter than 2s and empty when lengths differ) | proved as stated |
| "Sizes" [P] (§1) | yes | proved as stated |
| Prop. 2.1 [P] | yes, word model | proved after a repair (R1: empty list) |
| Prop. 2.2 [P] | yes, word model | proved as stated |
| Cor. 2.3 [P] | yes, word model | proved after a remark (R2: one program serves (a) and (b)) |
| §3.1 (a) arithmetic on C4.2's cost formula [P] | the formula is quoted correctly from the notes of C4.2 | proved as stated |
| Prop. 3.1 [P] | yes | proved as stated (one line) |
| Prop. 3.2 [P] | yes (b ≥ 12 needed and used) | proved after a one-line repair (R3: n ≥ b^(L−1)) |
| Cor. 3.3 [P from two leads] | yes | proved, conditional on [L1], [L2], both used within their hypotheses |
| Theorem K [P] | yes, word model; δ = δ₀/2 only for M ≥ b²·4^b, as stated | proved as stated |
| Prop. 4.1 [P] | yes | (a) proved; (b), (c) true by definition (no lower bound for other algorithms; the author says so in §7) |
| Lemma W [P] | yes (top window digit is position L+s−1; first entry of D(x) is the leading digit of the squares) | proved as stated |
| Corollary of Lemma W (W = ⌊B·frac ψ⌋) and the example W(U/3, y) = y² [P] | yes | proved as stated |
| Theorem W′ [P] | yes | proved as stated |
| Prop. W″ [P] (constants 108, 72, s ≥ 6) | yes | proved as stated; constants re-derived, all steps hold |
| Remark (family inside A_b) [P] | yes | proved as stated (sufficient conditions only, as written) |
| Prop. W‴ [P] (constants 108, 72, s ≥ 8) | yes | proved as stated; constants re-derived; s ≥ 8 is only needed for I ≥ 1 |
| §5 R1, R2 [P] marks | the congruence of R2 yes; the cell counts are model counts | label defect (D5), no false statement |
| [C] Q, Z table, b = 7..40 | — | reproduced exactly for b = 7..34 by an independent program (see §3) |
| [C] Lemma W exhaustive b ≤ 34, window identity, exhibits | — | not re-run as such; Lemma W tested at 26 other bases, the seven exhibit rectangles' hypotheses re-checked exactly (§3) |

No [P] statement is false. No [J] is used inside a [P] proof (§6 below).

## 2. Defects, in reading order

**D1 (Prop. 2.1, §2; also §0 item 2).** *Place:* "at cost c₁·b^(k₁)·(1 + |X|·|Y|)". *Why:* if one list is empty
and the other has M entries, |X|·|Y| = 0 but a program that "tests every pair" with an outer loop over the
non-empty list, or that copies the input away from the output cells (the pinned output occupies cells 0, 1, 2, …,
where the input lies), spends about M. The same "+M" is missing from "poly(b)·(1 + min(|X|·|Y|, 2^b·M + Q))" in
§0 item 2. *Reach:* none downstream (Cor. 2.3 uses M ≤ M^(2−δ)). *Repair:* add "+ M" to the bound, or test
|X| = 0 or |Y| = 0 first (the address of |Y| is 2 + |X|, no need to read X) and halt with cell 0 set to 0.

**D2 (Cor. 2.3).** *Place:* "the pinned bound (with that δ and a suitable k, C) holds on every input that
satisfies one of (a), (b)". *Why:* conj4 needs ONE program; (a) is met by the trivial join, (b) by the mask join,
and the program cannot test (a) in advance (it contains Z). *Reach:* none, because the mask join alone serves
both: K ≤ |X| gives K·|Y| ≤ |X|·|Y| and Q ≤ |X|·|Y|, so its cost is ≤ c₂·b^(k₂)·(1 + M + |X|·|Y|) always.
*Repair:* say "the mask join of Prop. 2.2 meets the bound on every input with (a) or (b)", with that sentence.

**D3 (Prop. 3.2, proof, first line).** *Place:* "n ≥ b^(L−1), so len(n²) ≥ 2L − 1 …". *Why:* not justified;
the hypothesis is n ∈ A b, which by itself only gives n < b^L. *Repair:* if n < b^(L−1) then
λ(n) ≤ (2L − 2) + (3L − 3) = 5L − 5 < 5L − 3 ≤ b, so n ∉ A b. (Also: the pair (x, y) = (⌊n/B⌋, n mod B) is then
a valid input pair, which the statement uses tacitly.)

**D4 (§3.1 (b), an [L] passage, not a [P]).** *Place:* "a list X far thinner than U^(1−ε) is outside it".
*Why:* the notes of C4.2 (`contrib/lumen/window-list/NOTES.md`, lines 20–27 of the public working copy) assume only
M = max(|X|, |Y|) ≥ B^(19/20) and say explicitly "one can have holes anywhere, or one very short list". A thin X
with a long Y is inside C4.2. *Repair:* "inputs with both lists shorter than B^(19/20) are outside it".

**D5 (§5, R1 and R2 carry [P] marks).** *Why:* R1's "on average U/B = b^e prefixes share a full window value",
"their number per suffix is about √(U·b^w·d)" and R2's "visits about (b − |F|)^(s/2) cells", "half of the exponent
is saved" are model or order-of-magnitude statements (R2 says so itself: "the count is from the uniform model").
Only R2's congruence n³ ≡ n₀³ + 3n₀²·B·b^t·x″ (mod N) is proved (I checked: (B·b^t)² = b^(2s+2t) and
2s + 2t ≥ 3s + e). *Repair:* put [P] on the congruence only, [J] on the rest.

**D6 (§4.2 "What this gives", unlabelled).** *Place:* "its sublists cover all of regime (iii)". *Why:* regime
(iii) is b^(k′/δ) < M < 2^(b/(1−δ)); the family has ⌊b^(s/2−2)/108⌋ entries per side, and b^(s/2−2) ≥ 2^(b/(1−δ))
holds only for large b (s/2 ≈ b/20, so roughly ln b ≥ 20·ln 2/(1 − δ) + o(1), b ≳ e^(14/(1−δ))); moreover only
the alive entries of one residue class enter the exhibits, whose number is not bounded below (the author says so
in §4.3). *Repair:* "for b large enough, the rectangle has room for lists of every size in regime (iii); whether
enough alive entries remain is the open [J] of §4.3".

**D7 (minor wording).** (a) §3.2 after Cor. 3.3: "4s forced end digits" — up to 4s (the two `commonTop` parts
may be shorter than s, or empty). (b) Remark: "r₁ + r₂ ∈ R_b" means (r₁ + r₂) mod (b − 1) ∈ R_b. (c) §4.3:
"I, J as large as the hypotheses allow": for the three κ = 1 rectangles (b = 97, 98, 128) one more suffix y₁ + 1
still satisfies ψ(x₁, y₁ + 1) < k + (a + 1)/b (my `exhibit_hyp.txt`), so J is not maximal there; harmless.

No defect found in Lemma 1.1, Prop. 2.2, Prop. 3.1, Cor. 3.3, Theorem K, Prop. 4.1, Lemma W and its corollary,
Theorem W′, Prop. W″, the Remark, Prop. W‴, or the arithmetic of §3.1 (a).

## 3. What I checked, line by line (the [P] statements that carry weight)

**Lemma 1.1.** (a) n ≡ y (mod B) and `dig b m i` depends on m mod b^(i+1), b^(i+1) | B for i < s: the low parts
are those of y², y³. Order in `forcedDigits`: low(n²) ++ low(n³) ++ top(squares) ++ top(cubes) = E(y) ++ D(x).
`Nodup` of a concatenation ⟺ (iii). (b) window ⟺ digits of W. (c) `rootBound b 2 3 = (b−2)/5 + 1 = (b+3)/5` for
b ≥ 2 (Nat division); len is monotone so the length clause is an interval; B ≡ 1 (mod b − 1). For b ≤ 6 (s = 0)
everything degenerates correctly (E = D = window = [], R_2 = {0}). [C] my transcription agrees with the author's
`pinned.py` and with my own decomposition (i)–(iv) on all 6,545 valid pairs of b = 2..14 (`compare_2_14.txt`).

**Prop. 2.2 / Cor. 2.3.** Range of x for (i): xB + y < n_hi ⟺ x < ⌈(n_hi − y)/B⌉, and likewise for n_lo: correct.
Every pair for which W is computed has (i) (range), (ii) (class residue), (iii) (alive, masks disjoint): exactly
the Q pairs. Cor. 2.3 (b): K·|Y| ≤ (b − 1)·2^b·M ≤ (b − 1)·M^(2−δ) when 2^b ≤ M^(1−δ). The closing dichotomy
follows: failure needs ¬(a), hence M > b^(k′/δ), and ¬(b).

**Prop. 3.2.** With D3 repaired, every step holds: the top parts are the top c ≤ s digits of n² (positions
≥ 2L − 1 − s ≥ s, so disjoint from the low positions) and of n³ (positions ≥ 3L − 2 − s ≥ 2L exactly when
L − s ≥ 2, i.e. L ≥ 3, i.e. b ≥ 12); positions are distinct, so the forced list is a sub-multiset of
`cubeExterior`; the window positions L..L+s−1 lie in [L, 2L). [C] `MiddleUsesLeftover` holds for no n ∈ A_b at
b = 12..34 (my `ref_count`, column MUL), so the implication is only vacuously tested there; I tested the two
structural facts the proof rests on instead: forced list ⊆ exterior as multisets and window = first s entries of
`cubeMiddle`, on 2,000 random n with λ(n) = b at each of 20 bases from 8 to 200: no exception
(`prop32_struct.txt`).

**Cor. 3.3.** Each n ∈ A_b with `MiddleUsesLeftover` gives a distinct passing pair, so Z_b ≥ #{…} ≥
e^(−0.85b)·|A_b| ≥ e^(−0.85b)·b^(L−2). M < U = b^(s+e), M^(2−δ) < b^(L+e−δ(s+e)). s + e = ⌈L/2⌉ ≥ (b − 1)/10
(as L ≥ (b − 1)/5). For ln b ≥ 9/δ: ln b·(δ(b−1)/10 − 3) ≥ 0.9(b − 1) − 27/δ (the bracket is positive since
b ≥ 18 + 540/δ > 1 + 30/δ), and 0.05b ≥ 0.9 + 27/δ ⟺ b ≥ 18 + 540/δ, which e^(9/δ) exceeds for δ ≤ 1
(e^(9t) ≥ 18 + 540t at t = 1 and in derivative). Z_b ≥ M^(2−δ) ≥ 1, then Prop. 3.1. Correct. (δ ≤ 1 is no loss:
a conj4 program with δ > 1 also satisfies it with δ = 1.)
*Leads.* [L1]: `PUBLIC/README.md`, section "Conjecture 3": proved in Lean elsewhere (zeolite311, commit 389b0ab),
audited here, "its statement is identical to the pinned text" (`Z3/AUDIT-LEAN.md`), for b ∈ ℬ beyond an
ineffective threshold. Used with b ∈ ℬ, b ≥ B₀: within its hypotheses. [L2]: `W2/C24-ASSESSMENT.md` Lemma 3: for
admissible b ≥ 128, |A_b| ≥ b^(L−2). Every b ∈ ℬ is admissible (2^k mod 5 = 1 iff 4 | k; 2^k ≡ 0 mod 4 for
k ≥ 2), and the corollary assumes b ≥ 128: within its hypotheses.

**Theorem K.** Classes partition the alive prefixes; Σ_c |A_c|^(2−δ₀) ≤ (Σ_c |A_c|)^(2−δ₀) ≤ M^(2−δ₀)
(2 − δ₀ ≥ 1). Queries: at most |Y|·K, each c·b^(k₀)·(1 + |A_c|^(1−δ₀) + out); Σ_c |A_c|^(1−δ₀) ≤
K^(δ₀)·|X|^(1−δ₀) (concavity of t^(1−δ₀), K terms); K ≤ K^(δ₀)·|X|^(1−δ₀) since K ≤ |X|; K ≤ (b − 1)·2^b ≤ b·2^b.
So |Y|·(K + Σ_c|A_c|^(1−δ₀)) ≤ 2·(b·2^b)^(δ₀)·M^(2−δ₀). The answers are exactly the passing pairs by Lemma 1.1
(F = H_c ∪ G(y) is the full set of forced digits). My arithmetic for the last line: (b·2^b)^(δ₀) ≤ M^(δ₀/2) ⟺
b·2^b ≤ M^(1/2) ⟺ M ≥ b²·4^b; then (b·2^b)^(δ₀)·M^(2−δ₀) ≤ M^(2−δ₀/2): δ = δ₀/2 on those inputs, as claimed.
Note (not a defect; the text says "on every input with M ≥ b²·4^b"): Theorem K and Cor. 2.3 together still leave
the inputs with b^(k′/δ) < M < b²·4^b and many forced-compatible pairs; Theorem K does not reduce conj4 as a whole
to WQ.

**Lemma W.** (W2) puts both squares in [a·b^(ℓ−1), (a+1)·b^(ℓ−1)), ℓ = 2L − κ: equal length, leading digit a,
so `commonTop` of the squares starts with a (cap s ≥ 1). b^h | x gives b^(2h) | x², 2h ≥ s + e, U | x², so
N = U·B² divides x³B³ and 3x²yB²; n³ ≡ N·ψ (mod N); digit L+s−1 of n³ is ⌊b·frac ψ⌋ = a by (W3). Correct. The
corollary: ⌊n³/b^L⌋ = qB + ⌊r/b^L⌋ since b^L | qN. Correct. Example x = U/3: b^h | b^(s+e−1)·(b/3) needs
s + e − 1 ≥ ⌈(s+e)/2⌉, true for s + e ≥ 2; y² < B forces y³ < B^(3/2) ≤ U·B and frac ψ = ψ < 1. Correct.

**Theorem W′.** (W2) at the two ends gives it in between (both squares increase with x); ψ is nondecreasing in
each variable for x, y ≥ 0; k + a/b ≤ ψ < k + (a+1)/b ≤ k + 1 gives ⌊ψ⌋ = k and (W3). Sublists of a valid input
are valid. Correct.

**Prop. W″, my re-derivation.** (1) κ = 0: (W2) ⟸ U√(a/b) ≤ x, x + 1 ≤ U√((a+1)/b) (since xB + B − 1 < (x+1)B);
interval length U/(√b(√(a+1)+√a)) − 1 ≥ U/(2b) − 1 because √(a+1) + √a ≤ 2√b; x₀ < U√(a/b) + b^h, so
x₀ + i·b^h is admitted when (i+1)·b^h ≤ U/(2b) − 1, i.e. i ≤ b^(g−1)/2 − 1 − b^(−h): the author's
i ≤ b^(g−1)/2 − 2 is inside. (2) Step: 3x(2y+1)B/N < 3(2y+1)/B and (3y²+3y+1)/N ≤ 3(y+1)/B², sum ≤ 6(y+1)/B.
Increase: ≥ 3(x₀/U)(y² − y′²)/B with x₀/U ≥ 1/√b. (3) y_t² − y_s² ≥ 4b^(s+1/2) − (b^(s/2)+1)² ≥ 2b^(s+1/2);
increase ≥ 6; y_t + 1 ≤ 3b^(s/2+1/4), step ≤ 18·b^(1/4−s/2) ≤ 1/(4b) ⟺ b^(s/2−5/4) ≥ 72 (57^(1.75) ≈ 1,180).
A sequence with steps ≤ 1/(4b) cannot jump a closed interval of length 1/(4b): y₀, k exist. (4) All y occurring
are ≤ y_t + J < 3b^(s/2+1/4); (J − 1)·18·b^(1/4−s/2) < (b^(s/2−5/4)/72)·18·b^(1/4−s/2) = 1/(4b); x-shift
3iy²/(b^g·B) ≤ 27i·b^(1/2−g) < (b^(g−3/2)/108)·27·b^(1/2−g) = 1/(4b); I − 1 ≤ b^(g−1)/2 − 2 for g ≥ 3. Total
ψ(x₁, y₁) < k + (a + 1/2)/b + 2/(4b) = k + (a+1)/b. All constants confirmed; nothing is tight in a way that
breaks. "Both at least ⌊b^(s/2−2)/108⌋": g ≥ (s − 1)/2.
**Prop. W‴** likewise: (W2) interval [U√a/b, U√(a+1)/b − 1], length ≥ U/(2b^(3/2)) − 1, inside [U/b, U/√b];
x₀/U ≥ 1/b; y_t² − y_s² ≥ 2b^(s+1); step ≤ 18·b^(1/2−s/2) ≤ 1/(4b) ⟺ b^(s/2−3/2) ≥ 72 (already true at s = 6,
b ≥ 57); J and I bounds give < 1/(4b) each with exponents 1/2 − s/2 and 1 − g. The hypothesis s ≥ 8 is used
only to make I = ⌊b^(g−2)/108⌋ ≥ 1 (at s = 6, 7 the bases are < 108 and g = 3: I = 0, my runs at b = 57, 62, 67
show exactly that); with g = 4 it holds from b ≥ 77 on.
**Remark.** κ = 0: n ≥ b^L·√(a/b) and n < b^L·√((a+1)/b); λ = 5L when a³ ≥ b, 5L − 1 when (a+1)³ ≤ b
(and n³ ≥ b^(3L−3/2) > b^(3L−2)); κ = 1: n ∈ [√a, √(a+1))·b^(L−1), λ = 5L − 2 or 5L − 3. With
L = b/5, (b+1)/5, (b+2)/5, (b+3)/5 for b ≡ 0, 4, 3, 2 (mod 5), λ = b in the four stated cases. Correct; the
conditions are sufficient, not necessary (my runs find a further a in each of b = 59, 77, 79, 82, 97, 99, 197, 199
whose rectangle near x₀ still has λ = b; not claimed otherwise by the author).

**[C] my tests of W″/W‴ and the Remark** (`w_sizes.py`, ivory, under a second per base; output `w_sizes.txt`):
for every a ∈ {1, …, b − 1}, I build x₀, find y₀ and k by bisection on ψ(x₀, ·) inside [y_s, y_t], take I, J from
the propositions' formulas (exact floors), and check the hypotheses of Theorem W′ exactly in integers, then
`commonTop`, the cube digit L+s−1 and `JoinPasses` (my transcription) at the four corners. κ = 0 at
b = 57..66 (the smallest admitted sizes, s = 6, both e), 70, 75, 79, 80, 99, 100, 128, 150, 199, 200, 256;
κ = 1 at b = 77..86 (smallest admitted, s = 8, both e), 97, 98, 100, 128, 150, 197, 198, 256: every a passes, no
exception. The Remark: λ = b at all four corners for every admitted a in each residue class (b ≡ 0: 60, 65,
70, 75, 80, 100, 150, 200; b ≡ 4: 59, 64, 79, 99, 199; b ≡ 3 (κ = 1): 78, 83, 98, 128, 198; b ≡ 2 (κ = 1): 77,
82, 97, 197): 0 violations.

**[C] Lemma W and its corollary at other bases** (`lemma_w_ref.py`, ivory, seconds; `lemma_w_ref.txt`): at
26 bases (12, 20, 30, 35..45, 50, 55, 60, 64, 70, 80, 97, 100, 128, 150, 200, 256), 200 random multiples x of
b^h each, a and κ read off (xB)², (W2) tested exactly, 10 random suffixes plus up to 10 suffixes aimed at (W3) by
bisection: 103,913 pairs; the corollary W = ⌊B·frac ψ⌋ held on all; 3,305 pairs satisfied (W2) and (W3), and on
all of them `commonTop` starts with a, the cube digit L+s−1 is a, and `JoinPasses` is false. This covers bases
35..256, which the author's exhaustive run (7..34) did not.

**[C] the author's seven exhibit rectangles** (`exhibit_hyp.py`, ivory, seconds; `exhibit_hyp.txt`): with x₀, y₀,
a, the step b^h and I × J copied from §4.3 (k = 0), the hypotheses of Theorem W′ hold exactly at all seven
(b = 64, 80, 100, 120, 97, 98, 128); I is maximal at all seven, J at the four κ = 0 ones (D7 (c)); 2,000 random
pairs of each rectangle: `JoinPasses` false on all, λ(n) = b on all.

**[C] Exact counts (complete lists).** `ref_count.c` (my program, unsigned 128-bit, compiled on eventeo with cc -O2, run there at nice 19; output `W3/c4a-ref/counts_7_34.txt`, every base 7..34): the numbers |A_b|, Q, the columns low 1..low (s−1) and Z agree exactly with the author's table at every base it lists in this range (8, 9, 10, 12, 13, 14, 17, 18, 20, 22, 24, 25, 28, 29, 30, 32, 33, 34; at b = 34: |A_b| = 873,354,282, Q = 95,758,887, Z = 26,972,781); the bases 7, 11, 15, 16, 19, 21, 23, 26, 27, 31 give |A_b| = Q = Z = 0, as the author says; disagreements: none. Prop. 3.2's column MUL is 0 at every base (vacuous test, see above).

## 4. The word model (task 4)

None of Prop. 2.1, Prop. 2.2, Theorem K is a statement about `RAM.RunsWithin`; the author says so (§1 "Cost
convention", §6, §7). What a pinned statement would need, in each case:
1. A fixed `RAM.Program` (instruction list) uniform in b, reading the layout `b, |X|, X…, |Y|, Y…`; first copying
   the input out of cells 0, 1, 2, … (the output must end there: count in cell 0, pairs in cells 1..2Z), at cost
   O((|X| + |Y|)·b·log b).
2. Set operations by arithmetic only: `Machine.lean` has add, sub, mul, div, mod, load, store, jz, jmp — no AND,
   OR or shift. Masks of b bits need O(b) instructions per AND (div/mod by 2 per bit) or a b-cell array per set:
   poly(b), not hidden.
3. Sorting (Prop. 2.2, Theorem K): an iterative merge sort; M·log M comparisons of keys of O(b log b) bits, each
   O(b log b) cost plus addresses of O(log M + log b) bits; log M ≤ L·log b: poly(b)·M. Binary searches likewise.
4. Each per-pair test (Lemma 1.1): integers below b^(3L+3), O(b log b) bits; n_lo, n_hi by bisection with
   O(L log b) length evaluations: poly(b) once per input.
5. For Theorem K: the WQ algorithm itself as a RAM subroutine with a pinned cost bound, and the composition (a
   fixed program has no call instruction; inline it with return addresses kept in cells and a jump table).
   The hypothesis would have to be restated with logarithmic cost.
Exponential costs: the only one is K ≤ (b − 1)·2^b, the number of mask classes, and it is explicit in every bound
(K·|Y| in Prop. 2.2, (b·2^b)^(δ₀) in Theorem K). Classes are formed by sorting, not by a table of 2^b cells, so no
2^b-sized table or initialisation is hidden. I found no other cost that is not polynomial in b.

## 5. Corollary 3.3's two leads (task 5)

See §3 "Cor. 3.3": [L1] is the pinned `conj3` itself (audited Lean proof elsewhere, statement identical), used
for b ∈ ℬ, b ≥ B₀; [L2] is Lemma 3 (b) of `W2/C24-ASSESSMENT.md`, stated for admissible b ≥ 128 and used for
b ∈ ℬ (admissible) with b ≥ 128. Both within their hypotheses. I read the statements, not the proofs (as briefed).

## 6. Where a [J] enters a [P]

Nowhere in a proof. Places where [J] and [P] sit side by side, correctly separated by the author: §0 item 3
(the factor e^(0.051b) is the model's), §3.1 (a) (the [P] covers the arithmetic only), §3.2 after Cor. 3.3
(marked [J]), §4.3 (marked [J]). The [P] marks of §5 R1/R2 cover model counts (D5).

## 7. What my computations share with the author's

- `ref_pinned.py` (my transcription) was written from the Lean text only, before I opened `W3/c4a/pinned.py`; I
  then imported the author's module only to compare outputs (`compare_small.py`).
- `ref_count.c` was written from the Lean text; I did not open `W3/c4a/count_small.c`. It shares one fact with
  the author's Lemma 1.1 (c): the length clause of `A b` is an interval because len is monotone; it does not use
  the decomposition (i)–(iv): forced digits and window are read off n², n³ and the `commonTop` of the ends.
- My decomposition (i)–(iv) in `compare_small.py` was written from the report's statement of Lemma 1.1 (that is
  what is being tested), not from the author's code.
- `w_sizes.py`, `lemma_w_ref.py`, `prop32_struct.py` are mine; `exhibit_hyp.py` takes the seven rectangles'
  numbers from the report's §4.3 table (that is what it checks).

## 8. Not covered

- The author's exhaustive Lemma W run for b = 7..34 and the count "3,889 pairs removed by the window alone"; the
  window identity run at b = 60..300; the exhibits' Q columns and alive shares (§4.3); the counts for b = 35..40
  (b = 37, 38, 40 need about 10^10 to 10^11 steps of my program).
- C4.2's argument (taken by the author as [L]; I only checked that its cost formula is quoted correctly).
- The proofs behind [L1], [L2] (statements read only).
- §5 as a whole ([J]); the numbers 0.094, 0.045 of §4.3.

## 9. Confirmation of the repairs (author's changes of 2026-12-24 06:31 UTC, read at the listed places)

| Defect | Place in `W3/C4-PROVE.md` (578 lines) | Finding |
|---|---|---|
| D1 | §0 item 2 (l. 52), Prop. 2.1 (l. 121–125) | repaired as proposed: "+ M" added to both; Prop. 2.1 now states δ ≤ 1 and C = 2c₁ (correct: c₁b^(k₁)(1 + M + \|X\|\|Y\|) ≤ 2c₁b^(k₁+k′)(1 + M^(2−δ) + Z) under (a)). |
| D2 | Cor. 2.3 (l. 143–156) | repaired as proposed, with a proof: cost ≤ c₂b^(k₂)(1 + M + 2\|X\|\|Y\|) ≤ 4c₂b^(k₂+k′)(1 + M^(2−δ) + Z) on (a); (b) as before. Checked: correct. |
| D3 | Prop. 3.2 (l. 193–198) | repaired as proposed (λ ≤ 5L − 5 < b), and the validity of the pair (x, y) is now stated. Correct. |
| D4 | §3.1 (b) (l. 180–183) | repaired as proposed: "both lists shorter than B^(19/20) are outside it", with the quotation from C4.2's notes. Correct. |
| D5 | §5.1 R1 (l. 503), R2 (l. 508) | repaired as proposed: R1 [J]; R2 [P] on the congruence only, [J] on the rest. |
| D6 | §4.2 "What this gives" (l. 433–438) | repaired differently and correct: the claim is now the new [P] sentence below plus a [J] on the alive entries. |
| D7 (a), (b), (c) | l. 221 "up to 4s"; l. 413 "(r₁ + r₂) mod (b − 1) ∈ R_b"; §4.3 l. 443–447 (how J and I are chosen, J not maximal at κ = 1, as found) | repaired as proposed. |
| Remarks on Theorem K and Prop. 4.1 | §0 item 3 (l. 61–63), §3.4 (l. 292–294), §4.1 (l. 331–333) | taken in; the sentences say exactly what I said; nothing new claimed. |

**The new [P] sentence (l. 433–436).** "Where ⌊b^(s/2−2)/108⌋ ≥ 2^(b/(1−δ)), the κ = 0 rectangle has room for
lists of every size in regime (iii); as s/2 − 2 ≥ (b − 46)/20, that inequality holds for all large b (an estimate
of the threshold: ln b ≈ 20·ln 2/(1 − δ), b ≈ e^(14/(1−δ))), and at no base of the exhibits." Checked:
(1) W″ gives I, J ≥ ⌊b^(s/2−2)/108⌋ for s ≥ 6, and any initial segments of the progressions X, Y are valid inputs
on which `joinOutput` is empty (Theorem W′), so every M up to that number is realised: correct. (2) s ≥ (b − 6)/10
gives s/2 − 2 ≥ (b − 46)/20: correct. (3) b^((b−46)/20)/108 ≥ 2^(b/(1−δ)) for all large b: correct (the left side
grows like e^(b ln b/20)). (4) The threshold is labelled an estimate (it drops the −46 and the 108); it is one,
and nothing rests on it. (5) At b ≤ 128, s ≤ 13: b^(4.5)/108 < 2^25 < 2^128 ≤ 2^(b/(1−δ)): "at no base of the
exhibits" is correct. Small precision: the sentence needs s ≥ 6 (W″'s hypothesis), implied for large b. Also the
κ = 0 family lies in A_b only for b ≡ 0, 4 (mod 5) (the Remark); the sentence speaks of room in the rectangle, not
of (i), so it is correct as written. **No new defect.**

## 10. FINAL verdict table (after the repairs)

| Statement | Verdict |
|---|---|
| Lemma 1.1 [P] | proved as stated; matches the pinned objects exactly |
| Sizes (§1) [P] | proved |
| Prop. 2.1 [P] (with + M, δ ≤ 1) | proved |
| Prop. 2.2 [P] | proved |
| Cor. 2.3 [P] (one program, the mask join) | proved |
| §3.1 (a) arithmetic on C4.2's cost formula [P] | proved (formula quoted correctly) |
| Prop. 3.1 [P] | proved |
| Prop. 3.2 [P] | proved |
| Cor. 3.3 [P from L1, L2] | proved, conditional on [L1] (pinned conj3, proved and audited elsewhere) and [L2] (W2 Lemma 3), both used within their hypotheses |
| Theorem K [P] | proved; δ = δ₀/2 on inputs with M ≥ b²·4^b, as stated; not a reduction of conj4 as a whole (now said in the text) |
| Prop. 4.1 [P] | (a) proved; (b), (c) by definition, now said in the text |
| Lemma W, its corollary, the example W(U/3, y) = y² [P] | proved |
| Theorem W′ [P] | proved |
| Prop. W″ [P] | proved; constants re-derived; [C] tested at every a at the smallest admitted sizes and 13 more bases |
| Remark (family inside A_b) [P] | proved; [C] tested in all four residue classes |
| Prop. W‴ [P] | proved; constants re-derived; [C] tested likewise |
| §4.2 new sentence on room in regime (iii) [P] | proved |
| §5.1 R2 congruence [P] | proved |
| [C] Q, Z, low-w columns, \|A_b\| | reproduced exactly for every b = 7..34 by an independent program; b = 37, 38, 40 counted by the author's program only |
| [C] Lemma W b ≤ 34, window identity, exhibits | not re-run as such; Lemma W and the corollary tested at 26 further bases (12..256), the seven exhibit rectangles' hypotheses re-checked exactly |

Nothing in the report claims conjecture 4, and nothing should be recorded as such. The verdicts are mine alone
(one referee).
