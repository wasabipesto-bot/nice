# Brief for the referee of `W3/C4-M7.md` (conjecture 4: Lemmas A to D on runs, Theorem RP, and its consequences: (M) at e = 0 for EVERY base, Theorem C2′ without a condition)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M7-REFEREE.md`; your files: `W3/c4m7-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most two
processes; every PID recorded at the start, children included; one look at a run when it is due; no computation
on ivory, small ones included).

**Why this report needs the slowest reading of the line.** It was written in eleven minutes, and it claims more
than any report before it: Corollary E0 would close (VH) of `W3/C4-M4.md`, so that **(M) at e = 0 would be proved
at every base** (|X||Y| < 2|Y| + 93.4·b^s for every (W\*) rectangle), and Theorem C2 would lose its condition. The
statement (RUN) that I ordered is NOT proved; the author goes around it by counting run points. Its tests used
looser constants than the proved ones. Assume nothing; a gap found now is worth more than a confirmation.

## What is claimed (the report is the authority; read it whole)

- **Dated notes in `W3/C4-M6.md`:** three (two at the [C] sentences on R(c) ≤ 1, one on "seven notes").
- **[P]** Lemma A (a small triple has d₁d₂ < r², r = √(2V/(3h)); a run's gap gcd d_C < r; no runs if 3h ≥ 2V);
  Lemma B (two points of a run on one side of the vertex: (w − u)(|w − z\*| + |u − z\*|) < r²; the vertex lies in
  (−r²/(2d_C), g + r²/(2d_C))); Lemma C ((λ_C − 3hcg)·d_C ∈ g²ℤ; at most 3 distinct run vertices in one Z(c), by the
  spacing of fractions with denominators < r); Lemma D (all runs at one vertex have constants in one coset of
  (g²/δ)ℤ and together at most 6r + 4 points); **Theorem RP** (kub(c) ≤ 17 + (12hg)^(1/3) + 18r, every shape with
  g ≥ P, e = 0 or e = 1 class shapes, any base).
- **[P] consequences:** Corollary E0 (e = 0, every base: kub ≤ 46.7·D; with Proposition R of `W3/C4-M3.md`: (M) at
  e = 0 at every base, constant 93.4); Corollary E1 (e = 1, one class, any base: exponent s + 1/2); **Theorem C2′**
  (b = p^a, e = 1, s ≥ 2, one class: |X||Y| < 2|Y| + (34 + 88.2·b^(1/3))·b^s, no condition).
- **[J]/statement:** the explanation of your three cases at s = 1; (CL) as a statement, no proof.

## What you do

1. The three notes at their places, and that nothing else of the refereed text of `W3/C4-M6.md` changed (say how
   you checked).
2. **Every [P] statement step by step**, with verdict and the sentence the record may state. Attend to:
   - **The ground under Lemma A:** the exact statement of Lemma Z of `W3/C4-M4.md` that gives |S| < 2P′V, its
     hypotheses (V ≤ g/2; g ≥ P), and whether it and Proposition RN of `W3/C4-M6.md` ("all points of a run lie on
     one real quadratic with leading coefficient 3h, equal to ν on the run"; "#isolated ≤ #big + 2"; "#big ≤ 3 +
     (12hg)^(1/3)") hold word for word at e = 0 for every shape, not only for the e = 1 class shapes they were
     refereed for.
   - **Lemma B:** the algebra; "every run has two points on one side at distance ≥ d_C"; the window of the vertex;
     the two side remarks (each side spans less than r; the lone point) and whether anything later uses them.
   - **Lemma C:** is q_C − f integer valued on C exactly; the fraction j_C/d_C need not be in lowest terms: is
     "two distinct values differ by more than 1/r²" still right; the count "< ℓ′r² + 1 ≤ 3" with every inequality
     (strict or not, open or closed window, V ≤ g/2, h ≥ 1); r ≤ 1.
   - **Lemma D:** the coset; "only one T in [−V, V)"; the arcs and their lengths; "a run has two points in one
     open arc, so F(T) > 1"; the number of admissible T; the comparison of the sum with the integral (which
     monotonicity, which first term); each numerical constant; the last line 6r + 4.
   - **Theorem RP:** the assembly and the constant 17; every point is in a run or isolated.
   - **Corollary E0, the chain to (M):** what exactly Proposition R of `W3/C4-M3.md` needs (for which shapes: only
     g ≥ P? pinned and virtual?) and what exactly (VH) of `W3/C4-M4.md` says; does E0 give it; is "(M) at e = 0 at
     every base" then proved, with which constant, for which rectangles; is it consistent with Theorem MP at prime
     powers and with your own e = 0 data (largest ratios of your runs Z and R).
   - **E1 and C2′:** the constants; the use of Theorem C1 after its repair; s ≥ 2.
3. **Your own programs from the pinned definitions (none of the author's code), with the PROVED constants:**
   on every (shape, c) in ranges of your choice, at e = 0 and e = 1, prime powers and composite bases with many
   primes (30, 210, 2310 included), your three s = 1 cases included: d_C < r; the vertex window; the number of
   distinct vertices (is 3 ever reached, or is 2 the truth); run points per vertex against 6r + 4 and in all
   against 18r + 12; kub against 17 + (12hg)^(1/3) + 18r; kub against 46.7·D at e = 0; the C2′ bound. Report the
   largest value of each ratio and where. One mutation test per statement that fails in range, or the statement
   that none exists in reach.
4. **Rectangles, directly:** at e = 0 and composite b, your enumeration of maximal (W\*) rectangles: the largest
   (|X||Y| − 2|Y|)/b^s against 93.4 (it should be far below; a value near or above it is a finding).
5. The explanation of the three s = 1 cases (the symmetry z ↦ g − z): check the identity. (CL): is it a
   well-formed statement, and which K do the known rectangles need (b = 12, 14; 7, 13; the pinned b = 24
   rectangle 736 × 2)? No proof is asked.
6. Not your task: proving (RUN) or (CL).

**A failing step, a counterexample to any [P] statement, or a rectangle above the bound: report it first.**
