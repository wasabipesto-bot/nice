# Brief for the referee of `W3/C4-M15.md` (conjecture 4, e = 1: Lemma PC0 and the pair count; Theorem SX (small X, every base); Theorem MR (middle range, prime bases); Theorem M: the size bound with constant 1000 at prime bases for a range of block lengths)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M15-REFEREE.md`; your files: `W3/c4m15-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M14-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most
two processes of yours, the busy count read first in a call of its own and no start at five or more; the
PIDs of the programs themselves recorded at the start; no computation on ivory, a fit or a text extraction
included; nothing under `/tmp` or `/dev/shm` on ivory; no waiting call: runs detached with a marker and a due
time; one look when due; keep the runs to minutes; nothing copied to the M4 from outside the program
directory; every tool call under ten minutes with an explicit timeout).

For your information: your report on `W3/C4-M14.md` is recorded and public (entry C4.17). The brief of this
leg is `W3/BRIEF-C4M15.md` (you may read it; its sketch is mine and unchecked; in your §6 of the last report
you held that the pair count needs stationary phase: the author claims an elementary proof). **This is the
heaviest claim of the line so far: if Theorem M stands, the size bound holds with an absolute constant at
60 pinned prime bases. Read every step as if it were wrong.** An independent audit will follow yours.

## What is claimed (the report is the authority; read it whole)

- **[P] Lemma PC0** (integer points near a parabola): for f(y) = ay² + βy + γ, a > 0, δ > 0, D = 2δ/a,
  16δ√D ≤ 1, the number of integers y in an interval of length N with ‖f(y)‖ < δ is at most
  2 + 2^(2/3)·N·a^(1/3) + 8Nδ + (32Nδ + 1)·(4.79√D + 6δD + 3.4). Seven steps: consecutive triples; non-flat
  triples are few; flat runs are collinear blocks; block length; few slopes; points on lines of one slope;
  the sum.
- **[P] Corollary PC** (every base, every s, no fibres): two prefixes at difference d with dB ≥ 171b share at
  most 10 + 2^(2/3)(3d/b)^(1/3)B^(1/3) + 33·(4.79√(2bB/(3d)) + 4b/d + 3.4)
  ≤ 2.29·(d/b)^(1/3)·B^(1/3) + 262·√(bB/d) + 123 columns. **Corollary PC′** (columns in a coset y₀ + p^μℤ).
- **[P] Theorem SX** (every base; B ≥ 171b, K ≥ 11): m ≤ M_SX (the least of seven explicit caps) gives
  mn ≤ K·b^(1/3)·B. By a dichotomy: a pair at a difference in [L, U] (Corollary PC), or clusters and
  Proposition A2 of leg 14.
- **[P] Theorem MR** (prime base, s ≥ 2, B ≥ 171p, K³ ≥ 10376·c_p): m ∈ [lo, hi] gives mn ≤ K·p^(1/3)·B, by
  Corollary I of leg 14, Corollary PC′ and the same dichotomy.
- **[P, thresholds [C]] Theorem M:** p prime, K = 1000: for every s in the covered interval of the table in
  §5, every (W\*) rectangle at e = 1 has |X||Y| ≤ 1000·b^(s+1/3) (m ≤ M_SX: SX; M_SX < m < T₀: MR; m ≥ T₀:
  Theorem L with 17.3). The table (p ≤ 101) is computed by `thr15.c`. **Pinned prime bases with e = 1:
  covered exactly for 193 ≤ b < 1783 (60 of the 108 with b ≤ 3000).**
- **[J]:** above the covered interval the window between SX and MR reopens and closes only with a factor
  of order (ln(pB))^(1/3).
- **[C]:** `pc15.c`: Corollary PC at every pair of prefixes of 20 sets (177.8 million pairs with dB ≥ 171b):
  0 failures, largest true/bound 0.063; the shape with constants 1 exceeded only at (30, 1), (61, 1).

## What you do

