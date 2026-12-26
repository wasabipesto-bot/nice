# PR 180 (effective-strip), referee B

State: finished, no run pending (report written after 14:13 UTC 2026-12-26, read with `date -u`). Nothing of mine
runs on ivory or on the M4. Files: `B/FIRST.md` (written before the proof was read), `B/union_test.py`,
`B/interp_test.py`, `B/twocol.c` + `B/run_twocol.sh`, outputs `B/*_out.txt`. Text read: public repository at
`86aa8dec`, `contrib/lumen/effective-strip/NOTES.md`, plus C4.25 `uniform-columns/NOTES.md` §§2–3.
Lean not read or compiled by me (referee A and the compile agent). The contributed scripts were not run.

## Verdicts

No gap and no counterexample found in the steps I re-derived; one item (cited C4.26/C4.21 constants) only read.

| Statement | Verdict |
|---|---|
| mn ≤ K b^(1/3) B, K = 2^(2^96035), every b ≥ 2, 1 ≤ s ≤ 7 | PROVED, conditional only on the cited C4.26 §§2, 3, 7 / C4.21 §1 constants, which I read but did not re-derive |
| under (A), s = 1: mn < b^(4/3 − 1/48000) | PROVED (same proviso, via (2)); §§3–4 re-derived |
| under (A), 2 ≤ s ≤ 7: mn ≤ 1000 b^(1/3) B | PROVED AS FAR AS I CHECKED: the three-term bound, (3), the final divisibility count and Z ≤ 48 re-derived; (4)–(6) and the cell argument of "Exact divisibility" read, partly recomputed |
| every b ≥ b₀ satisfies (A) | PROVED (re-derived by hand; even b ≥ 2^(2^96021) suffices) |

Recordable statement: for every b ≥ 2 and 1 ≤ s ≤ 7, every (W\*) rectangle at e = 1 with |Y| ≥ 2 has
|X||Y| ≤ 2^(2^96035)·b^(1/3)·b^s; with C4.23 and C4.25, the same constant serves every b ≥ 2 and s ≥ 1. 1000 is
proved at s ≤ 7 only for bases with (A) (u = b^(1/48000) ≥ 2^40 and τ(b) ≤ u; all b ≥ 2^(2^96032), none below
2^1,920,000). Must not be stated: 1000 in the strip for any b in [210, 2^1,920,000), anything on the actual lists or
on conjecture 4.

## (b) Removing (A) and the reduction to b ≥ b₀ (re-derived)

