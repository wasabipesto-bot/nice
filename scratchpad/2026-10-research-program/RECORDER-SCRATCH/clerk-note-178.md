# Clerk note 178 (2026-12-30, after round 177): pull requests 270, 272, 274 and 276 checked (entries C4.70, C4.71, C4.72, C4.73); step (2) of target B complete in Lean; a new high-value target C in the open list

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call. Sources (read them whole before writing): `contrib-checks/pr270/CHECK-A.md` (235 lines),
`CHECK-B.md` (222); `contrib-checks/pr272/CHECK-A.md` (210), `CHECK-B.md` (206); `contrib-checks/pr274/CHECK-A.md`
(250), `CHECK-B.md` (210); `contrib-checks/pr276/CHECK-A.md` (219), `CHECK-B.md` (248);
`contrib-checks/compile-2026-12-30b/REPORT.md` (281 lines; recorded by the coordinator from the compile agent's
returned text, with a note under its title); `contrib-checks/ASSIGNMENTS-2026-12-30b.md`; the contributions
`contrib/lumen/initial-mass/`, `contrib/lumen/unit-count/`, `contrib/lumen/first-derivative/`,
`contrib/lumen/second-derivative/` in the public working copy (read only); the entries C4.36, C4.37, C4.41, C4.66,
C4.67, C4.68; `W3/C4-AP.md` §1.1 ((Y0)); `contrib/lumen/paired-heads/TRANSFER.md` §§2.1 to 2.3 (C4.37's text). The
findings are posted on the four pull requests (2026-12-30). Where this note and a report differ, follow the report
and say so in your hand-back. Round 177 (C4.66 to C4.69) is published; the public repository is at `3baa58a8`;
`PUBLIC/OPEN.md` and `PUBLIC/publish.py` were edited by the coordinator at 11:51 UTC on 2026-12-30: read them fresh.

**What is new in kind.** (1) **Step (2) of target B is complete in Lean.** C4.70 supplies the one piece C4.66 to C4.68
lacked, the lower bound on the starting mass of C4.36 §2 at the root class a₀ = 2; with it the end statements are no
longer only a comparison: ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12·p^(−1/5) at every 1 ≤ s ≤ pR/8 (C4.36 §7's "ν_s1 ≥ 1 − o(1)",
as a lower bound on the weighted mass). C4.71 passes from the mass to a count of distinct classes
(5·p^(s−1) ≤ 8·4^s·|G_s|) and gives **(Y0) of `W3/C4-AP.md` §1.1 in Lean on an unbounded family of bases** (for every
B a prime p > B and R = p^6 + 1 with a good η at the depth of (Y0)); both referees of 272 set `letter`, `good`,
`depth` beside (Y0) word for word. (2) **Step (3) has begun:** the two elementary estimates of C4.37 §2.1 and the
single-piece bound at the start of its §2.3 are in Lean (C4.72, C4.73); they are analytic statements with no
nice-number predicate in them.
**Limits that must stand beside every sentence on them:** (a) every statement of C4.70 and C4.71 that goes beyond
depth ⌈p^(2/5)⌉ needs log p ≥ 100·`coeff n 4`: about 1.83·10^777 at n = 800 (the fixed row, R² ≤ p^15), about
8.2·10^20 at the smallest growing case (a = 0, which is R = 1), about 4.5·10^1091 at a = 9: beyond any computation,
nothing at a reachable size, and the conclusion ν_s1 ≥ 5/8 itself fails at small sizes (270-B: 0.567 at p = 5, R = 8,
s = 5); (b) the root class is a₀ = 2 throughout; (c) (Y0) in Lean is NOT Theorem TZ, NOT the prefix count (X), NOT
(b) or (Q), NOT the transfer estimate: the three-part base, Lemma TZ and the sizes of C4.36 §8 are written and not in
Lean; (d) C4.72 and C4.73 are estimates under displayed finite hypotheses: the partition into pieces, the resonance
count of §2.2 (claimed, issue 277), the near-vertex argument, the sum over pieces, (1), (2), (5) of C4.37 and every
threshold in the base are NOT in Lean, and deriving the hypotheses of each application from the record's parameter
bounds stays written. Conjecture 4 is OPEN and nothing here bears on it.

**Under check after this round: nothing.** Issue 277 is a claim (the Fourier step of the transfer estimate, C4.37
§2.2, in Lean), acknowledged, open. **In work here after this round: nothing.**

## Entry C4.70 (above C4.69): Conjecture 4, the lower bound on the starting mass of C4.36 §2 in Lean and, with C4.66 to C4.68, the mass bound of §7 at the root class 2: ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12·p^(−1/5) at every 1 ≤ s ≤ pR/8, from log p ≥ 100·coeff(n, 4). Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 270 (`contrib/lumen/initial-mass/`: NOTES.md, eight Lean modules `ModLifts`, `LiftDigits`,
  `DigitTests`, `BadChildren`, `RootFailures`, `EarlyMass`, `MassRange`, `FirstEstimate`, two scripts), merged
  `a496c151` on 2026-12-30, for claim 269 (target B step (2)); checks `contrib-checks/pr270/CHECK-A.md`, `CHECK-B.md`
  (files `A/`, `B/`); compile `contrib-checks/compile-2026-12-30b/REPORT.md`. 33 public theorems, namespace
  `Lumen.Start`: 28 on the three standard axioms, `reduces` on `propext`, `residue`, `square`, `cube`, `low_lift` on
  `propext` and `Quot.sound`; no `sorry`. It builds on `InitialRecords` of C4.68 (and through it C4.66, C4.67)
  and on `RootPair` (imported, not copied; same hashes as compiled before).
