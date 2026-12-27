# Pull request 190 (grid-repair, issue 189), referee B

Lean not compiled by me. I did not read the other referee's files. Programs and outputs: `contrib-checks/pr190/B/`
(`FIRST.md` written before reading the proof; `consts.py` + `consts.out`; `tests.py` + `tests.out`, `tests.err`).
Computation on the M4 in `~/claude/contrib-check-pr190-b/` only.

## Errors first

**None found.** No step fails, no gap that needs a new argument, no counterexample. Slips only (last section).

## Verdict

**PROVED, WITH THE INPUTS CITED** (written; the new part after the triple is carried by Lean from explicit
inputs, compiled elsewhere, not by me). The statement holds as claimed for every b ≥ 130^8, hence on the whole
missing interval b > (1000/121)^40, with constant 1000 and n ≥ 2, provided C4.29 §1, §3 and the start of §4 are
as both pr188 referees found them (sound), and the C4.28 lemmas `pair`, `pointExists`, `Point.exclude` are as
compiled (`compile-2026-12-26g`). C4.29 §2, which only one referee had re-derived, I re-derived: sound.

Per section:

| Part | Verdict | How |
|---|---|---|
| Statement / (a) | sound; matches `columns` | read, matched hypothesis by hypothesis |
| C4.29 §2, (1) | sound, both bounds | re-derived from M16 §1, M17 §1, C4.23 §1; Γ bounds by my exact computation |
| C4.29 §1, §3, §4 start | used exactly as proved | read; §4 start re-derived (Dirichlet step, ia = jc ⇒ a/g, c/g ≤ D) |
| Handoff (c) | sound (one factor 2 of slack) | re-derived; tested on real floors (D) |
| Line / box (d) | sound | re-derived; tested (A) |
| Rank choices (e) | sound | re-derived; tested at large b (E) |
| Windows again (f) | sound; hypotheses of `Point.exclude` matched one by one | re-derived; tested (B), (C) |
| Lean statements (g) | as described; scan clean | read (statements of `columns`, `repair`, `gridLine`, `twoDigits`; also `box`, `scales`, `progression`) |
| Script (h) | nothing in the proof rests on it beyond two exact comparisons, recomputed | read |
| Kill rules (j) | met | read |

## (a) The statement and `Lumen.Grid.columns`

Window: `window b B x y = (x*B+y)^3/(b*B^2) % B` with B = b², i.e. ⌊(xB + y)³/(bB²)⌋ mod B, the same as C4.29 and
(W*) of `W3/C4-PROVE.md` §1 (⌊n³/b^L⌋ mod B, L = 2s + e = 5). Threshold: L/550² = 1000/121 exactly; T² > L needs
550·b^(1/80) > √L, i.e. b > (1000/121)^40 ≈ 4.8819·10^36, and at b ≤ that value T² ≤ 550²·(1000/121) = L (closed);
130^8 ≈ 8.157·10^16 < (1000/121)^40 (exact, `consts.out`).

`columns` in ordinary mathematics: for naturals b ≥ 130^8, y₀, Δ, K, finite X with every x < b³, finite Y with
y₀ ≤ y < b² for y ∈ Y, equal windows for all x, u ∈ X and y ∈ Y, integers E_y with |3Δ(y − y₀) − b³E_y| ≤ bK; with
G = gcd(b³, gcd_y 3(y − y₀)), M = G / gcd(G, 3): if 0 < ΔG, ΔG < b³, 0 < K, 625000·K·b³·M ≤ m², m^24 ≤ 130^24·b^37·M^12
and m³ ≤ 17³·b^7, then (mn)³ ≤ 1000³·b^7 (m = |X|, n = |Y| as finsets). Hypothesis against delivery:

