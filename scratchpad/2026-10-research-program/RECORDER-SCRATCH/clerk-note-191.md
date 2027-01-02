# Clerk note 191 (2027-01-02, after round 190): pull requests 354, 356, 358, 360, 362, 364, 366, 368, 370 and 372 checked (entries C4.111 to C4.120): of the written positive start of C4.38 §2, in Lean now: the first level (the thresholds that move with the slope, the count of long cells against the record's integral, the forbidden digits and the unique labels: at least 0.015b clean long cells), the start at depth one in continuous measure (at least 1/132 of the band, from b ≥ 4.9·10^69), and the local step of §2.4 for the children of one long portion outside exceptional rows and away from slope one (the slow-side and fast-side counts, the matching of the two lists, the same-pair repeats, the cut of a portion: at least 0.005b clean long children that are again long portions, from b ≥ 1.2268·10^103); not in Lean: the count of exceptional parents over the tree, the strip near the split at t = 2/3, the induction of §2.4, hence the start at depth T > 1 that C4.106 assumes; no end statement has content at a reachable size

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2027-01-02). Sources (read them whole before writing):
`contrib-checks/pr354/CHECK-A.md` (211 lines), `CHECK-B.md` (224); `pr356/CHECK-A.md` (205), `CHECK-B.md` (214);
`pr358/CHECK-A.md` (230), `CHECK-B.md` (218); `pr360/CHECK-A.md` (178), `CHECK-B.md` (241); `pr362/CHECK-A.md`
(238), `CHECK-B.md` (227); `pr364/CHECK-A.md` (221), `CHECK-B.md` (197); `pr366/CHECK-A.md` (210), `CHECK-B.md`
(237); `pr368/CHECK-A.md` (214), `CHECK-B.md` (202); `pr370/CHECK-A.md` (217), `CHECK-B.md` (215);
`pr372/CHECK-A.md` (247), `CHECK-B.md` (227) (all under `contrib-checks/`);
`contrib-checks/compile-2027-01-02/REPORT.md` (378 lines; recorded by the coordinator from the compile agent's
returned text, with a note on its line 3); `contrib-checks/ASSIGNMENTS-2027-01-02.md`; the contributions
`contrib/lumen/moving-thresholds/`, `curved-units/`, `first-mass/`, `first-clean/`, `first-volume/`,
`slow-children/`, `fast-children/`, `child-match/`, `child-repeats/` and `long-portions/` in the public working
copy (read only); the entries C4.38, C4.41, C4.97, C4.103 and C4.106 to C4.110; C4.38's text §2 whole
(`contrib/lumen/full-heads/NOTES.md`, lines 79 to 278). The findings are posted on the ten pull requests
(2027-01-02). Where this note and a report differ, follow the report and say so in your hand-back. Round 190 is
published; the public repository is at `e5bc5809`; `PUBLIC/OPEN.md` and `PUBLIC/publish.py` were edited by the
coordinator at about 05:53 UTC on 2027-01-02 (1(e), the end of target B's step on the assembly, the exclusion
lines of this batch): read them fresh. `JOURNAL.md` has the head entry "2027-01-02: daily cycle 54" with a
director's bullet already there.

**The entry numbers.** 354 is C4.111, 356 is C4.112, 358 is C4.113, 360 is C4.114, 362 is C4.115, 364 is C4.116,
366 is C4.117, 368 is C4.118, 370 is C4.119, 372 is C4.120. (A report that writes another label is guessing; these
are the numbers. Where the reports say "354", "356", … for what a later link is given, the record says C4.111,
C4.112, …; "352" is C4.110, "350" is C4.109, "344" is C4.106, "338" is C4.103.)

**The chain.** C4.110 → C4.111 → C4.112 → C4.113 → C4.114 → C4.115 (which also uses C4.106, C4.103 and C4.97);
C4.112 and C4.109 → C4.116 → C4.117 → C4.118 (which also uses C4.114) → C4.119 → C4.120. Each entry is "given"
the ones before it on its branch; say so in each heading.

