# PR 70 (`unit-cutoff`, issue 69): referee A (written 2026-12-18 05:43 UTC)

Contribution read in `~/projects/niceness-conjectures/contrib/lumen/unit-cutoff/` (PROOF.md, NOTES.md, bounds.py,
test.py, Block.lean, reproduce.sh; read only, no contributed program run or copied). My files: `pr70/A/`
(`FIRST.md` before reading the proof; `ledger_a.py` → `ledger_a.out`; `tests_a.py` → `tests_a.out`; `Axioms.lean`;
`lean/build/*.log`). Computation on eventeo `~/research/contrib-check-pr70-a/` (one process, nice 15, 3 GB cap).

## Verdicts

- **(i) Unit theorem: PROVED AS STATED** (given XII15 Lemmas A–H, T, R, Propositions 1–3 and 6 as stated and read
  there; the only new parts are the block lemma, the per-block cost (2), the extended box of Proposition 3, the
  diagonal bound (3) and the ledger, all checked here).
- **§5 (Corollary 12 outside the heavy family from 10¹⁶): PROVED AS STATED**, given the unit theorem.
- **§6 (synthesis): the LOGIC of the handoffs is correct** (every open cell lands in an input stated at a threshold
  ≤ 10¹⁶); its truth is conditional on #60, #64, #66, #68 (not vouched for here).

## Recordable statements

1. **Unit theorem.** For every m = b − 1 ≥ 10¹⁶ and every x with 1 ≤ x < m, gcd(x, m) = 1: J(x) < ⌈m/10⌉ and
   K(x) < ⌈m/10⌉. (XII15 Theorem S(b) with 2·10¹⁷ replaced by 10¹⁶.)
2. **Corollary 12 from 10¹⁶.** Every base b with m = b − 1 ≥ 10¹⁶ and m₆ = m/(2^v₂3^v₃) > 10,560 has no nice two-run
   number (inputs: the unit theorem, XII15 Theorem S(a) from 10¹⁶, XII14 Proposition V, XII16 Theorem L₀ (from
   1.02·10¹⁰), Proposition L′, [C3], [C4], [C8], [C9] with P ≥ m/9 > 1.1·10¹⁵).
3. **Synthesis (conditional).** IF (a) #60: m = 2^i3^j, i, j ≥ 3, m ≥ 10¹⁶ ⟹ no nice two-run number; (b) #64: m ≥ 10¹⁶,
   class (4; 2; 16) ⟹ J, K < m/16 + 100√m; (c) #66: m ≥ 10¹⁶, 7 ≤ m₆ ≤ 31,886, gcd(x², m) = 9 ⟹ J, K < ⌈m/10⌉;
   (d) #68's local theorem with its threshold lowered to m = 7·2^i ≥ 10¹⁶ (i ≥ 51) — a nice word has no run ≥ m/10
   whose digit has gcd(x², m) = 7 — together with the rows C12.35–41 (2^e, 3^e, 4·3^j, 3·2^i, 9·2^i, all thresholds
   far below 10¹⁶) and item 2, THEN no base with m ≥ 10¹⁶ has a nice two-run number.

## (i) The unit theorem, step by step