1. **Every [P] statement, step by step**, with verdict and the sentence the record may state. Attend to:
   - **Lemma PC0, each of the seven steps.** (2): the sign of M_i (why M_i ≥ 1), the case of a span above
     1/(4δ), the sum of the spans. (3): that consecutive flat triples give one line; that distinct blocks on
     one line are disjoint; the count n − 2 = #non-flat + Σ(ℓ − 2). (4): g₁g₂ < D for a first, a middle and a
     last point (a NON-consecutive triple: is the combination still 0, and is the error bound the same?);
     ℓ ≤ 2 + 2√D/q; q ≤ 2√D. (5): the mean value step, the separation of the points ξ for distinct slopes,
     and exactly where 16δ√D ≤ 1 is used; the count 32Nδ + 1. (6): the three ranges of t; "at most
     3δq + 1 ≤ 11/8 values"; the two intervals for t > 2δ and their length; "a line carrying a block needs an
     interval of length above q"; the sum over t_j; the constants 4.79 and 3.4. (7): that every block point
     is counted. **Write the constants you get yourself.**
   - Corollary PC: a, δ, N, D from the window; the hypothesis dB ≥ 171b against (512/3)b; the rounding to
     2.29, 262, 123. Corollary PC′: N′, a′, D′, the hypothesis in z, the factor (1 + p^μ/B), μ = 0.
   - **Theorem SX:** U and L from the two terms; each of the seven caps recomputed (I find that the first
     cap's "36" is a rounding of √1296.8 = 36.01 in the wrong direction, so "bB/U ≤ m/4" fails by a hair
     although the conclusion k ≥ 3 survives: check this and every other rounding, and say which constants
     must change); the cluster argument (a cluster of diameter at least L contains a difference in [L, 2L);
     the number of clusters; a cluster with three prefixes; the triple and the hypotheses of Proposition
     A2, P ≤ B/2 included); m ≤ 11; that nothing uses primality.
   - **Theorem MR:** p^μ ≥ P₀ from Corollary I and its hypothesis m ≥ (π²/2)·A₀; U and L from PC′ (which
     of p^(−μ/3), p^(−μ) is bounded by which power of P₀; the case P₀ < 1); every entry of lo and hi.
   - **Theorem M:** the three ranges of m cover everything (M_SX ≥ lo, hi ≥ T₀; what if hi < T₀); the use of
     Theorem L with 17.3 and its hypotheses (n ≥ 3? n ≤ 2?); n ≤ 1; that each covered set of s is an
     interval; "not (MF)".
2. **Your own program for the thresholds** (none of the author's code): from the caps and entries as YOU
   verified them (with corrected constants if any), the covered s for every prime p ≤ 101 and the list of
   pinned prime bases with e = 1 up to 3000 that are covered; compare with the table of §5 and with
   "193 ≤ b < 1783, 60 of 108" entry by entry. Say exactly which definition of the pinned parameters you
   use and where the line states it.
3. **Your own tests on exact data:** Lemma PC0 itself on random and on structured quadratics in exact
   rational arithmetic (a, β, γ rational; δ small; include cases near the hypothesis 16δ√D = 1, large Nδ,
   and f with many collinear solutions), against the bound and against each intermediate claim you can
   instrument (number of non-flat triples; number of slopes; points per slope); Corollary PC at a few sets
   by your own program; a mutant each that fails somewhere. Theorem SX on the sets where B ≥ 171b is in
   reach (say how weak it is there). Theorem M itself is out of reach of data: say so plainly.
4. **What Theorem M means inside the line.** Find in the line's own files (`W3/C4-Q.md` §1, `W3/BRIEF-C4M.md`,
   `W3/C4-M.md`, the entries C4.8 to C4.14) what the size bound was wanted for: which statement about
   conjecture 4 (or about the family at e = 1) follows at a pinned base from the bound with an absolute
   constant, and whether the constant 1000 (against the 30 aimed at earlier) changes that. One paragraph,
   with file and line. Do not claim more than the files say.
5. **Your opinion, labelled, one paragraph each:** (i) is the two-sided restriction in s real or an artefact
   of the proof (the cubic term of Proposition A2 below; the logarithm of Theorem S2 above), and what
   would remove each; (ii) what is the next statement to aim at.

**A failing step, a counterexample on exact data, or a disagreement with the table: report it first.**
