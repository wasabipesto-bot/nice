# Referee report on W3/C4-M5.md (e = 1: Lemma L4, Lemma TT, Corollary L4p, the chain inside one residue class)

Brief: `W3/BRIEF-C4M5-REF.md`. Files: `W3/c4m5-ref/` (M4 folder `w3-c4m-ref/m5`). Started 2026-12-25 04:51 UTC (`date -u`).
Nothing was computed on ivory.

## 0. What I read

`W3/C4-M5.md`: **read whole** (lines 1–208: State, Running processes, §0–§6). `W3/BRIEF-C4M5-REF.md`: read whole. The
author's files in `W3/c4m5/`: **not read**; none of the author's code used.

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| Lemma L4 (any e) | proved as stated | integrality of cᵢ (product of the three differences not involving i), the third divided difference, the strict bound from one half-open interval, B² \| z; at e = 0 the conclusion is only z = 0 (b⁰ \| V/δ is empty); at e = 2 it gives b² \| V/δ when M₊b² ≤ B |
| Lemma TT | proved as stated; now tested | y cancels exactly; bound (Q₂P₁ + Q₁P₂)b^e/d; conclusion b^e \| (Q₁Q₂/d)(S₁ − S₂) |
| Corollary L4p | proved as stated | "pairwise incongruent mod p" is exactly what makes p ∤ V; empty for p = 2, 3 (four classes cannot exist), content only for p ≥ 5 |
| LY0c | proved as stated (the count is an upper bound: "≤") | Lemma LY with Q = b²Q_t, U = bB, z′ = bz″ |
| AFc | proved as stated | — |
| Lemma Kc | proved as stated | lifts in one class are ≡ mod b, so b \| Λ; the rest is Lemma K of C4-M2 with 3bQ_t |
| LTc | proved as stated, **but not sharp: it holds with √3·M_t + 1 (M_t + 1 if 3 ∤ b), no power of b** (defect 1) | the stated b^(1/3) is an artefact of adding (i) and (ii); (i) alone with δ ≥ a gives more |
| Theorem C1 | proved as stated | uses LY0c, Kc, LTc only; "X in one class" (and (W\*)) is the only hypothesis; with the sharper LTc, C′ = max(6, C) |
| Theorem KPc and its Corollary | proved, after a wording repair of the Corollary (defect 2) | constant √3 + 2ρp²/(p² − 1)·b + ρp/(p − 1) ≤ 10.67b + 9.74; the chain "2\|Y\| + 2(10.67b + 9.74)b^s ≤ (21.4b + 19.5)b^s" drops 2\|Y\| |
| [C] data | confirmed where rerun (§3) | — |

## 2. The proofs, step by step

- **Lemma L4.** For i fixed, the three factors of V that involve i are ±∏_{j≠i}(xᵢ − x_j), so cᵢ = ± (product of the
  three differences not involving i) ∈ ℤ and δ | cᵢ. Σᵢ f(xᵢ)/∏_{j≠i}(xᵢ − x_j) is the third divided difference (1 for
  x³, 0 for 1, x, x²), so Σcᵢxᵢ^k = V·[k = 3] for k ≤ 3, and Σc′ᵢT(xᵢ, y) = B²V/δ (T = B²x³ + 3Bx²y + 3xy² at every e) ✓;
  H ≡ T (mod N) gives z ≡ B²V/δ ✓. Σc′ᵢ = 0, so z = Σc′ᵢ(Hᵢ − λ) with Hᵢ − λ ∈ [0, U): positive part in [0, M₊U), negative
  part in (−M₊U, 0] (the negative mass equals M₊), |z| < M₊U ✓. N = B²b^e gives B² | z ✓; M₊b^e ≤ B gives |z| < B², so
  z = 0 and b^e | V/δ ✓. M₊ ≤ (Σ|c′ᵢ|)/2 ≤ 2w³ ✓. Progression: c′ = (−1, 3, −3, 1), V/δ = 6h³ ✓. Only equal windows of the
  four prefixes at one y are used.