- **Block lemma (derived).** For A, B, C with G_A | gcd(m, A) etc.: m·(B−A)(C−A)(C−B) = m[BC(C−B) + AC(A−C) + AB(B−A)];
  each term is divisible by the two G's of its letters times the third G (which divides m). So G_AG_BG_C | mΔ, Δ ≠ 0
  for distinct letters, |Δ| < L³; three G > L·m^{1/3} would give a product > mL³. Correct; no coprimality needed.
  Tests (`tests_a.out`): 112,500 random translates over 92 moduli (prime powers, primorials, random smooth, 2²⁸3¹⁷,
  L ∈ {2, 3, 8, 64, 256}): never more than two (one at most in random data); 4,000 CRT constructions forcing three
  large gcds: never three, and G_AG_BG_C/(mΔ) reaches exactly 1 (the divisibility is sharp); 200,000 random triples
  of the divisibility, 0 failures. Two exceptions per block are attainable (contributor's CRT example; obvious).
- **How it enters XII15's first pass.** It replaces only Corollary D's off-line estimate in Proposition 1 (g = d = 1,
  Q = 1); the vanishing of G, Lemma E on the line, Lemma F(i)/(ii) and the extraction of (Q, τ) are untouched. Cost
  (2): axis l = 0: G(0) = gcd(m, nR) = gcd(m, n) ≤ |n| (R a unit) → H(1−p)/√m; ordinary l ≠ 0: √(G/m) ≤ √L·m^{−1/3} for
  ALL ordinary modes (on or off the line, so no mode is double counted) → √L m^{−1/3}(w+u)v; at most 2 exceptional l
  per side per block |l| ∈ (jL, (j+1)L], priced only when off the line by Lemma D(iv) (not small ⟹ r^{−1/2} ≤
  m^{−1/4}(√|l| + √|n|)), with |P̂| ≤ p, √l|P̂| ≤ √(p/π) (j = 0; checked: √l·min(p, 1/(πl)) ≤ √(p/π)) and
  1/(π²c(jL)²), 1/(π²c(jL)^{3/2}) (j ≥ 1; Σj⁻² ≤ 2, Σj^{−3/2} ≤ 3); plus (√m/T)B₀. All correct.
- **Ledger, recomputed** (`ledger_a.out`: N = 200,000 terms, integer fixed point with every rounding upward, sine table
  by exact-π rotation with explicit slack, tails of XII15 §5, π by Machin to 10⁻³⁸, evaluated at m = 10¹⁶; every bound
  decreases in m and every left side is constant or increases, so it holds for all m ≥ 10¹⁶):

| line | left ≥ | right ≤ | text |
|---|---|---|---|
| pass 1, (w−p)λ vs (2) | .0011865 | .0003742 | .001186 / .000379 ✓ |
| pass 1 with old (1) (kill test) | .0011865 | .0023821 | fails, as the text says ✓ |
| Q 16–60, t 1–300 | .0230 | .015609 | .016054 ✓ |
| Q 8–15, t 1–300 | .0200 | .017964 | .018598 ✓ |
| Q 1–7, t 10–300 | .0310 | .008242 | ✓ |
| Q = t = 4 | .0120 | .010258 | ✓ |
| Q, t ∈ 5–7 | .0230 | .008539 | ✓ |
| box Q ≤ 7, t ≤ 9: μ | .0440 − .004995 = .0390 | .5294/μ = 13.57 < 18 | ✓ (2ζ(3/2)/π² ≤ .529378) |
| (1, 8), w − p(w+h+1/4) | .0489617 | .003525 | ✓ |
| diagonal Q = 1, 2, 3: caps | 8, 6, 4 | survivors {1,2,3,4}, {1,2}, {1} | = XII15 Prop. 5 lists ✓ |

  Every support/plateau condition (w+h < .1 − 5/M, p − c ≥ D + 2/M, p + c < 1) holds. Resultant: 18³·7³·9·130 < 10¹⁶ and
  r|l|³ < 18³ from √r|ln| < 18. Cube step: e³ | Q ≤ 7 ⟹ e = 1, so (Q, t) = (Q, Q) or (1, 8). Diagonal identity
  m | rsQ²(l+n) re-derived and tested (160,922 exact cases, incl. digits Z + a·m/h). Handoff to 𝔈(m) re-derived for
  Q = 1, 2, 3 (coarser than XII15 5′ at Q = 1, h = 3, but Proposition 6 needs only m = hN, h ∈ {2, 3, 9}); Lemma T
  (m ≥ 9) and Proposition 6 (m ≥ 10¹²; readings A/B of XII15) apply.
- **Binding line.** Smallest relative margin: the diagonal exclusion Q = 1, r = 5 (.045953 vs .047657, 3.6 %), which
  is essentially independent of m. Binding m-dependent line: second pass Q 8–15, t 1–300, margin .00204 (ratio .898),
  least m ≈ 7·10¹⁵ by my rough solve; then Q = t = 4 (ratio .855). Pass 1 is no longer binding (ratio .315).

## §5 and §6

- §5: XII16's only reason for 2·10¹⁷ is [S](b) (its ledger lines 1–2; lines 3–18 hold from 1.02·10¹⁰ = Theorem L₀;
  Step 2(b) needs m > 1.017·10¹⁰; L′ needs S > 110 from 3.6·10⁶; Step 6's size facts from H ≥ 5.1·10⁹). With the unit
  theorem, [S](a) from 10¹⁶, L₀ and L′, m₆ > 10,560 leaves m = GP, G ∈ {3, 4, 8, 9}, P ≥ m/9 > 10¹⁵ ≫ [C3]–[C9]
  thresholds (≤ 44,184,955). ✓
- §6 cells (m₆ ≤ 10,560, after V): GP impossible (P would divide m₆); m₆ = 1 → C12.35–41 rows (2^e, 3^f, 4·3^j,
  3·2^i, 9·2^i, e = 1 excluded by V) or #60 (both exponents ≥ 3); (3; 1; 9) only 3·2^e (m₆ = 1); (4; 1; 8) only 2^e;
  (4; 1; 16) only 4P; (4; 2; 16) at every shape (incl. 7·2^e) → #64 (m/16 + 100√m < m/10 at 10¹⁶); (8; 1; 64) none;
  every g = 9 class with m₆ ≥ 7 → #66; (7; 1; 49) only 7·2^e → #68. No cell lands in no input; overlaps only harmless.
- #68 at 10¹⁶ is RE-CHECKED NUMERICALLY, not just asserted: I recomputed its seven rows at M = 10¹⁶ with d = 7 (all
  hold: extraction .0047662 vs .0011191; long .044 vs .008102; short Q = 3 .040 vs .009866; Q 4–80 and U₀ ≥ 14 .070 vs
  .014905; cross g = 1, 4 .030 vs .009668; interior .070 vs .004398; all supports/plateaus ok) and its size facts
  (i ≥ 51; 49(.098 − 24/M) > 4; 245(.083 − 9/M) > 7; m/16 + 4 < .085m; m/7 > 80). I read #68's text for further uses of
  the size and found none besides these; #68's algebra itself is not checked here.

