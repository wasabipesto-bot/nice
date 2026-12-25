# C4-M15-AUDIT: independent audit of the chain from the definitions to Theorem M of `W3/C4-M15.md`

Brief: `W3/BRIEF-C4M15-AUDIT.md` (read whole). Rules: `TOOLS/IVORY-RULES.md` (read whole). Files: `W3/c4m15-aud/`.

## State and next step

- (2026-12-25 22:26 UTC) Brief and rules read. Lemma PC0 attempted from the statement alone (sketch in §1) before the
  author's proof was read; then the chain line by line (§2).
- (22:33:44 UTC) `thr` (thresholds, milliseconds) and runA (`pc` at 13 sets, then `pc0.py`) on the M4; runA finished
  before 22:33:56 UTC. (22:34:29 UTC) runB (`pc0b.py`, PID 64949) on the M4; finished before 22:35:08 UTC.
- §0–§4 written before the referee's report, its files and the author's programs were opened. §5 written after.
- Nothing runs.

## 0. Verdict

**PROVED AFTER REPAIR**, with the statement of Theorem M, the seven caps of Theorem SX, the entries of lo and hi of
Theorem MR, and the table **unchanged**. No counterexample, and no statement used outside its hypotheses. The
repairs are inside proofs:

1. **Theorem SX, first cap (the one the director knew).** With U := bτ³/(324.2B) as written, bB/U ≤ m/4 needs
   m ≤ K^(3/2)√(bB)/36.011, not /36 (rounding in the wrong direction, factor 1.0003).
2. **Theorem SX, fifth cap (a second one).** m·3L³/(4b) ≤ Kb^(1/3)B/4 needs m ≤ K·b^(1/21)B^(4/7)/(3·617796³)^(1/7)
   = …/354.77, not /354.6 (wrong direction, factor 1.0005 on m, 1.0035 on the term).
3. **Theorem MR, lo's third entry.** 2L ≤ U needs m ≥ 2·617796·2594·c_p³p^(4/3)/K⁵ = 3.20513·10⁹·…, not 3.205·10⁹·…
   (wrong direction, factor 1.00004).
4. **Lemma PC0, step (7):** Σ_blocks ℓ ≤ Σ_slopes P(q) needs that blocks of one slope share no point; not stated, true
   (supplied in §2).

**Repair of 1–3 (one line):** in the proofs of SX and MR use the unrounded constants of Corollaries PC and PC′:
the first-term coefficient 12^(1/3) = 2.28943 (2·12^(1/3) in PC′) and the second-term constant
33·4.79·√(2/3) + 132 = 261.06, i.e. U := bτ³/(324B), L := 613,370·bB/τ² in SX, and U := K³pB/(2592c_pm),
L := 613,370·c_p²p^(7/3)B/(K²m²) in MR. Then every cap and every entry as printed is implied with room (needed:
36, 52.46, 366.6, 214.10, 353.69, 1107.6 against the printed 36, 52.55, 369, 214.7, 354.6, 1111.6; lo: 3.180·10⁹,
9.814·10⁶, 6.924·10¹⁷, 1107.6 against 3.205·10⁹, 9.885·10⁶, 7.074·10¹⁷, 1111.6; hi: 390.6 against 393; and
K³ ≥ 10368c_p). Also without this, 1 and 2 are harmless (the pigeonhole needs only fewer than m/2 clusters; the three
Proposition A2 terms have total ≤ 0.751·Kb^(1/3)B), and 3 is absorbed by the same constants. My program gives the
**same covered intervals** with the printed and with the exact constants (§4).

**The one sentence the public record may state:** *at a prime base p and e = 1, for the block lengths s of the table
of `W3/C4-M15.md` §5 (e.g. 85 ≤ s ≤ 2018 at p = 2, 20 ≤ s ≤ 290 at p = 97; at the pinned prime bases with e = 1 exactly
those with 193 ≤ b < 1783), every rectangle on which the cube window depends on the column alone ((W\*)) has
|X|·|Y| ≤ 1000·p^(s+1/3), whatever the fibres.* It must not state (MF) (the s-range is bounded on both sides for
p ≥ 19 and by the scan end for p ≤ 17, and the constant is 1000), anything at composite bases, anything for s outside
the table, or anything about conjecture 4. It rests on Theorem S2 (separately audited, PROVED).

