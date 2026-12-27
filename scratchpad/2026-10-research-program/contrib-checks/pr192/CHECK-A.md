# Pull request 192 (issue 191, `contrib/lumen/one-digit/`): referee A

Written 2026-12-27, finished 03:40 UTC (`date -u`). Text read: `NOTES.md` (382 lines), `One.lean` (74), `check.py`
(159), `reproduce.sh` (20) at `origin/main`; cited: C4.25 §3 (`uniform-columns`, lines 172–235), C4.29 §3
(`flat-columns`, lines 216–348), C4.26 §2–§3 (`short-periods`, lines 113–195), C4.21 §2 (`column-fibres`, lines
123–201), C4.27 statement and (A) (`effective-strip`, lines 1–63); `W3/C4-PROVE.md` §1; `pr188/CHECK-A.md` (d);
issue 191. Not read: `pr192/CHECK-B.md`, `pr192/B/`. **Lean not compiled by me.** Contributed scripts read, not run.
My files: `pr192/A/FIRST.md`, `products.py` (own code, run on the M4 under `nice -n 19`, 5 s), `products.out`.

## Verdict

**PROVED AS STATED** (written proof; my reading, one referee). I found no error and no gap. Every constant and every
displayed inequality was recomputed (table below); the products of §3 and the H sieve agree exactly. Only slips
(last section). The result is partial, as the text says: no constant is claimed on the stated open range.

## Errors

None found.

## The statement (point a)

- The digit is that of (W\*) at s = e = 1: L = 2s + e = 3, B = b, U = b², W = ⌊(xb + y)³/b³⌋ mod b, x ∈ [b, b²),
  y ∈ [0, b) (`W3/C4-PROVE.md` §1). Same window.
- Where it binds: mn < (b² − b)·b < b³, and b³ ≤ 10000·b^(4/3) iff b ≤ 10^(12/5) = 251.19. So for 210 ≤ b ≤ 251 the
  claim is the trivial count; it binds from b = 252. The n = 2 constant 1000 binds only from b ≈ 1.12·10⁴
  (2(b² − b) > 1000·b^(4/3)).
- "Any one of": each condition is routed correctly. n ≤ 160 is closed directly (§3). m ≤ 1000b, all t_y ≤ √b
  (by (1): m ≤ 4b when T > √b, the §3 small-T computation when T ≤ √b), and "some t_y > √b with 4 + 4H(t_y) ≤
  1000√(b/T)" (by (2)) each imply m²T ≤ 10⁶b³, the first case of (5); n ≥ 10b^(1/3) is the second case of (5).
  H(b) ≤ 249 gives 4 + 4H(t) ≤ 1000 ≤ 1000√(b/T) since H is monotone under divisibility (each local factor is ≥ 1
  and increasing in a) and T ≤ b.
- **The open range, derived.** The complement of the five conditions is: 161 ≤ n < 10b^(1/3), m²T > 10⁶b³ (i.e.
  m > 1000b√(b/T)), some t_y > √b, and 4 + 4H(t_y) > 1000√(b/T) for every t_y > √b. The displayed range of lines
  42–45 is this complement intersected with the proved bound (2), m ≤ (4 + 4H(t_y))b for each t_y > √b; its
  clause "H(b) > 249" is implied. So it is exact as a description of where a violation can lie (no part of the
  complement is silently dropped). It can be stated more sharply from what is proved: T > √b; every t_y > √b has
  H(t_y) > 249 (since m/b > 1000√(b/T) ≥ 1000), hence t_y ≥ 2,162,160 by the sieve; and n > 89·b^(1/12) (from (4),
  at least 300 at b ≥ 2,162,160).
- C4.27's condition (A) (u = b^(1/48000) ≥ 2^40, τ(b) ≤ u): at s = 1 C4.27 gives mn < b^(4/3 − 1/48000) there, so
  a violation needs (A) to fail. The remark is right; it only matters at b ≥ 2^1,920,000.
- Recorded examples: no conflict. The single-column family of C4.28's review has n = 1 (excluded); C4.23 is
  b ≤ 209 (largest exact ratio 0.962); no recorded s = 1 instance at b ≥ 210 exceeds the claim.
