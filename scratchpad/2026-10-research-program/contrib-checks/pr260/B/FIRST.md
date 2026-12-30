# Pull request 260, referee B: what I expect, written before reading the contributed argument

Written 2026-12-29 (after 23:51 UTC, `date -u`), from C4.36 §§5 to 6, C4.44 §§3.2 to 3.3, the entries C4.51, C4.52,
C4.61, C4.62 and the compile reports 29c and 29i only. Index: Lean's i is the SHORTER depth (step i to i + 1), j = i − n.

**The draw.** A lower root (r pairs, inverse c, width m) and k frozen word pairs give a frozen history of 2j letters,
j = r + k, with starting mass W = mass(path(x, w), 2j) (zero when the prefix is illegal or over the cap). From it the
draw is continued WITHOUT killing for n + 1 new pairs (C4.51 `run`): square letter, then cube letter, each uniform
among the spare (unused, nonzero) letters of the bin its word class prescribes. The average is `Tuple.av` over this
continued law, of mass one (C4.51 `normalized`).

**The test and centres.** A subprobability on letter tuples (arity a, weights w, deadlines d_q); H_l = mass of atoms
whose coordinates are unused and nonzero at min(l, d_q); centre u_l = λ_l^a (ordinary) or w·∏ λ_min(l,d_q)
(weighted), λ_l = 1 − 2l/b; δ_l = H_l − u_l. Z = δ_(i+1) − δ_i = (u_i − u_(i+1)) − L_i on every path (C4.52).

**The mask.** J = survival (under the cap) through the first n new pairs, i.e. through k + n pairs of the word part,
tested before the last new pair (C4.36 §6: "drop just the last pair's survival requirement"); not a conditioning.

**One signed slot.** For θ = σt: X = J·e^(θδ_i)·(e^(θZ) − 1), and C4.52's `contribution` = Re(W·E[X]).

**The Taylor estimate I expect.** E = e^(θδ_j), v = θ(δ_i − δ_j), u = θZ. Pathwise
e^(θδ_i)(e^u − 1) − E·u = E·[(e^v − 1)(e^u − 1) + (e^u − 1 − u)]. With |e^x − 1| ≤ 2|x| and |e^x − 1 − x| ≤ x² for
|x| ≤ 1: |…| ≤ E(4|v| + |u|)|u|. With |v| ≤ n|t|P/p (C4.62 `earlier_block`, the continuations agree through 2j) and
|u| ≤ |t||Z|, |Z| ≤ P/p (`pointwise`), P = 2a(M + 1): |E[X] − E·θ·E[JZ]| ≤ E·(4n + 1)·t²·(P/p)·E[J|Z|] ≤
E(4n + 1)t²(P/p)E|Z|, valid when (n + 1)|t|P/p ≤ 1 (so |u|, |v| ≤ 1). **Expected constant (4n + 1)**; the true factor
on any case is near n|v-ratio| + 1/2 at small t, so a mutant with a smaller factor will hardly fail on small cases:
the room should be large. The record's form O(t²E[Z²] + (t²/p)E|Z|) = O(t²/(pb)) is the same up to Z² ≤ (P/p)|Z|.

**The per-slot bound.** With |E[JZ]| ≤ G(D + 1/p)/b (C4.62 `four`/`large_drift`, G = max(rateK n, 10C)) and E|Z| ≤
C/b: |contribution| ≤ W·E·[G|t|D + G|t|/p + (4n + 1)PC·t²/p]/b ≤ W·E·K(1 + |t|D)/b with K = G + (4n + 1)PC, using
|t| ≤ p and t² ≤ p (from |t| + t² ≤ p) and monotonicity of P, C, G in the arity a ≤ n. At n = 800, M = 4:
(n + 1)P_n = 6,408,000; K ≈ 10^775.3 (P = 8000, C ≈ 3200·9^801 ≈ 10^767.85, (4n + 1)PC ≈ 10^775.26 dominates G ≈
10^770.8). Temperature: |t|³ ≤ p and ((n + 1)P_n)² ≤ p give (n + 1)|t|P_n/p ≤ p^(−1/6) ≤ 1, and |t| + t² ≤ p for p ≥ 8.

**What would refute it.** A legal start, test and t meeting the hypotheses with |E[X] − EθE[JZ]| above the stated
error (e.g. an |Z| bound failing for repeated letters or early deadlines; the earlier-block bound failing when the
history is not frozen at j; a mask at k + n + 1 used on one side and k + n on the other).

**Where I expect it to be weakest.** (1) The fine-branch inputs (`Balanced`, `WordTests`, `Windows`, `aligned`,
`distinct`, |δ_j| ≤ D) and `ChargeBound` are hypotheses, not derived (the indexed family is pull request 258). (2) D is
per root and per slot; the record's D_j is the maximum over ALL tests at that root; the per-slot statement must allow
D to be that maximum (D ≥ |δ_j|). (3) The sum over slots and lower roots, the bound on T, (6) are not here. (4) The
record's temperature ranges p^0.26 and C_*p^(1/4) against |t|³ ≤ p: p^0.26 < p^(1/3) fine; C_*p^(1/4) needs
C_*³ ≤ p^(1/4). (5) Sizes: K ≈ 10^775, content only for b far beyond computation.

**Small exact cases I will test.** Full enumeration of the continued draw at small p, R, n with frozen histories
(including zero mass, partial survival, a coordinate frozen inside the block, mixed deadlines), t = 0, both signs;
the pathwise Taylor identity and bound, the averaged bound, and mutants (mask through the last pair, factor < 4n + 1,
opposite sign of the linear term, |Z| worst case replaced by the mean in both factors).