## 1. Lemma PC0 from the statement (before reading the proof)

My route, written from the statement only: S = {y₁ < … < y_n}, n_i the integer nearest f(y_i). For a triple with
gaps g, g′, span H = g + g′, the weights (g′, −H, g) give g′y₁² − Hy₂² + gy₃² = gg′H, so M = g′n₁ − Hn₂ + gn₃ ∈ ℤ is
within 2Hδ (strict) of a·gg′H > 0. If H < 1/(4δ), M > −1/2, so M ≥ 0; M ≠ 0 forces M ≥ 1 and a·gg′H > 1/2, and
gg′ ≤ H²/4 gives H > (2/a)^(1/3). Summing spans of the n − 2 consecutive triples (≤ 2N): non-flat triples number
< 2^(2/3)Na^(1/3) + 8Nδ. M = 0 is collinearity of (y_i, n_i); a run of flat triples is one line (two shared
points), n − 2 = #non-flat + Σ(ℓ − 2). For collinear points the line has rational slope u/q, the y's of the block
are ≡ mod q, and the first–middle–last combination is 0, so g₁g₂ < D. Slopes: secant slopes are within 2δ/q of f′
at a point of the block; two distinct rationals with denominators ≤ Q differ by ≥ 1/Q², and f′ moves by 2aN over I,
so the number of slopes is O(aNQ²) + 1 = O(Nδ) + 1 once Q ≍ √D. Per slope: the parallel lines c ∈ (1/q)ℤ meet the
δ-strip of the parabola g(y) = f(y) − (u/q)y in at most two intervals each. This is the author's skeleton; the
constants I did not fix before reading. I found no other route that gives the N·a^(1/3) + Nδ·√D shape.

## 2. The chain, line by line (verdicts)

**Definitions** (`W3/C4-Q.md` §1, `W3/BRIEF-C4M.md` lines 10–40): L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋, e = L − 2s,
B = b^s, U = b^(s+e), prefixes x ∈ [U/b, U), columns y ∈ [0, B), n = xB + y, window ⌊n³/b^L⌋ mod B. At e = 1:
b^L = bB², prefixes [B, bB), N_x = (b − 1)B. (W\*): for each y ∈ Y the window is the same for all x ∈ X. This is
the setting of [M13]–[M15] (checked).

| Statement | Verdict | Notes |
|---|---|---|
| [M13] Lemma 1 (a), (b) | proved as stated | T − ⌊T⌋ ∈ [0, 1) and equal windows mod B. |
| [M13] divided-difference weights | proved as stated | βu₁² − Pu₂² + αu₃² = m²αβP (checked at u = 0, mα, m(α+β)); Σ|w| = 2P. |
| [M13] Identity 1 | proved as stated | G leading coefficient 3dB/(bB²) = 3d/(bB) (checked). |
| [M13] Identity 2 | proved as stated | D leading coefficient 3δB²/(bB²) = 3δ/b; the c's cancel since the weights sum to 0. |
| [M13] Lemma Y3 (both forms) | proved as stated | j < 0 reduces to j = 0; the floor bound and w/Λ = 2(g₁+g₂)/(hB) checked. |
| [M13] Lemma X3 (both forms, as used in Theorem L) | proved as stated | w′/Λ′ = 2(h₁+h₂)/(kB) checked; Theorem L mixes the second-form first factor with ⌈2w′⌉, which is valid. |
| [M14] Proposition A2 | proved as stated | Expansion of Y3's second form; 1 + 2P/B ≤ 2 for P ≤ B/2. |
| [M11] Theorem S2, second form | not redone | `W3/C4-M11-AUDIT.md` §0 read: PROVED as stated (needs s ≥ 2, |Y| ≥ 2). |
| [M14] Proposition I | proved as stated | q = p^(s+1−v) (p ≠ 3), 3^(s−v) (p = 3); c_p values recomputed (c₂ 283.87, c₃ 646.29, c₅ 261.14, c₇ 271.78, c₁₁ 272.73); max over primes ≥ 5 is c₁₁ < 273 (real max 273.66 at p = 9 is not prime). |
| [M14] Corollary I | proved as stated | needs |Y| ≥ 2 (vacuous otherwise); μ ≤ s − 1. |
| [M14] Theorem L with the dated note (17.3) | proved as stated | ⌈2w′⌉ = 1 checked; |X| ≥ 25B^(3/4) ≥ 10 (√c_p ≥ 13.96, p^(3/4) ≥ 1.68); 15.05/2^(1/3) = 11.94, 14.86, 24.94/3^(1/3) = 17.29. n ≤ 2 is trivial in the statement; 2|X| ≤ 60B needs |Y| ≥ 2 (S2). |
| [M15] Lemma PC0 | proved after the repair I give (4 of §0) | below |
| [M15] Corollary PC | proved as stated | from the window myself; below |
| [M15] Corollary PC′ | proved as stated | below |
| [M15] Theorem SX | proved after repair (1, 2 of §0); statement unchanged | below |
| [M15] Theorem MR | proved after repair (3 of §0); statement unchanged | below; n ≤ 1 (Corollary I needs n ≥ 2) is trivial since hi ≤ Kp^(1/3)B/393 — not said by the author |
| [M15] the window, Theorem M, table | proved; table reproduced exactly (§4) | below |

