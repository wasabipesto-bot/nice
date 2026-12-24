# C4A: conjecture 4, the positive side (report of assignment C4A)

Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] lead from elsewhere, not re-proved.

## State and next step

- (2026-12-24 05:32 UTC) Reading done (brief, rules, pinned Lean, prose, C4.1, C4.2 with referee A, FINDINGS, C24 §1,
  C2/ASSESSMENT §1.2). Nothing runs on any machine yet; M4 folder `~/claude/w3-c4a/` created (busy count 0 at 05:30).
- Position reached by analysis, each item still to be written out as a section with its label:
  1. (§1, to prove) `JoinPasses` splits into: an interval of n; a residue of x + y mod b − 1; the mask condition
     D(x), E(y) each without repeat and disjoint; the window W(x, y) = ⌊n³/b^L⌋ mod B avoiding D(x) ∪ E(y).
  2. (§2–3, to prove) The trivial join and a "mask join" settle every input except those with more than
     b^k·M^(2−δ) forced-compatible pairs of which less than a share b^(−k) passes the window. For dense lists the
     exponent δ plays no role: the bound is governed by Z, and what is asked is a saving of the window factor
     (b/(b − 4s))^s = e^(Θ(b)) over the mask join. C4.2 does not give this and cannot be used as a filter.
     A reduction theorem: a per-suffix "window query" with cost |A|^(1−δ₀) + output implies the pinned bound for
     M ≥ 4^b.
  3. (§4, to prove) A product family (prefixes divisible by b^⌈(s+e)/2⌉ in a short range, suffixes in a short
     interval) on which the top window digit equals the leading digit of n² for EVERY pair: Z = 0 there, while
     the tree join tests every forced-compatible pair. Exhibit by exact computation planned at b = 64, 100.
- **Running:** M4 (`justin@mayalaran`, `~/claude/w3-c4a/`), PID 6227, started 2026-12-24 05:33:40 UTC (from
  `date -u` in the starting call), `nice -n 19 ./count_small 22 40 > small_22_40.txt` (complete lists, exact
  counts, one line per base, bases 22 to 40; restart with the first missing base if cut). Busy count read 0
  in its own call before the start. Bases 7 to 21 finished in `small_7_21.txt` (same folder).
- Files so far: `W3/c4a/pinned.py` (pinned definitions transcribed; self-test of the decomposition of §1 against
  `join_passes` on all 3,997 valid pairs of bases 2 to 13: agreement), `count_small.c`, `count_check.py`.
- Next step: write §1–§3; then `exhibit.py` (§4); then the Python cross-check of the C counts on the M4 when
  PID 6227 has ended (one process at a time).

