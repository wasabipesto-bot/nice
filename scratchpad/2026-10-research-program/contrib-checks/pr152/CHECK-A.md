# PR 152 (`window-ov`, issue 151), referee A

Working copy `d6fdf73`; `Window.lean` sha256 `de909292…cdf4` (identical on ivory and on eventeo). Pinned
definitions read from `Statements.lean`/`Basic.lean` of Dan Stoyell's package at `7eb2feab` (the copy linked
from `~/research/f12s-int/.lake/packages/niceness-conjectures` on eventeo; `Statements.lean` sha256 `4cea6a1a…`
equal to our upstream copy). Working files: `contrib-checks/pr152/A/` (`FIRST.md`, `check_a.py`,
`eventeo-outputs.txt`).

## Verdict

**PROVED AS STATED** — for the relative problem, once stated precisely (below), and conditional on OVC as the
notes say. The construction, every claimed property and the central equivalence hold: written argument checked
line by line, and all 4 + 16 + 64 + 256 + 1024 + 4096 pairs for d = 1 … 6 checked in exact arithmetic against
the literal pinned definitions. The author's "important failure" is stated correctly: the construction says
nothing about conjecture 4.

## The relative problem, stated precisely, and its distance from conjecture 4

Notation as pinned: L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, B = bˢ, n = xB + y.

**Problem R.** Input: b, lists X, Y with `JoinInput b X Y` (unchanged), and a set S ⊆ {0,…,b−1}. Output: every
(x, y) ∈ X × Y with `xB + y ∈ A b` and `∀ e ∈ S, e ∉ joinWindow b x y`. In the construction
S = S(d) = {c² + 6ci : 1 ≤ i ≤ d}, and b determines d (b(d) is injective, checked to d = 2000; c ≡ 1 or 3 mod 10
separates the two cases), so S can equally be taken as a function of b. The notes leave open whether S is an
input; either reading works.

**Theorem (recordable).** For d ≥ 1 let c = 10d + 1 (+2 if 3 | c), b = 30(c⌈2c/30⌉ + 1) (so b = O(d²),
b ≡ 0 mod 30, L = 2s = b/5). Explicit injective maps u ↦ x(u), v ↦ y(v) on {0,1}^d, computable in
O(d² log d)-bit arithmetic, give legal JoinInput lists. For every pair n = x(u)B + y(v) we have n ∈ A_b,
n ≡ c (mod b³) with gcd(c, b) = 1, and: ⟨u,v⟩ = 0 ⇔ window digit 0 equals c² ⇔ every window digit is ≤ c² ⇔
no window digit lies in S(d). Hence, under the deterministic OV conjecture (log-cost RAM, which is the pinned
cost model, `Machine.lean`), no program solves R within poly(b)·(1 + M^(2−δ) + Z) for any fixed δ > 0.

**Distance from conjecture 4.** `JoinPasses` asks, besides n ∈ A_b, that the pair-dependent list
`forcedDigits b x y` (bottom s digits of n² and of n³, plus the common leading digits of the interval ends'
squares and cubes, up to s each: up to 4s = 0.4b entries) be **Nodup** and disjoint from the window. R drops the
Nodup clause entirely and replaces the pair-dependent list by a fixed set of d ≈ √b/14 values. Everything else
(lists, window, A_b, cost shape C·b^k·(1 + M^(2−δ) + Z)) is conjecture 4's.

## Line-by-line: what holds

- Parameters: 10d < c, 3 ∤ c, gcd(b, c) = 1 (c coprime to 2, 3, 5 and to c·m + 1), b ≥ 2c² + 30 > 2c²,
  b ≥ 360, s ≥ 8d + 16 (since s ≥ (2c² + 30)/10), rootBound b = L, 0 ≤ f < b. Holds for all d by the
  written argument; asserted for d ≤ 2000.
- Nonoverlapping digits: x has b/3 at s−1, u at s−2d−1 … s−d−2, f at s−4d−8; y has c at 0, v at d+2 … 2d+1,
  padding d − |v| at 2d+2. Digit sums b−1−c−d and c+d (asserted for every u, v, d ≤ 6), so n ≡ 0 mod (b−1);
  b even gives the digit-sum sieve. B/b ≤ x < B, y < B; lengths 4s and 6s (literal `len`); n < b^rootBound.
  `A b` membership asserted by the literal definition for every pair.
- Units: n ≡ c mod b³ (lowest Y digit at position d+2 ≥ 3), gcd(c, b) = 1.
- B | x²: needs 3 | b (so 9 | B and 3 | P + F) and 2(s−4d−8) ≥ s, i.e. s ≥ 8d + 16. Correct.
- Cube expansion (Lean `full`): its hypotheses are exactly what the expansion needs; I rederived it by hand.
- Fractional bound: R/B < c²/b^(d+1) + 2cd/(b−1) (Pc²/B entirely below the cut; 2cPY/B has negative-power
  coefficients ≤ 2cd; PY²/B starts at exponent ≥ 3), 3Fy²/B < 3/b, y³/B² < 1/b. Sum < 1 since
  6cd/(b−1) ≤ 3d/c < 3/10. Recomputed per pair exactly: max of 3(R+Fy²)/B + y³/B² is 0.199 (d = 6), under the
  closed-form bound every time.
