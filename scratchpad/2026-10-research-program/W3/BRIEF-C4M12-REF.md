# Brief for the referee of `W3/C4-M12.md` (conjecture 4, e = 1, prime bases: triples meeting two fibres; runs; the windows at a rational column; (NF′) in doubt; (NF_k))

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M12-REFEREE.md`; your files: `W3/c4m12-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md` and `W3/BRIEF-C4M11-REF.md` (M4 folder
`~/claude/w3-c4m-ref/`, at most two processes of yours, the busy count read first and no start at five or more;
the PIDs of the programs themselves recorded at the start; no computation on ivory, a fit or a text extraction
included; no waiting call: runs detached with a marker and a due time; one look when due; keep the runs to
minutes; nothing copied to the M4 from outside the program directory).

For your information: your report on `W3/C4-M11.md` and the audit of Theorem S2 are recorded and public (entry
C4.14). The author's dated notes in `W3/C4-M11.md` (Part 1 of this leg) went out with a later publication before
you saw them: check them now against the state you refereed, which is the public repository's commit `20fba607`
(`git -C ~/projects/niceness-conjectures show 20fba607:W3/C4-M11.md`, compared with the file in P: a `diff` of
two texts on ivory is not a computation). Anything wrong in them is a finding to be corrected publicly.

## What is claimed (the report is the authority; read it whole, §5 is the continuation written last)

The report is an exploration with four proved lemmas and no theorem about (MF). Its own summary: no rectangle
above 30·b^(s+1/3); no proved family against (NF′); (NF′) in doubt, not refuted.

- **[P] Corollary NF′** (§2): (NF′) with c (a triple of valid prefixes meeting two fibres has at most c·b^(1/3)
  common columns) gives, at a prime base with s ≥ 2, max(2|Y|, 30c·b^(s+1/3)) for two-fibre rectangles and
  (110 + (264.6 + 30c)·b^(1/3))·b^s for all with both sides at least 2.
- **[P] Lemma A12** (the phases of the three pairs of a triple add exactly), **Lemma RUN** (a run of common
  columns of a pair along a step q has at most max(2, 2√(2pB/(3dq²)) + 2) terms when 6dq² + 4pB < pB²; the
  values along the run are an exact quadratic), **Lemma C12** (the exact expansion at the centre).
- **[P] Lemma H** (§5): at a rational column y = (kB + ε)/t, p ∤ t, with u = tx + k:
  n′³/N − n³/N = (u′³ − u³)B/(t³p) + 3d(2u + td)ε/(t²p) + 3dε²/(t²pB), and y is a common column if and only if
  0 ≤ {n³/N} + δ < 1 with δ the difference reduced modulo B to [−B/2, B/2). **Corollary H** (aligned pairs, with
  its parity clause).
- **[P] Corollary NF_k:** (NF_k) with c gives max((k − 1)·b^s, 30c·b^(s+1/3)) for two-fibre rectangles; and the
  remark that k − 1 = s + 1 is not an admissible constant at the pinned parameters (s of the order b/10).
- **[C], exhaustive:** the largest number of common columns of a two-fibre triple at s = 2 is 3, 5, 3, 5, 8, 7, 4, 8
  at p = 7, 19, 23, 29, 31, 37, 41, 43; the triples at 31 (6826, 7038, 7540; columns 475 to 482), 37 (48633,
  48926, 49625; 909 to 915) and 43 (5507, 6081, 6449; 919, 921 to 927). **Pending** (the author's runs end about
  18:30 UTC and it adds the rows as a dated note): p = 47 and the s = 3 sets.
- **[C], lower bounds from a targeted search** (pairs aligned at B/2, B/3, 2B/3): 8, 10, 14, 11, 14, 20, none, 24
  at p = 61, 97, 151, 211, 307, 409, 509, 613; the triples at 409 (16010361, 16089199, 16132991; 20 columns
  around B/3) and 613 (34970939, 34982160, 35207662; 24 columns, 22 of them within 34 of 2B/3).
- **[J]:** the director's count (about 1.1·b^((s+1)/6) common columns for a two-fibre triple, b^((s+1)/(3(k−1))) for
  k prefixes); no family is constructed; the two obstacles named in §5.

## What you do

1. **Every [P] statement**, with verdict and the sentence the record may state. Attend to:
   - Lemma RUN: the hypothesis 6dq² + 4pB < pB², the "+2" and the gap case, "run" defined exactly (consecutive
     terms of the progression, or terms with gaps?), the constant against the author's own tests ("0 failures
     against the sharper cap (+1)": which cap is proved, which is tested).
   - Lemma H: the expansion from t·n = uB + ε; the criterion for a common column (the reduction modulo B, the
     case B ≥ 3, the two directions, the boundary cases δ = 0 and {n³/N} + δ = 0 or 1); that it needs no
     hypothesis on fibres and holds for every s ≥ 1. Corollary H: the parity clause for every t, not only
     t = 2; the two hand checks at p = 31 (R = 8 for the pair 6826, 7038; R = 14 with K odd for 7038, 7540).
   - Corollary NF′ and Corollary NF_k: exactly what Theorem S2 and Theorem F1 (a) give; the case |X| < k; the
     constants. **The remark on the pinned parameters:** find in the line's own files (`W3/BRIEF-C4M.md`,
     `W3/C4-Q.md` §1, `W3/C4-M.md`) what the size bound (M)/(MF) requires of the constant (absolute? uniform in
     s?) and what s is at the pinned parameters; say whether the author's sentence is right.
   - The claim "cross-fibre alignment needs a cube root of unity, so p ≡ 1 (mod 3)": is it proved, and for
     which statement exactly? (p = 29 and 41 have two-fibre triples with 5 and 4 common columns.)
2. **Your own programs from the pinned definitions (none of the author's code):**
   - the five named triples at p = 31, 37, 43, 409, 613: the windows from the definition in exact integer
     arithmetic, the exact set of common columns, and that each triple meets two fibres;
   - your own exhaustive maximum of the common columns of a two-fibre triple at s = 2 for the primes you reach
     in minutes (you had 7 to 23; 29, 31, and 37, 41, 43, 47 if you can): an independent value at p = 47 is
     welcome, since the author's is still running;
   - Lemma H and Corollary H on random and on exhaustive small cases, t = 2, 3 and one further t; Lemma RUN on
     every pair at two small sets; one mutation test each.
3. **The data and the exponent.** Say what the two tables do and do not show (the second is a lower bound from
   a search with fixed parameters: d ≤ p², |R| ≤ 2t⌈√p⌉, three centres). Is "the data do not decide between 1/3
   and 1/2" the right reading? If you can raise a lower bound at one prime between 100 and 613 with a few
   minutes of your own search, do; it is not required.
4. **Your opinion, labelled as such, in one paragraph each:** (i) does the count behind b^((s+1)/6) hold up as
   a heuristic, and what would it say at the pinned parameters; (ii) if (NF′) and every (NF_k) with bounded k
   are out, which single statement should the line now aim at for (MF) at prime bases (for example a bound of
   the form |Y| ≤ C·b^(s+1/3)/|X| for two-fibre rectangles, or a count of X for r columns), and which of the
   proved lemmas (S2, RUN, H) is the tool for it.

**A failing step, a rectangle meeting two fibres above 30·b^(s+1/3), or one of the named triples not being what
the report says: report it first.**
