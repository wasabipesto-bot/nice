# Correction to §0 of `PROOF.md` (2026-12-20)

Recorded 2026-12-20 05:08 UTC by the recorder from `F12S/AUDIT-STATEMENTS-NEXT.md` §2 and `F12S/conj12s/AUDIT-C0-C57.md`.
`PROOF.md` is not edited.

**What is wrong.** §0 ([C12]) says that the forced high digits are digits of n² and n³. At the leading digit a = m this
sentence is false: (a/m)² = 1 has fractional digits 0, while n² begins with m m … .

**What still holds.** [C12] itself (for a nice n = [a]^u[c]^v: u + v = L, v ≤ J(c), u ≤ K(a)) holds at a = m. If u ≥ 3,
then n ≥ b^L − b^v gives b^(2L) − n² ≤ 2b^(2L−u) ≤ b^(2L−2), so n² starts with two digits m and n is not nice. So u ≤ 2,
and u ≤ K(a) by the convention K ≥ 7 (`DAN12/C12/SKETCH.md` records this case).

**In Lean.** `F12S.Next.c12_0_holds` (`F12S/conj12s/F12S/Next/C0.lean`, audited in `F12S/conj12s/AUDIT-C0-C57.md`) proves
[C12] for every b ≥ 3 and closes the case a = m separately. Record: `EXPERIMENTS.md` C12.2 and F12S.5.