- Window W = y² + 3H: constant term c² + 6c⟨u,v⟩ ≤ c² + 6cd < 2c² < b; other coefficients
  ≤ 2cd + d² + 6cd + 3d² = 8cd + 4d² < c² (as c > 10d); degree ≤ 4d + 4 < s. So no carries. Measured maximum
  nonconstant digit: 66, 276, 558, 984, 1590, 2196 for d = 1 … 6, against 8cd + 4d² = 92 … 3072 and
  c² = 121 … 3721. Window digits above position 4d+4 are 0, and 0 ∉ S.
- The equivalence: tested for every pair d ≤ 6 with the window read by the literal `joinWindow`; orthogonal
  counts 3^d (3, 9, 27, 81, 243, 729) as they must be. "Testing the first digit for one value suffices" holds.
- Reduction: OVC in dimension ⌈C log M⌉ gives b = O(log² M), so b^k = polylog M; inputs have
  O(M·d² log d) bits; dedup by sorting; run to the zero-output time bound, then test emptiness. Standard and
  correct; checked in writing only (there is no formal RAM simulation, as the notes say).

No gaps. No slips that change anything. One imprecision: the notes do not say whether S is part of the input
(either reading works, above).

## The author's "important failure"

Stated correctly. n ≡ c (mod b³) and c² < b force digits 1 and 2 of n² to be 0; both lie in
`lowDigits b (n²) s`, so `forcedDigits` is not Nodup and `JoinPasses` fails. Precisely, it is the **Nodup
clause** that rejects every pair (the notes say "the forced digits reject"). Checked by the literal
`forcedDigits`/`JoinPasses` (including `commonTop`) for every pair, d ≤ 6: JoinPasses holds for 0 pairs.
This does not show that no reduction of OV to conjecture 4 exists; it shows this one is not one.

## Lean (`Window.lean`)

Scan: none of `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`,
`syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`; three `#print axioms` lines; `by decide` (kernel)
twice. Imports Mathlib only (fc4f59e, the author's pin). Compiled on eventeo in `~/research/pr152-a/lean/`
(LEAN_PATH from `f12s-int/leanpath.txt`, Lean 4.36.0, `-DwarningAsError=true`, under `flock
~/research/pr-lean.lock`, systemd scope MemoryMax=7500M): **exit 0**; my `CheckA.lean` (imports `Window`):
exit 0. Axioms: `full` [propext]; `dot`, `repeated` [propext, Classical.choice, Quot.sound].
What it states: `full` — for naturals with 3x = B+3P+3F, Py² = HB+R, B | x², 0 < B, 3B(R+Fy²)+y³ < B², y²+3H < B:
(xB+y)³/B² % B = y²+3H. `dot` — if w = c²+6c·t+b·tail, c²+6ct < b, c > 0, then w % b = c²+6ct and
(w % b ≤ c² ↔ t = 0). `repeated` — 1 < b, c² < b, n % b³ = c ⇒ digits 1 and 2 of n² are 0. These are the
arithmetic kernels only: nothing in Lean refers to `joinWindow`, `A`, `forcedDigits` or the construction's x, y;
the input bounds, the carry-free digit analysis and the reduction are written (and computed for d ≤ 6).
`reproduce.sh` was not run (as required); nothing depends on it.

## For the record (two sentences)

Under the OV conjecture, the relative of conjecture 4 in which the pair-dependent forced digits (and their
distinctness) are replaced by one fixed forbidden set of d = Θ(√b) digits admits no M^(2−δ)·poly(b) + output
algorithm for any δ > 0, on legal lists with every pair in A_b — a conditional obstruction stronger (any δ) and
closer to conjecture 4 (actual cube window, A_b, ordinary lengths) than the recorded Hopcroft relative (δ > 2/3).
It says nothing about conjecture 4 itself: every constructed pair fails `JoinPasses` through the Nodup clause, so
neither an algorithm nor a lower bound for conjecture 4 follows, and the distinctness of the forced digits —
the very condition dropped — is what a reduction to conjecture 4 would have to produce.

## Not checked

The OV conjecture itself (an assumption); a formal RAM-level simulation of the reduction; d > 6 pairs
(parameters only, to d = 2000; the written proof covers all d).

## Machines and rule compliance

Computation on eventeo only, in `~/research/pr152-a/`, one process at a time, `nice -n 15`, `ulimit -v
3000000` for Python; Lean under the lock in a scope. Nothing written under /tmp on ivory. No contributed script
run. Nothing of mine left running on ivory or eventeo (checked 05:27 UTC, `date -u`). One near-breach: my first
saved process listing from eventeo captured other referees' command lines (including the PR 152 B referee's
command name, not its files or output); I overwrote that file with my own outputs only. My first Lean attempt
via `lake env` failed to find Mathlib (exit 1, nothing built); recompiled with the explicit LEAN_PATH.
