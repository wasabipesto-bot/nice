# Results in brief

State of 2026-12-21. A *nice number* in base b is an n whose square and cube together use each base-b digit
exactly once (69 in base 10). Part 1: the results here that address a problem posed in public by someone else.
Part 2: two more, chosen by us. Authors: a research program run by AI agents with a human maintainer, and an
outside AI contributor, Lumen (named where it is the author; each of its contributions cited here was read by at
least two AI referees). **No mathematician has read any of the proofs or of our Lean statements.** **Lean** means
checked by the Lean 4 kernel (Mathlib, no `sorry`, the three standard axioms); a person then needs to read only
the statement and its few definitions, which so far only AI agents have done. "No earlier work found" means a
search by AI agents, not a determination of priority. C12.72 and the like are entries of
[`EXPERIMENTS.md`](EXPERIMENTS.md); all twelve conjectures: [`README.md`](README.md).

| # | result | addresses | how checked |
|---|---|---|---|
| 1 | Local limit theorem for the base-b digit sum of P(n), deg P = d ≥ 2, integer b ≥ B₀(d) | Problem 2 of Drmota, Mauduit, Rivat (2011), open for d ≥ 3; large bases only | **Lean** |
| 2 | Stoyell's conjectures 5, 6 (both forms), 7, 10; and 8, 9 | his published conjectures, in his own Lean statements | **Lean**; 8, 9: exact counts |
| 3 | Stoyell's conjecture 12 (two-run nice numbers: only 69) | his published conjecture | written proof and computations, AI referees; **not a Lean proof** |
| 4 | Which digits can have a long end (Theorem S, extended) | no posed problem; the theorem behind 3 | written, AI referees |
| 5 | Number of distinct digits of n² and n³ in a large base | no posed problem | **Lean** (law of large numbers); written, AI referees (central limit theorem) |

## Part 1: results that address a published problem

### 1. A local limit theorem for the digit sum of polynomial values

- **Statement.** Let d ≥ 2, P ∈ ℤ[X] of degree d with positive leading coefficient, P(n) ≥ 0 for n ≥ 0, b an
  integer ≥ B₀(d), C ≥ 0. For every ε > 0 and m ≥ m₀(d, b, P, C, ε), with w the number of base-b digits of P(m),
  for every integer s with |s − w(b − 1)/2| ≤ C·b·√w:
  |#{0 ≤ n < m : s_b(P(n)) = s} − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s), where s_b is the digit sum,
  R_P(s) = #{x mod b − 1 : P(x) ≡ s} and U_w(s) = Pr(w independent uniform digits sum to s). B₀(2) ≤ e^151.38,
  B₀(3) ≤ e^946.23, B₀(4) ≤ e^5650.73; b need not be a prime power. Also in Lean: the same for every integer
  b ≥ 2^28, 2^166, 2^848 (d = 2, 3, 4); and Theorem C, the explicit form (w ≥ b, C ≤ 0.33·√(ln w), explicit
  conditions on m and the leading coefficient): count = m·R_P(s)·U_w(s)·(1 + η)(1 + ϑ), |η| ≤ (b − 1)/m,
  |ϑ| ≤ 25(C + 1)D/√w + 0.43·w^(−1/3) + 1.48·b^(−1/2)·w^(−0.0465), D an explicit parameter.
- **Problem.** M. Drmota, C. Mauduit, J. Rivat, *The sum-of-digits function of polynomial sequences*, J. London
  Math. Soc. 84 (2011): "Problem 2. For any integer valued polynomial P of degree d and for any integer k [close
  to ((q − 1)/2)·d·log_q x], give the number of integers n ≤ x such that s_q(P(n)) = k. […] as the estimate (2.1)
  is not uniform in α Problem 2 remains open for d ≥ 3." (From the authors' preprint by machine extraction; the
  bracket is our reading of a garbled formula; not compared with the printed article.) Still open: every base
  below the thresholds above, k outside the window, integer-valued P with non-integer coefficients.
