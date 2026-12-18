# PR 84 (`unit-arcs`, issue 83): referee A

Written 2026-12-18 17:58 UTC (`date -u` read just before). Contribution read in the working copy at `931c772`,
`contrib/lumen/unit-arcs/` (NOTES.md, Arcs.lean in full; test.py and reproduce.sh read, not run). Working files:
`contrib-checks/pr84/A/` (FIRST.md written before the proof was read; size.py, sim.py, diag.py and their outputs;
lean/ logs). Computation on eventeo in `~/research/contrib-check-pr84-a/`, one process at a time, nice 15,
`ulimit -v 3000000`, Python standard library, my own code.

## Verdict

**PROVED AS STATED** (the theorem and the diagonal application), on top of XII15 Lemmas A, B, T as stated there
(stated and tested there for every m). I found no gap; two one-line omissions are noted under "Slips".

## Recordable statements

1. **Theorem (unit arcs).** Let h ≥ 2, m = b − 1 = hN with m ≥ 2048(h² + 2)², 1 ≤ a < h, gcd(a, h) = 1, Z ∈ {1, −1},
   x = Z + aN with gcd(x, m) = 1. Then J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉; more precisely, at each end there is
   an integer k in that end's cube window with |k| ≤ √(2m) + 3h² + 1 whose cube digit D(k) equals the square digit
   at an address ρ ≡ R·j (mod m) with 7 ≤ ρ ≤ m/10 − 7.
2. **Diagonal application.** Let x be a unit digit, Z ∈ {1, −1}, Q, r ≥ 1 with m | Q(x³ − Z) and m | rQ²(x² − 1).
   Then h := m/gcd(m, x − Z) divides D = gcd(m, rQ²). If h = 1, x ∈ {1, m − 1} (no long end for m ≥ 71, XII15
   Lemma T); if h ≥ 2, x = Z + a·(m/h) with 1 ≤ a < h, gcd(a, h) = 1, so x has no long end whenever
   m ≥ 2048(h² + 2)², in particular whenever m ≥ 2048(B² + 2)² for any B ≥ rQ² (the bound is monotone in h).

Not vouched for: the remark that in `divisor-ranks` §3 the caps are r ≤ 10, 7, 5 (I checked only the arithmetic
rQ² ≤ 45 and 2048(45² + 2)² = 8,414,676,992 < 9·10¹²), nor how 86/88 invoke it.

## The argument, line by line

**§1 identities (checked by hand, then exactly in sim.py at every case).** x² = mB + s with s = 1 + cN ∈ [0, m)
(needs N > 1); X = Z + Ne; Rs ≡ 1 (mod m) iff us ≡ −c (mod h), solvable since gcd(s, h) | gcd(x², m) = 1; u even
(h odd: add h; h even: a odd, x odd, N even, c even, so every representative is even). (1): uX ≡ usx = −cx (mod h)
because X − sx = x·mB; and (2Za + a²N)x = e − a exactly. Expansion F(k) − εx²/m = J₀ + τ + σ: exact (X·k/m =
Zk/m + ek/h, X/m² = Z/m² + 3a/(hm) + ψ/W, εx²/m = εB + ε/m + εc/h). (2): s/m + x²/m² = (ch + a²)/W +
(1 + 2aZ/h)/m + 1/m² exactly, so Rj/m = z′ − Aᵢ − δ mod 1; |δ| < (1 + 3 + 1/m)/m < 5/m. The §1 test: with g = 1,
(i) and (ii) of Lemma A are exactly 0 ≤ z′ + t < 1 and 1/b ≤ z′ < 1 − 1/b; [7/m, 1/10 − 7/m] lies inside the
arc I of Lemma B(d) at both ends ((E − 4)/m ≥ 1/10 − 4/m; 3/m < 7/m); Lemma B(b) addresses (high ρ ∈ [1, E − 4],
digit j = ρ + 1; low ρ ∈ [3, E − 2], digit κ = ρ − 1 ≥ 2, as Lemma A needs). E ≥ 8 holds.

**§2 selection.** Orbit case (h ∤ eu): τ(hn) is constant; J₀(hn) − J₀(0) = XC(hn) + en; h | uC(hn) since u is even;
the starts move by −ue/h, a coset of a subgroup of order h/gcd(h, ue) ≥ 2, spacing ≤ 1/2, so a closed side of
length ≥ 1/2 contains a midpoint and one half-arc (1/20 ≥ 1/30) lies in it. Shared case (h | eu): I re-derived
u(J₀(k+u) − J₀(k)) ≡ (a − e)(ku + C(u)) + uv ≡ u (mod h) using ak ≡ 1 − XC(u) − v, uX ≡ a − e, h | eku; the eC(u)
terms cancel, so no divisibility of eu/2 is needed at even h. Then A₀(k + u) = A₁(k), equal cuts, three pieces of
total 1/10. τ = 0 handled. Both cases occur in my runs (1,560 orbit, 784 shared; 74 with τ = 0; 1,165 with i = 1).

