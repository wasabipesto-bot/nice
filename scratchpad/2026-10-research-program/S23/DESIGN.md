# S23: new ideas for the search itself (relay of 2026-12-23)

*Written 2026-12-23 14:54 UTC (`date -u` at 14:54:01) by the S23 agent, alone, no subagents. Folder `S23/s1/`. Labels:
**[proved here]** an argument written out below, read by nobody else; **[computed]** with the script, command and output
named; **[read: place]** taken from the record; **[J]** my judgement. P = this program's directory.*

## 0. Verdict

1. **I found no idea that changes the search by an order of magnitude at bases 60 to 70, and none that changes which
   bases are reachable.** I rank nothing. Section 2 gives each direction I examined, the nearest earlier item and why it
   falls short.
2. **What ×10 is worth** [computed + read]: each further live base costs ×3 to ×12 more than the one before and holds
   λ ≈ 3·10⁻⁴ to 1.5·10⁻³. So ×10 buys one to two bases, which adds about 0.03 to 0.2 percentage points to the chance of a
   second nice number. The record says the same (the fresh-eyes notes of 2026-11 (not published) §1); §1 below updates it with today's
   measured middle-out costs.
3. **One structural statement closes the "which bases" direction** [proved here, §2.1]. The residue condition mod b − 1,
   the low-digit tree and the leading-digit tree are jointly independent, by CRT and scale separation. So combining
   local (end) conditions cannot make any base empty unless one of them is empty on its own. The known empty families are
   exactly the cases where one is empty: b ≡ 1 (mod 5) has no length, and b ≡ 3 (mod 4) has R_b = 0. Any further
   emptiness proof has to use the middle digits (the wall) or a global identity (P6, expected no).
4. No kill experiment was run: every direction died on arithmetic or on a measurement already in the record. The M4 was
   used only for the closing `ps`.

## 1. The yardstick: what an order of magnitude buys

Per-base odds λ_b and model cost, from the program's cost-probability curve [computed: `S23/s1/ceiling.py` on
the cost-probability curve's data (not published); output `S23/s1/ceiling_out.txt`]:

| base | λ_b | curve cost (USD) | cost / previous live base | cumulative λ from 58 |
|---|---|---|---|---|
| 64 | 8.5e-4 | 8.3e3 | ×8.5 | 0.0019 |
| 65 | 3.2e-4 | 1.0e6 (stride model) | ×120 | 0.0022 |
| 68 | 3.1e-4 | 8.3e6 | ×8.3 | 0.0025 |
| 69 | 2.9e-4 | 1.9e7 | ×2.3 | 0.0028 |
| 70 | 1.6e-3 | 1.5e8 | ×8.1 | 0.0044 |
| 73 | 2.7e-3 | 2.2e9 | ×4.8 (after 72) | 0.0076 |
| 97 | 3.7e-2 | 4.6e18 | — | 0.089 |

- **The curve is stale past 64.** It prices 65+ by the stride model. The measured middle-out costs per admissible n on one
  RTX 3080 are [read: the wide-path build notes (not published) lines 118–133]: b64 1.709 fs × 4.80e21 = 8.2e6 s ≈ 0.26 card-years;
  b65 3.484 fs × 4.371e21 ≈ 0.48 card-years; b68 2.129 fs × 8.31e22 ≈ 5.6 card-years.
  - λ per card-year: b64 3.3e-3, b65 6.6e-4, b68 5.5e-5. So each live base step costs about ×5 to ×12 in odds per card-year.
  - Past 68 there are no measurements; the curve's ratios are ×2.3 (69) and ×8 (70).
- **Value of ×10** [arithmetic]: log(10)/log(5 to 12) is about 0.9 to 1.4 live bases. That is +λ ≈ 3·10⁻⁴ (b68 or b69) up
  to about 1.9·10⁻³ (b69 + b70). Getting to a cumulative 10 % (base 97) needs about 10¹⁴ to 10¹⁵ times today's cost
  (4.6e18 USD against about 10⁴).
