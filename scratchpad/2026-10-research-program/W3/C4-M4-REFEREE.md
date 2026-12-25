# Referee report on W3/C4-M4.md (e = 0, any base: repairs of C4-M2, Lemma Z, Theorem Z1, Corollary Z1′, (VH))

Brief: `W3/BRIEF-C4M4-REF.md`. Files: `W3/c4m4-ref/` (M4 folder `w3-c4m-ref/m4`). Started 2026-12-25 04:03 UTC (`date -u`).

## 0. What I read

`W3/C4-M4.md`: **read whole** (lines 1–123). `W3/BRIEF-C4M4-REF.md`: read whole. `W3/C4-M2.md`: the five dated notes and
their surrounding paragraphs read (lines 30–40, 66–100, 112–125); the rest **not reread**. The author's files in `W3/c4m4/`:
**not read**; none of the author's code used.

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| Repair 1 in C4-M2 (NB1 for g < P) | confirmed | dated notes at §0 item 3 and at NB1 in §1, with my counterexample and the bound 2(P − 1) + g < 6D; the tests note says the test mode covered only g ≥ P |
| Repair 2 (h_b) | confirmed | dated note "read h_b in place of h in both places" |
| Repair 3 (data attributions) | confirmed | dated note with (6, 6): h = 12, (1, 2); (12, 4): h = 24, (1, 1); (30, 3): h = 5, (4, 5); matches my recounts |
| "nothing else changed" in C4-M2 | consistent, not proved by diff | 158 → 172 lines, the difference is the five notes; I had no saved copy, so this is a reading check |
| §1 rewording of Proposition R's closing remark | right; should be applied to C4-M3 as a dated note | the original remark is incomplete (it names only 3^(2/3) + 1), not wrong in use |
| Lemma Z | proved as stated | Q′, P′ as for a prefix triple; j ≥ 0 from 2P′V < g² (P′ < g, V ≤ g/2) |
| Theorem Z1 | proved as stated | hypothesis used exactly as 2V ≤ 3h; pigeonhole on spans; constant 72^(1/3) = 4.160 ≤ 4.17 |
| Corollary Z1′ | proved as stated | "very hard" is exactly the complement (among g ≥ P) of what NB1 (g ≥ P case) and Z1 cover; 9.2 > 9.17, 18.4 = 2·9.2 |
| [C] composite data | consistent with my runs (§3) | — |

## 2. The proofs, step by step

