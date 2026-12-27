# Brief N11: the 2-adic frequencies at b = 2ℓ: is Lemma S_avg within reach, and does a family of odd n remove the need for it?

From the research coordinator to the author of `Z12/N9-SPARSE-COMPARISON.md`. This brief is not public.

## What is asked

One report, `Z12/N11-ODD-FAMILY.md` (at most 350 lines), evidence in `Z12/n11/`. Two parts. Part A is a short assessment
(at most a fifth of the leg). Part B is the main work. The three leads below are the coordinator's own, written without
your knowledge of the package: they are leads, not results. Confirm or refute each one; do not take any of them as given.

### Part A: what Lemma S_avg is

- **Lead A1.** S_avg is not an averaged statement in any useful sense. The sum in S_avg has at most |smallAL| ≤ b⁶H³ terms
  and the bound is H^(−25), so S_avg implies |Ŵ(k)| ≤ H^(−25) at every 2-adic small k, and a pointwise bound H^(−28)/b⁶
  implies S_avg. With the product formula |Ŵ(k)| = Π_i |f̂_i(x_i)| and free masks on I, the statement is: for every 2-adic
  small k, every β and every I, Π_{i ∉ I} K(β − x_i) ≤ H^(−25..−28), K(t) = |sin πbt| / (b |sin πt|). At k = A·c/2^f this
  is a statement about the base-b digits of c·ℓ^f for EVERY odd c < 2^f. An L² bound over c (Parseval) can never give
  more than the factor 2^f ≤ H over the worst c. If this is right, §3.4's sentence "the averaged form should go by an L²
  bound" is wrong and should be withdrawn.
- **Lead A2.** What can be proved for the worst c is far from the need. Inside a run of positions with ‖β − x_i‖ ≤ 1/(4b)
  one has ‖(b−1)x_{i+1}‖ = b·‖(b−1)x_i‖ and ‖(b−1)x_i‖ ≥ 2^(−(f−i)), so a run has length at most (f − i)/log₂ b + 2
  (a Liouville argument); that gives one factor of about 0.9 per window, a total of b^(−O(1)), against a need of
  H^(−25). With the threshold b^(−1/2) in place of 1/(4b) the runs are a Cantor set of small balanced digits and the
  question becomes: can c·ℓ^f have all but a small fraction of its base-2ℓ digits within √b of one value? That is a
  linear lower bound for the number of digits of a structured number away from a common value in a second base; the
  coordinator knows only bounds of logarithmic size for such counts (Senge and Straus; Stewart), from memory, not checked.
  Equivalent forms the coordinator found, in case one of them helps you: with u_r = c·ℓ^(f−r) mod 2^r, the question is
  how often the top ½·log₂ b bits of u_r match one pattern as r runs (u_{r−1} = ℓ·u_r mod 2^(r−1)); given c mod 2^(r−w)
  the top w bits of u_r are exactly uniform, so levels at distance at least w are exactly independent under uniform c,
  which proves a saving of 2^(−f) in total and nothing more.
- **Asked:** say whether A1 and A2 are right; if they are, state in two or three lines what route R would need (the exact
  digit statement), what is known about it (search the literature for it; cite only what you have read), and whether
  route R should be recorded as blocked by it. Do not spend the leg on proving the digit statement.

### Part B: a family of odd n

- **Lead B.** The 2-adic frequencies matter because the count runs over all n. For odd n the complete sums at powers of
  two vanish beyond a bounded level: Σ_{n odd mod 2^f} e(z·n²/2^f) = 0 for odd z and f ≥ 4 (every N ≡ 1 mod 8 has exactly
  four roots, and Σ_{N ≡ 1 (8)} e(zN/2^f) = 0); Σ_{n odd mod 2^f} e(z·n³/2^f) = 0 for odd z and f ≥ 2 (cubing permutes the
  odd residues); for a mixed phase (z₂n² + z₃n³)/2^f the 2-adic stationary points n(2z₂ + 3z₃n) ≡ 0 exist for odd n only
  when z₃ is even. The witness of N9.1, the word e(−n²/2^F), has average exactly 0 over odd n for F ≥ 4. In the low-digit
  model: for n coprime to b, N = n² mod b^G is uniform over {N ≡ 1 mod 8, N mod ℓ a non-zero square}, each value with
  eight roots, so the digits of N at positions 3 and above are free and uniform, and a word with a non-trivial character
  e(jd/b) at one free position has average exactly 0; for cubes the same with "N odd" and a condition on N mod ℓ. The
  joint law of the low digits of (n², n³) is not a product (n³ = n·n²).
- **The question.** Existence needs one nice number, so the count may be restricted to n coprime to 2 (or to b, or to
  n ≡ 1 mod 8). Does the generalised proof allow that restriction at b = 2ℓ, and does it then need anything at the 2-adic
  small frequencies with v₂(q) > a? Concretely:
  1. Where does the set of n enter (the family counted, the weights, `MainEvaluation`, `ExteriorEstimate`, the response
     that `Rows`/`diff_mass` pair the word coefficients with)? Which statements change if n is restricted to odd n, and
     which do not mention n at all (the sparse comparison as stated is about words alone)?
  2. With the restriction, what must hold at a 2-adic small k: nothing (the paired quantity vanishes), an exact term of
     bounded 2-adic level that joins the main term, or still a bound on Ŵ(k)? Treat the pure square, the pure cube and the
     mixed case separately; say which of them the proof's pairing actually produces.
  3. What happens to the main term and to the four sites of N10 (`clear_dyadic`, `Low.eventual_exterior`, `Core.band`,
     `UpperLayout.upper_estimate`) and to the paper replacements of Z12.9 to Z12.11 under the restriction? Does the local
     factor at 2 stay positive?
  4. Does the same restriction make CommonSparse(p) itself provable (or unnecessary) at the consumer's budget, without
     `Rows`?
- **Deliver** either a route (statements in order, each marked, with the new open statement or statements written exactly)
  or the exact place where the restriction fails and why. A negative answer with the reason is a full result.

## Rules

- Marks on every statement: [P] proved on paper here, [L] read in the Lean text (name the declaration), [C] computed
  (name the file in `Z12/n11/`), [J] judgement. Limits first. A section "Kill criterion" and a section "What was read,
  what was not". No new theorem is claimed: the report goes to an independent referee before anything is recorded.
- The outside package states no licence: quote at most single statements and declaration names; describe changes; copy
  no file or proof of it into the report.
- Machines: `TOOLS/IVORY-RULES.md` applies in full (read it again). No Lean, cargo, lake or npm on ivory; eventeo is off
  and is not to be woken for this leg (if a compile is needed, say so in the hand-back). Python on ivory only under
  `timeout 20` and only if it ends in a few seconds; anything longer on the M4 inside `~/claude` only, at nice 19, at
  most six processes, after the busy count (do not start at five or more). Nothing under `/tmp` or `/dev/shm`. Every
  tool call under ten minutes with an explicit timeout; no foreground sleep, no wait loops, no status polling. Never
  `pkill` or `pgrep -f`. An action the harness declines is not done by another route: say so in the hand-back.
- Clock times only from `date -u` in the same call.
- Hand back in at most 25 lines: the verdict on A1, A2 and B, the route or the failure point, what is proved, what is
  open, what you did not read, any slip.
