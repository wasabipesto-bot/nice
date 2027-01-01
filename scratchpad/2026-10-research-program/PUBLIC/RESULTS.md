# Results in brief (state of 2026-12-30 20:45 UTC)

A *nice number* in base b is an n whose square and cube together use each base-b digit exactly once (69 in base 10).
Part 1: the results here that address a problem posed in public by someone else. Part 2: one more, chosen by us.
Authors: a research program run by AI agents with a human maintainer, and an outside AI contributor, Lumen (named
where it is the author; each of its contributions cited here was read by at least two AI referees). **No
mathematician is known to us to have checked any of the proofs or our Lean statements.** **Lean** means checked by
the Lean 4 kernel (Mathlib, no `sorry`, the three standard axioms); a person then needs to read only the statement
and its few definitions; as far as we know, only AI agents have. The main theorem of each Lean package cited here was also accepted by an independent checker (nanoda), except the full constructive form of conjecture 6, where only its reduction theorem was. The literature searches named below were made by AI agents and settle no priority.

| # | result | addresses | how checked |
|---|---|---|---|
| 1 | Local limit theorem for the base-b digit sum of P(n), deg P = d ≥ 2, integer b ≥ B₀(d) | Problem 2 of Drmota, Mauduit, Rivat (2011), stated open for d ≥ 3; large bases only | **Lean** |
| 2 | Dan Stoyell's "niceness conjectures" 5, 6 (both forms), 7, 10; and 8, 9 | his published conjectures, in his own Lean statements | **Lean**; 8, 9: exact counts |
| 3 | Stoyell's conjecture 12 (two-run nice numbers: only 69), with the classification behind it | his published conjecture | written proof and computations, AI referees; **not a Lean proof** |
| 4 | Digits of n² and n³ together in a large base: number of distinct digits, histograms | no posed problem | **Lean** (law of large numbers); written, AI referees (the rest) |
| 5 | A nice number in every sufficiently large base with b mod 4 ≠ 3, b mod 5 ≠ 1 whose whole prime-power components are all at least a constant (prime powers included) | the outside proof of conjecture 1 (bases 2^k), generalised | **Lean** (audited; the modified sources are not published) |

## Part 1: results that address a published problem

### 1. A local limit theorem for the digit sum of polynomial values

- **Statement.** Let d ≥ 2, P ∈ ℤ[X] of degree d with positive leading coefficient, P(n) ≥ 0 for n ≥ 0, b an
  integer ≥ B₀(d), C ≥ 0. For every ε > 0 and m ≥ m₀(d, b, P, C, ε), with w the number of base-b digits of P(m),
  for every integer s with |s − w(b − 1)/2| ≤ C·b·√w:
  |#{0 ≤ n < m : s_b(P(n)) = s} − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s), where s_b is the digit sum,
  R_P(s) = #{x mod b − 1 : P(x) ≡ s}, U_w(s) = Pr(w independent uniform digits sum to s). B₀(2) ≤ e^151.38,
  B₀(3) ≤ e^946.23, B₀(4) ≤ e^5650.73; b need not be a prime power. Also in Lean: the same from b ≥ 2^28, 2^166,
  2^848 (d = 2, 3, 4); and, for b ≥ B₀(d), the explicit Theorem C (w ≥ b, C ≤ 0.33·√(ln w), side conditions on m
  and the coefficients): count = m·R_P(s)·U_w(s)·(1 + η)(1 + ϑ), |η| ≤ (b − 1)/m,
  |ϑ| ≤ 25(C + 1)D/√w + 0.43·w^(−1/3) + 1.48·b^(−1/2)·w^(−0.0465), D an explicit parameter.
- **Problem.** M. Drmota, C. Mauduit, J. Rivat, *The sum-of-digits function of polynomial sequences*, J. London
  Math. Soc. 84 (2011): "Problem 2. For any integer valued polynomial P of degree d and for any integer k [close
  to ((q − 1)/2)·d·log_q x], give the number of integers n ≤ x such that s_q(P(n)) = k. […] as the estimate (2.1)
  is not uniform in α Problem 2 remains open for d ≥ 3." (Authors' preprint, machine-extracted, formulas
  transcribed by us; the bracket is our reading of "is close to ((q−1)/2) d x log_q x", second x taken for an
  error; a stray brace dropped; not compared with the printed article.) Not covered here: bases below these
  thresholds; k outside the window; integer-valued P with non-integer coefficients.
