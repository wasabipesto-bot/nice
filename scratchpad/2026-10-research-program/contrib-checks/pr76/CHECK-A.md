# PR 76 (`divisor-ranks`, issue 75), referee A (written 2026-12-18 13:01 UTC)

Read in `~/projects/niceness-conjectures/contrib/lumen/divisor-ranks/` (PROOF.md, NOTES.md, Ranks.lean, Hit.lean in
full; bounds.py read, not run, not copied; test.py and reproduce.sh not run). My files: `contrib-checks/pr76/A/`
(`FIRST.md`; `ledger.py` → `ledger.out`; `checks2.py` → `checks2.out`; `AxCheck.lean`; `lean/build/*.log`).
Computation on eventeo in `~/research/contrib-check-pr76-a/` (one process at a time, nice 15, ulimit -v 3 GB; Python
stdlib); Lean in `~/research/contrib-check-pr76-a/lean/`. I did not read referee B's files.

## Verdicts

**(i) Local result: PROVED AS STATED** (at m ≥ 9·10¹², with the cited XII15/XII16 statements in their own ranges).
Every line of the ledger was recomputed with my own program in exact rational arithmetic with rigorous tails; every
row passes; the formula (1) and the rank lemma were derived independently (below). No gap that changes a step.

**(ii) Synthesis (§5): the LOGIC IS CORRECT**: every (class, shape) cell left open by Theorem L₀'s table and
Proposition L′ at m ≥ 9·10¹² lands in exactly one input, each used at a threshold ≤ 9·10¹² at which it is stated or
re-proved. The size-dependent parts of §§5.1–5.3 were recomputed at 9·10¹²; the threshold-free algebra of #64
(§§1.2–4) and #68 (§§1–5, with XII8 Lemmas 1, 3) is cited, not re-read by me.

## Recordable statements

**(i) Local result.** Let m = b − 1 ≥ 9·10¹². (a) No unit digit has J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉. (b) If 5 ∤ m and
m ≢ 2 (mod 4), every interior digit with an end ≥ ⌈m/10⌉ has (g; Q; t) in the eleven classes (3;1;3), (4;1;2),
(4;1;4), (4;2;4), (7;1;7), (8;1;8), (9;1;3), (9;1;6), (9;2;3), (9;2;6), (9;3;3) (t = |τ|/g). (c) Hence XII16
Corollary 12 holds from 9·10¹²: no nice two-run number when the part H of m prime to 6 exceeds 10,560.
Inputs cited in their own ranges: XII15 Lemmas A–H, Corollaries A, D, Lemma R′ (generic), Lemma T (m ≥ 9),
Proposition 5′'s algebra (threshold-free), Proposition 6 (m ≥ 10¹²); XII14 Proposition V; XII2 §0 [C12]; XII5 §0,
Lemma 1; XII16 Theorem L₀, Proposition L′ (from 1.02·10¹⁰), [C3], [C4], [C8], [C9] (P ≥ 44,184,955; here P ≥ 10¹²).

**(ii) Synthesis (conditional).** IF
1. XII14 Proposition V (5 | m or m ≡ 2 mod 4: no nice number) — cited, no threshold;
2. the local result (i), including Corollary 12 for H > 10,560 — **re-proved here at 9·10¹²**;
3. XII16 Theorem L₀ with its §6 table and Proposition L′ — cited in its own range (from 1.02·10¹⁰);
4. H = 1: C12.35 (3^e, e ≥ 16), C12.37 (2^e, e ≥ 24), C12.38 (4·3^j, j ≥ 14), C12.39 + C12.40 (9·2^i, i ≥ 21),
   C12.41 (3·2^i, i ≥ 23), C12.46 (2^i3^j, i, j ≥ 3, 1.6·10⁷ < m < 10¹⁶), C12.45 (same, m ≥ 10¹⁶) — cited in their
   own ranges;
5. §5.1: g = 9, 7 ≤ H ≤ 10,560: equal cube digits Z(l) = Z(l + 2R) inside every window of length m/20 (Lean `nine`
   with R ≥ 7,000·H) — **re-proved here at 9·10¹²**;
6. §5.2: class (4;2;16) excluded at the bar ⌈m/10⌉ — **re-proved here at 9·10¹²** (size checks and ledger line), on the
   cited threshold-free algebra and interval table of #64 §§1.2–4;