- **Lemma TT.** z′ᵢ ≡ BQᵢSᵢ + 3Qᵢy (mod U) (Lemma LY, any e); (Q₂/d)z′₁ − (Q₁/d)z′₂ ≡ B(Q₁Q₂/d)(S₁ − S₂): y cancels ✓;
  |z′ᵢ| < Pᵢb^e gives the bound ✓; the left side ≡ 0 (mod B) since B | U ✓; if the bound is ≤ B it is 0 and
  b^e | (Q₁Q₂/d)(S₁ − S₂) ✓. Translated triples: d = Q, S₁ − S₂ = 3t, bound 2Pb^e ✓.
- **Corollary L4p.** Four pairwise incongruent prefixes mod p: p ∤ V; M₊b ≤ B would give b | V/δ | V: impossible; so
  2w³b ≥ M₊b > B ✓. For p = 2 and 3 the conclusion "at most 3 classes mod p" holds trivially; for p^k ∥ b only classes mod
  p are controlled. (Since b | V/δ is what L4 gives, the corollary could be stated with all primes of b at once: four
  prefixes in a short window cannot have all six differences prime to any one p | b.)
- **LY0c / AFc.** x = r + bt; the x-data of a class triple are Q = b²Q_t, P unchanged; Lemma LY at e = 1 (U = bB):
  z′ ≡ b²(BQ_tS + 3Q_ty) (mod bB), so b | z′, z″ = z′/b has |z″| < P and z″ ≡ 3bQ_ty (mod B) ✓; y runs over every
  residue mod B, so the count of LY0 applies with 3bQ_t ✓ (an upper bound for the union, as in my defect 1 on C4-M).
  g_c ≥ P forces z″ = 0: collinear, and y ∈ (B/g_c)ℤ ✓.
- **Lemma Kc.** Lemma AB with content bh, R = P ✓; T(x, y) − T(x′, y) = (x − x′)(n² + nn′ + n′²) and b | N give lifts ≡
  (mod b) in one class, so b | Λα, b | ΛP, b | Λ ✓; the cubic term b³h³B²t³ ≡ 0 (mod bB²) ✓; dividing by b and the
  E-argument of Lemma K ✓; ñ² ≡ 2x₁By + y², ñ ≡ y (mod B) ✓; y = (B/g_c)z gives the formula with c = 2x₁ + bhK ✓.
  |Λ̃| < B/P gives |ν| < g_c²/(PB) ✓. The c-independence remark of my report on C4-M2 applies unchanged.
- **LTc and defect 1.** No carry: bB² | 3dñ² + 3d²Bñ (b | d kills d³B²) ✓. At p | b: a₁ = t + δ + 2η, a₂ = t + 2δ + n + η;
  (i) a₁ ≥ 2n + a and (ii) a₂ ≥ 2n + a hold in both cases (a₁ ≠ a₂: min ≥ 2n + a; a₁ = a₂: η = δ + n, a₁ = t + 3δ + 2n,
  δ ≥ a) ✓. The report adds (i) + (ii): δ + η ≥ n + 2a/3 − 2t/3, whence b^(1/3). **But (i) alone, with δ ≥ a (all
  differences in one class are multiples of b), gives δ + η = (δ + 2η)/2 + δ/2 ≥ (2n + a − t)/2 + a/2 = n + a − t/2.**
  Over p | b: M(X′)·G ≥ B·b·3^(−1/2) (B·b if 3 ∤ b), and |Y| ≤ B/G + 1 ≤ √3·M(X′)/b + 1 = √3·M_t + 1 (M_t + 1 if
  3 ∤ b). So LTc holds with no power of b. Consequences: in Theorem C1, C′ = max(6, C); the report's sentences "LTc …
  this is where the exponent 1/3 comes from" (§0 item 4) and "the 1/3 enters only through LTc" (§5) are wrong: LTc
  contributes no power of b, and if the one-class bound needs b^(1/3) at all it must come from kub (§4). The data agree:
  the largest (|Y| − 1)/M_t of a carry-free class triple is 0.67 in every set (mine and the author's), below √3 and 1.
- **Theorem C1.** Runs at t-gaps ≥ k/C′; a run of three gives a class triple with D_t < k/C′, |Y(triple)| > C′D_t ≥ 6D_t
  ≥ 3P, so LY0c forces g_c ≥ P ✓; non-hard: A | ν and |ν| < A give ν = 0, no carry, LTc ✓; hard: hypothesis ✓; the
  t-range has length < B ✓. Hypotheses used: (W\*), X in one class mod b, the kub hypothesis ✓.
- **Theorem KPc.** γ = v_p(g_c) = min(n, t + a + 2m + q) ✓ (3bQ_t); Lemma R and the zero count use 3h exactly as in KP
  (u = 3h/p^(t+m), Z ≤ √(3h)) ✓; Lemma W becomes W ≤ p^(a+m+q)/P ≤ b·h ✓; so kub ≤ √(3h) + 2ρ(p²/(p² − 1))bh + ρp/(p − 1)
  ✓ ≤ (√3 + 10.67b + 8)·D_t for every p ✓. **Defect 2 (wording):** the Corollary's chain "|X||Y| < 2|Y| + 2(10.67b +
  9.74)·b^s ≤ (21.4·b + 19.5)·b^s" is false as a chain (the term 2|Y| is dropped); §0's form "< 2|Y| + (21.4b + 19.5)·b^s"
  is right, or "< (21.4b + 21.5)·b^s". Against the trivial bound for one class (|X| < b^s, |Y| ≤ b^s): better exactly
  when b^(s−1) exceeds about 21.4 + 21.5/b (s ≥ 2 and b ≥ 22, or s ≥ 3 and b ≥ 5, …); at s = 1 it is worse than trivial.

