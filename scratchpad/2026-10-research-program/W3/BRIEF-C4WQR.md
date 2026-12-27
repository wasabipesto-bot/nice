# Brief C4WQR: conjecture 4, the proving side: the window query that Theorem K really asks for

From the research coordinator. This brief is not public. One leg, one author; a referee reads the report afterwards.

## Background

Conjecture 4 (a subquadratic join through the middle of the cube) is the only one of the twelve conjectures still
open. On the proving side the record has one reduction, Theorem K (`W3/C4-PROVE.md` §3.4, entry C4.3 of
`EXPERIMENTS.md`): a per-suffix window query WQ at cost |A|^(1−δ₀) + output, after preprocessing |A|^(2−δ₀), gives the
pinned bound on every valid input with M ≥ b²·4^b. On 2026-12-26 a contributed result (C4.24;
`~/projects/niceness-conjectures/contrib/lumen/query-barrier/NOTES.md`, read only; checks `contrib-checks/pr170/CHECK-A.md`,
`CHECK-B.md`) showed that, under the Orthogonal Vectors conjecture, WQ as quantified is false at e = 1, also with the
mask fixed to {1} or with the suffix fixed to y = b. Its gadgets have arrays of at most 2^d entries at bases that grow
with d, every gadget suffix is dead, and the arrays are not classes of the join. So the record says: a query
restricted to the join's own classes, to alive suffixes, or to large arrays is untouched. Nobody has examined whether
that remaining statement is a real target or an empty one. That is this leg.

Related, read as needed: `W3/C4-PROVE.md` §1 (conventions, Lemma 1.1), §2 (Propositions 2.1, 2.2: the classes with
keys (H, r); Corollary 2.3), §3.3 (Corollary 3.3: the pinned conjecture implies an amortised form of the query on
complete lists), §5; `W3/C4-QD.md` and its referee (C4.22: why large all-pass lists refute nothing; the pinned
statement and where it is, named in `W3/BRIEF-C4QD.md`); `W3/C4-REFUTE.md` §§0 to 2 (Proposition E, the sampler).

## Kill criterion (written before the leg)

The line closes, with one paragraph for the dead-ends file, if either holds:
(K1) the gadgets of C4.24, or a modification you construct, refute under the Orthogonal Vectors conjecture the query
     restricted to exactly what Theorem K's proof asks (WQ* below), in the per-query form AND in the amortised form;
(K2) WQ* in its amortised form is equivalent, on the inputs concerned, to the pinned bound itself, with no smaller
     kernel statement in between (then Theorem K is a restatement, not a reduction, and the item is reworded).
It continues only if the leg ends with a strictly smaller kernel statement, stated exactly, that is neither refuted
by (K1) nor circular by (K2), together with a first lemma toward it proved here.

## What is asked

1. **State WQ\* exactly**: the queries that the proof of Theorem K issues and nothing more. The arrays are the classes
   A_c of the prefix list of a VALID input (keys (H, r)); the suffixes are alive; the masks are F = H_c ∪ G(y) with
   H_c ∩ G(y) = ∅ and the residue condition; the ranges are those of condition (i); the input has M ≥ b²·4^b. Give
   two forms: per query (cost |A_c|^(1−δ₀) + out for each query), and amortised (the SUM over all queries of one join
   is at most the bound Theorem K's proof needs). The proof needs only the amortised form: say so with the line.
2. **(K1) Can the gadgets be embedded?** For each restriction separately and then together: can the arrays of C4.24
   (or arrays you build) be classes of a valid input; can the gadget suffixes be made alive; can the arrays be made
   as large as b²·4^b at dimension d = C·log₂ N for every fixed C (the gadget bases grow with d: b ≈ 40d + 102, resp.
   b = 3c² + 9; at |A| ≥ 4^b one needs d of order b or more, so more than one coordinate per digit position or longer
   windows)? Either construct the embedding (and test it by exhaustive computation at the smallest sizes), or prove a
   lemma that names the structural obstacle. A partial embedding that refutes the per-query form but not the
   amortised form is a result: state it.
3. **(K2) Is the remaining statement circular?** Compare the amortised WQ* with the pinned bound on inputs with
   M ≥ b²·4^b: does the pinned bound imply it (Corollary 3.3 does this on complete lists: extend or show where it
   stops), so that the two are equivalent there? If they are equivalent, say what Theorem K still buys (for example a
   data-structure formulation) and what it does not.
4. **The verdict and the next statement.** One of: closed by (K1); closed by (K2); or the smaller kernel statement,
   with its first lemma proved, the first place where you expect it to fail, and a test that could kill it.

Deliver `W3/C4-WQR.md` (at most 300 lines), evidence in `W3/c4wqr/`. If the leg cannot finish all four, finish 1 and
as much of 2 as is solid, and say exactly what is left. A gap you cannot close is returned as a gap, named.

## Rules

- Marks on every statement: [P] proved here in writing, [L] read elsewhere (name the place), [C] computed (name the
  file and say whether exhaustive), [J] judgement. Limits first. Sections "Kill criterion and verdict" and "What was
  read, what was not". Nothing here is a proof or a refutation of conjecture 4, and results about methods in a model
  do not count as progress on it: say what each statement does and does not bear on.
- Everything conditional on the Orthogonal Vectors conjecture is marked as such, with the form used (deterministic).
- Machines: `TOOLS/IVORY-RULES.md` in full (read it first). No Lean, cargo, lake or npm on ivory; eventeo is off and is
  not woken. Python on ivory only under `timeout 20` and only if it ends in a few seconds (this includes edits made
  with Python); anything longer on the M4 (`ssh justin@mayalaran`) inside `~/claude` only, nice 19, at most six
  processes in all, after the busy count
  (`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l` in a call of its own; not at five or
  more). Nothing under `/tmp` or `/dev/shm`, drafts included. Every tool call under ten minutes with an explicit
  timeout; no foreground sleep, no wait loops, no status polling. Never `pkill` or `pgrep -f`. An action the harness
  declines is not done by another route: say so in the hand-back.
- The public working copy `~/projects/niceness-conjectures` is read only: no git command that changes it, no fetch.
  Contributed scripts are read, not run.
- No model names, no absolute home paths and no login names in the report (it may be published). Clock times only
  from `date -u` in the same call. You start no agents.
- Hand back in at most 25 lines: WQ* in one sentence, the verdict on (K1) and on (K2), what is proved, what is open,
  what you did not read, any slip.
