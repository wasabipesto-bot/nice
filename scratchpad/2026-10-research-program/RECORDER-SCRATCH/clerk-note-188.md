# Clerk note 188 (2027-01-01, after round 187): pull requests 324, 326, 328, 330 and 332 checked (entries C4.97 to C4.101); display (1) of C4.37, ordinary and stable, is in Lean with an explicit constant and a threshold above 2^8000; beside the sampled route, the record's own route of §3 through an integral over the time (the integral in display (4), the passage from the sample to continuous time, the continuous response, display (6) as an identity of integrals) is in Lean for trigonometric polynomials; the record's convolution and the corner-mean identification of C4.94 are not in Lean; no content at any reachable size

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2027-01-01). Sources (read them whole before writing):
`contrib-checks/pr324/CHECK-A.md` (222 lines), `CHECK-B.md` (214); `contrib-checks/pr326/CHECK-A.md` (240),
`CHECK-B.md` (191); `contrib-checks/pr328/CHECK-A.md` (222), `CHECK-B.md` (247); `contrib-checks/pr330/CHECK-A.md`
(225), `CHECK-B.md` (218); `contrib-checks/pr332/CHECK-A.md` (250), `CHECK-B.md` (195);
`contrib-checks/compile-2027-01-01b/REPORT.md` (246 lines; recorded by the coordinator from the compile agent's
returned text, with a note on its line 3); `contrib-checks/ASSIGNMENTS-2027-01-01b.md` (with the paragraph the
coordinator added after the compile agent's question); the contributions `contrib/lumen/uniform-transfer/`,
`integral-mean/`, `continuous-time/`, `continuous-response/` and `integral-six/` in the public working copy (read
only); the entries C4.37, C4.41, C4.76 to C4.78, C4.80 to C4.83 and C4.85 to C4.96;
`contrib/lumen/paired-heads/TRANSFER.md` §1, §2.4, §3 and §4 whole (C4.37's text). The findings are posted on the
five pull requests (2027-01-01). Where this note and a report differ, follow the report and say so in your
hand-back. Rounds 185 to 187 are published; the public repository is at `730e7fea`; `PUBLIC/OPEN.md` and
`PUBLIC/publish.py` were edited by the coordinator at about 11:50 UTC on 2027-01-01 (1(e), the list of contributed
results at C4.96, target B step (3), the exclusion lines of this batch): read them fresh. `JOURNAL.md` has the head
entry "2027-01-01: daily cycle 53" with bullets of the coordinator.

**The entry numbers.** In the order of the pull requests: 324 is C4.97, 326 is C4.98, 328 is C4.99, 330 is
C4.100, 332 is C4.101. (A report that writes another label above its sentence is guessing; these are the numbers.
Where the reports of 332 say "pull requests 326, 328 and 330", the record says C4.98, C4.99 and C4.100.)

**What is new in kind.** Five entries. C4.97 closes the sampled route; C4.98 to C4.101 are a second route, the
record's own, and C4.101 takes C4.98, C4.99 and C4.100 as given (its referees took those statements as given, from
the merged sources, and did not referee them again).
(1) **C4.97 (324), display (1) of C4.37, ordinary and stable, on the shifted grid, with an explicit constant and
threshold.** Under the record's hypotheses (b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c), Z ⊆ {0, …, b − 1} with
4#Z ≥ 3b, T = ⌈100/γ⌉ ≤ d ≤ b/10, real N ≥ b^((1−c+6γ)d), any real ξ) and b ≥ B₀ = ⌈16^(4/γ)⌉: |A_d/p_d − A_T/p_T|
≤ K/b^25 and |A_d^(s)/p_d − A_T/p_T| ≤ K/b^25 for every real s ≥ 2d (`bound`), K = 2C₀ + 9π²; both below η once
b ≥ max(2, B₀, ⌈(2K/η)^(1/25)⌉) (`uniform`, `baseFor`). With it the factor of C4.96 is p_i/p_(i−1) IN LEAN in the
range (`next_mass`, `ratio_identity`): the identification that C4.96 left on paper. This delivers claim 323.
(2) **C4.98 (326), the integral in display (4).** For every trigonometric polynomial g of coordinate degree at
most L with complex coefficients, C4.81's `torusMean` g (a limit of grid means) equals the Lebesgue integral of g
over [0, 1)² and equals a_(0,0); for q ≥ 1 the q × q grid mean equals that integral for every such g exactly when
q > L (`sharp`); display (4) holds with the integral in place of `torusMean` under exactly the hypotheses of
C4.81's `equation_four` (`integral_four`). This delivers claim 325.
(3) **C4.99 (328), from the sample to continuous time.** Under exactly the hypotheses of C4.90's `on_sample`:
|E_j|A(t_j, Z_j)|² − S| ≤ (512π + 1)·b^(−3γi), S = 4∫_[1/2,3/4) Σ_k |a_k|²|p_k(t)|² dt a Lebesgue integral, and
|E_j G(t_j)A(t_j, Z_j)|² ≤ S + (512π + 1)·b^(−3γi) for G bounded by one on the sample (`reduction`): the record's
unfreezing with continuous measure and the replacement of Pr(J) by w/|I|, for any trigonometric polynomial with
the two hypotheses of C4.90. This delivers claim 327.
(4) **C4.100 (330), the continuous response.** Q = 4∫_[1/2,3/4) |H^(−1)Σ_(h<H) e(hβ(2ut + 3vt²))|² dt ≤ 1/H +
832/√(HβK) (`bound`), ≤ 833a when a > 0, aH ≥ 1, a²HβK ≥ 1 (`decay`): C4.91's sampled bound averaged over the shift
of an auxiliary grid of 4n points, so its step condition is gone; at the parameters of C4.37, Q ≤ 3·b^(−4γi) for
every k with |k|∞ > b^(m/3), with no upper cutoff and without d ≤ b/10 (`high`). This delivers claim 329.
(5) **C4.101 (332), display (6) as an identity of Lebesgue integrals, and the end bound on this route.** For every
trigonometric polynomial, real β and integer H ≥ 1: 4∫_[1/2,3/4)∫_[0,1)² |A(t, z)|² dz dt = Σ_k |a_k|²·4∫_[1/2,3/4)
|p_k(t)|² dt, both integrands integrable (`six`); at the record's scales, with G = b^(γi): ℰ ≤ 16π²G^(−10) + 3G^(−4)
(`weighted_energy`), |E_j|A(t_j, Z_j)|² − ℰ| ≤ (512π + 1)G^(−3) (`measured`); for the prepared polynomial of C4.88
both hold (`prepared`), and |E_j U(t_j)A(t_j, Z_j)|² ≤ 16π²G^(−10) + 3G^(−4) + (512π + 1)G^(−3) for every U bounded
by one on the sample (`test`): the same left side as C4.92's `translated_test`, with a strictly smaller bound.
This delivers claim 331.

**Limits that must stand beside every sentence on them:**
(a) **C4.97 says nothing below B₀, and B₀ > 2^8000 ≈ 10^2408.2 always** (100γ < min(c, 1 − 4c) forces γ < 1/500;
B₀ = 2^8016 at γ = 1/501, 2^8192 at γ = 1/512). There K/b^25 is below 10^(−60202) (the figures of each report).
It is display (1) only, on the digit event of §1: **not its application** (the later sections that use it: the
value of A_T/p_T for the low class, the join, the count of heads; take the wording from referee A's point (f)),
not (b), not (Q). It is given C4.96 and C4.83 (and through them C4.95 down to C4.82, C4.76 and C4.46; `defined`
alone also C4.92 and C4.93): all of that chain is Lean, so nothing on paper stands under `bound`; the two
identifications that are on paper (the finite smoother against the record's convolution, the corner mean of
C4.94 against the area average) enter only inside the proof of `step`, and the statement is about digits alone
(referee A's point (g)). Say it as that and not more.
(b) **C4.98 is for trigonometric polynomials only**: no Riemann-sum theorem for other functions; it is NOT the
identification of the corner mean of C4.94 with the area integral (claim 333, open); `integral_four` has the range
and the error of C4.81's `equation_four` (from b ≥ 500,010, i ≥ 50,001; b^(−5γi)); given C4.81 and through it C4.80.
(c) **In C4.99 the Lipschitz bound is a hypothesis** (`Regular`, as in C4.90; `Small` too); any trigonometric
polynomial with the two, not the record's convolution. It gives no bound for S or for any continuous response
(that is C4.100) and is not display (6) as an identity (C4.101). Given C4.76 to C4.78, C4.80, C4.81, C4.85, C4.89
and C4.90. Range from b ≥ 500,010, i ≥ 50,001; the bound there is below 10^(−1706).
(d) **C4.100 is one response per frequency**: not the sum over k, not (6), not (5) or (1); nothing changes on a
prescribed discrete grid (C4.91's step condition stays there). Range of `high`: from b ≥ 2 and i ≥ 50,001 (no
d ≤ b/10); the bound there is 3·2^(−400) ≈ 10^(−119.9) at the smallest point. Given C4.91, C4.92, C4.87 and C4.80.
(e) **C4.101 is for the finite smoother** (the prepared polynomial of C4.88), not the record's convolution; `six`
holds for every trigonometric polynomial with no condition on b; `weighted_energy` from b ≥ 2, i ≥ 50,001;
`measured`, `prepared` and `test` from b ≥ 500,010, i ≥ 50,001, where the end bound is about 10^(−1706.49) against
C4.92's 10^(−1706.07) (the ratio of the constants tends to 0.3821; the figures of each report). Given C4.98,
C4.99 and C4.100 and C4.88, C4.89, C4.90 and C4.92. Nothing in Lean carries `test` on into (5): C4.93 and C4.94
use C4.92's bound, so C₀ and K are unchanged by this round.
(f) **A module-name collision** (the compile report's section; posted on pull request 330): `CRRecord` is a module
of `clean-redraw` (320) and of `continuous-response` (330); the closure of 324 holds the first, the closures of 330
and 332 the second. Each topic compiles on its own (330 and 332 were built in a folder of their own); as the tree
stands, C4.97 cannot be imported into one Lean environment together with C4.100 or C4.101 until one module is
renamed. No statement depends on it. One clause in the entries of C4.97, C4.100 and C4.101 and one line in OPEN.
(g) **No content at any reachable size** in any of the five (the ranges above). The generic lemmas name no
parameter of the record.
(h) **NOT in any of the five:** the record's convolution (that it has the two hypotheses, or its identification
with the finite smoother); the identification of the corner mean of C4.94 with the area average (claimed, issue
333); the difference test as φ − Πφ (on paper, as at C4.88); the application of (1); the assembly (C4.36 §8,
C4.41); Theorem TZ, (X), (b), (Q); an effective threshold at a reachable size; a reading by a person. Conjecture
4 is OPEN and nothing here bears on it.

**Order of the entries in `EXPERIMENTS.md`** (newest first): C4.101, C4.100, C4.99, C4.98, C4.97, then C4.96.

**After this round.** Claimed: issue 333 (the identification, in Lean, of the average over child corners in C4.94
with the normalised integral over the parent square; acknowledged by the coordinator on 2027-01-01; open). Under
check: nothing. In work here: nothing.

## The five entries (each above the one before; the form of C4.92 to C4.96)

For each entry give, in the form of the last entries: **Source** (the pull request, its folder, NOTES.md, the Lean
modules by name, check.py and reproduce.sh read and not run; merged 2027-01-01; the claim issue, closed as
delivered); **Statement** (from the compile report's section on that pull request: the definitions and the end
statements in full as Lean prints them, the other theorems in ordinary mathematics; the counts 23/15/19/15/10
theorems and 9/3/3/3/3 definitions; axioms: the three standard ones for all 82); **What it stands beside** (both
referees); **Level**; **Points for the record** (from the reports; take each figure from the report that has
it); **Must not state**; **Rule slips** (log line only: as the last section of each report states them). What
follows names, per entry, what must be there.

### C4.97 (pull request 324, `contrib/lumen/uniform-transfer/`, namespace `Lumen.UniformTransfer`; claim 323)

- **Heading**, in the form of C4.96's: Conjecture 4, display (1) of C4.37, ordinary and stable, on the shifted
  grid with an explicit constant and threshold, in Lean, given C4.96 and C4.83; the factor of C4.96 identified
  with p_i/p_(i−1) in Lean; content only above b > 2^8000; not the application of (1).
- **Stands beside:** §1 (the event, A_i, p_i, the stable clause, display (1)) and §4 (the division by p_i ≥ 4^(−i),
  the sum over T < i ≤ d, §2.4 at i = d), step for step (both referees); wider only in ξ any real and s real, and
  in a threshold that depends on γ alone; nothing narrower.
- **Points:** (i) `written`, `event`, `A`, `stableA` against the record's event (floors, leading zeros, the
  half-open I, the CLOSED interval and both strings in the stable clause), with the exact checks of each report;
  `prob_eq` (C4.96's `prob` is `A` at every depth, N > 0 only); (ii) the normaliser: `next_mass` for every n and
  i, exhausted alphabets included; where 4#Z ≥ 3b and d ≤ b/10 are used (only through `normalizer_lower`); (iii)
  `accumulate`: first increment at T + 1, the empty range, the constant 2 sharp at q = 1/2; (iv) `relative` and
  the exponent; (v) the constants: C₀ ∈ [997.174410595471937, 997.174410595471938], K ∈ [2083.175260800748,
  2083.175260800749] (referee B; referee A's sentence for the record gives [2083.175260, 2083.175261]; referee
  A's nine-decimal bracket for K, "[2083.175260801, 2083.175260802]", is a rounding slip in the last digit, K =
  2083.17526080074…: do not copy it, and say so in the log line); (vi) the threshold chain and its tightness (at
  γ = 1/512, b = 2^8192: q^T = b^(−25) exactly; B₀ within 0.2 bit of the least base this route allows, referee
  B); `threshold_bound` strict; the η-form has the same threshold for every η one would write; (vii) the
  hypotheses hold together in exact arithmetic (c = 1/5, γ = 1/512, b = 2^8192, d = T = 51,200, N = b^41560, Z all
  digits); (viii) the count of theorems by dependence: 12 on Mathlib and definitions alone, 2 on generic recorded
  lemmas (`used_full` of C4.96, `mem_window` of C4.76), 9 on recorded end statements (referee B; referee A
  counts 13 and 10 with the two generic ones split: the same); (ix) what falls with each input (referee A's
  list); (x) mutants: the sum started one term late, q = 4/b^(γ/2), B₀ = ⌈16^(2/γ)⌉ and γi just below 100 fail;
  #Z = ⌈3b/4⌉ − 1 and the half-open stable interval are room; s just below 2d not decided; (xi) the contributed
  controls reproduced (referee B number for number); (xii) `reproduce.sh` runs `check.py` from the topic folder
  here; (xiii) limit (f).
- **Must not state:** a bound at a reachable base or below B₀; the application of (1), the count of heads, (b),
  (Q); display (6) as an integral from this entry; the finite smoother as the record's convolution.

### C4.98 (pull request 326, `contrib/lumen/integral-mean/`, namespace `Lumen.IntegralMean`; claim 325)

- **Heading:** Conjecture 4, the mean of display (4) of C4.37 §2.4 identified with the Lebesgue integral for
  trigonometric polynomials, in Lean, given C4.81; display (4) with the integral; not a Riemann-sum theorem beyond
  polynomials; not the corner-mean identification of C4.94.
- **Stands beside:** §2.4's normalised integral and C4.81's `torusMean` (a limit of grid means), and
  `equation_four` hypothesis for hypothesis (both referees).
- **Points:** (i) what the integral is in Lean (Lebesgue/Bochner over the unit square, integrability proved) and
  the Mathlib lemmas as the source names them; (ii) `sharp` and the cutoff q > L, with the exact grid checks of
  each report; (iii) `integral_four` against `equation_four`; (iv) mutants, from each report; (v) dependence and
  what falls; (vi) range; (vii) the controls reproduced.
- **Must not state:** (6), (5), (1) from this entry; a statement for functions that are not trigonometric
  polynomials; claim 333 as delivered.

### C4.99 (pull request 328, `contrib/lumen/continuous-time/`, namespace `Lumen.ContinuousTime`; claim 327)

- **Heading:** Conjecture 4, the passage of C4.37 §3 from the sample to continuous time (the unfreezing with
  continuous measure and the replacement of Pr(J) by w/|I|), ending in the right side of display (6) as a Lebesgue
  integral with the error (512π + 1)·b^(−3γi), in Lean, given C4.76 to C4.78, C4.80, C4.81, C4.85, C4.89 and
  C4.90; the Lipschitz bound of the polynomial a hypothesis; not (6) as an identity, no bound for the integral.
- **Stands beside:** the fourth paragraph of §3 (take the paragraph numbers from the reports), with C4.90's
  sampled form beside it: the same hypotheses, the constant 512π + 1 ≈ 1609.50 against C4.90's 1024π + 4 ≈
  3220.99.
- **Points:** (i) the weights (the window counts against w/|I|; Nw ≥ 2); (ii) freezing and unfreezing, the
  left-endpoint convention; (iii) the constant re-derived; (iv) the integral as Lean defines it; (v) mutants
  and room, from each report; (vi) dependence and what falls; (vii) range and size; (viii) the controls
  reproduced; (ix) `cell_error` is stated for every j (harmless); the two hypotheses are named "regularity
  assumptions" in the notes and are not discharged there for a specific smoother; (x) referee B derived the
  argument first and found the same per-step bounds (16/N, 4/(Nw), 16/(Nw), the midpoint cost B(w/2) twice) and
  the same constant; `on_sample` and `total_cost` of C4.90 are NOT used (the comparison is redone with midpoint
  tags from C4.89's `frozen`): name the statements used as referee B's section "Dependence" lists them; (xi)
  room: the weight bounds hold for every N, w > 0 with Mw = 1/4; `combined` first fails near H|β| ≈ 2.0012/G;
  (xii) referee B's first numerical run stopped on a fault of its own program (an empty polynomial), fixed and
  rerun clean, the first error output kept (`B/numeric_small_run1.err`); its small-case chain is numerical and
  outside the record's hypotheses: say it as that.
- **Must not state:** display (6) as an identity or its left side; a bound for S or a continuous response; that
  the record's convolution has the two hypotheses; (5) or (1) from this entry.

### C4.100 (pull request 330, `contrib/lumen/continuous-response/`, namespace `Lumen.ContinuousResponse`; claim 329)

- **Heading:** Conjecture 4, the continuous response of C4.37 §3 at one frequency, bounded by 1/H + 832/√(HβK)
  with no step condition, and by 3·b^(−4γi) at every high frequency at the record's parameters, in Lean, given
  C4.91, C4.92, C4.87 and C4.80; one response only: not the sum over frequencies, not (6).
- **Stands beside:** the paragraph of §3 after display (6) (the record's integral argument; take the paragraph
  as the reports name it), with C4.91's sampled bound beside it; the boundary b^(m/3) of C4.87.
- **Points:** (i) the averaging over the shift of the auxiliary grid (`transfer`, `auxiliary`; the end x = 1 is
  a different window and is not used); (ii) `match_response` as used; (iii) the rate recomputed; (iv)
  `radius_gap` and the boundary with the low box; (v) the range of `high` as in limit (d); (vi) room: `rate`
  asks G ≥ 16 where G⁵ ≥ 832² suffices; n > max(2, 4HβK) where C4.91 asks ≤; K exactly at b^(m/3); (vii) the
  numerical values of Q of referee B (423 cases, largest implied constant 3.31 against 832; double precision
  with a stated error: say it as that); (viii) the control `axis/4` of `check.py` cannot fail; the other
  controls reproduced; (ix) `edge` is a definition (3 definitions with it); (x) dependence and what falls; (xi)
  limit (f), with the compile report's folder for 330 and 332.
- **Must not state:** display (6) or its assembly; a bound on a discrete grid without C4.91's step condition;
  anything about the record's convolution or C4.94's identification.

### C4.101 (pull request 332, `contrib/lumen/integral-six/`, namespace `Lumen.IntegralSix`; claim 331)

- **Heading:** Conjecture 4, display (6) of C4.37 §3 as an identity of Lebesgue integrals for every
  trigonometric polynomial, and the end bound 16π²G^(−10) + 3G^(−4) + (512π + 1)G^(−3) for the prepared polynomial
  of C4.88 on this route, in Lean, given C4.98, C4.99, C4.100, C4.88, C4.89, C4.90 and C4.92; for the finite
  smoother, not the record's convolution; not (5), not (1).
- **Stands beside:** display (6), word for word (both referees), and C4.92's `translated_test` (the same left
  side).
- **Points:** (i) `six` against (6): both integrals, the integrability, the interchange; (ii) the three inputs
  as used and that the merged sources are the commits the notes name (both referees); (iii) `weighted_energy`
  and its constant, without d ≤ b/10; (iv) `measured`, `prepared`, `test` and the comparison with C4.92 (strictly
  smaller; the figures of each report); (v) C4.88's `Small` is the sup bound |F| ≤ 2 (referee A); (vi)
  `unit_response`'s dependence on C4.100's `transfer` is removable (a remark, not a defect); (vii) mutants and
  room; (viii) dependence and what falls, per input; (ix) the compile: the first run of OUR check file failed
  for a missing import of ours (`TTRecord`), fixed in our file; the contributed modules were not touched (the
  compile report's section); (x) range and size; (xi) the controls reproduced; (xii) limit (f).
- **Must not state:** (5) or (1) from this entry; that C₀ or K improves; the record's convolution; content at a
  reachable size.

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.96**: its factor is p_i/p_(i−1) in Lean in the range, and its one-step bound is divided by p_i and
  summed into display (1), ordinary and stable, with an explicit threshold (C4.97; claim 323 delivered).
- At **C4.94**: unchanged by this round; its identification with the area average is still on paper (claim 333
  open); C4.98 is about the mean of trigonometric polynomials, not about the corner mean.
- At **C4.92**: the same left side has the smaller bound of C4.101 on the route through the integral; the chain
  to (5) still uses C4.92's.
- At **C4.91**: averaged over an auxiliary shift it gives the continuous response without the step condition
  (C4.100).
- At **C4.90**: the passage to continuous time that it avoided is in Lean under the same hypotheses, with the
  constant 512π + 1 (C4.99), and display (6) as an identity of integrals is in Lean (C4.101).
- At **C4.89** and **C4.88**: used by C4.99 and C4.101 (the prepared polynomial has the two hypotheses; its
  identification with φ − Πφ is still on paper).
- At **C4.83**: its `normalizer_lower` and `normalized_loss` carry the division and the stable form of (1) in
  C4.97 ("not the stable form of (1)" stays true of C4.83 itself).
- At **C4.81**: its `torusMean` is the Lebesgue integral for trigonometric polynomials and display (4) holds with
  the integral (C4.98; claim 325 delivered).
- At **C4.37**: display (1), ordinary and stable, is in Lean for b ≥ ⌈16^(4/γ)⌉ > 2^8000 on the sampled route
  (C4.97, given C4.72 to C4.96); on the record's own route the integral of (4), the passage to continuous time,
  the continuous response and display (6) as an identity of integrals are in Lean for trigonometric polynomials
  (C4.98 to C4.101); not in Lean: the record's convolution, the identification of the corner mean of C4.94 with
  the area average (claimed, issue 333), the application of (1).
- At **C4.41**: of the transfer estimate behind (b) and (Q), display (1) of C4.37 is in Lean with an explicit
  threshold above 2^8000 (C4.97); its application, the assembly, (b) and (Q) are not.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at about 11:50 UTC on 2027-01-01: read it fresh): the stamp;
  **1(e)** begins "Claimed: issue 333 (the identification, in Lean, of the average over child corners in C4.94
  with the normalised integral over the parent square). Under check: nothing. In work here: nothing." (the
  sentence "Under check: pull requests 324, 326, 328, 330 and 332 (…)." goes); "Pull requests 46 to 332 are
  checked and recorded"; "every claim up to issue 331 was delivered and is closed". The list of contributed
  results gets five bullets in the form of the last ones (C4.97: `contrib/lumen/uniform-transfer/`; C4.98:
  `integral-mean/`; C4.99: `continuous-time/`; C4.100: `continuous-response/`; C4.101: `integral-six/`), each with
  its dependence, its limits from (a) to (h) above and "conjecture 4 is decided by nothing here". In the C4.96
  bullet (line 643 to 650 at the time of this note) make true in place: "that the factor is the record's
  p_i/p_(i−1) is on paper" (in Lean in the range, C4.97) and "not (1), not its division by p_i, not the stable
  form, no threshold (offered in pull request 324, merged, under check: not recorded)" (C4.96 itself is none of
  these; they are C4.97).
  **Target B, in place** (its length as now, at most eight lines more): "twenty-five entries on C4.37 (C4.72 to
  C4.96)" becomes "thirty entries on C4.37 (C4.72 to C4.101)" in every place the count stands (lines 289, 680,
  760 and 1172 at the time of this note, in both spellings of the parenthesis; the twenty-two steps of C4.36 are
  unchanged). "Left, in order", step (3), in place of the present text from "under check and not recorded: (1) of
  C4.37, ordinary and stable, with a uniform threshold (pull request 324);" to "also open: its thresholds;":
  display (1) of C4.37, ordinary and stable, on the shifted grid with the constant K < 2083.18 and the threshold
  ⌈16^(4/γ)⌉ > 2^8000 (C4.97, given C4.96 and C4.83; the factor of C4.96 is p_i/p_(i−1) in Lean there); beside the
  sampled route, for trigonometric polynomials, the record's own route through an integral over the time: the
  mean of display (4) as a Lebesgue integral (C4.98, given C4.81), the unfreezing with continuous measure and
  the replacement of Pr(J) by w/|I| (C4.99, given C4.90 and what it rests on; the Lipschitz bound a hypothesis
  there), the continuous response without the step condition (C4.100, given C4.91 and C4.92) and display (6) as
  an identity of integrals with the end bound for the prepared polynomial of C4.88 (C4.101, given C4.98 to
  C4.100); not in Lean: the record's convolution (the Lean chain to (1) uses the finite smoother and does not
  need it); claimed: the identification of the corner mean of C4.94 with the area integral (issue 333; the
  chain to (1) does not need it either); then as now ("then the assembly (C4.36 §8 and C4.41 are written, not
  Lean), effective thresholds and a reading by a person. …"). In the earlier part of step (3) make true in place
  "(C4.83; not the stable form of (1))" only if it is read as saying the stable form is nowhere in Lean (add
  "that is C4.97"), and "its factor is p_i/p_(i−1) on paper" at C4.96 (in Lean, C4.97). The rest of target B
  stays. Targets A, B and C stay at the top of section 2, in that order; if a sentence of target A or C says that
  (1) or display (6) as an integral is open, claimed or under check, make it true in place. Search for every
  other sentence that says (1), the stable form, the threshold of (1), the integral of (4), the unfreezing, the
  continuous response or display (6) as an integral is open, claimed, offered or under check, and make it true
  in place, with the limits.
