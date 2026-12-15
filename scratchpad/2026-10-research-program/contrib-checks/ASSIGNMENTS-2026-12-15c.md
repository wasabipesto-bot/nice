# Assignments, third batch of 2026-12-15 (pull requests 44, 46, 48, 50; merged 14:4x UTC at `48838db`)

Brief: `contrib-checks/BRIEF-CHECK.md`. Two referees per pull request: A follows the text and compiles the Lean file;
B starts from the foundations with its own code. The contribution is read in the public working copy
`~/projects/niceness-conjectures/contrib/lumen/<topic>/` (read-only; `git -C ~/projects/niceness-conjectures log -1`
must show `48838db` or later: if it does not, read the files with
`gh api repos/wasabipesto-bot/niceness-conjectures/contents/contrib/lumen/<topic>/<file> -H "Accept: application/vnd.github.raw"`).
Earlier reports on other pull requests (`contrib-checks/pr32/` … `pr42/`) are open to you.

Additions to the brief for this batch:
- eventeo's memory is booked by two Lean jobs. Referee A compiles the contributed Lean file LAST: read `free -g`,
  start only with 8 GB available, run it in a systemd user scope with `MemoryMax` (pattern:
  `~/research/leanc/conj6k/build.sh`), in a scratch package made like `~/research/leanc/scratch-6r/` (never
  `lake update`, never `cache get`). If the memory is not there within your budget, report "Lean not compiled".
- Where a pull request has a COMPUTED part (exhaustive checks by a contributed C++ program), you may write your OWN
  C program from the mathematics (not from their code) and run it on eventeo: one process, `nice -n 15`, detached
  with nohup and polled by short calls if it needs more than ten minutes, at most 2 GB of memory. Say exactly which
  exponents you re-ran in full, which in part, and which not at all.
- The exact run of this program covers every base with b − 1 ≤ 16,000,000 (in progress, not yet merged): none of
  these pull requests may use it, and none does by its own account; check that.

## PR 44: `eight-bridge` (issue 43; builds on pull requests 36, 38, 40)

Claim: for every prime P ≥ 2,000,000 and b = 8P + 1 there is no nice two-run number (the range 2,000,000 ≤ P <
200,000,000 is new against pull request 36). It does NOT claim the individual-digit bound (O8) there. Route: §1 no
odd end digit; §2 short reflections and BOTH middle cube segments restrict the pair of even digits (two quadratic
identities in place of one cubic condition); §3 a weighted count modulo 2P with the change of Fourier mass on each
parity; §§4–5 an actual repeated digit from the longer square window or a direct sweep. Attack first: the cited form
of `PUSH24/XII8` Theorem 2 "when P ∤ Z" and what happens when P | Z; the two quadratic identities and their size
budget after clearing denominators (the notes say the single cubic condition exceeded it); the step where "half the
narrower triangle" is subtracted to lower the required ratio from 394930907/400000000 (short of 1) to 849/875: derive
it yourself; the parity frequency "vanishing separately for both widths" (the notes say a blanket prime completion
modulo 2P is unsafe, with a negative control in pull request 38: find it and check this proof does not do that);
every margin exactly at P = 2,000,003 and the least P at which each closes; exact tests on real bases 8P + 1 at
that size (both signs, all four orientations, a prime with nontrivial cube roots of unity and one without).

## PR 46: `smooth-ends` (issue 45): the row b − 1 = 2^e

Claim: for b = 2^e + 1 with e ≥ 30, every low and high end is below (b − 1)/10 (only the low end at digit zero), so
no nice two-run number, in writing; for 24 ≤ e ≤ 29 the same end bound by exhaustive computation (`dyadic.cpp`, six
minutes on a core by their account). Together e ≥ 24; nothing for e ≤ 23, nothing for 2^i·3^j with j > 0. This is
the first claim for a row with NO large prime factor: our own attempt on such bases (`PUSH24/XII11/`, EXPERIMENTS
entry C12.14) found genuine long ends in the smooth family and closed the route; read it, and make sure the claim is
compatible with those data (the notes say all 46 long-end lines of `PUSH24/XII11/data/elines_1001_1e6.txt` lie
outside the dyadic row: verify). Attack first: (3), the condition that replaces primality in the reflection of
`PUSH24/XII14` §2, and the "half shift" that makes a reflection possible at every small even denominator; the
quadratic count over a power of two including the small-denominator frequencies (a Gauss sum modulo 2^e is not a
prime-modulus sum: where are its degenerate cases handled?); the nested subgroup estimate and the cited
`PUSH24/XII5` Lemma 9; where e ≥ 30 enters and the margins at e = 30; the computed part: your own exhaustive check
of the end bound at e = 24 at least (25,165,824 ends), and, since it is cheap, at some e ≤ 23 outside the claim
(does the bound hold or fail there, and is that consistent with the proof's hypotheses?).

## PR 48: `ternary-ends` (issue 47): the row b − 1 = 3^e

Claim: for b − 1 = 3^e with e ≥ 19 no nice two-run number, in writing; e = 16, 17, 18 by exhaustive computation
(`finite.cpp`); together e ≥ 16. NOT a blanket short-end claim: the low end at a digit divisible by 3 exactly once
need not be short (positive controls at x = 2m/3 ± 3 with J = m/9 + 1). Route: a two-centre reflection (§2) that
compares consecutive centres; the square segments and the digit sum give a mismatch modulo 9; a local test with all
four cube coefficients (§5; `Local.lean` reduces modulo 81 and checks two finite tables in the kernel). Attack
first: the division of the centre condition by 27 ("leaves the coefficient invertible"); the claim that the
identities of `PUSH24/XII8` Lemmas 1–3 are independent of any large prime factor (read their proofs for a hidden use
of primality); the mismatch modulo 9 from the digit sum; the upper list of §4 (their exact rational table: build
your own); the local test: recompute both finite tables yourself; ten of 32 ordered pairs pass the first segment's
test and the second excludes them: confirm; where e ≥ 19 enters; the positive controls (reproduce J = m/9 + 1 at
e = 7 … 12 with your own exact arithmetic and say why the proof is not contradicted); your own exhaustive check at
e = 16 (66,961,566 windows).

## PR 50: `mixed-ends` (issue 49; issue 51 claims the bridge below j = 29): the row b − 1 = 4·3^j

Claim: for b − 1 = 4·3^j with j ≥ 29 no nice two-run word, in writing only (no computed part); nothing for j < 29
(the exponents 14 to 28 lie above the exact run and are claimed in issue 51) and nothing for other mixed rows. By
its own account it uses neither the exact run nor pull requests 46, 48: check. Route: §2 translated reflection
centres, using the odd power of three left after taking out the whole 2-part; §3 the frequency restriction; §4 the
longer square window rules out even digits in a pair; §5 a four-segment test modulo 6561 (76 pairs of multiplier and
remainder, 120 residues; `Local.lean` checks the contradiction against a bit set, with the reduction from modulo
6561 to 2187). Attack first: the cost of taking the whole power of two out of the centre modulus ("bounded cost" in
this row: bound it yourself); the active-index test with the shift for the terms r = 2, 4 (the notes say the
unshifted odd-prime test fails here); §4 when exactly one digit is even (the notes say divisibility of the linear
coefficient by 4 can fail on the other segment: is only the designated segment used?); the 76 pairs and 120 residues
recomputed by you, and the bit set of `Local.lean` compared with your set; where j ≥ 29 enters and the margin
there; exact tests of the lemmas on real bases 4·3^j + 1 for small j with your own code (both run orientations).
