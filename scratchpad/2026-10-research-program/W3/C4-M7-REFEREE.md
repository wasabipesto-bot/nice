# Referee report on W3/C4-M7.md (Lemmas A–D on runs, Theorem RP; Corollaries E0, E1; Theorem C2′)

Brief: `W3/BRIEF-C4M7-REF.md`. Files: `W3/c4m7-ref/` (my programs and outputs). M4 folder: `w3-c4m-ref/m7`.

## 0. What I read

- `W3/BRIEF-C4M7-REF.md`: read whole.
- `W3/C4-M7.md` (160 lines): read whole.
- `W3/C4-M6.md`: §3 (Proposition RN, Lemma VS, Corollary KR; lines 94–127) read whole. The three dated notes were read
  whole. The rest of the file was compared, not reread (§2 below says how).
- `W3/C4-M4.md`: §1–§4 (lines 19–118) read whole: the repairs, the data, Lemma Z, Theorem Z1, Corollary Z1′ and (VH).
- `W3/C4-M3.md`: read in part. I read §1 whole (Proposition R and its dated note, lines 40–55) and Theorem MP (lines 100–107).
- `W3/C4-M5.md`: read in part, through grep. I read the lines on LTc, Theorem C1 with its dated note, Lemma Kc, Theorem
  KPc and the examples of rectangles (lines 41–43, 64–69, 121–163).
- `W3/BRIEF-C4M-REF.md`: not reread in this job (read whole in earlier jobs).
- My own earlier reports, read in part for data: `C4-M4-REFEREE.md` lines 60–80 and `C4-M5-REFEREE.md` lines 88–98.
- The author's files in `W3/c4m7/`: not read.

**No failing step and no counterexample.** I read every [P] statement step by step and found no gap. I tested each one
with the proved constants on 8.7·10⁸ (shape, c) pairs, e = 0 and e = 1, prime powers and composite bases up to 30030:
0 failures. The largest ratios to the bounds are 0.03 or less for E0, E1 and C2′, and 0.60 for RP.

**Consequence:** (M) at e = 0 is proved at every base, with |X||Y| < 2|Y| + 93.4·b^s. Theorem C2′ is unconditional.

One [J] remark is wrong. The symmetry z ↦ g − z also exists at odd g (at c = g − 1). Nothing proved depends on it.

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| Three dated notes in C4-M6 | confirmed | they say what my report says; the rest is unchanged (diff against the text I refereed) |
| Lemma Z / RN used at e = 0, every shape | holds word for word | needs only V ≤ g/2; g ≥ P is not used |
| Lemma A | proved as stated | — |
| Lemma B | proved as stated | the side remarks are right but unused |
| Lemma C | proved as stated | lowest terms not needed; ℓ′r² ≤ 2 + 2/(3h) ≤ 8/3, so at most 3; data: 2 at most |
| Lemma D | proved as stated | every constant rechecked; μ_C ∈ (g²/δ)ℤ even |
| Theorem RP | proved as stated | for every shape with V ≤ g/2 (all e = 0 shapes, all e = 1 class shapes) |
| Corollary E0 ⇒ (M) at e = 0, every base | proved | via Proposition R (b) of [M3]: \|X\|\|Y\| < 2\|Y\| + 93.4·b^s for every (W\*) rectangle at e = 0, pinned or virtual |
| Corollary E1 | proved as stated | X in one class, any base |
| Theorem C2′ | proved as stated, unconditional | b = p^a, e = 1, s ≥ 2, X in one class |
| Explanation of my three s = 1 cases | right | the identity and the lattice check numerically |
| [J] "the symmetry needs g even" | wrong | at c = g − 1, f(g − z) ≡ f(z) for every g |
| (CL) | well-formed | add \|Y\| ≥ 2; known rectangles need K ≤ 0.89 |

## 2. The notes in C4-M6

