# PR 180 (`effective-strip`, read at 86aa8dec): referee A

State (14:23 UTC): FINAL. The `lemmas.py` run ended killed (exit 137, SIGKILL, cause not visible) with no output; its lemmas are UNTESTED by me; nothing of mine is running on the M4 or ivory.

## Verdict

**PROVED AS STATED** (all three statements), with expository slips only. I followed NOTES.md line by line (§§0-4)
and the cited passages it uses with constants extracted (C4.26 §§1-3 in `short-periods`, C4.25 §§2-3 in
`uniform-columns`, C4.21 §1 in `column-fibres`), and recomputed every constant and every exponent of u in exact
arithmetic (`A/ledger.py`, 138 lines, all hold; output `A/out_ledger.txt`). **No gap, no counterexample, no failed
ledger line.** Lines with margin 0 are equalities the text uses as such (b₀^8 = K, n₀ ≥ u^(H₀/3−6), the group
exponent −3, t ≤ b^(2/3)u^900, Z ≤ 48); every other margin is at least 0.6 u-exponents, and every explicit
constant (π² bounds, 3^(1/3), 6^(1/3), the Lagrange factor 32768) is absorbed by at most one power of u ≥ 2^40.

Per statement:
- **K = 2^(2^96035) for every b ≥ 2, 1 ≤ s ≤ 7:** proved as stated (b < b₀ trivially; b ≥ b₀ by (A)).
- **Under (A), s = 1: mn < b^(4/3 − 1/48000):** proved as stated (§§1, 3, 4).
- **Under (A), 2 ≤ s ≤ 7: mn ≤ 1000·b^(1/3)·B, with 1000 exactly:** proved as stated (§§1, 2). The final
  contradiction is against nμ ≤ 3(2·48)^(1/3) + 1 < 14.8; 1000 is not 1000 + something.
- **Every b ≥ b₀ satisfies (A):** proved as stated (with a large margin: b ≥ 2^(2^96021) already suffices).

**The record may state:** "For every b ≥ 2 and 1 ≤ s ≤ 7, every (W\*) rectangle at e = 1 (X ⊂ [B, bB),
Y ⊂ [0, B), |Y| ≥ 2, no fibre hypothesis) has |X||Y| ≤ K·b^(1/3)·B with K = 2^(2^96035); for every b with
u = b^(1/48000) ≥ 2^40 and τ(b) ≤ u (in particular every b ≥ 2^(2^96032)) the bound holds with 1000 at
2 ≤ s ≤ 7 and as |X||Y| < b^(4/3 − 1/48000) at s = 1 (contributed; written; Lean holds four auxiliary
inequalities only). With C4.23 and C4.25: |X||Y| ≤ K·b^(1/3)·B for every b ≥ 2, s ≥ 1, e = 1." **It must not
state:** 1000 in the strip 210 ≤ b with (A) failing (in particular for every 210 ≤ b < 2^1,920,000, s ≤ 7);
anything on the actual lists; anything on conjecture 4; that the theorem was tested on data or proved in Lean.

## (a) Object and junction

Hypotheses = those of C4.26 word for word (NOTES l. 13-18: e = 1 window, X ⊂ [B, bB), Y ⊂ [0, B), n ≥ 2, no fibre
condition); the reformulation via P_y(x) = (x + y/B)³/b in one half-open bin of width 1/B is exact. Composite
bases, prime powers, 3 | b and small b are all inside: small b by the trivial count; (A)-bases by the proof, whose
only base-dependent losses are τ(b), 2^ω(b), 3^ω(b), ω(b)4^ω(b), Γ, all bounded by fixed powers of u under (A)
(2^ω ≤ τ ≤ u, 3^ω ≤ u^(log₂3) ≤ u², ω4^ω ≤ u³, Γ ≤ √2·2^ω ≤ 2u). Junction: C4.23 (b ≤ 209, every s, 1000),
C4.25 (b ≥ 210, s ≥ 8, 1000), this (every b, s ≤ 7, K): **one constant max(1000, K) = K for every b ≥ 2, s ≥ 1.**
1000 is proved: b ≤ 209 all s; b ≥ 210, s ≥ 8; and every (A)-base at 1 ≤ s ≤ 7 (at s = 1 the bound
b^(4/3)/u is below b^(1/3)B). 1000 is NOT proved for non-(A) bases b ≥ 210 at s ≤ 7.