- **Conclusion for the brief's bar** [J]: only an exponent change (work per base growing more slowly than b^L·e^(−cb)) or a
  proof that whole classes of bases are empty would change what is reachable. Both are tested in §2.

## 2. Directions examined, with the nearest earlier item and why each falls short

### 2.1 Which bases are worth searching: obstructions from residues, ends, parity, quadratic residues

**Claim [proved here, sketch].** Fix b with R_b ≥ 1 (b ≢ 3 mod 4) and b ≢ 1 (mod 5). Let k + k′ ≤ L − 2. Consider the
conjunction of three conditions:
- (i) n mod (b − 1) is a root of r²(r + 1) ≡ b(b − 1)/2;
- (ii) the low k digits of n², n³ are 2k distinct values;
- (iii) the leading k′ digits of n², n³ are 2k′ distinct values and differ from those in (ii).

The number of n ∈ I_b that satisfy all three is |I_b|·(R_b/(b − 1))·(T_k/b^k)·β_{k′}·(1 + o(1)), where β_{k′} is the
leading-digit share.

*Why.* (i) depends on n mod (b − 1) and (ii) on n mod b^k. gcd(b − 1, b^k) = 1, so by CRT every block of (b − 1)·b^k
consecutive integers holds exactly R_b·T_k residues satisfying both. (iii) is constant on intervals of n whose length is
about b^(L−k′) ≥ b^(k+2) > (b − 1)·b^k, up to carry boundaries of relative measure O(k′/b). So the three conditions
multiply.

*Consequence.*
- Every factor is positive at every live base: R_b > 0 off b ≡ 3 (mod 4), which is exact for b ≤ 200 [read: METHODOLOGY
  §7]. T_k > 0 because the search's own trees are non-empty at depth L/2 at every base it ran. β > 0.
- So **no conjunction of end and residue conditions empties a base.**
- The only empty families are the two in which one factor is zero by itself.

Parity, quadratic-residue and cubic-residue conditions on the last digits are contained in (ii), since T_k counts actual
residues.

- *Nearest earlier items:* AGENDA §2 D and OPEN P6 (no further linear invariant of the digit histogram; posed, expected
  no); BX.5 (defect lattice of index 1 or 2); theory review 2026-08 (b^r + 1 saturation); X5 (field odds differ by
  ≤ 1 %).
- *What is new:* the remark that CRT plus scale separation makes local conditions multiplicative, so a base-elimination
  proof cannot come from the ends at all.
- *Survival of "a new empty family exists"* [J]: ≤ 2 %, and only through P6's global route or the middle digits.

### 2.2 Further congruences: mod (b − 1)², b + 1, b² + b + 1, b^r ± 1

**[proved here]** Write m = b − 1. Then b^i ≡ 1 + i·m (mod m²), so for every N,

  N ≡ s(N) + m·Σ_i i·d_i (mod m²).

For a nice n, s(n²) + s(n³) = m(m + 1)/2 *exactly*. That forces the positional sum W = Σ i·d_i (over both powers) mod m.

- W depends on where the digits sit, not on which digits occur. At the pair stage the unknown digits are a permutation of
  the known complement onto known positions. A transposition of two unknown digits changes W by (i − j)(d − d′), so every
  residue is reachable once a few unknown digits remain: no pruning.
- The same holds mod b + 1 (alternating sum), mod b² + b + 1 (positions mod 3) and mod b^r ± 1.
- No extra odds factor either. Among pandigital strings, which already share s, W is equidistributed mod m, so
  conditioning on mod m² gives the same factor m as conditioning on mod m [arithmetic: P(pandigital | the mod-m²
  identity) = (b!/b^b)·(1/m)/(1/m²) = m·b!/b^b].
- *Nearest earlier items:* the theory review's "b^r + 1 filters, closed permanently" [read: LEDGER, Closed]; P6.

**The exact digit sum** (an integer, not a residue) [arithmetic]:
- Given the congruence, P(s = m(m + 1)/2) ≈ m·U_b(centre) = 63/(147.8·√(2π)) ≈ 0.17 at b = 64, where σ² = b(b² − 1)/12.
  This agrees with C10S's √(6/(πb)) = 0.173.
