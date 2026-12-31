# Pull request 290 (`finite-saving`, claim 289): referee A

Written 2026-12-30 (last clock reading 23:58 UTC, `date -u`). Method A: every line of the six Lean modules read, each
statement set beside C4.37 (`paired-heads/TRANSFER.md` §§1 to 2.4) and beside C4.78/C4.79 as printed; every constant
and step recomputed by hand and in exact arithmetic (own program `A/majorant.py`, output `A/majorant.out`, run on the
M4, nice 19, standard library, integers and fractions, cube roots bracketed by integer cube roots). `A/FIRST.md` was
written from the record before the contributed proofs were read. **Lean not compiled by me.** The compile report
(`compile-2026-12-30e/REPORT.md`) appeared while I wrote; its printouts (and `logs/Check290.log`) agree with my
reading of every statement named below.

## Verdict

**PROVED AS STATED** (reading and re-derivation; compiled elsewhere: six modules exit 0, no warning, 42 theorems on
the three standard axioms), given C4.79 (`twice_cutoff`) and through it C4.72 to C4.78. No error, no gap, no
counterexample, no hypothesis that nothing satisfies. **`equation_two` is display (2) of C4.37 at the parameters of
its §1** (with the record's own T = ⌈100/γ⌉), with constant one and no threshold in the base beyond the one the
record's range already imposes (the range is non-empty only for b ≥ 10·⌈100/γ⌉ ≥ 500,010). The shift is wider (any
real). Conjecture 4 stays open: nothing here decides it.

## (a) `equation_two` against display (2), parameter by parameter

| record (§1, §2) | Lean (`FSBase`, `FSRecord`, as printed) | verdict |
|---|---|---|
| 0 < c < 1/4, γ > 0, 100γ < min(c, 1 − 4c) | `0 < c`, `0 < γ`, `100*γ < min c (1-4*c)` | same (c < 1/4 follows) |
| T fixed, "Take for example T = ⌈100/γ⌉"; T ≤ i ≤ d | `⌈100/γ⌉₊ ≤ i`, `i ≤ d` | same, for the record's example T |
| d ≤ b/10 (real) | `d ≤ b/10` (natural division) | same: for natural d, d ≤ ⌊b/10⌋ ⇔ d ≤ b/10 |
| integer b, "b sufficiently large" | `2 ≤ b`, no threshold | stronger (see below) |
| real N ≥ b^((1−c+6γ)d) (d, not i) | `↑b^((1-c+6*γ)*↑d) ≤ N` (real power) | same |
| 0 ≤ ξ < 1 | any real ξ | wider |
| m = ⌊ci⌋ | `splitIndex c i = ⌊c*i⌋₊` | same (c ≥ 0: natural floor = floor) |
| r = i − m, R_* = b^r | `level = (b:ℝ)^(i - splitIndex c i)` (natural exponent, natural subtraction) | same: m ≤ ci ≤ i (`split_le`, c ≤ 1), nothing truncated |
| D = ⌈b^(m+γi)⌉ | `cutoff = ⌈b^(m + γi)⌉₊` (real power) | same |
| ⌈|I|·b^(m+3γi)⌉ equal half-open intervals of length w, |I| = 1/4 | `cells = ⌈b^(m+3γi)/4⌉₊`, `width M = 1/(4M)` | same: equal intervals of I force w = |I|/count |
| Σ_J Pr(J) Σ_{0<|k|∞≤2D} |S_J(k)|² | `mass cells level N ξ (width cells) (frequencies (2*cutoff))` | same (b) |
| ≪_{c,γ} b^(−10γi) | `≤ ↑b^(-10*γ*↑i)` | constant one |
| z_* ≥ 3b/4, Z | absent | not used by (2) (§1's Z enters A_i only) |

Nothing the record assumes for (2) is missing; nothing in Lean lies outside the record's range. **"Constant one,
every b ≥ 2 in the range" is believable and proved**: the range itself forces b large (100γ < min(c, 1−4c) ≤ 1/5
gives γ < 1/500, so ⌈100/γ⌉ ≥ 50001 and b ≥ 10·50001; attained at c = 1/5, γ = 100/50001, i = d = 50001,
b = 500010). The room: γi ≥ 100 makes G = b^(γi) ≥ b^100, while every numerical constant (≤ 10^12) needs only
G^10 ≥ 10^12, i.e. G ≥ 16; in `joint` γi ≥ 4 gives G ≥ b^4 ≥ 16. At b = 2 both ranges are empty (`joint` needs
γ ≤ 1/36 and γi ≥ 4, so i ≥ 144 and b ≥ d ≥ i ≥ 144; smallest case b = 144, c = 0, γ = 1/36, i = d = 144, which is
also the equality 36γ = 1 − 4c). Exact checks of the majorant at those cases: §(d), §(i).