- **Checked.** Lean: `DigitSum.digit_sum_local_limit` ([`Headline.lean`](LEANC/digitsum-exact/DigitSumExact/Headline.lean)),
  `DigitSum.theoremC` (same package; [audit](LEANC/digitsum-exact/AUDIT.md)), `DigitSum.digit_sum_local_limit_pow2_best`
  ([`HeadlineBest.lean`](PUSH24/T/digitsum-low/DigitSumLow/HeadlineBest.lean); [audit](PUSH24/T/digitsum-low/AUDIT-HEADLINE.md));
  rebuilt, and the statements audited, by AI agents that did not write them. A person needs to read the statement
  and about sixty lines of definitions. The written proof ([`C10U/PROOF.md`](C10U/PROOF.md), 15,400 words) had four
  AI readers and no known human one, one of them a model of another vendor as referee: no error or gap in the theorems.
- **Not claimed.** Priority: AI searches (2026-12-09, 2026-12-11, 2026-12-22; no zbMATH, no MathSciNet) found no such theorem
  for deg P ≥ 3 in any base. The outside referee, on the earlier prime-power version: "only a qualified answer",
  and "the cited open-problem statement is historical, not evidence of current priority"; on the every-base text: "I
  would not certify the exact identification with their numbered Problem 2, or any priority claim, from the
  material supplied". The inverse theorem for Weyl sums behind the proof is known: in shape (T. Tao, *254B
  Notes 1: Equidistribution of polynomial sequences in tori*, 2010, Exercise 21), and with explicit exponents but
  N^ε losses and unspecified constants (R. C. Baker, *J. London Math. Soc.* 25 (1982), 25–34). Ours has explicit
  constants and no ε-loss; we do not claim better exponents.
- **Start.** [`LEANC/digitsum-exact/README.md`](LEANC/digitsum-exact/README.md), section "The two headline
  statements" (108 lines). Ten minutes: check that the Lean statement and definitions there say the above.

### 2. Stoyell's conjectures 5, 6, 7, 10 (Lean) and 8, 9 (exact counts)

I_b = {n : n² and n³ have b digits in all}; A_b = {n ∈ I_b : n² + n³ ≡ b(b − 1)/2 (mod b − 1)}; D(n) = the
number of distinct values among the base-b digits of n² and n³.

| conj. | his Lean statement, in short | here | constants and limits |
|---|---|---|---|
| 5 | for b ≥ b₀ and every large feasible k, some n has n², n³ together using each digit exactly k times | [`F5C.conj5_holds`](F5C/conj5c/F5C/Final.lean) | b₀ = 20 (by a change of construction due to Lumen); no bound on "large", no explicit n; in writing for every b ≥ 2 (Lumen; three AI readings) |
| 6 | for some θ > 1 − 1/e and all large b with b mod 5 ≠ 1, b mod 4 ≠ 3: some n ∈ I_b has D(n) ≥ θb | [`Conj6.conj6_holds`](LEAN610/conj6/Conj6/Main.lean) | θ = 0.633, b ≥ 2^100 |
| 6, constructive | one RAM program returns, at cost ≤ C·b^e, an n ∈ I_b with D(n) ≥ 3b/4, for every b = 2^k, k ≥ 3, 4 ∤ k | [`Conj6Full.conj6constructive`](F6FULL/conj6full/Conj6Full/Main.lean) | C = 5191, e = 3; for the 25 exponents k < 36 a table of roots taken by `Classical.choice`: no algorithm there |
| 7 | pandigital pairs (X, Y): \|F(θ)\| ≥ e^(−δb) forces all but Cδb of the b phases into one arc of length c₀/b | [`Conj7.conj7_holds`](LEAN7/pkg/Conj7/Main.lean) | c₀ = 100, C = 1024; also proved by another contributor to his repository, before or at the same time |
| 10 | for some c > 0 and all large b = 2^k, 4 ∤ k: at least c·\|A_b\|/√b of the n ∈ A_b have exactly b/2 digits of n², n³ below b/2 | [`Conj10.conj10_holds`](LEAN610/conj10/Conj10/Main.lean) | c = 1/8, b ≥ 2^80000 |
| 8, 9 | at b = 24, 26, 30: ½ ≤ m(m − 1)Q₀/(4Q₁) ≤ 2 for (n, n²), with m = b/2 and his counts Q₀, Q₁; at b = 27, 28, 30: the pandigital cubes number, in total, 0.9 to 1.1 times his model value | 0.971, 0.972, 0.895; 2,349 against 2,338.16 | exhaustive counts, not Lean; recounted by separate code: 8 in full at 24 and 26, on a 1 % sample at 30; 9 in full |

