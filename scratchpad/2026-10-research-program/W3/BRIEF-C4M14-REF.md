# Brief for the referee of `W3/C4-M14.md` (conjecture 4, e = 1: Propositions A1 to A3; the exact profile of two-fibre rectangles; Proposition I, Corollary I and Theorem L: the bound of the wanted shape for large X at prime bases)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M14-REFEREE.md`; your files: `W3/c4m14-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M13-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most
two processes of yours, the busy count read first in a call of its own and no start at five or more: the
author has up to two programs running there until about 21:20 to 21:40 UTC; the PIDs of the programs
themselves recorded at the start; no computation on ivory, a fit or a text extraction included; nothing under
`/tmp` or `/dev/shm` on ivory; no waiting call: runs detached with a marker and a due time; one look when due;
keep the runs to minutes; nothing copied to the M4 from outside the program directory; every tool call under
ten minutes with an explicit timeout).

For your information: your report on `W3/C4-M13.md` is recorded and public (entry C4.16), with the author's
140·b. The brief of this leg is `W3/BRIEF-C4M14.md` (you may read it; its "144" and its expectations are mine
and unchecked). **The report is complete on the proofs; the last rows of its §2 (the sets (11, 3), (29, 2),
(31, 2), (37, 2), (7, 4), (5, 5)) and a brute-force cross-check are still to be added by the author** (its runs
end about 21:20 to 21:40 UTC). Start now on the proofs and on your own programs; I tell you when the rows are
in.

## What is claimed (the report is the authority; read it whole)

- **[P] Proposition A1:** three prefixes x, x + h, x + 2h with b/4 ≤ h² ≤ 4b have at most 24 common columns at
  every base and every s (piecewise 24, 16, 12, 24 in t = h²/b); with Theorem S2, |X||Y| ≤ 720·b^s at prime
  bases, s ≥ 2.
- **[P] Proposition A2** (prefix side, any triple): |Y′| ≤ 4P + 3ΠP/b + (8/3)·b/Π + 2 when P ≤ B/2; the class
  Π ≥ b^(2/3)/A, P ≤ A·b^(1/3), ΠP ≤ A·b^(4/3) gives |Y| ≤ (29/3)·A·b^(1/3) + 2 and 350·b^(s+1/3) at A = 1.
  **Proposition A3** (column side): |X′| ≤ 4bP′ + 3Π′P′/B + (8/3)·bB/Π′ + 2 when P′ ≤ B/2.