All three notes are dated "2026-12-25 10:23 UTC":
- §0 item 4: "R(c) ≤ 1" is true for the author's 19 sets, but false in general. It gives my three s = 1 cases and says
  that (RUN) with R₀ = 1 is false and with R₀ = 2 open.
- §1: "seven notes, not six".
- §4: the same text as the §0 item 4 note.

Each note says what my report says. "(RUN) with R₀ = 2 open" is the correct reading of my data.

**How I checked that nothing else changed.** My earlier job had read C4-M6.md whole with the Read tool, so its full text
is in my own session transcript. I extracted that text into `c4m6-asrefereed.txt`. I made `C4-M6.notes-stripped.txt` by
removing the three bracketed notes from the current file. Both steps were text extraction with `python3 -I -B` on
ivory, a file operation. `diff` finds no difference except a final newline: 161 lines, unchanged apart from the three
notes.

## 3. The proofs, step by step

**The ground under Lemma A: Lemma Z of [M4] and Proposition RN of [M6].**
- Lemma Z: S ≡ 3hQ′ (mod g²) and |S| < 2P′V. This uses only ν ≡ f (mod g²), |νᵢ| < V and the identity
  β′ − P′ + α′ = 0. The sign statement j ≥ 0 also uses P′ < g and V ≤ g/2. Neither part uses g ≥ P.
- At e = 0, V = g²/(PB) ≤ g/P ≤ g/2, because g ≤ B and P ≥ 2. The same holds for the e = 1 class shapes, because
  g ≤ B there too.
- I recomputed the identity Σcᵢf(zᵢ) = 3hQ′ with Q′ = d₁d₂P′.
- RN's three facts are generic in (g, h, V ≤ g/2):
  - the quadratic on a run: two overlapping small triples fix one quadratic with leading coefficient 3h;
  - #isolated ≤ #big + 2: each interior isolated point has its own centred big triple;
  - #big < 3 + (12hg)^(1/3): Theorem Z1's span argument. Big means j ≥ 1, so 3hQ′ > g² − 2P′V. Q′ ≤ w³/4. If
    w ≤ g/2, then w³ > 2g²/(3h). The spans sum to less than 2g.
- So all of RN holds word for word at e = 0 for every shape, as well as for the e = 1 class shapes. **Proved.**

**Lemma A.** Q′ = h′²α′β′P′ = d₁d₂P′. So "small" means 3hd₁d₂P′ = S, and |S| < 2P′V gives 3hd₁d₂ < 2V, i.e.
d₁d₂ < r². Also d_C ≤ min(d₁, d₂), so d_C² < r². If 3h ≥ 2V, no pair d₁, d₂ ≥ 1 qualifies. **Proved.**

**Lemma B.**
- The algebra: q(w) − q(u) = 3h(w − u)(w + u − 2z*). On one side, |w + u − 2z*| = |w − z*| + |u − z*| =
  2·dist(nearer) + (w − u). Since |q| < V at both points, the difference is below 2V = 3hr². **Right.**
- "Two points on one side at distance ≥ d_C": a run has at least 3 points (one small triple), so two of them lie on
  one side (a point at z* counts on both sides). Their difference is a positive multiple of d_C. **Right.**
- The window: the nearer point lies in [0, g − 1] and within r²/(2d_C) of z*, so −r²/(2d_C) < z* < g − 1 + r²/(2d_C).
  This is slightly sharper than stated. **Right.**
- The two side remarks are right. Span: W·W ≤ W·(sum) < r². Lone point: |a² − b²| < r² gives |a − b| < r.
- **Nothing later uses the side remarks.** Lemma C uses only the window. Lemma D uses only "two points on one side".

**Lemma C.**
- (a) q_C − f = (λ_C − 3hcg)z + μ_C is in g²ℤ at every point of C, because q_C = ν on C and ν ≡ f (mod g²). Taking
  differences, and then an integer combination of them, gives (λ_C − 3hcg)d_C ∈ g²ℤ. Then z* = −λ/(6h) =
  −cg/2 − g²φ/(6h). **Right**, exactly as stated.
