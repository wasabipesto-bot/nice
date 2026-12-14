# C6A notes (2026-12-14, from 15:40 UTC)

## Route

1. Read the liaison log and the three answers (`ADVISOR/2026-12-14-c6c2*`), the liaison's `reset2.py`, `t4_eval.c`.
   Re-derived the construction from scratch in `c6a_lib.py` (own code; only the idea and the parameter shapes
   are taken from the answers): every prefix residue in closed form with canonical base-p digits (Lemma 2.2),
   the middle-third anchor a + c + d ≡ V²/3 − 3s − 1 (Lemma 2.4), the digit of each used position as
   Y + [Y ≥ θ_a(r)] with Y = (x_a(r) + λ_a i) mod p (Lemma 4.1). All exact against an independent Kronecker
   cube mod p³ and against big-integer digits from the first run (k = 11, 13, 14, 15, 17: 0 mismatches).
2. Changed the parameter rule for v₀: δ ≥ max(6V − 66, −30) (instead of v₀ = nint((p + s + 6V)/12)), so that
   every lane step is ≥ s in all three thirds. Then the pre-carry values of a third are *pairwise distinct* (Lemma
   5.1) and no "column tiling" lemma is needed at all: the count is N_a minus a carry term ≤ 4m, and the only
   loss is overlap between lane *extents* (outer envelopes). This replaces the outside answer's Lemma 4
   ("parity chains with a common carry threshold", constants unaudited) by two elementary facts: injectivity
   under a checkable hypothesis H, and containment of each lane in an explicit interval.
3. Windows 9 (cube) and 6 (square) instead of the answer's 16: all term coefficients are positive, so only the
   upper margin 1 − frac(bx/p^e) matters, and it is ≥ 1/(6p) (cube) because the base-p digit X₁ of the orbit value
   stays in [v, v + m) (thirds 0, 2) or [v₁ᶜ − 2m, v₁ᶜ] (third 1). Measured: the formulas fail at most 7 (cube) and
   4 (square) positions above a term.
4. Three tiers for the count: G (exact size of the proved digit set; O(m log m + s) by `union2.py`, cross-checked
   by `union.py` row by row and position by position), L (lane bound, O(1) per k), and the analytic Theorem 7.1.
   L ≥ 3b/4 from k = 29 on (every admissible k ≤ 2000 computed); G is needed only at k = 27 (G/b = 0.75457,
   margin 613,370 values); Theorem 7.1 covers k ≥ 42 with crude constants (η* = 3m² + 5s + 5m + 7, 27 contact pairs).
5. Ran the kill tests with the rules fixed in `SKETCH.md` at 16:03 UTC.

## Kill tests (rules fixed in advance)

| k (j) | K1 prefixes | K2 real digits | K3 | K4 G = G(pos) = real gap union ≤ D | G/b | D/b |
|---|---|---|---|---|---|---|
| 18 (2, canonical) | 0 / 1090 | 0 / 49704 | disjoint, injective | yes | 0.18893 | 0.25776 |
| 18 (6) | 0 / 260 | 0 / 245855 | **not disjoint** (hypothesis H1b false) | yes | 0.64918 | 0.65476 |
| 21 (7) | 0 / 3045 | 0 / 1904951 | **not disjoint** (H1b false) | yes | 0.65115 | 0.65872 |
| 26 (6, canonical) | 0 / 66625 | **not completed** (see below) | disjoint, digits ≥ N_a − Θ_a, square injective (`k3f_26.out`) | G(positions) = G(lanes) = 49,151,682 | 0.73242 | — |
| 27 (8, canonical) | 0 / 101170 | **not completed** | disjoint, digits ≥ N_a − Θ_a, square injective (`k3f_27.out`) | G(positions) = G(lanes) = 101,276,666 | 0.75457 | — |
| 31, 33 | — | — | — | proved L/b = 0.7933, 0.7686; G/b = 0.8024, 0.7744 | | |

On K2 at 26, 27: the independent big-integer digits (libmpdec multiplication, then a divide-and-conquer base-2ᵏ
conversion in decimal) did not finish in 80–90 min on the loaded eventeo; both runs were stopped by PID at 17:34 UTC.
The real-digit comparison therefore stands at k = 18, 21 (0 mismatches on 49,704 / 245,855 / 1,904,951 used positions)
and at every member with k ≤ 19 (`check.out` C); at 26, 27 the counts K3/K4 were taken from the proved formulas
position by position (`k3formula.py`). This is a gap in the kill protocol as fixed in SKETCH.md, stated plainly.

