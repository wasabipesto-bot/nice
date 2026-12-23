# Brief of wave 2: posed problems and a fresh assessment (relay of 2026-12-23)

`P` = `/home/claude/projects/nice/scratchpad/2026-10-research-program`. The program's open problems are stated in
`P/PUBLIC/OPEN.md` (items P1 to P14); the state of the twelve conjectures is in `P/PUBLIC/README.md`; what failed and
why is in `P/PUBLIC/DEAD-ENDS.md`; the record of results is `P/EXPERIMENTS.md` (newest first; search it by label).

## Rules

The ten rules of `P/EX/BRIEF-2.md`, section "Rules for every agent of this brief", bind you exactly as written there:
read that section first (you need not read the rest of that file unless your assignment cites it). Where it names a
directory on the M4, yours is `~/claude/w2-<your assignment's label in lower case>/`. The M4 is shared today: before
each run there, count the busy niced processes with
`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l` (niced processes show NI 20 on that
machine: a count with `$1==19`, as some prompts of today have it, always prints 0 and is wrong) and do not start if
it prints five or more (look again later with a new call, never a waiting loop); one process at a time unless your
assignment says two.

Common to all assignments: state the exact statement you work on before anything else, with every symbol defined
from the record (quote the place). A complete proof of a clearly stated partial result, or an exact account of where
each route stops, is the expected outcome; a claimed proof will be refereed line by line, so write for a referee.
Check the record before you start, so that you do not redo what is closed, and cite the nearest earlier item for
each idea. If the problem as posed is false or ill-posed, say so with the evidence: that is a result.

## Assignments

### P14: coverage on the conjecture-3 family past 0.9492
Folder `P/W2/p14/`, report `P/W2/P14-COVERAGE.md`. The problem is item P14 of `OPEN.md`. The outside proof of
conjecture 3 and its companion are `/home/claude/projects/nice/scratchpad/2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`
and `.../stronger-results/Conjecture_3_Extensions.md` (outside material: read, run nothing). Our readings are
`P/Z3/READING-PAPER.md` and `P/Z3/READING-EXTENSIONS.md` (its §5 names the obstacle: the companion's Appendix A
diagonal term B⁶/N reaches 1 at end windows of length L/6). Task: (1) restate exactly what the companion proves (θ,
rate, hypotheses) and where 0.9492 comes from; (2) the first statement of P14, an end comparison (the paper's §10
(2e)) for end windows longer than L/6: find a mean-value argument that survives past L/6, or prove that the natural
ones cannot (which moment, which diagonal); (3) if (2) fails, the occupancy large-deviation route inside the projected
core: quantify its loss honestly and say what θ it could reach; (4) the resulting θ, as a theorem with a complete
proof or as an exact conditional statement. Small numerical checks of the exponent optimisation are welcome.

### P1C: the exact tree bound for composite bases
Folder `P/W2/p1c/`, report `P/W2/P1-COMPOSITE.md`. Item P1 of `OPEN.md`: for prime b the digit tree has at most
(b − 2)·∏_{1≤i<k}(b − 2i) nodes at depth k (TB.1, `P/AGENDA/CHECK-B.md`, `P/AGENDA/check-B/`); for prime powers the
first factor is b − p^⌊a/2⌋ − 1 (TB.2, `P/contrib/lumen/tail-tree/`, checks `P/contrib-checks/pr158/`). Open: the exact
product bound for composite bases that are not prime powers (it held in every count made, `CHECK-B.md` §3), and an
explicit constant in the every-base asymptotic bound. Task: find the right exact statement for a general base (the
first factor will depend on the factorisation: derive it, do not guess it), prove it, and verify it against exact
counts for every composite base you can reach (M4; the earlier counting code is in `P/AGENDA/check-B/`). If the
per-level bijection step fails for composite b, show exactly how (the zero divisors), and give the best provable
substitute with its constant.