- New against C4.26/C4.27 at s = 1: C4.26 has no determined constant, C4.27 has K = 2^(2^96035) (and b^(−1/48000)
  savings under (A), only at b ≥ 2^1,920,000). This gives the constant 10000 for every 210 ≤ b < 2,162,160
  unconditionally, and beyond that under the listed conditions; 1000 at n = 2.

## Per section (points b–f)

**§1: sound, re-derived.** x = r + bk, 1 ≤ k < b (x ∈ [b, b²)). With w = (rt + u)/t, P(k) = (w + bk)³/b; the
terms 3wb(k² − k₀²) and b²(k³ − k₀³) are integers since t | b, so the increment is 3jw² ≡ 3ju(2rt + u)/t² mod 1.
Bins half-open of width 1/b give |z| < t²/b strictly. t ≤ √b ⇒ z = 0 and gcd(u(2rt + u), t) = 1 ⇒ t² | 3j (t = 1,
u = 0 included). (1): T² | 3j, at most (b − 1)·3/T² < 3b/T² steps per residue, b residues. One t > √b: z = 0
costs 3b²/t² < 3b; mod t, 3u²j ≡ z forces g | z and g classes of j, ≤ gb/t values in [1, b) (t | b); dividing
6jut·r ≡ z − 3ju² (mod t²) by t gives ≤ (b/t)·gcd(6ju, t) values of r, and gcd(6ju, t) ≤ 2gcd(3j, t) =
2gcd(z, t) as z ≡ 3ju² (mod t). Divisor expansion: g·Σ_{0<z<L, g|z} gcd(z, t) ≤ L·Σ_{d|t} φ(d)gcd(d, g)/d
= L·H(t) (local factor 1 + a(1 − 1/p), and 1 + 2a at 3 when 3 | t). Total b + 3b + 2·2(b/t)²·L·H = (4 + 4H)b. Then
H(t) ≤ 2τ(t), so "≤ (4 + 12τ(b))b" holds with room.

**§2: sound, re-derived independently of the text's wording (B rebuilds it too).** δ/Q is the smallest gap of n
points of [0, 1), ≤ 1/(n − 1). Q² > b/16 ⇒ (1) on the pair: m < 49b. Cited inputs match C4.26 §2 / C4.21 §2
(J, one lift, the difference quotient 3u² at p | t, v₃ = 1 at 3; cube roots a_p p^(2w), zero target p^(k−c); cubing
bijective on units at 2 and p ≡ 2 mod 3). Small profiles: ⌈t²/d⌉ ≤ 2t²/d targets, ≤ 1 + b/t² ≤ 2b/t²
representatives, per-target count Π roots_p (≤ a_p ≤ L_{p,k} at p | t), so ≤ 4b·Π L_{p,k} per column, 8bL(b) for
two. Large profiles: an interval of t² < d consecutive residues meets one class mod d at most once ("fixed"),
then (Qx + V_i)³ fixed mod bQ³. Local claim checked in each case: p | Q (V_i unit, ≤ r_p per pair, c + 1 profiles of
the other column, (c + 1)r_p ≤ F); d₀ ≥ c (equal capped valuations; Σ_{w<c} a_p p^(2w)/p^(2d₀) < a_p/(p² − 1),
p^(k−c−2d₀) ≤ p^(k−3c) ≤ 1, absorbed also at k = 1); d₀ < c (equal w < d₀: < a_p/(p² − 1), none at k = 1; 3d₀ < k;
p^(2d₀) lifts; both units ≤ s_p via the genuine quadratic mod p and unique Hensel lift at p ≡ 1 mod 3; one unit:
2(c − d₀) profile choices, residue mod p fixed, ≤ r_p lifts). CRT: max of a product ≤ product of local maxima,
sum over a superset of pairs, Π p^(2v_p(δ)) ≤ δ². With δ² ≤ Q²/(n − 1)² and 1 + b/Q² ≤ 17b/(16Q²): (3) exactly.