**What is new in kind.**
(1) **C4.111 (354), thresholds that move with the slope.** For natural K ≥ 1, real b ≥ (700K⁸)², a window
(b/8 ≤ A, A + (n − 1) ≤ b), q = 3/2 or 2/3, any weakly monotone slopes a_i ∈ [2/3, 1] (either direction) and
|z| ≤ 1/10: the number of i < n with {b((A+i)/b)^q} ≤ 1 − a_i·d(a_i) + z or ≥ 1 − a_i(1 − d(a_i)) − z (both weak;
d(a) = 31/100 + 3/(10a)) is within 50b/K of Σ(2/5 + 19a_i/50 + 2z) (`first_count`; `unshifted` at z = 0); `stable`:
any f between the tests at −z and +z has |Σf − Σ(2/5 + 19a_i/50)| ≤ 50b/K + 2zn; the generic `moving`: under a
fixed-threshold count with error E on every cut (`Fixed`), monotone thresholds cost (K + 1)E + n/K. Given C4.110
(`first_level`, `population`, `large_scale`). This delivers claim 353.
(2) **C4.112 (356), the long cells of level one.** `Long` is the record's long cell (left end r at the unit's left
end or at a crossing of the slow grid, cutoff d at the slope at r, the slow floor constant on the half-open
[r, r + d), r + d ≤ 1). `comparison`: under `Model Y F a ε`, ε ≤ 1/20, the indicator of `Long` lies between
C4.111's tests at −2ε and +2ε; the power units are models with ε = 16/b (`model`, `unit_bound` from b ≥ 320);
`count`: for K ≥ 1, real b ≥ (700K⁸)², real A ≥ b/8, A + n ≤ b and slope in [2/3, 1] on the closed [A, A + n], the
number of units with a long cell is within 50b/K + 64 of Σ(2/5 + (19/50)·slope). Given C4.111 (`stable`). This
delivers claim 355.
(3) **C4.113 (358), the first-level count against the record's integral.** For K ≥ 1 and real b ≥ (700K⁸)²:
#first + #second ≥ (337879303/540000000)b − 100b/K − 146 (`first_mass`; units ⌈b/4⌉ ≤ k < ⌊4b/9⌋ with q = 3/2 and
⌈8b/27⌉ ≤ k < ⌊(199/200)³b⌋ with q = 2/3; the coefficient, about 0.6257024, is the exact integral of the record's
§2.2); and ≥ 0.615b for b ≥ (700·10000⁸)² = 4.9·10^69 (`before_exclusions`). Given C4.112 (`count`). This
delivers claim 357.
(4) **C4.114 (360), the forbidden digits and the unique labels of the first level.** For real b ≥ 10000, on the
pool of long cells of C4.113: cube digit < square digit < b (`digits`: no same-pair repeat at the first level);
each label injective on the whole pool, across the split (`unique_labels`); the floors on the half-open spans are
the labels (`allowed`); for every finite D, #first + #second ≤ #clean + 2#D (`loss`); for b ≥ 4.9·10^69 and
#D ≤ 3b/10, #clean ≥ 0.015b (`clean_count`). Given C4.113 and C4.112. This delivers claim 359.
(5) **C4.115 (362), the start at depth one in continuous measure.** For natural b ≥ 4.9·10^69 and finite Z with
#({0, …, b−1} \ Z) ≤ 3b/10: E = `Lumen.GridStart.clean b 1 Z` (C4.97's event at depth one on [1/2, 199/200)) has
Lebesgue measure ≥ 3/800 (`volume_lower`), share ≥ 1/132 of the band (`first_fraction`), and for every real ξ and
N ≥ 3200b at least 1/200 of the grid points lie in it (`grid_fraction`); the same for Z ⊆ {0, …, b−1} with
10#Z ≥ 7b (`alphabet`). Each clean cell gives an interval of length > 1/(4b). Given C4.114, C4.113, C4.112, C4.106
(`proportions` and definitions), C4.103 (`good`, `wide`) and C4.97. This delivers claim 361.
(6) **C4.116 (364), the slow side: supporting slow units of one parent.** For q = 3/2 or 2/3, T ≥ 1,
(32T⁴)⁵ ≤ b ≤ B, B/8 ≤ A, A + n ≤ B, one mask 0 ≤ w_r ≤ 1 fixed first: there is E with 4T²·#E ≤ B such that for
every parent j ∉ E, every cut u ≤ v ≤ b, every z in the closed slow parent and a ∈ [2/3, 1] with q·z^(q−1) = 1/a:
Σ w_r·[unit r `Supports`] ≤ (p_a/a)Σ w_r + 12b/T + 128/5 (`slow_units`; `weighted` for one parent under `Regular`;
`forbidden` for w = 1_D: at most (p_a/a)#D + 12b/T + 128/5). Given C4.109 (`all_arcs`) and C4.112 (`signed_gap`,
`derivative`). This delivers claim 363.
(7) **C4.117 (366), the fast side and the subtraction as a comparison of two counts.** For D fixed first and the
same sizes: E with 4T²·#E ≤ B such that for j ∉ E, every cut with `Block`, every z with a = q·z^(q−1) ∈ [2/3, 1]:
#kept ≥ p_a(v − u − #D) − 12b/T − 64 (`allowed_lower`; `lower` weighted, one parent under `Regular`); `joint`:
T ≥ 60000, #D ≤ 3b/10, a second row: E, F with 2T²(#E + #F) ≤ B, and off them, for v − u ≥ b·d(a) − 2:
#kept − #bad ≥ 0.006b. Given C4.116, C4.112, C4.111, C4.109. This delivers claim 365.
(8) **C4.118 (368), the matching of the two lists.** On a covered cut (`Cover`): the slow label of a kept child
is its actual floor minus bQ, below b, strictly increasing; the floors on the selected spans (`floors`); the
injective charge of the rejected children into C4.116's `bad` over the whole slow row (`charge`);
#both ≥ #kept − #bad (`count`); with C4.117's `joint`: #both ≥ 0.006b off E, F for covered cuts with a common
reference point and v − u ≥ b·d(a) − 2 (`matched`). Given C4.117, C4.116, C4.114, C4.112. This delivers claim 367.
(9) **C4.119 (370), the same-pair repeats and the history, away from slope one.** On a covered cut with
K·slope ≤ K − 1 on the closed cut (`Away`): two repeats lie less than K apart, at most K repeats (`distance`,
`repeat_count`); #both ≤ #fresh + K + 2#H (`loss`); 1000(K + 2#H) ≤ b and #both ≥ 0.006b give #fresh ≥ 0.005b
(`local_count`); `survivors`: under `matched`'s hypotheses, the same E, F, for every K > 0 with
K(a + 16/B) ≤ K − 1 and every H with 1000(K + 2#H) ≤ b: #fresh ≥ 0.005b. Given C4.118. This delivers claim 369.
(10) **C4.120 (372), the cut of a long portion and the children as portions again.** `Portion q B P Q w`: a
subinterval of one fast unit P and one slow unit Q, slope in [2/3, 1] on the closed portion, fast length at least
d at the slope of its left end. `trim`/`bounds`/`cover`: for b ≥ 4 the inward-rounded cut [⌈b(lo − P)⌉, ⌊b(hi − P)⌋)
has v − u ≥ b·d(a) − 2, lies inside b·w and is a `Cover` (given bB ≥ 10000 and the row); `reference`: lo/B is a
common reference point; `descendant`, `nested`: each child of the cut is a `Descendant` (digits i, s_i < b,
distinct, outside D ∪ H; its selected span a `Portion` at scale bB with labels bP + i, bQ + s_i, inside b·w);
`branching`: under `survivors`' hypotheses, off E, F, for every portion with those labels, every K with
K(a + 16/B) ≤ K − 1 and every H with 1000(K + 2#H) ≤ b: at least 0.005b children, each a `Descendant`.
`from_inside` turns a selected portion of C4.114 into a `Portion`. Given C4.119 and C4.118. This delivers claim
371.

**Limits that must stand beside every sentence on them:**
(a) **C4.111 has no content at any reachable size**: 50b/K is below the trivial bound only from K between 59 and
88 (depending on the slopes and on z), b from about 10^34 to 6·10^36 (take the figures from the reports). The
slopes are an arbitrary monotone sequence, not tied in Lean to the curve's slope at the cells; the count is of the
raw phase test. **The rule of claim 353 on the mesh cost is met in Lean as 50b/K at each fixed K (of order b);
o(b) is on paper only** (K = ⌊(b/700²)^(1/16)⌋: below 227·b^(15/16)). The inner `moving`, `two_cuts`, `band_error`
were tested exactly on actual phases.
(b) **C4.112's `count` has no content at any reachable size** (from K ≥ 72 to 74, b about 2.6·10^35 to 4·10^35;
on the record's left piece about 10^43 to 10^46). `comparison` and `unit_bound` have content from b ≥ 320 and
were tested there (every unit of both slope windows at b = 490000; 667,245 actual units in exact arithmetic).
Level one, the fast coordinate only: not the slow-unit test (p_a/a), not the span above 1/2 or uniqueness, not
parents or levels ≥ 2.
(c) **C4.113 has no content below b about 9·10^40** (K = 160); more than 0.6b only from about 1.35·10^63; 0.615b
from 4.9·10^69. The Lean object is a **sum of two cardinalities**, not the size of a union of cells. Lower bound
at level one only. (The computed count at b = 10³ to 4·10⁶ is within 0.1 % of 0.6257b: an observation of the
referees, not a statement.)
(d) **C4.114's `clean_count` has no content below 4.9·10^69** (inherited). The local statements hold from
b ≥ 10000 and were tested there on every successful unit. The pool is the long cells inside whole fast units
(cells cut by the split or the outer ends dropped: narrower). Counts, not measure. The labels are taken at a
chosen witness; both referees find it unique.
(e) **C4.115 is depth one only.** It does NOT discharge the hypothesis of C4.106's `continuous_input`, which
needs the continuous bound at depth ⌈100/γ⌉ (above 80,000). Nothing is proved below 4.9·10^69 (a threshold of the
chain, not of the statement; the referees' exact minima at b = 8 to 20 and certified bound 0.0623 at b = 10³ to
10⁶ are observations). Referee B's own union-bound route (0.0623, threshold a few hundred) is a referee's sketch
with a numerical check: mention it once, as that, and not as a result.
(f) **C4.116 counts supporting complete slow units, not long children**: `Supports` is a relaxation; that a long
child gives a witness is on paper in C4.116 (C4.118 proves what it needs); at most one long child per slow unit
is not stated. No content at a reachable size: against the trivial Σw only from T = 55, b ≥ 2.15·10^42 (a = 1) to
T = 601, b about 1.3·10^63 (a = 2/3); `forbidden` against #D = 3b/10 from T = 182 to 2001. #E ≤ B/(4T²): of
order B at fixed T. One mask per E. Complete units only.
(g) **C4.117's `joint` compares two cardinalities and matches no children**; its two rows are unrelated in the
statement. `Block` and the length v − u ≥ b·d(a) − 2 are hypotheses. No content at a reachable size:
`allowed_lower` from T = 16, b ≥ 2^105 ≈ 4.06·10^31; `joint` from (32·60000⁴)⁵ ≈ 1.2268·10^103 (104 digits). The
exceptional parents number up to B/(2T²): order B at fixed T. T is C4.109's tolerance, not the record's depth.
(h) **C4.118's `matched` has no content below about 1.2268·10^103**; the covered cut, its length and the common
reference are hypotheses. The inner statements need bB ≥ 10000 only and were tested there in exact arithmetic.
(i) **C4.119 is away from slope one**: near t = 2/3 no admissible K exists and it says nothing (a band of width
about (4/3)(1000/b + 16/B)); the record's strip |t − 2/3| ≤ b^(−1/2) and its count of lost children are replaced
by the hypothesis, not proved (claim 373). `survivors` has no content below about 1.2268·10^103; the local
statements have content from b = 4000 and were tested with the exact predicate.
(j) **C4.120 is a local step**: one portion, outside exceptional rows that depend on D; `branching` has no
content below about 1.2268·10^103; the K-condition forces K ≥ 4 and excludes slopes within 1/K + 16/B of one.
(k) **In C4.116 to C4.120 the range of parents is B/8 ≤ A** (as in C4.107 to C4.109): the record's slow parent
⌊b^j/8⌋ lies below it when 8 does not divide b^j.
(l) **NOT in any of them:** the count of exceptional rows summed over the tree, the strip near the split (claim
373), `Block` near the split and at the ends of the band, the join of the first level to the local step, and the
induction of §2.4 through a fixed depth; hence the positive uniform start at depth T > 1 and the hypothesis of
C4.106's `continuous_input`; the one-step estimate on the wide window [1/2, 199/200) for alphabets with 7s of 10s
digits; hence the lower count, the count of heads, the assembly as a whole (C4.36 §8, C4.41), (b), (Q), Theorem
TZ, (X); an effective threshold at a reachable size; a reading by a person. Conjecture 4 is OPEN and nothing here
bears on it.

**Order of the entries in `EXPERIMENTS.md`** (newest first): C4.120, C4.119, …, C4.111, then C4.110.

**After this round.** Claimed: issue 373 (acknowledged by the coordinator on 2027-01-02; open; no pull request).
Under check: nothing. In work here: nothing. Pull requests 46 to 372 are checked and recorded; every claim up to
issue 371 was delivered and is closed.

## The ten entries (each above the one before; the form of C4.106 to C4.110)

For each entry give, in the form of the last entries: **Source** (the pull request, its folder, NOTES.md, the Lean
modules by name, check.py and reproduce.sh read and not run; merged 2027-01-02; the claim issue, closed as
delivered); **Statement** (from the compile report's section on that pull request: the definitions and the end
statements in full as Lean prints them, the other theorems in ordinary mathematics; the counts
17/23/21/21/17/26/14/17/11/12 theorems and 10/13/11/17/4/15/8/6/4/7 definitions and structures for
354/356/358/360/362/364/366/368/370/372; 6/6/6/6/6/7/6/5/5/5 modules; axioms: exactly the three standard ones on
all 179); **What it stands beside** (both referees); **Level**; **Points for the record** (from the reports; take
each figure from the report that has it); **Must not state**; **Rule slips** (log line only: as the last section
of each report states them). What follows names, per entry, what must be there. Keep each entry to the length of
C4.107 to C4.110; the figures are in the reports, which are published with this round.

### C4.111 (pull request 354, `contrib/lumen/moving-thresholds/`, namespace `Lumen.Moving`; claim 353)

- **Heading:** Conjecture 4, the count of first-level phases against thresholds that move monotonically with the
  slope (C4.38 §2.1 and §2.2), within 50b/K for b ≥ (700K⁸)², in Lean, given C4.110; an arbitrary monotone slope
  sequence; no content below b of about 10^34.
- **Stands beside:** C4.38 §2.1 (the two phase conditions u ≤ 1 − ad, u ≥ 1 − a(1 − d)) and the sentence of §2.2
  on the count; the rules of claim 353 (limit (a), the mesh rule).
- **Points:** (i) `Trend`, `Slopes`, `accept`, `rate`, `depth`, `Fixed` as Lean prints them; `stable` is stated
  for |z| ≤ 1/10 (the notes: 0 ≤ z); (ii) `moving` is generic under `Fixed`; C4.110's `first_level` enters in
  `fixed_grid` (any T) and T = K² in `first_count`; (iii) 50 = 2(2·12 + 1); both referees' own constants (25b/K;
  (37/3)b/K + 12b/K²); (iv) limit (a) with the sizes of both reports; (v) the tests of the inner statements
  (referee A: 34,320 exhaustive and 400 random cases, the end statement at b = 490000, K = 1; referee B: 5,760 and
  10,532 instances at b = 500 to 4000); (vi) mutants (monotonicity dropped; the strict second sign; |z| ≤ 11/100
  and 3/25; the slope ranges; half the sandwich width: fail; room: [40/69, 20/19]; not decided: n/(2K), K·E, 49);
  (vii) the controls of `check.py` reproduced; (viii) dependence and what falls.
- **Must not state:** long cells, the integral, forbidden digits; o(b) as a Lean theorem; content at a reachable
  size.

### C4.112 (pull request 356, `contrib/lumen/curved-units/`, namespace `Lumen.CurvedUnits`; claim 355)

- **Heading:** Conjecture 4, the long cells of C4.38 §2.1 at level one on the actual power graphs: the long-cell
  indicator between the phase tests at ∓2ε with ε = 16/b, and the count of units with a long cell within
  50b/K + 64 of Σp(a), in Lean, given C4.111; level one, the fast coordinate only; the count has no content below
  b of about 2.6·10^35.
- **Stands beside:** C4.38 §2.1 (the definition of a long cell with the cutoff at its left endpoint; the phase
  condition; "up to a vanishing enlargement or shrinkage") and the count sentence of §2.2 before the integral.
- **Points:** (i) `Model`, `Long`, `hit`, `Piece`, `Cell` as Lean prints them; at most one long cell per unit
  (d ≥ 61/100); (ii) the constants have room (2ε could be (29/20)ε, adversarial family 1.4407, factor 1 fails;
  16/b could be 32/(9b); 64 could be 56); ε ≤ 1/20 is not needed for truth; (iii) `Piece` asks A + n ≤ b (C4.111's
  window A + (n − 1) ≤ b); (iv) limit (b) with the tests of both reports; (v) mutants (margin ε; closed cell;
  strict end condition; end condition dropped; slope floor 2/5; drift 3/b: fail exactly); (vi) the controls
  reproduced (13,988 quadratic cases, 318 differences, the failed shortcut); (vii) dependence: C4.111's `stable`
  for `count`; by name also C4.107 (`domain`, `pos`, `powers`, `slope_ratio`, `ord1`), C4.110 (`Window`, `sample`),
  C4.72 (`point`); without C4.111, `comparison`, `model`, `unit_bound` stand.
- **Must not state:** the slow-unit test, span or uniqueness of indices, parents, levels ≥ 2, the integral;
  content of `count` at a reachable size.

### C4.113 (pull request 358, `contrib/lumen/first-mass/`, namespace `Lumen.FirstMass`; claim 357)

- **Heading:** Conjecture 4, the first-level count of long cells of C4.38 §2.2 against the record's integral on
  the two pieces: #first + #second ≥ 0.6257024b − 100b/K − 146, and ≥ 0.615b from b ≥ 4.9·10^69, in Lean, given
  C4.112; a sum of two cardinalities; no content below b of about 9·10^40.
- **Stands beside:** C4.38 §2.2, the sentence "the number of long cells divided by b tends to ∫F′p_a" with its
  value (the record's own bound 0.6080380), both pieces, with the rounding to whole units.
- **Points:** (i) `Band`, `Inward`, `successful`, `first`, `second`, `threshold` as Lean prints them; real b;
  (ii) the coefficient 337879303/540000000 = 1543/10800 + 260729303/540000000, recomputed; (iii) 146 =
  2(64 + 7 + 2), loose (about 132 to 143 would do; telescoping actual ≤ 0.17 against 16; rounding 39/25 against
  2); (iv) limit (c) with the sizes; (v) the slope is exactly 1 on both sides of the split (ranges [3/4, 1] and
  [400/597, 1]); (vi) mutants (increment without 16/b; telescope with 0; ends with 7/5; `Band` without its gap;
  `rounded` at b ≥ 9 or 4; bands across the split; outward rounding: fail; `Band`'s `lo`, `hi` redundant; 0.616
  not decided); (vii) the rounding tests and the controls reproduced (1968 spans, 29, 1939, 1.120427); (viii)
  dependence and what falls.
- **Must not state:** a count of distinct cells across the split; forbidden digits, uniqueness, repeats; content
  at a reachable size.

### C4.114 (pull request 360, `contrib/lumen/first-clean/`, namespace `Lumen.FirstClean`; claim 359)

- **Heading:** Conjecture 4, the first level of C4.38 §2.2 with the forbidden digits: on the pool of long cells
  the two digits are distinct with injective labels across the split, a mask D costs at most 2#D, and at least
  0.015b clean long cells remain when #D ≤ 3b/10 and b ≥ 4.9·10^69, in Lean, given C4.113 and C4.112; no content
  of the count below that size.
- **Stands beside:** C4.38 §2.1 ("its span in each power exceeds 1/2", "two long cells cannot use the same whole
  grid index of either power") and §2.2's last sentences (the loss 2·(3b/10), no same-pair repeat, "at least
  0.007b long clean cells": here 0.015b).
- **Points:** (i) `pool`, `clean`, `Good`, `Fits`, `Inside`, `portion` as Lean prints them; (ii) no difference
  between the notes, the Lean text and the assignment's reading (both referees); (iii) the loss 2#D is attained
  (D = {2503} at b = 10000); `slow_width`: margin 7/3750 at b = 10000, the proof needs b > 7200, the abstract
  statement's exact threshold b ≈ 5875.6; (iv) limit (d) with the tests (every successful unit at the sizes of
  both reports; the local statements on actual units for every b from 20 to 1200; the exact least #clean about
  0.066b, an observation); for non-integral b "below b" means ≤ ⌈b⌉ − 1; (v) mutants (weak width; top bound
  dropped; 2#D − 1 or #D; `slow_width` at b = 5000 or 1000; labels at the unit's left end; `digits` at b = 3:
  fail; 0.016 not decided); (vi) the controls reproduced (30 identities, 355 portions, 2048 masks); (vii)
  dependence and what falls.
- **Must not state:** measure (C4.115); levels ≥ 2; content of `clean_count` below 4.9·10^69.

### C4.115 (pull request 362, `contrib/lumen/first-volume/`, namespace `Lumen.FirstVolume`; claim 361)

- **Heading:** Conjecture 4, the positive start of C4.38 §2 at depth one in continuous measure: for alphabets
  omitting at most 3b/10 letters the depth-one event of C4.97 has measure at least 3/800 (1/132 of the band) and
  at least 1/200 of every shifted grid with N ≥ 3200b, from b ≥ 4.9·10^69, in Lean, given C4.114 and C4.106;
  depth one only: not the input of C4.106.
- **Stands beside:** C4.38 §2, first paragraph, at T = 1; C4.106's `fraction` and `proportions`; C4.97's event.
- **Points:** (i) `Point`, `interval`, `omitted` as Lean prints them; E is `Lumen.GridStart.clean b 1 Z` by
  definition, letters ⌊bx⌋; (ii) the chain 0.015b × 1/(4b) = 3/800, /(99/200) = 1/132, − 1/400 = 67/13200 >
  1/200; (iii) the length: the claim's rule names 1/(6b), the contribution proves 1/(4b), strict, about 2 % room
  (referee B's model: 0.2551/b); (iv) limit (e) in full; `start` of C4.106 at T = 1 would follow (1/264,
  N ≥ 2112b) and is not stated; (v) mutants (omission bound 0.717b: E empty, at b = 4.9·10^69 itself; `alphabet`
  without Z ⊆ {0, …, b−1}; N ≥ 5 or N ≥ b/2; 3/800 raised to 18/100; length 1/(3.97b); closed right end; half
  width 1/4: fail; room: 1/200 to 1/132; not decided: N ≥ 3000b, 1/197); (vi) the controls reproduced (822,124
  grid points, 15 ties, 84 checks over 21 grids, least share 0.2522); referee B tested a model of the cells, not
  the Lean pool (its offset is a choice); (vii) dependence: C4.114 (`clean_count`, `good`, `bounds`, `separate`,
  `allowed`, `constant_digit`, `large`), C4.113, C4.112, C4.106 (`band`, `in_band`, `clean`, `finite_volume`,
  `fraction`, `proportions`; not `start`, not `continuous_input`), C4.103 (`good`, `wide`), C4.97; (viii) the
  compile: built in the folder of C4.103 to C4.106 with C4.41's compiled closure on the search path read only, as
  at C4.106 (one of those modules is not in the working copy and is not quoted).
- **Must not state:** a start at any T > 1; that `continuous_input` of C4.106 is discharged or that its
  hypothesis holds; §2.3, §2.4; anything below 4.9·10^69 as proved.

### C4.116 (pull request 364, `contrib/lumen/slow-children/`, namespace `Lumen.SlowChildren`; claim 363)

- **Heading:** Conjecture 4, the slow-side count of C4.38 §2.4 for one parent: for one fixed mask and all
  parents outside a set of at most B/(4T²), the weighted number of complete slow units that support a long
  portion is at most (p_a/a)·weight + 12b/T + 128/5, in Lean, given C4.109 and C4.112; supporting units, not long
  children; no content below b of about 2.15·10^42.
- **Stands beside:** C4.38 §2.1 ("Conversely in a full slow unit …", total p_a/a, in the necessary direction),
  §2.3 ("the same statement holds in slow units", through C4.109) and §2.4 ("counting instead from the slow side,
  at most (3b/10)p_a/a + o(b) have a forbidden slow digit").
- **Points:** (i) `Supports`, `Regular`, `Row`, `Control`, `bad`, `mask` as Lean prints them; the quantifier
  order (mask; then E; then parent, cut, z, a); (ii) the two-branch phase test, margins 3ε/10 and 13ε/10, the arc
  p_a/a + 8ε/5, ε = 16/B, 128/5 = (8/5)·16; 8/5 sharp for the abstract control, 16 loose (32/9); (iii) the
  reference at any z of the closed slow parent (wider); for q = 3/2 empty on parents with z < 4/9; `weighted` has
  no hypothesis T ≥ 1; (iv) limit (f) in full with the sizes (the assignment's 6.4·10^29 understates it); (v) the
  tests (line tests with the 102 ties; referee A's 16,467 supported units on ten real parents; referee B's
  191,320 slow units and the comparison with the record's cells on 65,662 slow units, 24,457 disagreements with
  the other power); (vi) mutants (drift margin dropped; closed arc, strict edges; later-cell branch dropped;
  13/10 to 12/10; 3/10 to 2/10; ε ≤ 1/50; slopes to 8/5; drift 16 to 3: fail; room: 2/3 ≤ a or a ≤ 1 dropped;
  not decided: 127/5, 8/5 in the end statement); (vii) the controls reproduced; (viii) dependence: C4.109
  (`all_arcs`, `Arc`, `Grid`, `value`), C4.112 (`signed_gap`, `derivative`, definitions; not `Long`, `Piece`,
  `count`), C4.111 (`depth`, `rate`), C4.107 (`domain`, `pos`); what falls without each.
- **Must not state:** a count of long children; the partial units; several masks or both orders at once; §2.4;
  content at a reachable size.

### C4.117 (pull request 366, `contrib/lumen/fast-children/`, namespace `Lumen.FastChildren`; claim 365)

- **Heading:** Conjecture 4, the fast-side count of C4.38 §2.4 for one parent and the subtraction as a
  comparison of two counts: outside exceptional parents the long children with allowed fast digit number at
  least p_a(v − u − #D) − 12b/T − 64, and exceed the slow-side count of C4.116 by 0.006b when T ≥ 60000 and
  #D ≤ 3b/10, in Lean, given C4.116, C4.112, C4.111 and C4.109; two cardinalities compared, no matching; no
  content below b of about 4.06·10^31, for the comparison 1.2268·10^103.
- **Stands beside:** C4.38 §2.4, first paragraph (the count of long children, those with a forbidden fast digit,
  "subtraction leaves at least b·p_a/100 + o(b)").
- **Points:** (i) `Block`, `kept`, `permit`, `success`, `gains` as Lean prints them; the quantifier order (D;
  then E, F; then parents, cuts, z, y, a); (ii) `lower` is for one parent under `Regular`; the second row of
  `joint` needs only the row conditions (no `Block`; its power may equal q); C4.117 uses C4.116's `forbidden`;
  (iii) the subtraction: worst a = 2/3, margin b/7500 − 6818/75, nonnegative from b = 681,800; T ≥ 45001 would
  do; δ < 1/12250; (iv) limit (g) in full; (v) the tests (referee A: every accepted unit certified `Long`, 3,769
  and 40,569, 12 exact ties; referee B: 121,600 units, 364,800 pairs at 60 digits); (vi) mutants (the phase test
  without its 2ε margin, with the other sign; 0.0062; #D ≤ 0.3001b; v − u ≥ b(d − 1/4000); a ≥ 3/5; ε ≤ 1/10;
  the full slow charge (1/1875); a mask chosen after the parent: fail; not decided: 64 to 63, 3T²); (vii) referee
  B's measured #kept − #bad on 28 matched pairs (two resonant parents with a > 0.9997 negative: they must lie in
  E), as information; (viii) the controls reproduced; (ix) dependence and what falls.
- **Must not state:** a count of surviving children or any matching; the number of complete units in a long
  parent; repeats; the induction; an exceptional set of size o(B) at fixed T; content at a reachable size.

### C4.118 (pull request 368, `contrib/lumen/child-match/`, namespace `Lumen.ChildMatch`; claim 367)

- **Heading:** Conjecture 4, the matching of the fast and slow lists in C4.38 §2.4: on a covered cut the slow
  labels of the kept children are the actual floors, strictly increasing, the rejected ones inject into the
  supporting forbidden units of the whole slow row, and at least 0.006b children have both digits allowed off
  the exceptional rows, in Lean, given C4.117, C4.116, C4.114 and C4.112; the covered cut and its length are
  hypotheses; no content of the count below b of about 1.2268·10^103.
- **Stands beside:** C4.38 §2.4 ("counting instead from the slow side …", "subtraction leaves …", the partial
  units) and §2.1's uniqueness of grid indices, for the children of one cut in the slow coordinate.
- **Points:** (i) `Cover`, `label`, `both`, `rejected` as Lean prints them (the slow heights of the child units
  inside the slow parent unit Q); (ii) the whole slow row in `charge` is wider and is the right form (restricted
  to inner slow units it fails: the counts of both reports); (iii) `floors` on the two spans separately, for
  `both` only; at most one witness per unit in every test, so the choice is immaterial; (iv) limit (h) with the
  tests (referee A: 3,300 covered rows, 81,504 kept, 29,700 checks; referee B: 1,830 instances, 41,525 kept,
  10,074 rejected; 107 of 107 cuts meet the non-size hypotheses of `matched`); (v) mutants (`Cover` without
  `low` (the colliding labels) or `high`; power not inverted; scale B; all long children for kept; weak half
  width and closed floor containment on abstract spans; depth + 1/100: fail; room: clipped support, depth(H));
  (vi) 0.006b from b ≥ 687,000 in C4.117's arithmetic; the record's asymptotic 49b/7500; (vii) the controls
  reproduced (4,938; 18,781; 18; 1,680; 8,758; 69 and 241); (viii) dependence and what falls.
- **Must not state:** the same-pair repeat, the reuse of earlier digits, the construction of the cut, the count
  of exceptional parents over the tree, the induction, a measure statement; content of `matched` at a reachable
  size.

### C4.119 (pull request 370, `contrib/lumen/child-repeats/`, namespace `Lumen.ChildRepeats`; claim 369)

- **Heading:** Conjecture 4, the same-pair repeats and the reuse of earlier digits among the children of one
  covered cut of C4.38 §2.4, away from slope one: at most K repeats when K·slope ≤ K − 1 on the cut, a history H
  costs at most 2#H, and at least 0.005b fresh children remain off the exceptional rows, in Lean, given C4.118;
  not the strip near the split; no content of the count below b of about 1.2268·10^103.
- **Stands beside:** C4.38 §2.4, second paragraph ("at most 4j more long children reuse a previous digit", the
  within-pair sentences, "this leaves at least 0.005b clean long children").
- **Points:** (i) `Away`, `cut`, `repeats`, `fresh` as Lean prints them; the quantifier order of `survivors`
  (E, F before cut, z, a, K, H); (ii) exactly K, where the claim says K + O(1); sharp for the half-width facts
  (the line control reaches 32 at K = 32); on actual portions at most 0.83K seen; referee B's own K(2 − 2δ);
  (iii) `survivors` asks K(a + 16/B) ≤ K − 1 at the reference slope (`away_of_anchor`); K ≥ 4 forced; the notes'
  strict sign where Lean proves the weak one; (iv) 2#H for any finite H (the record's 4j at #H = 2j); (v) limit
  (i) in full with the tests of both reports; §2.2's first-level sentence is C4.114's `digits`, not here; (vi)
  mutants (`Away` dropped; whole-unit starts; the slow or the fast half width dropped; #H for 2#H;
  `away_of_anchor` without 16/B: fail; room: K − 1 on the actual objects; not decided: `Away` at one end only);
  (vii) the controls reproduced (400; 225 and 1,044; 5,076); (viii) dependence and what falls.
- **Must not state:** that the within-pair repeats of §2.4 are handled in full; the strip, its parent count or
  the O(√b) bound; the cuts; the induction; content of `survivors` at a reachable size.

### C4.120 (pull request 372, `contrib/lumen/long-portions/`, namespace `Lumen.LongPortions`; claim 371)

- **Heading:** Conjecture 4, the local step of C4.38 §2.4 for one long portion: its inward-rounded cut of child
  units is covered with length at least b·d(a) − 2, and off the exceptional rows it holds at least 0.005b
  children with two new distinct digits, each again a long portion at the next scale inside its parent, in Lean,
  given C4.119 and C4.118; a local step away from slope one: no induction, no count of exceptional rows over the
  tree; no content below b of about 1.2268·10^103.
- **Stands beside:** C4.38 §2.4 ("there are bℓ + O(1) complete fast units", "the at most two partial units at
  the parent ends cost only O(1)", the local form of "at least 0.005b clean long children of each nonexceptional
  clean long parent") and §2.1's last sentence (a slope at one point of the parent).
- **Points:** (i) `Portion`, `Trim`, `Descendant`, `children`, `localSlope`, `beginAt`, `endAt` as Lean prints
  them; the quantifier order of `branching` (D and the rows; E, F; then j, k, the portion, K, H); (ii) `Portion`
  is any subinterval of one fast and one slow unit with fast length ≥ d at its own left end: wider than the
  record's maximal cell; the slope band on the whole closed portion; (iii) the rounding loss is below 2, and 0
  at integral ends; b ≥ 4 has room (true from b ≥ 2); (iv) the K-condition against the record's strip (K about
  √b matches |t − 2/3| ≤ b^(−1/2)); (v) `from_inside` turns C4.114's selected portion into a `Portion` and is
  used by `descendant`; (vi) limit (j) with the tests of both reports (referee A: 2,660 portions on nine scale pairs, every unit
  of every cut, 14,594 child units; referee B: 3,900 portions, 925 endpoint ties, 9,183 witnesses at 80 digits);
  K ≥ 4 is forced and stated nowhere; (vii) the mutants and the controls of both reports (check.py: 77, 123, 35,
  8, 192, 252; −1 in place of −2 fails on 711 portions; b = 1 fails, b = 2 and 3 hold); the notes' control on
  outward rounding tests only the fast ends, where it fails by construction (the slow cover fails on 5 of the
  192); (viii) dependence and what falls (without C4.119's `survivors` only `branching` falls).
- **Must not state:** the induction of §2.4 or "≫ b^T clean long cells at depth T"; a count of exceptional rows
  over the tree; a measure statement at depth above one; anything within 1/K + 16/B of slope one; the join to the
  first level; content at a reachable size.

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.38**: of its §2, in Lean now: the first level (§2.1's phase conditions and long cells, C4.111 and
  C4.112; §2.2's count and forbidden digits with explicit constants, C4.113 and C4.114), the start at depth one
  in continuous measure (C4.115), and of §2.4 the local step for the children of one long portion outside
  exceptional rows and away from slope one (C4.116 to C4.120); not in Lean: the count of exceptional parents over
  the tree, the strip near the split (claim 373) and the induction, so the start at depth T > 1 stays written
  only.
- At **C4.41**: the continuous lower bound that C4.106 puts in place of the start on the grid is in Lean at
  depth one only (C4.115); at the depth the assembly needs it is open.
- At **C4.106**: its continuous lower bound holds in Lean at T = 1 (1/132, b ≥ 4.9·10^69: C4.115);
  `continuous_input` needs it at depth ⌈100/γ⌉ and stays conditional.
- At **C4.97**: its event at depth one has measure at least 3/800 for alphabets omitting at most 3b/10 letters,
  b ≥ 4.9·10^69 (C4.115).
- At **C4.109**: its `all_arcs` carries the slow-side and fast-side counts of one parent (C4.116, C4.117) and
  through them C4.118 to C4.120.
- At **C4.110**: its `first_level` carries C4.111 and through it C4.112 to C4.115.
- At **C4.107**: its `domain`, `powers` and `slope_ratio` carry C4.112's model of the power units.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at about 05:53 UTC on 2027-01-02: read it fresh): the stamp;
  **1(e)** becomes "Claimed: issue 373 (for the positive start of C4.38 §2: a uniform gap of the slow slope below
  1 along the tree of its §2.4, by a trim of the first level around the split at t = 2/3). Under check: nothing.
  In work here: nothing." (the sentence "Under check: pull requests 354 … closed as delivered." goes); "Pull
  requests 46 to 372 are checked and recorded"; "every claim up to issue 371 was delivered and is closed". The
  list of contributed results gets ten bullets in the form of the last ones (C4.111:
  `contrib/lumen/moving-thresholds/`; C4.112: `curved-units/`; C4.113: `first-mass/`; C4.114: `first-clean/`;
  C4.115: `first-volume/`; C4.116: `slow-children/`; C4.117: `fast-children/`; C4.118: `child-match/`; C4.119:
  `child-repeats/`; C4.120: `long-portions/`), each with its dependence, its limits from (a) to (l) above and
  "conjecture 4 is decided by nothing here"; keep each bullet to the length of the bullets of C4.107 to C4.110.
  **Target B, in place** (its length as now, at most ten lines more): "four finite steps towards the written
  positive start of C4.38 §2 (C4.107 to C4.110)" becomes "fourteen finite steps towards the written positive
  start of C4.38 §2 (C4.107 to C4.120, the start at depth one among them)" in every place the count stands
  (lines 289, 798, 899 and 1311 at the time of this note, in both spellings; the thirty-one entries on C4.37,
  the four conditional steps and the twenty-two steps of C4.36 are unchanged). In the step on the assembly
  (lines 851 to 858 at the time of this note), in place of the present text from "(ii) The positive uniform
  start" to "the induction of §2.4 through a fixed depth**": (ii) The positive uniform start in continuous
  measure (C4.38 §2, written only beyond depth one): in Lean, the first sentence of its §2.2 (C4.110), a finite
  form of the weighted sentence of its §2.3 for the parents of one scale and one fixed mask (C4.109, given C4.108
  and C4.107), the first level with the thresholds that move with the slope, the count of long cells, the
  forbidden digits and the unique labels (C4.111 to C4.114), the start at depth one (C4.115: at least 1/132 of
  the band, from b ≥ 4.9·10^69), and the local step of §2.4 for the children of one long portion outside
  exceptional rows and away from slope one (C4.116 to C4.120: at least 0.005b clean long children that are again
  long portions, from b ≥ 1.2268·10^103), none with content at a reachable size; claimed, the slope gap along
  the tree near the split at t = 2/3 (issue 373); unclaimed: the count of exceptional parents over the tree, the
  join of the first level to the local step, and the induction of §2.4 through a fixed depth, which together
  would give the start at depth T > 1 that C4.106 assumes**. The rest of target B stays. Targets A, B and C stay
  at the top of section 2, in that order. Search for every other sentence that says the moving thresholds, the
  count of long cells, the forbidden digits, the same-pair repeat, a start at depth one, the local steps of §2.4,
  pull requests 354 to 372 or the claims 353 to 371 are open, claimed, offered, under check or not recorded, and
  make it true in place, with the limits; in the bullets of C4.106, C4.109 and C4.110 make true in place what
  says nothing builds on them or that §2.1, the rest of §2.2 or the passage to §2.4 is not in Lean at all (say
  what now is, and what is not: the count of exceptional parents over the tree, the strip, the induction).
- `PUBLIC/README.md`: the conjecture-4 section, in the places that count what is in Lean: "four finite steps
  towards the written positive start of C4.38 §2, C4.107 to C4.110" becomes "fourteen finite steps towards the
  written positive start of C4.38 §2, C4.107 to C4.120, the start at depth one among them"; nothing is added to a
  parenthesis unless a clause there is made false by this round (then fix it in place, clauses only); "Last
  update" by `date -u`; row 4 of the 12-line table unchanged unless a clause in it is made false; 12/12 after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: in `EXCLUDE_PREFIXES` remove the comment line that begins "# batch of 2027-01-02 (pull
  requests 354 to 372)" and the two lines of entries under it (`"contrib-checks/pr354/"` …
  `"contrib-checks/pr372/",` and `"contrib-checks/compile-2027-01-02/",`); add the IDs C4.111 to C4.120. Nothing
  else.
- LEDGER (`| DAN12 |` row: last clause true: issue 373 claimed and open; nothing under check, nothing in work
  here; of target B, four conditional steps of the assembly of C4.41 §5 (C4.103 to C4.106) and fourteen finite
  steps towards the written start of C4.38 §2 (C4.107 to C4.120), with the start at depth one (C4.115) and the
  local step of §2.4 (C4.116 to C4.120); open: the one-step estimate on the wide window, and of the start the
  count of exceptional parents over the tree, the strip near the split and the induction), JOURNAL (one bullet,
  dated and timed by `date -u`, under the head entry "2027-01-02: daily cycle 54", after the bullets already
  there; no new head entry), the document of record.

## Slips of the coordinator's assignment (log line; one clause in the JOURNAL bullet)

`ASSIGNMENTS-2027-01-02.md`: says of 358 that at the split the slope is 1 on one side and 2/3 on the other (it is
exactly 1 on both sides); says `moving` of 354 uses `first_level` (it is generic under `Fixed`; `first_level`
enters in `fixed_grid`, T = K² in `first_count`); expects of 362 the length 1/(6b) (1/(4b) is proved), the use of
`unique_labels` (it is `separate`) and of C4.106's `start` or `continuous_input` (only `proportions` and the
definitions), and gives t³ the range [1/4, 1) (it is [1/8, 0.985)); names only 354 as outside import of 356 (it
also uses C4.107, C4.110 and C4.72 by name); gives the content of 364 as from 6.4·10^29 (that is C4.109's; here
from 2.15·10^42) and of 366's `allowed_lower` the same (from 4.06·10^31); reads `lower` of 366 as "outside an
exceptional set" (one parent under `Regular`) and leaves out `Block`, the free reference point and the second
row's own power; reads `Cover` of 368 as "inside the slow parent cell" (the slow parent unit Q); says `survivors`
of 370 assumes `Away` (it assumes K(a + 16/B) ≤ K − 1) and repeats the claim's K + O(1) (exactly K); places
`from_inside` of 372 with the cover (it serves `descendant`); says the `reproduce.sh` files from 362 on
regenerate the extracted statement file (only 362's does). Slips of the notes, none in the Lean: 354's `stable`
is written for 0 ≤ z (Lean: |z| ≤ 1/10); 362's "84 combinations" are 84 checks over 21 grids; 370's strict sign
where Lean proves the weak one and the claim's K + O(1); 372's control on outward rounding is a tautology on the
fast ends (the slow cover fails on 5 of the 192), and its list of what `cover` needs leaves out the row's power
and 0 < b. The compile agent could not write its report file (the
write was declined to it); the coordinator recorded the file from its returned text and says so on line 3 of the
report. Rule slips of the referees: as each report's last section states them. None touches the contributions.
The assignment file is published as it is and is not edited further.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name; no name of another project and no name of a hold file other
  than the compile's own.
- Level words for the ten entries: "proved in Lean, contributed, compiled here unmodified; statements audited
  twice against the recorded text". Every sentence that gives a bound of an end statement of C4.111 to C4.120
  says it has no content at a reachable size (with the size). C4.115 is "the start at depth one", never "the
  positive start" alone; every sentence on it says "depth one only" or that it is not the input of C4.106.
  C4.116 counts "supporting slow units", never "long children". C4.117's `joint` is "a comparison of two counts"
  (no matching). C4.119 is "away from slope one" (or "under `Away`"). C4.120 is "a local step". No sentence says
  that the positive start at depth T > 1, the induction of §2.4, the count of exceptional parents over the tree,
  the strip near the split, the one-step estimate on the wide window, the lower count, the count of heads, the
  assembly, Theorem TZ, (X), (b) or (Q) is in Lean or follows. Of a changed statement at small sizes say "fails"
  or "is false at", with the sizes; do not use the words "refuted" or "disproved" anywhere in a status file (in
  the record say "not decided" of a mutant that was not decided). Conjecture 4 is OPEN; for C4.55 only "on paper,
  conditional, asymptotic, read here only".
- Lean's letters, once in each entry, from the compile report and the reports (`Trend`, `Slopes`, `accept`,
  `rate`, `depth`, `Fixed`; `Model`, `Long`, `hit`, `Piece`, `Cell`; `Band`, `Inward`, `successful`, `first`,
  `second`, `threshold`; `pool`, `clean`, `Good`, `Fits`, `Inside`; `Point`, `interval`, `omitted`; `Supports`,
  `Regular`, `Row`, `bad`; `Block`, `kept`, `permit`; `Cover`, `label`, `both`, `rejected`; `Away`, `repeats`,
  `fresh`; `Portion`, `Trim`, `Descendant`, `children`).
- Before-copies in the folder `RECORDER-SCRATCH/before-2027-01-02/` with the suffix `.r191`; your log appended
  to `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
