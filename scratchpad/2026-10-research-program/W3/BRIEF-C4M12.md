# Brief for leg 12 of the line `W3/C4-M*.md` (conjecture 4, e = 1, prime bases: the weakest statement that still gives (MF); the runs of common columns of a pair; triples meeting two fibres)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 11 is refereed, and Theorem S2 is audited by a new reader: proved as stated. It is being recorded
(entry C4.14). Read first, whole: `W3/C4-M11-REFEREE.md` and `W3/C4-M11-AUDIT.md`.

**Your report for this leg: `W3/C4-M12.md`; your files: `W3/c4m12/`** (names fixed). Rules, M4 folder and hand-back
as in `W3/BRIEF-C4M.md`.

## Part 1: dated notes in `W3/C4-M11.md` (nothing else of the refereed text changes)

1. Lemma 2C is in `W3/C4-M8.md` §5, not in [M9] (the auditor), at each place it is cited.
2. The best uniform constant of the argument is 29.23, at p = 3 (the referee).
3. Corollary MF-NF: its last form needs c₀ ≥ 2/15 (the referee).

## Part 2: the weakest statement that still gives (MF) at prime bases [P, short]

Theorem S2 gives b^s, where (S2p) asked only for b^(s+1/3). So (NF) with an ABSOLUTE c₀ is more than is needed.
State and prove exactly:

- **(NF′):** every triple of valid prefixes meeting two fibres has at most c·b^(1/3) common columns. Then, at a
  prime base with s ≥ 2, every (W\*) rectangle meeting two fibres with |X|, |Y| ≥ 2 has
  |X||Y| ≤ max(2|Y|, 30c·b^(s+1/3)), and with Theorem F1 the size bound for all rectangles. Equivalently: after
  Theorem S2, the only rectangles at prime bases not yet bounded are those meeting two fibres with |X| ≥ 3 and
  more than c·b^(1/3) columns. Say whether the data of leg 9 and the referee's have any such rectangle (I expect
  none: |X||Y| ≤ 15).

This matters because a heuristic of mine (below) suggests that the largest number of common columns of a
two-fibre triple is not bounded absolutely at s = 2 but grows like a small power of p, below p^(1/3).

## Part 3: the common columns of a pair of prefixes, exactly: runs

The exponential-sum count cannot reach numbers below √B, so (NF′) needs the exact structure, as the e = 0
theorem did (runs and vertices). **Leads of mine, unchecked: verify, correct, or discard with the reason.**

- For a pair x < x′ (d = x′ − x, m = x + x′, Δ the difference of the fibres), Lemma P says the phase
  θ(y) = 3d·y(Bm + y)/(pB²) is within 1/B of −Δ/p modulo 1 at every common column y. The phases of pairs are
  additive: θ₁₃ = θ₁₂ + θ₂₃ for three prefixes (check the exact form, with the cube terms).
- θ(y + 1) − θ(y) = 3d(Bm + 2y + 1)/(pB²). Where this step is within ε of an integer, consecutive common columns
  form a run of length at most about 2/(Bε), and the second difference 6d/(pB²) caps a run at about
  2·√(2pB/(3d)) (your data: 25 consecutive columns at d = 10, b = 19: √(2·19·361/30) = 21). **Wanted: a lemma that
  describes the set of common columns of a pair as a union of runs (and of runs along residue classes modulo
  a small q, where the step is near a/q), with a bound on the number of runs and on each length, in terms of
  d, m, p, B.** This would also be the proof of the pair count (≤ C·√(pB/d)-type), which leg 11 could not get.
- **The centre.** For x = (pB + a)/2 (p odd, a odd, small): n = (N + t)/2 with N = pB² and t = aB + 2y, so
  n³/N = (N² + 3Nt + 3t²)/8 + t³/(8N), and the last term is about B·(a + 2y/B)³/(8p): for |a| < p^(1/3) it moves the
  window by less than B, and for two such prefixes the difference ((a′ + 2η)³ − (a + 2η)³)/(8p), η = y/B, lies in
  (−1, 1). Consequences to check: prefixes this close to pB/2 share no column at all across fibres (or at
  all?); prefixes with |a| a few times p^(1/3) share a run of about 8p/(3(a′ − a)(a + a′ + 4η)) columns, of order
  p^(1/3), around the η solving (a′ + 2η)³ − (a + 2η)³ = 8pk (up to the fixed offsets). **Is p^(1/3) the true scale
  of the longest run of a pair in different fibres with |X| extendable to three, and where do the exponent 1/3
  of the conjecture and this p^(1/3) meet?** The same expansion at the other centres x ≈ pB·(u/v), v small.
- **Triples.** For three prefixes meeting two fibres the common columns lie in the intersection of the runs of
  two pairs. With the run lemma: a bound for |Y(triple)|; (NF′) if it comes out; otherwise the exact
  configuration that the lemma does not exclude (two runs of two pairs that coincide: which equations in
  a₁, a₂, a₃ at the centre?), and whether it can occur.

## Part 4: data that decide (exact, your own programs; say what is exhaustive)

- The largest number of common columns of a triple meeting two fibres at s = 2 for primes beyond the referee's
  23: 29, 31, 37, 41, 43, 47 if you reach them (count co-occurrences of pairs over the window classes of each
  column; then triples from the pairs with at least three common columns). Against p^(1/3) and against my
  heuristic (about 3.6·p^(2/7) at s = 2, from counting coincidences of two runs; falling in s for s > 6): does
  it grow?
- For the pairs with the most common columns at each prime: d, m, the run structure, and whether they sit at
  a centre.
- The longest run of consecutive common columns of a pair in different fibres, by prime.

**A triple meeting two fibres with more than b^(1/3) common columns in a growing family, or a rectangle meeting
two fibres with |X| ≥ 3 that beats 30·b^(s+1/3): report it first.** Either outcome is a result.

## Standards

As in `W3/BRIEF-C4M11.md`. Label [P], [C], [J] strictly; a lead of mine that you could not prove stays [J] with
its data. Test with the constants you prove. Record the PIDs of the programs themselves at the start. One look
at a run when it is due; no repeated looks and no waiting call; if a run is not finished, hand back with its
marker and the time it is due. No computation on ivory. A claimed proof goes to the referee before it is
recorded.
