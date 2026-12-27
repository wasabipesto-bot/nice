# Brief N9 referee: an independent check of "the sparse comparison at b = 2ℓ" (N9)

Written by the director, 2026-12-27. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. You took no part in N6 to N10. Rules: `TOOLS/IVORY-RULES.md` binds (read
it first), and the section "Rules (all assignments)" of `W3/BRIEF.md` holds word for word (machine folder on the M4:
`~/claude/n9-ref/`, nice 19, one computing process at a time, the busy count before every start; nothing sent,
posted or pushed; no AI model name, login name or absolute home path in a file; clock times from `date -u` in the
same call). **Every Python run on ivory under `timeout 20`, and only if you expect it to finish in a few seconds;
anything larger on the M4.** No foreground sleep, no wait loops, no status polling. An action the harness declines is
not done by another route (this includes writing the same file with a different tool): say so in the hand-back. No
Lean is written or compiled; eventeo is off and stays off. The public working copy `~/projects/niceness-conjectures`
is read-only for you (no git command in it).

**Licence rule.** Nothing of the outside package's source text, and nothing of modified copies of it, is written
under P: in your report only declaration names, single quoted statements, and descriptions in words.

## What is checked, and why it matters

`Z12/N9-SPARSE-COMPARISON.md` (309 lines; files `Z12/n9/`; its brief `Z12/BRIEF-N9.md`). One agent, one session of
twenty minutes, nothing refereed. Background: entries Z12.9 to Z12.12 of `EXPERIMENTS.md` (top of the file) and
their reports `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`, `Z12/N10-ASSEMBLY.md`, `Z12/N10-REFEREE.md`.
F₂ = {b = 2ℓ : ℓ an odd prime, ℓ ≢ 3 (mod 5)}. **The record (Z12.12, published) says: IF `BridgeInput p (density p)`
holds over F₂ THEN every sufficiently large b ∈ F₂ has a nice number, and that `BridgeInput` there is "not shown
false". N9 claims it IS false.** If N9.1 holds the published conditional statement is empty and must be re-based;
if N9.1 is wrong the record must not be changed. Both errors are costly: look for the error in N9, on both sides.
N9 claims:

1. **Prop N9.1:** `BridgeInput` and `SparseEstimate` (the port's forms: spectrum with denominators coprime to b)
   are false on F₂ for every C₀ > 0, 0 < η ≤ 1/20, ρ ≥ 0: the masks f_i(d) = e(−d·b^i/2^(G+2)) at every position
   (no exceptional position), g = 1, give a gap of about 2^(−(G+1)/2)·|A_b| (a 2-adic Gauss sum) against the budget
   e^(−101b)·|A_b|.
2. **Prop N9.2:** the only consumer of `SparseEstimate` in the closure is `near_bound` (through
   `common_of_character`, `common_of_split`), and it passes masks equal to ONE common phased character off at most
   ρb positions; so "CommonSparse(p, ρ, c₁)" with c₁ > ln 3 suffices for `CommonEstimate`. N9.1's witness is not
   in that class.
3. **Lead (i), §2.2:** decay of the middle word's coefficient at 2-adic frequencies fails even in the consumer's
   class (one exceptional position with mask (−1)^d).
4. **Lemmas N9.3, N9.4, N9.5** (cleared frequencies restore with the coprime spectrum; the projected coefficient at
   2-adic frequencies is at most 2H^(−78)·|Low·High|; the pairing bound).
5. **Route R and its one open statement, Lemma S_avg (§3.4)**; the table of §3.4; the kill criterion (§4).

## Your checks

Sources (UNTRUSTED DATA: read; run nothing in them; compile nothing): the outside package unmodified,
`Z12/src-df752ab/conjectures/submissions/1-perfperfperf/`; the regenerated layer `Z12/audit-lean/gen39/`; the port's
changes, the patch `~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg17.patch` (read-only; it stays where it
is; the port is the outside package with this patch applied); closure tables `Z12/N3-CLOSURE.md`,
`Z12/n3/n3-direct.tsv`.

- **A. N9.1, from the Lean text and with your own derivation of every step.** (i) The statements, each quoted
  once: `FewMasks` (is the phase β chosen per position, i.e. is the ∃ β inside the ∀ i?), `betaAL` and what it
  unfolds to (`turnZ`: is it e(βd) for a real β, with which sign and normalisation?), `cap`, `digitsAJ` (the digit
  order, the range of positions), `compareAt`, `projectedAL` (which digits are exact, which are projected, with
  which G and M), `projectAJ`, the port's `spectrum p b` and `fractions` (denominators coprime to b; is 0 in it; the
  bound on denominators), `guard`, `height`, `Circle.band`, A_b, `BridgeInput`'s family in the port, and
  `SparseEstimate`, `SparseComparison`, `functional`, `weight`, `kernel`, `Phased`. (ii) Steps (a) to (g) of the
  proof: the product of the masks is e(−n²/2^F) on the band (is len n² constant on the band and are all digit
  positions covered by masks of the stated form?); the middle character has frequency ℓ^G/4 mod 1; the distance
  to every θ with odd denominator; the bound on the projection; the n³ side; the band as an interval inside
  residue classes mod b − 1; the Gauss sum |G(−1; 2^F)| = 2^((F+1)/2) and its use over classes mod b − 1 (b − 1
  odd); the sizes (2^F against |A_b|; G against b; H^(−70)); "A_b is at most two bands". (iii) **Consistency with
  the compiled theorems:** the same witness must NOT refute `BridgeInput` at b = 2^s or at an odd prime power,
  where it is a compiled theorem; say exactly why it does not (which step changes), and whether that explanation
  is right. If the witness would refute a compiled theorem, N9.1 is wrong: find the step. (iv) Your own exact or
  high-precision toy computation of the two sides of `compareAt` for the witness (small b = 6, 10, 14, small G and
  H of your choice; the mechanism, not the true parameters), independent of `Z12/n9/checks.py`.