- **§1 of C4-M4.** Correct: Proposition R (a) of C4-M3 reaches NB1 only with g ≥ P established; triples with g < P are
  disposed of by "|Y| < 6D" (LY0: 2(P − 1) + g ≤ 3P − 3 < 3P ≤ 6D). The proposed wording ("a non-hard triple has
  |Y(triple)| < 6D, by 2(P − 1) + g < 6D when g < P and by 3^(2/3)h + 1 < 6D when g ≥ P") is exact. Lemma W of C4-M3
  uses p^m = h_b ≤ h at a prime power: consistent with repair 2.
- **Lemma Z.** f(z) = 3hz² + 3hcg·z; the weights (β′, −P′, α′) annihilate degrees 0 and 1 and give Q′ on z², so
  Σcᵢf(zᵢ) = 3hQ′ exactly and S ≡ 3hQ′ (mod g²) ✓. |S| ≤ β′|ν₁ − ν₂| + α′|ν₃ − ν₂| < 2P′V ✓. S = 3hQ′ − jg²; j ≤ −1 would
  give 3hQ′ ≤ S − g² < 2P′V − g² < 0, since P′ ≤ z₃ − z₁ < g and V = g²/(PB) ≤ g/P ≤ g/2 ✓. The lemma holds for ANY
  three points of Z(c), not only consecutive ones (tested so).
- **Theorem Z1.** 2V ≤ 3h ⟺ g² ≤ (3/2)hPb^s, used exactly. j = 0 is impossible: 3hQ′ = S < 2P′V ≤ 3hP′ ≤ 3hQ′ ✓. So
  3hQ′ > g² − 2P′V ≥ g² − 2wV; Q′ = h′²α′β′P′ ≤ (h′P′)³/(4h′) ≤ w³/4 ✓. If w ≤ g/2 then 2wV ≤ g²/2, so w³ > 2g²/(3h) ✓.
  Spans of consecutive triples sum to z_k + z_{k−1} − z₂ − z₁ < 2g: at most 3 exceed g/2, and the others number fewer
  than 2g/(2g²/(3h))^(1/3) = (12hg)^(1/3) ✓; so k < 5 + (12hg)^(1/3) (trivially also for k ≤ 2). g ≤ 3Q = 3h²αβP and
  αβP ≤ P³/4 ≤ 2·max(α, β)³ give (12hg)^(1/3) ≤ 72^(1/3)·hmax(α, β) = 4.160·D ✓; with 5 ≤ 5D: < 9.17·D ✓.
- **Corollary Z1′.** Runs with gaps < k/9.2; three consecutive prefixes of a run give D < k/9.2 and |Y(triple)| ≥ k >
  9.2D ≥ 6D, hence g ≥ P (S0 (a)) and |Y(triple)| ≤ kub (Lemma K). Not very hard with g ≥ P means g² ≤ P·b^s·A (NB1,
  proved case: < 6D) or g² ≤ 1.5hPb^s (Z1: < 9.17D); both contradict > 9.2D ✓. Then |X| < 2 + 18.4b^s/k ✓. "Very hard"
  is exactly the complement, within g ≥ P, of the two covered ranges ✓; g < P never reaches this point ✓.
- **(VH) ⇒ (M) at e = 0 for every base, constant 2 + 2·max(C₀, 9.2):** with closeness k/max(C₀, 9.2), a very hard close
  triple would have |Y(triple)| > max(C₀, 9.2)·D ≥ C₀D ≥ kub: contradiction ✓.

## 3. My tests (the M4)

- **Lemma Z and Theorem Z1** (`zt2.c`, `runZ.out`): every shape with g ≥ P (P ≤ Pmax, every h, g ≤ 2000) and EVERY c,
  Z(c) computed from the definition, Lemma Z on EVERY triple of Z(c) (not only consecutive ones), Z1 on every shape in its
  range 2V ≤ 3h, at (b, s) = (2, 4/6/8/10), (3, 4/6), (4, 4/5), (5, 4), (7, 3), (6, 2/3/4), (10, 2/3), (12, 2/3), (15, 2/3),
  (30, 1/2), (42, 2), (210, 1), (2310, 1) — all 24 sets finished (runZ ended at about 04:08 UTC); at (2310, 1) 1,982 shapes with g > 2000 were skipped by the
  program's g limit, elsewhere none in the stated range. Up to 1.8·10⁸ triples per set ((42, 2): 184,207,392; (2310, 1):
  93,668,496; (210, 1): 246,252). **0 failures** of the congruence, of
  |S| < 2P′V, of j ≥ 0, of "no consecutive triple with j = 0 in Z1's range", of |Z(c)| < 5 + (12hg)^(1/3), and of
  5 + (12hg)^(1/3) ≤ 9.17D; the largest |Z(c)|/(5 + (12hg)^(1/3)) is 0.586 ((2310, 1)); 0.579 at (30, 2) and (42, 2), 0.429 at (210, 1). Mutants: S ≡ hQ′ fails in every set with
  triples (up to 3.4·10⁷); "j ≥ 1 also in 2V ≤ 12h" fails (j = 0 consecutive triples outside Z1's range at b = 2, 4, 6, 10,
  12 …, up to 12,252 per set), which shows the hypothesis 2V ≤ 3h is doing work. The mutant "|Z| < 3 + (12hg)^(1/3)/2"
  fails at (15, 3) (621 shapes), (2310, 1) (456), (42, 2) (108) and (30, 2) (36), so the size bound is not loose by more than a factor ≈ 2 there.