## 3. My tests (the M4)

- **The class chain** (`kct.c`, `runB.out`): every class triple (x₁ valid, t-gaps ≤ Tmax) at e = 1, (b, s, Tmax) = (3, 3, 20),
  (4, 2, 12), (5, 2, 20), (6, 2, 20), (7, 2, 20), (8, 2, 20), (9, 2, 20), (10, 2, 20), (12, 2, 20), (13, 2, 20), (4, 3, 12),
  (2, 6, 20), (2, 8, 12): up to 702,000 triples per set, windows and lifts computed directly over ALL y < B, kub recounted
  by brute force. **0 failures** of LY0c, AFc (collinearity and y ∈ (B/g_c)ℤ), Lemma Kc (b | Λ, (B/g_c)² | Λ/b, the residue
  form, |ν| < V, |Y| ≤ kub), of LTc as stated, and of **my sharper LTc** (√3·h + 1, or h + 1 when 3 ∤ b) on up to 694,440
  carry-free triples per set; the largest (|Y| − 1)/h is 0.667 (b = 3, 6, 9, 12), 0.25 (b = 2, 4, 8, 10), 0 (b = 5, 7, 13).
  Mutants that fail: Kc with V/2 (21 to 31,200 per set); LTc with |Y| ≤ h/2 + 1 (at b = 3, 6, 9, 12; up to 26,786).
  **Failing mutants for LY0c and AFc** (`kct2.c`, `runD.out`, sets (3, 3), (6, 2), (9, 2), (12, 2), (7, 2)): LY0c with the
  term g_c dropped (|Y| ≤ 2(P − 1)) fails at every set (3 to 12,671 triples); the author's mutant |Y| ≤ g_c never fails
  (as he says); AFc's divisibility y ∈ (B/g_c)ℤ asserted also when g_c < P fails at b = 7 (300) and 9 (4). For LTc the
  failing mutant is |Y| ≤ h/2 + 1 (above); a mutant that drops b^(1/3) cannot fail, by defect 1.