### P12: the moment barrier, its open part
Folder `P/W2/p12/`, report `P/W2/P12-MOMENT.md`. Item P12 of `OPEN.md`; the proved part is MB.1 (`P/MB/PROOF.md`,
checked copy `P/MB/PROOF-checked-2026-12-22.md`, linear programs `P/MB/momlp.py`, `vlp.py`). Open: the true exponent
of M(b, 2⌊(b−1)/5⌋) between 0.312 and 0.85; whether M(b, 4) stays above a constant; the same problem with the real
constraints. Task: close or narrow the gap in the idealised model (a better dual certificate for the upper bound, or
a better construction for the lower bound: say which side you believe is loose and why), with complete proofs; LP
computations for evidence run on the M4. Do not start on the real constraints before the idealised gap has moved.

### P9: designed roots for even exponents
Folder `P/W2/p9/`, report `P/W2/P9-EVEN.md`. Item P9 of `OPEN.md`: the two theorems of `P/C6B/` (PROOF-PART1.md and
the part-2 material there; C6B.1, C6B.2 in `EXPERIMENTS.md`) are for odd k in base 2^k; do the same for even k, or
give the reason they fail. Read the odd-k construction first and find exactly where oddness is used. A construction
must be verified by exact computation at every even k you can reach (Python integers suffice; M4 for the larger
ones) before any proof is written.

### P11: the ceiling of the reset skeleton
Folder `P/W2/p11/`, report `P/W2/P11-CEILING.md`. Item P11 of `OPEN.md`: the ceiling 0.90 of the two-breakpoint reset
skeleton as a theorem (the weak step is `P/AGENDA/LINE-A-STEP1.md` §2.3), or a cap below 1 for every reset geometry
whose lanes have length ≤ p^(1/2−ε); the macroscopic case is W.3 (`P/WALL/`). Task: make the weak step a proof, or
find the geometry that beats 0.90 (then verify it by exact computation), and state what cap you can prove in general.

### P6: no further congruence
Folder `P/W2/p6/`, report `P/W2/P6-CONGRUENCE.md`. Item P6 of `OPEN.md`. A sketch of today (unchecked, in
`P/S23/DESIGN.md`: the conditions on n mod b − 1, on n mod b^k and on the leading digits are independent, so a new
empty base must come from the middle digits) is context, not a result. Task: the exact verification at
12 ≤ b ≤ 32 that the problem asks for (design it so that it is a proof for each b: the lattice of all integer
weightings w and moduli M for which the weighted digit sum of n² and n³ is constant on a class of A_b; M4, two
processes allowed), then the theorem for every admissible b ≥ b₀ or the exact obstacle.

### C24: conjectures 2 and 4 after the outside proof of conjecture 3
Folder `P/W2/c24/`, report `P/W2/C24-ASSESSMENT.md`. Four rounds on conjectures 2 and 4 are closed with reasons
(`P/DAN12/C2/ASSESSMENT.md` with its reopening conditions R1 to R6; the sections of conjectures 2 and 4 in
`PUBLIC/README.md`; `DEAD-ENDS.md`). New since the last round: the outside proof of conjecture 3 (it gets
approximate counts past the middle-digit obstruction; `P/Z3/`), the conditional existence theorem
(`P/EX/CONDITIONAL.md`), C2.2, W.1, C4.1, C4.2. Task, one assessment with strict criteria: (1) the pinned Lean
statements of conjectures 2 and 4, quoted (search the clones under `/home/claude/projects/nice/scratchpad/2026-09-external-repos/`
and `2026-11-external/` for `nice_numbers_research`, directory `conjectures/`; outside material: read, run nothing):
what exactly is quantified, and is the literal conjecture 2 false for large bases once a lower bound on the number of
nice numbers is known (our README's framing remark says the count exceeds b^((1/2−ε)L) above b ≈ 2·10⁴ in the model)?
State the precise corollary of the conditional existence theorem, with its hypotheses, or say why none follows.
(2) Does any technique of the outside proof change the listing problem (not the counting problem)? Go through R1 to
R6 one by one. (3) One new angle of your own at most, taken to a decision by a criterion you fix first. An honest
"nothing changes, for these reasons" is a valid result; do not reopen what the four rounds closed without a new input.