7. §5.3: m = 7·2^i, i ≥ 41: no run of length ≥ m/10 with a g = 7 digit — **re-proved here at 9·10¹²** (all seven ledger
   rows and the span checks), on the cited algebra of #68 §§1–5 and XII8 Lemmas 1, 3;

THEN no base b with b − 1 ≥ 9·10¹² has a nice two-run number. (Open after this: 16,000,000 < m < 9·10¹² outside
settled families.)

## The cells (my enumeration)

m ≥ 9·10¹². 5 | m or m ≡ 2 (mod 4): input 1. Otherwise a nice word [a]^u[c]^v has u + v > m/5, so the longer run
has an interior digit (XII5 §0) with an end ≥ ⌈m/10⌉, in the eleven classes or a unit; units impossible (2(a)).
- H > 10,560: input 2 (Corollary 12: L₀/L′ force m = GP, G ∈ {3, 4, 8, 9}, P ≥ m/9 ≥ 10¹² > 44,184,955).
- H = 1: m = 2^i3^j: j = 0 → 2^e (e ≥ 44); i = 0 → 3^e (e ≥ 28); i = 2 → 4·3^j; j = 1 → 3·2^i; j = 2 → 9·2^i;
  i = 1 → Proposition V; i, j ≥ 3 → C12.46 / C12.45. All in input 4 at their thresholds.
- 7 ≤ H ≤ 10,560 (gcd(H, 30) = 1): (3;1;3) only at 3P, 3·2^i (P = H ≤ 10,560 < m/3 impossible; 3·2^i has H = 1):
  none. (4;1;2) only 4P, 8P, 2^e; (4;1;4) only 4P: none. (8;1;8): none. (4;2;4) → input 6. (7;1;7) only 7·2^i
  (H = 7, i ≥ 41 since 7·2^40 = 7.70·10¹² < M ≤ 7·2^41) → input 7. The five g = 9 classes → input 5.
No cell left over; no input used below its threshold.

## The ledger, recomputed (decisive step)

`ledger.py` (own code, from formula (1) and XII15 §§3–8): π by Machin with alternating bounds; |sin πx| bracketed by
Taylor partial sums of degree 29/27 with π upper/lower (x reduced to [0, 1/2], exact rationals, no mesh rounding);
coefficients scaled by 10²⁴ with directed rounding; sums truncated at N = 4096 with the tails 2/(π²hN), 4/(π²h√N),
the C tail 4·max_{l≤40} y_l (1 + 400/N²)/(π²h√N), block tails for l > 4040 via Σ(t + 80i)^{−s} ≤ t^{−s} + t^{1−s}/(80(s−1));
C computed over all 1 ≤ l ≤ 40 (not their l ≤ 24 + monotone bound); rates A, V, U as exact integer roots rounded up
(U′ ≤ V′ kept). The cost interval [lo, up] is the value of (1) with lower bounds (truncated, no tails) and upper bounds.
For each row I also bisect the least M′ at which the same parameters still pass (all conditions and the inequality
re-evaluated at M′; every M-dependent term is monotone).

All 60+ rows pass at M = 9·10¹², and every stated cost is ≥ my rigorous upper bound (e.g. L1 g = 1: mine ≤ 1251.14 ppm,
stated 1253). Survivors of the diagonal: Q = 1: r ∈ {1, 2, 3, 4}; Q = 2: {1, 2}; Q = 3: {1}; caps 10, 7, 5, as claimed.
The 57 noncube pairs (13, 19, 6, 6, 13) are my own enumeration; each has D ≤ .8160 < .855 − 2g/M and t²/(Q²g) not a
rational cube; J = 47, 27, 11, 10, 9 and (4) holds. The "rank three for every rank" variant fails (cost ≥ 1439 ppm > 1314.79),
confirming the kill test.

**Tight margins (ratio = margin / cost of (1); interval = [margin/up, margin/lo]; M′ = where the row starts failing):**