**§3: sound; products and consequences recomputed exactly (`products.out`).** Sup ratios: L/b^(1/3) 6.768 (< 7),
F/b^(1/3) 409.25 (< 410, tight), τ/b^(1/3) 3.527 (< 4; attained at 2520); L/b^(1/4) 32.27 (< 33), F/b^(1/4)
234118 (< 235000), τ/b^(1/4) 8.447 (< 9). Extending to p ≤ 3000, k ≤ 120 changes no product. Tails proved: F, L ≤
2k + 8 (max at 3 is 2k + 7.375), (2k + 8)⁴ ≤ 2^k from k = 40; p > 256: k = 1 factors ≤ 4 and 4⁴ < 257; k ≥ 2:
≤ 5k ≤ 4^k. Consequences: m ≤ 491.6·b^(4/3) at T ≤ √b; mT² ≤ bT² + 3b² ≤ 4b²; m²T ≤ √(5·10⁸)·b³ ≈ 22361b³ (far
below 10⁶); T > √b: m ≤ (4 + 48b^(1/3))b ≤ 52b^(4/3). 2 ≤ n ≤ 160: max 8962.76 (n = 160), 983.25 at n = 2.
Second row: 264 + 17·235000/(16·160²) = 273.75 < 274; T > √b: 4 + 108b^(1/4) ≤ 112b^(1/4). (4): 10000/274 = 36.50,
10000/112 = 89.29. (5): both cases give n ≥ 10√T·b^(−1/6) (first via the violation, second since T ≤ b).

**§4: sound, re-derived.** k_J ≤ 6400(T/n)² (J ≥ 1: 64^(J−1) < T²/(4n²); J = 0: 400 ≤ 6400 since T ≥ n). (6):
m > 2k: spans of k-rank pairs sum ≤ kb², m − k > m/2 pairs; m ≤ 2k: D < b² ≤ 2kb²/m. D < k_J ⇒ m ≤ k_J; n > b^(2/3)
⇒ mn < 6400b^(4/3). (7) from n ≥ 10√T·b^(−1/6). Two ranks apart: 2 ≤ δ ≤ 2b/(n − 2) ≤ 3b/n (n ≥ 6). Phase
difference: quadratic coefficient 3δ/b², within 1/b (strict) of a constant after subtracting bin centres. C4.25
(4) with p = 1, V = N ≤ b, ε = 1/b: 2 + 2^(2/3)Vα^(1/3) + 8Vε + 2R + 10Nε ≤ 20 + 2Vα^(1/3) + 2R; hypotheses met
(ε < 1/2, Vε ≤ 1, R = √(2b/(3δ)) ≤ √(b/3), εR ≤ 1/√(3b) ≤ 1/24 from b ≥ 192). 2·9^(1/3) ≤ 5; 20 + 2√(b/3) ≤ 4√b
(b ≥ 50). Terms ≤ 3200 + 4b^(−1/6) + 2560b^(−1/6) ≤ 5764 < 10000.

**§5: sound, re-derived; (8) checked against C4.25 §3 and C4.29 §3 as accepted in `pr188/CHECK-A.md` (d).**
α_i = 3d_i/(bT²) (coefficient of z² in (x + d + z/T)³ − (x + z/T)³ over b), within 1/b of integers at every
z ∈ Z (both prefixes in one bin per column), domain length T ≤ b so Nε ≤ 1. R_i ≤ T/(√600·8^i); εR_i ≤ √(2/1200)
< 1/24 (1152 < 1200). (8): every point of Z ∩ C_i is an interval end (≤ 4), a nonflat middle of a triple inside one
interval (spans ≤ 2V_i: 2^(2/3)V_iα_i^(1/3) + 8V_i/b), or a flat middle; triples inside an interval of C_i are
consecutive in the whole list Z, so C4.25's one-line-per-slope and slope-sum apply on the full domain: non-last
slopes cost ≤ (48/5)T/b ≤ 10T/b, the last line's middles lie in two intervals of length R_i at its extreme points.
The telescoping |Z ∩ C_i| ≤ loss_i + |Z ∩ C_{i+1}| needs no nesting. Constants: 9600^(1/3) = 21.25 ≤ 21.5;
i ≥ 1: 0.8·9600^(1/3)/2^i ≤ 17.2/2^i; 38.7 < 39; 8(1 + 8/70) = 8.914 ≤ 9; R_J ≤ n/10. (9) exact. Endpoints: J ≤
1 + log₈(T/n); ln b ≤ (12/e)b^(1/12), 12/(e·ln 8) < 9/4. T > √b: 11 + 14(J + 1) ≤ 14log₈b + 39 − 14log₈n ≤ 14log₈b +
7 needs n ≥ 8^(16/7) ≈ 116 (holds); 63/178 + 7/161 = 0.3974 < 0.40. T ≤ √b: 11 + 5(J + 1) ≤ 21 + 5.625b^(1/12)
(≤ the stated 7.5); 15/72 + 21/161 = 0.3388 < 0.40. Close: n ≤ 97.5Z, mZ = (bTm²)^(1/3) ≤ 100b^(4/3) ⇒ mn ≤
9750b^(4/3); second case Z³ = bT/m < T^(3/2)/(1000√b) ≤ b/1000 ⇒ n < 9.75b^(1/3).