- **Lemmas L4 and TT** (`l4tt.c`, `runB.out`): for every y, every window class of prefixes; L4 on every 4-subset (all, or the
  first 24 prefixes of each class where stated), TT on every pair of distinct triples among the first 12 prefixes of each
  class: (b, s, e) = (5, 2, 1), (7, 2, 1), (6, 2, 1), (4, 3, 1), (3, 3, 1), (7, 2, 0), (6, 3, 0), (4, 2, 2), (3, 2, 2), (5, 2, 2):
  up to 2.0·10⁷ 4-sets and 3.0·10⁷ pairs of triples per set. **0 failures** of the L4 congruence and bound, of
  "z = 0 and b^e | V/δ" when M₊b^e ≤ B (up to 140,004 4-sets in that range), of the TT congruence, bound, and conclusion
  (up to 2,997,296 pairs in its range). At e = 2 and s = 2 neither hypothesis ever holds (M₊b² ≤ b² needs M₊ ≤ 1). Mutants
  (conclusion under the weaker hypothesis "≤ b·B"): L4 fails at (5, 2, 1), (7, 2, 1), (4, 3, 1), (7, 2, 0), (4, 2, 2), (3, 2, 2),
  (5, 2, 2) (1 to 1,270); TT fails at the same sets (4 to 1,866); neither fails at (6, 2, 1), (3, 3, 1), (6, 3, 0).
- **Enumeration of maximal (W\*) rectangles at e = 1** (`rect1.c`, `runA.out`): every maximal rectangle (closure of the window classes) with
  |X|, |Y| ≥ 2, with κ = the number of classes of X modulo b, at (s, e) = (1, 1) for b = 4, 5, 6, 7, 8, 9, 10, 12, 13, 16, 20,
  30, and (2, 1) for b = 3 … 10, 12, 13 (up to 637,060 maximal rectangles per set) — (2, 1) at b = 14, (3, 1) at b = 3, 4 and pinned b = 22 were not reached: I stopped the run during b = 14 (§6). Largest |X||Y|/b^(s+1/3):
  0.945 (b = 4, s = 1, 3 × 2), at s = 1 at most 0.94 elsewhere; at s = 2: 0.616 (b = 3, 2 × 4), 0.534 (b = 12, 88 × 2,
  κ = 2), 0.459 (b = 6, 10 × 3), 0.427 (b = 9, 24 × 3, κ = 1), 0.320 (b = 7, 15 × 2, κ = 3), 0.136 (b = 13, 27 × 2, κ = 3).
  Rectangles meeting ≥ 4 classes at s = 2: at most 0.156·b^(s+1/3) (b = 8). All agree with the author's table and
  examples (b = 9: 24 × 3 one class; b = 12: 88 × 2 two classes; b = 7, 13: 15 × 2 and 27 × 2 in three classes).

## 4. [J] on (Kc-1/3), with exact counts

`kcs.c` (`runB.out`, `runC.out`): for class shapes (h, α, β) with P ≤ Pmax and h ≤ Hmax, max over c of kub(c) by an exact
count (each z contributes to at most two cosets of c, since V < g), checked against the O(g²) brute force at 6 sets (0
mismatches). Largest max_c kub/D_t (all class shapes with g_c ≥ P; the largest is always over hard shapes except where
it is the trivial 1 at h = 1):

| b | s, Pmax, Hmax | largest kub/D_t (shape h; α, β) | b^(1/3) |
|---|---|---|---|
| primes 5, 7, 11, 13, 31, 101, 211, 503 | s = 2 (11 also s = 3), h up to past p | 1.0 (trivial h = 1, z = 0); hard shapes ≤ 0.75, decreasing in p (0.02 at 503) | 1.7 … 8.0 |
| 2^k: 8 (s = 3), 16 (s = 3), 64, 128, 256, 512, 1024 | Pmax 6–10, Hmax 12–32 | 1.5 (4; 1, 1), 1.25 (8; 1, 1), 3.5 (4; 1, 1), 4.75 (8; 1, 1), 4.75 (8; 1, 1), 6.75 (16; 1, 1), 6.75 (16; 1, 1) | 2.0, 2.5, 4.0, 5.0, 6.3, 8.0, 10.1 |
| 3^k: 27 (s = 3), 81, 243, 729, 2187 | Pmax 6–10, Hmax 8–30 | 1.33 (3; 1, 1), 3.17 (3; 1, 2), 4.11 (9; 1, 1), 3.0 (3; 1, 1), 6.74 (27; 1, 1) | 3.0, 4.3, 6.2, 9.0, 13.0 |
| 5³, 7³ | s = 2, Hmax 20, 12 | 1.0, 1.14 (7; 1, 1) | 5.0, 7.0 |
| composite 12 (s = 3), 24, 30 (s = 3), 36, 48, 60, 120, 210, 420, 2310 | Pmax 8–10, Hmax 6–30 | 1.75, 3.5, 1.67, 3.67, 5.0, 4.0, 5.0, 9.2 (1; 2, 5), 9.4 (1; 2, 5), 9.2 (1; 2, 5) | 2.3 … 13.2 |