| `columns` | delivered by | exact? |
|---|---|---|
| x < b³, y₀ ≤ y < b² | X ⊂ [B, bB), Y ⊂ [0, B), y₀ = min Y | yes (weaker: no lower bound on x, y₀ any lower bound) |
| G, M | NOTES "Inputs" = C4.29 §2 at s = 2 (bB = b³) | identical, ℕ-subtraction harmless as y₀ ≤ y |
| m³ ≤ 17³b^7 | C4.29 §1, μ ≤ 17 (closed) | yes; §1 needs n ≥ 2 |
| m^24 ≤ 130^24 b^37 M^12 | (1): T ≤ 130·b^(1/24), m = T·b^(3/2)·√M | yes (24th power of a closed bound) |
| 625000·K·b³·M ≤ m² | K = 4D, D = ⌊T²/L⌋ ≤ T²/L, m² = T²b³M | yes, closed; 4/L = 1/625000 |
| 0 < K | D ≥ 1 because T² > L | yes |
| 0 < ΔG < b³ | handoff display | yes, strict as required |
| \|3Δ(y − y₀) − b³E_y\| ≤ bK | handoff (derived strict, used closed) | yes |

The conclusion is (|X|·|Y|)³ ≤ 1000³·b^7 on the actual finite sets. Lean needs neither n ≥ 2 nor the lower ends
of the ranges; the written inputs do (§1, §2).

## (b) The cited inputs; C4.29 §2 re-derived

**My derivation of (1).** Combination: for each prime p | q = bB/G some column has u_y/G a unit at p (v_p(G) =
min_y v_p(u_y) when v_p(G) < v_p(bB)); with witnesses ordered and each prime given to the last unit witness,
later witnesses vanish mod p, so the coefficient of the current one avoids one residue per assigned prime; a
coefficient in [1, (j + 1)2^j] exists (CRT count error < 2^j, main term ≥ 2^j as Π(1 − 1/p_i) ≥ 1/(j + 1));
C₀ ≤ (ω + 1)2^ω ≤ 6√b (checked exactly for ω ≤ 59 on max(210, primorial), growth argument beyond). Then
gcd(bB, Σc_y u_y) = G, so the leading coefficient has reduced denominator q, and each column's fractional parts lie
in one half-open bin of width 1/B, so ‖f − θ‖ < C₀/B on X. Kernel: Fejér F_J ≥ 27J/(4π²) > 2J/3 on ‖v‖ ≤ 1/(3J)
(81 > 8π²), J₀ = ⌊B/(3C₀)⌋ ≥ B/(4C₀) as B ≥ 12C₀. Weight: (1/N)·1_[B−N+1,bB) * 1_[0,N), N = R₀ = (b − 1)B, equal to 1
on [B, bB), mass 2N − 1, |ŵ(ξ)| ≤ 1/(4N‖ξ‖²). Complete sums (M16 Steps 3, I redid the expansion and |G|² ≤ gcd(2,q′)q′):
|T_h| ≤ √(g_h/Q_h)(W₀ + π²Q_h²/(4N)), the linear coefficient arbitrary (it only shifts the frequency grid); divisor
average (M17 Step 4: √gcd(h,q) = Σ_{d|gcd} g(d), g ≥ 0, sum ≤ HΠ(1 + p^(−1/2)), the factor g_h absorbed by √2);
partial summation gives the factor (J − 1)/2. Hence m ≤ (3/2)(W₀/J₀ + ΓW₀/√q + π²√2 r³/(4R₀)) as printed. Terms:
12(b − 1)C₀ ≤ 72b^(3/2) ≤ 72r (s = 2: r = b^(3/2)); 3(b − 1)B·Γ·√(G/(bB)) ≤ 3√3·Γ·r√M (G ≤ 3M); (3π²√2/8)·(210/209)
= 5.2592 ≤ 6. So T ≤ 78 + 3√3Γ ≤ 78 + 5.2Γ (27 ≤ 27.04).

**Γ by my exact computation** (`consts.py`, rational upper bounds of p^(−1/2) via isqrt, max(1, ·) per prime,
monotone tail): Γ^24/b ≤ 0.1357·12^24 (12 primes kept, up to 37; first factor below one at 41) and
Γ^80/b ≤ 0.5635·90^80 (46 primes, up to 199; first below one at 211). The kept counts match C4.29's "12 and 46".
78 ≤ 67.6·b^(1/24) at b ≥ 210 ((78/67.6)^24 ≤ 210), 67.6 + 5.2·12 = 130, 82 + 5.2·90 = 550. **(1) holds.**