- `PUBLIC/README.md`: the conjecture-4 section, in the places that count what is in Lean of C4.37:
  "twenty-five entries on C4.37, C4.72 to C4.96" becomes "thirty entries on C4.37, C4.72 to C4.101"; nothing is
  added to a parenthesis unless a clause there is made false by this round (then fix it in place, clauses only:
  a clause that says (1) is not in Lean becomes "(1) in Lean only above b > 2^8000"); "Last update" by `date -u`;
  row 4 of the 12-line table unchanged unless a clause in it is made false; 12/12 after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: in `EXCLUDE_PREFIXES` remove the comment line that begins "# batch of 2027-01-01 11:44 UTC"
  and the line of six entries under it (`"contrib-checks/pr324/"` … `"contrib-checks/compile-2027-01-01b/"`); add
  the IDs C4.97 to C4.101. Nothing else.
- LEDGER (`| DAN12 |` row: last clause true: issue 333 claimed and open, nothing under check, nothing in work
  here; of step (3) of target B, display (1) of C4.37, ordinary and stable, in Lean with a threshold above 2^8000
  (C4.97) and, for trigonometric polynomials, the record's route through the integral up to display (6) as an
  identity (C4.98 to C4.101); the record's convolution and the corner-mean identification not in Lean; the
  application of (1) and the assembly not), JOURNAL (one bullet, dated and timed by `date -u`, under the head
  entry "2027-01-01: daily cycle 53", after the bullets already there; no new head entry), the document of
  record.

