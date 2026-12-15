# PR 18 (`contrib/lumen/c5-interior`) — check by referee A

Started 2026-12-15 03:10 UTC by a first agent in the role (stopped after ~15 min); continued and finished by a
second agent from 03:25 UTC. Everything kept from the first agent was re-verified (below). Working files:
`contrib-checks/pr18/A/`.

## Verdict

**PROVED AS STATED** (relative to V2, i.e. with the same status as V2's Theorem C: a written proof whose other
lemmas were read by three referees, not formalised).

**Recordable statement.** For every integer b ≥ 20 there is K(b) such that every k ≥ K(b) with `KFeasible b k`
has an n ≥ 1 with N(n) = k·**1** (`KNice b k n`). This is V2's Theorem A with 216 replaced by 20: the same
`KNice`, the same `KFeasible`, every feasible k ≥ K(b); K(b) is not evaluated and differs from V2's. It is proved
by V2's Theorem C with Definition 5.2 replaced by the contribution's vectors and IC(b) replaced by the same
inequalities for those vectors, which hold for every b ≥ 20 by a uniform hand argument (no finite check).

## What changed and why everything else is unchanged

New design: (A_*)_0 = X = 10Q/17 (= V2's (A_*)_0), A′_0 = Y (= V2's A′_0), A′_c = (1 − Y)/(p − 1) for c ≠ 0,
A_* := (Ā − sA′)/(1 − s), A_l := A′ + ε(e_{l−1} − w). So Q, Ā, X, ε, w, the offsets, the box, ι, η, ρ, m are
literally V2's numbers; only the p − 1 nonzero coordinates of A_* and A′ move.

Point (1), every use of Definition 5.2 in V2 (checked section by section):

| use in V2 | what is used | new design |
|---|---|---|
| Lemma 4.1 (both parts), §9 step 3 | probability vector, all entries ≥ 1/(2(p−1)); (ii) is independent of v | holds (below) |
| Def 5.3 / Lemma 5.4(a) | coordinate sums 1; A^{(0)} = A^{(q)} | holds (sums 1 exactly; outer states identical) |
| Lemma 5.4(b) | Σ_l w_l e_{l−1} = w; S_0 = S_p = Q/2, S_c = Ā_c | holds: S_0 = (1−t)X = Q/2, S_p = sY + (2t − z)X = Q/2 |
| Lemma 5.4(c) | row 0 = −X e_1; columns j ≥ 2 = ε(unit differences) (independent of A′); ‖A_* − A_1‖₁ ≤ 2; X ≥ 1/(2(p−1)) for ι ≤ 120p; X ≤ 1/2 for column norms ≤ 3 | all hold; only column 1 changes, and only through (A_* − A_1)_c, which enters the back-substitution with weight ≤ 2 |τ_1| as in V2 |
| Lemma 7.3 square part | S(t) = Σ_l (t_{l+1} − t_l) Σ_a A^{(l)}_a ψ_l(a), which needs the two outer states equal | holds |
| Lemma 7.3 cube part, 7.4 | Lemma 4.1(ii) only; strings fixed before lifts | marginal-free |
| Lemma 7.5, 7.6, §9 order | ι (same number), m, η thresholds | unchanged |
| Lemma 3.6, 6.x, 8.x, 2.x | none (coefficient ranges, codes, lengths) | marginal-free |

No use of the old uniform tail of A_*, of the symmetry c ↔ p − c of the states, or of numerical values of the old
nonzero coordinates exists outside the proof of Proposition IC (which the contribution replaces). The
contribution's own §4 trace agrees with this table.

Point (2): the changed first column is handled correctly (contribution §3 = my check; τ_1 = −r_0/X, back
substitution, |τ|_∞ ≤ ι‖r‖₁). The one-sided bound (1): (p − 1)u_c ≤ 1 and p(p − 1)u_0 ≥ p − 3, re-derived by
hand from Lemma 2.5's floor law (r = U/p ∈ {p/g, 4p/g}, 3r ≥ p; zero bin ≥ r − 2h − 1; p(2h + 1) ≤ 3r) and checked
exactly for b ∈ [20, 400] ∪ {500, 1000, 2048, 4097}. Both bounds are **attained with equality** (p(p−1)u_0 = p − 3
at b = 22, 28, 34, 40, …; (p − 1)u_c = 1 at b = 394, 400, 1000), so they are sharp but only non-strict inequalities
are used downstream. Correct.

Point (3), every size condition of V2 other than IC, smallest base at which it holds (exact, `A/thresholds.py`,
`A/thresholds-out.txt`):

