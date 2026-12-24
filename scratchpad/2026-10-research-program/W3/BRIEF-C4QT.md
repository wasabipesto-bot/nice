# Brief C4QT: conjecture 4, rectangles on which the cube window depends on the suffix alone, beyond separated families

Written by the director, 2026-12-24. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
ivory. You work alone; no subagents. **Your report: `W3/C4-QT.md`; your files: `W3/c4qt/`** (names fixed). You
edit nothing else: the four reports of this line, the referee reports and the record are read, not changed.

## Where this stands (read these first, in this order)

1. `EXPERIMENTS.md`, entry C4.5 (the line in one page, with its limits), then C4.4 and C4.3 for the pinned
   definitions (valid lists, `JoinPasses`, the window, D, E; b fixes L, s, e).
2. `W3/C4-Q.md` §1 (definitions), Lemma S with its hypotheses (S1)–(S3), the separated families, Theorem P.
3. `W3/C4-QE.md` §§0–2 with BOTH director's notes at the head of its State section: Lemma T0 and Proposition T
   (on every separated family Mx·My ≥ b^(s + 2e/3)·3^(−2/3), so |F_x|·|F_y| ≤ 4·3^(2/3)·b^(s + e/3) unless one
   side has at most one entry).
4. `W3/C4-QCE-REFEREE-2.md` §2.6 and §2.7 and its files `t0.py`, `cong_rect.py`, `cong.out`, `t0G.out` in
   `W3/c4qce-ref2/`: **the hole this leg is about.** Proposition T is proved only for rectangles that satisfy the
   HYPOTHESES (S1)–(S3). There are pairs with the CONCLUSION of Lemma S, the congruence
   (C): (b^s·x + y)³ ≡ y³ (mod b^(L+s)), without (S1): b = 14, x = 32, y = 7. Mechanism found by the referee: at
   a prime p ≡ 1 (mod 3) with p ∥ b and e = 1, with z = b^s·x, the factor z² + 3zy + 3y² splits mod p and gains
   the valuation that (S1) would give. Every such pair found for b ≤ 26 has a single suffix. Whether rectangles
   of this kind can beat Proposition T's bound is NOT proved either way.

## The assignment

**Part 1 (the main part; a complete proof of this is the goal).** Call a rectangle X × Y (X nonzero valid
prefixes, Y suffixes in [0, B), as pinned) a *congruence rectangle* if (C) holds for every pair. Classify them
prime by prime: for each prime p | b, describe exactly which pairs of p-adic conditions on X and on Y make
z·(z² + 3zy + 3y²) ≡ 0 (mod p^(v_p(b)·(L+s))) for all pairs, with every case (p = 2, p = 3 with the factor 3,
p ≡ 1 and p ≡ 2 mod 3, v_p(b) = 1 and ≥ 2, e = 0 and e = 1, zero entries, y with v_p(y) above and below s·v_p(b)).
Then prove or refute:

  **(T′)** there is an absolute constant C with |X|·|Y| ≤ C·b^(s + e/3) for every congruence rectangle with
  |X| ≥ 2 and |Y| ≥ 2, at every base b.

If (T′) is false, give the explicit family, its sizes of VALID entries, and say whether Theorem P's reduction
(single-entry conditions plus one disjointness) still holds on it: that would be a new kind of family for (Q)
and is a result. If (T′) is true with a different exponent or only with a factor depending on the number of
primes p ≡ 1 (mod 3) of b, state exactly that. Data before proof: enumerate exhaustively at small bases (all
bases up to where it is feasible, and in any case the bases with a prime p ≡ 1 mod 3, p ∥ b: 14, 21, 26, 35,
38, 39, 42, …) the largest |X|·|Y| over congruence rectangles with both sides at least 2, against the bound,
and separately those that lie in no separated family.

**Part 2 (only after Part 1 is written; data first, then what can be proved).** The reduction of Theorem P
needs less than (C): only that the window of (x, y) is the window of (0, y) for every pair, call it (W). (W)
without (C) happens for single pairs (b = 7, x = 1, y = 2). Enumerate at small bases the largest rectangles
with both sides at least 2 on which (W) holds for all pairs but (C) fails for at least one; then prove what you
can about them (for instance: for fixed y, equal windows for x₁ and x₂ put (b^s·x₁ + y)³ − (b^s·x₂ + y)³ in a
short interval mod b^(L+s); does a rectangle with both sides large force (C)?). One explicit statement with a
proof, or the exact step where you stop, is enough here.

A complete proof of less is worth more than a sketch of the whole. Labels as in the line: [P] proved here in
full, [C] computed (say what is exhaustive and over which range), [J] judgement, [L] read elsewhere. Test every
[P] statement at its smallest instances and at p = 2 and p = 3 before you write its proof, and run one mutation
test per statement. Nothing here is to be called a proof or a refutation of conjecture 4.

## Rules (binding)

`TOOLS/IVORY-RULES.md`, read in full before any command. Ivory is shared and is for reading and writing files
only; a computation over a few seconds runs on the M4, in your folder `~/claude/w3-c4qt/` there (write nowhere
else on it; nice 19; at most THREE processes of yours; read the busy count in a call of its own before every
start and do not start at five or more; no Lean). Nothing under `/tmp` or `/dev/shm` on ivory, drafts included
(your default scratch directory is under /tmp: do not use it). Every tool call under ten minutes with an
explicit timeout; no sleep, no wait loops, no status polling (also not inside ssh); long jobs detached with a
marker file. Kill only PIDs you started and recorded, never `pkill` or `pgrep -f`. Clock times only from
`date -u` in the same call, never typed. No AI model name in any file; "the M4" in files, never its login or a
home path. Nothing pushed, posted or sent. Python on ivory with `-I`. Create the report in your first ten
minutes and keep its section "State and next step" current, so that nothing is lost if you are interrupted.

## Hand back

One message, full sentences, under 400 words: what is proved (each statement in full, with its range and
constants), what is computed (exhaustive or not, the ranges), what is judgement, where you stop and the exact
statement missing there, what was not covered, your slips, what still runs and where. A claimed proof goes to
a referee before anything is recorded: write so that each step can be checked without you.