- **[P] Proposition I** (prime base, s ≥ 2; an inverse form of Theorem S2): if a (W\*) rectangle has two
  columns with difference δ and |X| ≥ (π²/2)·A₀ (A₀ = the two error terms of Theorem S2's second form), then
  |X| ≤ √2·π²·γ_p·N_x/√q with q = pB/gcd(3δ, pB), hence p^(s−1−v_p(δ)) ≤ c_p·(B/|X|)², with
  c_p = 2π⁴γ_p²((p − 1)/p)² for p ≠ 3 (at most 284) and c₃ = 646.3.
- **[P] Corollary I:** then all columns of Y are congruent modulo p^μ with p^μ ≥ B/(p·c_p·L²), L = B/|X|.
- **[P] Theorem L:** prime base, s ≥ 2, any fibres: if |X| ≥ T₀ := max{(π²/2)·A₀, (4c_p²·p³·B³/3)^(1/4)}, then
  |Y| ≤ 2 + (24c_p(p − 1))^(1/3)·B/|X| ≤ 2 + 22·p^(1/3)·B/|X|, hence |X||Y| ≤ (60 + 22·p^(1/3))·b^s ≤ 82·b^(s+1/3).
  The range remarks: T₀ ≈ 18·p^(3/4)·B^(3/4); T₀ ≤ B iff B ≥ (4/3)c_p²p³, i.e. s ≥ 3 + log_p(1.0·10⁵); "at the
  pinned parameters for b ≥ 60".
- **[C] The profile** (`prof14.c`, said to enumerate every closed (W\*) rectangle exactly once): m(r) (X meets
  at least two fibres) and m₁(r) (any X): m(2) ≤ 7, m(r) = 2 for r ≥ 6 in every set; the largest
  m(r)·r/(B·b^(1/3)) is 0.256 at (7, 2), reached by a pair of prefixes; m₁(2) up to 35.
- **Not proved, by the report itself:** the residue structure of X; anything below T₀; Proposition I and
  Theorem L have no instance in any reachable set and are untested.

## What you do

1. **Every [P] statement**, with verdict and the sentence the record may state. Attend to:
   - **The second form of Theorem S2, on which Proposition I and Theorem L rest:**
     |X| ≤ (π²/4)·(A₀ + 2√2·γ_p·N_x/√q), with A₀ = N_x/K + E′, K = ⌊B/2⌋, E′ = 2√(N_x(9 + 6 ln(pB))),
     q = pB/gcd(3δ, pB), γ_p as in Lemma G of `W3/C4-M11.md`. You refereed `W3/C4-M11.md`, and the audit of
     Theorem S2 is `W3/C4-M11-AUDIT.md` or the file the record names (find it; say which statement each of
     them covered). **Was the second form, with this q and these constants, proved and covered there, for
     every prime p (2 and 3 included), every s ≥ 2 and every δ?** Reread that part of the proof now and say
     so step by step; if only the 30·b^s form was covered, re-derive the second form here.
   - Proposition I: the step from the hypothesis to |X|/2; N_x/√q for p ≠ 3 and for p = 3 (q = 3^(s−v));
     the case p | 3δ only through δ; the constants c_p (the list in §3, and "c_p ≤ 284 for every p ≠ 3").
   - Corollary I: every pair of Y, the least valuation, |Y| ≤ B/p^μ.
   - Theorem L: (2) the consecutive triple with span below 2B/(n − 2) and gaps and gcd at least p^μ; (3) each
     of the three estimates in Lemma X3's second form, in particular Q′ ≤ σ³/(4p^μ) and ⌈2w′⌉ ≤ 2 from the
     second part of T₀; (4) |X| ≥ 20 and the cube; (5) every constant (18.95, 18.71, 31.43, 22; 60 + 22p^(1/3)
     ≤ 82·p^(1/3)); the hypothesis s ≥ 2 and where primality enters; whether the statement is empty for
     small s (T₀ > 30·B) and exactly from which (p, s) on it has content; the pinned-parameter sentence
     (find s at the pinned parameters in the line's files as before).
   - Propositions A1 to A3: the piecewise constants of A1 (each interval of t, the first factor and
     ⌈4/(3t)⌉); the expansions in A2 and A3; the classes they are said to settle, with the constants
     (29/3, 350, 20A/3).
2. **Your own programs from the pinned definitions (none of the author's code):**
   - the profile: m(r) and m₁(r) for r = 2, 3, 4, 5, 6, 8 at the sets you reach in minutes (at least (7, 2),
     (11, 2), (13, 2), (5, 3); more if cheap), by a method of your own, and compare with the report's table
     row by row; say whether "exact" is justified (does the author's closure argument hold: the largest X
     with |Y| ≥ r is a joint window class over some r columns?);
   - the second form of Theorem S2 on exact data: for every pair of columns at your sets, the largest class
     against (π²/4)·(A₀ + 2√2·γ_p·N_x/√q); 0 failures expected; report the largest ratio by valuation of δ
     (the bound is weak at these sizes: say how weak), and a mutant that fails;
   - Proposition A1 at a few sets (every progression), and Proposition A2 on every triple with small gaps;
     a mutant each that fails somewhere, or the plain statement that none is in reach.
3. **Is Theorem L tested anywhere?** If no set with T₀ ≤ 30·B is in reach, say so plainly and say what the
   statement rests on (two refereed statements and a pigeonhole). If you can exhibit by construction one
   rectangle with |X| ≥ T₀ at some larger (p, s) (for instance the one-fibre family X = B + (B/p)·{…},
   Y in (B/p)ℤ of the report's (5, 4) example, scaled), check the theorem's conclusion on it exactly.
4. **Your opinion, labelled, one paragraph each:**
   (i) Theorem L closes the range |X| ≥ T₀. A thought of mine, unchecked: a pair-count theorem in y (two
   prefixes with difference d share at most C·(√(pB/d) + √(B·ln B)) columns, by the method of Theorem S2
   applied in y) would give (MF) for |X| ≤ c·p^(1/3)·√(B/ln B), leaving the middle range between about
   p^(1/3)·√B and (pB)^(3/4). Is such a pair count provable with the line's tools, is its form right, and is
   the middle range then the true remaining problem?
   (ii) Can T₀ be lowered with triples y_i, y_(i+j), y_(i+2j) (larger gaps) in step (2) of Theorem L, and to
   what?
   (iii) What does the profile say about what is true: is "a two-fibre rectangle with |Y| ≥ 2 has
   |X| ≤ C·b^(1/3)" a statement worth aiming at, and does anything in the line contradict it?

**A failing step, a counterexample on exact data, a disagreement with the author's profile, or a rectangle
above 30·B·b^(1/3) at a prime base: report it first.**
