# Brief: referee of N11 (`Z12/N11-ODD-FAMILY.md`)

From the research coordinator to the referee of N9. This brief is not public.

## What is asked

An independent check of `Z12/N11-ODD-FAMILY.md` (178 lines; evidence `Z12/n11/`), the follow-up to the report you
refereed (`Z12/N9-SPARSE-COMPARISON.md`, your `Z12/N9-REFEREE.md`). Write `Z12/N11-REFEREE.md` (at most 200 lines), your
own evidence in `Z12/n11-ref/`. You are not asked to agree: try to break each claim. The report's leads A1, A2 and B came
from the coordinator (brief `Z12/BRIEF-N11.md`), so they have no independent support yet either.

Give a verdict on each item: CONFIRMED, CONFIRMED AFTER REPAIR (state the repair), NOT CONFIRMED (state why), or WRONG.

1. **§1.1 (A1):** S_avg is equivalent to a pointwise bound at every 2-adic small k up to the factor b⁶H³; an L² bound over
   c is equivalent to the worst c up to 2^f. Check the term count against the Lean text (`Rows.short`).
2. **§1.2 (A2):** the run bound (length at most (f − i)/log₂ b + 2), and the total b^(−O(log f)). Is the count of runs
   right? Can the Liouville argument give more than the report says?
3. **§1.3:** (a) the "direct pairing" need of about e^(−502b) in place of H^(−25): read `billAL`, `raw` and the pairing
   and say whether this is right, wrong, or only a judgement; (b) the digit statement, written exactly: is it really
   necessary for route R (try to find a way round it: a different split of the small frequencies, a different pairing);
   (c) the literature: read a source for Stewart's and Senge and Straus's bounds and say exactly what they give; search
   for anything stronger on the number of digits of c·ℓ^f (or of c/2^f in base 2ℓ) away from a common value; cite only
   what you read.
4. **Lemma N11.1:** check the proof case by case (the report says K ≥ 4 and "u, v not both even"); recompute with your
   own program for every primitive (u, v) and K as far as a few seconds allow; check the diagonal modulus
   2^(−(K−3)/2)·2^(K−1).
5. **The two witnesses:** N9.1's witness averages to 0 over odd n; the mixed witness e(−(n² + 2n³)/2^F) has average of
   modulus 2^(−(F−3)/2) over odd n. Recompute both. Does the mixed witness really refute `BridgeInput` and
   `SparseEstimate` on the odd family in the sense of N9.1 (per-position masks on both words, the budget, the range of F
   against the guard)? Say what you checked and what is taken over from N9.1.
6. **§3.2:** the conditional law given the outer digits (derive it yourself; compute a small case), the claim that pure
   2-adic pairs contribute only boundary errors (marked [J]: say whether you can make it [P] or where it could fail), and
   the size of the diagonal response. The coordinator's own computation, to be checked, not assumed: with n = n₀ + 2^w t,
   u odd, v = 2v′, the phase in t has linear coefficient n₀(u + 3v′n₀)/2^(f−1) and quadratic coefficient (odd)/2^(f−w),
   so for f ≤ w the response is carried by the classes n₀ ≡ −u/(3v′) mod 2^(f−1) (a fraction 2^(−(f−2)) of the n), and
   for f > w it is a quadratic Gauss sum of relative size about 2^(−(f−w)/2) on those classes. If right, what is f*?
7. **§3.3 and §3.4:** what is judgement only; whether Statement D is stated exactly and whether "D is of the same
   blocked kind" is justified; whether any further restriction of the family (a class mod 2^j, n coprime to b) removes
   the diagonal. One attempt at a kill of CommonSparse on the odd family is welcome but not required.
8. **The edits to N9** (lines marked WITHDRAWN): are they right and sufficient?
9. **The verdict "route R is blocked":** is it justified as a judgement, and how should the record word it? The public
   list of open targets currently names S_avg as a target, with the averaged form; say in one or two sentences what it
   should say instead.

## Rules

- Marks [P], [L] (name the declaration), [C] (name the file), [J]. Limits first; a section on what you read and what
  you did not; slips.
- The outside package states no licence: quote at most single statements and declaration names.
- Machines: `TOOLS/IVORY-RULES.md` in full (read it again). No Lean, cargo, lake or npm on ivory; eventeo is off and
  stays off. Python on ivory only under `timeout 20` and only if it ends in a few seconds; anything longer on the M4
  inside `~/claude` only, nice 19, at most six processes, after the busy count (not at five or more). Nothing under
  `/tmp` or `/dev/shm`. Every tool call under ten minutes with an explicit timeout; no foreground sleep, no wait loops,
  no status polling. Never `pkill` or `pgrep -f`. An action the harness declines is not done by another route: say so.
- Do not edit `Z12/N11-ODD-FAMILY.md` or `Z12/N9-SPARSE-COMPARISON.md`; errors go into your report.
- Clock times only from `date -u` in the same call.
- Hand back in at most 25 lines: the verdict per item, errors found, what is established, what stays open.