## Table: line, claimed, mine (exact or rigorous)

| Line | Claimed | Mine |
|---|---|---|
| 36–38 | H ≤ 249 on [210, 2162160); H(2162160) = 2835/11 | first H > 249 at 2162160, = 2835/11; max below: 12636/55 = 229.75 at 1995840 |
| 198 | L ≤ 7, F ≤ 410, τ ≤ 4 (·b^(1/3)) | 6.768, 409.248, 3.527 |
| 199 | L ≤ 33, F ≤ 235000, τ ≤ 9 (·b^(1/4)) | 32.272, 234118.0, 8.447 |
| 214 | 500, 4, 10⁶ | 491.6, 4, 22361 |
| 219–220 | < 10000; < 1000 at n = 2 | 8962.76; 983.25 |
| 223 | 274, 112 | 273.75; 4 + 108 ≤ 112 |
| 226 | 36, 89 | 36.50, 89.29 |
| 274 | 5·640, 4, 4·640 | 3200, ≤ 4, ≤ 2560 (sum 5764) |
| 284–285 | R_i ≤ T/(20·8^i); εR_i < 1/24 | T/(24.49·8^i); 0.0408 < 0.0417 |
| 309 | ≤ 10T/b | 9.6T/b |
| 315–319 | 21.5Z, 17.2Z/2^i, 39Z, 9 | 21.25Z, 17.0Z/2^i, 38.7Z, 8.914 |
| 331, 333 | 31.5b^(1/12) + 7; 21 + 7.5b^(1/12); < 0.40n | same (n ≥ 116 suffices); 21 + 5.625b^(1/12); 0.3974n, 0.3388n |
| 336 | 9750 | 97.5·100 = 9750 |

## `One.lean` (point g; read in full, not compiled by me)

Scan (rule 5): no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`,
`syntax`, `native_decide`, `sorry`, `admit`, `opaque`; the only hits are the four `#print axioms` lines (70–73).
`by decide : 2 ≠ 0` is kernel `decide`, not `native_decide`. All variables real except `j : ℕ` in `dyadic` (used
only through casts and `omega` on `i < j`): no natural-number subtraction or division anywhere. The import
`Mathlib.Basic.Real.Basic` is used by 15 other contributed files that compiled here.
- `smallT`: m, b, T > 0, m³ ≤ 500³b⁴, mT² ≤ 4b² ⇒ m²T ≤ 10⁶b³. True (m⁴T² ≤ 5·10⁸b⁶). Carries line 214, third
  claim, at T ≤ √b. Used with the hypotheses the text has.
- `dyadic`: for f : ℕ → ℝ, f 0 ≤ a and f(i+1) ≤ f i + r + e/8^i + c/2^i for i < j ⇒ f j + (8/7)e/8^j + 2c/2^j ≤ a +
  jr + (8/7)e + 2c. True for all reals (checked by the induction). With r = 4 + 10T/b, a = r + 8T/b + 21.5Z,
  e = 0.8T/b, c = 8.6Z it is the summation of the losses (8) into (9) (e, c ≥ 0 let the left extra terms drop).
- `terminal`: m > 0, n ≥ 1, T > 0, b ≥ 1, T ≤ b, m²T ≤ 10⁶b³, 10000³b⁴ < (mn)³, D ≥ 0, Dn² ≤ 6400T² ⇒ (Dn)³ ≤
  640³b⁵ and D³n² ≤ 640³b⁵. True (bn⁶ > 10⁶T³, then the chain closes to equality). Carries (7) and the D³n² bound
  of §4 **in the first case of (5) only**; the second case is in writing (one line, correct).
- `finish`: b, m, n > 0, Z³m = bT, m²T ≤ 10⁶b³, n ≤ n/5 + 0.40n + 39Z ⇒ (mn)³ ≤ 10000³b⁴. True (9750³ ≤ 10000³).
  The final absorption, first case of (5) only; the endpoint estimate "≤ 0.40n" is an input, proved in writing.