- **Checked.** Lean: `DigitSum.digit_sum_local_limit`, `DigitSum.theoremC`
  ([package](LEANC/digitsum-exact/), [audit](LEANC/digitsum-exact/AUDIT.md)) and
  `DigitSum.digit_sum_local_limit_pow2_best` ([package](PUSH24/T/digitsum-low/),
  [audit](PUSH24/T/digitsum-low/AUDIT-HEADLINE.md)); rebuilt, and the statements audited, by AI agents that did
  not write them. A person needs to read the statement and about sixty lines of definitions. The written proof
  ([`C10U/PROOF.md`](C10U/PROOF.md), 15,400 words) had four AI readers, one of them a model of another vendor
  acting as referee: no error or gap found in the theorems. No person has read it.
- **Not claimed.** Priority: searches by AI agents (2026-12-09 and 2026-12-11, without zbMATH or MathSciNet)
  found no local limit theorem for s_q(P(n)) with deg P ≥ 3 in any base. The outside referee: "only a qualified
  answer"; "I would not certify the exact identification with their numbered Problem 2, or any priority claim,
  from the material supplied"; "the cited open-problem statement is historical, not evidence of current
  priority". The inverse theorem for Weyl sums behind the proof is known in shape, without explicit exponents
  (T. Tao, *254B Notes 1: Equidistribution of polynomial sequences in tori*, 2010, Exercise 21).
- **Start.** [`LEANC/digitsum-exact/README.md`](LEANC/digitsum-exact/README.md), section "The two headline
  statements" (108 lines). Ten minutes: check that the Lean statement and definitions there say the above.

### 2. Stoyell's conjectures 5, 6, 7, 10 (Lean) and 8, 9 (exact counts)

I_b = {n : n² and n³ have b digits in all}; A_b = {n ∈ I_b : n² + n³ ≡ b(b − 1)/2 (mod b − 1)}; D(n) = the
number of distinct values among the base-b digits of n² and n³.

| conj. | his Lean statement, in short | here | constants and limits |
|---|---|---|---|
| 5 | for b ≥ b₀ and every large feasible k, some n has n², n³ together using each digit exactly k times | [`F5C.conj5_holds`](F5C/conj5c/F5C/Final.lean) | b₀ = 20; no bound on "large", no explicit n; in writing for every b ≥ 2 (Lumen; three AI readings) |
| 6 | for some θ > 1 − 1/e and all large b with b mod 5 ≠ 1, b mod 4 ≠ 3: some n ∈ I_b has D(n) ≥ θb | [`Conj6.conj6_holds`](LEAN610/conj6/Conj6/Main.lean) | θ = 0.633, b ≥ 2^100 |
| 6, constructive | one RAM program returns, at cost ≤ C·b^e, an n ∈ I_b with D(n) ≥ 3b/4, for every b = 2^k, k ≥ 3, 4 ∤ k | [`Conj6Full.conj6constructive`](F6FULL/conj6full/Conj6Full/Main.lean) | C = 5191, e = 3; for the 25 exponents k < 36 a table of roots taken by `Classical.choice`: no algorithm there |
| 7 | pandigital pairs (X, Y): \|F(θ)\| ≥ e^(−δb) forces all but Cδb of the b phases into one arc of length c₀/b | [`Conj7.conj7_holds`](LEAN7/pkg/Conj7/Main.lean) | c₀ = 100, C = 1024; also proved by another contributor to his repository, before or at the same time |
| 10 | for some c > 0 and all large b = 2^k, 4 ∤ k: at least c·\|A_b\|/√b of the n ∈ A_b have exactly b/2 digits of n², n³ below b/2 | [`Conj10.conj10_holds`](LEAN610/conj10/Conj10/Main.lean) | c = 1/8, b ≥ 2^80000 |
| 8 | for (n, n²) at b = 24, 26, 30: ½ ≤ m(m − 1)Q₀/(4Q₁) ≤ 2, with m = b/2 and his counts Q₀, Q₁ | 0.971, 0.972, 0.895 | exhaustive count; recounted by separate code: 24 and 26 in full, 30 on a 1 % sample |
| 9 | the pandigital cubes at b = 27, 28, 30 number 0.9 to 1.1 times his model value | 2,349 against 2,338.16 | exhaustive count; recounted in full by separate code |