- **The author's §2 table, spot check** (`kub.c` from my previous report, compiled once on ivory with TMPDIR in my
  folder, each run under a second, output `kub_ivory.out`): K/D = 4/15 = 0.27 at (15, 3), h = 15; 5/25 = 0.20 at (10, 3),
  h = 25; 6/6 = 1.00 at (6, 3), h = 6; 4/5 = 0.80 at (210, 1), (1; 2, 5) — all equal to the table; and from my report on
  C4-M3: (42, 2), (1; 3, 4): 0.50; (2310, 1), (1; 10, 11): 0.64 — equal.
- **Corollary Z1′ on rectangles** (`z1rect.c`, `runR.out`): every maximal (W\*) rectangle at composite e = 0 sets
  (runR ended at about 04:17 UTC; each set under a 150-s limit): for each rectangle, the runs at gaps ≥ |Y|/9.2 and every
  consecutive triple inside a run tested for "very hard". **Finished:** b = 6 (s = 1, 2, 3: 4, 198, 8,030 rectangles),
  10 (s = 1, 2: 22, 2,112), 12 (s = 1, 2: 19, 4,165), 15 (s = 1, 2: 43, 11,791), 30 (s = 1: 189), 42 (s = 1: 386), 60 (s = 1:
  885), 210 (s = 1: 11,045) — 38,889 rectangles. **Stopped at the 150-s limit, no result:** (6, 4), (10, 3), (12, 3), (30, 2),
  (42, 2); **(15, 3) stopped by my program's closure table overflowing ("hash full"), no result.** In every finished set every
  rectangle meets the hypothesis (**no close very hard triple occurred anywhere**), and there are 0 failures of
  |X||Y| < 2|Y| + 18.4·b^s. Largest |X||Y|/b^s: 1.00 at s = 1 for b = 6, 12, 15, 30, 42, 60, 210 (e.g. 70 × 3 at b = 210);
  0.83 (b = 6), 0.90 (10), 0.92 (12), 0.93 (15) at s = 2, 3. Mutant |X||Y| < 2|Y| (constant 0): fails (e.g. 30 × 1 at
  (6, 2)).

## 4. What the record may state for the whole line at e = 0

At e = 0, after `W3/C4-M.md`, `-M2.md`, `-M3.md` and `-M4.md` (all refereed): **for every prime-power base b = p^k
(pinned or virtual) every (W\*) rectangle of valid entries satisfies |X||Y| < 2|Y| + 2C₀·b^s with C₀ = 20.41 (p = 2),
9.24 (p = 3), 8.41 (p ≥ 5), so (M) holds there (Theorem MP); for every base, every (W\*) rectangle in which no three
consecutive prefixes with both gaps below |Y|/9.2 form a very hard triple satisfies |X||Y| < 2|Y| + 18.4·b^s
(Corollary Z1′).** Open, exactly: **(VH)** there is an absolute C₀ such that for every e = 0 parameter set (b, s) and
every shape (h, α, β) with gcd(α, β) = 1, P = α + β, g = gcd(3h²αβP, b^s) ≥ P and g² > P·b^s·max(gcd(3h, g²), 1.5h),
max over c ∈ [0, g) of #{z ∈ [0, g) : |3hz(z + cg) mod± g²| < g²/(P·b^s)} ≤ C₀·h·max(α, β); it would give (M) at e = 0 for
every base with constant 2 + 2·max(C₀, 9.2). It is needed only at composite bases (Theorem KP covers prime powers).
Nothing is proved at e = 1, and nothing here bears directly on conjecture 4.

## 5. Not covered; slips; what runs

**Not covered.** (VH) (not my task); the author's runD tables beyond what my runs overlap; shapes with g > 2000 in my
Z1 test; rectangle enumeration at composite sets with s ≥ 3 beyond the time limit; e = 1. "Nothing else changed in
C4-M2" is checked by reading, not by a diff.

**Slips.** (1) A few status looks at the runs were closer together than one look per due time (each a single call).
(2) `kub.c` was compiled and run on ivory (under a second each, TMPDIR in my folder, removed afterwards).

**What runs:** nothing. runZ (driver PID 40673) and runR (driver PID 40674) ended with their markers; their final outputs
are in `W3/c4m4-ref/`. No verdict changed.