Not in Lean: §1, §2, the products, the sieve, (8), the cited lemmas, the endpoint estimates, the application to
digits. The notes say so (line 366–367).

## The script (point h)

Steps resting on `check.py`: the six products (`products()`) and the sieve (`threshold()`); the rest
(`local`, `windows`, `ranks`) are tests of intermediate steps, not used by the proof. Both recomputed with my own
code from the definitions (above). The script's sieve multiplies at "exact prime powers" via `j % (q*p)`; mine uses
smallest prime factors and the integer i·H(i) = Π p^(a−1)(p + a(p − 1)) (3^a(1 + 2a) at 3): same first failure.

## Kill rules of issue 191 (point j)

Met: partial result with explicit coverage and a stated obstruction (lines 340–347); zero column (y = 0, t = 1,
u = 0) covered in §1 and §2; ranks integral; critical products and thresholds by exact arithmetic. "Coverage of
all bases ... for a full result" is not met, and the text does not claim a full result.

## The sentence the record may state

"At s = 1 (one digit), for every b ≥ 210, X ⊂ [b, b²), Y ⊂ [0, b), n = |Y| ≥ 2, with (W\*) at e = 1: mn ≤
10000·b^(4/3) whenever n ≤ 160 (1000 at n = 2), or n ≥ 10·b^(1/3), or m²T ≤ 10⁶·b³ (T = lcm of b/gcd(b, y)), or
every b/gcd(b, y) ≤ √b, or some t = b/gcd(b, y) > √b has 4 + 4H(t) ≤ 1000·√(b/T); in particular unconditionally
for 210 ≤ b < 2,162,160 (exact sieve: H(b) ≤ 249 there). With C4.23: constant 10000 at s = 1, n ≥ 2, for every
2 ≤ b < 2,162,160. Written; one referee so far (A: PROVED AS STATED); four auxiliary inequalities in Lean
(compile: separate report)." It answers item 2(i) of the open list for s = 1 below 2,162,160 and conditionally
above; not for s = 2.

**Open range, as it should be recorded:** b ≥ 2,162,160 with H(b) > 249 and (A) of C4.27 failing; T > √b; 161 ≤
n < 10·b^(1/3) (indeed n > 89·b^(1/12)); 1000·b·√(b/T) < m ≤ b·min_{t_y > √b}(4 + 4H(t_y)), so every t_y > √b has
H(t_y) > 249; and mn > 10000·b^(4/3).

**Must not be stated:** an absolute constant at s = 1 for all b; constant 1000 except at n = 2; anything at n = 1
(false there, C4.28's review); anything on listing or on conjecture 4; that Lean proves the counting.

## What I re-derived and what I only read

Re-derived: §1 whole; §2 whole including every case of the local claim and the CRT step; all of §3 (own exact
computation); §4 whole including the hypotheses of the cited (4); §5 (8) assembly, all constants, (9) and the
endpoint terms. Read only (cited, accepted earlier): C4.25 §3's three lemmas (one line per slope, the 2R/v count,
derivative separation 5/(6vv')) as re-derived in `pr188/CHECK-A.md` (d); C4.21/C4.26 cube-root counts (re-derived
here in passing). Not done by me: tests on real floors (B's point i); compiling.

## Slips (none changes a constant)

1. Lines 45 and 40–43: "H(b) > 249" is implied by the displayed range; the sharper consequence (every t_y > √b
   has H(t_y) > 249, so t_y ≥ 2,162,160; n > 89·b^(1/12)) is missing.
2. Line 98: (4 + 4H(t))b ≤ (4 + 8τ(b))b already (H ≤ 2τ); 12τ is loose, harmless.
3. Line 331: "since n > 8^(7/3)" is stronger than needed (n ≥ 8^(16/7) ≈ 116); correct as written.
4. Line 333: 21 + 7.5·b^(1/12) can be 21 + 5.625·b^(1/12); the stated value is a valid weaker bound.
5. Line 266: R ≤ √(b/3) (δ ≥ 2), stated as R ≤ √b; harmless.
6. Line 29: the constant 1000 at n = 2 is the trivial count below b ≈ 1.12·10⁴, and 10000 is trivial for b ≤ 251:
   worth one clause in the record.

Rule breaches of my own: none. Nothing of mine runs on the M4 (foreground run, exit 0) or on ivory.