- (b) "Two distinct values differ by more than 1/r²" does not need lowest terms. If j/d ≠ j′/d′, then
  |jd′ − j′d| ≥ 1, so the difference is at least 1/(dd′). Since d, d′ < r, this is more than 1/r². **Right.**
- (b) The count:
  - The union of the windows has length < g + r², so the φ-interval has length ℓ′ ≤ (g + r²)·6h/g².
  - n distinct values give (n − 1)/r² < ℓ′.
  - ℓ′r² = 4V/g + 8V²/(3hg²) ≤ 2 + 2/(3h) ≤ 8/3, using 6hr² = 4V, V ≤ g/2 and h ≥ 1. All inequalities hold,
    strict where they need to be.
  - So n < 11/3, i.e. n ≤ 3.
  - If r ≤ 1, then d_C < r is impossible and there are no runs. **Proved.**

**Lemma D.**
- (a) Runs with the same vertex share λ, so q_C − G is the constant m_C = μ_C − 3hz*². From C (a), with λ − 3hcg = g²j/δ,
  μ_C ∈ g²ℤ − g²jz/δ ⊂ (g²/δ)ℤ. In fact every μ_C lies in (g²/δ)ℤ itself, which is more than "one coset". So the m_C lie
  in one coset of (g²/δ)ℤ. **Right.**
- (b) The three ranges of T = −m_C:
  - T < −V: no point. **Right.**
  - −V ≤ T < V: every point has |z − z*| < √((T + V)/(3h)) ≤ r, so at most 2r + 1 integers. At most one such T,
    because the spacing g²/δ > g²/r ≥ g^(3/2) ≥ g ≥ 2V (r² ≤ g/(3h) ≤ g). **Right.**
  - T ≥ V: two open arcs, each of length √((T + V)/(3h)) − √((T − V)/(3h)) = (2V/(3h))/(sum of the roots) ≤ F(T) ≤ F(V)
    = r. **Right.**
- "Two points in one open arc, so F(T) > 1": a point at z* would need T < V, so the two same-side points are in the same
  arc and differ by at least 1. **Right.**
- F(T) > 1 means T < 4V²/(3h) − V < 3hr⁴. The number of such T is < 3hr⁴/Δ + 1 ≤ r/(3h) + 1, using 4V² ≤ g² and
  Δ > g²/r. **Right.**
- The sum: F is decreasing, so F(T_k) ≤ Δ⁻¹∫ over [T_{k−1}, T_k] for k ≥ 2, and the first term F(T₁) ≤ r. This gives
  ΣF ≤ r + Δ⁻¹∫_V^{3hr⁴}F. The integral is (2V/√(3h))·2(√(3hr⁴ + V) − √(2V)), at most the stated
  (2V/√(3h))·2√(3hr⁴ + V). **Right.**
- The constants:
  - 4Vr³/g² = 8V²r/(3hg²) ≤ 2r/(3h).
  - 4V^(3/2)r/(√(3h)g²) ≤ √2·r/√(3hg) ≤ √2/(3h) = 0.4714/h, using r ≤ √(g/(3h)).
  - All checked.
- Last line: 2r + 1 + 2(r + 2r/(3h) + 0.471/h) + 2(r/(3h) + 1) = 4r + 2r/h + 0.942/h + 3 ≤ 6r + 3.942 for h ≥ 1. **Proved.**

**Theorem RP.**
- Every point of Z(c) is either in a run (covered by a small triple) or isolated.
- Run points: 3(6r + 4) = 18r + 12.
- Isolated points: ≤ #big + 2 < 5 + (12hg)^(1/3).
- Total: < 17 + (12hg)^(1/3) + 18r. The constant 17 = 12 + 5 is right. **Proved, for every shape with V ≤ g/2.** That
  covers every e = 0 shape and every e = 1 class shape. The hypothesis g ≥ P is not needed for RP itself, only for
  kub = |Y| (Lemma K/Kc).