| row | margin | ratio interval | fails below M′ ≈ |
|---|---:|---|---:|
| unit diagonal Q = 1, r = 5 | 47,657.49 ppm | [1.016277, 1.017484] | 2.83·10¹² |
| unit diagonal Q = 3, r = 2 | 81,779.13 | [1.029237, 1.030267] | 3.76·10¹² |
| unit diagonal Q = 2, r = 3 | 73,977.21 | [1.039003, 1.040034] | 2.33·10¹² |
| sevens β, Q ≥ 4 (and t ≥ 14), Q₊ = 80 | 70,000 | [1.039658, 1.046794] | **8.20·10¹²** |
| unit first pass L1 g = 1 | 1,314.79 | [1.050877, 1.092173] | 7.71·10¹² |
| unit diagonal Q = 1, r = 6 | 47,657.49 | [1.050903, 1.052197] | 7.9·10¹¹ |
| unit (Q, t) = (4, 4) | 13,198 | [1.116314, 1.178018] | 6.70·10¹² |
| g = 3, Q 8…60, t ≤ 13 | 39,000 | [1.132156, 1.148556] | 6.29·10¹² |
| g = 3 noncube (via J and (4)) | 28,050 | [1.689753, 1.700719] | 6.99·10¹² |

Closest to the cutoff: the sevens β rows (8.2·10¹²) and the unit first pass (7.7·10¹²); the sevens rows are only used at
m = 7·2^i ≥ 1.54·10¹³. The (4, 4) row's plateau condition p − c ≥ D + 2/M has slack exactly 10⁻⁶ (exact rational check).

## Derivations checked (independently)

- **Rank lemma.** For distinct integers a₁ < … < a_k (k = 3, 4) of diameter ≤ L and G_i = gcd(Z, a_i):
  G₁⋯G_k | Z·Π_{i<j}(a_j − a_i) (cofactor expansion of the Vandermonde along the column of ones: the term omitting row
  i is ±Π_{j≠i}a_j·Vandermonde(rest), divisible by Π_{j≠i}G_j, and Z supplies G_i); consecutive gaps product ≤ L²/4,
  resp. L³/27 (AM–GM), the others ≤ L. Root extraction with 1/Z ≤ d₊Q₊²/M gives V and U. Valid for nonprimitive steps,
  negative or zero letters. r = Z/gcd(Z, l + nR) is the exact reduced denominator (gcd(Z, Q²X/gcd(m, Q²X)) = 1 by
  valuations); R is a unit mod Z since Z | m/d | m/g. Numerical attack (`checks2.out`): 279,778 windows (every start for
  Z < 400, smooth Z, prime powers with 0 in the window, 3,000 CRT constructions forcing four large gcds, negative
  letters): max 4G₁G₂G₃/(ZL³) = 0.256, max 27G₁…G₄/(ZL⁶) = 0.0012; no violation.
- **Formula (1).** Axes: r ≥ Z/|j| ≥ m/(dQ²|j|), cost A²[u₁(1−p) + v₁w]; off-axis non-small leaders: A(l² + n²)^{1/4},
  ≤ A(√|l| + √|n|) on outer blocks, two leaders per (n, block, sign): 2A[C + 2(b₀u₁ + b₁u)]; ranks ≥ 3: Uuv +
  (V−U)u(b₂ + 2b₀); √r/T terms: √(m/d₋)B/(fm − 1) over all modes. Correct. Both passes use it with Z built from Q²X.
- **Diagonal reduction.** Off the line (1, −1): Lemma D(i) gives m | rsQ²(l + n), so 1/√s ≤ Q√(r/m)(√|l| + √|n|),
  summing to the stated replacement. Survivors equal those of XII15 Proposition 5, so Proposition 5′'s threshold-free
  algebra gives 𝔈(m) (x = ±1 excluded by Lemma T; ±1 + a·m/h, h ∈ {2, 3, 9}, by Proposition 6 from 10¹²).
- **Coverage.** Units: Q ≤ 60, t ≤ 300 covered by the eight rows (Q ≤ 7, t ≤ 13 → t/Q ∈ {1, 8} → rows (4,4), 5…7,
  slope row (1, 8)); nonunits: t multiples of rad(g) (of 8 for g = 8), all (Q, t) covered or in the eleven.

## §5 at 9·10¹² (`checks2.out`)