**Nothing downstream of the wrong line is used.** The new text uses from C4.29 §4 only: T² > L (first paragraph,
pair two ranks apart, C = 1, 2/(m − 2) ≤ 2.1/m for m ≥ 42), D = ⌊T²/L⌋ ≥ 1, the triple of span ≤ 2.1h, the
approximation |ia − jc| ≤ c/(D + 1) with weight i + j ≤ 2D ≤ T²/1250000, the exclusion of ia ≠ jc via (2), and
from ia = jc: c/g | i ≤ D and a/g ≤ c/g. It does not use U, the grid product, n ≤ 1 + (2b + 3)K/M, or q | Δ. The
near-integer test and ΔG < b³ are re-derived in the new text (and by me). (2) itself uses both halves of (1)
(550^26 ≤ 130^8·1250000^9 in §3), so both bounds are load-bearing, as the assignment says.

## (c) The handoff (re-derived)

625000·K·b³·M ≤ m²: K = 4D ≤ 4T²/L = T²/625000. ΔG: Δ = (ac/g)(a + c) with ac/g = a·(c/g) ≤ D·(a + c) and
a + c ≤ 2.1h, so Δ ≤ D(2.1h)²; the printed 2D is a harmless factor 2 of slack (it holds for every triple the
citation gives, either gap order). With G ≤ 3M, D ≤ T²/L and h²T²M = b³: 0 < ΔG ≤ 26.46·b³/L < b³. Weights on
x, x + a, x + a + c: (c, −a − c, a)/g are integers (g | a, c), sum 0, Σw_i x_i = 0, Σw_i x_i² = ac(a + c)/g = Δ,
Σ|w_i| = 2(a + c)/g ≤ 4D = K. P_y − P_{y₀} = (3(y − y₀)/b³)x² + (linear) + const (cubes cancel; bB = b³). Fractional
parts of P_y on X lie in [β_y, β_y + 1/B); the centre subtraction cancels in the weighted sum (Σw = 0) and each
P_y − P_{y₀} error is in (−1/B, 1/B); so 3Δ(y − y₀)/b³ = E_y + η, |η| < K/B, and |3Δ(y − y₀) − b³E_y| < bK (B = b²).
The closed form used by Lean is weaker. Tested on real floors (block D below).

## (d) Two independent points or one progression (re-derived)

M | b³ (G | b³) and M | y − y₀ (if 3 | G, G/3 | y − y₀; else G | 3(y − y₀) with gcd(G, 3) = 1). R_z = Az − Qe_z,
MR_z = 3Δ(y − y₀) − b³E_y, so M|R_z| ≤ bK. R₀ = 0 forced (|b³e₀| ≤ bK < b³), and if every R_z = 0 then b³ | Δu_y for all
y, so b³ | ΔG, contradicting 0 < ΔG < b³: some R_x ≠ 0 with x > 0. b³M·D_ij = (Mj)(MR_i) − (Mi)(MR_j) (identity
checked), so M|D_ij| ≤ 2b²·bK/b³ = 2K. With D_xy ≠ 0: M ≤ 2K; (z, e_z) ↦ (D_xz, D_yz) is linear with determinant
D_xy (up to sign), injective; n ≤ (4K + 1)² ≤ 25K². Chain: m⁶ = T⁶b⁹M³ ≤ b^10M³ (T⁶ ≤ 130⁶b^(1/4) ≤ b iff b ≥ 130^8);
K ≤ 130²b^(1/12)/625000 ≤ b^(1/12); (mn)⁶ ≤ b^10·(2K)³·25⁶K^12 = 8·25⁶b^10K^15 ≤ 8·25⁶b^14 < 1000⁶b^14. M ≤ 2K enters
only as M³ ≤ 8K³: correct. Collinear case: D_xz = 0 for all z gives xR_z = zR_x; |R_x|/x = u/v reduced; v | z;
|R_z| = wu ≥ w, so w ≤ ⌊bK/M⌋; V = Mv and Vw = Mz = y − y₀ < b², so w ≤ ⌊b²/V⌋. Afterwards only V ≥ M, VW ≤ b², MW ≤ bK are used
(checked in `repair`/`progression`: those three and W ≤ b²).

## (e) Rank choices (re-derived)