[J] **At prime bases the ratio stays bounded** (the only kub above 1 needs p | h, and those shapes have kub/D_t ≤ 0.75,
falling with p). **At prime powers it grows**: along 2^k from 1.5 (b = 8) to 6.75 (b = 512, 1024) and along 3^k from 1.33
(b = 27) to 6.74 (b = 2187), i.e. about 0.5–0.9·b^(1/3) at every 2-power and 0.3–0.7·b^(1/3) at the 3-powers; a fit of the
2-power maxima gives exponent ≈ 0.33 between b = 8 and 256, and the last two 2-powers are capped by my h ≤ 32 (so these
are lower bounds for the true maxima). The extremal shapes are progressions (α = β = 1) with h a power of p (h ≈ b^(1/2)/2
to b^(1/2)), and at composite b the shape (1; 2, 5) (αβP = 70) with kub = 46–47 at b = 210, 420, 2310. So the data refute
"kub ≤ C·D_t with an absolute C" in practice (it grows at prime powers), and are consistent with (Kc-1/3): kub/D_t ≤
1.38·b^(1/3) at every base I ran (largest ratio at b = 48) except b = 210 (1.55·b^(1/3) with Pmax 10, Hmax 12). By defect 1 this growth of kub is
the only source of a power of b in the one-class bound.

## 5. What the record may state

- **Lemma L4 (any e):** for four prefixes of a (W\*) rectangle with Y ≠ ∅, the reduced third difference of the lifts is
  ≡ B²V/δ (mod N) and of absolute value < M₊U; if M₊b^e ≤ b^s it vanishes and b^e | V/δ. **Lemma TT** as stated.
  **Corollary L4p (e = 1):** inside every window of length (b^s/(2b))^(1/3), X meets at most three classes modulo each
  prime p ≥ 5 dividing b (trivial for p = 2, 3).
- **Inside one class modulo b (e = 1):** LY0c, AFc, Lemma Kc as stated; LTc in the sharper form |Y| ≤ √3·M_t + 1
  (M_t + 1 if 3 ∤ b) — no power of b; Theorem C1 with C′ = max(6, C); Theorem KPc; so for b = p^k, a (W\*) rectangle
  with X in one class modulo b has |X||Y| < 2|Y| + (21.4b + 19.5)·b^s (exponent s + 1).
- **Open at e = 1:** (Kc-1/3) — now to be read as "max_c kub ≤ C·b^(1/3)·D_t for every hard class shape", the only
  place a power of b can enter the one-class bound — and (CL), the combination of classes. No size bound b^(s+1/3) is
  proved at e = 1 for any family of bases.

## 6. Not covered; slips; what runs

**Not covered.** (Kc-1/3) and (CL) themselves; TT on all pairs of triples (only pairs among the first 12 prefixes of
each window class); L4 at s = 1 is empty at e ≥ 1 (as the author says); pinned b = 24–26.

**Slips.** (1) My first quick `kcs` series on the M4 used a zsh loop that did not split its arguments (no output); rerun
under `sh`. (2) I stopped my own runA (42550; its children 42853/42854 read by parent PID, not recorded at start) before its last
four sets. (3) `kct.c` in my folder is the extended version (= the M4 binary kct2, with the two added mutants); runB used the
earlier binary, whose output lines are a subset. (4) The quick foreground checks of `kct`, `l4tt`, `rect1`, `kcs` (each under two minutes) ran without
recorded PIDs.

**What runs:** nothing of mine (checked 05:01 UTC by PIDs on the M4: runA 42550 with 42853/42854, runB 42551, runC 42766,
runD 42867; runB, runC, runD ended with their markers, runA was stopped by me during (14, 2, 1) to finish). The author's
job was not touched.