## Gaps and slips

No gap. Slips (none affects a conclusion): (1) bounds.py's N = 4,096 tails are coarse (e.g. +.40 on H) but rigorous;
my values are lower in every row. (2) NOTES: "axioms propext, Classical.choice, Quot.sound" — `diagonal` uses only
propext, Quot.sound (a subset).

## Lean (`Block.lean`)

Scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque` (only `#print axioms`). Compiled on eventeo (Lean 4.36.0,
links as pr46-a, systemd scope MemoryMax 7500M, `-DwarningAsError=true`): **exit 0**, 12 s; my `Axioms.lean`: triple,
block: [propext, Classical.choice, Quot.sound]; diagonal: [propext, Quot.sound]. It proves: `triple` (G_AG_BG_C |
m·Δ over ℤ); `block` (no three divisors a, b, c of m with a | t+i, b | t+j, c | t+k, i < j < k, k − i ≤ L and
mL³ < a³, b³, c³; slightly stronger than used); `diagonal` (m | rQ²(1−R), m | sQ²(l+nR) ⟹ m | rsQ²(l+n)). Not in
Lean: Fourier reductions, the ledger, the application to digits.

## Not checked

XII15 lemmas and Proposition 6's table (relied on readings A/B); #60, #64, #66, #68 themselves; C12.35–41.
No rule breach of mine; nothing left running on ivory or eventeo.