- **5.1.** `nine` (Hit.lean) is heavy-nine's `nine` with three changes: target window 1/16 instead of 1/32 (sweep of 16
  steps), size 512C ≤ D instead of 4096C ≤ D, and hypothesis 7,000·H ≤ R instead of 50,000·H ≤ R (63,000H² ≤ m ⇒
  55,296H² ≤ m ⇒ 512·216m²H² ≤ 2m³). Exact: 9·7,000·10,560² = 7,025,356,800,000 < 9·10¹²; with the true R = m/(9H) ≥
  M/(9H), min over 7 ≤ H ≤ 10,560 of ⌈M/(9H)⌉/(7,000H) = 1.2813 (H = 10,559); the condition holds up to H = 11,952.
  Span: H + 7R/3 < m/20 for all such H. The statement: Z m X k = ⌊raw/(2m³)⌋ mod (m+1) with raw = (m+1)X(m²k(k−1) +
  2mk + 2) is exactly ⌊b·{F(k)/m}⌋ of XII16 §1 for every integer k (Euclidean division, positive divisors), so negative
  positions are included; `classes` lists the five g = 9 relations with τ = ±27, ±54 (gcd(Q, A) not required: more
  general); the hypotheses 9 | m, x = 3y, 2 | R or 3 | R (R ≥ 7,000H > 1), R even ⇒ X odd (g = 9), 6z = 1 + Hw
  (gcd(H, 6) = 1), H ≥ 7 (5 ∤ m) all hold in the use. Conclusion + XII16 (E) gives J ≤ m/20, K ≤ m/20 + 6 < ⌈m/10⌉.
- **5.2.** Ledger line (.35, .049, .655, .03, .002, .002): zero mode 120,750 ppm, cost ≤ 7,266 ppm, .5294/μ = 4.665
  (J = 5), r ≤ 21.76; (4): 5³·2³·16·512 = 8,192,000 < M. With N = √M = 3·10⁶ exactly and S ≤ 882 every size check of
  the bullet list holds (9·98/N = 0.000294 < .0003 is the tightest).
- **5.3.** i ≥ 41 (7·2^41 = 1.539·10¹³). All seven rows pass (table above for the β rows; extraction ratio ≥ 3.235,
  α ≥ 2.316, β Q = 3 ≥ 1.745, cross ≥ 1.331, interior ≥ 3.279); trim checks Q₊f + (Q₊+1)/M < ρ hold;
  49(.098 − 23/M) = 4.802 > 4; 245(.083 − 7/M) = 20.33 > 7.

## Lean

Scan of Ranks.lean and Hit.lean: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
`elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `opaque`; the only hits for "axiom" are five
`#print axioms` lines. Compiled on eventeo (Lean v4.36.0, Mathlib fc4f59e5, packages linked as in pr46-a; systemd
scope MemoryMax=7500M, MemorySwapMax=0; 14 GB available): `Ranks.lean` exit 0, `Hit.lean` exit 0, my `AxCheck.lean`
exit 0. `rankThree`, `rankFour`, `hit`, `collision`, `nine` depend on [propext, Classical.choice, Quot.sound].
What they prove: `rankThree`/`rankFour`: for integers a, b, c(, d) dividing m > 0 and dividing distinct letters
x < y < z (< t) with diameter ≤ L: 4abc ≤ mL³, 27abcd ≤ mL⁶ (exactly the rank lemma). `nine`: the local §5.1 collision
as stated above. Not in Lean: formula (1), the ledger, the passes, the classification, the synthesis.

## Gaps and slips (none changes a statement)

1. §5.2 and §5.3 rest on algebra of #64 and #68 cited as threshold-free; I recomputed the size comparisons and ledger
   lines, not the algebra itself.
2. §6's C-tail factor (1 + 40²/N²) is looser than needed; harmless. The text's "both ≤ 441" in §4 is right
   (t ≤ 13, Q ≤ 7, g ≤ 9).
3. The eleven classes are kept because D is too large for the zero-mode trapezoid, not because they are rational
   cubes (e.g. (3;1;3) gives t²/(Q²g) = 3); the text does not claim otherwise.

## Not checked

The algebra of #64 §§1.2–4 and #68 §§1–5 (cited); XII15/XII16 statements (relied on as recorded); test.py's controls
(not run). No digit-level controls of my own at real moduli.

## Rule breaches

FIRST.md was written after reading PROOF.md whole (statement and proof are in one file read in one call); said so in
FIRST.md. Nothing else: nothing under /tmp on ivory, eventeo one process at a time, no contributed script run.
