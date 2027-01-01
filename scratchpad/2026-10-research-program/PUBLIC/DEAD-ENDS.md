# What was tried and did not work

Non-trivial attempts that failed or were closed, so that nobody repeats them without a new idea. Each item says
what was tried, why it stopped, and where the record is. Labels: **[P]** proved or plain computation, **[M]**
measured, **[J]** judged. `EXPERIMENTS.md` entries are cited by their identifiers (for example BX.1). "The search"
is the nice-number search of [wasabipesto/nice](https://github.com/wasabipesto/nice); L is the number of digits of
n, b the base, and "output digits" are the digits of n² and n³.

A negative here means "this approach, as tried, does not work", not "impossible", unless a proof is cited.

## 1. Methods below exhaustive search (conjectures 2 and 4)

The common obstacle: fixing one digit of n at the low or the high end fixes two output digits; the other 3L
output digits are known only when n is complete. Every method tried does work proportional to the number of
candidates that pass both ends.

| attempt | outcome | record |
|---|---|---|
| **Prescribe middle digits and solve for n**: treat the middle output digits as digits of polynomial progressions and congruences; enumerate, invert, look for joint lattice structure | [M] The middle digits behave as random functions of every digit of n; prescribe-and-solve loses by a counting identity. One exception without use: ramified slices pʲ ∣ n | BX.1; `BX/a1-progressions/NOTES.md` |
| **Niceness as an exact cover**: pairing through digit sets, complement conditions as join keys, inclusion–exclusion, the representation technique, SAT and constraint solvers | [M] The exact-cover form adds no usable condition; solvers and counting identities are no better than enumeration | BX.1; `BX/a2-digitsets/NOTES.md` |
| **Hidden structure**: does any cheap feature of n predict niceness; is the middle uniform given both ends | [M] None found in 7 × 10⁹ exhaustive candidates; given both ends the uncertified digits are uniform and independent to 10⁻⁴ per digit at every order tested (bases ≤ 62); the uniform-digit model holds to 10–20 % down to probabilities of 10⁻⁶ | BX.1; `BX/a3-adversary/NOTES.md`; N5.1 |
| **The pairing step as an orthogonal-vectors problem on digit masks** (test fewer pairs of a low part and a high part) | [M] An ideal method would gain ×8–27 on the pair term; on real masks the best order, key or skip test gains ×1.14 over the search's chunk skip at base 64, with a ceiling of ×1.36 given free auxiliary data. 91 % of the kept words hold no passing pair, and certifying that needs 5–8 digits specific to each high part | BX.2a (2026-11-17) |
| **Batch rejection through "affine" middle digits** | [P] The affine middle digits are the low-end digit tree continued: the overlap join the search already uses, in other words | BX.2 (2026-11-21); `BX/ROUND2.md` |
| **A replicated signature join** (signatures of about 8 digits per entry, a repacked list per signature; proposed by an outside model) | [M] Closed on real base-64 units: entries of one job share only 2–5 digits, so a signature is shared by 0.24 other entries on average; what signatures could give, the chunk skip already gives | the search program's ledger (entry SIG, 2026-11-30; not in this repository) |
| **A lower bound** (any exact method costs at least the number of surviving pairs) | [P/M] Holds in a "view" model (a method examines nodes of the two digit trees and discards only on a repeat among certified digits): there the flat join is within ×1.03–1.11 of the exact optimum at bases 20–33. Not a theorem about all methods. One correction found later: "every certificate is a tree node" is too strong, since a middle digit can be constant over a gap of free digits between two fixed ends (probability about 1/(63·64) per pair and position at base 64: real and negligible) | BX.3; `BX/ROUND3.md`; `N5/REVIEW.md` |
| **Counting without visiting** (Ryser-type and Fourier identities for the number of nice n) | [P] The identities exist but need about 2⁶⁴ exact cancelling counts at base 64 | BX.3 |
| **An adversarial review of the "no shortcut" argument** | [P/J] No exponent-changing hole. Floors at base 62 for a prefix–suffix join: about 2 × 10¹⁸ unit operations flat, 3.4 × 10¹⁷ output-sensitive; an information floor of 4 × 10¹⁰ that list building makes unreachable | N5.1; `N5/REVIEW.md` |

A fourth round (2026-12-12) took six further angles, with tools the earlier rounds did not have (an exact
finite Fourier expansion of a digit event, an inverse theorem for cubic exponential sums with explicit exponents,
the exact description of which low digits can be prescribed). One angle gave a sound new pruning rule worth a few percent; none changes the exponent or the constant by the ×1.3 set as the bar.

| attempt | outcome | record |
|---|---|---|
| **Lattices**: n with a prescribed interior block of digits of n² or n³ as a small-root or closest-vector problem (Coppersmith-type) | [M] One lattice call finds a planted root only when the prescribed block is about 3u digits long for squares and 5–6u for cubes (u the number of unknown digits of n), so the prescriptions outnumber the digit tree by b^u. A call over a convex set of block values must stay inside runs of unused digits and then needs (b·p²)^g times the tree's work (p the share of digits used, g the gap): 232 of 232 pairs tested lose, by ×1.3–11 (exact LLL at base 10, exact covers at bases 18–30) | `PUSH24/X/X1/NOTES.md` |
| **The two ends together**: a test on a middle output digit computed from a (low part, high part) pair in batches, through the bilinear structure of (high·bᵗ + mid·bˢ + low)² | [P] Every output digit at positions s…s+k−1 of a pair is a digit of A(y) + r·e·c(y) mod bᵏ, so every batch test on the bilinear structure is one digit tree deepened by k levels. [M] Exact unit costs on real lists at bases 10–25: ×1.000 against the best-shaped overlap join; a one-digit interval test loses (×0.14–0.97) | `PUSH24/X/X2/NOTES.md` |
| **Carries as a finite machine**: dynamic programming over digit positions with a compressed state for carries and used digits, to discard subtrees without listing them | [P] Beyond a tree node the only information is the next digit's coset of gcd(2a₀, b) (for n²) or gcd(3a₀², b) (for n³). [M] It discards 0–9 % of nodes at small bases and, in a model of the high side, 1.8 % and 0.7 % of pairs at bases 64 and 65; moment states of uncertified digits prune only as a hash of the complete n | `PUSH24/X/X3/NOTES.md` |
| **Counting without visiting, with the exact digit expansion**: certify "this subtree holds no nice number" from a truncated exponential-sum expression | [P] No bound of the form "main term plus bounds on the sizes of the other terms" can certify an empty subtree: the sum of those sizes is at least the largest count over shifted copies of the event, which is at least 1, however strong the exponential-sum input. The frequencies whose sums are cheap reproduce exactly the low tree (frequencies divisible by a high power of b) and the high tree (low frequencies). [M] An exact truncation needs 10³–10⁹ times more frequencies than the subtree has points (bases 12–20) | `PUSH24/X/X4/NOTES.md` |
| **Where the odds are**: order the search's work units by the conditional probability of niceness given their certified digits | [M] The statistic is real (exact at bases 20–25: units ordered by it realise the model's shares to 0.016), but the search's fields at bases 64 and 65 fix middle digits of n and each spans all leading digits, so fields differ by at most about 1 %. Units that fix leading digits would hold ×1.06 (base 64) and ×1.15 (base 65) of the fair odds in the best 30 % of the work; reaching them means splitting slices, which builds parent lists twice (7.7 % of a slice): ×1.01–1.02 on a first pass for +7.7 % on the whole base | `PUSH24/X/X5/NOTES.md` |
| **Resonant progressions and denominator indexes** (from a dialogue with an outside model, 2026-12-12): a low residue y with d·y ≡ c (mod bˢ), c and d small, certifies interior blocks of n² and n³ on whole residue classes of the high part, which are not digit-tree nodes; for every residue the top-of-zone blocks split into about 3(QH)^(2/3) progressions | [P/M] Both lose to raising the overlap: k extra certified digits per low entry cost b^⌈k/2⌉ by deepening the low tree, with the same survivors (at base 40 the two kinds of digit pairs survive equally: difference +0.0006 ± 0.0045 on 24,291 two-end survivors). Runs cheaper than the low list exist only on an integer cone (123 of 1.15 × 10⁶ low residues at base 40); the cube's quadratic block has no single-denominator compression beyond ×1.02. As a prefilter at bases 17–24 it costs ×1.14–2.10 against the join. **A benchmark for every future certificate idea:** price it against b^⌈k/2⌉ per low entry for its k digits, not against visiting the candidates | `ADVISOR/2026-12-12-subexp.md`; `ADVISOR/2026-12-12-subexp-tests/` |
| **Top certificates on square- and cube-root cells instead of digit prefixes**: split each high-end entry where its first uncertified digit of n² or n³ changes and drop the pieces whose new digit repeats one of the entry's own (sound; outside the "view" model above, since cells are not aligned to digits of n) | [M] It drops ×1.2–2.1 of the pairs at bases 18–22 and 45 % of the n of a base-64 entry, as much as one more digit of depth, for about 6 boundary evaluations per entry. But the dropped n are contiguous only in the low part of n, so the saving needs the low-end lists sorted by it, which destroys the common-mask chunk skip that the join's key order exists for: exact on 25 whole base-64 slices, the (digit, key) order keeps ×1.25 more words than today and the best hybrid order saves ×1.125–1.136 (the line fixed beforehand was ×1.15; an ideal layout keeping both, which is not known to exist, would reach ×1.7–1.8). Without reordering it skips 7.7 % of words and removes 41 % of survivors early: a small optimisation, not a structural gain | `PUSH24/X/X6/NOTES.md`; `PUSH24/X/X6b/NOTES.md` |
| **The Subset Sum alias-checksum method** (worst-case O(2^0.49n), 2026; tested 2026-12-14) | [M/P] The method needs the solutions to be the fibre of a homomorphism from the input product over a known target, so that each frequency is a product over input coordinates and large frequencies are a near-neighbour relation between two lists. The join's only exact known-target identity is over the output (digit counts all odd ⇔ nice, 2^b frequencies, no aliases); its per-frequency object is full rank and as flat as a random matrix across the split in 13 of 13 tested (base, split) pairs, bases 12–25 (b = 25: 411 of 411); one-digit tests have rank exactly b^(p+1−s)/gcd(e, b) until full; no additive quotient of the histogram separates across the split (defect lattice of index 1, or 2 at odd b, at 6 bases). An outside model's asymptotic no-go (every histogram checksum factors through the digit sum or has separation rank b^Ω(L)) checks here but is vacuous at bases 60–200. Even a free per-frequency oracle needs min(2^b, 16N) evaluations: no gain at b = 64, at most ×160 at b = 100 | BX.5; `ADVISOR/2026-12-14-conj2alias.md` |
| **Affine coverage of the cube's middle digits by long progressions of roots** (an outside model's no-go, 2026-12-22) | [P] No progression of more than 2^(O(b)) roots has all cube digits above position p ≤ L − 1 as affine digit sequences, even with a different affine form per position (Theorem 3, checked once); vacuous at every computable base. The per-block product-weighted digit sum is #P-complete (Theorem 4, checked by reading). So exact counts of nice numbers by blocks of affine digits are closed. | W.2 |
| **Exact joint counts of up to √b digit tests in the upper positions** | [P] Possible, in (1 + |J|·H^(−α/3))·H^(ε(b)), ε(b) → 0 only as b grows (checked once); it prunes nothing: a block of roots is never wholly excluded by √b tests, and it gives nothing at reachable bases. | W.1 |
| **Upper bounds on the number of nice numbers from low-degree symmetric statistics** (the class of the conjectures repository's constraint on existence proofs) | [P] In the idealised label-symmetric model, such statistics cap the pandigital mass exponentially (≤ 2/(b + 2) from degree 5, about e^(−0.312b) at the full degree) but can certify nothing below e^(−0.7473b) (MB.2; previously e^(−0.85b)), far above the model's mass; the real constraints (leading digits, digit sum, two words) and the proved block laws are not included. | MB.1 |

Specific to **conjecture 4** (a join through s middle digits of the cube):

- [P] Its output term Z is about 10³² pairs at base 100: a pair passes on at most 2.5·L forced digits, half the
  alphabet. So even δ = 1 does not make base 100 searchable (`FINDINGS.md`, `CUBE/conj4_accounting.py`).
- [P] The blocks at digits s…2s−1 are the low-end tree continued. Leading digits beyond the prefix are
  one-dimensional ranges in the second factor, equal in work to a deeper high-end list.
- [P] Range searching does not apply to an interior block of a product (the passing set is a union of periodic
  strips). Counting along an interval of x by stepping the convex hull fails when the curvature is of order 1.
- [P] For arbitrary lists, an interval test on frac(xy/B) encodes point–line incidences (Hopcroft's problem), so
  an exponent δ > 2/3 is not to be expected without using what the lists are (`FINDINGS.md`;
  `ADVISOR/check_hopcroft_reduction.py`).
- [J, literature] No algorithm and no lower bound was found for a sparse test on an interior block of a product
  (`ADVISOR/2026-12-01-middle-join.md`).

- [J] **New ideas for the search itself (S23.1).** Thirteen directions were examined against the record and dropped, none
  above an order of magnitude at bases 60 to 70: obstructions from residues, ends, parity and quadratic residues; further
  congruences (mod (b − 1)², b + 1, b² + b + 1, b^r ± 1, per-power digit sums); exact counting or sampling without listing; a
  search around the cube's middle digits or designed roots; lattices, Coppersmith, p-adic lifting; SAT and ILP; testing fewer
  pairs; testing 64 of 65 digits at base 65; near misses as a stopping signal; shared work across bases; re-searching
  single-pass bases; Grover; compute sourcing. A factor of ten buys about one more base (`S23/DESIGN.md`).

- [P/J] **The outside proof of conjecture 3 as a listing tool (C2.3).** Its estimates are averages over A_b with errors
  |A_b|·e^(−Db) or |A_b|^(1−δ), far above 1, and nothing in them gives an estimate on sets of size e^(O(b)), where emptiness
  would have to be certified; its comparisons hold uniformly over all bounded tests, and such a bound never proves a
  non-empty set free of an event E when E contains a configuration at least as likely under the comparison's model as one
  actually attained (automatic for a uniform model) (Lemma 4 of `W2/C24-ASSESSMENT.md`). Its one upper bound on nice
  numbers, |A_b|·e^(−0.478b), is e^(0.522b) above the model. None of the reopening conditions R1–R6 of C2.1 is met (R4 only
  conditionally on H1).

- [P/J] **The exact tree bound for composite bases by per-level bijection or by grouping residues (TB.3).** At every
  composite b that is not a prime power some depth-1 survivors have both coefficients 2r₀ and 3r₀² non-invertible mod b,
  their new square and cube digits move in proper cosets of ℤ/b, and they can keep all b children (b = 12, r₀ = 3). Grouping
  by valuation (TB.2's device) repairs this only after a level that grows with the valuation, and in that method it can cost
  one letter per level for ever (a judgement about the method's loss, not a proof that no grouping avoids it). The
  class-wise inequality is false (b = 12, class r₀ ≡ 3 at the first level), so an exact proof must move slack from the good
  classes, which per-node arguments do not provide; that no class-by-class proof can give it is a judgement. What the route
  gives is a constant 1.29·(1 + O(1/b)) times the exact product (`W2/P1-COMPOSITE.md`).

- [P/V] **Explicit roots with digits at separated scales for P6's balanced part (BX.6).** If every digit of n², n³ is a single
  monomial coefficient (separated, carry-free), the labels are a_s², 2a_s a_t, a_s³, 3a_s² a_t or 6a_s a_t a_u, never a prime ≥ 5,
  so such roots span no vector touching a prime label [P]; families with free digits at separated scales are
  permutation-symmetric and span about half the rank (measured at every admissible b in 82–160) [V]; 0/1 templates never show
  a label ≡ 2 (mod 3) [P]. What works instead: templates with large coefficients on Sidon supports, with five explicit vectors for the labels 2, 3,
  5, 8, prove P6 for every admissible b ≥ 7,022 (BX.7); every cube-only template misses those four labels (`OPEN.md` P6;
  `W2/P6-CONGRUENCE.md` §5, `W2/P6-TEMPLATES.md` §2).

- [P/V] **Lower bounds for the moment barrier through the worst-case agreement ratio (MB.2; nearest earlier item: MB.1's
  certificate, its Lemma 4).** Bounding each agreement probability of a word with a uniform permutation by its maximum over all
  words loses all cancellation in the reproducing measure; with the best nodes the bound stalls at about e^(−0.62b)…e^(−0.66b)
  (one-dimensional LP, b ≤ 80), against float-LP optima with ln M/b = −0.190 and −0.224 at D* for b = 30, 40 (not certificates;
  exact family certificates give ln M/b ≥ −0.258 and −0.288 there; the asymptotic exponent is open). The same representer
  family with the exact maximum over profiles is within a factor 2–13 of the truth at b ≤ 40 (exact certificates), losing about
  e^(0.065b) at D*; a proof must control max_c Σ_j γ_j β_j e_j(c)/C(b, j) over all count profiles, not term by term
  (`W2/P12-MOMENT.md`).

- [P/J] **Conjecture 4 against Orthogonal Vectors on the pinned test (C4.4; nearest earlier item: C4.1).** These routes fail, for
  these reasons (none says that no reduction exists): encoding through the forced digits with the window left to chance (the window
  passes at a rate e^(−0.047·b) and replication reaches only a bounded dimension, Propositions Q, Q′); transplanting C4.1 (its window
  identity needs short suffixes and sparse prefixes, and then the forced-digit or the window clause fails on every pair); smooth
  prefixes (leading window digits only); lists that differ in few digits (one changed digit moves all window digits above it);
  closed forms for the top digits (repeats between the digit lists of x² and x³); the residue condition (writing the instance
  already costs more than N²). `W3/C4-REFUTE.md` §8.
- [J] **The window query of conjecture 4's dense regime (C4.3 §5).** Classes on which the window is constant (C4.2's route) lose
  every saving at window width 2s/3; linearisation in the upper half of the prefix, both halves free, counting by bilinear sums
  instead of listing, and smooth rectangles each stop at the window digits, at a factor e^(Θ(b)). `W3/C4-PROVE.md` §5.
- [P/J] **Proposition E on separated families (C4.5; nearest earlier item: C4.4 above).** In every separated family the family
  conditions remove about s + 2e/3 of the 2s + e free digits (Proposition T, proved). Under two modelling assumptions [J]
  (assumption (A) of `W3/C4-QE.md` and |D(x₀)| ≥ 2s − O(1)) about 4s entries must be good and at most 2s + O(1) can be designed,
  so one of the two samplers has density 2^(−Θ(b)), against the 2^(−o(b)) that Theorem I needs. More primes, prime powers and the
  zero-window option do not help: the sum is fixed by Proposition T and e ≤ 1, so they only move the loss between the sides.
  One scheme for the suffix side, an independent shared shift with a public bin check, costs exp(−Θ(b)) at full window
  width for suffixes independent of the shift (C4.44, its §8; a statement about that scheme only); a suffix trial that
  reads the shift reaches the full window on paper (C4.55).
  The bound holds for every rectangle with the translated cube congruence and both sides at least 2, also outside every
  separated family (C4.6, C4.7; constant below 18.72); for rectangles containing a carry it is proved at e = 0 at every
  base (C4.8, C4.10) and at e = 1 only inside one residue class or one fibre of x ↦ x³ mod b with at most three classes (C4.9 to
  C4.11); open otherwise (no such rectangle near the bound
  in an exact search at small parameters). `W3/C4-QE.md` §§1–2, `W3/C4-QT.md` §4, `W3/C4-QW.md` §4, `W3/C4-M7.md` §3.
- [P] **Full-window schemes that stay on C4.41's family, read the shift only in part, work from both ends, or use many
  shifts (C4.55; nearest earlier item: C4.5 above).** On C4.41's family no window position can be set in step with the low
  words, and the window determines the suffix up to three values; a scheme whose suffix law reads only k digits of the
  shared shift passes the remaining window positions with probability at most .4^(s−k) (Proposition H of `W3/C4-FW.md`);
  a two-ended scheme controls at most r·log_b p + 1 top positions with r top digits (Lemma T); a zero carry forces at most
  B^(1/3) prefixes; 2^(o(b)) independent shifts give exp(−Θ(b)) for one witness. Ours, written; Proposition H and Lemma T
  read by two referees here, the zero-carry count by one, the bound for many shifts by none. These classes do not contain
  the scheme of C4.55, which leaves the family. `W3/C4-FW.md` §§2–4.
- [C] **At e = 1 beyond one class: the per-triple chain on a fibre, and two columns at once (C4.11).** On fibres of x ↦ x³
  mod b that are not single classes the per-triple bound fails: in the 0-fibre of b = 8, 25, 27, 32, 64, 125 some triples have
  two common columns, so |Y(triple)|·b^(2/3)/D grows like b^(1/3); a bound for such a fibre must use the whole rectangle. The
  count from two columns alone does not decrease with |Y| and at composite bases is too weak by up to b^(1/3) (7.33·b^s at
  b = 12, where the true largest |X| is 11). `W3/C4-M8.md` §§4–5.
- [C] **Counting the common columns of a pair of prefixes at e = 1 (C4.12).** It does not separate two fibres from one: pairs
  in two fibres have as many common columns as pairs in one fibre (the largest ≈ 1 to 1.7·√B; 25 at b = 19), and the one
  digit through which the fibres enter (Corollary P1) does not make such pairs rarer. `W3/C4-M9.md` §3.
- [J] **A general bound b^(s+1/2) from one well-chosen triple on each side (C4.16).** Lemmas Y3 and X3 bound a rectangle once X
  has a triple of prefixes with gaps near b^(1/3), or Y a triple of columns with a large gap product; neither triple need exist
  (Theorem S2 leaves an average gap of order b between prefixes, and a pigeonhole on columns does not control the gap product),
  so this route gives no exponent below s + 4/3 in general. The bound itself is not shown false. `W3/C4-M13.md` §3.
- [P] **Supplying WQ as quantified, or with the mask or the suffix fixed, as the proving route through Theorem K (C4.24).**
  Under the Orthogonal Vectors conjecture each form gives a subquadratic Orthogonal Vectors algorithm, so none can be supplied
  unless that conjecture fails. Restricted to what Theorem K's proof issues the gadgets do not reach the query (their entries
  are all dead, C4.32). Contributed, checked twice (`contrib-checks/pr170/`).
- [P] **Theorem K as a route to the pinned bound on dense inputs (C4.32).** In the amortised form its proof needs, the window
  query restricted to what that proof issues is equivalent to the pinned bound on inputs with M ≥ b²·4^b (word model), so the
  route is circular there; what the proof does reduce the dense bound to is SMK_≥ (the pinned bound on range-free single-mask
  inputs with both sides at least (b·2^b)^(1−2δ)), which conjecture 4 implies and which is not shown easier than the dense
  bound. `W3/C4-WQR.md`, `W3/C4-WQR-REFEREE.md`.
- [P/J] **All-pass rectangles on valid lists, a construction or a bound that excludes large ones (C4.35).** Neither outcome
  would decide conjecture 4. A three-part separated family TZ3 reduces (Q) and statement (b) of C4.32 to (Y0), proved for
  b = 2P and b = 15 and on paper also for large primes p with b = p·R, R ≤ p⁷ (C4.36), and a prefix count (X) that no counting
  method in the record reaches in full (a shortened form, the first d < 4s/9 digits of each head, is counted on paper, C4.37) (they count over all roots, or progressions of step at most b, in prime-power bases, or at other digit
  positions); its rectangle is empty at the bases computed, while (Q) and (b) hold on paper by another route, a translated
  prefix progression (C4.41). On the bound side nothing below the B^(1/2) of C4.34; arguments
  that use only a common set missed by every window stop at B^(1/9 − o(1)). On real lists at b ≤ 30 the largest all-pass
  rectangles have smaller side at most 7. `W3/C4-AP.md`, `W3/C4-AP-REFEREE.md`.
- [P] **(Q_S) and large all-pass rectangles as a route to refute conjecture 4 (C4.22).** They do not bear on the pinned
  statement at all: its bound C·b^k·(1 + max(|X|, |Y|)^(2−δ) + Z) pays for the output Z, so an all-pass rectangle of any size
  contradicts nothing; (Q) is only necessary for a pointwise reduction from Orthogonal Vectors. As a counting problem (Q_S)
  needs three open lemmas, and for the prefix count no method in the record reaches a positive proportion of the labels
  (closing is a judgement). `W3/C4-QD.md`, `W3/C4-QD-REFEREE.md`.
- [C] **One class modulo a large modulus at bases with three or more prime factors (C4.20).** At two prime factors a large
  prefix set puts all columns in one class (Corollary I″); with three, pairwise large common factors with a power of b do not
  give a common modulus: combinatorially (four columns coloured by the three perfect matchings of K₄, b = 30) and in real
  closed rectangles (b = 30, s = 2: columns 4, 548, 629, each difference divisible by a large power of a different prime), with
  small prefix sets only; only |Y|^(1/ω) columns in one class are forced, too weak for the chain. `W3/C4-M17.md` §4.
- [J] **The single-column shift count at s = 1 (C4.31; the contributor's account).** A bound through one column's shift count
  costs a factor (1 + H(t_y))^(2/3) when T = b, unbounded along prime powers with growing exponent (confirmed as an account,
  not as a theorem); the range where it stopped was closed by a route that uses no single column's shift count (C4.33).
  `contrib-checks/pr192/CHECK-A.md`, `CHECK-B.md`, `contrib-checks/pr194/CHECK-A.md`.
- [C] **(NF) with a small absolute constant as the route to (MF) at prime bases (C4.15).** Three prefixes meeting two fibres share
  8 columns at p = 31 (exhaustive) and at least 24 at p = 613 (a lower bound by search), so no small absolute bound on their common
  columns holds; whether some absolute bound does is not decided. The weaker form with c·b^(1/3) is open and in doubt.
  `W3/C4-M12.md` §§4–5.
- [C] **Two shortcuts around the family on the columns B/3, 2B/3 (C4.13).** (a) The statement (MC), that every large rectangle
  meeting two fibres has all its columns in (B/t)ℤ with t bounded, is false as stated (b = 14 with columns {45, 98}; b = 21
  with {1, 294}); only a size-restricted form (MC′) is open. (b) There is no approximate version of the family at columns near
  B/3 and 2B/3: moving one column by 1 at b = 21 drops the group from 280 prefixes to 7 or 8, and with 3 ∤ b the nearest
  columns carry at most 5. `W3/C4-M10.md` §5.
- [P/C] **Counting through kub at e = 1 (C4.9).** Inside one residue class the carry-free part contributes no power of b
  (LTc, sharper form), so a power of b can enter the one-class bound only through kub; and a count through kub cannot do
  better than about b^((3−s)/4)/√p per triple at b = p^a (a proved lower bound), so at s = 1 it gives only the exponent
  s + 1/2. `W3/C4-M5.md` §4, `W3/C4-M6.md` §2.
- [P/C] **Two per-pair inequalities for the carry case (C4.7).** For each pair of prefixes, a bound on the suffixes at which
  the difference of the two cube terms is within U of 0 mod N (points close to a parabola), and its dual for each pair of
  suffixes: used as per-pair size bounds with absolute constants they give b^(13s/9 + 2e/3) at best and cannot go below
  b^(19s/15 + 2e/3), above b^(s + e/3); the dual is false with constant 1 (b = 120, s = 1: one suffix pair shared by all 119
  prefixes). Using the first through the sets it bounds is not ruled out. `W3/C4-QX.md` §§1–2.
- [P/J] **Designing the top digits of x² and x³ together, digit by digit (C4.5).** It works only for an idealised one-step law
  (Lemma L, Corollary L′): the true slopes are not integers and carries make the new digits provisional; by Lemma A the newly final
  entries over all children of a node take only a few consecutive values, so the count of good children is close to
  all-or-nothing; with the carry windows inside the free zone the worst case reaches depth about 0.04·b against s ≈ b/10 [J].
  `W3/C4-QC.md` §§2–3.

- [P/J] **The outside paper's section-3 averaging at b = 2q (TL.1; nearest earlier item: TB.3's composite bases).** Its proof of
  the tail law needs every frequency outside the projection to have a denominator above b^k; at b = 2q frequencies with 2-power
  denominators survive the average (Lemma F, [P]), so the proof fails there; its conclusion is not contradicted. Its own z-average
  cannot prove the parity statement (PE) either: the 2-adic frequencies on a dual line survive it, one scale down (§3.5, [J]).
  `W3/TL-2Q.md` §§3.2, 3.5. A dead end of that averaging, not of the statement: the contraction lemma of TL.2 reaches (PE) by
  another route for depths up to b/16.

- [P/J] **The tail law at b = 2q beyond 0.085·b: routes that stop (TL.3; nearest earlier item: the averaging item above).** (a) A longer
  top block does not help: the levels above log₂ b do not contract [P]. (b) Tilts by forbidden lists, the grid of depths and moment
  recursions for the count of unbalanced nodes fail by the report's stated accounting [J]: for notions without a parity condition
  (`W3/TL-2Q-BP.md` §5) and for notions with one (§8.4); none of this is a proof that no route closes. (c) The letters of N² alone are not
  an exactly solvable urn: the exact formula for the distinctness of the letters given the parity pattern is false, by enumeration
  (§9.4). Theorem P stops near 0.09·b; b/5 needs, by the report's judgement, a joint control of square and cube letters.

- [P/J] **The sequential measure for (P_par) at b = 2q (TL.4; nearest earlier item: the TL.3 item above).** It does not pay for the
  distinctness of the letters, but the child weights are not constant and the new square letter is not uniform on its free set
  (Proposition S, [P]); the count stops at the split of a node's children by the next forced square parity, the open inequality (SPLIT)
  [J]. Two leads were wrong (the new letter uniform on its free set; the sets of square letters and of cube letters taken separately), and
  a third, that the shift γ is close to uniform, is neither proved nor refuted (the report's refutation rests on a false reason, the
  referee's D2). `W3/TL-2Q-JC.md` §§3–5.

## 2. Building a nice or nearly nice root instead of searching (conjecture 6, constructive form)

| attempt | outcome | record |
|---|---|---|
| **Explicit families at b = 2ᵏ**: repdigits P(bᴸ − 1)/m with small shifts, two-run numbers, n = ⌊P·bᴸ/Q⌋ for Q = m², b + 1, b² + 1, b² ± b + 1, m(b + 1) | [M] None reaches 0.75·b distinct digits from k = 9 on; the best falls with k (0.697 at k = 13, 0.683 at k = 14, repdigits 0.673 at k = 17–18) toward 1 − 0.6·e^(−0.6) = 0.671: a square with no repeated digit (0.4·b) and a cube that behaves like random digits. At k ≤ 7 some family reaches 3/4, but so does the best of 20,000 random roots | C6C.0; `C6C/NOTES.md` |
| **Beam search over single-monomial moves** (2026-12-15, `C6S/`): structured rational seeds n₀ = (a·bᵐ + r)/d plus a beam over moves n += u·d²·bⁱ, scored by the exact D | [M] Reproduces k = 9, 10 (396, 771) but stalls at 1,521 of 1,536 at k = 11; plateau/b 0.773, 0.753, 0.743, 0.710 at k = 9, 10, 11, 13. Each move re-draws the volatile digits, whose noise hides the few it controls; the design that worked (`C6T/`, C6W.4) fixes five digits exactly per step instead of scoring moves | C6W.4; `C6S/NOTES.md`, `C6T/NOTES.md` |
| **The sweet-spot rational family at b = 2ᵏ, with d over an interval and no digit-sum sieve** (2026-12-14, a stand-in for a requested algorithm whose text is not public) | [M] Nothing reaches 3b/4 for k ≥ 9 (k = 5…17; best 0.660, 0.714, 0.700, 0.686, 0.682, 0.677, 0.674 at k = 9, 10, 11, 13, 14, 15, 17); the two edits gain 0.000–0.006 except where the requested fixed d is not sweet | C6C.3; `C6C/variant-1214/NOTES.md` |
| **Aligned parabolas** (2026-12-13/14): a sparse rational root with denominator p = 2ᵏ − 1, chosen so that the cube digits lie on three parabolas aligned to one vertex value | [M] When p = 2ᵏ − 1 is prime, such a root has square digits forming two disjoint intervals and cube digits forming three parabolas aligned to one vertex value (residues against non-residues); it reaches 0.754·b (k = 13) and 0.752·b (k = 17), but its expected value is ≈ 0.742–0.746·b (3–5 % of the cube digits collide through base-p carries) and that family's hits above 3/4 are O(√p·log p) equidistribution fluctuations [J]. For composite 2ᵏ − 1 (k = 9, 10, 11, 14) the extra square roots of unity cost 10–33 % of the cube digits and the construction stays below 0.70·b. **Corrected 2026-12-14:** a variant that places the square's intervals where the cube's carry collisions are densest is measured above 3/4 at k = 13, 17, 19 (C6C.2), and for prime 2ᵏ − 1 one member of it is now a theorem (every k ≥ 13: C6M.1, written proof citing the Weil bound, checked three times), so for prime 2ᵏ − 1 this line is not a dead end | C6C.1, C6C.2, C6M.1; `VIC2/NOTES.md`, `C6M/` |
| **Involution staircase for composite 2ᵏ − 1** (2026-12-14, an outside model's family): n = H·b^E + a·R_E + t with a² ≡ 1 (mod 2ᵏ − 1), which keeps the square intervals | [M] The cube strings behave like random maps (0.85–0.96 injective before carries, random-map value 0.906); best 0.695, 0.690, 0.690, 0.680, 0.677·b at k = 9, 10, 11, 14, 15. The same consultation's barrier statements (roots of simple coefficient structure capped at 0.6·b, three separated runs at 0.7·b, along an explicit infinite sequence of k) are leads whose key lemmas were tested numerically here, not proofs checked here. **Note 2026-12-14:** those leads concern roots of bounded rational complexity (a bounded number of active sites of bounded residue); the block-reset root of C6A.1, proved above 3/4 for every k ≥ 27 including composite 2ᵏ − 1, has about b^(2/3)/20 reset blocks and lies outside that class, so the leads do not bound constructions in general | C6C.2, C6A.1; `ADVISOR/2026-12-14-c6c.md` |
| **Why 3/4 is out of reach of the known handles** | [P] If a method makes a fraction x of the output digits distinct by design and the rest are random, coverage is 1 − (1 − x)·e^(−(1 − x)); 3/4 needs x ≥ 0.643, and the digits of n control at most 0.4 (two output digits per digit of n, from either end). Superseded as a barrier on 2026-12-14: explicit roots are proved above 3/4 (C6A.1 for every k ≥ 27, C6M.1 for prime 2ᵏ − 1) by digit formulas that hold far beyond the two ends; the arithmetic applies only to methods that control the two ends alone | C6C.0, C6A.1, C6M.1 |
| **A second nice number by design** (the heuristic expects nice numbers in plenty only from about base 130) | [P/M] Generic n has no locality; carry-free forms run into a digit-sum identity on an elliptic curve; rational-type n gives designed digits for n² but the digits of n³ are quadratic expressions that cannot be the complement. Measured at bases 17–329: periodic n make squares with no repeated digit, and the windows of the cube are independent of them; the best structured n at bases 100–160 miss 22 % of the digits; the Q = b + 1 family has odds e^(−0.2b) per member and only 2b members | CX.0, CX.2; `CX/NOTES.md` |
| **How much must be controlled** | [M/J] Any constructive method must control about 90 % of the output digits before it gambles; the two ends give 40 %; every local move on n scrambles 60 % of the outputs; the best sparse family found controls 53 % and exists only above base 1,808. Sampling at bases 62–200 shows a small excess of repeated digits (+0.16 to +0.38 pairs), no bias in favour | BX.2 (2026-11-21); `BX/ROUND2.md` |
| **Sparse rational roots on few lanes** (bounded skeletons, an outside model's cap, 2026-12-22) | [P] A root whose square lies on O(1) arithmetic lanes and whose cube lies on O(1) quadratic lanes has at most 0.76b + o(b) distinct digits: Theorem 7 for prime b − 1, Theorem 8 for the skeleton 1 − 2X^d + X^s with boundedly many corrections, odd K (checked once, narrower: false as broadly worded for composite b − 1). The measured plateau 0.753 lies below the cap and is not explained by it; block-reset roots (many short lanes) are outside it and reach 9/10 (C6B.1). | W.3 |

For the **existence form** of conjecture 6: the written proof's method stops at θ < 0.6386; the Lean route of `PUSH24/E/edge/` reaches 0.6405 (its limit is 0.64053). Contributed written proofs (C6E.1, C6E.2) reach every θ < 0.7793 by other routes, for all sufficiently large b (threshold not evaluated). An outside written proof reaches 0.95 for large admissible prime powers by counting roots whose two middle end windows are injective into the leftover alphabet (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`; existence only). Prescribing all but two of
the root's digits measures 0.659·b–0.663·b at bases 49–85, but the equidistribution argument needs the free part
of the root to be longer than the prescribed part, so that is not proved (`C6/NOTES.md`, `FINDINGS.md`).

- [P/J] **Hull–density bookkeeping for the 0.90 ceiling of the two-breakpoint skeleton (C6B.3, problem P11).** Bounding the
  union by the hulls of four families plus half the free space for a third whose columns are ≥ 2s apart proves 9/10 exactly
  on the three-lane slice and wherever two thirds are hull-tight; it gives 0.2 + 0.2σ₁ + 0.6/σ₁ > 0.9 in the model of q-odd
  members (for q ≠ 3 via the record's lane calculus, checked by computation, not proved) with outer steps summing to σ₁·s > 2s,
  and at σ = (3/2, 3/2, 3) a configuration with identical hulls, counts and local densities (adjacent arcs) covers everything
  (Proposition 2, a statement about the hull–density model). Whether real members with these data exist has not been
  checked. The rest of the family needs the shapes of the columns, not their densities (`W2/P11-CEILING.md`).
- [P/J] **Even k, designed exteriors (C6B.4, problem P9, A1).** For k ≡ 2 (mod 4), 3 | p forces every block slope ≡ J (mod 3)
  in all three cube thirds and, in three-lane full-reset members with gcd(m/3, p) = 1 and |e₀ − e₂| < 3sm, the two outer slopes
  to differ (Theorem N); so there the outer thirds cannot both be dense (without the last condition a member with slopes
  (1, −2, 1) exists), and the tiling of the exterior by four dense families that proves C6B.2 does not exist. Model ceiling of
  the three-lane family: about 11/15 of b (a judgement); search-aid values 0.69–0.71·b at k = 26, 30.
- [J] **Even k, designed roots, 9/10 (C6B.4, P9, A2).** C6B's members do not exist for even k (Theorem N); the substitute with
  slopes (−2, 1, 1) and a half-density outer third has the same ideal 0.90 and exact digit formulas (k ≤ 26: D = 0.8175·b at
  k = 26), but its anchor V²/3 − 3s − 1 is an uncontrolled residue mod p/3; hitting the layout needs a sweep over s costing
  about m³/60, so the expected error is O(b^(3/4)), not O(b^(2/3)). Not proved (`W2/P9-EVEN.md`).

## 3. Conjecture 12: a proof for every base from two lemmas about single digits

The reduction (`C12/SKETCH.md`) gives two one-digit quantities, J(c) for the low run and K(a) for the high run,
with J(c) + K(a) ≥ L necessary for niceness. The plan was to prove J ≤ αL and K ≤ βL with α + β < 1.

[M] False as a plan. Digits whose cube is nearly a simple fraction of b − 1 are slow: for c³ ≡ −8 (mod b − 1), for
instance c = b − 3, J equals (b − 1)/8 − 2 or (b − 1)/8 − 2.5, which is 0.625·L, in 439 of the 6,400 bases between
1,000 and 9,000; K behaves the same; c³ ≡ ±9 and 2c³ ≡ −27 also occur. Pairs of such digits pass both ends in
2.5 % of the bases from 30,000 to 100,000 (6.6 % from 1,000 to 3,000). The digit-sum congruence removes most and
the rest fall only to the full check. A proof has to go through the middle digits of these families or a
collision between the two ends (C12.0, C12.1; `C12/NOTES.md`).

A second attempt (2026-12-12; `PUSH24/XII/NOTES.md` with its scripts) went through explicit digit formulas and
stopped at its kill criterion. What it left, tested exactly but not checked independently: closed forms for
every low digit of n² and n³ and every leading digit of (a/m)² and (a/m)³ (m = b − 1), and for the digits of
each power away from the junctions of the runs (the square's five segments are arithmetic progressions modulo
m, the cube's are quadratic); for c = m − 2 with 4 | m, the low digits of the square are ≡ 0 (mod 4) after the
first and those of the cube ≡ 2 or 3 (mod 4), so they never collide, and J(m − 2) is the first solution of
(m/4) | (i − j)(i + j + 6), which is about 0.625·L when m/4 is prime. [M] Every slow digit found above base 10⁴
satisfies q·x³ ≡ τ (mod m) with q ≤ 2 and small τ. **Why it stops:** candidate words die from collisions
spread over every pair of segments (about a third of the digit values repeat), not from one forced collision;
and bounding J for an ordinary digit needs two digit values within 1/m of each other, a pair correlation at
scale 1/m that equidistribution arguments do not reach. An analytic bound of Kloosterman type looks feasible
only above roughly 10⁸–10¹⁰ [J], far beyond the bases then verified (10⁵; since C12.9, 10⁶).

A third route (2026-12-12; `PUSH24/XII2/`, from an outside consultation, `ADVISOR/2026-12-12-c12.md`) gave a partial
theorem: [P] no nice two-run root has both digits in the family of x = 2r with r³ ≡ ±1, ±2 (mod (b − 1)/2) unless (b − 1)/4 lies in an explicit exceptional set 𝓔, which is infinite; a second theorem (below) closes 𝓔 for this family, and the other slow families remain open.
Refuted on the way [M]: the consultation's prediction of where long runs end (331 of 3,168 runs miss it as
specified) and its resonance scores with j ≤ 16 (they do not separate at m/g ≤ 750). Its three-intercept lemma (Lemma
6) has an unproved step (an equidistribution claim on middle segments) and was not needed for the theorem.
A second consultation (`ADVISOR/2026-12-12-c12-round2.md`) led to the closure of that family in every base
(`PUSH24/XII2/PROOF2.md`). For the family g = 9 it claimed that the digits 3 and m − 3 are always short: [M] refuted,
since J(m − 3) = M − 2 and K(m − 3) = M + 3 (M = (b − 1)/9) at b = 9·2^s + 1 for s = 11 … 15, among them 147,457 and
294,913 (the error: the digits of (m − 3)²/m are 9z + 3, not 9z); the lemma it then proposed instead (its Lemma 9B)
was withdrawn by the model itself, since as stated it would also make the low end of 2m/3 ± 3 short, which the data
show is long.

[M] The roadmap's assumption that every end is at most m/8 (so that the partner of a long digit reaches 3m/40) is
false at small m: ends reach 0.144·m at m = 1,101 (and K(m − 2) = m/8 + 6.5 at m = 1,016,284 and 7,940,204); the
classification in `PUSH24/XII5/PROOF.md` (Corollary E) does without it (`PUSH24/XII5/NOTES.md`, `PUSH24/XII5/CHECK.md`).

On the way to Theorem P (`PUSH24/XII7/NOTES.md` §6) these failed [J]: counting by residue classes ("2L/M is not an
integer unless 5 | G"), because equidistribution modulo M makes arcs of the digit circle, not residue classes,
all-square or all-cube, so no integrality contradiction arises; the sharp end law from the certificate for g ≥ 2,
because a minorant with non-negative transform has integral at most ½ and so tolerates a coset overlap of 0.14–0.17
and a drift of g − 2 + 0.9 (it cannot exclude g = 2 with |τ| ≤ 10, nor bring G3 below 0.21·m); and a bound from the
distinctness of the digits alone, which gives only |P₁| ≤ sinc(n₂/b) ≈ 1 − 10⁻³ and a threshold near 10¹². Also
dropped: an exact cell indicator in Fourier space (coefficients decay like 1/h; thresholds above 10⁸), splits other
than the median (under 6 % change), and a degree-4 majorant in Lemma H (the next step then binds at 1.40·10⁷ unless
the digit m − 2 is treated by hand; the finite computation was cheaper).

[M] A per-base cover check for the bases whose b − 1 has no large prime factor (2026-12-14; `PUSH24/XII11/`, two
consultations `ADVISOR/2026-12-14-c12smooth.md`, `…c12smooth2.md`): reflection-progression certificates prove
cube–cube collisions class by class; sound in every test, but over 10⁶ < b ≤ 10⁷ they close only 12.67 % of the bases
outside {prime, G·P, 2^i·3^j} (47–75 % in samples at 10⁸–10¹²) and never a prime or G·P base, because the unit class
needs a divisor of m in about [30, √m/6], a large enough curvature and a Dirichlet j coprime to m; two added
certificates raise the share near 9·10⁶ only from 21.4 % to 33.2 %. Fails as a route by the rule fixed in advance;
usable as a pre-filter (C12.14; its lemmas are not independently checked). This concerns the per-base cover check only:
since 2026-12-15 five rows of such bases (b − 1 = 2^e, every e; 3^e, e ≥ 16; 4·3^j, j ≥ 14; 9·2^i, i ≥ 21; 3·2^i, i ≥ 23)
are settled by other, contributed arguments (C12.37, C12.35, C12.38, C12.39, C12.40, C12.41), and since 2026-12-16
every base with b − 1 ≥ 2·10¹⁷ outside a thin heavy-smooth family is settled by a written proof (C12.43).

## 3a. Conjecture 3: our routes, which failed (the conjecture was proved elsewhere)

Proved in Lean elsewhere for b = 2ᵏ (audited here, `Z3/AUDIT-LEAN.md`), in writing for admissible prime powers (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`).
What follows is why our routes failed. A contributed partial result (C6E.2, `contrib/lumen/middle-alphabet/`, checked twice):
a reserved-alphabet construction for all sufficiently large b; it gives neither clause of the conjecture in full.

The statement (from the Lean form, which agrees with the prose): for large b = 2ᵏ with 4 ∤ k, at least
e^(−0.85b)·|A_b| roots have their b − L exterior letters distinct (all of n², and the cube outside positions
[L, 2L)) while no cube digit at positions L … 2L − 1 equals an exterior letter; the leftover set has L labels
(density 1/5). 0.85 is the uniform model's exponent 0.8 plus a margin (2026-12-12; `PUSH24/III/NOTES.md` with
its scripts).

- [M] Exhaustive counts at every admissible b ≤ 30 and at b = 32 find two such roots in I_b (69 at b = 10, and
  one at b = 30 that is not in A₃₀); the model expects under 0.01 per base there and 0.75 at b = 64, so small
  bases cannot calibrate the full event. Exterior-distinct alone runs at 0.77–0.84 of the uniform model at
  b ≤ 32, from an O(1) surplus of collisions among edge letters (+0.73 at b = 32, +0.14 at b = 128, sampled); the
  middle letters fit the binomial model to 0.1 %.
- [P] Prescribing digits reaches too little: the low-end and high-end trees control 0.4·b edge letters, which is
  12 % of the exponent; the other 0.71·b of the exponent sits on 0.6·b digits in the middle of the two powers.
- [P/M] Given the exterior set, the middle event is a product of single-digit indicators, the shape the
  Fourier method of conjecture 10 handles. For an interval-like leftover set the Fourier mass per digit is
  logarithmic and the case looks provable. For the actual leftover sets it fails three times over: a generic
  set of density 1/5 has mass about 1.8·√b per digit, beyond any Weyl-type saving; fixing the set costs
  C(b, L) ≈ e^(−0.5b); and the indicator of "all exterior letters distinct" has Fourier mass about b^(0.4b)
  against a budget of about b^(0.05b). The outside proof avoids all three: no Fourier ℓ¹ mass (Gowers norms of 1_D − p and a convex centered expansion), no
  fixed set (conditioning on the actual unused set with error e^(−100b) per set), and no Fourier expansion of exterior
  distinctness (recursion over scales and norm-free comparison lemmas).
- Weaker statements within reach: [P, proved in the notes, not independently checked] for every b ≥ 16 with b mod 5 ≠ 1, at least e^(−0.1b − O(log b))·|A_b| roots have the low ⌊b/10⌋ digits of n² and of n³
  all distinct (from the greedy lemma of the conjecture-6 proof); [J, sketched only] a (1/5)^L share of roots
  have all middle-third cube digits in a fixed interval of L labels. These are superseded asymptotically for prime powers
  by the outside proof; W1 remains the only explicit, every-base statement.

- [P/J] **Coverage on the conjecture-3 family past the companion (Z3.5, problem P14).** The companion's construction gives
  every θ < 0.9492133 with its own constants and θ < 0.9492495 with re-chosen ones. Past that, both routes tried need a
  long-window comparison of the cube's middle digits jointly with an arbitrary exterior test. End comparison past L/6: the
  fourth moment is forced and Appendix A's diagonal B⁶/N is a true lower bound for the mean square it estimates, so any
  argument using only the ℓ² norm of the four-corner coefficients cannot pass L/6; the comparison is trivially false beyond
  L/2, where the ends overlap. Occupancy large deviation in the projected core: the projection is not the obstruction
  (proved); the route needs the sparse comparison with a non-product interior test, which the outside paper's own method
  cannot give with uncentred memberships, and which is open with centred ones. Our routes fail here; this is not a proof
  that the route is impossible. Injective ends saturate at 0.9555 even with unlimited windows; collisions in the ends are
  needed to approach the model's 0.9687 (`W2/P14-COVERAGE.md`).

## 3b. Existence of a nice number past conjecture 3: routes closed (problem P13)

Superseded on the family 2^k (k ≥ 3, 4 ∤ k): an outside Lean proof, audited here (Z12.2), gives existence there without H1. In the
words of our reading (Z12.3): "The routes fail for the reasons recorded; the problem did not need H1." The routes below stay
recorded as what they are: our routes, and why they failed.

- [P/M] **Lemma F′ via the outside paper's dense estimate (its Sections 11–15).** The reduction ends in ‖F‖_(U^(s+2)(ℤ/Kℤ)) of
  the k-digit target word, s ≈ 1.2·10¹¹ = the number of eliminated windows, a full Gowers cube; it needs per-digit U^j ≤ b^(−a)
  for all j ≤ s + 2. Fourier-flat factors do not give this: e(c d²/b) has per-digit U³ = 1 and its k-digit word has
  U³ ≈ 0.88^(k−1) for b = 5–13 (exact). F′ itself is not refuted (no resonance at b ≤ 29) (EX.1).
- [J] **Redoing the (log b)^(−1/3) torus decomposition against U^(s₀).** The structured part then has weight b^(Θ(1)), which the
  outside paper's sparse comparison (its Section 17) does not accept (EX.1).
- [claimed by the outside model, read once here, not refereed] **The outside proof's present output classes cannot certify a
  single permutation:** power-saving dense products with factors small in every U^j, relative estimates on Fourier-uniform
  mask products, the sparse comparison with low-weight factors, and fixed-label moments are all matched by a law with an
  interval-quadratic hidden statistic that changes the permutation count (AG.3, turn 2).
- [M/J] **The cancellation budget of exact product formulas** (inclusion–exclusion e^(1.2785L), sign averaging e^(0.4114L),
  torus e^(0.0896L)) is not the obstruction when errors are kept absolute; the obstruction is which products the dense
  estimate accepts (AG.3).

- [P, proved in the report, not refereed; R] **ℓ¹ methods for H1 and Lemma Q** (Mauduit–Rivat 2009; Drmota–Mauduit–Rivat
  2011; Drmota–Müllner–Rivat 2026; Maynard's large-base theorems; Drmota–Rivat 2025; our digit-sum theorem). They bound a
  Fourier ℓ¹ sum of the digit window against an exponential-sum saving and need ℓ¹ ≤ b^η per digit with η small. For
  unimodular φ, ℓ¹(φ̂) ≥ 1/F(φ) (Parseval), and quadratic phases have ℓ¹ = √b exactly, so these methods cannot reach H1 as
  stated (arbitrary bounded factors at the other positions, a positive proportion of flat positions); the condition fails by
  a constant in the exponent, not by a log. The pure case (all other factors equal to 1) below half the band is proved by an
  ℓ¹ method (EX.6); what stands is a judgement about the scheme ℓ¹ mass times a uniform sup bound (EX.5, EX.6).
- [P, proved in the report, not refereed; R] **Mauduit–Rivat's L∞ squares method (2018) transferred to cubes as it stands.**
  For cubes no shift r ≥ 1 leaves the digits below position 2L − 2 alone ((n + r)³ − n³ ≥ 3b^(2L−2)·r), and the bottom cut is at
  most L. Two van der Corput truncations leave a window longer than n (for shifts r ≥ b^(ρ−1), ρ ≥ 4: length ≥ L + ρ − 3), which
  the sum over n cannot equidistribute, and the box defect 6rs′n varies with n. Every published cube method pays for this with
  ℓ¹ (large bases) or with iterated elimination ending in a Gowers norm of order 4(L + 1) (Spiegelhofer); both are out of
  reach for quadratic digit phases (EX.1, EX.5).

- [P] **Relative single-digit decoupling** ("for every product test T over the other positions and every flat ψ,
  |E[ψ(z_p)T] − mean ψ·E T| ≤ e^(−K′b)", which would give H1 by telescoping) is false on A_b: on A_b the product of
  e(d/(b − 1)) over all digits of n² and n³ is constant, so with ψ(z) = e(cz²/b + z/(b − 1)) (flat) and T the product of
  e(d_j/(b − 1)) over the other digits, the discrepancy is ≥ b^(−1/2)/2 (measured .2001–.2021 at b = 25). Not a
  contradiction with H1; a proof of H1 must give absolute bounds (EX.6).
- [P/J] **Long end windows (E), route R2 of EX.7.** The available routes give no more than a sketch: existence this way would
  need the end comparison at windows of almost L/2 with error e^(−(1+δ)b), a singleton comparison on a core of C₁b/ln b
  digits, and the permutation lemma for alphabets of size o(b), none of which is available; the outside companion's
  second-moment method stops at windows of L/6 (nearest earlier item: P14).
- [P/J] **Ryser inclusion–exclusion over sub-alphabets, route R4 of EX.7.** Sufficient in principle, but one structured
  mask of size m/2 already has relative weight (e/2)^m, and the precision needed is e^(−1.28m) against Route T's e^(−0.09L)
  (nearest earlier item: the inclusion–exclusion budget e^(1.2785L) of AG.3).
- [P] **The L² form over the torus, route R5 of EX.7.** It implies integrated Route T, but asks for a count of pairs of
  roots with equal middle histograms at relative precision e^(−0.743L), more than Route T itself (nearest earlier item:
  the torus budget e^(0.0896L) of AG.3).

- [P/J] **One-sided localisation for the quadratic lemma on squares (EX.8).** Proved with free factors on one side only:
  above position L + O(b/log b), because ⌊n²/b^p⌋ is monotone with steps 0/1; below 4L/3, because n ≡ r mod b^(P/2) makes the
  low digits affine. Each gives saving b^(−|S|/2)·poly(b), using only the means of the flat factors; this extends to A_b.
  Our combinations of the two need a band of about 2L/3 positions without free factors between the controlled regions,
  because in our arguments a digit varying inside a cell costs √b of Fourier ℓ¹, the whole per-digit budget. The lemma with
  factors free on both sides is not reached by these routes (`EX/Q-SQUARES.md`).

- [P/J] **Route 3 for Lemma Q on cubes: the twisted box (EX.10).** Proved: with shifts r < b^ρ and s·b^µ,
  |E T| ≤ (E_(n₀)‖F_(n₀)‖_□⁴)^(1/4) + edge, a box norm on the linear boxes n₀ + r + s·b^µ; the "twist" is the exact second
  difference 6nrs + 3r²s + 3rs²b^µ; so what remains is a box-local Lemma Q against arbitrary rank-one twists χ(r)ψ(s), which
  implies Lemma Q's estimate (converse not shown). On cube positions [µ, 2µ) each row is a digit word along
  ⌊m₁³/b^µ⌋ + 3m₁²t (route 2's two-slope relation). The first lemma proposed for the route (EX.5, a bound by min ‖ĝ_i‖_∞) is
  false whenever the window is longer than n. Judgement, not proved: nothing is left for degree lowering; Weyl sums along the
  curve m₁ ↦ (⌊m₁³/b^µ⌋, 3m₁²) were not ruled out (nearest earlier item: the transfer of the squares method, EX.5).
- [P] **The uniform cubic Weyl hypothesis W(θ) past 1/3 (EX.11), refuted.** W(θ) as written in `EX/Q-CUBES.md` §6 (one θ for
  every class mod b − 1 and every level b^L < q ≤ b^(2L)), and its A_b form, are false for θ > 1/3: at σ ≡ 0 (mod 3) the sum
  has its main term q^(−1/3). What survives: the level-weighted form the implication to Lemma Q uses, W(θ) at levels
  x ≥ θ + 1/4 − η, and W′; with the known exponents no positional bookkeeping goes past |S| < L/2 (nearest earlier item: EX.6,
  O1).

- [P/J] **Attacks on the comparison (CT_K) behind H1 (EX.15; nearest earlier items: EX.14 and the moment route of
  `EX/Q-CUBES-TWOSIDED.md`).** Every route stops at (CT_K) or something stronger: (a) the carry route at (CT♮_K), which is (CT_K)
  without its carry part (a measure bound on carries gives only 2b^(−m₀)); (b) hybrids at a single-digit decorrelation stronger
  than (CT^B_K); (c) the transfer operator at a restatement of (CT♮_K). Route (d) shows that a proof must use more about the
  square weight than |w| ≤ 1 (N4) and the per-digit factorisation (blocks shorter than L, N3). On the four corners (EX.16's referee):
  "Every proof of (Δ-H1_K) proves an unweighted single-copy bound |E_(I_b) 𝔉(X³(n))| ≤ e^(−Kb)/(2b) for unimodular
  cube-window digit products with a flat block (Lemma P), and a proof of the four-independent-corner version (CT⁴_K), such as the
  moment route through (SB_dig), would prove an f_J-weighted one at e^(−4Kb); so the identity of the four corners is not needed to
  avoid a single-copy problem, and what it could buy is only precision (the exponent), which we judge not to change the kind of
  problem." (`EX/Q-CT.md` §6.6).
- [P/J] **Positivity and resampling for (Δ-H1_K) (EX.16; nearest earlier items: EX.15's dead ends).** With identical corners the
  twice-differenced average is exactly a sum of squares, so (Δ-H1_K) is an upper bound on a mean square; positivity gives only the
  lower bound and convexity (the form of the resampled function is at most the resampled form), the opposite of the needed
  comparison of the true fibre with the fibre average, which fails for positive forms with an arbitrary weight (Proposition 2, an
  instance outside the class of (Δ-H1_K)) and has both signs in exact in-class examples at b = 3. The 16-term splitting returns the
  same bound for g = f − Pf, a wider class (Lemma T). What remains is an arithmetic upper bound: cancellation along the cubic
  progressions, the Weyl-sum problem where Theorem L stops (a judgement) (`EX/Q-CORNERS.md` §5).

- [P/J] **Unimodular numerical searches for (CT) (EX.17; nearest earlier item: the edge cases of EX.14's numerical search).**
  Unimodular-valued numerical searches for (CT) cannot see positions where the four corners' digits agree: there a unimodular factor
  enters only as |φ|² and cancels identically (at b = 3, μ ≥ 1 this is the bottom window position for every element). Such searches
  therefore underestimate the edge discrepancies, which are reached only by indicators or densities. This matters for small-base
  numerics, not for the chain, which needs only unimodular factors (`EX/Q-CT-ADVERSARY.md` §6a).

- [P/J] **Upper bounds for single labels beyond about (ln b)² labels (SL.2; nearest earlier item: SL.1's top band).** Three routes
  stop (`W2/P4T-TOP-BAND.md` §6). (a) Line E's E1 and M1 need every counted position to be good (t + κ + 2 ≤ e·m); band digits are
  genuinely non-uniform on a fibre, so no unconditional E1 with band positions can hold, and only a conditional count could serve.
  (c) [P] Any bound in which the event enters only through its probability or a norm (Hölder, second moment, large sieve over the
  positions) loses a factor P_b(m)^(−1/r′) = e^(q/r′): useful only for q ≲ ln b. (d) Nothing in the record before SL.4 implied (TB) or (TBA):
  line E's E3 conditions only on events measurable in (H, n mod b^s), and E3.3 handles the leading digits by one ladder step (SL.4
  then proved (TBA) by another route: smooth marks on the top positions and a ladder in the top discard).
  Route (b), the ladder of top blocks, is carried to Theorem U2 and stops at about (ln b)²/(2 ln 2·ln 3) labels.
- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9 to Z12.14).** The package's sparse bridge needs one
  frequency set that is near every small frequency (for `restore_coeff`) and satisfies the large sieve's off-diagonal Gram bound at
  digit position ℓ (for `sample_l1`); at every even base that is not a power of 2, and every base with a small prime-power
  component, no such set exists under the bridge's own parameter relations (Propositions N6.2, N6.2′: the Gram entry of a forced
  pair is ≥ 2N/π > H²). The low-to-high transfer's two uniform lemmas (`low_pair_bound`, `low_grid_mixing`) are false at b = 2ℓ in
  the whole range the step needs (one explicit wave, Z12.10), and the uniform low lemma is false in its stated form at
  b = p·q as well (off the path there once Lemma N12.3 replaces it, Z12.15), so the route through them is closed; the step they serve is replaced
  on paper by a weighted bound (Z12.11), and the per-step statement stays open. Further dead ends: (1) proving the sparse
  comparison at b = 2ℓ as the package states it: it is false there (Z12.13: masks with a different 2-adic phase at each position
  give a quadratic Gauss sum of size 2^(−(G+1)/2) that the coprime spectrum cannot contain), also on the family of odd n (a mixed
  witness e(−(n² + 2n³)/2^F), Z12.14) [P]; (2) the route by decay of the middle word's coefficient at 2-adic frequencies: false
  even for the consumer's class (one exceptional position with mask (−1)^d gives coefficient 1 at frequency 1/2, Z12.13) [P];
  (3) an averaged form of the open lemma of Z12.13: it is no weaker than the worst case (Z12.14) [P]; (4) restricting the count to
  odd n, to a class mod 2^j, or to n coprime to b: none removes the 2-adic estimate, a mixed diagonal survives (Z12.14) [P];
  (5) the route through the package's rows: blocked by a worst-case digit statement (of order b/ln b base-2ℓ digits of every c·ℓ^f
  away from a common value) where only logarithmic bounds were found (Z12.14; blocked, not refuted) [J]. Everything else on the
  path has a replacement on paper or needs none (Z12.12); the five routes above stay closed or blocked as written. The proof was
  restated at the two places instead (Z12.22: a Lean theorem with two named hypotheses (audited), each proved on paper and
  refereed by AI referees; not a Lean proof of existence; no person has read the paper parts; no effective threshold): the
  consumer with a budget parameter and the common-character form of the comparison as a hypothesis, proved on paper by full-word
  major and minor arcs (Z12.21; proved on paper; refereed by AI referees (the major arcs, the minor arcs and the assembly each
  twice); not in Lean), and the exterior step with the weighted transfer as a hypothesis, proved on paper (Z12.11, refereed twice;
  the compiled transfer-rate predicate is false at every b = 2ℓ). The digit statement would reopen route (5)
  ([`OPEN.md`](OPEN.md), high-value item 3).
  `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`, `Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`, `Z12/N8-LOW-TRANSFER.md`,
  `Z12/N8-REFEREE.md`, `Z12/N10-ASSEMBLY.md`, `Z12/N10-REFEREE.md`, `Z12/N9-SPARSE-COMPARISON.md`, `Z12/N9-REFEREE.md`,
  `Z12/N11-ODD-FAMILY.md`, `Z12/N11-REFEREE.md`.

## 4. Conjecture 10: routes left behind on the way to the proof

- **Controlling every digit position by Weyl sums directly.** [J] It handles every position except a band of
  leading digits of each power; a recursion over scales did not close. The proof instead stratifies frequencies by
  the size of the exponential sum and uses an inverse theorem (C10.0).
- **Weyl's inequality with a divisor bound.** [P] Its M^ε loss is fatal here; hence the inverse theorem with every constant explicit and no divisor bound
  (`C10/PROOF.md` §4; now `C10U/PROOF.md` §1).
- **An exact lemma that was true and not needed.** [P] For odd n the top bits of digits 1…m−1 of n² and of n³
  are independent fair bits, exactly (exhaustive at small sizes, `C10/coins.py`). It does not reach the leading
  digits.
- **Statistics that are not products over digit positions** (the number of distinct digits, for instance) are
  outside the method: their per-digit Fourier mass is not logarithmic.

## 5. Conjectures 1 and 8: shortfalls that turned out not to be there; conjecture 1 from H1

- **Fair labels alone** are 15 % off for the level counts of (n, n²) at base 30 (5,887,409 predicted, 5,033,535
  counted). [M] Not a penalty: an edge model with the true joint law of the low three and leading three digits
  predicts the total to 0.18 % (C8.1; `C8/model/`).
- **"Near-nice numbers with two missing digits are 12 % rarer than the model"** (512 seen against 582 expected at
  bases 12–50). [M] Two proposed mechanisms were killed by exact computation (a linear relation in the fourth
  low-digit pair: 598.3 against 598.6; the split of the digit sum between the two powers: ratio 1.0000 at every
  base). A blind held-out test on 3.0 × 10¹¹ never-counted n showed no deficit (1,012 against 1,004.9; 2,074
  against 2,133.8). With selection allowed for, the original deficit has p = 0.068 (REP.0–REP.2).
- **The last step at base 30** is 2.1σ below the edge model (866 exact hits against 926.9). [M] At base 32 there is no
  deficit at the level measured: 1,640 against 1,594.03 (1.0288 ± 0.0247); pooled with base 30, 0.9941 ± 0.0200 (C1.1, `C1/`).
- [P, conditional; refereed once] **Conjecture 1 from H1 (C1.3).** H1 with H2 and the outside paper's §§8, 10, 17 gives
  Q₀ ≥ (1 − o(1))·M₀, and with the large-deviation statement H4 (proved from the paper's §4 (2), C1.4) also Q₀ ~ M₀. Conjecture 1
  additionally needs Q₁ ≤ (4 − δ)·M₁.
  The comparison is two-sided, but it lives on the exterior-distinct event X, and level-one roots with distinct exterior are
  only about 13 % of Q₁ in the model (at most 4/25 of M₁ by Theorem B). The other 87 % have one or two repeated labels in the
  exterior, and no statement of the outside paper counts such exteriors. That gap is closed by running the paper's transfer argument
  with the counts of the prescribed coincidences as a state (C1.5, conditional on statements of the paper as written); what
  remains open for conjecture 1 on the family is H1 (`OPEN.md` P15, P13). Conjecture 1 gives no information at a base where Q₁ = 0 (Q₁(32) = Q₀(32) = 0, verified);
  deriving existence from it also needs Q₁(b) > 0 for all large b in the family, which is open (`EX/C1-CONDITIONAL.md`).

## 6. Conjecture 7: what is false or unproved around the statement

- [P] c₀ = 1 fails at b = 3 (a two-element example); the pair-by-pair step of the swap-averaging sketch is false
  as sketched (even digits unused, phase difference 1/2); both are repaired in `C7/PROOF.md`.
- [P] The stated consequence for residues is too strong as worded: for unrestricted splits it is false, since
  the modulus can exceed the range. Exponentially small error at exponentially large moduli is neither proved
  nor refuted; moduli bʲ − 1 are the obstacle.

## 7. The digit-sum theorem: limits met

- **Short numbers.** Below W_low digits (in the cube theorem of `C10S3/`: about 4 × 10⁴·log₂ b digits) the argument
  stops; no claim either way.
- **Small bases.** The threshold B₀(d) comes from one inequality, ln q ≥ 3g_d·ln(ln q + 4), with
  g_d = (d + 1)e_d + 2d and e_d = (2/3)(4^(d−1) − 1); it grows like exp(c·d·4^d). Nothing is proved below it in writing. In Lean a sharper inverse theorem and dyadic arcs bring the ε-form down to every base ≥ 2^28, 2^166, 2^848 (d = 2, 3, 4; `PUSH24/T/digitsum-low/`), and that route reaches no power of two below these at any k (its limits are 2^27.045, 2^165.366, 2^847.079). The constants of the inverse theorem cannot be tested at any reachable size.
- **Only the top coefficient.** Theorem A controls γ_d alone. All coefficients would need the usual downward
  induction, which this argument does not supply (`LEANC/IDEAS.md`).
- **Not covered:** integer-valued polynomials with rational coefficients (their residue law is different);
  values of k outside the central window.
- **The digit-count vector (conjecture 5) by the envelope method.** [P] The comparison behind the digit-sum and
  block theorems needs, for the digit function f, an envelope sum Σ_a g(a) ≤ G with G^447 ≤ b; by Parseval every
  unimodular f has Σ_a g(a) ≥ 1/max_a |φ_f(a/b)|, and the Thue–Morse digit function in base 2^r has at least
  b^0.188/1.3. [M] Random phases give 0.886·√b (b = 256–4096). Almost every point of the count vector's minor set is
  of that kind, so the method reaches only a bounded-defect form and a reduction to one open estimate
  (`PUSH24/V/PROOF.md` §0.5). [J] The second moment (Parseval over count vectors) gives about half the needed
  exponent, and prescribing digits to repair a defect fails because any change of the root changes about L digits of
  each power (`PUSH24/V/NOTES.md` §6). Conjecture 5 was then proved in writing by another route, an explicit
  construction (`PUSH24/V2/PROOF.md`; three independent AI referee reports, no error), since proved in Lean for b ≥ 4096
  (`F5/conj5/`), so this
  obstruction is a statement about the analytic method, not about the conjecture.

## 8. Two lessons about the process

- An ingredient (the inverse theorem for the top coefficient) was first described as new; a literature search a
  day later found its statement, without explicit exponents, as an exercise in Tao's 2010 notes. "What is new"
  is now written only after the search.
- Writing the whole proof as one self-contained document and having it read cold by agents that could open only
  that file exposed slips that several rounds of auditing the layered proofs had passed (none affected a theorem).