## (b) The left side

As printed: `mass m R N ξ w S = Σ_{i<m} weight ξ N w i · Σ_{p∈S} ‖average R N ξ (start w i) w p.1 p.2‖²`, so the
first argument is the number of intervals (`cells`), the second R (`level` = R_*), then N, ξ, the width
(`width cells` = 1/(4M)), the set. `start w i = 1/2 + iw`, `window ξ N x w` = the j with x ≤ (j+ξ)/N < x + w,
`weight` = |window of J_i| / |window of [1/2, 3/4)|, `average` = mean over J_i's own samples of e(R(ut² + vt³)).
`frequencies L = {p ∈ box(L+1) : 0 < height p}` = 0 < max(|u|,|v|) ≤ L; with L = 2·cutoff (natural product) this is
the inclusive 2D. This is the object both referees of C4.79 identified with the left side of (2) (same set, weights,
means, phase), now with the record's M, R_*, w, D inserted in the right slots. Integer frequencies make "mod 1" moot.

## (c) `Scale` and `finite_saving`

Each lemma re-derived (and checked exactly at 37 named and 121 grid cases, `majorant.out` §B):
- `freq`: D = ⌈XG⌉ < XG + 1 ≤ 2XG (XG ≥ 1). `lower`: XG³ ≤ 4⌈XG³/4⌉ = 4M. `count`: M < XG³/4 + 1 ≤ XG³ since
  XG³ ≥ 16³ ≥ 4/3. U = 4M = 1/w satisfies XG³ ≤ U ≤ 4XG³ (used in `inverse_width`, hence in all three terms).
- `short`: 48D·w ≤ 1 ⇔ 48D ≤ 4M; 48D ≤ 96XG ≤ XG·G² ≤ XG³ ≤ 4M. **96 = 48·2** (from D ≤ 2XG); G² ≥ 96 holds from
  G ≥ 10, here G ≥ 16.
- `size`: 8M ≤ 8XG³ ≤ XG⁴ (G ≥ 8) ≤ X³G³⁶ ≤ R.
- `grid` (with R ≤ N): R > 0 (X³G³⁶ > 0), N > 0, w > 0, M·w = 1/4, N·w = N/(4M) ≥ 2 ⇔ N ≥ 8M (from `size`), R/N ≤ 1:
  every field of C4.78's `Grid` exactly as printed.
- `finite_saving` = `twice_cutoff (s.grid hN) D s.short ξ` (C4.79, exactly its hypotheses: `Grid M R N (width M)`,
  natural D, 48Dw ≤ 1, any ξ) followed by `upper_le`. Its own hypotheses: `Scale`, depth(M) ≤ G, R ≤ N.

## (d) The three terms (`first`, `second`, `third`, `upper_le`)

upper(M, 2D, R, w) = 4D·[(32448 + 194688h)/(w²R) + 6912(∛2D)⁵/(wR²) + 61406100π²/(w(∛R)²)], h = depth(M).
Each term × 3G^10, with 1/w = 4M ≤ 4XG³, 4D ≤ 8XG, h ≤ G:
- first: 8XG · 227136G · (4XG³)² · 3G^10 = 8·227136·16·3 · X³G^18 = **87220224** X³G^18 (227136 = 32448 + 194688,
  `depth_cost`, needs G ≥ 1 and h ≤ G); ≤ X³G^28 ≤ X³G^36 ≤ R.
