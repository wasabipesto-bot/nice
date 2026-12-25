# Brief for the referee of `W3/C4-M4.md` (conjecture 4, e = 0, any base: the repairs of `W3/C4-M2.md`, Lemma Z, Theorem Z1, Corollary Z1′, the statement (VH))

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
The last job of this series. **Your report: `W3/C4-M4-REFEREE.md`; your files: `W3/c4m4-ref/`** (names fixed). You
edit nothing else. Rules, coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md` (M4 folder
`~/claude/w3-c4m-ref/`, at most two processes; PIDs recorded at the start; no closely spaced status checks:
one look when a run is due).

## What is claimed (the report is the authority; read it whole)

- **Repairs in `W3/C4-M2.md`** (dated notes): your defect 1 (NB1's clause restricted to g ≥ P; for g < P the
  bound 2(P − 1) + g < 6D with your counterexample), h_b in the hard-triple statement, the data attributions.
  Confirm each repair at its place, and that nothing else of the refereed text changed.
- **`W3/C4-M4.md` §1:** `W3/C4-M3.md` does not use the false clause; one exact rewording of Proposition R's
  closing remark. Say whether the rewording is right and whether it should be applied to `W3/C4-M3.md`.
- **[P], any base, e = 0:** Lemma Z (for three points z₁ < z₂ < z₃ of Z(c), the second difference S of ν
  satisfies S ≡ 3hQ′ (mod g²), |S| < 2P′V, S = 3hQ′ − j·g² with j ≥ 0); Theorem Z1 (if g² ≤ (3/2)·h·P·b^s then
  kub(c) < 5 + (12hg)^(1/3) ≤ 9.17·D for every c); Corollary Z1′ (very hard: g ≥ P and g² > P·b^s·max(gcd(3h,
  g²), 1.5h); if no three consecutive prefixes with gaps below |Y|/9.2 form a very hard triple, then
  |X||Y| < 2|Y| + 18.4·b^s).
- **[C]:** exact max over c of kub and direct |Y(triple)| at b = 6, 10, 15, 42, 30, 210, 2310: kub/D at most
  1.0, no growth with the number of primes. **[J]:** an absolute C₀ is plausible.
- **Where it stops:** (VH): an absolute C₀ with max over c of kub(c) ≤ C₀·h·max(α, β) for every very hard
  shape; then (M) at e = 0 for every base with constant 2 + 2·max(C₀, 9.2).

## What you do

1. Each [P] statement step by step, with verdict and the sentence the record may state. Attend to: the
   definitions of Q′, P′ and the sign claim j ≥ 0 in Lemma Z; in Z1 the counting step from the second
   differences to 5 + (12hg)^(1/3) (which pigeonhole, which constant), the passage to 9.17·D, and whether the
   hypothesis g² ≤ (3/2)·h·P·b^s is used exactly as stated; in Z1′ the constants 9.2 and 18.4, the use of
   Proposition R's argument with C₀ = 9.2, and whether "very hard" is exactly the complement of what NB1 and
   Z1 cover.
2. Your own tests: Lemma Z and Theorem Z1 on every shape and c at parameter sets of your choice including
   composite bases; one mutation test per statement that fails in range; Z1′'s bound on your rectangle
   enumeration at composite parameter sets (the largest |X||Y|/b^s there).
3. The sentence the record may state for the whole line at e = 0, after the four reports: what is proved for
   which bases, and the exact open statement.
