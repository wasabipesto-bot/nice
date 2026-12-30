# Check A of pull request 262 (`contrib/lumen/signed-average/`, claim 261): the bound on T and one step of (6)

Referee A, 2026-12-29 (written from 23:57 UTC). Method A: the notes and the five Lean modules read line by line, each
statement set beside C4.36 §6 (6), C4.44 §§3.1 to 3.3 and C4.52's `changes`, `originalSum`, `Estimate`,
`fixed_estimate`, `variable_estimate` (read in `moving-centres/SignedStep.lean`, `DrawStep.lean`); constants recomputed
in exact arithmetic. **Lean not compiled by me.** The compile report `compile-2026-12-29j/REPORT.md` did not exist when
these verdicts were written (the folder held only `eventeo/` and `logs/`, not opened): no comparison made.
Files: `A/FIRST.md`, `A/table.py` + `table.out`, `A/constants.py` + `constants.out` (all run on ivory, niced, capped,
under a second each). Indices as in the notes and C4.52: i the SHORTER depth, step i -> i + 1, j = i - n.

## Verdict

**PROVED AS STATED** (given a clean compile, and given the statements of pull requests 258 and 260 that it uses, which
are merged but not refereed and not recorded). No error, no gap in what is stated, no hypothesis that nothing satisfies.
`original`, `sum_root`, `sum_changes` stand on recorded entries alone (C4.47, C4.49, C4.52; `sum_changes` borrows
only the DEFINITION `Indexed.discrepancy` from 258). `local_bound`, `bound_T`, `six`, `fixed`, `growing_step`,
`fixed_record`, `growing_record` rest on both 258 and 260. Differences between the Lean (6) and the record's (6) exist
(list in (a)); none is an error; one matters for the next step (point (g): K <= ln p/100 against K >= C).