- The parenthetical bound on the number of runs, 3(2(r/(3h) + 1) + 1), is not used anywhere. I did not check it: several
  runs could share one T, and the text does not say why they cannot. Its conclusion stands: (RUN) is not proved, and RP
  does not need it.

**Corollary E0 and the chain to (M) at e = 0.**
- The two steps:
  - (12hg)^(1/3) ≤ 72^(1/3)hM ≤ 4.17D, because g | 3h²αβP and αβP ≤ P³/4 ≤ 2M³.
  - r ≤ √(2hαβ) ≤ √2·D, because V ≤ g/P and g ≤ 3h²αβP.
  - Then 17 + 4.17D + 25.46D ≤ 46.63D ≤ 46.7D, using D ≥ 1.
- What Proposition R of [M3] needs: "every **hard** triple (g ≥ P, g² > P·B·gcd(3h, g²)) has max_c kub(c) ≤ C₀D", for some
  C₀ ≥ 6. E0 gives this for every shape with g ≥ P, so for every hard one. In Proposition R (a), the g < P case and the
  non-hard case use only C₀ ≥ 6, as repaired in its 04:09 note. Part (b) gives |X||Y| < 2|Y| + 2C₀B for every (W\*)
  rectangle at e = 0.
- (VH) of [M4] asks for the same bound on the "very hard" shapes, a subset. So E0 implies (VH) with C₀ = 46.7. It is not
  even needed, since Proposition R applies directly.
- **So (M) at e = 0 holds at every base (pinned and virtual, every s): |X||Y| < 2|Y| + 93.4·b^s ≤ 95.4·b^s for every (W\*)
  rectangle of valid entries.**
- [M4] §4 writes the constant through Corollary Z1′ as 2 + 2·max(C₀, 9.2). Through Proposition R (b) directly it is
  2C₀ = 93.4 for the term in b^s, as the author says.
- Consistency: at prime powers, Theorem MP gives smaller constants (42.82, 20.48, 18.82); the new one is uniform. My
  rectangle data (§5 and [M4]-referee) stay far below.

**Corollary E1.** The steps are (12hg)^(1/3) ≤ (72b)^(1/3)D_t (g | 3bh²αβP) and r ≤ √(2bhαβ) ≤ √(2b)·D_t (V ≤ g/P).
Theorem C1 needs the bound only for class triples with g_c ≥ P, and the constant C = 17 + 4.17b^(1/3) + 25.5b^(1/2) ≥ 6,
so C′ = C after the repair. 18√2 = 25.46 ≤ 25.5. **Proved**, giving |X||Y| < 2|Y| + 2(17 + 4.17b^(1/3) + 25.5b^(1/2))·b^s
for X in one class.

**Theorem C2′.**
- Lemma VS (a) gives r = √2·√(V/(3h)) ≤ √2·6^(1/4)·b^((3−s)/4)·D_t, with √2·6^(1/4) = 2.2134. At s ≥ 2, b^((3−s)/4)
  ≤ b^(1/4) ≤ b^(1/3).
- Then 18·2.214 = 39.85 ≤ 39.9 and 4.17 + 39.9 = 44.07 ≤ 44.1, and 17 ≤ 17D_t.
- With C1 (C′ = max(6, C) = C): |X||Y| < 2|Y| + (34 + 88.2b^(1/3))·b^s. **Proved: unconditional, b = p^a, e = 1, s ≥ 2, X
  in one class.**
- At s = 1 the same chain gives b^(1/2), as the author says.

## 4. Tests with the proved constants

`c4m7-ref/rp.c` is my own program; I used none of the author's code. Like my `rcount.c` for C4-M6, it builds Z(c) for EVERY c of
every shape with g ≥ P, P ≤ Pmax, h ≤ Hmax and hP < B, by the coset method. It then classifies the consecutive
triples and finds the runs. For every run it computes the quadratic exactly: λ = N/Dn in lowest terms, and μ.

