# Assignments, fourth batch of 2026-12-15 (pull requests 52, 54, 56; merged about 19:46 UTC at `70e1f60`)

Brief: `contrib-checks/BRIEF-CHECK.md`. Two referees per pull request: A follows the text and compiles the Lean
files; B starts from the foundations with its own code. The contribution is read in the public working copy
`~/projects/niceness-conjectures/contrib/lumen/<topic>/` (read-only; it is at `70e1f60`). Earlier reports on other
pull requests are open to you, in particular those on the three rows already recorded today, on which these build:
`contrib-checks/pr46/` (b − 1 = 2^e), `pr48/` (3^e), `pr50/` (4·3^j, j ≥ 29), each with three reports, the third of
which (CHECK-C.md) read the proofs of the cited lemmas for a hidden use of primality: XII5 Lemmas 1–9, XII8 §0 and
Lemmas 1–3(a, b, d), XII14 §2 with its prime step replaced, XII2 §0. You may rely on those readings for the cited
lemmas AS USED THERE; where this contribution uses a lemma differently (another modulus shape, another divisor in
Lemma 9, a half-integer centre, a stride), check that use yourself.

Additions to the brief for this batch:
- eventeo is running a multi-hour job that needs up to 8.5 GiB per step and aborts if memory is not free within ten
  minutes. So: your own computations there use ONE process, `nice -n 15`, at most 2 GB of memory (`ulimit -v 2000000`),
  detached with `setsid nohup … < /dev/null > out 2>&1 &` if they need more than ten minutes, PID recorded, polled
  by separate short calls (no foreground sleep). Referee A compiles the contributed Lean files LAST and only if
  `free -g` shows at least 9 GB available at that moment, in a systemd user scope with `MemoryMax=7500M` and
  `MemorySwapMax=0` (pattern: `~/research/leanc/conj6k/build.sh`), in a scratch package made like
  `~/research/contrib-check-pr46-a/lean/` (links to resolved packages; never `lake update`, never `cache get`), one
  attempt; otherwise report "Lean not compiled" and the coordinator will compile it later.
- Where a pull request has a COMPUTED part, you may write your OWN C program from the mathematics (not from their
  code) and run it on eventeo under the limits above. Say exactly which exponents you re-ran in full, which in part,
  and which not at all; if a run is still going at hand-back, name its PID and output file and what success looks
  like: the coordinator will read it.
- None of these pull requests may use the exact run of this program (every base with b − 1 ≤ 16,000,000, not yet
  merged) or a result of another pull request that is not yet recorded; check what each really depends on.

## PR 52: `mixed-bridge` (issue 51; extends pull request 50): the row b − 1 = 4·3^j down to j = 14

Claim: for m = b − 1 = 4·3^j with j ≥ 14 there is no nice two-run number: j ≥ 19 analytically with a finite local
table; j = 14, 15, 16, 17, 18 by end enumeration (`finite.cpp`). By its own account it assumes neither pull request
50 nor the exact run; its analytic conclusion concerns pairs of runs. (Pull request 50 gave j ≥ 29, with binding
inequality 7.1·36²·2592·B·1.1·10⁷ ≤ m in the reset of §2.) Attack first: what changed to bring the analytic
threshold from 29 to 19 (each constant of pull request 50's binding step: which is improved and how; re-derive the
new binding inequality and evaluate it exactly at j = 19 and j = 18); the "three types of windows" and the local
obstruction: the finite local table recomputed by you and compared with the sets in `Local.lean` (299 lines:
say what it proves); `Reflection.lean`: "the short collision criterion including the factor 7.1, and the signed
translated-pair implication (3)": compare its statements with the text's; Lemma 9 "needs the gcd of the square step
with K, which is fixed on the first pass": check that use; the computed part: your own exhaustive end enumeration
at j = 14 (m = 19,131,876) at least, j = 15 if the budget allows, and say what exactly must be enumerated for the
conclusion (which digits, which ends, what counts as certified).

## PR 54: `nine-dyadic` (issue 53): the row b − 1 = 9·2^i, i ≥ 58

Claim: for b − 1 = 9·2^i with i ≥ 58 there is no nice two-run number; written, with computed finite tables that
are part of the argument (`audit.py`, `sweep.py`, exact integers and rationals: §3 leaves 28, 19, 8 positive
(q, |t|) pairs at d = 1, 8, 9; rational cube exceptions; the two sets of `Local.lean`). It allows long ends for odd
multiples of three; §§1–5 give an individual restriction at length ⌈.0888m⌉ "forcing such a digit and the end
table of §6". It does not assume the exact run or pull request 52. New ingredients by its own account: a
half-integer centre, a stride fixing the odd part of the square modulus, a separate estimate at even q, periodic
interval certificates for rational cubes. Attack first: each of those four, derived by you before reading theirs;
the reflection with an integral slope and either sign against XII14 §2; the arc count adapted from pull request
46's §5 (what changes with the factor 9); the three finite lists recomputed by your own exact code (28, 19, 8
pairs) and the residue table against the sets of `Local.lean` and `Half.lean` (say what each file proves); where
i ≥ 58 enters: every inequality that needs it, exactly at i = 58 and i = 57; the end table of §6 and how the
digits with long ends (odd multiples of three) are excluded as members of a pair: trace one such digit through
the whole proof; exact tests of the intermediate claims on real bases 9·2^i + 1 at small i (they are outside the
claim: say what holds and what fails there, and that the failures are consistent with the hypotheses).

## PR 56: `nine-bridge` (issue 55): the row b − 1 = 9·2^i, 21 ≤ i ≤ 57

Claim: for m = 9·2^i with 21 ≤ i ≤ 57, every end except possibly at x = m − 3 has length below ⌈.0888m⌉; hence no
nice two-run number in those bases. Route: a necessary list (§§1–3, valid for every i ≥ 21: three reflection
centres remove the even-denominator case at digits prime to three; a pair of centres reduces that case to a test
on 2Z elsewhere) that leaves finitely many candidate digits, then a finite computation for exactly i = 21 … 57
(`bridge.cpp` proposes pairs of indices; `verify.py` recomputes the digit sets by modular exponentiation and checks
them in arbitrary-precision integers; 2,717,574 digits are disposed of; the digit m − 3 is retained and its end
length left undetermined). It does not rely on pull request 54. Attack first: the logic "a necessary list for a
long end" (if an end is long then the digit is in the list): every step of §§1–3 derived by you, with the nested
subgroup bounds (.467, .465, .448 for d = 1, 8, 9) recomputed; why m ≈ 10¹⁸ at i = 57 is within reach (the list's
size must not grow with m: bound it yourself and compare with 2,717,574); the retained digit x = m − 3: why "no
nice two-run number" still follows when its end length is undetermined (which other fact excludes it as a member
of a pair: find the step, check it); the certificate for one disposed digit: what exactly proves its end is short
(a repeated digit inside the window: recompute several by your own big-integer code at i = 21, 30, 44, 57); your
own generation of the candidate list from the mathematics at i = 21 and one large i, compared with what their
programs would produce (read their code to understand the format; do not run it) and your own disposal of every
candidate at those exponents; and an independent brute-force check at a small i outside the claim if one is
feasible (all digits of base 9·2^i + 1 for some i ≤ 16: which ends are long, is the list complete there?).
`Centres.lean`: say what it proves.
