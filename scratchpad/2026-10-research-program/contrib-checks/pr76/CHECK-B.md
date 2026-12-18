# PR 76 (`divisor-ranks`, issue 75): referee B (written 2026-12-18 13:09–13:20 UTC)

Work files: `contrib-checks/pr76/B/` (FIRST.md written before reading the proof; own programs `rank_exh.c`,
`rank_adv.py`, `ledger_b.py`, `units_b.py`, `extra_b.py`; outputs `*.out`). Computation on the M4 in
`~/claude/contrib-check-pr76-b/` (one process, nice 19); nothing of mine left running there or on ivory.
The contributed programs (`bounds.py`, `test.py`, `reproduce.sh`) were read in part, not run, not copied.
No Lean compiled (B). Lean files scanned: no `sorry`, `admit`, `axiom`, `native_decide`, `#eval`, `IO`,
`unsafe`, `extern`, `macro`, `elab`, `opaque`; only `#print axioms` lines.

## Verdicts

**(i) Local result: PROVED AS STATED** (on top of XII15's lemmas A–H, R′, T, Proposition 6 and Corollary A as
checked in their readings, which this text uses unchanged; I verified that each is used with its own hypotheses).

**(ii) Synthesis: the logic is complete; PROVED AS A CONDITIONAL STATEMENT**, with the inputs listed below.
Every open (class, shape) cell lands in exactly one input, each used in its stated range or re-proved here at
9·10¹² (the three re-proofs §5.1–§5.3 checked numerically below; §5.3's algebra is cited from #68 as read there).

## Recordable statements

(i) For every m = b − 1 ≥ 9·10¹²: no digit x with gcd(x, m) = 1 has J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉; if moreover
5 ∤ m and m ≢ 2 (mod 4), a digit with an end ≥ ⌈m/10⌉ is in one of the eleven classes (3;1;9), (4;1;8), (4;1;16),
(4;2;16), (7;1;49), (8;1;64), (9;1;27), (9;1;54), (9;2;27), (9;2;54), (9;3;27) (written (g; Q; |τ|),
Q·x³ = g·m·A + τ, gcd(Q, A) = 1); hence XII16 Corollary 12 (no nice two-run number when m₆ = m/(2^v₂3^v₃) > 10,560)
holds from 9·10¹² (with XII16 L₀, L′ from 1.02·10¹⁰, [V], [C3], [C4], [C8], [C9] at P ≥ m/9 ≥ 10¹²).

(ii) IF the inputs below hold, THEN no base with b − 1 ≥ 9·10¹² has a nice two-run number:
- (i) above — re-proved here at 9·10¹²;
- XII14 Proposition V; XII16 Theorem L₀ (class digits, from 1.02·10¹⁰), its table and Proposition L′; [C3] (P ≥
  44,184,955), [C4] (P ≥ 4·10⁶), [C8] (P ≥ 2·10⁶), [C9] (P ≥ 4,775,437); XII15 Lemma T, Proposition 6 (from 10¹²) —
  cited in their own ranges;
- the rows C12.35 (3^e, e ≥ 16), C12.37 (2^e, e ≥ 24), C12.38 (4·3^j, j ≥ 14), C12.39+C12.40 (9·2^i, i ≥ 21),
  C12.41 (3·2^i, i ≥ 23); C12.46 (2^i·3^j, i, j ≥ 3, 1.6·10⁷ < m < 10¹⁶) and C12.45 (m ≥ 10¹⁶) — cited in their
  own ranges;
- g = 9 with 7 ≤ m₆ ≤ 10,560: C12.48's local theorem with R ≥ 7,000·H (`Hit.lean` `nine`) — re-proved here at
  9·10¹²;
- (4; 2; 16): C12.47 §§1.2–4 with §1.1 replaced by §5.2's zero-mode test at bar .1 (r ≤ 21) — re-proved here at
  9·10¹²;
- (7; 1; 49) at m = 7·2^i, i ≥ 41: C12.49's argument with §5.3's rows — re-proved here at 9·10¹² (numerical rows
  and size conditions; algebra as in #68/#72 readings).

### Cells (m ≥ 9·10¹², 5 ∤ m, m ≢ 2 mod 4; otherwise [V])

| cell | closed by |
|---|---|
| unit digit | (i) |
| non-class non-unit digit | (i) |
| m₆ > 10,560 (all classes: then m = 3P, 4P, 8P, 9P) | (i) + L₀ + L′ + [C3]/[C4]/[C8]/[C9] |
| m₆ = 1 (m = 2^i·3^j: 2^e, 3^e, 4·3^j, 3·2^i, 9·2^i, 2·3^j, i, j ≥ 3) | rows; [V]; C12.46 (< 10¹⁶), C12.45 (≥ 10¹⁶) |
| 7 ≤ m₆ ≤ 10,560, (3;1;9), (4;1;8), (4;1;16) | table: only GP or m₆ = 1: empty |
| 7 ≤ m₆ ≤ 10,560, (8;1;64) | table: none |
| 7 ≤ m₆ ≤ 10,560, (4;2;16) (2^e·H′, H′ ≤ 2,177) | §5.2 |
| 7 ≤ m₆ ≤ 10,560, the five g = 9 classes (3^f·W, 2^e·3^f·H) | §5.1 |
| (7;1;49) at 7·2^e (m₆ = 7; 7·2^40 < 9·10¹² ≤ 7·2^41) | §5.3, i ≥ 41 |

## (a) The four-rank lemma

Proved here independently: for distinct integers a₁ < … < a_k (k = 3, 4), G_i = gcd(Z, a_i), Z·V(a) =
Σ_i ±Z·Π_{j≠i}a_j·V(a without a_i) (expansion of the Vandermonde along the column of ones) and each term is
divisible by G_i·Π_{j≠i}G_j; so ΠG_i | Z·|V|, and |V| ≤ L³/4 (k = 3), L⁶/27 (k = 4) for diameter ≤ L. Ranks:
G₃³ ≤ ZL³/4, G₄⁴ ≤ ZL⁶/27 give V and U as stated (with 1/Z ≤ a = d₊Q₊²/M since Z ≥ m/(dQ²)). Correct for zero and
negative letters. Blocks: central −40…40 ∖ {0} has diameter 80, outer blocks 79. The weighted estimate (1) then
follows as written (top two per block at the non-small rate, third at V, the rest at U; axes via r ≥ Z/|j| with R a
unit mod Z; the line excluded); `Ranks.lean` states exactly the two inequalities used.
Numerical attack (`rank_exh.c`, `rank_adv.py`): divisibility ΠG | Z·V for every Z ≤ 1,500, every 3- and 4-set of
diameter ≤ 20 with negative/zero letters (1.54·10⁹ sets): 0 failures; the k = 3 bound is attained (ratio 1.000000,
Z = 2), k = 4 at most 0.2222. Structured Z (2⁴⁰, 3²⁵, 7¹⁴, primorial to 37, 16!, 2²⁰3¹², lcm(1..30), smooth) with
the base chosen by CRT to maximise ΠG for every offset set of diameter ≤ 40: 0 divisibility failures, worst
27ΠG/(ZD⁶) = 0.2409. In situ (random Z ~10¹²–10¹³ incl. smooth/prime-power, unit R, 93,600 actual blocks; and 285
CRT-planted cases with four large primes dividing four letters of one block): 0 violations.

## (b) Unit lines and diagonal, exact directed-rounding arithmetic at M = 9·10¹² (N = 20,000 terms + rigorous tails)

All plateau/support conditions hold. Costs (upper) vs claimed, margin/cost as interval (lower end rigorous; upper end
from a lower evaluation of the same formula), least M at which the line still holds with these tails:
- first pass g = 1: margin 1314.79e-6, cost ∈ [1211.7, 1240.0]e-6 (claimed ≤ 1253); ratio ∈ [1.0603, 1.0851];
  least M ≈ 7.49·10¹². **This is the binding line of the whole text.**
- rows 1–4: ratios ≥ 1.745, 1.765, 1.272, 1.255 (least M 2.06, 2.19, 4.92, 5.38·10¹²);
- row 5 (Q = t = 4): cost ∈ [11345, 11637]e-6, ratio ∈ [1.134, 1.163], least M ≈ 6.43·10¹²; plateau slack only
  1.0·10⁻⁶ (p − c = .079801 vs D + 2/M = .0798 + 8.5/M);
- row 6: ratio ≥ 2.15; row 7: μ ≥ .030725, √r|ln| ≤ 17.23, J = 18, (4) value 5,669,065,584 < M;
- row 8 (1, 8), refined: ratio ≥ 5.41.
- diagonal, caps 10, 6, 5 (claimed 10, 7, 5). Ratio intervals: **Q = 1, r = 5: [1.01719, 1.01745]** (claimed ≥
  1.016252), r = 6: [1.0519, 1.0522], r = 7–10 ≥ 1.25; r = 4: [0.98117, 0.98141] (left, as claimed).
  **Q = 2, r = 3: [1.03971, 1.03994]**; **Q = 3, r = 2: [1.02992, 1.03015]**. Least M for all excluded r:
  2.69, 2.29, 3.69·10¹². Plateau slack 10⁻⁴ in each.
Unit algebra: identical to XII15 Proposition 5′ (same r sets {1..4}, {1, 2}, {1}); the off-diagonal bound
m | r·s·Q²(l + n) re-derived (cancel X, a unit).
Non-unit rows (for the synthesis): first pass g = 3, 4, 7, 8, 9 ratios ≥ 2.45, 2.47, 4.78, 5.61, 4.68; §4
projection rows all hold (weakest g = 3, Q 8…60: ratio ≥ 1.137, least M ≈ 6.21·10¹²); zero-mode rows J = 47, 27,
11, 10, 9 as claimed, 57 pairs, all D < .85, none a rational cube.

## (c) Re-proofs used at 9·10¹²

- §5.1: `nine` matches C12.48's theorem with 50,000·H → 7,000·H. The change: increments in (D/16, D/8) over 16
  steps (512C ≤ D, i.e. m ≥ 55,296H²) instead of (D/32, D/16) over 32 (4096C ≤ D); the target (0, D/8] and the drift
  < 7/8 are unchanged; I re-derived the wrap argument and 6Hi ≤ R, l + 2R − a < H + 7R/3 < m/20. Exact: R = m/(9H) ≥
  10¹²/H ≥ 94,696,969.7 > 73,920,000 = 7,000·10,560, i.e. holds for H ≤ 11,952; 9·7,000·10,560² =
  7,025,356,800,000 < 9·10¹².
- §5.2: zero mode .12075, cost ≤ .0072295, μ ≥ .11352, √r|ln| ≤ 4.663 → line ±(1, −1), r ≤ 21, R ≤ 21 (least M
  ≈ 7.12·10¹²). Sweep at N = 3·10⁶, S = 2R² ≤ 882: S/N = 2.9·10⁻⁴ < 1/380, 24S + 12 < N, 28S + 12 < N, N > 4S,
  9S/N < .024, 9·98/N < .0003, 400/N < .01: all of #64's size uses hold.
- §5.3: i ≥ 41. Rows at M = 9·10¹² (d = 7): costs ≤ 1466, 18948, 22833, 67162, 22494, 21327 (·10⁻⁶) vs margins
  4765.7, 44000, 40000, 70000, 30000, 70000: **tight row β, Q ≥ 4 / t ≥ 14: ratio ≥ 1.0423 at 9·10¹², ≥ 1.302 at
  7·2^41**. Size conditions 49(.098 − 23/M) > 4, 245(.083 − 7/M) > 7, Q₊f + (Q₊+1)/M < ρ: hold.

## Gaps, slips

None that affects the result. Slips: Q = 2 diagonal cap is 6, not 7 (only conservative); the §3 statement "row
seven gives J = 18" is right (17.23 here, 17.5 with the text's tails).

## Not checked

XII15/XII16 lemmas beyond confirming their hypotheses; the cited row results and cofactor theorems; #68's algebra
for §5.3 (windows, cross-run, parity) beyond the numerical rows and listed size conditions; #64's §4.1 table (cited,
threshold-free); the Lean compile (A's job); no exact digit controls near 9·10¹² (out of reach).