Every inequality uses **the proved constants**, and every one is exact (integer arithmetic in 128 bits, comparing squares)
except where marked [ld]:
- RN: every point of the run lies on the quadratic.
- A: every small triple has 3hd₁d₂ < 2V; d_C² < r²; there is no small triple when 3h ≥ 2V.
- B: every pair on one side satisfies (w − u)(|w − z\*| + |u − z\*|) < r²; the window −r²/(2d_C) < z\* < g + r²/(2d_C);
  each side spans less than r.
- C: (λ − 3hcg)d_C ∈ g²ℤ; at most 3 distinct vertices per Z(c); δ < r.
- D: μ_C ∈ (g²/δ)ℤ; at most one T in [−V, V) per vertex; every T < 4V²/(3h) [ld]; points per vertex ≤ 6r + 4.
- RP: run points in all ≤ 18r + 12; #isolated ≤ #big + 2; #big < 3 + (12hg)^(1/3) [ld]; kub ≤ 17 + (12hg)^(1/3) + 18r [ld].
- E0 (e = 0): kub ≤ 46.7D and its two steps.
- E1 (e = 1): kub ≤ (17 + 4.17b^(1/3) + 25.5b^(1/2))D_t and its step.
- C2′ (e = 1, b = p^a, s ≥ 2): kub ≤ (17 + 44.1b^(1/3))D_t and its step.
- The symmetry z ↦ g − z of Z(c) ∖ {0} at c = g − 1 (every g) and at c = g/2 − 1 (g even).

**Sets** (`runA.out`, `runB.out`; 65 sets, all finished, none hit its time limit):
- e = 1:
  - my three s = 1 cases in full ((1024, 1) with Pmax 10 and every h ≤ 1024; (2048, 1) with Pmax 6; (8192, 1) with Pmax 2);
  - further s = 1 sets: 4096, 729, 2187, 6561, 3125, 2401, 256;
  - s = 2: 8, 16, 32, 64, 128, 9, 27, 81, 25, 125, 49;
  - s = 3: 8, 9, 16, 27;
  - (4, 4), (2, 8), (2, 10), (3, 6);
  - composite: 6 (s = 2, 3, 4), 10 (2, 3), 12 (2, 3), 14, 15, 30 (2, 3), 42, 60, 210, 420 (s = 2), 2310 (s = 1).
- e = 0: (2, 10), (2, 12), (3, 6), (3, 8), (5, 4), (7, 3), (6, 3), (6, 4), (10, 3), (12, 3), (15, 3), (30, 2), (30, 3), (42, 2),
  (60, 2), (210, 1), (210, 2), (2310, 1), (2310, 2) (175 shapes with g > 3·10⁵ skipped), (30030, 1).
- In all: 867,692,534 (shape, c) pairs and 6,378,748 runs.

**Failures: 0 of every check, in every set.** That covers RN, A (3), B (3), C (3), D (4), RP (4), E0 (3), E1 (2), C2′ (2)
and the two symmetries.

| quantity | largest value | where |
|---|---|---|
| distinct run vertices in one Z(c) | **2** (never 3) | only (1024, 1), (2048, 1), (8192, 1): 5 (shape, c) pairs, the R(c) = 2 cases; ≤ 1 in every other set, every e = 0 set and every composite set |
| R(c) | 2 | the same 5 pairs, all with g even |
| d_C/r | 0.889 | (2401, 1), h = 158 |
| points per vertex/(6r + 4) | 0.311 | (3125, 1), h = 476 (4 points, r = 1.48) |
| run points in all/(18r + 12) | 0.176 | (2048, 1), h = 451, c = 1023 (an R = 2 case) |
| kub/(17 + (12hg)^(1/3) + 18r) | 0.599 | e = 0, (30030, 1), h = 14700, g = 210 (3h = g², so Z(0) = [0, g)) |
| kub/(46.7D), e = 0 | 0.0214 | kub/D = 1 at h = 1, α = β = 1 (the column y = 0) |
| kub/((17 + 4.17b^(1/3) + 25.5b^(1/2))D_t), e = 1 | 0.034 | (6, 2), h = 1 |
| kub/((17 + 44.1b^(1/3))D_t), C2′ | 0.025 | (32, 2), h = 4, c = 255 |