- That is a ×6 filter, but it needs every digit, so it is a property the final check already decides. Its pair-level
  form is the per-power congruence of the next bullet.
- **Per-power congruences** s(n²) ≡ n², s(n³) ≡ n³ (mod m): at the pair stage they ask for a subset of the complement
  (about 34 digits at b = 64) of a given size with a given sum mod 63. C(34, 8) ≈ 1.8·10⁷ ≫ 63, so this saturates.
- *Nearest earlier item:* REP.1 (ratio 1.0000 at every base).

### 2.3 Exact counting or sampling of nice numbers without listing

- *Certification:* X4 proves that a truncated exponential-sum expression can never certify an empty subtree. BX.3
  (Ryser and Fourier identities) needs about 2⁶⁴ exact cancelling counts.
- *Estimation:* a sample of n finds a nice number with probability ≈ (b − 1)·b!/b^b·α ≈ 2·10⁻²⁵ per admissible n at
  b = 64 [arithmetic: 63 × 3.2·10⁻²⁷]. Sampling can only re-estimate λ, and λ is already calibrated:
  - CUBE.1: 2,349 against 2,338;
  - C8.1: 0.18 %;
  - C1.1: 1.02 ± 0.025;
  - the conjectures' author's k-nice counts: 0.97–1.08.
- A better λ changes the odds' bookkeeping, not the search. Dead.

### 2.4 A search organised around the cube's middle digits or designed roots

- W.2 (Theorem 3): no progression of more than 2^(O(b)) roots has affine cube digits above αL.
- Conjecture 4's output term is about 10³² at base 100.
- CX, CX.2: structured families miss 22 % of the digits at bases 100–160.
- C6A, C6B: designed roots live only at b = 2^k with k ≥ 11 and leave about b^(2/3)·10² uncontrolled digits. The odds
  of such a design are about b^(−d) with d in the millions at k = 27 [read: AGENDA §2 A].
- At bases 60–70 no member exists. Dead.

### 2.5 Lattices, Coppersmith, p-adic lifting, small roots

- Prescribing the high and low digits of n² fixes the top of n and n mod b^t up to the square roots. That is exactly the
  two digit trees, and with 2t ≥ L it is the join.
- X1 (interior blocks need prescriptions about 3u to 6u digits long; 232 of 232 pairs lose).
- X3 (the p-adic carry state beyond a tree node is one coset).
- the fresh-eyes notes of 2026-11 (not published) §2 (at most one prescribed output digit per free digit, against two for the tree).
- Dead.

### 2.6 SAT, ILP, constraint formulations at a base where they could beat enumeration

- The 2026-08 CP-SAT carry model was 4–6 orders of magnitude behind the scanner at b = 25 [read: memory
  `project_nice_msd_soundness.md`; LEDGER, Closed: "Carry-state ladder, CP-SAT"].
- BX.1 A2: the exact-cover form adds no usable condition.
- Multiplication circuits are the classic case where CDCL loses to enumeration [J].
- No base exists where the instance is both unsearched and small enough for a solver. Dead.

### 2.7 Testing fewer pairs (the only place left with slack)

- BX.2a: ×1.14 over the chunk skip, ceiling ×1.36 with free auxiliaries.
- CEIL: a perfect skip is ×1.99.
- SIG: replicated signatures closed.
- 4R: ≤ ×1.1–1.25.
- BX a3 NOTES: polynomial-method orthogonal vectors gains a few per cent at c = d/log n ≈ 5–6; binary tensor-core MMA
  ≤ ×1.25.
- X6, X6b: square- and cube-root cells, ×1.125–1.136.
- Everything there is below ×2 by measurement.

### 2.8 Width at base 65: test 64 of the 65 digits in the AND, leave the last to the check