## Slips of the coordinator's assignment (log line; one clause in the JOURNAL bullet)

`ASSIGNMENTS-2027-01-01b.md` expected the range of 330's `high` to begin at b ≥ 500,010 (it begins at b ≥ 2, i ≥
50,001: `high` has no d ≤ b/10; both referees of 330); described C4.88's `Small` as the low sum (it is the sup
bound |F| ≤ 2; referee A of 332); lists `edge` of 330 among the theorems (it is a definition); says all 26
modules are compiled in one folder (330 and 332 were built in a folder of their own because of the collision;
the paragraph added at the end of the file says so); and its published copy says "8 definitions" for 324 (9).
The launch of ten referees at once raised the load of the shared machine above the limit of the rules for a
short time; four referees each ran one short program in that interval and report it as their own slip (326 B,
328 A, 330 A, 332 A): log it under each entry's rule slips and once as the coordinator's. None touches the
contributions. The assignment file is published as it is and is not edited.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name; no name of another project and no name of a hold file other
  than the compile's own.
- Level words for the five entries: "proved in Lean, contributed, compiled here unmodified; statements audited
  twice against the recorded text". Every sentence on C4.97 says "given C4.96 and C4.83" wherever a dependence is
  stated and carries "above b > 2^8000" (or the threshold itself) wherever it says (1) is in Lean. Every
  sentence on C4.98 to C4.101 says "for trigonometric polynomials" (C4.101's end bound: "for the prepared
  polynomial of C4.88", "the finite smoother, not the record's convolution"). Every sentence on C4.99 says the
  Lipschitz bound is a hypothesis. No sentence says that the application of (1), the count of heads, the
  transfer estimate's use, the chain of C4.36, the assembly, Theorem TZ, (X), (b) or (Q) is in Lean; that the
  corner mean = Π is in Lean; that the record's convolution is covered; that a bound has content at a reachable
  size; that a threshold is effective at a reachable size. Conjecture 4 is OPEN; for C4.55 only "on paper,
  conditional, asymptotic, read here only".
- Lean's letters, once in each entry, from the compile report and the reports (`written`, `event`, `A`,
  `stableA`, `ratio`, `startBase` = B₀, `baseFor`, `C` = C₀, `K`; `torusMean`, `mean`; `reduction`'s S; Q and
  `edge`; ℰ, G = b^(γi)).
- Before-copies in `RECORDER-SCRATCH/before-2027-01-01/` with the suffix `.r188`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