**Lemma PC0, step by step.** (1) |Σw_iε_i| < (g′ + H + g)δ = 2Hδ: right. (2) *Sign of M_i:* for H ≤ 1/(4δ),
M_i > a·gg′H − 2Hδ ≥ −1/2, so M_i ≠ 0 means M_i ≥ 1 (the author's "> 1 − 2Hδ" silently uses this; correct);
negative M_i needs H > 1/(2δ) and is counted by the 8Nδ class. Every non-flat triple has span > W₀; spans sum to
(y_n + y_(n−1)) − (y₁ + y₂) ≤ 2N; 1/min(x, y) ≤ 1/x + 1/y gives the two terms. Right. (3) Collinearity ⇔ M = 0;
runs give lines; n − 2 = #non-flat + Σ(ℓ − 2) (each flat triple in exactly one run, a run of r triples is a block of
r + 2 points): right; q | Δy since gcd(u, q) = 1. (4) First/middle/last: the combination with weights (g₂, −σ, g₁)
is 0 on the collinear n's, so a·g₁g₂σ < 2σδ, g₁g₂ < D; min(g₁, g₂) < 2D/σ; positions y_first + kq with
0 < kq < 2D/σ number ≤ 2D/(qσ) at each end; ℓ ≤ min(σ/q + 1, 2 + 4D/(qσ)) ≤ 2 + 2√D/q (geometric mean): right.
(5) MVT on φ between two consecutive block points: |f′(ξ) − u/q| < 2δ/q; distinct slopes give
|f′(ξ₁) − f′(ξ₂)| ≥ 1/(q₁q₂) − 2δ(q₁ + q₂)/(q₁q₂) ≥ 1/(2q₁q₂) exactly when 4δ(q₁ + q₂) ≤ 1, which 8δQ₀ = 16δ√D ≤ 1
gives — **this is the only place the hypothesis enters** (step (6) uses its consequence δq ≤ 1/8 once more, for
"≤ 11/8 values"). One ξ per slope, all in I, pairwise ≥ 1/(4aQ₀²) apart: ≤ 4aNQ₀² + 1 = 32Nδ + 1. Right.
(6) c ∈ (1/q)ℤ, y ≡ r_c (mod q): right. t < −δ: empty. −δ ≤ t ≤ 2δ: ≤ 3δq + 1 ≤ 11/8 values (so in fact one), points
in |y − y\*| < √(1.5D), ≤ 2√1.5·√D/q + 1 = 2.4495√D/q + 1 (the printed 2.449 is rounded down; absorbed below).
t > 2δ: interval length (2δ/a)/(√((t+δ)/a) + √((t−δ)/a)) < 1.172δ/√(at) ≤ δ√2/√(at): right. A block line has ≥ 3
points in two intervals, so one interval holds two points ≥ q apart and has length > q: t < δD/q². Values in
(2δ, δD/q²) ∩ coset: ≤ δD/q + 1; t_j > (j − 1)/q. Sum: j = 1 term ≤ √(D/2)/q; j ≥ 2 terms ≤
δ√2·√q/(q√a)·2√(J − 1) ≤ 2δD/q (using δ√(δD)/√a = δD/√2); doubled plus 2J: √2√D/q + 4δD/q + 2δD/q + 2. Right.
P(q): (11/8)(2.4495√D/q + 1) + √2√D/q + 6δD/q + 2 = 4.7823√D/q + 6δD/q + 3.375 ≤ the printed P(q). Right.
(7) **Gap (repaired):** Σ_blocks ℓ ≤ Σ_slopes P(q) needs every S-point counted once per slope. Supply: two blocks
(maximal runs) overlap only if consecutive and then in exactly one point y_(j+2); if both lay on lines of one slope,
those lines share a point, hence coincide, and the triple (y_(j+1), y_(j+2), y_(j+3)) would be flat, contradicting
maximality. Distinct parallel lines are disjoint (n_y is unique), and blocks on one line are index-disjoint. With
q ≥ 1, P(q) ≤ 4.79√D + 6δD + 3.4. The lemma follows (n ≤ 2 trivially).

