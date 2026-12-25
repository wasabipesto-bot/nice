# Brief for the referee of `W3/C4-M5.md` (conjecture 4, e = 1: Lemma L4 on four prefixes, Lemma TT, Corollary L4p, and the chain inside one residue class modulo b)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
You refereed `W3/C4-M.md` to `W3/C4-M4.md` (recorded as entry C4.8); `W3/C4-M5.md` is the same author's fifth
leg, the first at e = 1. **Your report: `W3/C4-M5-REFEREE.md`; your files: `W3/c4m5-ref/`** (names fixed). You
edit nothing else. Rules, coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md` (M4 folder
`~/claude/w3-c4m-ref/`, at most two processes; PIDs recorded at the start; one look at a run when it is due;
no computation on ivory, small ones included). The author's job `runP` may still run on the M4 in its own
folder: never touched.

## What is claimed (the report is the authority; read it whole)

- **[C]:** no (W\*) rectangle with both sides at least 2 beats b^(s+1/3) at e = 1 in exhaustive ranges (s = 1,
  b = 4 … 60; s = 2, b = 3 … 14; s = 3, b = 3 … 6; pinned b = 22, 23); largest |X||Y|/b^(s+1/3) 0.945, 0.62, 0.46;
  at s ≥ 2 the large rectangles have X in one residue class modulo b, in two (b = 12, 14) or in three (b = 7,
  13: "cube-root triples"); rectangles meeting four or more classes at most 0.16·b^(s+1/3) at s ≥ 2.
- **[P] Lemma L4 (any e):** for four prefixes x₁ < … < x₄ of a (W\*) rectangle with Y ≠ ∅, with V the
  Vandermonde product, cᵢ = V/∏_{j≠i}(xᵢ − x_j), δ = gcd of the cᵢ, c′ᵢ = cᵢ/δ, M₊ the positive mass of the c′ᵢ:
  z = Σc′ᵢH_y(xᵢ) ≡ B²V/δ (mod N) and |z| < M₊U; if M₊·b^e ≤ B then z = 0 and b^e | V/δ. **Lemma TT** (two
  triples, y eliminated; **not tested by the author**). **Corollary L4p (e = 1):** for a prime p | b, every
  stretch of X of length at most (B/(2b))^(1/3) meets at most three residue classes modulo p.
- **[P] inside one class modulo b (x = r + bt, e = 1):** LY0c (a count with g_c = gcd(3bQ_t, b^s)), AFc, Lemma
  Kc (the kub formula with g = g_c), LTc (a carry-free class part has |Y| ≤ 3^(2/3)·b^(1/3)·M_t + 1), Theorem C1
  (|X||Y| < 2|Y| + 2·max(6, 3^(2/3)b^(1/3) + 1, C)·b^s for X in one class if every hard class triple has
  kub ≤ C·D_t), Theorem KPc (prime powers: C ≤ 10.67b + 9.74; so one-class rectangles have |X||Y| < 2|Y| +
  (21.4b + 19.5)·b^s: exponent s + 1).
- **Where it stops:** (Kc-1/3): an absolute C with kub ≤ C·b^(1/3)·D_t for class triples; (CL): a way to
  combine classes. The author's cautions: LY0c has no mutant that fails in range; LTc's b^(1/3) is not reached
  in range; runs runK1 and runL were stopped early.

## What you do (the slow reading; no deadline)

1. Every [P] statement step by step, with verdict and the sentence the record may state. Attend to:
   - L4: integrality of the cᵢ and of V/δ; the identity Σc′ᵢT(xᵢ, y) = B²V/δ for every y; the strict bound
     |z| < M₊U from one half-open interval of length U; "B² | z"; the remark M₊ ≤ 2w³; the case s = 1; what
     exactly is claimed at e = 0 and e = 2.
   - TT: the statement as written (the factor d, the bound, the conclusion), and your own test of it.
   - L4p: is "pairwise incongruent modulo p" exactly what is needed; p = 2 and p = 3; prime powers p^k ‖ b.
   - The class chain: for each of LY0c, AFc, Kc, LTc, C1, KPc: which statement of the e = 0 reports it
     copies, what changes (modulus U = bB, the role of r, the window size), and whether each changed step is
     proved as written. In LTc: where exactly b^(1/3) comes from, and whether it could be a smaller power. In
     C1: which statements it uses and whether "X in one class" is the only hypothesis. In KPc: the constant,
     and whether the bound is better than the trivial one for a one-class rectangle (|X| ≤ b^s and |Y| ≤ b^s).
2. Your own programs from the pinned definitions (none of the author's code): the enumeration of maximal
   (W\*) rectangles at e = 1 at sets of your choice (largest |X||Y|/b^(s+1/3); the number of classes modulo b
   met by X; the three-class rectangles at b = 7 and 13); L4 and TT on every four-set and pair of triples at
   some sets, with e = 0 and e = 2 included; Kc with kub recounted by brute force; one mutation test per
   statement that fails in range, **including one for LY0c and one for LTc** (or the proof that none exists in
   reach).
3. **[J] with exact data, on (Kc-1/3):** the largest kub/D_t over class shapes at prime b as far as an exact
   count reaches (b in the hundreds if the count allows it): does it grow like b^(1/3), like a smaller power,
   or stay bounded? b ≤ 30 does not distinguish 1.3·b^(1/3) from a constant. Say what the extremal shapes are.
4. Not your task: proving (Kc-1/3) or (CL).