**Mutants** (sets in which each fails):

| mutant | fails in |
|---|---|
| A: 3hd₁d₂ < V | 7 sets (up to 1,367 triples) |
| B: z\* ∈ [0, g) (no margin) | 52 sets (up to 141,312 runs). The halved window r²/(4d_C) does **not** fail in range. |
| C: at most 1 vertex | exactly my three s = 1 sets (5 pairs) |
| C′: (λ − 3hcg) ∈ g²ℤ (without d_C) | 44 sets |
| D: per vertex ≤ 2r + 1 | 4 sets (16 pairs; up to 8 at (3125, 1)) |
| D′: per vertex ≤ r + 2 | 43 sets |
| E0 steps without h ((12hg)^(1/3) ≤ 4.17M; r ≤ √2·M) | 20 and 17 sets |
| E1 step without b (r ≤ √2·D_t) | 31 sets |
| C2′ step at s = 1 | 10 s = 1 sets |

For the RP total and the kub bound I found **no failing mutant in reach**. kub ≤ (12hg)^(1/3) never fails, and the largest
ratio to the proved bound is 0.60. The bound is far from tight, so the run-count parts (C and D mutants) are the
informative tests.

## 5. Rectangles at e = 0

`c4m7-ref/rect0.c` is my `z1rect.c` from the C4-M4 job with one check added for Corollary E0. It enumerates every maximal (W\*)
rectangle at e = 0 with |X| ≥ 2: X is a closure of the window classes, and Y = Y(X). For each it computes
(|X||Y| − 2|Y|)/b^s and checks |X||Y| < 2|Y| + 93.4·b^s.

Maximal rectangles are enough. Any (W\*) rectangle X′ × Y′ lies in X̄ × Y(X̄), where X̄ is the closure of X′, and
(|X′| − 2)|Y′| ≤ (|X̄| − 2)|Y(X̄)|. Rectangles with |X| = 1 satisfy the bound trivially.

Output: `rect0.out`.

| b | s | maximal rectangles | largest (\|X\||Y\| − 2\|Y\|)/b^s (rectangle) | failures of the 93.4 bound |
|---|---|---|---|---|
| 6 | 1 | 4 | 0.500 (5 × 1) | 0 |
| 6 | 2 | 198 | 0.778 (30 × 1) | 0 |
| 6 | 3 | 8,030 | 0.824 (180 × 1) | 0 |
| 10 | 1 | 22 | 0.700 (9 × 1) | 0 |
| 10 | 2 | 2,112 | 0.880 (90 × 1) | 0 |
| 12 | 1 | 19 | 0.750 (11 × 1) | 0 |
| 12 | 2 | 4,165 | 0.903 (132 × 1) | 0 |
| 15 | 1 | 43 | 0.800 (14 × 1) | 0 |
| 15 | 2 | 11,791 | 0.924 (210 × 1) | 0 |
| 30 | 1 | 189 | 0.900 (29 × 1) | 0 |
| 42 | 1 | 386 | 0.929 (41 × 1) | 0 |
| 60 | 1 | 885 | 0.950 (59 × 1) | 0 |
| 210 | 1 | 11,045 | 0.986 (209 × 1) | 0 |

The counts agree, set for set, with my C4-M4 enumeration. The largest value is just below 1. It occurs at the
|Y| = 1 rectangle that takes every valid prefix (|X| = b^s − b^(s−1), value 1 − 1/b − 2/b^s). against the proved 93.4: **far below; nothing near the bound.** The mutant
"|X||Y| < 2|Y| + 0.5·b^s" fails in every set.