m ≥ 3 (n ≤ b² gives m > 1000b^(1/3)); n ≥ 59 ≥ 55 (μ ≤ 17). From m ≤ b^(5/3)√M (equivalent to m⁶ ≤ b^10M³):
(mn)^j/m^(j−1) for j = 2, 3, 5 gives the three lower bounds (the second uses K² ≤ b^(2/3)). k − 1 = ⌊8000b³/(n²V²)⌋
< m/2 by the first bound with V ≥ M, so k ≤ 1 + m/2 < m (m ≥ 3); p ≥ 1, 54p ≤ n − 1, n ≤ 54p + 54 ≤ 108p.
8000b³ < kn²V² ≤ 8000b³ + n²V² (floor). Allowances: V²W³ ≤ b⁴·bK/M and mn³M > 10⁹b³K² ≥ 10368b³K;
b³W³ ≤ b⁶K³/M³ ≤ b⁷/M³ and mn⁵M² > 10^15b⁵. Multiplying by 5184W³/n² and adding: 5184kV²W³ ≤ b²mn³, including
the rounding term n²V² and k = 1. `pair` (C4.28) needs only 0 < k < |X| and x ≤ b³; it gives k ≤ d and
m·d ≤ 2k·b³: the "≤ 1 + m/2" is not needed there.

## (f) The windows again (re-derived)

Equal windows at y: (uB + y)³ − (xB + y)³ = B·N, N = 3dy² + 3B(u² − x²)y + B²(u³ − x³), and the floor difference is a
multiple of B, so |N − b³B·j| < b³ (modulus q₀B = b⁵, error q₀ = b³): exactly `pointExists` with b·B = b³. y = y₀ + Vw:
`recenter` gives coefficients aV², 2ay₀V + LV, ay₀² + Ly₀ + C, same modulus and error. a = 3dV² ≥ 3kV²,
p ≥ n/108: ap² ≥ 3kn²V²/11664 > 2b³ since kn²V² > 8000b³ > 7776b³. For 9pδ ≤ W: nδ ≤ 108pδ ≤ 12W,
aδ³ ≤ 3(2kb³/m)V²·1728W³/n³ = 10368kb³V²W³/(mn³) ≤ 2b³·b² = 2b³B. Selection (as in `packWidth`): ranks 0..54p
exist (54p < n); one of nine 6p-spans has value width ≤ (w_(54p) − w_0)/9 ≤ W/9; inside its first 2p and last 2p
ranks a two-step span of width ≤ W/(9p); middle ranks r + 2p, r + 3p, r + 4p differ by ≥ p in value (distinct
integers); first triple ends at rank ≤ r + 2p, last starts at ≥ r + 4p, ends ≤ r + 6p. `Point.exclude` as stated in
`LumenPacking.lean` asks exactly: q > 0, A > 0, p > 0, 2q < Ap², nine points a < b < c ≤ u, u + p ≤ v, v + p ≤ w,
w ≤ d < e < f, 9(f − a) ≤ B, A(c − a)³ ≤ 2qB, A(f − d)³ ≤ 2qB, each point an integer pair with
|Ax² + Lx + C − qBz| ≤ q. All matched (9(f − a) ≤ W ≤ b² = B). **No density hypothesis**: true of the lemma as stated;
the nine points are arbitrary points of the curve family.

## (g) Lean statements (read, not compiled by me)

- `gridLine`: b, M > 0; every z ∈ S has Mz ≤ b²; M·Q = b³; M|Az − Qe(z)| ≤ bK on S; some x ∈ S, x > 0 with
  Ax − Qe(x) ≠ 0. Then (M ≤ 2K and |S| ≤ (4K + 1)²) or some v > 0 divides every z ∈ S with M(z/v) ≤ bK. Carries (d).
- `repair`: b ≥ 1, M ≥ 1, K > 0, K⁶ ≤ b, m⁶ ≤ b^10M³, m ≥ 3, |S| ≥ 55, x < b³, Mz ≤ b², the linear test, hne, equal
  windows at y₀ + Mz ⇒ (m|S|)³ ≤ 1000³b⁷. Carries (d) to (f) (via `box`, `scales`, `curve`, `cube`, `progression`).
- `twoDigits`: b ≥ 130^8 and the inputs as in `columns` but on S and e; derives m⁶ ≤ b^10M³, K⁶ ≤ b (`fromT`),
  m ≥ 3 and |S| ≥ 55 from a violation, then `repair`.
- `columns`: as in (a); removes the common divisor, builds S = {(y − y₀)/M}, finds hne from ¬ b³ | Δ·3(y − y₀).
- Scan of the brief's rule 5 over all five files: no hit for #eval, run_cmd, IO, unsafe, initialize, implemented_by,
  extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque. Plain `decide` on small numerals only.
