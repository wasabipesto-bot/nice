# N2: odd admissible prime-power bases, from the outside proof of conjecture 1

Report of assignment N2 of `Z12/BRIEF-N.md`. Working files: `Z12/n2/`. Written by one agent of this program, alone.
Labels: **[P]** proved here, **[C]** computed (program and range), **[J]** judgement, **[L]** a lead from elsewhere (a
statement of the outside Lean package or of the outside paper, read by me, not compiled, not re-proved; until
`Z12/AUDIT-LEAN.md` has a verdict every statement about the package is [L]).

## State and next step

- 2026-12-24 05:02 UTC (`date -u`): file created. Read so far: `Z12/BRIEF-N.md`, `TOOLS/IVORY-RULES.md`, the rules of
  `W3/BRIEF.md`, `Z12/CONSEQUENCES.md` in full, the interim `Z12/READING-MATH.md`, the author's README of the
  package. Nothing of the package's Lean has been read by me yet. Nothing is claimed yet.
- 2026-12-24 05:07 UTC (`date -u`): read: the package's `README.md`, `GUIDE.md`, all eight `notes/*.md`, `Joint.lean`,
  `FiniteBound.lean`, `Assembly.lean`, `Bands.lean`, heads of `ClearDyadic.lean`, `SeparationPair.lean`,
  `IntegralCover.lean`, `LowSieve.lean`; `Z3/READING-PAPER.md` in full. Two text censuses made (my scripts
  `n2/census.py`, `n2/uses.py`; outputs `n2/census-pkg.tsv`, `n2/census-gen39.tsv`, `n2/uses-pkg.txt`,
  `n2/uses-gen39.txt`): every declaration naming the family, `Even`, `b = 2^s`, `Dyadic`, and the body lines where
  such a hypothesis is consumed. First finding [L]: the family is CONSUMED (destructured) in about ten leaf
  declarations only; everything else passes it on. Leaf kinds seen so far: (a) the three legal bands
  (`Joint.legal_bands`, 5 ∤ b: a FOURTH band appears for p = 5); (b) 2-part of a denominator divides b^a
  (`clear_dyadic`) and odd denominators coprime to b (`fraction_props`; `fractions` has `u.2 % 2 = 1`);
  (c) |A_b| ≥ b^(L−2) by residues of k mod 4 (`Low.full_sieve`); (d) a block size 2^k dividing b in the net of dual
  functions (`Circle.dual_cover`): for b = p^a with p varying no fixed block size divides b, a replacement is needed;
  (e) the even split of the alphabet (`Perm.alphabet_gap`); (f) b = 2^s handed to the regenerated conjecture-3 layer
  (`Low*`, `Middle*`, `Upper*`, `TierMass.pack`); (g) evenness for the label pairs of conjecture 1 (not needed here).
  The regenerated 39 modules are readable in `Z12/audit-lean/gen39/` (made by our audit); the outside paper is at
  `~/projects/nice/scratchpad/2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`.
- Next step: read each leaf (LowStart, LowMix, LowComplete, PermAlphabet, Compatibility, Diagonal, Sieve, Ratio,
  MiddleBand, UpperComplete, TierMass, gen39 uses of `b = 2^s`), then write §1 (the table).
- Nothing of mine runs anywhere. No PID recorded. The M4 and eventeo were not used.
