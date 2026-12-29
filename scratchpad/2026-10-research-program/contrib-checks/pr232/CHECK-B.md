# Pull request 232 (`adjacent-draws`), referee B

Lean not compiled by me. I read the eleven modules as statements (and the 228 definitions they use: `draw`, `charge`,
`odds`, `factor`, `mass`, `path`, `shift`, `turn`, `drawn`, `observed`, `gap`, `leftAt`; C4.46's `weight`,
`available`). My program `B/draw232.py` was written from O §2 and §3.4 before I read `check.py`; outputs `B/*.out`.
`B/FIRST.md` was written after the claim and the record, before the Lean proofs. Runs on the M4 in
`~/claude/contrib-check-pr232-b/`, one process at a time, nice 19, busy count read alone eleven times (0 every
time) for twelve runs (see Rules), all in the foreground, the longest 49 s; enumeration sizes asserted before
enumerating. I did not
read the other referee's files, nor the programs under `pr228/B/`. Written by 2026-12-29 00:31 UTC (date -u).

## Verdict

**No error, no counterexample, no hypothesis that nothing satisfies; two differences between the Lean statements and
the recorded sentences, both stated by the notes, neither an error.** (1) `adjacent`/`prefix_law`/`deadlines` give the
first sentence of O §6 and C4.44 §3.1's last bullet exactly, for the KILLED draws; the second sentence of O §6 ("drop
just the last pair's survival requirement from the positive term") is not in Lean: no last-pair kernel of the draw
without killing is defined in these files, so for a payoff of the last pair (the exponential tests at S₊, O §5's Z)
nothing new is proved. (2) For f = 1 the whole of O §7's step is in Lean (`observed_loss`, `fixed_step`,
`variable_step`), with E_j = ν_j{∃s: λ_j − H_s ≥ 1/10} in place of ν_j{D ≥ 1/10}; the inclusion E_j-event ⊆ {D ≥ 1/10}
is one written line (true: the single-bin tests are item 1 of O §4's 𝓗). Every exact statement I could evaluate holds
on every case; the step theorems are vacuous at every size I can reach.

## (a) Statement audit (my reading; agrees with the compile report, see end)

Notation: b = pR; V_e(a, c, y) = R^a·(c·y^e mod p^a); i = r+m, q = r′+m′, j = r+k = r′+k′.
- `paid r m k c y n F` = M(first 2r+2k letters of the depth-(r+m) words of y with inverse c) × killed draw of n pairs
  from pair k (228's `draw`), payoff F of the path. n is free: it need not be m − k.
- `adjacent`: gcd(p,R)=1, r+k = r′+k′, m = k+n+1, m′ = k′+n, R^i c ≡ 1 (p^i), R^q c′ ≡ 1 (p^q), ANY natural y, ANY
  complex F of the first 2q letters ⇒ paid(r,m,k,c,y,n,F) = paid(r′,m′,k′,c′,y,n,F). Long side: depth i stopped
  after n of its n+1 pairs, survival through those n only; short side: all n pairs. No primality, no a₀.
- `prefix_law`: the same for k+n ≤ m, k′+n ≤ m′ (earlier stops), F depending on the first 2(j+n) letters.
- `deadlines`: (1)–(6) of `adjacent`, any a₀, any F of t ↦ (remaining nonzero alphabet after 2·min(q,t) letters):
  E_{h<p^(j−1)} paid(long, a₀+ph, n, F∘history_q) = `Lumen.Law.drawn p R r′ m′ k′ c′ a₀ (F∘leftAt)`. The right
  side is literally 228's `drawn` at depth q (l′ = m′−k′ = n). The left side is NOT 228's `drawn` at depth i (that
  draws n+1 pairs); it is the record's E[J·g] for g of the first q pairs (J = survival through n). What connects it
  to ν_i is (e) below: for g = 1 only.
- `both`, `exit_mass`, `difference`, `conditional`, `live_eq`, `loss`, `observed_loss`, `depth_step`, `fixed_step`,
  `variable_step`: as the compile report prints them; my ordinary-mathematics reading is in (c)–(d).
- Record against Lean, parameters. The record applies (2) at (i, h) with width m_i and at (i−1, n) with m_{i−1}
  (⌊·/100⌋ or ⌊·/(100(A+1))⌋): long r = i − m_i, k = m_i − n − 1; short r′ = q − m_q, k′ = m_q − n. If m_i = m_q
  then r = r′+1, k = k′−1; if m_i = m_q+1 (floor change) then r = r′, k = k′. Both are instances of the hypotheses
  (only r+k = r′+k′ = j is required), and `fixed_step`/`variable_step` take exactly these widths (M = ⌊q/·⌋,
  L = ⌊(q+1)/·⌋), no equality of floors. The lower root: both sides read the same integer y; `root_agree` gives the
  same 2j letters, so the prefix weight M_j is the same object; `conditional` and `exceptional` take it at depth j
  with any inverse b of R^j (as 228's `lower_root`, R^(n+1)c and R^n c′ are such inverses).
- Hypotheses in Lean that the notes omit: none (n ≥ 1 in `variable_step` is listed; `fixed_step` fixes n = 800 and
  needs 20·801 ≤ p and λ_{q−800} ≥ 3/4, the notes' "two slack hypotheses"). The notes' "as used for j ≥ 1" is not a
  hypothesis (harmless).

## (b) The coupling (re-derived; computed)

Re-derived: V_e(i,c,y) ≡ y^e ≡ V_e(q,c′,y) mod p^j and ≡ 0 mod R^j, hence ≡ mod b^j (CRT; `same_low`), so the two
starting integers and the first 2j letters agree for any integer y. At position t the proposals a < p of either
side hit, bijectively, the digits d with R^(t+1) | P + b^t·d, P the exposed integer (`indicated`, `distinct`); equal
P gives equal sets, hence a permutation per coordinate (`permute`), chosen after the shared history inside the
induction; the expectation over (a, b) uniform on p × p is invariant under e × f, so the product law of the two
coordinates is preserved before any weight; `expose_next`/`keep` carry P forward through the modular shift
(carries only move digits ≥ k). Nothing uses R prime or equal splits. `stopped`: by `pair_mass` (mass after a
pair = mass before × charge, zero masses included) the unweighted roll of endpoint mass × F equals prefix mass ×
killed draw, for any number of steps ≤ m − k; no division by survival.
Computed (`ident5.out`, `ident7.out`, `ident0.out`; 55 cases; every lower root y mod p^j, every a₀ including p | y):
per root, the long refresh measure (both upper words uniform in their classes mod R^(n+1), O §3.4, weight on the
first 2(j+n) letters) equals the short one (classes mod R^n, full weight) as measures on shared paths: 0 paths differ.
My letter-by-letter killed draw equals the refresh form for the short side and for the full long side: 0 differ.
The literal transcription of `paid`, over EVERY split (r,m,k) × (r′,m′,k′) with r+k = r′+k′ = j (4 or 9 per case,
so m = m′, m = m′+1 and others such as (m, m′) = (4, 1)), on integer roots y < p^(j+1) (y ≥ p^j included): long =
short = my measure, 0 differences. p = 5 with R ∈ {4, 6, 7, 2, 3}, p = 7 with R ∈ {4, 6, 5, 2}, plus (13,4), (23,6),
(11,1), (9,2), (13,1); j = 1, 2; n = 0, 1, 2. Vacuous (no positive mass): p = 5 with R = 2, 3 except n = 0, j = 1
(10 cases); all other cases have positive mass (up to 6627 positive shared paths). Composite R (4, 6) and prime R
(2, 5, 7) non-vacuous; R = 1 and composite p = 9 also.

## (c) One pair (re-derived; computed)

`odds_average`: on a legal history, (1/p)·Σ_a odds = Σ over the spare letters of the bin of 1/#spare = 1 if the
count is < ⌊p/2⌋ (then #spare = available − count > 0, `remaining`), else 0. `last_slot`: the cube's history is the
old history plus the new square (`after_square` adds it to the count), so the cube test is count + 1[s = t] <
⌊p/2⌋; a cube proposal equal to the new square is not fresh (odds 0) and is compensated by #spare, which excludes
it; bin 0 has p − 1 letters (`available`); an illegal input has mass 0 and `one_letter` gives 0 = 0. `allowed` is
the cap rule of 228's `factor` (count before < ⌊p/2⌋) and of C4.46's `weight` (count ≤ ⌊p/2⌋ allowed): the same rule.
Computed: Z = exit mass with MY transcription of O's rule ("kill on exceeding the cap", square first) on every root
of the 55 cases (0 differences); the mutant "cube against the count without the new square" fails (below).

## (d) The mass step against O §7 (re-derived; computed; ranges)

- `difference`: Z = (short full mass) − (long full mass) = live(n) − live(n+1) at the long root; `exit_mass`: = the
  mass through n pairs on histories failing `allowed` at the last pair. `conditional`: 0 ≤ Z ≤ M_j, Z = 0 under
  slack(n+1): ∀s, k_s + 2(n+1) ≤ ⌊p/2⌋. Why 2(n+1): each of the n+1 pairs may put both letters in one bin and the
  last cube needs count + 1 < ⌊p/2⌋ before it, i.e. k_s + 2n + 1 < ⌊p/2⌋; the bound is sharp (R = 1, every letter
  in one bin). This is the record's "on D < 1/10 both draw processes have mass one" (Z = 0, long killed mass = M_j)
  and "elsewhere at worst minus one per unit of starting weight" (Z ≤ M_j). Computed: Z < 0: 0 roots, Z > M_j: 0,
  Z ≠ exit: 0, slack with Z ≠ 0: 0; slack non-vacuous on 32 roots with M_j > 0 (p = 13: 11, p = 23: 21).
- `enough` (re-derived in integers): λ_j ≥ 3/4 and λ_j − H_s < 1/10 give H_s > 13/20, i.e. 20·#spare_s > 13p;
  #spare_s = available_s − k_s ≤ p − k_s, so k_s < 7p/20 (bin 0: k_s < 7p/20 − 1); 20(n+1) ≤ p gives 2(n+1) ≤ p/10;
  k_s + 2(n+1) < 9p/20 ≤ (p−1)/2 ≤ ⌊p/2⌋ since p ≥ 20 ≥ 10. Holds at the smallest p allowed (p = 20).
  Only "density ≥ 3/4" is used, not its value.
- `exceptional`: E_j = E_{h<p^(j−1)} M_j·1[∃s: λ_j − |S_j ∩ bin_s|/p ≥ 1/10], depth-j root, any inverse b; S_j =
  spare letters (zero excluded), denominator p also for bin 0 (`test_bin`). O §4 item 1 ("each bin, sampled
  uniformly among its p letters, length 1") has exactly H_s = |S ∩ bin_s|/p and target λ_j^1; D = max|δ| ≥ λ_j − H_s,
  so the event lies in {D ≥ 1/10} (one-sided, a sub-event: Lean subtracts at most the record's mass). C4.37 §2.1
  uses "precisely O §4's bin … classes", C4.44 §3 includes "every single bin at every deadline": the same inclusion.
  λ_j ≥ 3/4: the record's "3/4 ≤ λ_j ≤ 1 up to the pinned depth" (λ_s ≥ 0.8 − 0.6/b), C4.44's λ_j ≥ .8.
- `loss`: 0 ≤ projected_q − projected_(q+1) ≤ E_j; `observed_loss`: ν_(q+1)1 ≥ ν_q1 − E_j − (e_q + e_(q+1)), e_a =
  |ν_a 1 − projected_a| (`absolute`, re-derived: |Re z| ≤ |z|). `depth_step`: ε = max(e_q, e_(q+1)); e_(q+1)^E ≤
  p^(−q−1) ≤ p^(−q). So the Lean inequality is O §7's ν_i1 ≥ ν_(i−1)1 − (mass at depth j) − 2ε_(i−1) with i = q+1,
  ε^(1000N) ≤ p^(−q) = ε_(i−1)^(1000N), at one depth step.
- Ranges. R1 (O, n = 800, ⌊a/100⌋, R² ≤ p^15): `fixed_step`, needing q ≥ 160900 (record: i > d = ⌈p^(2/5)⌉,
  enormous), 20·801 ≤ p and 100^2000 ≤ p³ (p ≥ 10^1334): met for large p. C4.37 at A = 9: n = (A+1)t₀+A+10 with
  k₀ = 10, t₀ = 111, n = 1129 (recomputed); `variable_step` with A = 9, N = 10, widths ⌊a/1000⌋, 2·1129+7 = 2265 ≤
  ⌊q/1000⌋ and 2267 ≤ ⌊(q+1)/1000⌋ (q+1 ≥ 2,267,000), 100^20000 ≤ p³. Any fixed A ≥ 7 of C4.37 likewise. C4.44 with
  R4 (growing A, n = O((log log p)^(3/10))): `variable_step` (any A, n ≥ 1); R4's log p ≥ 4621(A+1) implies
  log p ≥ (2000·log 100/3)(A+1) ≈ 3070.1(A+1); 2n+9 ≤ L is C4.44's d₀ ≫ (A+1)(h+1) (written, true for large p).
- Still written: the bound p^O(1)·exp(−p^(1/4)/10) (or C4.37's (3)) on ν_j{D ≥ 1/10}, i.e. the whole potential
  argument; the inclusion line above; the summation over at most p^8 (or b) steps; the starting mass from O §2;
  that the record's depths meet the size conditions.

Computed, the smallest reachable sizes with 20(n+1) ≤ p and λ_j ≥ 3/4 (`lossA/C/D.out`, a₀ = 2, exact):
| (p,R,j,n) | E_j | z = proj_q − proj_(q+1) | roots Z>0 (bad) | ν_q1, ν_(q+1)1 | e_q, e_(q+1) | observed_loss |
|---|---|---|---|---|---|---|
| (23,2,4,0) | 0.8474 | 0 | 0 | 1.24800, 1.24954 | 0, 0.00154 | holds, margin 0.850 |
| (23,2,5,0) | 0.8087 | 148035889/43454611200 ≈ 0.0034 | 54 (54) | 1.24954, 1.24628 | 0, 0.00014 | holds, margin 0.806 |
| (41,2,1,1) | 0 | 0 | 0 | 1.13121, 1.12979 | 0.0536, 0.0522 | holds, margin 0.104 |
Not reachable: n ≥ 1 with E_j > 0 (needs p ≥ 40 and j ≳ p/5: p^(j−1) roots), any case where Z > 0 is not
already caused by a bin far above its share. **`fixed_step`, `variable_step` (and `depth_step` with real error
bounds) are vacuous at every reachable size (p ≥ 10^1334, q ≥ 160900 or 2n+9 ≤ ⌊(q+1)/(100N)⌋) and untested by
computation**; at n = 0 the short gap is 0 identically (no draw), so e_q tests nothing there.

## (e) Against O §5, §6 and the passage left open by 228

- `paid` with n steps of g (g a function of the first q pairs) is the killed form of the record's E[J·g]: on the
  draw without killing, J·g depends only on the first n pairs, along which the two laws coincide until the first
  cap (228's two-line argument); that identification stays written because the unkilled law is not defined in Lean.
- For the mass, the passage is no longer needed and is delivered: by `actual_live` + `exit_mass` (+ `stopped`),
  228's `drawn` at depth i of payoff 1 = E_h paid_n(1[allowed at the last pair]); `average` ties `projected` to it.
  This is not stated as one theorem but follows in two rewrites from the three stated ones.
- Not delivered: 228's `drawn` at depth i of a payoff depending on the last pair, written as `paid` of anything;
  any definition of the last-pair kernel without killing (none of `roll`, `live`, `both`, `allowed` is one: `roll`
  averages over all p proposals including dead letters, unweighted); the inequality E_killed,h[1_surv·g(S₊)] ≤
  E_h paid_n(K g) for g ≥ 0, K the uncapped last pair (O §6's "drop the last pair's survival", C4.44 §3.2–3.3).
- So of the passage both reports on 228 list as open, this PR delivers: the agreement of the long draw stopped
  before its last pair with the short draw (exact, every payoff of the shared path, every root, every split), and
  the mass identity with the last pair's survival as an explicit indicator. Target B must still list: define the
  uncapped last-pair kernel (well defined for l ≤ h when every bin keeps a spare letter, p − 1 − ⌊p/2⌋ − 2h ≥ 0),
  the pathwise identity, the positive-term inequality for nonnegative payoffs of S₊, then (4), (6), §6.1–6.2, the
  bound on ν_j{D ≥ 1/10}, the summation.

## (f) Issue 231's kill rules (as listed in the assignments)

Actual lower root (any integer y; my roots: every residue mod p^j and integers up to p^(j+1)): met. Splits allowed to
differ, floor change included: met (all splits computed). Offset classes independent before weighting: met (product
of two permutations; my refresh form enumerates the product). Arbitrary functions of the common path with weight
through the shared pairs: met (measure equality). Long process stopped BEFORE testing its last pair: met (`paid`
with n steps). Mass bound by one per unit of starting weight and no loss under explicit slack: met (`conditional`).
A case where last-pair survival breaks the equality: met (mutant M1 below, also the notes' first two rows).

## (g) My programs: cases, table, mutants

Cases: (b)–(d) above. The notes' table, from my own code (`table.out`), a₀ = 2, columns (roots with Z > 0, with
0 < long mass, positive roots with slack, E_h Z): (5,4,2,1,2,2) 2|2|0|11/16; (5,4,2,1,3,2) 2|2|0|11/16;
(5,6,2,1,4,1) 3|3|0|121/160; (7,4,2,1,2,1) 7|7|0|833/1200; (5,3,1,0,1,0) 1|0|0|25/12; (23,6,1,0,1,0) 0|0|1|0;
(13,4,1,1,2,2) 0|0|1|0; (5,6,1,2,3,2) 1|1|0|827/1200: all eight rows as printed, also through the Lean
transcription with the row's own (m, m′). The "mean loss" is E_h Z over p^(j−1) roots (it can exceed 1: M_j > 1).
Mutants (`mutants.out`, `lossA/D.out`), each against my construction:
- M1 last pair's survival imposed before comparing (long weighted on all 2i letters, then truncated): FAILS, paths
  differ 33, 36, 81; mean mass difference 11/16 at (5,4,2,1) as the notes say, 121/160, 833/1200; cannot fail at
  (5,4,1,0) (no root reaches the cap within one pair there: 0).
- M2 cube tested against the count without the new square when the bins coincide: FAILS in 4 of 6 settings (roots
  with exit ≠ Z: 3, 16, 7; killed draw ≠ refresh form on 152, 1262, 132, 216 paths); cannot fail at (5,2,·) and
  (5,3,1,0), where no positive-mass history has the cube's bin at ⌊p/2⌋ − 1 together with s = t.
- M3 slack with n in place of n+1: FAILS, roots with the mutant slack and Z > 0: 9 (11,1,1,1), 80 (13,1,2,1), 35
  (13,2,2,1), 1 (7,2,1,0), 1 (5,4,1,0); 0 at (9,1,1,0).
- M4 H_s with p − 1 in the denominator of bin 0: changes E_j at (23,2,4,0) (0.847 → 0.353), not at (23,2,5,0).
  CANNOT FAIL `enough`/`loss`: normalised by its own p − 1 letters, bin 0 still gives k_0 < 7(p−1)/20, so the
  slack follows; loss stays true with the smaller E (computed). It differs only from O §4's statistic.
- M5 λ_j = 1 − j/B: changes E_j (0.847 → 1.248, all mass; 0.809 → 1.250). CANNOT FAIL `enough`/`loss` (only
  density ≥ 3/4 is used); it breaks the written inclusion: 2132 (resp. 35210) retained roots are mutant-bad while
  every recorded bin test has |λ_j − H_s| < 1/10 (the ordinary and narrow tests of D were not computed).
- M6 short root with the long inverse (depth-q words R^q(c·y^e mod p^q), c inverse of R^i): FAILS, paths differ
  60, 378, 4, 45; cannot fail at (5,6,1,1): R ≡ 1 mod p, so R^(−1) ≡ 1 mod p^j and the lower words coincide.
- Also: stopping both sides early (`prefix_law`) is covered by the refresh comparison at t < l inside RF; check of
  every lift's words in the class (`check_lifts`, p^(j+1) ≤ 400): passed.

## (h) The contributed `check.py` (read, not run)

Per root y ≡ 2 (p) it enumerates the two refreshed classes at depth i and q (translations by b^(j−r)R^(d−j) of the
width-m word, so it does depend on the split), asserts the shared prefix, that the UNWEIGHTED long counts truncated
by one pair are p² × the short counts, that the full weight on each short path's extensions is 0 or all of it, and
0 ≤ z ≤ a ≤ M_j, z = a under slack. It does not touch the Lean `draw`/`paid` recursion, `allowed` as a predicate,
E_j, λ_j, the gaps or any of `loss`, `observed_loss`, the step theorems; the slack assertion fires on two roots in
all (rows 6, 7); the final assert only requires each column nonzero in some row.

## (i) Level and wording

The record may state, given the clean compile and given 228 stands: "In Lean (`Lumen.Adjacent`): for coprime p, R,
any splits with r+k = r′+k′ = j, m = k+n+1, m′ = k′+n, inverses at depths i = j+n+1 and q = j+n, and any lower
root, the killed draw of C4.36 (2) at (i, n+1) stopped after its first n pairs and the draw at (q, n) give the same
weighted expectation of every function of the shared 2q letters, deadlines included, and the averaged form is
228's `drawn` at depth q (C4.36 §6's first sentence and C4.44 §3.1's last bullet, killed form). For mass: the loss
on the last pair at each root lies in [0, M_j], is the mass of histories failing the cap test, and is zero when
every bin count satisfies k + 2(n+1) ≤ ⌊p/2⌋; if λ_j ≥ 3/4 and 20(n+1) ≤ p then ν_(q+1)1 ≥ ν_q1 − E_j − 2ε with
E_j = ν_j{∃ bin: λ_j − H_s ≥ 1/10} and ε^(1000N) ≤ p^(−q), for R² ≤ p^15, n = 800, widths ⌊a/100⌋, q ≥ 160900
(N = 1) and for R ≤ p^A, n ≥ 1, widths ⌊a/(100(A+1))⌋ with 2n+7 and 2n+9 below them (N = A+1), p ≥ 5 prime,
a₀ < p prime to p, 100^(2000N) ≤ p³ (one depth step of C4.36 §7, on R1's, C4.37's and C4.44/R4's ranges)."
Still written: E_j-event ⊆ {D ≥ 1/10}; the bound on that mass (potential, concentration); the summation over
steps and the starting mass; the size conditions in the record's ranges; the unkilled law and the positive-term
step of O §6. Must not be stated: that O §6 ("drop the last pair's survival") or the comparison for exponential
tests is in Lean; the drift (4); the recurrence (6), §6.1–6.2; the bound on the exceptional mass; the mass
conclusion of §7 over all depths; the chain C4.36–C4.44; conjecture 4; that any step theorem was tested by
computation.
Target B, step (3), what is left in order: the uncapped last-pair kernel and the positive-term inequality; (4);
(6) and §6.1–6.2 (giving the E_j bound); the summation of §7.

## Compile report, rules

`contrib-checks/compile-2026-12-29a/REPORT.md` existed when these verdicts were written (read after (a)–(d) were
formed): its printed statements and its ordinary reading agree with mine, including "paid takes n steps,
whatever m − k is", the literal `drawn` on the right of `deadlines`, and the denominator p for bin 0; no
difference. Re-derived by me: every statement in (a)–(d) as written. Computed: (b)–(d), (g). Only read, trusted to
the compile: the tactic proofs, 228's and C4.46's imported lemmas and the rate theorems `fixed400`/`fixedA`.
One slip: my last call ran two short runs one after the other (49 s and 1 s) after a single busy-count read, not
one read per start. No action was declined; nothing of mine runs on ivory or the
M4; nothing written under /tmp or /dev/shm. My program was patched three times between runs (output columns and
one mutant count); the final `draw232.py` reproduces every output file.