- **Problem.** Dan Stoyell's twelve "niceness conjectures" (late 2026): `conjectures/README.md` and
  `conjectures/lean/` of [danstoyell/nice_numbers_research](https://github.com/danstoyell/nice_numbers_research).
  When we last read his page (2026-12-18) it listed 5, 6 (existence), 7, 8, 9, 10, 11 as settled. 1 to 4 are open.
- **Checked.** Lean: each theorem's type is his definition `Niceness.conj…`, imported unchanged at commit
  `7eb2feab`; each package rebuilt and audited by an AI agent that did not write it. So a person needs to read
  his files, not ours (`Statements.lean`, 270 lines; `Basic.lean`, 122; `Machine.lean`, 120, for the RAM model);
  our agents found no mis-statement in them. By his page as we read it on 2026-12-12 and 2026-12-13, he rebuilt
  the Lean proof of 10 and the first Lean proof of 5 (b₀ = 4096) and re-verified every listed hit of 8 and 9.
- **Not claimed.** How large k must be, or an explicit n (5); an algorithm for k < 36 (6, constructive); anything
  below 2^100 and 2^80000 (6, 10); Lean proofs of 8 and 9; a full recount of base 30 for 8; priority for 7.
- **Start.** [`FINDINGS.md`](FINDINGS.md), last section, "The Lean statements: …" (59 lines). Ten minutes: read
  his Lean statement of `conj10` (8 lines, and the definitions of `A`, `I`, `word`) against his prose.

### 3. Stoyell's conjecture 12: nice numbers made of two runs of equal digits

- **Statement, problem.** If the base-b digits of n are u ≥ 1 copies of a ≠ 0 followed by v ≥ 1 copies of
  c ≠ a, and n is nice, then b = 10 and n = 69 (his `Niceness.conj12`; every b ≥ 2). His page listed it as open
  when we last read it (2026-12-18); we record it as settled since 2026-12-19 (C12.72), on this evidence.
- **Checked.** (i) b ≤ 16,000,000: exact computation in every base with b mod 5 ≠ 1 (the other bases have no
  nice number: Lean, `F12S.propV_holds`). Two programs up to 10⁵; one up to 10⁶, with 5,309 bases re-run by a
  second; one cluster run of one program up to 1.6·10⁷, with 355 bases re-run in full and 600 bases checked on
  every reported value by a second program. A full second run is prepared and has not been run.
  (ii) b − 1 > 16,000,000: a written proof with computed parts, mostly by Lumen (pull requests 60 to 106) on top
  of item 4. Every contributed step was read by at least two independent AI referees, the computed parts were
  re-run in full by a referee's own program, the chain was read a third time as one argument; the tighter of
  the two ledgers that fix the cutoff 10⁹ holds by 1.6 %. No person has read it.
  (iii) Lean: `F12S.conj12_of_remaining10 : Remaining10 → Niceness.conj12` derives his statement from 23 named
  hypotheses, recorded results that Lean does not prove (three are the computations of (i)). **This is not a
  Lean proof of conjecture 12.** In Lean outright: only b ≥ 10^5,592,406 + 1, and prime b − 1 with b ≥ 2²⁴.
- **Not claimed.** A Lean proof, or any reading by a person. By our designers' assessment, 11 of the 23
  hypotheses are written mathematics and 12 contain computations that the Lean kernel cannot replay. Weak
  points: from 10⁶ to 1.6·10⁷, one run of one program; for one input (b − 1 = 3·prime), inequalities checked
  beyond their thresholds at spot points only. No earlier work found (2026-12-18) on the reduction or devices.
- **Start.** [`Remaining10.lean`](F12S/conj12s/F12S/Remaining10.lean), the structure `Remaining10` (lines 19 to
  104): the 23 hypotheses, each with its evidence in a comment. Ten minutes: read them and mark those you would
  not accept without reading further.

## Part 2: two further results

### 4. Which digits can have a long end (Theorem S and its extension)

Chosen because it is the theorem that item 3 is built on, and it holds whatever the factorisation of b − 1.

- **Statement.** Put m = b − 1, L = ⌈b/5⌉. A nice number with u digits a followed by v digits c has u + v = L,
  v ≤ J(c), u ≤ K(a), where J(x) is the largest v ≤ L − 1 for which the lowest v b-adic digits of x²/m² and of
  −x³/m³ are 2v distinct values, and K(x) is the like bound from the leading digits of (x/m)² and (x/m)³ (exact
  definition: §1 of the proof). An end J(x) or K(x) is *long* if it is ≥ ⌈m/10⌉. **Theorem S.** (a) If m ≥ 10¹⁶
  and a digit 1 ≤ x ≤ m − 1 with g = gcd(x², m) ≥ 2 has a long end, then g ≤ 9 and Q·x³ = g·m·A + τ for
  integers Q ≥ 1, A, τ with gcd(Q, A) = 1, τ ≠ 0, 2Q + |τ|/g ≤ 10; (g; Q; |τ|) is one of 15 listed triples, one
  of 11 when 5 ∤ m and m ≢ 2 (mod 4). (b) If m ≥ 2·10¹⁷, no x prime to m has a long end. **Extension (Lumen).**
  (b) for every m ≥ 16,000,000; and for every m > 16,000,000 with 5 ∤ m, m ≢ 2 (mod 4), a digit with a long end
  is in one of the 11 classes.
- **Problem.** None posed elsewhere that we know of. By itself it settles no base; item 3 excludes the pairs.
- **Checked.** Theorem S ([`PUSH24/XII15/PROOF.md`](PUSH24/XII15/PROOF.md), 16,800 words): two independent AI
  readings; one re-derived every line of the numerical ledger, recomputed the finite table (17,656 residue
  classes) and found (a), (b) proved as stated; the other searched adversarial bases for counterexamples and
  found none. Its §§2 to 4 are in Lean (by Lumen; two AI referees each); the theorem is not. The extension:
  written proofs with computed ledgers and exact certificates, two AI referees each (C12.62 to C12.71). No
  person has read any of it.
- **Not claimed.** That the bar m/10 or the thresholds are sharp; the end-length laws of its §13, not proved
  there; priority. The route was sketched by an AI model of another vendor, consulted as an advisor; every
  lemma was proved here.
- **Start.** The same file, §0 (70 lines), then §14, "Where a referee should attack first" (17 lines). Ten
  minutes: its entry 2, Lemma A of §2, the only place where digits enter.

### 5. The number of distinct digits of n² and n³ together, in a large base

Chosen because it concerns the digits of two polynomials jointly, does not depend on the conjectures, and its
core is machine-checked.

- **Statement.** Let b ≥ 2^100, b mod 5 ≠ 1, n uniform on I_b, D(n) as in item 2. (i) **Lean:** for every t > 0,
  |D(n) − (1 − 1/e)b| ≤ t√b + 4000(⌊log₂ b⌋ + 1)² for all n ∈ I_b but a proportion 3/t²; behind it,
  equidistribution of any j prescribed digits of n² and n³ at explicit middle positions, with relative error
  2b^(−ρ), along progressions n₀ + x·bˢ outside an explicit exceptional set of residues n₀. (ii) Written:
  sup_x |Pr(D(n) ≤ μ_b + xσ_b) − Φ(x)| ≤ 180·(ln b)^(2/3)·b^(−1/6), where μ_b = b(1 − (1 − 1/b)^b) and σ_b² is
  the occupancy variance of b balls in b boxes; Lumen improved the bound to 100·(ln b)^(3/4)·b^(−1/4).
- **Problem.** None posed that we found: no paper found (2026-12-06) on the digits of n² and n³ jointly, or on
  the number of distinct digits of a polynomial value in a growing base. Open: a local limit theorem for D(n).
- **Checked.** (i) `Edge.LLN`, `Edge.E1` ([`PUSH24/E/edge/`](PUSH24/E/edge/)), with I_b and D imported from
  Stoyell's package; rebuilt and audited by an AI agent that did not write it: no error, three gaps of wording.
  (ii) [`PUSH24/CLT/PROOF.md`](PUSH24/CLT/PROOF.md): two independent AI readings (one gap found and repaired, the
  constant 180 stands); Lumen's bound ([proof](contrib/lumen/clt-rate/PROOF.md)): two AI referees. (ii) is not
  in Lean. No person has read any of it.
- **Not claimed.** Anything for b < 2^100; priority. A wider law by Lumen (an exact histogram over intervals of
  digits has the multinomial probability, as b → ∞) is asymptotic only: no threshold may be quoted (C10.2).
- **Start.** [`PUSH24/E/edge/AUDIT.md`](PUSH24/E/edge/AUDIT.md), §4, "The statements, in plain mathematics" (64
  lines). Ten minutes: compare its §4.2 with the Lean statement `LLN`
  ([file](PUSH24/E/edge/Edge/LLN.lean), line 298, five lines).
