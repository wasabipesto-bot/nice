# `ArcOK` confirmed (round 12, design Amendment 1, A.2)

Written by the director, 2026-12-24 09:16 UTC.

Builder 4's outline of V3 `arc_hit` against `ArcOK` (`F12S/r12-work/NOTES-4.md`, "V3 outline against ArcOK",
written 09:10 to 09:16 UTC) ends with "ArcOK: sufficient". I read the outline against `arcLen` and `ArcOK`
(`F12S/sketch/round12/R12Defs.lean`, lines 194 to 220): every field of `arcLen` is named with the step of ND §5
that consumes it, the offset between ND's position p and the package's address is settled (a = p − λ; nothing in
`arcLen` changes), and the lift into the window is written out. The outline agrees with the reading audit's
derivation (`F12S/r12-work/AUDIT-R12.md`) and was tested numerically by the builder on nine certificates at i = 58.

**The definition `ArcOK` stands as frozen. The table modules of V2 may be written.**

This confirms the definition's sufficiency for the proof as outlined; it is not a proof of V3. If the Lean of V3
finds a step that needs more than `ArcOK` gives, the builder stops and hands back (design 6.5).