**Consistency with earlier results.**
- Theorem MP at prime powers gives 2C₀ = 40.8, 18.5 and 16.8 (without the 2|Y| term), all smaller than 93.4.
- My C4-M4 data: largest |Z(c)|/(5 + (12hg)^(1/3)) = 0.586 (runZ), and largest |X||Y|/b^s = 1.00 (runR).
- Both are consistent with E0. The kub data at e = 0 (§4) give kub/D ≤ 1, against the proved 46.7.

## 6. The three s = 1 cases, and (CL)

**The identity.** f(g − z) − f(z) = 3h[(g − z)² − z² + cg(g − 2z)] = 3hg(c + 1)(g − 2z). I recomputed it: **right.**
- With c + 1 = g/2 it equals 3hg²(g/2 − z) ∈ g²ℤ, since g is even. So ν(g − z) = ν(z), and Z(c) ∖ {0} is symmetric about
  g/2. (The point 0 is in Z(c) for every c and has no partner in [0, g).)
- The lattice −cg/2 + (g²/(6h))ℤ at b = 1024, h = 219 has spacing 1048576/1314 = 798.0. It puts the vertices at 112.98
  and 910.98, matching my runs (112–114) and (910–912).
- My program checks the symmetry on every (shape, c) with c = g/2 − 1 (g even): 0 failures (§4). **The explanation is
  right.**

**The [J] "why not at 3^k" is wrong as stated.**
- The same identity with c + 1 = g gives f(g − z) − f(z) = 3hg²(g − 2z) ∈ g²ℤ for EVERY g, odd included.
- At c = g − 1 (≡ −1), f(z) ≡ 3hz(z − g), which is exactly symmetric under z ↦ g − z.
- So the symmetry z ↦ g − z does not need g even: at c = g − 1 every Z(c) is symmetric. My program checks this at every
  shape (sym c = g − 1): 0 failures, odd g included.
- The odd-p sets nevertheless have R ≤ 1 everywhere (§4). The absence of two runs at 3^k is therefore not explained by a
  missing symmetry.
- This is a [J] remark; nothing [P] depends on it.

**(CL)**
- As a statement it is well-formed:
  - K is absolute;
  - Xᵢ = X ∩ (rᵢ + bℤ), so Σᵢ|Xᵢ| = |X|;
  - with C2′ or E1 it gives |X||Y| ≤ K·max(2|Y| + C·b^s, b^(s+1/3)).
- One point to fix: the size bounds of this line hold only for rectangles with |Y| ≥ 2. My QW report found that X × {0}
  at b = 13824 has ratio 24. (CL) as written includes |Y| = 1. I suggest adding "|X|, |Y| ≥ 2", as in Theorem T\*.
- The K that the known rectangles need is |X|/max(maxᵢ|Xᵢ|, b^(s+1/3)/|Y|). In each case below the second term is the
  larger (maxᵢ|Xᵢ|·|Y| < b^(s+1/3)), so the needed K equals |X||Y|/b^(s+1/3).

| b, s | rectangle | classes mod b (largest) | b^(s+1/3)/\|Y\| | needed K |
|---|---|---|---|---|
| 12, 2 | 88 × 2 | 2 (44) | 164.8 | 0.534 |
| 14, 2 | 92 × 2 | 2 | 236.2 | 0.389 |
| 7, 2 (virtual, e = 1) | 15 × 2 | 3 (12) | 46.9 | 0.320 |
| 13, 2 | 27 × 2 | 3 (24) | 198.7 | 0.136 |
| pinned 24, 2 | 736 × 2 | 4 (184 each) | 830.7 | 0.886 |

- So K = 1 covers every known rectangle.
- Note: b = 7 is pinned at e = 0 (L = 2), so the 15 × 2 rectangle is a virtual e = 1 case. b = 12, 13 and 14 are pinned
  at s = 1 (L = 3), so their s = 2 rectangles are virtual too.
- The b = 24 facts in §4 of the report are right:
  - x³ ≡ 0 (mod 24) on the classes 0, 6, 12, 18;
  - they form one class mod 6 = rad(24);
  - the rectangle has no carry (my C4-M6 report).