On K3: `SKETCH.md` listed "Y-columns pairwise disjoint" without its hypothesis. At (18, 6) and (21, 7) the lanes are
longer than p/12 (m/s = 18 and 1.05), a third-0 lane crosses a multiple of p, `lanebound.py` reports H1b false, and
the conclusion is false too. At every (k, j) where H holds (k = 18 j = 2, 26, 27, and all canonical k ≥ 22) the
conclusion holds. I read this as the lemma's hypothesis being necessary, not as a kill; the director may read it
otherwise. The kill criterion on the bound (≥ 0.75 at k = 31, 33) passes with L and with G.

## What in the outside answers was false or unproved

- **Answer 1** (found by the liaison, confirmed): the long head U = p²⌊…⌋ breaks the orbit formula on two thirds;
  V odd makes the middle-column shift even (the middle third halves). Answer 1's packing numbers (11/15 vs 9/10)
  contradict each other (it said so).
- **Answer 1, §3 table**: the middle-third field is written with ⌊(v₁ − 2r)/p⌋ and slope v₁; with the canonical
  base-p digits (u′ = p − 2) the floor contributes +r, i.e. the effective linear coefficient is v₁ᶜ + 1 = p − v₀ − v₂
  (Lemma 4.1). The answer's "signed representative" remark covers this, but the formula as printed is off by r.
- **Answer 3, Lemma 1**: "G = 9b/m − 1/5 + V" — false; G := p/5 − E = 9b/m + V exactly (5F = p − 45b/m).
- **Answer 3, Lemma 2**: S − a − c is the middle intercept only with the signed representative −2 + pv₁; with
  canonical digits the intercept is one less: a + c + d ≡ V²/3 − 3s − 1. Not an error in substance.
- **Answer 3, Lemma 3**: w = 16 is correct but wasteful; 9 and 6 suffice (positivity + margin).
- **Answer 3, Lemma 4 and the theorem** ("D ≥ (5/6)p − 800s − 160m² − 6G, every admissible k ≥ 42"): the constants
  are not derived in a checkable way (e.g. "the normalized z-field varies by at most 2m … these costs are less than
  s"), and the theorem is stated for k ≥ 42 while the bound it gives at k = 41 is 0.734. Not used here. The
  structure we prove instead (Lemma 5.1 + extents) gives k ≥ 42 analytically with our own constants, and k ≥ 27
  with the finite computation.
- **Answer 3, the j rule**: correct (unique j in the window b/216 ≤ m³ < 512b/27); we use it unchanged.
- **Answer 2, §7.2**: "O(b) sites" — there are 6s + O(1) cube and 3s + O(1) square term positions; harmless.

## Numbers (canonical member)

| k | m | s | G/b (exact proved set) | L/b (lane bound) |
|---|---|---|---|---|
| 25 | 640 | 9748 | 0.72435 | 0.5393 (H holds) |
| 26 | 960 | 13325 | 0.73242 | 0.4938 |
| 27 | 1280 | 20234 | **0.75457** | 0.5839 |
| 29 | 640 | 155975 | 0.77351 | **0.76285** |
| 31 | 1280 | 323747 | 0.80244 | 0.79331 |
| 33 | 640 | 2495610 | 0.77441 | 0.76862 |
| 35 | 1280 | 5179965 | 0.80385 | 0.80051 |

L/b grows towards 5/6 with the residue of k mod 4 visible (the canonical m oscillates by a factor 16 window).

## Process

ivory: every run under nice 19, ionice 3, ulimit 1.5 GB, timeout ≤ 280 s, one at a time, load checked (≤ 0.3).
eventeo: under ~/research/c6a only, at most two processes, nice 10, timeout; PIDs recorded (scan 439775; kill tests
442663/442665/442667/442668/442669/448328). One run (k = 21 kill test on eventeo, PID 442669) was stopped by PID after
I found its digit extraction quadratic; rerun on ivory with linear extraction. No pkill/pgrep used.