- **Statement** (the compile report's section on 270, "In ordinary mathematics"; b = pR, ν_i1 = `Tail.total p R v 2 i`,
  d₀ = ⌈p^(2/5)⌉): `failures`, `early`, `first_estimate`, `uniform`, `bounds`, `fixed`, `growing`, `compatible`, as
  printed there, with every hypothesis of `fixed` as printed (p prime, 3 < p, R > 0 coprime to p, R^i·v_i ≡ 1 mod
  p^i at every i, R² ≤ p^15, 100·coeff(800, 4) ≤ log p, 1 ≤ s, 8s ≤ pR; `growing`: R ≤ p^a and coeff(block a, 4)).
- **What it replaces**: the starting estimate of C4.36 §2 (the first pair, the lifts, "at most 4l + 3 choices are
  excluded", the union bound, ν_i1 = 1 + O(d²/p) through depth d) and, with C4.66 to C4.68, the sentence of §7 "From
  §2, ν_s1 ≥ 1 − o(1)", with o(1) = 12·p^(−1/5), at every 1 ≤ s ≤ b/8 (s < d₀ included).
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A, by reading) and holding on every case computed, `fixed` and `growing`
  read only with their arithmetic redone by hand (B); no error, no gap, no counterexample, no hypothesis that
  nothing satisfies, no difference from the recorded text that changes its content.