- Lemma 2.7, 2.9 (lattice, collision): b ≥ 7 (stated; digit b − 6 ≥ 1).
- Lemma 3.6 (signs): every p ≥ 1.
- Lemma 4.1 (strings): p ≥ 3.
- Lemma 5.1(a) (σ, z, w_l ≤ 67/(64p)): exactly from p = 8 (b = 9); stated p ≥ 19.
- Lemma 5.1(b) (1 − 3z ≥ ε₀, z < 2t_1; separation of ≤ 3-sums, enumerated for p ≤ 30): every p ≥ 2.
- Lemma 5.4(c) ι ≤ 120p: every p ≥ 2 given X ≥ 1/(2(p−1)).
- Lemma 7.3 last line 2p² + 5p + 25 ≤ 3p²: p ≥ 9 (b = 10).
- Lemma 7.5 (5 ≤ p²): p ≥ 3.
- Lemma 8.1 as written (b^{1/6} − 1 ≥ 0.64): **b ≥ 20 exactly** (1.64⁶ = 19.46); its conclusion itself holds
  from b = 4 (j = 3, exact).
- Def 3.0, Def 5.2, §9: "b ≥ 20" by hypothesis.
- Contribution's own: 237/2000 ≤ s ≤ 1/8 and (p−1)w ≤ 67/64 from p = 13; (p−1)Q ≥ 3/2 and Q ≤ 11/100
  (from (1) alone) **exactly from p = 19** (tight: 5·18/20 − 3 = 3/2; 11p³ − 200p² − 111p − 900 = 240 at p = 19).
- **b ≥ 216 is used nowhere in V2 except Proposition IC.** So 20 is the binding threshold (Lemma 8.1's line and
  the contribution's (2)).

Point (4): `A/design.py` (exact rationals; from V2's definitions, not from `check.py`) at every b ∈ [20, 215] in
full mode (coset law = floor law by enumeration, Lemma 5.1, both designs, all p states coordinate by coordinate,
2S(t⁰) + 3u = (5/b)**1**, all q derivative columns, structure of J, J τ = r solved for six unit vectors) and in
light mode at b ∈ [216, 400] ∪ {500, 1000, 2048, 4097}: every claim holds. Old IC fails exactly at
{21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70} (V2's list). New design: min over
all bases and entries of (p − 1)·entry = 614336257637781913/1106174668240322373 ≈ 0.5554 at b = 22 (entry of A_l;
equals the contribution's figure); max column norm 0.772; max sampled |J⁻¹r|/ι = 0.126.

Point (5): same theorem, same notions, same feasible k (Lemma 0.1, 8.1, 8.2 and §9 untouched); not weaker.

## Gaps and slips

None that affects the result. Minor: (i) the contribution's §4 is a dependency trace in prose; the table above
makes it complete. (ii) The Lean file's link from `bin` to V2's coset law (Lemma 2.5) and from `s`, `w` to
Definition 5.1 is on paper, as NOTES says.

## Lean (`Interior.lean`)

Scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`; only two `#print axioms` commands. Compiled on eventeo in
`~/research/contrib-check-pr18-a/` (lakefile/manifest/toolchain as `pr9-11-review`, `.lake/packages` links to the
same targets) by the first agent with the brief's command: exit 0 for `Interior.lean` (sha256 52474fc7…, equal to
the contribution's) and for my `A/lean/AxA.lean`; every theorem depends only on `propext`, `Classical.choice`,
`Quot.sound`. It proves: (a) `upper`, `lower`: the bin {i < pr : p ∤ i, ⌊(p+1)i/(pr)⌋ = c} has ≤ r elements and
the zero bin ≥ r − 2⌊r/(p+1)⌋ − 1; (b) `bandBounds`, `cubeBounds`: bound (1) for p ≥ 19, p ≤ 3r, p ≤ 3t; (c)
`modified`: for p ≥ 19, 237/2000 ≤ s ≤ 1/8, (p−1)w ≤ 67/64, i ≥ 0, every coordinate of the new A_* and of
A′ + (i − w)/20 is ≥ 1/(2(p−1)), and (1 − s)A_* + sA′ = Ā coordinatewise. A sanity instance (b = 20) is in
`AxA.lean`. It does not prove: that `bin` is V2's coset law, the offsets' bounds, Lemma 5.4, or anything of the
construction.

## Rule breaches

None. While locating the "State" section of `PLAN-2026-12-13.md` to add my line, the first lines of that section
were printed, including one line reporting referee B's verdict; I read it only after my verdict was formed and
used nothing from it. No contributed script run. Nothing written under /tmp; nothing left running on ivory or
eventeo.