- p ≥ 2^96000: a + 1 ≤ 2^a ≤ p^(a/96000). p < 2^96000, a = 96000j + r: a + 1 ≤ 96000(j+1) ≤ 2^17·2^j ≤ 2^17 p^(a/96000)
  (j = 0: 96000 ≤ 131072; j = 1: 192000 ≤ 262144; then the right side doubles). Hence
  τ(b) ≤ 2^(17·π(2^96000)) b^(1/96000) ≤ 2^(17·2^96000) b^(1/96000) ≤ b^(1/48000) once
  b ≥ 2^(1,632,000·2^96000), and 1,632,000 < 2^21: b ≥ 2^(2^96021) suffices. u ≥ 2^40 ⇔ b ≥ 2^1,920,000. ✓
  (the text's "17·96000 ≤ 2^32" is a loose but correct sufficient form).
- Below b₀: m ≤ (b−1)B, n ≤ B, so mn/(b^(1/3)B) ≤ b^(2/3) B ≤ b^(2/3+7) < b^8 < b₀^8 = 2^(8·2^96032) = 2^(2^96035) = K. ✓
- For K only the (A)-bounds at b ≥ b₀ are needed; the stronger claim "for every b with (A)" I checked separately:
  every size comparison I recomputed in §§1–4 is of the form (numerical constant) ≤ u^k, or u^k ≤ b^(p/q) with
  k < 48000·p/q, and needs nothing beyond u ≥ 2^40 and τ(b) ≤ u (hence 2^ω ≤ u, 3^ω ≤ u^1.585 ≤ u², ω ≤ u,
  4^ω ≤ u², Γ ≤ √2·2^ω ≤ 2u since 1 + p^(−1/2) < 2). I found no step that needs b ≥ b₀. So the (A)-bounds hold at
  the least admissible b = 2^1,920,000 as far as I checked.

## (e) §1 union estimate and the §3 iteration (re-derived, tested)

**My derivation of the union estimate.** S = selected integers in the domain [0, V) (all of them, not only those in
the union), cells from the left at spacing 1/ε, J = max(1, ⌈Vε⌉). The global cover: in each cell, each line
carrying a flat consecutive triple of S inside the cell, two intervals of length R at the first and last point of S
on that line in the cell (a point z between them on the line has (z − x₀)(x₁ − z) < 2ε/λ = R² by the three-point
weights, so it lies within R of an end); at most 6 lines a cell (C4.25 §3 slope sum, cited) → 12J intervals.
For a union U of p intervals (merge, clip): each component U_i is an interval, so a consecutive triple of S∩U_i is
consecutive in S. Points of S∩U outside the cover are (i) the two ends of each component (2p), (ii) middles of
nonflat triples inside U_i: consecutive-triple spans sum to ≤ 2|U_i| and a nonflat span is
≥ min((2/λ)^(1/3), 1/(4ε)), giving ≤ 2^(2/3)|U_i|λ^(1/3) + 8|U_i|ε, (iii) middles of flat triples of S not inside
one cell: at most 2 consecutive triples cross each of the J − 1 cuts (a point on a cut belongs to the right-hand
cell). Total ≤ 2V′λ^(1/3) + 8V′ε + 2p + 2(J − 1), inside the claimed bound with 2J. The 12J intervals do not depend
on U, which is exactly what keeps the count at 12 in §3 (there J = 1). ✓

**Exact test** (`union_test.py`, Fractions, λ = 1/k³, R = r rational, εR ≤ 1/24, vertex placed inside the domain
or near a cut, all selected points or random subsets): 6,500 instances, 102,733 unions (singletons on every
uncovered point; maximal runs of uncovered points; the whole range; tight intervals around every cut-crossing flat
triple and their union; random unions of 1–12 intervals), 15,311 flat middles, 906 cut-crossing flat triples.
Claims: ≤ 6 lines per cell (max seen 2, a weak test), every in-cell flat middle covered, exceptions ≤ bound — 0
failures; largest exceptions/bound 0.493. Mutants all fail somewhere: no 2p (1,463 unions), no 2J (163), cover only
the left end of each line (4), nonflat term ¼V′λ^(1/3) + V′ε (51). Outputs `B/union_out.txt` (+ seed-2 run).

**§3 iteration, recomputed.** (8): a ≤ H₀ + 5 from m ≤ u^5 b; a ≥ H₀/3 − 1 from n ≤ b; n₀ ≥ u^(H₀/3 − 6). ✓
Starting cases: j₀ = 0 with the one interval [0, b) (all n columns), or j₀ = 24 with the 12 failing intervals. ✓
Column loss: n(j − j₀)/u ≤ 48000n/2^40 < n/160 margin. ✓ (10): n₀/160 ≤ 12(1 + b/u^j) ≤ 24b/u^j gives
u^(j − a + H₀/3 − 1) ≤ 3840 < u, so j < a − H₀/3 + 2. ✓ Gap present: (1) with L = C = 1 gives ε = 1/b, λ = 3d/b³,
R = b√(2/(3d)) ≤ b/u^(j+1), εR ≤ u^(−j−1), J = ⌈b·(1/b)⌉ = 1; on the old cover (p = 12, V′ ≤ 12b/u^j) the union
estimate gives 24·3^(1/3) d^(1/3)/u^j + 96/u^j + 26 ≤ 36 d^(1/3)/u^j + 122, and d^(1/3)/u^j ≤ u^(β/3 − j) =
u^(4H₀/3 − a − 3) = n₀/u². ✓ β − (2j+2) = 4H₀ − 3a + j − 11 ≥ H₀ − 26 > 0. ✓ Gap absent, β ≤ 2H₀: group starts
> u^β apart, (1 + u^(2H₀−β))(1 + u^(2j+2)) ≤ 4u^(3a − 2H₀ − j + 11); 2a − 2H₀ − j + 11 ≤ −3 in case j₀ = 0
(a ≤ H₀ − 7) and in case j₀ = 24 (a ≤ H₀ + 5, j ≥ 24). ✓ Gap absent, β > 2H₀: every prefix distance < u^(2j+2), so
a ≤ 2j + 3 and with (10) a ≥ 2H₀/3 − 7; δ ≤ 2b/n ≤ u^(a − H₀/3 + 2); R = √(2b/(3δ)) ≤ √b; pieces of length b,
m ≤ 2·3^(1/3)V(δ/b²)^(1/3) + (1 + V/b)(20 + 2√b); exponents 7a/3 − 13H₀/9 + 20/3 ≤ … + 7, H₀/2 and
2a − 7H₀/6 + 6 are all < a − 100 for 31993 ≤ a ≤ 48005 (needs a < 51919.75, a > 24100, a < 55894). ✓
Repeated distances (11): ε = 2/b, R = 2b/√(3d) ≤ b/u^24, εR = 4/√(3d) ≤ 2√2/u^25, J = 2, count outside 24
intervals ≤ 2·3^(1/3)d^(1/3) + 16 + 4 ≤ 3d^(1/3) + 20 < n/2. ✓ The covering by u^50, m′ ≥ b/u^58, the bins (≤ u^84,
≤ u^51 values each), b/u^194 starts: ✓. Spread: ε = 1/b, λ = 3dv²/b³, R ≤ b/(v√d), J = 1, uncovered
≤ 3(d/v)^(1/3) + 10 < n/80, cover in original length vR ≤ b/√d ≤ b/u^24 (u^36 ≤ b^(1/2)). ✓ "Many starts": the
x-slope 6d(x − x\*)/b² of the y-linear term, the 16-cell determinant 4(2/b)(b/16) = 1/2 < 1, ≤ u^164 rationals,
≤ u^26 residues each, b/u^385 starts, w ≥ b/u^60: recomputed. ✓

## (h) Finite lemmas in exact arithmetic

- **(13)–(14), l = 1 and 3** (`interp_test.py`): u-free form with ρ = H/|J| in the role of u^r, the proof's own
  construction (l+1 consecutive sites of least span, Vandermonde D, D·Lagrange integral in original coordinates,
  coefficients of E = DF − A, re-interpolation at equally spaced ranks). Five families (integer/q^l on a progression,
  large-q leading coefficient with tiny perturbations, integer plus a term growing past 2/b, generic near-integer
  coefficients, root-structured a/q·Π(j − r_k)), families of 1–4 polynomials sharing J. 4,692 families, 26,794
  coefficient checks, 0 failures of any of I1–I6; largest lhs/rhs 0.033. Mutants: D = 1 fails 4,188 times, H^l for
  H^i 1,170, without 8^l ρ^l 313. The constants absorbed into u^(p+1): l = 3, 2(l+1)²2^l8^p = 2^26 and
  (l+1)2^(l+1)8^(l+p) = 2^33 ≤ u^7; l = 1, 2^7 and 2^9 ≤ u². ✓
- **Two-column bound (2)** (`twocol.c`, exact 128-bit windows): m = largest simultaneous two-column fibre, against
  P1 = 2τ²3^ω(B + b + bT²/B) (the first bound with 2u^4 → 2τ²3^ω) and, at s = 1 with T² > b, P2 = b + 3b²/T² + 72bτ.
  b = 12, 30, 151 (all pairs), 157, 211 (every 7th y) at s = 1; b = 6, 9, 11 (all pairs), 29, 31, 37, s = 2, and 8,
  s = 3 (columns on multiples of b^(s−1), where T is small): 0 violations, largest ratios 0.005 (P1) and 0.0053 (P2).
  **This test has no power**: the mutants without τ²3^ω and without 72bτ also never fail (largest m = 115 at
  b = 151). At computable b the bound is far from tight; data neither confirm nor threaten (2).
- **Divisor bound**: proved by hand above; no data needed.
- **Not testable**: anything at b ≥ 2^1,920,000; the per-cell "at most 6 lines" (my data reach 2 lines only).

## (d) Ledger, §4 (recomputed)

H = ⌊b^(1/4)⌋: blocks ≤ 3bu^60/H, fullest ≥ H/(3u^445) ≥ H/u^447 ≥ 16; (13) at l = 3, r = 447: 4u^2689 ≤ u^12000. ✓
D ≤ u^2688. Cubic: ‖Dw³/b‖ ≤ 8u^4030 b^(−7/4) ≤ u^4100 b^(−7/4) < 1/b (4100 < 36000), denominator b ⇒ b | Dw³. ✓
gcd(b, w³) | gcd(b, w)³ ⇒ t³ ≤ b²D. ✓ Quadratic difference ≤ 8u^4030 b^(−3/2) < b^(−4/3)u^(−1800) (5900 < 8000)
≤ 1/t²; w²/b² = w′²/t² with gcd(w′, t) = 1 ⇒ t² | 3D(y − y₀) ⇒ t² ≤ 3u^2700 u^82, t ≤ u^1392. ✓
Final count: (r₀ + bk + y/b)³/b ≡ 3(2r₀by + y²)k/b² + const (mod 1) ✓; b/u^1777 starts in one residue
(385 + 1392); H′ = ⌊b^(9/10)⌋, fullest block ≥ H′/u^1780 ≥ 16; (13) at l = 1: 4u^1782 ≤ u^4800 ✓; D′ ≤ u^1781;
‖·‖ ≤ 2u^3562 b^(−19/10) ≤ u^3600 b^(−19/10); ≤ 2u^3600 b^(1/10) + 1 ≤ u^3601 b^(1/10) residues; Q ≥ b²/(3u^1781),
2b/√Q + 2^ω ≤ 2√3u^891 + u ≤ u^900; n ≤ u^4501 b^(1/10) < b^(1/3)u^(−6) (4507 < 11200). ✓

## (g) §2, what I recomputed

Three-term bound: (π²/4)·6Cb ≤ 14.8u³b ≤ 18u³b; (π²/4)Γ·2bB·√(3M/(bB)) ≤ 12u√(3bBM); (π²/4)(π²√2/4)·2√(bB)
≈ 17.2√(bB) ≤ 24√(bB); sum ≤ u^5√(bBM) since √(bBM) ≥ b^(3/2). ✓ ⇒ Z ≤ u^10.
T ≤ u^18 b^(2 − 3/(2(s+1))) and bT²/B ≤ u^36 b^(5 − 3/(s+1) − s) = u^36 B at s = 2, smaller for s ≥ 3 ⇒
m ≤ u^42 B < b^(1/4)B. ✓ Final: 2^ω(1 + m/W) = 2^ω + m/8 < m/2 (2^ω ≤ u < 3b^(1/3)/8); m ≤ 4bB/√q;
Z ≤ 16G/M ≤ 48 ✓ ("summing the actual lengths": Σ 2V_i/√q ≤ 2bB/√q ✓). (5): both middle-term bounds
recomputed (49/108 − 1/2 = −5/108, i.e. u^(−2222+27); (49/36 − 3/2)/3 = −5/108) ✓.
Read only: the selector weight C ≤ ω4^ω and the q-witness remark (C4.26 §3 / C4.21 §1), the bound
D ≤ 6bB/m and the fixed-target count 2^ω√Q, (4), (6), the cell/slope argument giving (7) exact, s = 7 at the top.

## (a), (c), kill rules

- Object: same as C4.26 (e = 1, |Y| ≥ 2, X ⊂ [B, bB), no fibre hypothesis, any b ≥ 2 incl. composite, prime
  powers, 3 | b, small b — small b go through the trivial count). Junction: C4.23 (b ≤ 209, all s, 1000), C4.25
  (b ≥ 210, s ≥ 8, 1000), this (all b, s ≤ 7, K) ⇒ one constant max(1000, K) = K for every b ≥ 2, s ≥ 1.
- Implicit constants: the words "negligible" (§2, 12u^16 covering intervals) and "small" appear, but each is
  quantified on the spot ((5) per interval gives ≤ u^(−500) each; 10u^16μ). I found no O, ≪, o(1) or
  "sufficiently large" in the text. The extracted C4.26/C4.21 constants (2·3^ω(b + bt²/B),
  3^ω min(T², b^(2/3))(1 + B/T²), b + 3b²/T² + 72bτ, C ≤ ω4^ω, the three-term bound with Γ) I did not re-derive from
  the cited notes: that is the one part of the proof I only read. (2)'s final assembly from them is correct
  (τ² ≤ u², 3^ω ≤ u²; 6u^4 b at T ≤ √b; 76bu ≤ u^5 b at T > √b).
- Kill rules: an integer bound with explicit exponents, every base, below the cutoff included, no dependence on ω
  in the final constant: met. "Do not infer 1000 throughout": the text does not.

## Slips (no effect)

- "Removing (A)": "17·96000 ≤ 2^32" should read "96000·17 < 2^21 (so b ≥ 2^(2^96021) suffices)"; harmless.
- §3 (8)/(10): the cover-mass inequality is strict, so (10) is j < a − H₀/3 + 2; harmless.

## Rule breaches

None that I know of. All computation on the M4 in my folder, nice 19, one process at a time, busy count 0 before
each start; nothing written under /tmp or /dev/shm on ivory; referee A's files not opened.