What Lean does not carry: §§1–3 of C4.29, the start of §4, the handoff (derivation of E_y, Δ, K and the two
inequalities on them), and the soundness of C4.28's lemmas beyond their compile.

## (h) The script (read, not run)

The proof rests on `check.py` only for 130^8 < (1000/121)^40 and L/550² = 1000/121: both recomputed (`consts.out`).
Everything else in it is control. Its `old_exponent` uses r = b^(1/6) and reproduces the corrected sign; I recomputed
the control independently (below).

## (i) Tests with my own programs (M4; `tests.py`)

Each block checks the true claim on every instance and counts how often a deliberately wrong variant (mutant)
fails; a mutant that never fails would mean the block cannot see that kind of error.

- **A, line / independent step** (b = 2..30, every M | b³ with M ≤ b², K ∈ {1, 2, 3, 5}, eight values of A; S = all
  z with an admissible e, every second one, the first five, a random seven; e the lower and the upper admissible
  integer where two exist). Checks M|D_ij| ≤ 2K, M ≤ 2K, injectivity, n ≤ (4K + 1)², x·R_z = z·R_x, v | z, w ≤ |R_z|,
  w ≤ W, V ≥ M, VW ≤ b², MW ≤ bK. Mutants: M|D| ≤ K; n ≤ (2K + 1)²; v = x unreduced; wV ≤ bK.
- **B, rank selection** (every n = 55..432, W ∈ {n − 1, 3n, 1000n}; one far point, sparse random, equally spaced,
  random clumps, front-loaded geometric). Checks 54p < n ≤ 108p, the nine orderings of `Point.exclude`, 9(f − a) ≤ W,
  9p(c − a) ≤ W, 9p(f − d) ≤ W. Mutants: first span instead of the narrowest; middle gaps ≥ p + 1; p = ⌊n/54⌋;
  18pδ ≤ W.
- **C, change of variables on real floors** (b = 2..9, B = b², every y, consecutive or next-but-one prefixes with equal
  windows, random V ≤ B, y = y₀ + Vw). Checks B·N = cube difference, |N − b⁵j| < b³, the recentred polynomial.
  Mutants: error b² instead of b³; quadratic coefficient 3dV instead of 3dV².
- **D, the handoff on real floors** (b = 3..8, every column pair y₀ < y, every consecutive triple of prefixes with
  both windows equal). Checks the exact identity Σw_i(P_y − P_{y₀})(x_i) = 3Δ(y − y₀)/b³ (fractions) and
  |3Δ(y − y₀) − b³E| < b·Σ|w_i|. Mutants: weights in the wrong order (a, −a − c, c)/g; error bK/4.
- **E, scales at b = ⌊(1000/121)^40⌋ + 1, 10^60, 10^240** (M ∈ {1, 2, 3, 8, 10³, 10⁶}, K with K⁶ ≤ b, m at the
  sixth-root cap and smaller, n the least violating size, four values of V). Checks 1 ≤ k < m, 54p < n ≤ 108p,
  8000b³ < kn²V² ≤ 8000b³ + n²V², 5184kV²W³ ≤ b²mn³, ap² > 2b³ at d = k, aδ³ ≤ 2b³B at d = 2kb³/m, δ = ⌊W/(9p)⌋.
  Mutant: k without the "+1".
- **Negative control at b = 10^60** (`consts.out`): M = 1, T = 1600, K = 4, both bounds of (1) hold; the printed old
  line gives 17.0000 < 1000, the raw grid bound 17 + (2b + 3)KT·b^(−5/6) = 1.28·10^14 and the corrected
  17 + 12T³b^(1/6)/L = 1.97·10^14: wrong < 1000 < raw ≤ corrected. At the same point the hypotheses of `columns`
  on T, K, m hold (m = 1600·10^90 exactly).

What the tests can show: that the local implications hold on all instances generated, at the closed endpoint and
with M ∤ b², and that the checks would have caught the listed kinds of error. What they cannot show: anything about
a real violating rectangle (none exists to test; the statement binds only at b > 4.88·10^36 or b ≥ 130^8), the
cited §§1–3, or the Fourier estimate; block E uses artificial inputs, not realised windows.