- second: (∛2D)⁵ ≤ (∛2D)⁶ = (2D)² ≤ (4XG)² (`sixth`, needs ∛2D ≥ 1, i.e. 2D ≥ 1: D ≥ 1 from XG > 0);
  8XG · 6912·16X²G² · 4XG³ · 3G^10 = **10616832** X⁴G^16 ≤ X⁴G^26 ≤ X⁶G^72 = (X³G³⁶)² ≤ R².
- third: π ≤ 4; 8XG · 61406100·16 · 4XG³ · 3G^10 = **94319769600** X²G^14 ≤ X²G^24 = (XG^12)² ≤ (∛R)²
  (`root_large`: (XG^12)³ = X³G³⁶ ≤ R = (∛R)³, cubing positive quantities).
- `reserve`: 16^10 = 1,099,511,627,776 ≥ 10^12; `spare`: a ≤ 10^12 ⇒ aG^k ≤ G^(10+k); all three coefficients ≤ 10^12.
- `share`: a·z·(4M)^n·3G^10 ≤ t ⇒ a·z/(w^n t) ≤ 1/(3G^10) (w = 1/(4M)); `upper_le` adds the three thirds.
Exact (`majorant.out` §A, §B): the three products and 32448 + 194688 = 227136 verified; C4.78's 32448 = 12·2704,
194688 = 12·16224, 6912 = 12·36·16, 61406100 = 525·36·57². At X = 1, G = 16, R = N = 16³⁶: D = 16, M = 1024,
h = 11; ratios of the three terms to 1/(3G^10): 3.45·10⁻¹⁶, 3.88·10⁻⁶³, 6.61·10⁻³; upper·G^10 ∈ [2.2047, 2.2048]·10⁻³
(π² bracketed by (333/106)², (355/113)², cube roots by integer cube roots). Worst ratios over a grid of 94 (X, G)
with depth ≤ G (X from 1 to 2^100, G from 16 to 2^20, R = X³G³⁶): 5.01·10⁻¹⁶, 4.56·10⁻⁶³, 7.03·10⁻³, all at G = 16 +
10⁻¹²; every lemma and every link of Lean's three chains holds exactly at every point. Both sides of each integral
ceiling argument (XG and XG³/4 at n − 10⁻¹², n, n + 10⁻¹²) tested at G = 16, 33/2, 17, 64. The third term binds.

## (e) From the base to `Scale`

- `record_scale`: X = b^m (natural power, ≥ 1), G = b^(γi) (real power), R = level. `large_G`: γi ≥ 4, b ≥ 2 ⇒
  G ≥ b⁴ ≥ 16 and G ≥ b³. `large_level`: X³G³⁶ = b^(3m+36γi) ≤ b^(i−m) ⇔ 4m + 36γi ≤ i, from m ≤ ci and
  4c + 36γ ≤ 1 (b ≥ 1). `cutoff_eq`, `cells_eq`: b^(m+γi) = b^m·b^(γi) and b^(m+3γi) = b^m·(b^(γi))³ (b > 0), so the
  two ceilings are literally those of `Scale` (D = ⌈XG⌉, M = ⌈XG³/4⌉).
- `sample_size`: i − m < (1 − c)i + 1 (from ci < m + 1); (1−c)i + 1 ≤ (1−c)i + 6γi ≤ (1−c+6γ)d, using **6γi ≥ 24 ≥ 1
  (from γi ≥ 4)** and **i ≤ d with 1 − c + 6γ ≥ 0 (c ≤ 1, γ ≥ 0)**; then b ≥ 1 and the real power is monotone.
  Checked exactly at eight parameter sets (`majorant.out` §C, §D), including non-integral ci and γi and d > i.

## (f) The logarithm