**Corollary PC (from the window myself).** For a common column y of x and x′ = x + d, the windows agree:
⌊n′³/N⌋ ≡ ⌊n³/N⌋ (mod B), N = bB², so G(y) := (n′³ − n³)/N ∈ Bℤ + (−1, 1) and ‖G(y)/B‖ < 1/B. n′ = n + dB:
G = (3dBn² + 3d²B²n + d³B³)/(bB²), and n = xB + y gives G/B = (3d/(bB²))y² + (linear in y) + const. So the common
columns lie in S of PC0 with N = B (the B integers 0 … B − 1), δ = 1/B, a = 3d/(bB²). D = 2bB/(3d), δD = 2b/(3d),
Na^(1/3) = (3d/b)^(1/3)B^(1/3), 8Nδ = 8, 32Nδ + 1 = 33; 16δ√D ≤ 1 ⇔ dB ≥ 512b/3 = 170.67b. Constants:
12^(1/3) = 2.2894, 33·4.79·√(2/3) = 129.06, 132b/d ≤ 132√(bB/d) (b ≤ dB), 10 + 112.2 = 122.2. Proved as stated.
**Corollary PC′.** z ∈ an interval of length ≤ (B − 1)/p^μ, N′ ≤ B/p^μ + 1, a′ = ap^(2μ), D′ = D/p^(2μ);
N′a′^(1/3) ≤ a^(1/3)Bp^(−μ/3)(1 + p^μ/B); 8N′δ ≤ 16; 32N′δ + 1 ≤ 33 for μ ≥ 1 (1/p^μ + 1/B ≤ 1);
4.79·√(2/3) = 3.911 ≤ 3.92; 18 + 112.2 = 130.2 ≤ 131; 132b/(dp^(2μ)) ≤ 132√(bB/d)p^(−μ) (b ≤ dBp^(2μ));
1 + p^μ/B ≤ 2. μ = 0 is PC, whose bound is below PC′'s. Proved as stated.