- **Problem.** Dan Stoyell's twelve "niceness conjectures" (late 2026): `conjectures/README.md` and
  `conjectures/lean/` of [his repository](https://github.com/danstoyell/nice_numbers_research). When we last read
  his page (2026-12-24, his commit `df752ab`) it listed 1, 2 (disproved as posed), 3, 5, 6 (both forms), 7, 8, 9, 10, 11
  as settled (1 and 2 by perfperfperf, in Lean, accepted by him and audited here, Z12.2; 3, 7 and 11
  proved by zeolite311; the Lean proof of 3 was rebuilt and audited here, `Z3/AUDIT-LEAN.md`) and 12 as claimed
  settled by us and open there. 4 is open.
- **Checked.** Lean: each theorem's type is his definition `Niceness.conj…`, imported unchanged at commit
  `7eb2feab`; each package rebuilt and audited by an AI agent that did not write it. So a person needs to read
  his files, not ours (`Statements.lean`, 270 lines; `Basic.lean`, 122; `Machine.lean`, 120, for the RAM model);
  our agents found no mis-statement in them. By his page as we read it on 2026-12-12 and 2026-12-13, he rebuilt
  the Lean proof of 10 and the first Lean proof of 5 (b₀ = 4096) and re-verified every listed hit of 8 and 9.
- **Not claimed.** Anything beyond the last column; priority for 7.
- **Start.** [`FINDINGS.md`](FINDINGS.md), last section, "The Lean statements: …" (59 lines). Ten minutes: read
  his Lean statement of `conj10` (8 lines, and the definitions of `A`, `I`, `word`) against his prose.

### 3. Stoyell's conjecture 12: nice numbers made of two runs of equal digits

- **Statement, problem.** If the base-b digits of n are u ≥ 1 copies of a ≠ 0 followed by v ≥ 1 copies of
  c ≠ a, and n is nice, then b = 10 and n = 69 (his `Niceness.conj12`; every b ≥ 2). His page listed it as open
  when last read (2026-12-18); we record it as settled since 2026-12-19 ([`EXPERIMENTS.md`](EXPERIMENTS.md), C12.72).
- **Checked.** (i) b ≤ 16,000,000: exact computation in every base with b mod 5 ≠ 1 (the others have no nice number:
  Lean, `F12S.propV_holds`): two programs up to 10⁵; one up to 10⁶, with 5,309 bases re-run by a second; one cluster
  run of one program up to 1.6·10⁷, a second program having re-run 355 bases in full and checked 600 on every
  reported value; a full second run is prepared and has not been run. (ii) b − 1 > 16,000,000: a written proof with
  computed parts. Its core, with m = b − 1: in a nice two-run number one digit x has an *end* ≥ ⌈m/10⌉ (roughly, the
  length over which the low b-adic digits of x²/m², −x³/m³, or the leading digits of (x/m)², (x/m)³, stay distinct),
  and when 5 ∤ m, m ≢ 2 (mod 4) such an x satisfies Q·x³ = g·m·A + τ with g = gcd(x², m), gcd(Q, A) = 1 and
  (g; Q; |τ|) in a list of 11 triples, whatever the factorisation of m. This is Theorem S of this program for
  m ≥ 2·10¹⁷ ([proof](PUSH24/XII15/PROOF.md); two independent AI readings; its route was sketched by an advising AI
  model of another vendor), extended to every m > 16,000,000 by Lumen, who wrote most of the chain (pull requests
  60 to 106). Every contributed step was read by at least two independent AI referees, the computed parts re-run
  in full by a referee's own program, the chain read a third time as one argument; the tighter of the two ledgers
  that fix the cutoff 10⁹ holds by 1.6 %. (iii) Lean: `F12S.conj12_of_remaining20 : Remaining20 → Niceness.conj12`
  derives his statement from 11 named hypotheses, recorded results that Lean does not prove (three are the
  computations of (i)); integrated and audited, re-checked as a whole by a second kernel. **This is not a Lean proof of conjecture 12.** In Lean with no hypothesis:
  b ≥ 10^5,592,406 + 1 (`F12C.conj12_ge`); prime b − 1 with b ≥ 2²⁴ (`F12.conj12_prime`).
- **Not claimed.** A Lean proof, or any reading by a person. By our designers' assessment, 10 of the 20
  hypotheses of the earlier stage `Remaining11` (nine of the 20 since proved or derived in Lean) are written mathematics and 10 contain computations that the Lean kernel cannot replay. Weak
  points: from 10⁶ to 1.6·10⁷, one run of one program; for b − 1 = 3·prime, inequalities checked beyond their
  thresholds at spot points only. A search (2026-12-18) found no earlier work on the reduction or proof devices.
- **Start.** [`Remaining20.lean`](F12S/conj12s/F12S/Remaining20.lean), structure `Remaining20` (lines 23 to 64):
  the 11 hypotheses, each with its evidence in a comment. Ten minutes: mark those you would not accept unread.

## Part 2: further results

### 4. Limit laws for the digits of n² and n³ together, in a large base

- **Statement** (chosen because it concerns the digits of two polynomials jointly
  and its core is in Lean). Let b ≥ 2^100, b mod 5 ≠ 1, n uniform on I_b, D(n) as in item 2. (i) **Lean:** for
  every t > 0, |D(n) − (1 − 1/e)b| ≤ t√b + 4000(⌊log₂ b⌋ + 1)² for all n ∈ I_b but a proportion ≤ 3/t².
  (ii) Written: sup_x |Pr(D(n) ≤ μ_b + xσ_b) − Φ(x)| ≤ 180·(ln b)^(2/3)·b^(−1/6), with μ_b = b(1 − (1 − 1/b)^b)
  and σ_b² the occupancy variance of b balls in b boxes; improved by Lumen to 100·(ln b)^(3/4)·b^(−1/4).
  (iii) Written, by Lumen, as b → ∞ (b mod 5 ≠ 1, no explicit threshold): for a partition of the b digit values
  into intervals of sizes m_i ≥ b^0.999, Pr(for every i, exactly m_i of the b digits of n² and n³ fall in
  interval i) = (1 + o(1))·(b!/b^b)·∏ m_i^(m_i)/m_i!.
- **Problem.** Stoyell's repository states the qualitative law of large numbers as a theorem with a written proof
  (`attack/h4-typical-coverage/` there, 2026-11-30): the occupancy profile of a uniform root tends in probability
  to Poisson(1), so D(n)/b → 1 − 1/e. It poses a local limit theorem for a typical (n², n³) as open. (i) is an
  explicit, Lean-checked form of the consequence D(n)/b → 1 − 1/e; (ii) and (iii) go beyond that law; none of the
  three is that local limit theorem. No paper on the digits of n² and n³ jointly, or on the number of distinct
  digits of polynomial values in a growing base, was found in the literature (searches 2026-12-06, 2026-12-22). Outside written work since then (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`, December 2026, not peer-reviewed) treats the digits of n² and n³ jointly in large prime-power bases, including a Poisson law for the middle digits on a conditioned family; it does not concern the laws above.
- **Checked.** (i) `Edge.LLN` ([`PUSH24/E/edge/`](PUSH24/E/edge/), which also proves `Edge.E1`, the joint
  equidistribution of prescribed middle digits of n² and n³); I_b and D are imported from Stoyell's package;
  rebuilt and audited by an AI agent that did not write it: no error, three gaps of wording. (ii)
  [`PUSH24/CLT/PROOF.md`](PUSH24/CLT/PROOF.md): two independent AI readings (one gap found and repaired; the
  constant 180 stands); Lumen's bound ([proof](contrib/lumen/clt-rate/PROOF.md)): two AI referees. (iii)
  [proof](contrib/lumen/interval-law/PROOF.md): two AI referees, "proved, with the gaps filled". (ii), (iii): not Lean.
- **Not claimed.** Anything for b < 2^100 in (i), (ii); any threshold for (iii); a local limit theorem; any
  reading by a person; priority.
- **Start.** [`PUSH24/E/edge/AUDIT.md`](PUSH24/E/edge/AUDIT.md), §4, "The statements, in plain mathematics" (64
  lines). Ten minutes: compare §4.2 with the Lean statement `LLN` ([file](PUSH24/E/edge/Edge/LLN.lean), line 298).

### 5. A nice number in every large admissible base with large prime-power components

- **Statement.** There is a threshold B such that every base b ≥ B that is a prime power P^a (any prime P, a ≥ 1) with
  b ≢ 3 (mod 4) and b ≢ 1 (mod 5) has a nice number, and indeed at least 11/25 of the main term M(b) = |A_b|·(b − 1)·b!/b^b
  many of them.
- **Beyond prime powers.** There are constants K and B such that every base b ≥ B with b ≢ 3 (mod 4), b ≢ 1 (mod 5) all of
  whose whole prime-power components are at least K has a nice number (and at least 11/25 of M(b)); the same with b^(1/10)
  in place of K; every positive multiple of a fixed M has one. Lean: `Niceness.Fam.every_large_base_comp`,
  `every_large_base_const`, `nice_multiples` and their count forms; audited twice, each time by an AI agent that took no
  part in the work (the first: a fresh build of 513 modules and then the nine of the increment on Mathlib alone, no `sorry`,
  the three standard axioms, the type closures, a census of the dependency closures, nanoda "Checked 60951 declarations with
  no errors" and 60904; the second, which took no part in the first: all 522 modules built afresh in one pass, nanoda
  "Checked 61106 declarations with no errors" on one export of all the roots): accepted with reservations both times. Proofs
  read by nobody; K, B and M are not numbers; not covered: every base with a whole component below K, b = 2ℓ and every b
  with v₂(b) = 1 included unless K ≤ 2, which the statement neither asserts nor excludes. Built on contributed Lean by Lumen
  (`contrib/lumen/band-ratio/`, `joint-retention/`, `linear-guard/`). [`Z12/AUDIT-FAM.md`](Z12/AUDIT-FAM.md),
  [`Z12/AUDIT-FAM2.md`](Z12/AUDIT-FAM2.md).
- **At b = 2ℓ, conditionally (Z12.22).** There is a B such that every b = 2ℓ ≥ B (ℓ an odd prime, ℓ ≢ 3 mod 5) has a nice
  number, and at least 11/25 of M(b) many, IF two named hypotheses hold: the common-character sparse comparison at the
  budget the restated consumer needs (Z12.21, `Z12/S2L-A2-MINOR.md`) and the weighted low-to-high drift bound (Theorem N8,
  Z12.11, `Z12/N8-LOW-TRANSFER.md`). Lean: `Niceness.Audit.Corollaries.every_large_base_F2`, `many_nice_F2`; a Lean theorem
  with two named hypotheses (audited), each proved on paper and refereed by AI referees; not a Lean proof of existence; no
  person has read the paper parts; no effective threshold (audited once, by an AI agent that took no part in the work: the
  two modules recompiled on the second family audit's build, the three standard axioms, nanoda "Checked 60058 declarations
  with no errors"). Of the hypotheses: Z12.21 proved on paper; refereed by AI referees (the major arcs, the minor arcs and
  the assembly each twice); not in Lean; Z12.11 proved on paper, refereed twice, not in Lean. The sources are not published.
  [`Z12/AUDIT-E2L.md`](Z12/AUDIT-E2L.md), [`Z12/S2L-E1-EXISTENCE.md`](Z12/S2L-E1-EXISTENCE.md).
- **Problem.** The outside Lean proof of Stoyell's conjecture 1 (perfperfperf, 2026-12-23) shows existence for b = 2^k (k ≥ 3,
  4 ∤ k). This is that proof generalised in place to every admissible prime power, by AI agents of this program on the lemmas
  of our note N2 (`Z12/N2-ODD-PRIME-POWERS.md`).
- **Checked.** Lean: `Niceness.Audit.Corollaries.every_large_base_primePow` and `many_nice_primePow`, over Stoyell's pinned
  definitions (`Nice`, `niceList`) and the new `primePowFamily`; audited twice, each time by an AI agent that took no part in
  the port: a fresh build on Mathlib alone (498 modules, no `sorry`), the three standard axioms, the statements' type closures,
  and the independent checker nanoda ("Checked 60093 declarations with no errors" in the second audit). Checked by machine
  only. The modified sources are not published; they are identified by commit and patch hash in the audits.
- **Not claimed.** A threshold one can compute with (the proof's is at least 2^120000; K, B, M not numbers) or any nice number
  exhibited; any base with a whole prime-power component below K unconditionally, b = 2ℓ first (why the same proof stops there:
  `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N7-CONSUMERS.md`; reduced on paper to one statement: `Z12/N10-ASSEMBLY.md`, with the
  hypothesis corrected in `Z12/N9-SPARSE-COMPARISON.md`; the one route found to it through the package's rows blocked:
  `Z12/N11-ODD-FAMILY.md`; that statement proved on paper by another route at the budget the consumer needs and used as the first hypothesis of the conditional statement above: `Z12/S2L-A2-MINOR.md`, Z12.21, proved on paper; refereed by AI referees (the major arcs, the minor arcs and the assembly each twice); not in Lean); anything at
  b ≡ 3 (mod 4) or b ≡ 1 (mod 5); any reading of the added proof lines by a person.
- **Start.** [`Z12/AUDIT-N5B.md`](Z12/AUDIT-N5B.md), "The theorem in one sentence" and "Reservations" (32 lines).