**Results** (`B/tests.out`, exit 0, `tests.err` empty, read once at 03:48 UTC): **no failure of any true claim.**
- A: 23,626 cases with a nonzero R (21,436 collinear, 7,124 of them with v > 1; 2,190 independent) + 51,582 all-zero
  controls; 1,610 with M ∤ b², 8,090 attaining M|R_z| = bK. Mutants failed: M|D| ≤ K 406, v = x 10,343, wV ≤ bK 4,226;
  **n ≤ (2K + 1)² never failed** (the independent sets are small; that mutant is not seen by this block).
- B: 4,875 lists. Mutants failed: first span 454, middle gaps ≥ p + 1 3,147, p = ⌊n/54⌋ 90;
  **18pδ ≤ W never failed** (the factor 9p is not tight on these lists).
- C: 90,664 equal-window pairs. Mutants failed: error b² 67,226, coefficient 3dV 42,959.
- D: 17,583 triples, none with error ≥ b(K − 1). Mutant error bK/4 failed 1,477; **swapped weights never failed**
  (that mutant does not test the order, so the order rests on my algebra in (c)).
- E: 576 parameter sets (288 with k = 1, 288 with k > 1). The mutant without the "+1" failed on all 576.

## (j) Kill rules of issue 189 (read only)

Uniform estimate on the whole missing interval: yes (b ≥ 130^8). Cell count, spacing, residues, ceilings, endpoints:
tracked (floors of k, p, W, closed ≤ bK, endpoint sharing in the selection). Actual powers of b through the
contradiction: yes (integer powers in Lean). Exact arithmetic / Lean for the critical inequalities: yes. Negative
control for the old error: present and correct. Concentrated and sparse sets: present. No claim on s = 1 or
listing: respected. "Including exactly two columns": n ≥ 2 covered (n ≤ 54 is excluded by μ ≤ 17 alone).

## The sentence the record may state

For every integer b > (1000/121)^40 (indeed every b ≥ 130^8), B = b², X ⊂ [B, bB), Y ⊂ [0, B) with |Y| ≥ 2: if
⌊(xB + y)³/(bB²)⌋ mod B is constant on X for each y ∈ Y, then |X|·|Y| ≤ 1000·b^(1/3)·B ((mn)³ ≤ 1000³b⁷). Level:
written, checked twice (both referees); the new step after the short triple is in Lean from explicit inputs
(`Lumen.Grid.columns`, subject to the compile report), the inputs (C4.29 §§1–3 and the start of §4) in writing,
checked by both pr188 referees, and C4.29 §2 now re-derived by two referees. With C4.23, C4.25, C4.29: constant 1000
for every s ≥ 2 at every base b ≥ 2 (|Y| ≥ 2), no condition (A). Answers the s = 2 half of OPEN item 2(i).

Must not state: anything on s = 1 (item 2(i)'s s = 1 part stays open), on one column (false there, C4.28), on
listing, or that conjecture 4 is decided. Must not state that the whole proof is in Lean.

## Slips

1. NOTES, handoff: "0 < ΔG ≤ (2.1h)²·2D·3M". True, but the 2 is slack: ac/g = a·(c/g) ≤ D(a + c), so
   Δ ≤ D·(2.1h)² and ΔG ≤ 13.23·b³/L. No effect.
2. `GridColumns.lean`, docstring of `columns`: "Conditional on the estimates of §§1–2 and the short triple output of
   §4". The triple also needs §3's exclusion (2) (and through it both halves of (1)); NOTES itself says §§1–3.
3. NOTES, statement: "for every integer b > (1000/121)^40". The proof needs only b ≥ 130^8 (≈ 8.16·10^16); the
   record may state either; the overlap with C4.29's range is harmless.
4. NOTES: "n ≥ 55 since 54·17 < 1000" gives in fact n ≥ 59 (n > 1000/17); 55 is what is used. No effect.
5. NOTES: "The variable length case here fixes s = 2, independently of the pinned root length." Unclear wording;
   what is meant (and true) is that this is (W*) at e = 1, s = 2 as a family over b, as in C4.23 to C4.29, not the
   pinned problem (whose s at such b is about b/10).
6. My own: none known; no rule breach (no computation on ivory beyond file handling, nothing under /tmp, one detached
   M4 process with recorded PID, looked at once when due).