**Theorem SX.** m ≤ 11: mn ≤ 11B ≤ Kb^(1/3)B. Case (a): first term ≤ τ/3 iff d ≤ bτ³/((3·2.29)³B) = bτ³/(324.24B);
with U = bτ³/(324.2B) the rounded 2.29 overshoots by 1.00004, but the exact 12^(1/3) gives (3·12^(1/3))³ = 324,
so it holds (repair). Second term: 786² = 617,796, right. 123 ≤ τ/3 ⇔ third cap. Case (b): clusters: a cluster of
diameter ≥ L has a difference in [L, 2L) (the first point at distance ≥ L from the start is < 2L away), so diameter
< L; different clusters differ by ≥ L, hence (no difference in [L, U]) by > U; number < (b − 1)B/U + 1. **Cap 1:**
bB/U = 324.2m³/(K³bB) ≤ m/4 ⇔ m ≤ K^(3/2)√(bB)/36.011 — the printed 36 is the wrong direction. Harmless: with
U = bτ³/(324B) it is exact; and in any case "some cluster has ≥ 3 prefixes" needs only fewer than m/2 clusters,
which holds with room for m ≥ 12. Cap 2: (2·617796·324.2)^(1/5) = 52.545 ≤ 52.55, right. Span of a consecutive
triple in the cluster < L ≤ B/2 (cap 7: √1,235,592 = 1111.57 ≤ 1111.6, right), P ≤ σ, ΠP ≤ σ³/4, Π ≥ 1: A2 gives
n ≤ 4L + 3L³/(4b) + 8b/3 + 2, right. Cap 4: (16·617796)^(1/3) = 214.61 ≤ 214.7, right. **Cap 5:**
(3·617796³)^(1/7) = 354.77 > 354.6 — wrong direction; harmless (sum of the three terms ≤ (1/4 + 1.0035/4 + 1/4)·
Kb^(1/3)B; with the exact 261.06 the needed divisor is 353.69). Cap 6 exact. The use of A2 is within its
hypotheses (three prefixes of X, Y′ = Y, P ≤ B/2). Corollary PC's hypothesis dB ≥ 171b holds by B ≥ 171b.
**Statement unchanged.**