`cells_le`: M = ⌈b^(m+3γi)/4⌉ ≤ b^i ⇐ b^(m+3γi)/4 ≤ b^(m+3γi) ≤ b^i, from m + 3γi ≤ (c + 3γ)i ≤ i, and
c + 3γ ≤ 4c + 36γ ≤ 1 (**from 36γ ≤ 1 − 4c, c, γ ≥ 0**). `depth_bound`: M ≤ b^i ≤ (2^b)^i = 2^(bi) < 2^(bi+1), so
depth(M) = ⌊log₂ M⌋ + 1 ≤ bi + 1 (M = 0 gives 0); bi + 1 ≤ b² + 1 ≤ 2b² ≤ b³ (**i ≤ b**, from i ≤ d ≤ b; b ≥ 2);
b³ ≤ G (γi ≥ 4). Valid for every b ≥ 2 as stated, not only asymptotically: the absorption is crude (true depth is
≈ i·log₂ b) but costs only one factor G = b^(γi) inside the first term. In the record's regime X ≫ G (X = G^(c/γ)),
yet depth ≤ G holds; for `Scale` alone with X ≫ G it fails (X ≥ 2^10 at G = 16: 27 of my 121 grid points), so
`finite_saving` does not apply there; this is not used by `joint`.

## (g) `equation_two` from `joint`; hypotheses stronger than needed (room, not defects)

`equation_two` uses: 100γ < 1 − 4c only as 36γ ≤ 1 − 4c (γ > 0); ⌈100/γ⌉ ≤ i only as γi ≥ 100 ≥ 4 (`Nat.ceil_le`,
`div_le_iff₀`); d ≤ b/10 only as d ≤ b; c > 0 only as c ≥ 0. **c > 0 and 100γ < c are not used at all.** Further
room: `joint` needs d only through i ≤ b and N ≥ b^((1−c+6γ)d); N ≥ b^((1−c+6γ)i) (indeed N ≥ b^((1−c)i+1)) would
suffice; G ≥ 16 is set by the 10^12 reserve (13 suffices for the coefficients themselves); the exponent 36 is what the
third term's chain needs at G = 16, while the actual majorant there leaves a factor about 450 (≈ G^3.3 in R).

## (h) Against §2.3's last paragraph (exponents of b, divided by i, apart from absolute factors)

| term | record | Lean's majorant at the record's parameters | Lean's proof bound |
|---|---|---|---|
| first | 4c − 1 + 7γ (+ log) | 4c − 1 + 7γ (+ depth(M) ≤ bi+1) | 4c − 1 + 8γ (log charged as G) |
| second | (17c − 6)/3 + 17γ/3 | same | 6c − 2 + 6γ: larger by (c + γ)/3 (from (∛2D)⁵ ≤ (2D)²) |
| third | (8c − 2)/3 + 4γ | same | same |

Each Lean proof exponent is < −20γ exactly as the record says of its own: 4c + 28γ < 1, 6c + 26γ < 2, and
4c + 36γ ≤ 1 (the third is the record's binding condition; Lean's 36 is its constant); the reserve 10γ for the
constants plus the target 10γ make up the record's −20γ. The record's own three are < −20γ ⇔ 4c + 27γ < 1,
17c + 77γ < 6, 4c + 36γ < 1: all from 100γ < min(c, 1 − 4c). Numerically (`majorant.out` §C/§D, logs of exact
integers, error < 10⁻⁹ per value): at b = 2^20, c = 19/100, γ = 1/1000 the exponents of the three ratios to
1/(3G^10) per i are −0.22300, −0.90769, −0.14600 = record + 10γ (−0.223, −0.90767, −0.146).

## (i) Size and content

b^(−10γi) < 1 ≤ the trivial bound (4D+1)² − 1, so the statement is nowhere vacuous in that sense; it is vacuous only
where the range is empty: `equation_two` for b < 10·⌈100/γ⌉ (always b < 500,010 at least), `joint` for b < 144.
Smallest sizes: `joint` (b = 144, c = 0, γ = 1/36, i = d = 144): R_* = 144^144 ≈ 10^310.8, N ≥ 144^168,
D = 144⁴, M = 144^12/4; `equation_two` (b = 500010, c = 1/5, γ = 100/50001, i = d = 50001): R_* = b^40001 ≈
10^227,966, M ≈ b^10300/4, D = b^10100. Ratio of upper to b^(−10γi) there: below 10^(−30008) (b = 144: 10^(−76)).
What my computations test: the majorant and every lemma and chain exactly; the passage from (b, c, γ, i, d) with exact
real powers (b chosen a perfect power where γi is not integral). Nothing is tested on a grid (none can be enumerated).