**§3 sweep.** Periodicity mod W: h | C(h²l) (h·l·(h²l − 1) even), so cut and starts are fixed. (3) re-derived:
X(dk + C(d))/m loses e(dk + C(d))/h ∈ ℤ, X·d/m² = Zl/N² + 3al/N + ψl. The drift formulas at both ends re-derived
from (3) with d = εWλ; κ bounds: high 0 < κ < 2W² + 1 (C(W) ≥ 3h(h − 1) for h ≥ 2, equality at h = 2), low
−W² < κ < W². Monotone increments, step ≤ W²(n + 2)/m, total ≥ W²C(n)/m ≥ 1 (n(n − 1) ≥ 2m/W²). |kλ| ≤ K*.
Margins at the hit: z′ ≥ (K* + 12)/m, |σ| < (K* + 5)/m, so 0 < z′ + t < 1 and the address lands in
[(K* + 7)/m, 1/10 − (K* + 7)/m] ⊂ [7/m, 1/10 − 7/m]. Constant: η + 2(K* + 12)/m ≤ (W + 2)√(2/m) +
(4W² + 6W + 26)/m ≤ 1/32 + 4/2048 = 17/512 < 1/30 (17·30 = 510 < 512), using m ≥ 2048(W + 2)² and
4W² + 6W + 26 ≤ 4(W + 2)² (W ≥ 1). K* + 5 < m/10 follows.

**Diagonal.** m | Q(x³ − Z) gives x³ ≡ Z mod m/gcd(m, Q), and gcd(m, Q) | D, so mod m/D; with x² ≡ 1 there,
x ≡ Z. Then h | D; gcd(a, h) = 1 from gcd(m, aN) = N; 1 ≤ a < h from 0 < x < m and h ≥ 2.

## Slips (no effect on the result)

- Diagonal: "Modulo m/D we have x³ ≡ Z" omits that gcd(m, Q) divides D (true, one line, above).
- §2 orbit case: "one lies on that side" needs the side closed and the spacing ≤ 1/2, both true; the text says it.

## Computed (exact integer/rational arithmetic)

- `size.py` → `size.out`: for every h = 2..300 at the least multiple m₀ of h ≥ 2048(h² + 2)²: the chain
  η + 2(K* + 12)/m < 1/30 with the exact n and an upper bound for √(2m) holds; worst margin 1.31·10⁻⁴ (h = 300);
  h = 2: 67/92160; h = 3: 1283/2478090; h = 4: 613/829440; h = 5: 29/85314; h = 9: 64423/141086790;
  h = 24: 210707/855255060. The chain itself first holds at 0.96–0.99·m₀ (the constant 2048 is nearly tight for
  this chain, not for the theorem). No failure at any multiple in [m₀, 3m₀) for h ≤ 5. Headline numbers
  confirmed: 14,108,672 (h = 9); 549,890,039,808 (h = 128); h = 257 gives 8,934,880,462,848 < 9·10¹², h = 258
  gives 9,074,754,265,088 > 9·10¹²; 684,204,032 (h = 24).
- `sim.py` → `sim.out`: the written construction executed literally for h = 2..12, 15, 16, 18, 24, 30, at m₀ and
  shapes just above (consecutive N, N mod h³ random, 7× and 50× above for h ≤ 9): 1,172 units, 2,344 (unit, end)
  cases; every identity asserted; selection succeeds; a hit within λ ≤ n (at most 0.95 n); |k| ≤ K*; and the
  ACTUAL cube digit at k equals the ACTUAL square digit at ρ (my own b-ary/b-adic digit code, not [X5.1]): 2,344
  collisions present. Exact J, K from the [C12] definitions for 1,020 of these units: all < ⌈m/10⌉, longest end
  0.39 % of m (h = 3).
- `diag.py` → `diag.out`: every m ≤ 2500, unit x, Z, Q ≤ 6, r ≤ 12 with both congruences: 581,636 cases, h | D
  always, the stated form always (largest h seen 63 at (Q, r) = (3, 7) = rQ²).

## Lean (`Arcs.lean`, 216 lines)

Scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`; the only hits are the three `#print axioms` lines.
Compiled unmodified (sha256 702033ab…) on eventeo, Lean 4.36.0, Mathlib fc4f59e5 (the pin), systemd scope
MemoryMax 7500M: **exit 0, no warnings**; my AxCheck.lean (imports the built olean): `fits_iff` uses propext,
Quot.sound; `shared`, `orbit`, `select`, `shift`, `period` use propext, Classical.choice, Quot.sound.

What it states, against the text: `fits` = a closed piece of length 2W (1/30) of the arc [y, y + 6W] (1/10) inside
[L, R], units 1/(60W); `index` = XC(k) + ⌊Ψ/W⌋ (ediv, W > 0), `cut` = 60W(1 − τ), `loc` = start with
A = 60ε(ch + a²) + 60huεB, matching Aᵢ. `select`: from az = 1 + hw, 2 | u, uX = a − e + hj, for ANY integers
P, A, e, X: some k with a fitting piece on [0, cut] (i = 0) or [cut, 60W] (i = 1); this is §2 in full generality.
`period`: for d = h²l, cut and starts unchanged and 2m³F(k)/m shifts by 2m²(Z(dk + C(d)) + 3ahl) + 2mZd mod 2m³,
which is (3); it does not need Z² = 1. NOT in Lean: the §1 identities (in particular (1) and (2)), the sweep and its
size estimate, the application of Lemmas A, B, T, the diagonal application. Lean proves the local lemmas only.

## Not checked

The cited XII15 Lemmas A, B, T beyond reading their statements (relied on as stated, per the assignment); the
`divisor-ranks` caps; the uses in 86/88; test.py not run. Controls below the bound and over many shapes are
referee B's.

## Rule breaches

None. Nothing written under /tmp or /dev/shm; nothing of mine left running on ivory or eventeo (checked 17:58 UTC).