## (b) Removing (A) (re-derived)

For p ≥ 2^96000, a + 1 ≤ 2^a ≤ p^(a/96000). For p < 2^96000, a = 96000j + r: a + 1 ≤ 96000(j + 1) ≤ 2^17·2^j ≤
2^17·p^(a/96000) (96000 < 2^17, j + 1 ≤ 2^j). Fewer than 2^96000 such primes, so τ(b) ≤ 2^(17·2^96000)·b^(1/96000).
τ(b) ≤ b^(1/48000) then needs log₂b ≥ 96000·17·2^96000 = 1,632,000·2^96000 ≤ 2^21·2^96000; b₀ has
log₂b₀ = 2^96032 (the text's "17·96000 ≤ 2^32" is correct and loose). u ≥ 2^40 needs log₂b ≥ 1,920,000: immediate.
Below b₀: m ≤ (b − 1)B, n ≤ B give mn/(b^(1/3)B) ≤ b^(2/3)B ≤ b^(2/3+7) < b^8 < b₀^8 = 2^(8·2^96032) =
2^(2^96035) = K. Exact.
**Small (A)-bases.** I checked every step for size conditions that (A) might not give at the least (A)-base
(b = 2^1,920,000 when τ permits): every numerical condition used is of the form c ≤ u^k with c ≤ 2^15 or a
comparison of u-exponents with a margin ≥ 0.95 (ledger). Conditions like H = ⌊b^(1/4)⌋ ≥ b^(1/4)/2, H/u^447 ≥ 16,
N ε ≤ 1, B ≥ 6C, QD ≤ bB hold at every b with u ≥ 2^40. None fails for size reasons.

## (c) Implicit constants: none used

Words searched in NOTES: no O, ≪, o(1), "sufficiently large" or "eventually". "negligible" occurs once (§2, l. 225:
12u^16 covering intervals, each ≤ u^(−500) by (5)) and is followed by the explicit sum (< 1). The cited passages do
contain asymptotic language (C4.26 §1 item 2 "O(1 + Nε)", §3 "J ≥ 2 eventually", "m ≥ 6Q eventually", "QD ≤ bB
eventually", every b^(o(1))); the text replaces each by an explicit quantity and I checked each against the cited
proof:
- **§1 second estimate** (20 + 2Vλ^(1/3) + 2R; exceptions 2Vλ^(1/3) + 8Vε + 2J; 12J intervals of length R): from
  C4.25 §3 (4) with p = 1 (2 + 2^(2/3)Vλ^(1/3) + 8Vε + 2R + 10Vε ≤ 20 + ... at Vε ≤ 1) and its consequence 1
  (≤ 2(J − 1) crossing triples, 12J intervals). Exact.
- **(1)**: λ = 3dL²/(bB²), ε = C/B, R = √(2CbB/(3d))/L ≤ √(CbB/d)/L: recomputed from the y² coefficient 3d/(bB²).
- **(2), pre-summation bounds of C4.26 §2**: small profile (2L/dᵢ targets)·(3^ω dᵢ^(2/3) classes)·(1 + B/t²) ≤
  2·3^ω(b + bt²/B) (dᵢ ≥ 1); both large: 3^ω min(T², b^(2/3))(1 + B/T²) ≤ 3^ω(b^(2/3) + B); per pair ≤
  2·3^ω(B + b + bT²/B) (t ≤ T); τ(b)² pairs: 2·τ²·3^ω ≤ 2u^4. Capped valuations (3p^(2w) roots at 3w < k,
  p^(k−⌈k/3⌉) at the cap), p = 3 (difference quotient 3·unit) and zero targets are inside the cited counts
  unchanged. s = 1: T ≤ √b gives 2u^4(2b + T²) ≤ 6u^4 b; T > √b, the rotation count: ≤ b first points,
  ≤ 3b²/T² integral pairs (j ≤ gcd(3,T²)b/T² per r), and per column per sign Σ_z (3b/t)(6 gcd(z,t)b/t) ≤ 18bτ(t)
  (|z| < t²/b; j-choices gcd(3,t)b/t ≤ 3b/t, the 174-B slip repaired); total b + 3b² /T² + 72bτ(b) ≤ u^5 b.
- **Selector C ≤ ω4^ω** (C4.26 §3: last unit witness per prime of q, main term 4^ω2^(−k) ≥ 2^ω against error < 2^ω):
  as cited; ω ≤ log₂u gives ≤ u³.
- **Fejér/trapezoid bound** (C4.21 §1 before absorption, with arc C/B ≤ 1/(2J₀), J₀ = ⌊B/(2C)⌋ ≥ B/(3C) ≥ 2 since
  B ≥ 6C): the three terms with prefactor: (π²/4)(2R₀)(3C/B) ≤ 1.5π²u³b ≤ 18u³b; (π²/4)(2u)(2bB)/√q = π²u√(bBG) ≤
  12u√(3bBM); (π⁴√2/16)(bB)^(3/2)/R₀ ≤ (π⁴√2/8)√(bB) ≤ 17.3√(bB) ≤ 24√(bB). Γ = √2∏(1 + p^(−1/2)) ≤ √2·2^ω ≤ 2u.
  Sum ≤ u^5√(bBM), so Z ≤ u^10; q = 1 gives Z ≤ 3. Exact.

## (d) Ledger (exponents of u; b = u^48000; full table in `A/out_ledger.txt`)

| Line | Claimed | Mine (exact) | Margin |
|---|---|---|---|
| (2) | τ²·2·3^ω ≤ u^5 | 2u^4 | 0.97 |
| §2 (3) | T ≤ u^18 b^(2−3/(2(s+1))) | u-exp 2 + 10(3/2 − 1/(s+1)) + log_u 18 ≤ 15.875 (s = 7) | ≥ 2.1 |
| §2 (3) | m ≤ u^42 B < b^(1/4)B | s = 2: bT²/B ≤ u^36 B exactly (exp 2 = s); s ≥ 3 smaller | 11958 |
| §2 k/m | u^5 b^(5/6−s/2+1/36) < 1/2 | s = 2: 5 − 6666.7 (geometric mean of the two M bounds) | ≥ 6661 |
| (5) | 6u^27 b^(−5/108), 6u^7 b^(−5/108), 2b^(−1/72), 20μ ≤ u^(−500) | −2195.1, −2215.1, −666.6, −3999.9 vs −501 | ≥ 165.6 |
| (6) | εR ≤ u^24 b^(−1/2) ≤ 1/24; R/N ≤ u^8 b^(−1/2) | 24 + 0.13 vs 24000 | 23975 |
| (6)-(7) | W ≤ u², D₁ ≤ u^13, 2D₁ ≤ u^16, K₁ ≤ u^14, cells ≤ u^15, span ≤ u^20 b^(−1/2) | 1.1, 12.05, 13.05, 13.08, 13.15, 14.05 | ≥ 0.9 |
| §2 end | Z ≤ 48; nμ ≤ 3·96^(1/3) + 1 | 14.74 < 1000 | — |
| (8) | H₀/3 − 1 ≤ a ≤ H₀ + 5; n₀ ≥ u^(H₀/3−6) | exact | 0 (identity) |
| (10) | j ≤ a − H₀/3 + 2 | 3840 ≤ u | 0.7 (log_u 3840 ≤ 0.3) |
| §3 gap | β − (2j + 2) = 4H₀ − 3a + j − 11 > 0 | ≥ H₀ − 26 + j at a = H₀ + 5 | ≥ 47974 |
| §3 gap | 36 d^(1/3)/u^j + 122 < n/u | d^(1/3)/u^j ≤ n₀u^(−2) exactly; 24·3^(1/3) ≤ 36 | ≥ 15993 |
| §3 groups | 2a − 2H₀ − j + 11 ≤ −3 | case 1: −3 − j; case 2 (j ≥ 24): −3 | 0 (exact; 4 ≤ u needs 0.05) |
| §3 one group | 7a/3 − 13H₀/9 + 7, H₀/2, 2a − 7H₀/6 + 6 < a − 100 | a ∈ [2H₀/3 − 7, H₀ + 5] (47 ≤ u added) | ≥ 5219 |
| (11) | εR ≤ 2√2/u^25, 3d^(1/3) + 20 < n/2 | exact | ≥ 1.9 |
| §3 distances | m′ ≥ b/u^58; ≤ u^84 bins; ≤ u^51 values; b/u^194 starts | 57.05, 83, 50.05, 193.05 | ≥ 0.95 |
| spread | v ≥ u^82: 3(d/v)^(1/3) + 10 < n/80; b/√d ≤ b/u^24 | −23/3 vs −6 − 0.23 | ≥ 1.4 |
| (12) | b/u^385 starts; w ≥ b/u^60 | 194 + 164 + 26 = 384; 59.07 | ≥ 0.93 |
| (13) l = 3 | 6·448 + 1 < 48000/4 − 1 | 2689 + 0.075 vs 12000 | 9311 |
| (14) i = 3 | ‖Dw³/b‖ ≤ u^4100 b^(−7/4) < 1/b | u^(2688+1341+1)·8 ≤ u^4030.1; then 4100 < 36000 | 69.9; 31900 |
| t | t ≤ b^(2/3)u^900 | 2700/3 = 900 (D ≤ u^2688 in fact) | 0 (12 with 2688) |
| quadratic | u^4100 b^(−3/2) < b^(−4/3)u^(−1800) | 5900 < 8000 | 2100 |
| t | t ≤ u^1392 | t² ≤ 3·u^2700·u^82: 1391.03 | 0.97 |
| final | b/u^1777 starts; l = 1, r = 1780; 1782 < 4799 | 1777.05 ≤ 1780; 1782.08 vs 4800 | ≥ 2.9 |
| final | D′ ≤ u^1781; error u^3600 b^(−19/10) | u^(1781+1780+1)·2 = u^3562.03 | 37.97 |
| final | ≤ u^3601 b^(1/10) residues; ≤ u^900 columns each | 3600.05; 890.6 | 0.95; 9.4 |
| final | n ≤ u^4501 b^(1/10) < b^(1/3)/u^6 | 4507 vs 11200 | 6693 |

All 138 lines hold (`A/ledger.py`; constants c are converted to u-exponents by c ≤ 2^bitlen(c) ≤ u^(bitlen/40)).

## (e) §3, the iteration (re-derived)

- **The union estimate (new).** Re-derived: merge and clip to p disjoint intervals; the points of the list inside one
  interval are a contiguous run of the global list, so each consecutive triple inside an interval is a consecutive
  triple of the global list; a point of the union not covered globally is (i) one of the two ends of its interval
  (2p), (ii) the middle of a nonflat triple (spans inside an interval sum to ≤ twice its length, each nonflat span
  ≥ min((2/λ)^(1/3), 1/(4ε)): ≤ 2^(2/3)V′λ^(1/3) + 8V′ε), or (iii) the middle of a flat triple crossing a cut
  (≤ 2(J − 1) globally); flat triples inside a cell are covered by the global 12J intervals. Correct; the text's
  2V′λ^(1/3) and 2J are slightly generous. Tested exactly (below).
- **Advance step**: d ∈ [u^(2j+2), u^β], C = L = 1 on the whole range: R ≤ b/√d ≤ b/u^(j+1), εR ≤ 1/u, J = 1 (Vε = 1);
  exceptions ≤ 24·3^(1/3)d^(1/3)/u^j + 96 + 24 + 2 ≤ 36n₀/u² + 122 < n/u. The 12 new intervals replace the old ones:
  the count of intervals does not multiply. Column loss over at most 48,000 steps: 48000/u < 1/160 (Lean
  `coverMass`), so every cover holds > n/160 > 24 columns and a cover at j = H₀ (12 intervals of length 1) is
  impossible.
- **No gap, β ≤ 2H₀**: group starts > u^β apart in [b, b²): ≤ 1 + u^(2H₀−β) groups of ≤ 1 + u^(2j+2) prefixes
  (the 174-B slip "1 + b^(2−β)" is repaired); 2a − 2H₀ − j + 11 ≤ −3 in both starting cases (case 1 from
  a ≤ H₀ − 7; case 2 from a ≤ H₀ + 5 and j ≥ 24). **No gap, β > 2H₀**: X in length u^(2j+2), a ≤ 2j + 3, with (10)
  a ≥ 2H₀/3 − 7; δ ≤ 2b/n₀ ≤ u^(a−H₀/3+2); λ = 3δ/b², R ≤ √b; pieces of length ≤ b ("the actual piece lengths",
  repairing the 174-B cell-length slip); 2·3^(1/3) ≤ 3; the three exponents recomputed (ledger). Lean `noCover`
  checks exactly this alternative structure with the exponents as hypotheses (I read it: the hypotheses match the
  written alternatives, with 47 ≤ u and 4 ≤ u converted to +1).
- (11), the repeated distance, spread, the progression (12): re-derived (ledger rows; slope of I_y(x) − I_y(x*) is
  6d(x − x*)/b², recomputed; the 16-cell determinant is 2·(b/16)·(4/b) = 1/2).

## (f) §4, interpolation and rounding (re-derived)

- (13)/(14): sites = narrowest window of l + 1 consecutive elements of J: span ≤ lH/(|J| − l) ≤ 3.7u^r ≤ 8u^r
  (|J| ≥ 16). D = Vandermonde ≤ (8u^r)^p ≤ u^(p(r+1)); every Lagrange denominator divides D, so A = D·interpolant
  has integer coefficients, and translating by an integer keeps them integral ("original coordinates": correct).
  Numerator coefficients ≤ 2^l(8u^r)^l, D/denominator ≤ (8u^r)^(p−l): coefficients of E ≤ 2(l+1)2^l(8u^r)^p/b;
  on [−H, H]: |E| ≤ (l+1)²2^(l+1)8^p u^(pr)H^l/b ≤ u^(p(r+1)+1)H^l/b ≤ 1/4 ((l+1)²2^(l+1)8^p ≤ 2^26 ≤ u^(p+1)).
  On J, E is within 2D/b of an integer and |E| ≤ 1/4, so |E| ≤ 2D/b. Second interpolation at rank-spaced sites
  (spacing ≥ ⌊(|J| − 1)/l⌋ ≥ H/(3.7u^r) ≥ H/(8u^r)): |[j^i]E| ≤ (l+1)2^(l+1)8^l u^(rl) D/(bH^i), and
  (l+1)2^(l+1)8^l = 32768 ≤ u. So (14) holds.
- **Roundings flagged on 174, each repaired here (not restated):** cell determinant now 4(K₁/B)·B/(8K₁) = 1/2
  (174-C); the omitted 2Wh/√q term is gone by "summing the actual lengths", total ≤ bB (174-A slip 1);
  gcd(3, t)b/t ≤ 3b/t (174-B slip 1); group count 1 + u^(2H₀−β) (174-B slip 3); pieces of length ≤ b (174-B slip 4);
  H = ⌊b^(1/4)⌋ ≥ b^(1/4)/2 and the subtraction give the factor 8 (stated); "including the last shorter block"
  (block count ≤ 3bu^60/H). The k/m step (174-A slip 2) is still terse; it holds (geometric mean of the bounds from
  M ≥ 1 and from Z ≤ u^10).
- "Two exact denominators": b | Dw³ (u^4100 b^(−7/4) < 1/b), gcd(b, w³) | gcd(b, w)³, t³ ≤ Db², t ≤ b^(2/3)u^900;
  with b = gt, w = gw′, gcd(w′, t) = 1: ‖3D(y − y₀)w′²/t²‖ < 1/t² forces t² | 3D(y − y₀), t² | 3Dg_Y, g_Y < u^82,
  t ≤ u^1392. Final count: θ_y = 3(2r₀by + y²)k/b² recomputed by expansion; one target of y² + 2r₀by modulo
  Q = b²/gcd(3D′, b²) per residue; ≤ 2b/√Q + 2^ω ≤ 2√3u^890.5 + u ≤ u^900. Correct.

## (g) §2, lengths two to seven (re-derived)

(3): all of it (ledger). The case M ∤ B is harmless (N = B/M real, z ∈ [0, N) integral; U ≤ bB/M needs only
M | bB, true since M | G | bB). (4): middle term 2·6^(1/3)(kZ/v)^(1/3)V/N ≤ 4(...), using μ³hB/(bM) = Z (recomputed);
2μR ≤ 2b^(−1/72) from k ≥ μ²bB b^(1/36)/(Mv)². (6): 2·3^(1/3) ≤ 3; J₁-exclusion. Exact divisibility: pigeonhole
j ≤ D₁; weights (c′, −(a′+c′), a′) give Δ on x² and 0 on x (recomputed); U < B/K₁ exact; otherwise cells: the
contradiction sums to ≤ u^15(μ + u^(−500)) < 1. Then q | Δ, m ≤ 2bB/√q + 2^ω + m/8 < 2bB/√q + m/2, Z ≤ 16G/M ≤ 48
(Lean `recover`), closest gap ≤ 2h, (6): nμ ≤ 3·96^(1/3) + 1 < 14.8 < 1000. s = 2: T exponent 3/2 gives
bT²/B ≤ u^36 B exactly at the boundary; s = 7: exponent 29/16, far inside. **The constant is exactly 1000.**

## (h) Data (own code; M4, one process, nice 19)

- `A/ledger.py` (exact Fractions): 138 lines, 0 failures (`A/out_ledger.txt`).
- `A/lemmas.py`: (U) the §1 union estimate, the cited 12-per-cell cover (greedy minimum cover by closed intervals of
  length R), the 2(J − 1) crossing bound and the short count, on quadratics with εR ≤ 1/24 at N ≤ 3000, β near
  rationals of denominator ≤ 29 (many flat triples), unions: random (p = 1..12), the maximal uncovered runs, single
  cells, the whole domain, unit intervals at uncovered points; mutants (no 2p, no 8V′ε, no global cover, no 2J,
  short count without 20) that must fail somewhere. (I) (13)/(14) at l = 1, 3 with u = 2^15, b satisfying (13),
  adversarial J (evenly spread at minimal size, two clusters, pairs, random) inside multiples of q ≤ 30, the proof's
  own D; mutant D = 1. **Result: the run (started 14:11 UTC) was killed with exit 137 (SIGKILL) before printing
  anything (all output was buffered to the end), seen at the single look at 14:23 UTC; `A/out_lemmas.txt` holds only
  `exit 137`. So: 0 cases recorded, 0 failures recorded, 0 of 7 mutants shown caught. The union estimate, the
  short count and (13)/(14) are therefore re-derived by hand only, not tested by me.** Not re-run (one look).
- Not testable: the theorem (b ≥ 2^1,920,000); the covering lemma (2) beyond what 174-A tested (roots ≤ 2p^(e/2)).

## Lean (read, not compiled by me) and check.py (read, not run)

`Effective.lean` (97 lines). Scan of rule 5: only four `#print axioms` lines; no sorry, admit, axiom, opaque,
native_decide, extern, implemented_by, IO, #eval, run_cmd, macro, syntax, elab, initialize. Statements:
`coverMass` (u ≥ 2^40, j ≤ 48000 ⇒ 1/160 < 1/80 − (j −ℕ j₀)/u); `noCover` (the iteration GIVEN the per-step
alternatives and (10) as hypotheses: conditional on all the geometric estimates, as the notes say); `recover`
(m ≤ 2A/r + e, e ≤ m/2, A = r²G, G ≤ 3M ⇒ m²/(AM) ≤ 48); `roundBound` (t ≤ u^32900, |z| ≤ u^(4100−72000) ⇒
|z|t² < 1; 32900 = 32000 + 900 and 72000 = 3H₀/2 match the text). It proves none of the counts, (1), (2), the
interpolation lemma or the theorem. Observation for the compile agent: the first import reads
`Mathlib.Basic.Real.Basic`, where Mathlib's usual module is `Mathlib.Data.Real.Basic`; I could not check whether the
pinned Mathlib has that path. `check.py` (123 lines) checks exponent budgets, the cell cover and union estimate on
samples, and column pairs at small b; it tests ingredients only, as it says.

## Slips (expository; no statement changes)

1. §4: D ≤ u^2688 is what the lemma gives; "u^2700" is a harmless round-up (t ≤ u^1392 holds with either).
2. §1: the text states the nonflat term as 2V′λ^(1/3) and 2J; the proof gives 2^(2/3)V′λ^(1/3) and 2(J − 1).
3. "Removing (A)": the number of primes below 2^96000 is bounded by 2^96000 silently; "17·96000 ≤ 2^32" is loose
   (2^21 suffices).
4. §2: the k/m bound (geometric mean of the two lower bounds for M) is still unexplained, as on 174.

## Rule breaches of my own

None known. All computation on the M4 inside my folder (busy count read before each start: 0, 0). Nothing written
under /tmp on ivory.

Run status (14:23 UTC): final; `lemmas.py` killed (exit 137), no results; nothing running.