- **Points for the record** (take each from the reports; these are the ones that must appear): (i) **the object**:
  `failure` and `Tail.total p R v 2 i` are the measure of C4.36 §2 (same root 2 + p·a, same inverse at depth i, same
  letters, cap ⌊p/2⌋, weight, denominator p^(i−1) at every depth); B's tree enumeration and direct enumeration agree
  on 226 depth rows. (ii) **against the recorded text** (B §6 lists six, A its own list; none an error): Lean works
  with Y^e mod p^(l+1) and digit equality, not the offsets or the slopes R^(−(l+1)); the first pair as legality and
  residues 4, 8 mod p; the weight bound exp(8i²/p) with 4i ≤ p and explicit constants 1 − 3i²/p, 1 + 8e·i²/p; §7's
  o(1) explicit, at every s ≤ b/8, through C4.66 to C4.68 with vacant extras and not through the record's §6 at
  its own constants; a₀ = 2 fixed; s < d₀ covered. A: the hypothesis 4i ≤ p is not needed for the lower side of
  `early`; the compile report: 3 < p is redundant given the coefficient condition. (iii) **satisfiable** (both):
  R = 1, v_i = 1, s = ⌊p/8⌋, any prime with log p ≥ 100·coeff(800, 4) = 1.82721338358·10^777 (778 digits); growing
  a = 0: 8.21176367132·10^20; a = 1: 1.633·10^33 (A); a = 9: 4.5326·10^1091. (iv) **measured, exact, own programs**:
  B: 2,447,638 root-depth evaluations, 34,146 legal parents, p ≤ 29 through d for R = 1, 2, 3 and deeper runs (p = 5
  to depth 8, p = 7 to depth 7, p ≤ 19 to depth 5) with R up to 12, two inverse representatives, 0 failures; the
  bound 4l + 3 attained by 279 parents; `failures` worst 0.857 of the bound (p = 23, R = 3, i = 2); A's counts as its
  report gives them. (v) **the contributed table** (three rows) and both spot cases reproduced exactly by both.
  (vi) **mutants** that fail: 4l + 2 (16 runs); the root class 1 (all 3,466 first-pair cases); the denominator p^i
  (at i = 1 in all 79 runs); "cap ignored" and "weight one on capped paths" change ν in 98 rows, all with 4i > p, and
  cannot fail `early` or `first_estimate`. (vii) **outside every hypothesis** the conclusion ν_s1 ≥ 5/8 fails at
  small sizes (0.567 at p = 5, R = 8, s = 5; 0.539 at p = 7, R = 8, s = 7): information only, the threshold is
  needed. (viii) **all rules of claim 269 met** (both). (ix) **dependence**: without C4.66 to C4.68 `fixed` and
  `growing` fall; `failures` and everything before it stand; B §8 lists which later statements use which record.
  (x) not checked by either: the Lean proofs beyond their statements.
- **Must not state**: a count of distinct classes (that is C4.71); (Y0) (C4.71); the transfer estimate; the chain as
  a whole; an effective threshold; content at a reachable size; another root class than 2; anything on conjecture 4
  beyond "open".