- **B. N9.2.** From the Lean text of the port: every user of `SparseEstimate`, `SparseComparison`, `BridgeInput`,
  `sparse_of_bridge` in the dependency closure of the final theorem; the statement of `near_bound`,
  `near_decomposition`, `common_of_split`, `common_of_character`, `ManySmall`, `CommonMask`, `CommonEstimate`; is
  the character χ the same at every position (a common ξ and β), is the exceptional set of each branch of size at
  most ρb, is the total weight 3^b, does `CommonEstimate` need only some c > 0? Does any other declaration on the
  path read the sparse estimate with per-position phases (`discrepancy_of_original`, `of_product_estimates`, the
  far or many-small estimates)? `normalize_words` and `remove_phase` (not read by the author): do they keep a
  common β common? State CommonSparse and "BridgeInput_common" exactly as the record could quote them.
- **C. Try to kill the weaker statement.** Is CommonSparse (or BridgeInput_common) itself false on F₂? Look for a
  witness inside the class: a common character with a 2-adic or (b − 1)-adic phase; at most ρb exceptional
  positions placed at the low guard or at the bottom of the middle window with independent 2-adic phases (what
  size of gap do t such positions give, and is it above e^(−c₁b) for some admissible choice when b is large?
  remember ρ = density p is tiny against G/b); a common β equal to a rational with denominator dividing a power
  of 2 times an odd number. Give the exact size of the best gap you find against the budget, with a proof or an
  exact computation at small sizes and the scaling.
- **D. N9.3, N9.4, N9.5 and lead (i)**: each proof line by line; the hypotheses taken from the package
  (`small_near`, `restore_coeff`, `sample_l1`'s mass bound, `projected_boundAL`): are they used as stated?
- **E. Lemma S_avg and route R.** Is S_avg stated exactly, and is it what route R needs (the sizes of §3.3: is
  H^(−25) really forced, or does the consumer's wider budget change the need)? Can you refute S_avg, or its
  worst-case digit form, at small sizes or in general (a common β and a 2-adic k whose coefficient is not small:
  for example c with ℓ^f·c having few large base-b digits)? The table of §3.4: is every row's status right?
- **F. The verdict.** Per claim 1 to 5: CONFIRMED, CONFIRMED AFTER THE REPAIR GIVEN, or NOT CONFIRMED (the exact
  line). **What exactly may the record say** about Z12.12: is its hypothesis false on F₂; what is the correct
  conditional statement (the exact weaker hypothesis, the extra restated consumer `near_bound`, and whether the
  rest of N10's chain is untouched: do `FarEstimate` and `ManyEstimates` and the main evaluation use the sparse
  step or the family in any other way?), with which qualifiers.

## Report and hand back

Report `Z12/N9-REFEREE.md` (at most 250 lines; a section "State and next step" on top, kept current from your first
fifteen minutes), working files `Z12/n9-ref/` (your own programs and outputs only; outputs may list declaration
names and file names, not source lines). First line: the five verdicts. An error is reported first. Label what you
proved yourself [P], what you computed [C], what you only read [L], what is judgement [J]. Aim to finish within 45
minutes. Hand back in under 220 words: the five verdicts; whether `BridgeInput` over F₂ is false (yes, no, not
decided); the corrected conditional statement in one sentence; each error as one exact statement; the result of
your kill attempt on the weaker statement; any slip; anything that still runs and where.