## 1. Proved as stated?

Yes, each end statement: `finite_saving`, `joint`, `equation_two` (and `Scale` with `x_pos` … `grid`, `reserve`,
`cutoff`, `twice`, `inverse_width`, `sixth`, `root_large`, `spare`, `depth_cost`, `first`, `second`, `third`, `share`,
`upper_le`, `depth_bound`, `split_*`, `cutoff_eq`, `cells_eq`, `large_G`, `large_level`, `sample_size`, `cells_le`,
`record_scale`, `record_depth`, `saving_eq`): every inequality re-derived above; `saving_eq`: 1/(b^(γi))^10 =
b^(−10γi) (b ≥ 0, `rpow_mul_natCast`, `rpow_neg`; at b = 0 both sides are as Lean's conventions give, irrelevant at
b ≥ 2). Scan (rule 5) over the six files: no hit (`decide` only). Lean not compiled by me; the compile report: exit 0.

## 2. Is the object the record's object?

Yes (b): same phase R_*(ut² + vt³) with e(x) = exp(2πix), same grid (j + ξ)/N and half-open windows, weights =
share of I's samples, means over each J's own samples, frequency set the closed max-norm square of radius 2D without
the origin, R_* = b^(i−⌊ci⌋), D, M, w as in §1. Shift wider. (C4.37's §2.2 condition (3) is internal to C4.75–C4.78.)

## 3. Hypotheses, as printed; can they hold together; does the record meet them

`equation_two`: 2 ≤ b; 0 < c; 0 < γ; 100γ < min c (1−4c); ⌈100/γ⌉₊ ≤ i; i ≤ d; d ≤ b/10; b^((1−c+6γ)d) ≤ N;
∀ ξ. `joint`: 2 ≤ b; 0 ≤ c; 0 ≤ γ; 36γ ≤ 1−4c; 4 ≤ γi; i ≤ d; d ≤ b; b^((1−c+6γ)d) ≤ N; ∀ ξ. `finite_saving`:
Scale X G R D M; depth M ≤ G; R ≤ N; ∀ ξ. All hold together (instances in §(i), checked exactly). Every hypothesis
of `equation_two` is a sentence of §1 ("Fix 0 < c < 1/4 and γ > 0 such that 100γ < min(c, 1−4c)", "T ≤ d ≤ b/10",
"N ≥ b^((1−c+6γ)d)", "Take for example T = ⌈100/γ⌉", "At step T ≤ i ≤ d"); no large-b condition is needed.

## 4. Constants

All re-derived (§(c), (d)): 96, 8, 227136, 87220224, 10616832, 94319769600, 10^12 ≤ 16^10, 36, the exponents
18/16/14 and 28/26/24. Least integer G with G^10 ≥ each coefficient: 7, 6, 13; with G^10 ≥ 10^12: 16.

## 5. The rules of claim 289

Both ceilings at integral values and on either side: met (mine §B; also the contributor's). Smallest scales
(X = 1, G = 16): met. X ≫ G: met (depth hypothesis fails there; harmless for the record). Largest interval count
(M = 2^G − 1, depth = G, at G = 16, 24, 32, 64): met. Equality R = N = X³G³⁶ and 36γ = 1 − 4c: met. Full inclusive
frequency range: in the statement (`frequencies (2*cutoff)`, inclusive; identity with (2)'s set from C4.79). Width and
sampling tests derived (`short`, `grid`): met. All three positive terms with constants kept: met. Fractional powers by
positive root identities (`root_cube`, cubing in `sixth`, `root_large`): met. Independent exact tests: met (mine).
Stop/narrow conditions: none triggered (the large-base regime is inside the hypotheses; the log is absorbed for every
b ≥ 2 with i ≤ b; no term loses the target exponent, the second loses (c+γ)/3 of slack only). No claim of the rest
of the transfer or of conjecture 4: met (NOTES "Limits").

## 6. The contributed controls (`check.py`, read, not run)

Counts confirmed by reading: 40 finite tests (5 values of G × (1 + 2 targets × 3 offsets) + 5 largest-M cases), 23
depth tests (b ∈ {2,3,4,16,257,1024}, i ∈ {0,1,b−1,b}: 3 + 4·5), 2 cases with 36γ = 1 − 4c (b = 2^8, c = 1/16,
γ = 1/48), 3 cases b = 2^20, c = 19/100, γ = 1/1000, i ∈ {100000, 100050, 104850}. The five record cases reproduced
with my own code (`majorant.out` §D: hypotheses, every lemma, the chains, upper ≤ b^(−10γi), depths 191, 194,
385999, 386182, 404710). The 40 finite tests reproduced in kind (own grid, same G values 16, 33/2, 25, 64, 4096
among mine), not point by point. Its `reproduce.sh` (read): builds C4.72–C4.79 and the six modules into a temporary
folder, prints statements and axioms, runs `check.py`; `lake exe cache get` only under `GET_CACHE`; nothing else.

## 7. Differences from the recorded text

- explicit constant: constant one in place of ≪_{c,γ}; no threshold beyond the range (record: "b sufficiently large").
- wider: any real shift; `joint` covers c ≥ 0, 36γ ≤ 1 − 4c, γi ≥ 4, d ≤ b.
- narrower: only the record's example T = ⌈100/γ⌉ (any larger T is included; the record's "there is a fixed
  integer T" with a smaller T is not).
- explicit constant: the logarithm 1 + log(1/w) becomes depth(M) ≤ bi + 1 ≤ b³ ≤ G = b^(γi), every b ≥ 2.
- none is an error.

## 8. What the record may state, and what not

May state: "Display (2) of C4.37 is proved in Lean with constant one (`Lumen.Saving.equation_two`, PR 290, given
C4.79): for integers b ≥ 2, reals c, γ > 0 with 100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, real N ≥
b^((1−c+6γ)d) and any real shift, with m = ⌊ci⌋, R_* = b^(i−m), D = ⌈b^(m+γi)⌉ and I cut into ⌈b^(m+3γi)/4⌉ equal
half-open intervals, Σ_J Pr(J) Σ_{0<|k|∞≤2D} |S_J(k)|² ≤ b^(−10γi); the range is non-empty only for b ≥ 10⌈100/γ⌉
(> 500,000), and no other threshold in the base is needed; `joint` gives the same under 36γ ≤ 1 − 4c, γi ≥ 4, i ≤ d ≤
b." Must not state: (4), (5), (1) of C4.37, the strip estimates of §2.4, the transfer estimate, the thresholds of (1),
a bound with content at a reachable size (smallest admissible R_* ≈ 10^310 for `joint`, ≈ 10^227,966 for
`equation_two`), or anything on conjecture 4 beyond "open".

## 9. Anything that should stop the recording

Nothing. (Dependence: of C4.79 `twice_cutoff` and the definitions `upper`, `depth`, `frequencies`; of C4.78 `Grid`,
`mass`, `root`, `root_cube`, `root_nonneg`, `root_pos`; C4.72–C4.77 only through `twice_cutoff`, i.e. C4.78's
`short_shell`, and through the definitions inside `mass` (`weight`, `start`, `average`, `window`, `term`, `phase`,
`wave`). If C4.79 were withdrawn, `finite_saving`, `joint` and `equation_two` fall; the `Scale` lemmas, the terms,
`upper_le` (a bound on the expression `upper`) and the base lemmas stand.)

## Not checked; own conduct

Not checked: the Lean proofs beyond their statements and the steps above (compiled elsewhere); no grid at the
record's sizes. Own files: `A/FIRST.md`, `A/majorant.py`, `A/majorant.out` (two labels in §B print "17eps",
"1025eps", etc. for the exact integral case: cosmetic). M4 folder holds only my script and its output; no process
of mine runs on ivory or the M4; nothing written under `/tmp`. I did not read `pr290/B/`, `CHECK-B.md` or `pr292/`.
