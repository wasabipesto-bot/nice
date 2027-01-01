# Clerk note 185 (2027-01-01, after round 184): pull requests 314, 316, 318, 320 and 322 checked (entries C4.92 to C4.96); a chain of five contributed Lean statements that carries the sampled route of C4.37 §3 through display (5) in a corner-mean form and §4 down to its one-step recursion on the digit words; (1), the stable form, the thresholds, display (6) as an integral and two identifications with the record's own objects are not in Lean, and the last two links are weaker than the trivial bound for every base below 2^2000

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2027-01-01). Sources (read them whole before writing):
`contrib-checks/pr314/CHECK-A.md` (249 lines), `CHECK-B.md` (235); `contrib-checks/pr316/CHECK-A.md` (240),
`CHECK-B.md` (217); `contrib-checks/pr318/CHECK-A.md` (226), `CHECK-B.md` (237); `contrib-checks/pr320/CHECK-A.md`
(214), `CHECK-B.md` (227); `contrib-checks/pr322/CHECK-A.md` (202), `CHECK-B.md` (239);
`contrib-checks/compile-2027-01-01/REPORT.md` (231 lines; recorded by the coordinator from the compile agent's
returned text, with a note on its line 3); `contrib-checks/ASSIGNMENTS-2027-01-01.md`; the contributions
`contrib/lumen/translated-test/`, `sample-shift/`, `paired-replacement/`, `clean-redraw/` and `clean-step/` in the
public working copy (read only); the entries C4.37, C4.41, C4.46, C4.76, C4.78, C4.80, C4.81, C4.82, C4.85 and
C4.87 to C4.91; `contrib/lumen/paired-heads/TRANSFER.md` §1, §3 and §4 whole (C4.37's text). The findings are
posted on the five pull requests (2027-01-01). Where this note and a report differ, follow the report and say so
in your hand-back. Round 184 (C4.90, C4.91) is published; the public repository is at `6c26a59a`;
`PUBLIC/OPEN.md` and `PUBLIC/publish.py` were edited by the coordinator at 05:54 UTC on 2027-01-01 (1(e), target B
step (3), the exclusion lines of batch 19): read them fresh. `JOURNAL.md` has a head entry "2027-01-01: daily
cycle 53" with one bullet of the coordinator.

**The entry numbers.** In the order of the pull requests: 314 is C4.92, 316 is C4.93, 318 is C4.94, 320 is C4.95,
322 is C4.96. (Referee A of 322 writes "C4.92" above its sentence for 322: that label is its guess; the entry for
322 is C4.96.)

**What is new in kind.** Five entries that form ONE chain; each later link takes the earlier ones as given, and
the referees of each took the earlier statements as given and did not referee them again.
(1) **C4.92 (314), the record's scales and the assembly of the sampled form.** At the parameters of C4.37 §1 and §3
with the record's H = ⌊b^(−γi)/β⌋, β = b^(i−m)/N: H ≥ 1 and Hβ ≤ b^(−γi); every hypothesis of C4.91's `saving` at
a = b^(−3γi) for every frequency with b^(m/3) < |k|∞ ≤ D and of C4.90's `on_sample`; hence, for the prepared
polynomial of C4.88's difference test, Σ_k|a_k|²ρ_k ≤ (16π² + 833)·b^(−3γi), E_j|A(t_j, Z_j)|² ≤
(16π² + 1024π + 837)·b^(−3γi), and the same bound for |E_j U(t_j)A(t_j, Z_j)|² for every U bounded by one on the
sample. This delivers claim 313 (the join of C4.88 with C4.90 and the hypotheses of C4.91 at the record's
parameters, both on paper until now, are in Lean).
(2) **C4.93 (316), the translation of the sample** (third paragraph of §3, finite form): for any trigonometric
polynomial F of degree at most D with |F| ≤ 2 and the ASSUMED ℓ¹-Lipschitz bound 8πD, H ≥ 1 with H/N ≤ 1/4 and
RH/N ≤ ε, and U bounded by one at the realized floor pairs: the sample means of U·F(Z) and of U·A(t, Z) differ by
at most 4H/#W + 40πDR(H/N)² + 4p (`compare`); at the record's parameters by at most (32 + 40π + 36π²)·b^(−γi)
(`translation`, with C4.82's `coarse`).
(3) **C4.94 (318), display (5) in a corner-mean form:** the sample mean of U(k)·(φ(z) − the equal-weight mean of
φ at the b² lower-left child corners of the parent of z) is at most C₀·b^(−γi/2) in modulus, C₀ = 96 + 40π + 72π²
+ √(16π² + 1024π + 837) ∈ [997.174410, 997.174411], for every φ bounded by one and constant on the squares of
side b^(−m) and every U bounded by one on the realized pairs (`paired`), given C4.88, C4.92 and C4.93.
(4) **C4.95 (320), the transfer to the joint clean indicator** (§4 from (5) up to, not including, the count of
extensions): for any finite alphabet, forbidden set and decoders of the prefix floors and of the b^(−m) address
into words of lengths n and l, the sample mean of the observed clean indicator minus the b^(−2)-mean over the b²
children of the same parent is at most 2^(n+l)·C₀·b^(−γi/2) (`redraw`), and 4^i·C₀·b^(−γi/2) when n + l = 2i
(`paired`), given C4.94 and the separation statements of C4.46.
(5) **C4.96 (322), the one-step recursion of §4 on the digit words:** with A_j the fraction of the grid points of
[1/2, 3/4) whose first j fractional base-b digits of t² and of t³ are 2j pairwise distinct digits of Z, and
L = max(0, #Z − 2(i − 1)): |A_i − (L·max(0, L − 1)/b²)·A_(i−1)| ≤ 4^i·C₀·b^(−γi/2) (`step`), given C4.95; the
identity behind it (`equal_gap`, `at_split`) is exact.

**Limits that must stand beside every sentence on them:**
(a) **C4.92 is on the sample, not display (6)**: sample means ρ_k, the finite node-sum polynomial of C4.85 and
C4.88 (not the record's convolution), the step condition 16HβK ≤ N which the record does not have; the Lean
difference test is the record's φ − Πφ on paper only (as recorded at C4.88). It is not the translation of the
sample, not (5), not (1).
(b) **In C4.93 the Lipschitz bound is a hypothesis** (`Regular`; discharged for the finite smoother by C4.88, used
so in C4.94); F is any polynomial with the two hypotheses, not the record's convolution; that the record's own H
is at least 1 is not in C4.93 (it is in C4.92). Not the smoothing error, not a bound for the translated average.
(c) **C4.94 is display (5) only ON PAPER**: Lean's statement has the corner mean; its equality with the record's
area average Πφ is a paper argument (both referees, complete: it holds exactly when m ≥ 1, the children are
closed on the left and bottom, which is the floor convention of §1 and of `Flat`, and φ is constant on those
children; it fails for the opposite convention and for tests that are not flat at b^(−m)). Nothing for tests not
flat at b^(−m) or for multipliers that read a digit beyond the prefix (the obstruction of the notes is real: the
value is exactly 1 for even b; the sign it reads is the parity of the LAST digit, which is the first digit after
the prefix only when m = 1: a wording point posted with the findings of 318).
(d) **C4.95 and C4.96 have the factor 4^i and are weaker than the trivial bound below b = 2^2000 ≈ 10^602.06** (an
infimum over the admissible γ and i that is not attained; at the smallest admissible i the crossing is between 10^602.11 and 10^602.14, depending on γ and on whether the trivial bound is taken as 1 or 2: each report gives its figure; for smaller γ it is far higher, about 10^1204 at γ = 1/1000): for every
admissible b up to 2^2000 the bound exceeds C₀ > 2, while |delta(clean)| ≤ 1 and |A_i − factor·A_(i−1)| ≤ 1
trivially. At the smallest admissible point (b = 500,010, i = 50,001) the bound is about 10^29,821.65. Below that
size the only content of C4.96 is the exact identity `equal_gap`/`at_split`. Take the figures from the reports.
(e) **In C4.96 two things are on paper, not in Lean:** that `factor` is the record's p_i/p_(i−1) (it is, exactly
when p_(i−1) ≠ 0, that is #Z ≥ 2i − 2, which the record's z_* ≥ 3b/4 and 2i ≤ b/5 give; otherwise `factor` is 0 and
both A's vanish); and, for C4.94 alone, the corner-mean identification. (C4.95 and C4.96 do not need that
identification: their Lean chain uses the corner-mean form as it is, and the refreshed term of C4.95, the mean
over the b² children of the same parent, is the record's uniform redraw of the final pair because the fine word
depends on z only through ⌊b^m z⌋: a one-line paper remark of referee B of 320.) That `prob` is the
record's A_i (same sample, same half-open window, same digits with floors and leading zeros, same event) is the
referees' reading of the Lean definitions against §1, word for word; say it as that.
(f) **The error of C4.96 is absolute; display (1) needs it relative to the main term.** Nothing of that is
claimed or checked: not (1), not its division by p_i, not the stable form, not the stability requirement at
i = d, no threshold (claimed: issue 323). (Referee remark, on paper, outside the verdicts: the error is below
p_i at #Z = 3b/4 only for b above about 10^852 with the exact p_i at the smallest i, and through p_i ≥ 4^(−i) only
above about 10^1204, which is also what the record's division and summation need; give it only as that. For a
general kernel bounded by one the trivial bound for |delta| is 2, for the clean kernel 1: referee B of 322 writes
2 for the first, both referees of 320 write 1 for the second; both are right.)
(g) **Range and size of the first three:** their end statements begin at b ≥ 500,010 and i ≥ 50,001; at the
smallest admissible point the bounds are about 10^(−1706) (C4.92), 10^(−567) (C4.93), 10^(−282) (C4.94): below
the trivial bounds everywhere on the range, and **no content at any reachable size**. The generic lemmas name no
parameter of the record.
(h) **NOT in any of the five:** (1) of C4.37, ordinary or stable, with any threshold; display (6) as an integral,
the record's unfreezing with continuous measure, the replacement of Pr(J) by w/|I|; the identification of the
Riemann-sum mean with the normalised integral; the transfer estimate as the record states it; Theorem TZ, (X),
(b), (Q). Conjecture 4 is OPEN and nothing here bears on it.

**Order of the entries in `EXPERIMENTS.md`** (newest first): C4.96, C4.95, C4.94, C4.93, C4.92, then C4.91.

**After this round.** Claimed: issue 323 (display (1) of C4.37, ordinary and stable, on the shifted grid with a
uniform threshold, in Lean; the last part of step (3) of target B; acknowledged by the coordinator on 2027-01-01;
open). Under check: nothing. In work here: nothing.

## The five entries (each above the one before; the form of C4.90 and C4.91)

For each entry give, in the form of the last entries: **Source** (the pull request, its folder, NOTES.md, the Lean
modules by name, check.py and reproduce.sh read and not run; merged 2027-01-01; the claim issue, closed as
delivered); **Statement** (from the compile report's section on that pull request: the definitions and the end
statements in full as Lean prints them, the other theorems in ordinary mathematics; the counts 15/21/3/7/23
theorems and 2/10/0/5/12 definitions; axioms: the three standard ones, in 322 three theorems on subsets);
**What it stands beside** (both referees); **Level**; **Points for the record** (from the reports; take each
figure from the report that has it); **Must not state**; **Rule slips** (log line only: as the last section of
each report states them). What follows names, per entry, what must be there.

### C4.92 (pull request 314, `contrib/lumen/translated-test/`, namespace `Lumen.Translated`; claim 313)

- **Heading**, in the form of C4.91's: Conjecture 4, the record's scales and the assembly of the sampled form for
  the translated digit polynomial, in Lean, given C4.78, C4.80, C4.87, C4.88, C4.90 and C4.91; on the sample, not
  display (6); range from b ≥ 500,010; not the translation, not (5), not (1).
- **Stands beside:** the fifth and sixth paragraphs of §3 (the split of the frequencies at b^(m/3), the energy
  bounds), with C4.91's sampled bound in place of the record's integral argument and a = b^(−3γi) in place of
  b^(−γi); the record's "H ≫ b^(4γi)" appears only as H ≥ G³.
- **Points:** (i) the low/high boundary is exact (`mem_radius`; the low set of `weighted` is C4.88's box; no
  nesting needed in `split_sum`); (ii) all hypotheses of `saving` and of `on_sample` discharged, by which lemma
  each; (iii) the function equality of `prepared_test` in the right direction, `Small` and `Regular` its second
  and third conclusions; (iv) the constants; (v) what was computed (A: 1404 boundary cases, 139 floor cases, 228
  edge points; B: five admissible points and the notes' example in exact integers, N up to 528,597 digits, both
  sides of each floor transition); (vi) mutants (H one larger fails; low set dropped fails; the boundary moved up
  has no source in C4.88; γi below 100 and a = b^(−4γi) at the record's parameters are room); (vii) hypotheses
  stronger than needed (both lists); (viii) the dependence and what stands without each link; (ix) range and
  size; (x) the controls reproduced; (xi) not checked: the pinning of the two dependencies at the commits the
  notes name.
- **Must not state:** display (6) or its integral; the translation of the sample; (5); (1); the record's
  convolution; the Lean f as φ − Πφ in Lean; content at a reachable size.

### C4.93 (pull request 316, `contrib/lumen/sample-shift/`, namespace `Lumen.Shift`; claim 315)

- **Heading:** Conjecture 4, the translation of the sample with its end loss, prefix stability and Taylor error
  (third paragraph of C4.37 §3) in a finite form, in Lean, given C4.76, C4.80, C4.81, C4.82 and C4.89; the
  Lipschitz bound of the polynomial a hypothesis; range of `translation` from b ≥ 500,010; not the smoothing
  error, not a bound for the translated average, not (5), not (1).
- **Stands beside:** the third paragraph, sentence by sentence (both referees' tables): end loss, "G unchanged
  except on a set of probability O(b^(−γi))" (the closed strips of C4.82's `coarse`, each strip point charged 4),
  the extension at the endpoints (`cap`: nothing assumed off the window), Taylor; the multiplier at the ORIGINAL
  floors in both end terms.
- **Points:** (i) `digits`, `bounded`, `cap`, `uncap`; (ii) `end_loss` sharp (4·min(h, n)); (iii) the exact maxima
  37/16 and 7/2 against the constants 4 and 5; (iv) `hp` of `control_loss` is exactly `coarse`; (v) the constants
  32, 40π, 36π²; in `translation` the Taylor term is coarsened to 40π·b^(−γi) (weaker than the record's order,
  enough for (5)); (vi) what was computed (A: 65,856 small and 2,400 larger cases, ratio at most 0.274; B: exact
  suite and searches, N up to 5000, largest exact ratio 0.4314); (vii) mutants: end term dropped fails, strip
  term dropped fails (the averaged failures are the referees'; the notes' own controls for these are a point and
  a sequence), a multiplier reading one finer digit fails, H = 0 fails; the Taylor term was never binding, open
  strips, H/N above 1/4 and t up to 1 are room; (viii) hypotheses stronger than needed; (ix) dependence and what
  falls; no statement of 314 is used; (x) range and size; (xi) the four control numbers reproduced exactly.
- **Must not state:** that the record's convolution satisfies the two hypotheses; the smoothing error; a bound
  for E G·A; (5), (6), (1); that the record's H ≥ 1 is proved here.

### C4.94 (pull request 318, `contrib/lumen/paired-replacement/`, namespace `Lumen.Replacement`; claim 317)

- **Heading:** Conjecture 4, display (5) of C4.37 §3 in a corner-mean form with an explicit absolute constant, in
  Lean, given C4.88, C4.92 and C4.93; its identification with the record's area average on paper, not in Lean;
  range from b ≥ 500,010; not §4, not (1).
- **Stands beside:** display (5), item by item (both referees' tables): tests, difference, multiplier, average,
  exponent the same; U bounded only on realized pairs, any real ξ and the absolute constant are more.
- **Points:** (i) the corner-mean identification: the paper argument, its three conditions, the computed checks
  (A: 333 parents; B: 3108 parents; the opposite convention and upper-right corners differ; sample points do hit
  grid lines); (ii) the glue (sample, normalisation, multiplier, polynomial, H; the multiplier at the original
  floors throughout); (iii) C₀ and its three parts; C4.88's term is the binding one; (iv) the obstruction and the
  wording point of limit (c); nothing concluded for one extra digit at m ≥ 2; (v) mutants: `Flat` dropped makes
  the statement false at every admissible size, `bounded` dropped fails by scaling, exponent −γi and a test
  constant on parents are room; (vi) dependence: `paired` falls with any of `prepared_test`, `record_params`,
  `step_size`, `translation`, `translated_test`; `root_loss` and `combine` stand alone; (vii) range and size;
  (viii) the controls reproduced number by number.
- **Must not state:** that the identification with the area average is in Lean; (5) without the words "in a
  corner-mean form" and "on paper"; §4; (1); a bound for tests not flat at b^(−m) or for multipliers reading
  beyond the prefix.

### C4.95 (pull request 320, `contrib/lumen/clean-redraw/`, namespace `Lumen.Redraw`; claim 319)

- **Heading:** Conjecture 4, the transfer from display (5) to the joint clean indicator at cost 4^i (C4.37 §4,
  before the extensions are counted), in Lean, given C4.94 and C4.46; weaker than the trivial bound for every base
  below 2^2000; not A_i, not the recursion, not (1).
- **Stands beside:** §4 sentence by sentence (referee A's table; referee B's derivation): the record's fair sign
  average and Lean's per-letter tree of C4.46 give the same identity; normalisation 2^(n+l) for all words; one
  linear functional, so observed and refreshed terms see the same product tests; the refreshed term is the corner
  mean over the b² children of the same parent.
- **Points:** (i) the separation statements as Lean prints them (`allowed`, `signs`, `Sep`, `Sep.mul`,
  `Sep.transfer` at exponent one) and the exhaustive exact check (the figures of each report; the notes' 129,332
  cases and 2,653 failures of independent colourings reproduced); (ii) linearity (`map_add'`, `map_smul'`);
  (iii) `corner` and `atom` need m ≥ 1 (`split_gap`); (iv) the size of limit (d), from each report; (v) mutants:
  independent colourings fail, different forbidden sets in the two terms fail, m = 0 fails, cost 2^(n+l−1) fails
  only at n + l = 0 and is undecided at n + l = 2i (room, not a pass; nothing shows the factor 2^(n+l) sharp);
  (vi) dependence and what falls; (vii) the contributed controls reproduced; (viii) wider than the record: any
  alphabet, forbidden set, decoders, lengths; (ix) referee B's own derivation of the sign identity and its
  exhaustive check; the refreshed term against the record's redraw (the remark in limit (e)); (x) the glue with
  318, item by item.
- **Must not state:** that A_i, p_i/p_(i−1), the recursion, (1), the stable form or a threshold is in Lean; that
  the child-corner mean is Π in Lean; content below b = 2^2000.

### C4.96 (pull request 322, `contrib/lumen/clean-step/`, namespace `Lumen.CleanStep`; claim 321)

- **Heading:** Conjecture 4, the one-step recursion of C4.37 §4 on the digit words with an explicit constant, in
  Lean, given C4.95; the identification of its factor with p_i/p_(i−1) on paper; the error absolute and weaker
  than the trivial bound for every base below 2^2000; not (1), not the stable form.
- **Stands beside:** §1 (A_i, p_i) and the last sentence of §4 (the one-step line), word for word (both referees).
- **Points:** (i) what `prob` is, from `full`, `letters`, `readPair`, `slot` and C4.46's `digits` (order of
  reading, leading zeros, floors at terminating expansions, the half-open window); (ii) `factor` against
  p_i/p_(i−1) as in limit (e), with the checked range of each report; (iii) `add_one`, `add_pair` exhaustive
  (the diagonal pairs are in the b² and always fail; depleted and empty alphabets); (iv) `position`, `sliced`
  exact, also at integer b^r x; (v) `equal_gap` exact, both terms on the same sample (the figures of each
  report); (vi) needed hypotheses with the counterexamples (`join`: v in nodes; `add_one`: Z ⊆ range b;
  `at_split`: m ≥ 1); (vii) edges; (viii) the size of limits (d) and (f), from each report; (ix) mutants: the
  denominator b(b − 1) fails, a dropped leading zero of the cube fails, (z − n)² fails, the closed window fails
  only where t = 3/4 is a grid point, L without the maximum cannot fail (room); (x) dependence: `step` falls with
  `Redraw.paired`; `equal_gap` and `at_split` fall with `mem_window`, `address_mem` or `in_torus`; the generic
  lemmas stand; (xi) the seven control numbers reproduced; (xii) the slip in `reproduce.sh` (its last line runs
  `check.py` from the wrong folder; no mathematical effect); (xiii) referee B's first run printed failures of its
  own harness outside a hypothesis, corrected and rerun clean, the first output kept (`B/exact_out_run1.txt`).
- **Must not state:** (1), its division by p_i, the stable form, the stability clause or a threshold in Lean;
  `factor` = p_i/p_(i−1) in Lean; content at a reachable base.

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.91**: the hypotheses of its `saving` hold in Lean at the record's parameters with a = b^(−3γi) for every
  frequency with b^(m/3) < |k|∞ ≤ D (C4.92); they were on paper until then.
- At **C4.90**: its `on_sample` and `bounded_test` are used by C4.92 with the Lipschitz hypothesis discharged for
  the prepared polynomial of C4.88 (in Lean; claim 313 delivered); display (6) as an integral is still not in
  Lean.
- At **C4.89**: its `meanShift` and `mean_bound` are used by C4.93 (the translation of the sample).
- At **C4.88**: the join with C4.90 is in Lean (C4.92), and its smoothing bound (the seventh conclusion of
  `prepared_test`) is the binding term of C4.94; the identification of its difference test with φ − Πφ is still
  on paper.
- At **C4.87**: its `mem_radius` fixes the low/high boundary in C4.92.
- At **C4.82**: its `coarse` is the strip bound of C4.93.
- At **C4.46**: its `allowed`, `signs` and `Sep.transfer` carry the transfer to the clean indicator in C4.95, and
  its `digits` defines the digit words of C4.96.
- At **C4.37**: on the sampled route its §3 is in Lean through display (5) in a corner-mean form (C4.92 to C4.94;
  the identification with the area average on paper) and its §4 down to the one-step recursion (C4.95, C4.96;
  the factor's identification with p_i/p_(i−1) on paper; the bound weaker than the trivial one below b = 2^2000);
  (1), ordinary and stable, with a uniform threshold is claimed (issue 323); display (6) as an integral, its
  unfreezing, the identification of the Riemann-sum mean with the normalised integral and the thresholds are not
  in Lean.
- At **C4.41**: of the transfer estimate behind (b) and (Q), §2 of C4.37, a finite sampled route through §3 to a
  corner-mean form of (5) and §4 to its one-step recursion are in Lean (C4.72 to C4.96); (1) and the estimate
  itself are not.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at 05:54 UTC on 2027-01-01: read it fresh): the stamp; **1(e)**
  begins "Claimed: issue 323 (display (1) of C4.37, ordinary and stable, on the shifted grid with a uniform
  threshold, in Lean; the last part of step (3) of target B). Under check: nothing. In work here: nothing." (the
  sentence "Under check: pull requests 314, 316, 318, 320 and 322 (…)." goes); "Pull requests 46 to 322 are checked
  and recorded"; "every claim up to issue 321 was delivered and is closed". The list of contributed results gets
  five bullets in the form of the last ones (C4.92: `contrib/lumen/translated-test/`; C4.93: `sample-shift/`;
  C4.94: `paired-replacement/`; C4.95: `clean-redraw/`; C4.96: `clean-step/`), each with its dependence, its
  limits from (a) to (h) above and "conjecture 4 is decided by nothing here". In the C4.90 and C4.91 bullets make
  true in place any sentence that says the hypotheses at the record's parameters or the join with C4.88 are on
  paper only or claimed (they are in Lean, C4.92).
  **Target B, in place** (its length as now, at most six lines more): "twenty entries on C4.37 (C4.72 to C4.91)"
  becomes "twenty-five entries on C4.37 (C4.72 to C4.96)" in every place the count stands (lines 289, 637, 714
  and 1114 at the time of this note, in both spellings of the parenthesis; the twenty-two steps of C4.36 are
  unchanged). "Left, in order", step (3), in place of the present text from "under check (merged 2027-01-01, not
  yet refereed or recorded)" to "with a uniform threshold (issue 323);": the record's scales and the assembly of
  the sampled form with the hypotheses of C4.90 and C4.91 discharged (C4.92), the translation of the sample with
  its end loss and Taylor error (C4.93; the Lipschitz bound a hypothesis there), display (5) in a corner-mean
  form with the constant C₀ < 997.18 (C4.94, given C4.88, C4.92 and C4.93; its identification with the area
  average on paper), the transfer to the joint clean indicator at cost 4^i (C4.95, given C4.94 and C4.46) and the
  one-step recursion of §4 on the digit words (C4.96, given C4.95; its factor is p_i/p_(i−1) on paper; the error
  is absolute, and the bounds of C4.95 and C4.96 are weaker than the trivial bound for every base below 2^2000);
  claimed: (1) of C4.37, ordinary and stable, with a uniform threshold (issue 323); then as now ("the record's own
  unfreezing … are not proved (the sampled route does not need them); also open: …"). In the sentence on C4.91
  just before, "its hypotheses at the record's parameters on paper only" becomes true in place (in Lean, C4.92).
  The rest of target B stays. Targets A, B and C stay at the top of section 2, in that order. Search for every
  other sentence that says the translation of the sample, the assembly of (5), display (5), the clean indicator
  or the one-step recursion is open, claimed or under check, and make it true in place, with the limits.
- `PUBLIC/README.md`: the conjecture-4 section, in the two places that count what is in Lean of C4.37: "twenty
  entries on C4.37, C4.72 to C4.91" becomes "twenty-five entries on C4.37, C4.72 to C4.96"; nothing is added to
  the parenthesis of the first place unless a clause there is made false by this round (then fix it in place,
  clauses only); "Last update" by `date -u`; row 4 of the 12-line table unchanged; 12/12 after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: in `EXCLUDE_PREFIXES` remove the comment line that begins "# batch 19 (2027-01-01)" and the
  line of six entries under it (`"contrib-checks/pr314/"` … `"contrib-checks/compile-2027-01-01/"`); add the IDs
  C4.92 to C4.96. Nothing else.
- LEDGER (`| DAN12 |` row: last clause true: issue 323 claimed and open, nothing under check, nothing in work
  here; of step (3) of target B, on the sampled route, §3 through a corner-mean form of display (5) and §4 down to
  the one-step recursion in Lean, the two identifications on paper, the last two bounds weaker than the trivial
  bound below 2^2000; (1), display (6) as an integral and the thresholds not), JOURNAL (one bullet, dated and
  timed by `date -u`, under the head entry "2027-01-01: daily cycle 53", after the bullet already there; no new
  head entry), the document of record.

## Slips of the coordinator's assignment (log line; one clause in the JOURNAL bullet)

`ASSIGNMENTS-2027-01-01.md` gives namespaces for cited names that were guesses (marked so in the file; the compile
report lists the names Lean reports); expects the mutant a = b^(−4γi) of 314 to fail at the record's parameters
(it fails only in the generic `Params` form; both referees of 314); gives 2 as the trivial bound for |delta| in
320 and 322 (for the clean kernel it is 1); and does not list `in_torus` (C4.85) and `empirical` (C4.90) among
the recorded statements 322 uses. None touches the contributions. The assignment file is published as it is and
is not edited.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name; no name of another project and no name of a hold file other
  than the compile's own.
- Level words for the five entries: "proved in Lean, contributed, compiled here unmodified; statements audited
  twice against the recorded text". Every sentence on C4.94, C4.95 or C4.96 says "given" with its chain wherever a
  dependence is stated. Every sentence that calls C4.94 display (5) says "in a corner-mean form" and that the
  identification with the area average is on paper. Every sentence on the bound of C4.95 or C4.96 says that it is
  weaker than the trivial bound below b = 2^2000. No sentence says that (1), the stable form, a threshold, display
  (6) as an integral, the record's unfreezing, the transfer estimate, the chain of C4.36, Theorem TZ, (X), (b) or
  (Q) is in Lean; that `factor` = p_i/p_(i−1) or the corner mean = Π is in Lean; that the record's convolution is
  covered; that a bound has content at a reachable size. Conjecture 4 is OPEN; for C4.55 only "on paper,
  conditional, asymptotic, read here only".
- Lean's letters, once in each entry, from the compile report and the reports (H = `steps`; U the multiplier, the
  record's G; `digits R t` the pair of floors; `bounded` at realized pairs; `loss`; `delta`, `clean`, `cost`;
  `prob` the record's A_i; `factor`; `choices`).
- Before-copies in `RECORDER-SCRATCH/before-2027-01-01/` with the suffix `.r185`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