- No proof was asked for, and I gave none.

## 7. What the record may state

- Lemmas A–D and Theorem RP are proved for every shape with V ≤ g/2. That covers every e = 0 shape and every e = 1 class
  shape. In particular kub(c) ≤ 17 + (12hg)^(1/3) + 18√(2V/(3h)), and the runs of one Z(c) have at most 3 vertices and
  at most 18r + 12 points. Tested with these constants: 0 failures. The data show at most 2 vertices, and 2 only at s = 1,
  g even.
- **(M) at e = 0 is proved at every base.** Every (W\*) rectangle at e = 0 (pinned or virtual, any s) has
  |X||Y| < 2|Y| + 93.4·b^s (Corollary E0 with Proposition R of [M3]). This settles (VH) of [M4] with C₀ = 46.7. The
  largest value of (|X||Y| − 2|Y|)/b^s in my enumerations is 0.99.
- At e = 1 with X in one residue class mod b:
  - |X||Y| < 2|Y| + 2(17 + 4.17b^(1/3) + 25.5b^(1/2))·b^s at any base (E1);
  - |X||Y| < 2|Y| + (34 + 88.2b^(1/3))·b^s at prime powers with s ≥ 2, unconditionally (C2′).
- (RUN) is neither proved nor needed. The whole rectangle at e = 1 still needs (CL).

## 8. Not covered; slips; what runs

**Not covered.**
- Proofs of (RUN) and (CL) (not my task).
- e = 1 rectangles with X in several classes.
- A direct enumeration of rectangles at composite e = 0 sets with s ≥ 3, at (2310, 1), and at (6, 4), (10, 3), (12, 3),
  (30, 2) and (42, 2) (§5 lists what finished).
- Shapes with g > 3·10⁵ (175 shapes at (2310, 2), counted as skipped).
- The author's `W3/c4m7/` files (not read).

**Slips.**
1. I compiled `rp` on the M4 a second time in the foreground, after a one-line printf fix, without recording its PID
   (a few seconds).
2. I looked at the runs six times within five minutes (10:45:17, 10:45:58, 10:47:00, 10:48:38, 10:49:02 and 10:49:25
   UTC), before the final look at 10:49:30. runA had already finished at the first look; the others were closely spaced
   status checks while I waited for the last rect0 set. The 10:49:02 look mixed `ps` output into a tar stream, so it was
   wasted. runA had already finished at the first look; the others were closely spaced status checks.
3. The text extraction in §2 ran `python3 -I -B` on ivory. It was a file operation (JSON transcript to text), but I
   name it.
4. Each recorded "child" PID in `smoke.pids`, `runA.pids` and `runB.pids` is the PID of `timeout` (`nice` execs it). The
   program that `timeout` forks was not recorded at the start. The one still alive when I stopped runB was read with
   `ps` (parent 48648): rect0 = 48649.

**What runs.**
- smoke: driver 48380, children in `smoke.pids`; finished.
- runA: driver 48469, 45 children in `runA.pids`; finished (`runA.done`).
- runB: driver 48470, children in `runB.pids`.
  - Its rp part finished (20 sets). Its rect0 part finished 13 sets.
  - At 10:48:11 UTC I stopped the driver with `kill 48470`, so that the slow sets would not start. These were 2310
    (s = 1, then running), (6, 4), (10, 3), (12, 3), (30, 2) and (42, 2). The last five exceeded my 150-s limit in the
    C4-M4 job.
  - The running set, `timeout 300 ./rect0 2310 1 0` (48648 → 48649), was left to end at its own 300-s limit.
  - It ended at its limit with no output. **2310 (s = 1) at e = 0 is not covered by the rectangle enumeration**; it is
    covered by the kub tests of §4.
- **Nothing of mine runs.** At 10:49:39 UTC, `ps -p` over all 89 recorded PIDs plus 48649 found none.