| Statement | Verdict | Rests on |
|---|---|---|
| `original` | proved as stated | C4.47 (`complete`, `observed`), C4.49 (`root_agree`), C4.52 (`payoff_eq`, `dev_eq`) |
| `sum_changes` | proved as stated (given `PerSlot`) | C4.52 `changes`; C4.49; 258 only for the definition `discrepancy` |
| `bound_T` | proved as stated | `sum_changes` + `local_bound` (258: `inputs`, `radix`, `depth`, `balance`, `word_tests`, `bound_iff`; 260: `slot_bound`) |
| `six` | proved as stated (given C4.52's `Estimate`) | `original`, `bound_T` |
| `fixed_record` | proved as stated | `six`, C4.52 `fixed_estimate`, C4.50 `fixed_windows`, C4.48 `schedule_ok`, 260 `temperature` |
| `growing_record` | proved as stated | as above with `variable_estimate`, `growing_windows` |

## Rule-5 scan

`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque` over the 16 Lean files of 258, 260, 262: **no hit**. 16 public
theorems in 262 (4 + 3 + 2 + 3 + 4), as the notes say; line counts 61, 66, 65, 59, 85 as assigned. `reproduce.sh`
read, not run: it writes only into a `mktemp` folder, uses `git archive` on the local clone only when the two
prerequisite folders are absent, `lake exe cache get` only under `GET_CACHE=1`; nothing reaches outside. Nothing
suspicious in any file.

## (a) Statement audit; the record's (6) term by term

Record (C4.36 §6, C4.44 §3.3), in the notes' index: for i + 1 > d = ceil(p^(2/5)), 0 < t <= C_* p^(1/4) (C4.44: t <= p^0.26),
nu_(i+1) V_(i+1)(t) <= nu_i V_i(t) + (C/b) nu_j[(1 + t D_j) V_j(t)] + 2 eps_i, C independent of C_*, eps_i = p^(-i/1000)
(C4.44: e_i = p^(-i/(1000(A+1)))), V the sum over all tests and both signs, D_j the maximum over ALL tests at the root.

Lean `Step Z i c c' c0 a0 N t M`: there is E >= 0 with E^N <= 1/p^i and
nu(i+1, c)[potential(i+1)] <= nu(i, c')[potential(i)] + coeff(n,M)/(pR) * nu(i-n, c0)[(1 + |t| discrepancy(i-n)) potential(i-n)] + 2E.

- **Measures**: `nu p R l c a0 f` = average over a in Fin(p^(l-1)) (natural subtraction) of mass(d, 2l) f(d), d the
  zero-split root path of y = a0 + p a with inverse c. For a0 < p these y are exactly the residues mod p^l that are
  a0 mod p, so this is the record's nu_l with a general unit a0 (record: a0 = 2). `mass` (C4.47 `PathMass`): 0 unless
  the 2l letters are nonzero and distinct, else the product over bins of `weight p (available c) k` = p^k/(m_c)_k for
  k <= floor(p/2), 0 beyond, m_c = p - [c = 0]: the record's F_c and cap. Same object. l = 0 and l = 1: one-element index
  (y = a0; at l = 0 the empty path, mass 1), as the record's law mod p^l conditioned mod p has one point there.
- **Potential**: `potential Z l t d` = sum over `Slot` = Bool x Index of exp(sign(t, bool) dev(Z idx, l, d)): each test
  exactly once with each sign; dev = value - centre with C4.48's centres. The record's V_l.
- **D_j**: `discrepancy` = sup over Bool x Index of sign(dev, bool), which equals max |dev| over ALL slots, extras and
  padding included (`bound_iff`); taken at depth j on the same root as V_j, inside the average. As in C4.44 §3.2.
- **Coefficient**: `Taylor.coeff n M`, independent of t, K and of the number of slots and signs. Record: "C".
- **Error**: 2E with E^N <= p^(-i), i.e. E <= p^(-i/N): the record's 2 eps at the shorter depth, N = 1000 (fixed),
  N = 1000(A + 1) (growing). E is C4.52's max of the two projection errors.
- **Depths**: long i + 1, short i, lower i - n; the record's j = (i + 1) - (n + 1). Same. `Depth p i` is
  exp(2 ln p/5) <= i, i.e. i >= ceil(p^(2/5)) = d: the record's first step i + 1 > d exactly.

Differences (none an error): (1) **temperatures**: the records give (6) only at t = p^(1/4)(1 + K/b)^(s-u), any natural
u, 0 <= K <= ln p/100 (so p^(1/4) <= t <= p^0.26), not for every 0 < t <= C_* p^(1/4); this covers what §6.1 uses (t_i and
t_(j+1) are of that form); `six` itself holds for any t with `Small`, but C4.52's `Estimate` is supplied only at the
schedule. (2) |t| in place of t (equal for t > 0). (3) The family is 258's `family`: bins at every deadline 0..s,
word classes mod R^n and R^(n+1) on 0 <= x < b^n with repeats at weight zero and the denominator kept, b^40 extras each
`Indexed.Ready` at i, unused extras padded (e.g. `vacant`, deviation 0, adding 2 per padded slot to every V_l). That the
record's list is such a family is 258's claim, unrefereed here. (4) Explicit hypotheses the record does not carry:
M >= 4, ((n + 1) 2n(M + 1))^2 <= p, the extras' `Ready` at i, 8s <= b, the ln p thresholds; ranges R^2 <= p^15 (fixed;
contains the record's p^6 <= R <= p^7) and R <= p^A (growing).

## (b) The measure and `original`

`observed_slot`: for m <= j and two inverses at depth j (R^j c = R^j c0 = 1 mod p^j), the real part of C4.47's
`observed` at split (j - m, m) of the exponential payoff equals nu(j, c0)[exp(t dev_j)]. Step by step: same index
Fin(p^(j-1)) after (j - m) + m = j; `complete` turns the paired bin weight into mass(path x w, 2j); `lower_agree`
(C4.49 `root_agree` with k = m, k' = 0) gives agreement of the split path and the zero-split path through 2j letters,
whence `mass_eq` and `dev_eq`. Re-derived: the split path at (r, m) is the sequence of base-b digits of
R^(r+m)(c y^e mod p^(r+m)) for any split, and two inverses at the same depth agree mod p^j, so the paths coincide.
`original`: sum over slots commutes with the average. Sound. A different compatible inverse on the left is allowed
(c against c0, both at j); it changes nothing because c = c0 mod p^j.

## (c) The sum (`sum_root`, `sum_changes`)

At long width m, r = i + 1 - m, k = m - (n + 1), r + k = i - n = j exactly when n + 1 <= m <= i + 1 (re-derived). The long
path (inverse at i + 1) and the original lower path (inverse c0 at j) agree through 2j letters: R^(i+1)(c y^e mod p^(i+1))
is = y^e mod p^j and = 0 mod R^j, as is R^j(c0 y^e mod p^j) < b^j, so the low j base-b digits agree (re-derived; this
needs only the two inverse conditions, any y). Weight (`mass_eq`), discrepancy (`discrepancy_eq`) and potential
(`potential_eq`) are moved AT THE SAME ROOT y. `PerSlot` (one-sided) bounds each slot's `contribution` by
W exp(sign dev_j) K(1 + |t| D_j)/b; the factor after the exponential does not depend on the slot, so the slot sum is
W (1 + |t| D_j) V_j K/b: no factor counts slots or signs. `sum_changes`: C4.52's `changes` averages over the SAME index
Fin(p^(i-n-1)) with y = a0 + p a, so exchanging the finite slot sum with the average and comparing pointwise gives
T <= (K/b) nu_j[(1 + |t| D_j) V_j]. Normalisation: both sides are averages over the same law; a normalisation p^j in
place of p^(j-1) inside an AVERAGE could not change either side (the integrand depends on y mod p^j only), and a sum in
place of an average would be wrong by the factor p^(j-1) on one side; neither occurs.

## (d) `local_bound`, `bound_T`

`Conditions` field by field, with the use of each: `windows` (some Windows p R n l u: `radix` gives R <= p^n for 260;
also 258's word masses and `FineInputs`); `length` 1 <= n; `budget` 40(n + 1) <= 3p (gives 3(floor(p/2) + 2(n+1)) <= 2p:
1.5p + 0.45p <= 2p, re-derived); `depth` 8(i - n) <= b (gives 3/4 <= lambda_j by `Indexed.depth`, and with the budget
2(i + 1) <= b/4 + 0.15p <= b, re-derived, natural subtraction included); `live` i < s (word deadlines s beyond i; j <= s);
`size` M >= 4 (narrow word masses); `more` each extra `Ready` at i; `small` 260's `Small` at the real t.
Uses of 258 (`inputs` at depth i: every slot `Ready` at i, needs coprimality, Windows, n >= 1, i < s, M >= 4, the extras;
`radix`; `depth`; `balance` at depth j with D = D_j, legality from positive mass, D <= 1/10 from D < 1/10;
`word_tests` at depth j; `bound_iff` for |dev_j| <= D_j of the selected slot) and of 260 (`slot_bound` at the long
root y, depth r + k = j, with D := discrepancy of the whole family at the long path, its conditional `FineInputs`
supplied only for positive mass AND D < 1/10). `FineInputs` asks `aligned z (j + n)` = aligned at i: supplied by `Ready`
at i. Zero mass: `slot_bound` needs no `FineInputs` then; nothing divides. No primality, no short split, no projection
threshold enters `bound_T`; it needs coprimality and the inverses at i + 1 and j. Sound.

## (e) `six` and the records

`six`: C4.52's `Estimate` (originalSum(i+1) <= originalSum(i) + changes + 2E) with `original` on both sides and
`bound_T` in the middle; the same E. `fixed`: widths (i+1)/100 and i/100; 801 <= (i+1)/100 from i >= 160,900 (C4.48 `room`).
`growing_step`: widths (i+1)/(100(A+1)) and i/(100(A+1)); block A + 1 <= (i+1)/(100(A+1)) from C4.48 `large`.
`schedule`: `schedule_ok` gives |t| <= exp(0.26 ln p), so |t|^3 <= p^0.78 <= p; with 8 <= p and the scale condition
260's `temperature` gives `Small` (re-derived: 2t^2 <= p in both cases |t| <= 2, |t| >= 2; X|t| <= (X^2 + t^2)/2 <= 3p/4;
|t| + t^2 <= 1.5t^2 + 1/2 <= p). `budget`: 10000 N L <= ln p <= p - 1 gives 40(n + 1) <= 3p. Fixed: R^2 <= p^15 <= (p^8)^2
gives R <= p^8, and C4.50's `fixed_windows` holds at (800, 8, 80) for R <= p^8. Growing: `growing_windows` under R <= p^A.
8s <= b gives s <= b, 2(i + 1) <= b and 8(i - n) <= b. Hypotheses printed in the sources against the notes' list: p prime,
a0 coprime to p and a0 < p, R coprime to p (R > 0 as an instance), the three inverse conditions at i + 1, i, i - n,
`Depth p i`, i < s, 8s <= pR, 0 <= K <= ln p/100, M >= 4, the scale condition, extras `Ready` at i, R^2 <= p^15 with
`Ready p 1 (9(800+46))` (ln p >= 76,140,000) or R <= p^A with `Ready p (A+1) ((A+1)(block A + 46))`. Nothing dropped,
nothing added (the implicit instances NeZero p, NeZero R aside).

**Satisfiable together** (both records, a witness in formulas): p a prime with ln p >= 76,140,000 (fixed) or
ln p >= 10^4 (A+1)^2 (block A + 46) (growing); R = 1 (or any R coprime to p with R^2 <= p^15, resp. R <= p^A);
a0 = 2; c, c', c0 the inverses of R^(i+1), R^i, R^(i-n) modulo the matching powers of p; s = floor(pR/8);
i = ceil(p^(2/5)) (< s since p^(2/5) + 1 < p/8 at such p; i >= 160,900 > n); K = 0; M = 4; every extra `vacant`
(258's `vacant_ready`); then the scale condition needs p >= 41,062,464,000,000 (n = 800) or 162,758,909,290,000
(n = 1129), far below the threshold. Extras of the record's kind (C4.44 §3: weighted centre, length <= 3, mass <= C/p per
letter, distinct coordinates) are `Ready` with M = max(4, C); an ordinary-centred extra needs every deadline > i, hence
>= s if the same extras are to serve every step. The fine branch (D_j < 1/10, positive mass) is not exhibited by me at
these sizes (no computation reaches them); it is a hypothesis of 260's `slot_bound`, discharged in Lean.

## (f) Dependence

- From **258**: definitions `Extras`, `family`, `discrepancy`, structure `Ready`; theorems `inputs` (hypotheses:
  coprime, Windows, 1 <= n, i < s, M >= 4, extras Ready at i), `radix` (Windows), `depth`, `balance` (j <= s, legal
  d (2j), 3/4 <= lambda_j, 40(n+1) <= 3p, D <= 1/10, discrepancy <= D), `word_tests` (j <= s, discrepancy <= D),
  `bound_iff`. Not used: `indexed_four`, `attained`, `vacant` (named in the notes only).
- From **260**: definitions `Small`, `coeff`, `stepSize`, `FineInputs` (through `slot_bound`); theorems `slot_bound`
  (hypotheses listed in (d)) and `temperature` (8 <= p, |t|^3 <= p, scale).
- **Stand if 258 or 260 were withdrawn**: `nu`, `potential`, `potential_eq`, `lower_agree`, `observed_slot`,
  `original` (RootAverage imports SignedStep only); `discrepancy_eq`, `integrand`, `PerSlot`, `sum_root`,
  `sum_changes` (mathematically: they use 258's one-line definition of `discrepancy` and no theorem of it; the file
  imports 258 and would need that definition restated); `budget`. "`six` from a given `PerSlot`" (Estimate + PerSlot
  with any K gives Step with K) is NOT a stated theorem; it follows in one line from `original` and `sum_changes`.
  Everything else (`Conditions`, `local_bound`, `bound_T`, `Step` via `coeff`, `six`, `fixed`, `growing_step`,
  `schedule`, `Data`, `fixed_record`, `growing_record`) needs both.

## (g) Sizes (exact, `A/constants.out`)

- C = `Taylor.coeff 800 4` = max(rateK 800, 10 coarse(800, 800)) + 3201 * 8000 * coarse(800, 800):
  **10^775 <= C < 10^776**, log10 C = 775.2618 (as 260's notes say). `constant(800, 800)` = rateK 800 (10^770.76 against
  10^768.85); the second term dominates. At n = 1129: 10^1089 <= C < 10^1090.
- ((n + 1) 2n(M + 1))^2 at n = 800, M = 4: **41,062,464,000,000** (ln 31.35); at n = 1129: 162,758,909,290,000.
- Thresholds: 10^4 * 9 * 846 = **76,140,000** (fixed); 10^4 (A+1)^2 (block A + 46): 590,000 at A = 0 (n = 13) up to
  **1,175,000,000** at A = 9 (n = 1129); budget p >= 10,680 at n = 800.
- C/b at the smallest admitted b (b >= p >= e^76,140,000, log10 b >= 33,067,181.85): **C/b <= 10^(-33,066,406.6)**;
  growing at A = 9: <= 10^(-510,294,926.6). So (6) has content as an inequality there; the record's (6) has no number
  (C "for sufficiently large p"), so nothing to compare numerically.
- **For the next step (not part of 262)**: §6.1 sets q = K/b with K >= max(1, C); the records here require
  K <= ln p/100, so feeding this (6) into (8) needs **ln p >= 100 C, about 10^777.26** (n = 800, M = 4) or 10^1091.66
  (A = 9). At the recorded thresholds K <= 761,400, far below C. The record must not read the thresholds 76,140,000 or
  1,175,000,000 as thresholds for (8). No effective threshold is reachable by a computation: the smallest admitted p
  has about 33 million decimal digits, and the use with K >= C needs ln p with about 778 digits.

## (h) The claim's rules (issue 261, read)

One lower-root average with normalisation p^(j-1): met (`changes` and `nu` on Fin(p^(i-n-1))). No factor two or slot
count: met (`coeff` alone). Different splits and compatible inverses at the same lower depth: met (`original` for any
split <= l and a second inverse; `sum_root` for every long width n + 1 <= m <= i + 1). Zero mass: met (no division; zero
branch of `slot_bound`). Lower-depth boundary: met (l = 0, 1 one-element index; in the records j >= 160,100). Prefix
agreement for both discrepancy and potential: met (`discrepancy_eq`, `potential_eq` on agreement through 2j). Missing
projection bound kept explicit: met (`Estimate` is a hypothesis of `six`; the records obtain it from C4.52). No claim on
(7), the iteration or transfer: met.

## (i) My programs

`A/table.py` (exact fractions, own code from the Lean definitions `rep`, `path`, `legal`, `mass` by the bin product,
`bin`, `word`, `dev`): p = 11, R = 2, n = 2, s = 8, a0 = 2. Output (j, roots, positive mass, zero mass, distinct
exponents): (0, 1, 1, 0, 17), (1, 1, 1, 0, 27), (2, 11, 6, 5, 57), (3, 121, 34, 87, 115), (4, 1331, 74, 1257, 107),
**the notes' table exactly**. nu_j(1) = 1, 121/90, 1331/840, 1331/1008, 1039511/2721600 (informative). The slot-sum
check in it is an identity by construction (it only confirms the algebra of `sum_root`). Not done by me: the long-split
agreement by enumeration (re-derived in writing, (c)), mutants (referee B's method).

## (j) The contributed `check.py` (read, not run)

Real tests: the depth-j path by solving for the multiple of p^j against the digits of the multiple of R^l at every legal
long, short and original split with the inverse changed by whole moduli (prefix agreement asserted); the sequential
mass against the bin product. Near-circular: the two "summation orders" compute the same finite double sum; they differ
only in taking the prefix from one long split, already asserted equal. Vacuous by construction: the sign symmetry
assertion. Nothing in it evaluates T, the Taylor step or (6), and it is far outside the size thresholds (the notes say
so). Its table reproduced by my program (above).

## (k) What the record may state

"Proved in Lean, contributed (namespace `Lumen.Average`, 16 theorems), on C4.47, C4.48, C4.49, C4.50, C4.52 and on
the unrefereed pull requests 258 (`inputs`, `radix`, `depth`, `balance`, `word_tests`, `bound_iff`) and 260
(`slot_bound`, `temperature`): with i the shorter depth and j = i - n, for 258's indexed family with b^40 extras each
`Indexed.Ready` at i, under coprime p, R, Windows, n >= 1, 40(n + 1) <= 3p, 8j <= b, i < s, M >= 4 and 260's `Small`, the
signed term T of C4.52 satisfies T <= (C/b) nu_j[(1 + |t| D_j) V_j(t)] with C = `Taylor.coeff n M` (10^775 <= C < 10^776 at
n = 800, M = 4), no factor for slots or signs (`bound_T`); and (6) holds with one error E >= 0, E^N <= p^(-i), at the
schedule temperatures t = p^(1/4)(1 + K/b)^(s-u), 0 <= K <= ln p/100, for p prime, a0 a unit below p, the three inverse
conditions, i >= p^(2/5), i < s, 8s <= b, ((n + 1) 2n(M + 1))^2 <= p, and either n = 800, N = 1000, R^2 <= p^15,
ln p >= 76,140,000 (`fixed_record`) or R <= p^A, n = block A, N = 1000(A + 1), ln p >= 10^4 (A+1)^2 (n + 46)
(`growing_record`). `original`, `sum_changes` stand on recorded entries alone."
**Must not state**: (7), (8), the passage from (6) to (8) (it needs K >= C, i.e. ln p >= about 10^777.26 at n = 800 under
these records), the iteration over depths, the starting estimates, the tail, the transfer of C4.37, the chain, an
effective threshold, that the record's own list of tests is 258's family (258's claim), (6) for every t up to
C_* p^(1/4), or anything on conjecture 4 beyond OPEN (C4.55 on paper, conditional, asymptotic, read here only).
**Target B after this**: step (1)'s bound on T and the first part of step (2) are in Lean conditional on 258 and 260
being refereed; left: (7) and (6) -> (8) with K >= max(1, C) (issue 263), the delayed summation, starting bounds, tail.

## Rule notes (my own)

- Python on ivory only, three runs of under a second each (load 0.15 to 0.17 before each), with
  `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 20`, `python3 -I -B`; nothing under `/tmp`; the M4 not used.
- I listed the compile folder's top level (two names) without opening anything in it.
- I read issue 261 with a read-only `gh issue view`.
- Times from `date -u` (23:51, 23:56, 23:57 UTC). Nothing of mine left running.
