# Brief for leg 5 of the line `W3/C4-M*.md` (conjecture 4: rectangles at e = 1)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
You are the author of `W3/C4-M.md` to `W3/C4-M4.md`; all four are refereed and recorded (entry C4.8). State of
the line: (M) is proved at e = 0 for every prime-power base (Theorem MP); at e = 0 and composite bases it is
reduced to (VH); **at e = 1 nothing is proved beyond Lemma LY and the congruence of Lemma AB.** Half of the
pinned parameter sets have e = 1. This leg is about e = 1 only. (VH) is not this leg's task.

**Your report: `W3/C4-M5.md`; your files: `W3/c4m5/`** (names fixed). You edit nothing else. Rules, M4 folder
(`~/claude/w3-c4m/`, at most three processes) and hand-back exactly as in `W3/BRIEF-C4M.md`, sections "Rules"
and "Hand back".

## What is wanted (in this order; stop where a step fails and state the exact missing statement)

Either outcome is a result: a proof of the size bound |X||Y| ≤ C·b^(s+1/3) for (W\*) rectangles at e = 1 (for
a class of bases, prime powers first), or a family of (W\*) rectangles at e = 1 that beats b^(s+1/3). **A family
that beats the bound would be the more important finding (it would reopen the route of C4.5): if you see one,
even at small parameters, report it first and exactly, with the program that finds it.**

1. **Data first.** At e = 1 and small (b, s), every maximal (W\*) rectangle with both sides at least 2 (your
   own enumeration; say exhaustive or not): the largest |X||Y| against b^(s+1/3) and against b^((s+1)/2); and
   the SHAPE of the prefix sets of the large ones: do they lie in one residue class modulo b, or modulo a
   divisor of b, or in few classes? Which gaps occur? Prime b, prime powers, composite b separately.
2. **A lemma on four prefixes.** Your §4 of `W3/C4-M2.md` says that the count of Lemma LY is too weak at
   e = 1 because y < B covers only 1/b of the residues modulo U. Lemma LY has not been used on two triples at
   once. See whether this is right and what its exact form is (my lead, unchecked): for two triples of X with
   second differences z′, z″, Lemma LY gives z′ ≡ BQ′S′ + 3Q′y and z″ ≡ BQ″S″ + 3Q″y (mod U); eliminating y
   gives a congruence between z′ and z″ that does not contain y. For two triples of the same shape, one the
   translate of the other by t: z′ − z″ ≡ 3BQt (mod U), with |z′ − z″| < 2Pb; so whenever 2Pb ≤ B this forces
   b | 3Qt, and then z′ = z″. (It is the third difference of the cube term B·x³, which is constant on a residue
   class modulo b and nowhere else.) State and prove the general four-prefix form.
3. **What it forces on X.** If the lemma holds: which sets X can occur in a (W\*) rectangle with |Y| ≥ 1 and
   many prefixes close together? (For a prime b > 3 a four-term progression of step h would need b | h when
   4b ≤ B.) Compare with the shapes of step 1. A statement of the form "X splits into at most K(b) parts, each
   inside one residue class modulo b (or modulo b/gcd), up to prefixes far apart" would be the aim.
4. **Inside one residue class modulo b.** For x = a + b·t the cube term B·x³ is constant modulo U, and the
   lift is quadratic in t: an e = 0-type situation with other moduli. Does the chain of `W3/C4-M.md` to
   `W3/C4-M3.md` (LY0, AF, S0, K, NB1, R, KP) carry over there, with which g, which window size and which
   constants? What bound does it give for the part of a rectangle inside one class?
5. **The bound.** Combine 3 and 4: what do you get for |X||Y| at e = 1, at prime-power bases first? Where
   does the exponent 1/3 come from, if it comes out? If the argument gives another exponent, say which, and
   compare it with the data of step 1.

## Standards

Labels [P], [C], [J] as before; a statement is [P] only with every step written. Test every [P] statement by
your own exact program on every rectangle or tuple in a range, with one mutation test that fails in range;
say "exhaustive" only where it is. The four reports stay as they are (dated notes only if you find an error
in them: tell me first). A claimed proof goes to the referee before it is recorded.