- The idea: if the wide path's ×2.04 per admissible n came from 65-bit masks, dropping one digit from the AND would
  return it to the narrow kernel, at the price of about 8 % more survivors (p_T·p_B ≈ 0.28 × 0.29).
- **Killed by a measurement already in the record:** forcing base 64 through the wide path costs +3.7 % (1.772 against
  1.709 fs) [read: the wide-path build notes (not published) lines 33, 118–120]. Base 65's extra cost is the single root class (tops ×7.6
  per admissible n, line 150), not the width.
- Gain ≤ ×1.04 minus the survivor cost. Dead.

### 2.9 Near misses as a stopping or steering signal

- NM: about 5–6 numbers with ≥ b − 2 digits over b62 + b64.
- REP: the deficit was noise.
- X5: field odds differ by ≤ 1 % at bases 64 and 65.
- A stopping rule needs a signal that differs between fields; none does. Dead.

### 2.10 Anything else

- **Shared work across bases** [proved here]: I_b lies near b^(b/5), so a given n lies in at most one I_b, and digit
  strings in different bases share no arithmetic. Dead.
- **Re-searching single-pass niceonly bases** (the Metal miscompile, the flush race, the 2024 b47/48 import):
  - λ per dollar could approach the frontier's, because those bases are cheap now.
  - But the absolute Δλ is tiny: the flush race is Δλ ≈ 1·10⁻⁸ [read: LEDGER N2]. The Metal bug touched only Mac
    rescans: production at b49–55 ran on the stride path [read: EXPERIMENTS L25.1]. T2.3 found 0 mismatches in 1,662
    re-runs.
  - The maintainer tabled N2 on 2026-11-25. Not an idea for this brief.
- **Grover:** the one known exponent change, on hardware that does not exist [read: N5 REVIEW C5].
- **Compute sourcing** (Anvil's about 30k CPU core-hours, browser volunteers N8/L11):
  - [J] 30k core-hours is on the order of a few hundred GPU-hours, under 10 % of b68's 5.6 card-years (49k hours).
  - The maintainer ruled out Anvil runs without a found bug.
  - Not a search idea.

## 3. Ranked ideas

None. Two things below the bar are worth one line each to the coordinator:

- (a) **Re-price the cost-probability curve past base 64 from the measured middle-out costs.** This is bookkeeping, not
  research.
  - At about 0.48 and 5.6 RTX-3080-years, bases 65 and 68 cost hundreds to a few thousand dollars at fleet prices, not
    the curve's $1.0M and $8.3M.
  - That changes the public chart's statement of what is reachable, not the odds.
  - The agenda forbids retabulating odds this week, so I did not do it.
- (b) **The CRT remark of §2.1** belongs in `DEAD-ENDS.md` §1 or in P6's preamble, as the reason why base
  elimination must come from the middle digits or a global identity.

## 4. Process

- Read: the brief; the machine rules (not published); `README.md`; `LEDGER.md` (all rows, the Closed list, BX/CX/N5/NM/FS/N2/L25 in
  full); `DEAD-ENDS.md`, `RESULTS.md`, `OPEN.md` (P1–P14); `AGENDA/AGENDA-2026-12-21.md`,
  `AGENDA/ROUND2-2026-12-22.md`; the fresh-eyes notes of 2026-11 (not published); the cost-probability model's methodology (not published); the head of
  `EX/CONDITIONAL.md`; `Z3/REFEREE-P2.md` (head); the wide-path build notes (not published) (grep); `N5/REVIEW.md` and
  `BX/a3-adversary/NOTES.md` (the OV passages); the 2026-10 backlog (not published) (headings);
  the middle-out design (not published) (grep for the residue class).
- Computed: one Python run on ivory under the IVORY-RULES wrapper, under a second, load 0.04 (`S23/s1/ceiling.py`,
  output `S23/s1/ceiling_out.txt`).
- The M4: only the closing `ps`. It showed 0 processes at nice 19 and two other agents' `tsearch` at nice 20; nothing of
  mine. Nothing under `/tmp`.
- Every rule of the brief was followed. Nothing outside `S23/s1/` and this file was written.