**Theorem MR.** Corollary I needs |Y| ≥ 2 and m ≥ (π²/2)A₀ (lo's first entry); for n ≤ 1, mn ≤ hi ≤ Kp^(1/3)B/393
(not said; trivial). p^μ ≥ P₀ = m²/(pc_pB); μ ≤ s − 1, so p^μ ≤ B as PC′ needs; if P₀ < 1, p^(−μ) ≤ 1 < 1/P₀ and the
inequalities still hold ("the case of a bound below 1" is harmless); μ = 0 goes to PC. U: (3·4.58)³ = 2593.9 ≤ 2594,
right (exact 2592). L: 262·√(pB/d)·pc_pB/m² ≤ τ/3 ⇔ d ≥ 617796c_p²p^(7/3)B/(K²m²), right. 131 ≤ τ/3 ⇔ m ≤
Kp^(1/3)B/393, right. Clusters: ≤ pB/U + 1 = 2594c_pm/K³ + 1 ≤ m/4 + 1 by K³ ≥ 10376c_p, right. **lo's third:**
2L ≤ U ⇔ m ≥ 3.20513·10⁹c_p³p^(4/3)/K⁵; printed 3.205·10⁹ is the wrong direction by 1.00004 (repair as in §0).
lo's fourth (9,884,736), fifth (3·617796³ = 7.07385·10¹⁷), sixth (1111.57) and hi's third: right. **Statement
unchanged.**

**The window and Theorem M.** m ≤ M_SX: SX (needs B ≥ 171p, K ≥ 11). M_SX < m < T₀: in [lo, hi] when M_SX ≥ lo
and hi ≥ T₀ (MR, needs B ≥ 171p, s ≥ 2, K³ ≥ 10376c_p, which holds for every p at K = 1000: 10376·646.3 < 10⁹).
m ≥ T₀: Theorem L, mn ≤ 2m + 17.3p^(1/3)B ≤ 77.3p^(1/3)B for n ≥ 2 (2m ≤ 60B by S2); n ≤ 1: mn ≤ (p − 1)B ≤
1000p^(1/3)B for p ≤ 31,600 (so also for the pinned b < 1783, beyond the table's p ≤ 101). n = 2 and m ≤ 11 are
inside SX/L. At every covered (p, s) of my run, hi = T₀ exactly (T₀ is hi's binding entry), B ≥ 171p (s ≥ 20),
and p = 2, 3 need nothing special (γ₂, c₃ are in Proposition I and Theorem L). **The three ranges cover every
rectangle at a covered (p, s).** Coverage beyond the scan end (ln pB = 1400) is not claimed by the table.

## 3. Tests [C] (own programs in `W3/c4m15-aud/`, run on the M4, from the statements as I verified them)

- **Corollary PC from the window** (`pc.c`, exact integers, u128): every pair x < x + d with dB ≥ 171b, at 13 sets:
  (2, 8), (2, 10), (3, 5), (3, 6), (5, 3), (5, 4), (7, 2), (7, 3), (11, 2), (13, 2) and composite (6, 3), (10, 2), (12, 2);
  32,385 to 3,121,251 pairs per set, 12.0 million pairs in all. **0 failures** of PC (exact and rounded forms), of
  PC′ with μ = 1 (largest class mod p, prime sets with B ≥ p²), and of the window fact ‖G(y)/B‖ < 1/B at every
  common column (11.8 million columns). Largest count/bound 0.0569 (exact form) at (3, 6), x = 729, d = 729, c = 27.
  Exhaustive over pairs at these sets. Output `pc.out`.
- **Lemma PC0** (`pc0.py`, `pc0b.py`, exact integer arithmetic for the count and for the hypothesis 512δ³ ≤ a):
  five families (random; collinear with slope u/q, q ≤ 40, δ at 0.999 of the hypothesis edge; exactly
  16δ√D = 1; large Nδ up to ≈ 330; the Corollary-PC shape), 1,500 + 3,000 cases each: **0 failures**, largest ratio
  0.061. `pc0b.py` also checks every intermediate claim (the M_i interval, #non-flat < 2N/W₀, the identity
  n − 2 = #non-flat + Σ(ℓ − 2), block length ≤ 2 + 2√D/q, #slopes ≤ 32Nδ + 1, points per slope ≤ P(q)): **0
  failures** in 14,673 cases (blocks up to 153 points, up to 15 slopes). Mutant (slope term dropped) fails 11 and 18
  times in the collinear family: the slope term is needed. Random, not exhaustive. Outputs `pc0.out`, `pc0b.out`.
- **Thresholds** (`thr.c`, long double logarithms, exact c_p): see §4.

## 4. My table against the author's

For every prime p ≤ 101 my covered intervals (author's criterion: B ≥ 171p, M_SX ≥ lo, hi ≥ T₀; scan to
ln(pB) ≤ 1400) are **identical entry by entry** to the table of `W3/C4-M15.md` §5: 85…≥2018, 58…≥1273, 43…≥868,
37…≥718, 32/30/28…≥582/544/493, 27…471, 26…438, 25…404, 25…395, 24…374, 23…362/357, 23…348, 22…337, 22…327/325/317,
21…312/310, 21…304/301/296, 20…290/287. Each is one interval. Same result with the exact constants (§0) in place of
the printed ones. The binding entries: at the lower end the fifth cap of SX against (π²/2)A₀; at the upper end the
first cap against (π²/2)A₀. Margins at the upper ends are small (ln-margin 0.0001 at (83, 301), 0.0002 at (61, 325)
and (89, 296)); the next s fails by 0.0002 to 0.0015: the ends are sharp but above long-double error (~10⁻¹⁵).
A refined criterion (m only up to min(N_x, 30B), the trivial bound m ≤ Kp^(1/3)) adds only the trivial small s
(2…10 at p = 2, 2…5 at p = 3, 2…3 at p = 5, s = 2 at p = 7, 11, 13), where every m ≤ min(N_x, 30B) is
≤ 1000p^(1/3), so mn ≤ 1000p^(1/3)B trivially; nothing new in the theorem's sense.
**Pinned prime bases** (L = ⌊(b + 3)/5⌋ odd, s = ⌊L/2⌋ ≥ 2, from `W3/C4-Q.md` §1): 108 with b ≤ 3000; covered
**60, exactly 193 ≤ b ≤ 1753** (i.e. 193 ≤ b < 1783), not covered 23, 43, 53, 73, 83, 103, 113, 163, 173 and every
b ≥ 1783. Same as the author's.

## 5. Comparison (written after §0–§4; referee report and author's program opened only now)

**With the referee (`W3/C4-M15-REFEREE.md`, interim version, read whole).** We agree on every verdict and on the
three substantive findings: the step-(7) disjointness sentence is missing and true (same argument); cap 1 (36 for
36.013) and cap 5 (354.6 for 354.78) are rounded the unsafe way and are harmless (same slack arguments: fewer than
m/2 clusters suffice; the A2 terms sum to ≤ 0.751·Kb^(1/3)B). Differences:
- **lo's third entry:** the referee calls 3.205·10⁹ safe, computing 2·786²·2593.9 = 3.2050·10⁹ with U at 2593.9; with
  the U the author's proof prints (2594) the entry needs 3.20513·10⁹, so it is unsafe by 0.004 % — a third unsafe
  rounding, equally harmless (U may be taken at 2593.9, or at 2592 with the exact 12^(1/3)). Bookkeeping only.
- **The repair:** the referee proposes 36 → 36.02, 354.6 → 354.8 (changing the statement's caps); I keep the printed
  caps and change the constants inside the proofs to the exact ones of Corollary PC (12^(1/3), 261.06), under which
  every printed cap and lo/hi entry is implied. Both repairs are valid; mine leaves Theorem SX's statement and the
  table literally unchanged, and my program checks that the table is the same either way.
- The referee's table and tests were pending at its interim report; mine reproduce the author's table exactly and
  test PC (12.0 million pairs) and PC0 (with every intermediate claim) with 0 failures.
- The referee's report has a stray line "RECTAB" in its §6 (line 271), presumably a placeholder for its table.
- On n ≤ 1 inside Theorem MR (Corollary I needs |Y| ≥ 2): the referee handles n ≤ 2 at Theorem M; I note that MR's
  own proof omits it (trivial).

**With the author's program (`W3/c4m15/thr15.c`, about ten lines read: its header and the cap/lo lines).** It uses the
printed constants, the same criterion (M_SX ≥ T₀, or M_SX ≥ lo and hi ≥ T₀, with B ≥ 171p, K³ ≥ 10376c_p) and a
tolerance 10⁻¹² on hi ≥ T₀ (needed because hi = T₀ exactly when T₀ binds). My long-double program with no tolerance
(hi is computed as the minimum including T₀ itself) gives the same intervals.

## 6. Coverage; slips; what runs

**Read whole:** `W3/BRIEF-C4M15-AUDIT.md`, `TOOLS/IVORY-RULES.md`, `W3/BRIEF-C4M.md`, `W3/C4-M13.md`, `W3/C4-M14.md`,
`W3/C4-M15.md`, `W3/C4-M15-REFEREE.md` (after §0–§4). **Read in part:** `W3/C4-Q.md` (§1, lines 91–121),
`W3/C4-M11.md` (§2, lines 54–129: Steps 1–4 and the statement of Theorem S2), `W3/C4-M11-AUDIT.md` (lines 1–25: state
and verdict), `W3/c4m15/thr15.c` (header and the cap/lo lines, after §0–§4). **Not read:** `W3/c4m15/pc15.c`, the
author's outputs, `W3/c4m15-ref/` (any file), `EXPERIMENTS.md`, `W3/BRIEF-C4M15.md`.

**Slips.** (1) runA's child PIDs were not recorded: the chain (`pc` at 13 sets, then `pc0.py`) finished in about ten
seconds, before my PID-recording call; only its driver PID 64862 is in `runA.pids`. runB (PID 64949) was a single
process. (2) `pc0b.py` was produced from `pc0.py` by a string edit with python on ivory (`-I -B`, file handling only,
no computation). (3) Lemma X3 and the "second forms" of [M13] were checked only as far as Theorem L uses them; the
Corollaries Y3\*, X3\* and §3–§6 of [M13] were not audited (not in the chain).

**What runs:** nothing. On the M4 (folder w3-c4m-aud3) PIDs 64862 and 64949 were not alive at 22:37:16 UTC; on ivory
nothing of mine runs (checked at the same time). Nothing was computed on ivory.