- **Rule slips** (log line only): as the last section of each report states them; the compile agent's write of its
  report declined by the harness and the report recorded by the coordinator (text unchanged); the coordinator's
  assignment gave a wrong count of modules in the common build folder (152; the compile report's counts stand).

## Entry C4.71 (above C4.70): Conjecture 4, from the weighted mass to a count of distinct low words on unit classes in Lean, 5·p^(s−1) ≤ 8·4^s·|G_s| at every 1 ≤ s ≤ pR/8, and (Y0) of C4-AP §1.1 in Lean on an unbounded family of bases, from log p ≥ 100·coeff(800, 4). Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 272 (`contrib/lumen/unit-count/`: NOTES.md, five Lean modules `UnitWeights`,
  `UnitResidues`, `UnitClasses`, `UnitDepth`, `UnitUnbounded`, two scripts), merged `908c88f9` on 2026-12-30, for
  claim 271 (target B step (2)); checks `contrib-checks/pr272/CHECK-A.md`, `CHECK-B.md` (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-30b/REPORT.md`. 20 public theorems, namespace `Lumen.UnitCount`: 18 on the three
  standard axioms, `recover` on `propext`, `same_word` on `propext` and `Quot.sound`; no `sorry`. It builds on
  `FirstEstimate` of C4.70 (imported, not copied).
- **Statement** (the compile report's section on 272, "In ordinary mathematics"; G_s = `classes p R s`): `letter`,
  `good`, `classes`, `depth`, `clean_count`, `actual`, `extract`, `fixed_count`, `growing_count`, `y0`,
  `original_range`, `unbounded`, as printed there. `original_range` concludes only p^6 < pR and
  |G_s| ≥ p^(s−1)/(2·9^s) (the compile report; the notes say so).
- **What it replaces**: the passage of C4.36 §§1, 7 from the mass to the count |G_s| ≥ p^(s−1)/(2·9^s) (with the
  stronger 5·p^(s−1) ≤ 8·4^s·|G_s|), and the question (Y0) of `W3/C4-AP.md` §1.1 as posed (infinitely many b with
  P < b^(1/6) and a good η), answered on the family p prime above the threshold, R = p^6 + 1.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A, by reading; B at the level of statements, holding on every case
  computed: 96 cases, p ≤ 23, s ≤ 6, b ≤ 68); no error, no gap, no counterexample, no hypothesis that nothing
  satisfies, no difference between a Lean definition and the recorded text it replaces.
- **Points for the record** (from the reports): (i) **(Y0), word for word** (both, each in a section of its own):
  `letter`, `good`, `depth` are (Y0)'s digits, test and depth; zeros read, the last cube digit included, repeats
  across the two words counted. (ii) **`unbounded` has no hypothesis at all** and imposes nothing on the
  factorisation of R: the family need not be the three-part bases of C4.36 §8; what `y0` gives at those bases, and
  what Theorem TZ still needs (the three-part base, Lemma TZ, the sizes: written, not Lean), as report A states it.
  (iii) the growing row at a = 6 also gives (Y0) with P < b^(1/6), from log p ≥ 1.06·10^409 (A): take the figure
  and its conditions from A's passage. (iv) **the weight** 4^s per path (the record has 3^(2s)); the full
  denominator p^(s−1); a legal path over the cap is paid for too. (v) **the map** η = v_s·y mod p^s: injective, onto
  units with R^s·η ≡ 2 mod p; only the image of the restricted root set is used. (vi) **the contributed controls
  reproduced exactly** by B with its own code: 171,721 good classes of 518,976 units; 38,480 restricted indices;
  14,189 legal images; 6,484 with a zero, 15,102 with a cross-word repeat, 3,557 first failing on the final digit,
  361 legal paths killed by the cap; mass at least 5/8 in 59 cases. (vii) **mutants** that fail (B): the denominator
  p^s; the last cube digit dropped; zero allowed; repeats tested within words only. (viii) **dependence**: the end
  statements rest entirely on `Start.fixed` and `Start.growing` of C4.70; without them `extract` stands as a
  conditional statement and the end statements fall. (ix) not checked by either: the Lean proofs beyond their
  statements.
- **Must not state**: Theorem TZ, (X), (b), (Q) or the transfer estimate in Lean; (Y0) "at every base", at fixed
  small p (for example P = 3) or at a computable base; a practical construction of η; an effective threshold;
  anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Entry C4.72 (above C4.71): Conjecture 4, the first estimate of C4.37 §2.1 in Lean with an explicit sharp constant: |Σ e(f_j)| ≤ cot(πδ/2) ≤ 2/(πδ) when the differences lie in one strip [a + δ, a + 1 − δ] and are monotone; in the discrete form, the derivative form and on the shifted grid. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 274 (`contrib/lumen/first-derivative/`: NOTES.md, seven Lean modules `KLStrip`,
  `KLCoefficient`, `KLTelescope`, `KLDiscrete`, `KLEquality`, `KLMean`, `KLGrid`, two scripts), merged `446116c7` on
  2026-12-30, for claim 273 (target B step (3)); checks `contrib-checks/pr274/CHECK-A.md`, `CHECK-B.md` (files `A/`,
  `B/`); compile `contrib-checks/compile-2026-12-30b/REPORT.md`. 37 public theorems, namespace `Lumen.KL`, all on the
  three standard axioms; no `sorry`. It imports no contributed module.
- **Statement** (the compile report's section on 274, "In ordinary mathematics"): `first_difference`,
  `first_derivative`, `shifted_grid`, `sharp`, as printed there (sums unnormalised; `spanGrid` empty for n ≤ 1).
- **What it replaces**: the first estimate of C4.37 §2.1 (first paragraph), with O(1/δ) made the explicit
  cot(πδ/2) ≤ 2/(πδ); `shifted_grid` is the statement §2.3 applies in both of its places ("elsewhere" and "split at
  the vertex": two applications give 4/(πδ)).
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated; no error, no gap, no counterexample.
- **Points for the record** (from the reports): (i) **the constant** re-derived by hand by both from
  w = 1/(1 − e(x)) = (1 + i·cot πx)/2; **attained**: `sharp` at δ = 1/(2m + 1) (|S| = cot(πδ/2) to 10^(−61) for
  m = 1 to 50), and also outside that family (n = 1; δ = 1/2 with constant increments 1/2; n = 3 at δ = 1/3: B).
  (ii) **against the record** (B lists five; none an error): explicit constant; hypotheses needed only on the open
  span between the first and last sample plus continuity on the closed span; Lean's sums unnormalised where the
  record's S_J(k) is an average; the unpaired last term inside the telescope; Lean's `k` is the start index (the
  record's k = (u, v) is the frequency) and Lean's R any real ≥ 0. (iii) **index ranges**: the strip hypothesis for
  j + 1 < n, monotonicity for j + 2 < n, nothing asked past the last sample; n = 0, 1, 2 covered. (iv) **the uses in
  §2.3**: the Lean statement fits with δ′ = √(Λa)/N ≤ 1/2 for large b; deriving those hypotheses from the record's
  parameter bounds stays written, not Lean; §2.2 does not apply the first estimate. (v) **measured, own programs**
  (hypotheses in exact rationals, sums at 64 and 70 digits): A: 4,050 + 804 sequences, 12,336 admissible grids of
  33,600 (6,414 with negative k), 180 grids split at a vertex; B: 15,120 sequences (n = 0 to 200, δ from 1/101 to
  1/2), 9,336 grids, 7,540 splits at the vertex; smallest margins as B gives them. (vi) **mutants** that fail: the
  bounds cot(πδ) and 1/(πδ); a strip that crosses an integer; monotonicity dropped; the last term dropped from the
  identity; the strip put on the t-derivative instead of the index derivative (B: 528 of 2,156 grids). The two
  failing families of the notes give |S|² = 2m² exactly. (vii) **the contributed `check.py`** (B): its 17,280
  sequences and 1,864 grids re-derived; 978 of the grids have n = 2, where monotonicity is vacuous; its δ = 1/2
  sequences are trivial; float tolerance 10^(−9). (viii) `admissible` is stated in Lean for every m and δ ≤ 1/2,
  more general than the notes (compile report). (ix) **all rules of claim 273 met** (both). (x) not checked by
  either: the Lean proofs beyond their statements.
- **Must not state**: the second estimate (C4.73); the resonance count of §2.2; the piece bound or the sum over
  intervals of §2.3; (1), (2) or (5) of C4.37; a threshold; the chain as a whole; anything on conjecture 4 beyond
  "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Entry C4.73 (above C4.72): Conjecture 4, the second estimate of C4.37 §2.1 in Lean with explicit constants, |Σ e(f_j)| ≤ 4CM√μ + 9/√μ when μ ≤ |f″| ≤ Cμ, and the single-piece bound at the start of its §2.3, |Σ| ≤ 13N/√(RB) on the shifted grid under three finite inequalities. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 276 (`contrib/lumen/second-derivative/`: NOTES.md, seven Lean modules `SDSpacing`,
  `SDBands`, `SDDiscrete`, `SDMean`, `SDVariation`, `SDTest`, `SDGrid`, two scripts), merged `a4fe4a59` on
  2026-12-30, for claim 275 (target B step (3)); checks `contrib-checks/pr276/CHECK-A.md`, `CHECK-B.md` (files `A/`,
  `B/`); compile `contrib-checks/compile-2026-12-30b/REPORT.md`. 24 public theorems, namespace `Lumen.Second`, all on
  the three standard axioms; no `sorry`. It builds on `KLGrid` of C4.72 (imported, not copied): the compile report
  lists what it uses (`first_difference` in `middle` only; `sample_slope`; the grid definitions).
- **Statement** (the compile report's section on 276, "In ordinary mathematics"; m = max(n − 1, 0)): `discrete`,
  `variation`, `small_span`, `second_derivative`, `grid_sum`, as printed there.
- **What it replaces**: the second estimate of C4.37 §2.1, with O_C made the explicit 4CM√μ + 9/√μ for any μ > 0,
  C ≥ 1, M ≥ max(1, m) (cutoff 1/4 where the record has 1/16), and the single-piece estimate at the start of §2.3:
  with B = cKa the bound is (13/√c)·N/√(Λa), the record's "variation o(1)" being (R/N)wU ≤ 1, its "√Λ/N = o(1)"
  being RB/N² ≤ 1/4, and the new hypothesis (n − 1)/N ≤ w carrying the piece's length.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A: given C4.72; B: for all six named statements, sound in both regimes);
  no error, no gap, no counterexample, no hypothesis that nothing satisfies.
- **Points for the record** (from the reports): (i) **the constants** re-derived by hand (A): at most 1 + δ/μ
  indices in a window of width δ (`narrow`); each fibre costs 2(1 + 1/δ) + 1/δ ≤ 4/δ exactly when δ ≤ 1/2 (`band`,
  δ = √μ); at most V + 2 attained floors (`floors`); the last term charged once; the two cases μ ≤ 1/4 and μ > 1/4
  of `second_derivative`. (ii) **the mean value step** (`step_value`): one interior point z for F(z + 1) − F(z)
  gives the second difference as h(t) with gap constant 1; separate mean value points for the two increments would
  not (both, as each states it); the sign of h is derived by Darboux, not assumed. (iii) **index ranges**:
  `Gaps (n − 1)` and `Span (n − 1)` cover every consecutive pair of increments; no sample past the last is used;
  n = 0, 1, 2 covered. (iv) **against the record** (A; none an error): the differences listed under "What it
  replaces"; regularity needed only on the hull of the samples; r any real. (v) **the record's pieces meet the three
  finite hypotheses for large b** (both, in writing, each with its own constants: A with U = 13K and the two
  exponents as it gives them, B with U = 16K and B = 2Ka; record each as its report states it); A did not re-derive
  the record's own case t₀ ∉ [1/4, 1], v ≠ 0; constant sign is not needed as a Lean hypothesis. (vi) **dependence
  on C4.72**: without `first_difference` the sum bounds `middle`, `band`, `charged`, `discrete`, `variation`,
  `small_span`, `second_derivative`, `grid_sum` fall; the spacing, floor and mean value lemmas stand. (vii)
  **measured, own programs** (exact rationals, sums at 70 digits): A: 7,072 discrete instances, 61,988 bands, 448
  second-derivative cases, 2,273 grids, 14,538 increments exactly on a boundary (all in the middle), largest ratio
  of a sum to its bound 0.245; B (sums at 80 digits): 7,756 discrete cases (n = 0 to 300), 11,356 quadratic and
  cubic phases (4,439 with μ ≤ 1/4, 6,917 with μ > 1/4), 4,276 grids (355 with RB/N² = 1/4 exactly, 697 with
  (R/N)wU = 1 exactly), 55,836 increments exactly on a boundary, 295 cases that jump over empty fibres; smallest
  margins and largest ratios (0.266, 0.249, 0.108) as its section (h) gives them. (viii) **mutants**: fail as they must: V + 1 floors, a
  gap that changes direction, non-strict outer pieces, the last term not charged; never fail (room, not error):
  3/δ per band; and the bound without μ ≤ 1/4 can fail only at n = 2 (f = (0, 1), μ = 100: |S| = 2 > 1.8); B: fail as they must: μ ≤ 1/4
  dropped from `discrete` (at n = 2 for μ > 64), a gap that changes direction (|S| = 277 against 19), non-strict
  outer pieces (5,062 cases), the floors lemma with V + 1 (d = (9/10, 11/10)), the last term uncharged (off by
  exactly 1), `grid_sum` without (R/N)wU ≤ 1 (5.77 times the bound) and without RB/N² ≤ 1/4 (at n = 2); cannot fail
  at the level of the sum (room about 2.8): 3/δ per band, V + 1 floors, the last term. (ix) **all rules of claim 275 met** (A; B lists the 16 one by one). (x) not
  checked by either: the Lean proofs beyond their statements.
- **Must not state**: the partition into pieces; the resonance count of §2.2; the near-vertex argument; the sum over
  pieces; (1), (2) or (5) of C4.37; any threshold in the base; the transfer estimate; the chain as a whole; anything
  on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Dated pointers (the log allows them), one sentence each, dated 2026-12-30

- At **C4.68** and at **C4.67**: the starting mass their end statements compare with is bounded below at the root
  class 2 (C4.70): with it ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12·p^(−1/5) at every 1 ≤ s ≤ pR/8, from the same thresholds.
- At **C4.66**: its records are used, through C4.67 and C4.68, in the mass bound of C4.70 and the count of C4.71.
- At **C4.36**: its starting estimate of §2 and the sentence of §7 "ν_s1 ≥ 1 − o(1)" are in Lean at the root class 2
  (C4.70), and the count of §1 with (Y0) on an unbounded family of bases (C4.71), from log p ≥ 100·coeff, beyond any
  computation; §8 (the three-part base, Lemma TZ, the sizes) is written and not in Lean.
- At **C4.37**: the two estimates of its §2.1 and the single-piece bound at the start of its §2.3 are in Lean
  (C4.72, C4.73); its §2.2 is claimed (issue 277); the partition, the near-vertex argument, the sum over pieces,
  (1), (2), (5) and the thresholds are not.
- At **C4.41**: of the chain behind (b) and (Q), step (2) of target B (C4.36's sections 2 to 7 for the indexed
  family, and the count with (Y0)) is in Lean from thresholds beyond any computation (C4.45 to C4.71); the transfer
  estimate is begun (C4.72, C4.73).

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md`: the stamp; 1(e): "Claimed:" stays issue 277 as written; the sentence "Under check, merged and
  not yet refereed or recorded: …" goes ("Under check: nothing."); "In work here: nothing." stays; "Pull requests 46
  to 276 are checked and recorded"; "every claim up to issue 275 was delivered and is closed"; the list of
  contributed results gets four bullets in the form of the last ones.
  **Target B, in place** (its length as now, at most four lines more): the count of steps in Lean, in every place
  it stands (target B, item 1, and wherever else you find it): the steps of C4.36 become twenty-two, of its sections
  2 to 7 and the count of §1 (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.71), and two estimates of C4.37 §2 (C4.72,
  C4.73). "Left, in order": step (1) as now; step (2) complete in Lean for the indexed family at the root class 2:
  after C4.65 to C4.68, the lower bound on the starting mass (C4.70), so that the mass at every depth 1 ≤ s ≤ pR/8
  is at least 5/8 and at least 1 − 12·p^(−1/5), and the passage to a count of classes with (Y0) on an unbounded
  family of bases (C4.71), all from log p of about 10^777 at n = 800, beyond any computation; (3) the transfer
  estimate of C4.37: in Lean its two estimates of §2.1 and the single-piece bound of §2.3 (C4.72, C4.73); claimed its
  §2.2 (issue 277); open: the partition into pieces and the near-vertex argument, the sum over pieces, (1), (2) and
  (5) of C4.37 and its thresholds (word the open parts from the "must not state" lists of the reports of 274 and
  276, no more); then the assembly (C4.36 §8 and C4.41 are written, not Lean), effective thresholds and a reading by
  a person. The words "a comparison of masses and not ν_s1 ≥ 1 − o(1)" go from every status sentence (search
  `PUBLIC/OPEN.md`, `PUBLIC/README.md`, `RESULTS.md`): where a sentence speaks of C4.67 or C4.68 alone it stays a
  comparison; where it speaks of the state now, it is the lower bound of C4.70 at the root class 2. The sentence on
  the constants stays.
  **Item 1 of the numbered list, in place**: "its suffix half (Y0) proved on paper (C4.36)" gets "and in Lean on an
  unbounded family of bases from thresholds beyond any computation (C4.71)"; the count of steps as above. **Item 8,
  in place**: after "With (Y0), proved on paper at those bases (C4.36)" say what report A of 272 says `y0` gives at
  the bases of C4.36 §8 (one clause, C4.71), no more. Search for every other sentence that says (Y0) is on paper only
  and make it true in place.
  **A new target C**, after target B and before the paragraph "Next, existence of nice numbers beyond prime powers"
  (the heading's date becomes 2026-12-30). Text, to be fitted to the file's style without changing a number (the
  numbers are from the search's own count model, `YIELD/yield2.txt`, and from the sizes of the ranges; do not cite
  the file, it is not published):
  "**C. A second nice number found without enumeration** (the goal of the search itself; items 4 and 7). The only
  nice number known is 69 in base 10. On the search's count model (the admissible n of a base times the chance that
  square and cube together use every digit once, with the residue factor) the expected number of nice numbers is
  8.5·10^−4 in base 64 and 3.2·10^−4 in base 65, 0.012 over bases 58 to 80, 0.14 over 58 to 100, 0.35 over 58 to
  110, and the running total passes 1 at base 120 (1.43 over 58 to 120). Enumeration stops long before: at one
  femtosecond per admissible n, about the measured rate of one current graphics card, base 64 takes 56 days, base 80
  about 6·10^8 days, and base 120 has about 2·10^48 admissible n. So on this model a second nice number most likely
  sits in a base between about 110 and 200 (10^43 to 10^90 admissible n), out of reach of any listing. Wanted: a
  method that produces a nice number in such a base, or decides one such base, at a cost far below the size of its
  range: a construction; a search on the digit conditions from both ends that meets in the middle; a method on
  carries or lattices; a proof that confines the candidates to a set small enough to list. A number found is
  verified by one squaring and one cubing and is recorded at once, whatever the method. What is on record does not
  do it: the existence results (conjecture 1 at b = 2^k; Z12.7, Z12.8, Z12.19, Z12.20) are counts with thresholds
  beyond any computation and construct nothing; the listing methods save nothing at a computable base (C4.2, item
  7); exact resolution of the middle digits is the obstruction (item 4). No method is known. A negative result with
  a reason (why a family of methods cannot reach base 110) is recorded too."
  Check against the README that "the only nice number known is 69 in base 10" agrees with what the public files
  say; if they say it differently, use their sentence. The line under the heading ("The targets that would change
  the record most …") stays.
- `PUBLIC/README.md`: the conjecture-4 section only where it counts or lists the steps of the chain in Lean or says
  that (Y0) or the starting mass is on paper or missing (the same replacements, clauses only; "Last update" by
  `date -u`); row 4 of the 12-line table unchanged; 12/12 after.
- `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: under the referee-work comment remove the line with `"contrib-checks/pr270/"`,
  `"contrib-checks/pr272/"`, `"contrib-checks/pr274/"`, `"contrib-checks/pr276/"` (keep the comment line);
  `contrib-checks/compile-2026-12-30b/` goes out with this round; the IDs C4.70, C4.71, C4.72, C4.73. Nothing else.
- LEDGER (`| DAN12 |` row: last clause true: nothing under check, issue 277 claimed and open, step (2) of target B
  complete in Lean, nothing in work here), JOURNAL (one dated bullet under the head entry "2026-12-30: daily cycle
  51"), the document of record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name. Target C names no outside manuscript and no outside person.
- Level words for the four entries: "proved in Lean, contributed, compiled here unmodified; statements audited twice
  against the recorded text". Every sentence on the mass bound of C4.70, the count of C4.71 or (Y0) in Lean says
  "from thresholds beyond any computation" (or "log p of about 10^777 at n = 800") or its equivalent in that place,
  and (Y0) in Lean is always "on an unbounded family of bases". Every sentence on C4.72 or C4.73 calls them
  estimates of C4.37 §2.1 (and the single-piece bound of §2.3) and does not say the transfer estimate is in Lean.
  No sentence says that the chain, Theorem TZ, (X), (b), (Q) or the transfer is in Lean, or that an estimate has
  content at a reachable size. Conjecture 4 is OPEN; for C4.55 only "on paper, conditional, asymptotic, read here
  only".
- Before-copies in `RECORDER-SCRATCH/before-2026-12-30/` with the suffix `.r178`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
