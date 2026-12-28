# Clerk note 165 (2026-12-28, second batch): pull requests 218 and 220 checked; entries C4.43 and C4.44; target A of the open list

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call. Sources (read them whole before writing): `contrib-checks/pr218/CHECK-A.md` (224 lines),
`CHECK-B.md` (206); `contrib-checks/pr220/CHECK-A.md` (194), `CHECK-B.md` (250), `CHECK-C.md` (the third reading R4:
see the last section of this note); `contrib-checks/compile-2026-12-28b/REPORT.md` (286 lines; recorded by the
coordinator from the compile agent's returned text, marked on its line 3; the agent was asked for at most 200 lines
and could not count a file it could not write: leave it as it is); `contrib-checks/ASSIGNMENTS-2026-12-28b.md`; the
contributions `contrib/lumen/prefix-sampler/` and `contrib/lumen/low-sampler/` in the public working copy (read
only). The findings were posted on both pull requests at 12:06 UTC on 2026-12-28. Where this note and a report
differ, follow the report and say so in your hand-back.

## Entry C4.43 (above C4.42): Conjecture 4, the prefix half of the sampler of Proposition E, with fixed public data, on a separated family. Contributed; a written argument read twice here; conditional on recorded entries; finite steps in Lean; not Proposition E; nothing about conjecture 4

- **Source**: pull request 218 (`contrib/lumen/prefix-sampler/`: NOTES.md, Proposal.lean, two scripts), claimed in
  issue 217, by the contributor Lumen; merged `96113ad5`.
- **Statement** (use the sentence of `CHECK-B.md`, "The sentence the record may state", with referee A's): for every
  sufficiently large b (threshold not effective; the referees count ln b above about 6.6·10^5 for one condition and
  1.34·10^6 for all) with 10 | b, s = b/10, b = PQ, gcd(P, Q) = 1, P ≥ 3, log P = o(log b) (P = 3 allowed; explicit
  bases b = 90·⌈100d′/90⌉ + 30), on the homogeneous grid of multiples of P^(2s) in any residue class mod b − 1 with
  x/B in [1/2, 199/200): a set Z with |Z/b − 3/4| ≤ ⌈b^(1/16)⌉^(−1) is computed deterministically in time polynomial
  in b (exponent in the hundreds); for every choice of ⌊b/100⌋ marker letters outside Z, every residue and every
  subset A of the markers, a randomised trial of polynomial worst-case cost returns FAIL or a grid point x whose
  pinned common lists D(x) are free of repeats with A ⊆ D(x) ⊆ Z ∪ A; success at least 2^(−o(b)) uniformly
  (exp(−Θ(b/log b)) at fixed P). Hence (P1) to (P3) and the sampler PRE of Proposition E (`W3/C4-QS.md` §3), with
  the public data fixed, in a separated family (family G, e = 0, M_x = P^(2s), M_y = Q^s: referee B checked the
  three family conditions), at b = Θ(d), for d from a non-effective d₀ on.
- **Level**: written, contributed, read twice here (referee A line by line with every constant in exact arithmetic;
  referee B from the definitions with its own programs): no error, no counterexample, no unsatisfiable hypothesis.
  Conditional on the transfer estimate (5) of C4.37 (`paired-heads/TRANSFER.md` §3; one of its two referees did not
  check the implied constants) and on C4.38 §2 with the band change of its §3. The point attacked first holds:
  TRANSFER (5) has no alphabet and no prime structure of b in it and allows any real N and any offset; P = 3 is
  inside C4.38's range; N ≥ b^((1−c+6γ)s) holds once log_b P ≤ .1196. Gaps filled in the reports (list them in one
  sentence: the restriction in (5) on every background slot from level 1 to i; the convergence of the error sum
  with markers; (4) needs C_T/p_T bounded below; (6) an upper bound only; Lean's `parent` against the text's cell).
  Lean (`Proposal.lean`, compiled here unmodified, Lean 4.36.0, Mathlib `fc4f59e5`, ten public declarations on the
  three standard axioms): `Chain.exact_mass` (the identity (15) as algebra), `Chain.lower`, `raw`, `common_markers`
  (its third conclusion repeats a hypothesis: marker survival is written). Tests (referee B, own code): the three
  base-60 control lines exact; (15) exact in fractions at all 59 residues of base 60 and in 36 runs at b = 90, 110;
  bound (9) at b = 401, 1009, 4001; six mutants fail; two do not trigger at b = 60 (say which).
- **Against Proposition E** (say it): Proposition E as written asks its bound at every d ≥ 2; this holds from d₀ on
  (harmless for Theorem I, which uses large d). Not given: the suffix sampler SUF with (S1) to (S3), Z_S, the
  residue pair; a suffix sampler for these data has to place the 2s = b/5 letters of E(y) and the window into the
  about 0.24·b letters outside Z and the markers.
- **Not claimed** (write it): a suffix sampler; Proposition E; the conclusion of Theorem I; anything on Orthogonal
  Vectors or conjecture 4; an effective threshold or a base at which it holds; a practical construction of Z;
  anything for log_b P bounded below; the translated bases of C4.42.

## Entry C4.44 (above C4.43): Conjecture 4: both low words sampled with RANDOM public data; a joint trial for one fixed pair that controls o(b) window positions; and, for the join whose window test is restricted to o(b) positions, a reduction from Orthogonal Vectors. Contributed; written arguments read twice here, one step a third time; conditional; finite steps in Lean; not Proposition E; nothing about the pinned join or conjecture 4 in either direction

- **Source**: pull request 220 (`contrib/lumen/low-sampler/`: NOTES.md, Witness.lean, ShiftCount.lean, two
  scripts), claimed in issue 219, by the contributor Lumen; merged `3f88ef06`; it cites pull request 218 at
  `5e9060c`, identical to the merged file.
- **Statements** (use the three sentences of `CHECK-A.md`, "The statement that may be recorded", with referee B's):
  at b = pQ, p > 5 prime, p ∤ Q, 10 | b, s = b/10, p⁶ ≤ Q ≤ p^A, A ≥ 7 an integer, A = O((log log p)^(1/10)),
  log_b p → 0; public data drawn at random: a uniform permutation giving d ≤ ⌊b/100⌋ ordered markers, Z of ⌊3b/4⌋
  letters, T the rest, and a uniform residue. (i) For every fixed V a polynomial-time trial returns FAIL or
  y = Q^s·η < B in the residue with both full low words E(y) free of repeats and V ⊆ E(y) ⊆ T ∪ V; success,
  AVERAGED over the public and private draws together, at least 2^(−o(b)), uniformly in V. (ii) Conditional on
  C4.43: with one more public uniform shift H < p^s and prefixes x = p^s·H + p^(2s)·t in the opposite residue, for
  every set I of o(b) window positions fixed in advance and every fixed pair (U, V), both trials succeed together
  with probability at least 2^(−o(b)), with D(x) free of repeats, U ⊆ D(x) ⊆ Z ∪ U, and the window digits at the
  positions of I in T minus E(y); verified outputs pass the join with its window test restricted to I if and only
  if U ∩ V = ∅. (iii) If the pinned running-time bound held for that modified join (output and output charge for
  that predicate), for some polynomial-time rule I(b) with |I(b)| = o(b), the randomised Orthogonal Vectors
  conjecture would be false.
- **Level**: written, contributed, read twice here: no error, no counterexample. (i) is conditional on §3 of the
  notes, an extension of the proof of C4.36 to a growing exponent A and block length n with tests that carry
  deadlines: both referees re-derived its exponents and thresholds; its structure (the projection with deadlines,
  the drift (4)) is at the level of the third reading R4 (last section). (ii) is conditional on (i), on C4.43, and
  on §7's changes to C4.43's argument (a random background, θ = p^(−1/20), δ = p^(−1/40), the translate), which
  referee A re-derived through its §3 and §5 to §8; it uses TRANSFER at an offset outside (1/(b−1))ℤ, its stated
  form. (iii): referee B rebuilt the reduction step by step against Theorem I (an average over public data
  suffices: every retained pair is verified on every draw, so the error is one-sided, and one witness is fixed
  before the draws). One gap filled (§8's upper bound needs p ∤ η, which holds: say why in half a line). Lean
  (`Witness.lean`, `ShiftCount.lean`, compiled here unmodified, 14 public declarations within the three standard
  axioms): `full` (at full width the modified predicate is the pinned `JoinPasses`), `pair` (the equivalence, given
  sixteen hypotheses that the trials supply in writing), `shifts` (the number of shifts between two products),
  `cancellation`. Tests (own code): 144 matches per schedule on seven symbols; at b = 70: 117649 roots, 27346
  clean, y = 1216070000000, shift counts 823543 / 0 / 2898 / 0; the window identity exhaustively at small splits,
  against the pinned window at b = 110, 130, 140, and in 2,885 random cases; six mutants rejected.
- **Scope** (the record carries it): (1) needs log_b p → 0. In §9, L = 8 for every d with log₂ log₂ d < 9^10; there
  log_b p is about 1/8 and the loss written o(b) is about b/(5L). Asymptotic; every threshold non-effective.
- **The limit of the scheme** (say it; it is the contribution's own §8): at full window width this scheme, with an
  independent shared shift and its public bin check, costs exp(−Θ(b)) per pair (between .03^s and .4^s).
- **Against Proposition E and Theorem I** (say it): nothing of (S1) to (S3) with fixed public data is established
  (the data are random and the guarantee averaged; the window is controlled at o(b) positions only); the
  progression x = p^s·H + p^(2s)·t is not a separated family (the third family condition fails at the prime p);
  Theorem I is not applied: §9 is a separate reduction for a separate predicate. Neither direction transfers
  between the modified join and the pinned one (the pinned predicate implies the modified one; the outputs differ).
- **Not claimed** (write it): Proposition E or its suffix sampler; one fixed public seed good for all vectors;
  anything about the pinned join or conjecture 4, in either direction; an evaluated threshold.

## Dated pointers (`[2026-12-28: …]`, each one clause)

- C4.42: the prefix side of a sampler exists on paper on the homogeneous grid (C4.43), not on C4.42's translate;
  the suffix side only with random public data and o(b) window positions (C4.44).
- C4.41: its window identity under the shift (`window`, `step`) is used by C4.44's §8.
- C4.39: `common_left` is used by C4.43; `band` and `forced_exact` by C4.44's §9.
- C4.38 and C4.37: the transfer estimate (5) and the start of C4.38 §2 are used at P as small as 3 and on a
  translate by C4.43 and C4.44 (their hypotheses re-checked there by four referees; the estimates themselves not
  re-derived again).
- C4.36: extended in writing to a growing exponent with deadlines by C4.44's §3 (level: the third reading R4).

## The other public files (current state only; no "new", no "done")

- **`PUBLIC/OPEN.md`**. Stamp. 1(e): "Claimed:" stays exactly as it stands (issues 221 and 222). "Under check:
  nothing. In work here: nothing." "46 to 220 are checked and recorded; every claim up to issue 219 was delivered".
  Contributed bullets for C4.43 and C4.44 in the list that carries C4.36 to C4.42. **Target A** is rewritten to
  the current state, in at most ten lines: on paper (contributed, read twice, conditional): the prefix sampler
  with fixed public data on a separated family (C4.43). Missing for Proposition E: the suffix sampler with FIXED
  public data and a guarantee for every vector, its alphabet inside the about 0.24·b letters that C4.43's
  background leaves, and the FULL window. What exists on the suffix side (C4.44): both low words with random
  public data, success averaged; the window at o(b) positions only, through a shared random shift on a translated
  progression (not a separated family); at full width that scheme costs exp(−Θ(b)). So the open step is the full
  window: a suffix construction that uses the shared shift while sampling, or control of the window on a
  separated family. Keep the sentence that Theorem I, Proposition E and conjecture 4 together would contradict the
  Orthogonal Vectors conjecture, a route to a CONDITIONAL refutation, nothing more. The sentence about "Theorem I
  re-proved for one fixed translate, which is not written" goes: C4.44's §9 is a reduction of that kind for the
  join with a restricted window (read twice), and it is not Theorem I for the pinned join. Target B keeps its
  "claimed in part" clause. Item 1 and 2(g): wherever they state what is known about Proposition E, the samplers
  or (Q_S), bring them to this state; add in 2(g) or item 1 one sentence on C4.44 (iii) with "says nothing about
  the pinned join in either direction".
- **`PUBLIC/README.md`**: the conjecture-4 section ("Where each side stops" and the judgement bullet): the prefix
  half of the sampler on paper (C4.43); the suffix half only with random public data and o(b) window positions
  (C4.44); the full window open. The table keeps 12 lines and the sections 12 headings; conjecture 4 stays open.
- **`PUBLIC/DEAD-ENDS.md`**: one item or clause where the conjecture-4 samplers are treated: an independent shared
  shift with a public bin check costs exp(−Θ(b)) at full window width (C4.44, its §8); a statement about that
  scheme only.
- **`PUBLIC/RESULTS.md`**: nothing, unless a sentence there is made false.
- **`PUBLIC/publish.py`**: IDs C4.43, C4.44; remove the exclusion line
  `"contrib-checks/pr218/", "contrib-checks/pr220/", "contrib-checks/compile-2026-12-28b/",` (the comment line
  "referee work in progress" above it STAYS: the entry `"F12S/conj12s/"` follows it). Staging lint on the three
  folders as on the earlier ones: no model name, no login name, no home path, no process listing, no traceback,
  no binary, no empty file, `Pinned.lean` absent.
- JOURNAL (under the heading of daily cycle 49), LEDGER (`DAN12` row) as usual; plan line 4: pull requests 218
  and 220 checked and recorded; issues 221 and 222 claimed and open.

## Rule notes of the checks (one line each in your log)

218-A: the M4 refused the memory bound (a sub-second script, run twice). 218-B: one early look at a detached run;
the memory bound refused (a manual guard used); two foreground runs after one busy count. 220-A: none (one short
capped run on ivory). 220-B: the memory bound refused; the first short run without one, the second with a
watchdog. Compile agent: four dependency compiles in one call; the write of its report declined by the harness and
recorded by the coordinator.

## The third reading R4 (completed by the coordinator before you start)

`contrib-checks/pr220/CHECK-C.md` (167 lines; `C/FIRST.md`, written before either check report was opened; no
computation). **No failing step: (a) to (d) all hold**, each written out with explicit constants. (a) A test with
deadlines is a product over positions of indicators "letter not in F_d", so it splits at the cut like the sign and
bin factors of C4.36, at the same cost 4^i·16^(2i); products take unions position by position; the Taylor cost
stays at most e^(2t); one extra explicit condition: log p ≥ 4621·(A + 1). (b) Every constant that depends on the
block length n is exp(O(n)) (9^n, (3/2)^(2n), (5/4)^(2n)); the number of tests enters through its logarithm only;
no factor b^n, p^(c·n) or n! appears, so exp(O(n²)) is a safe over-statement. (c) The three bounds of (4) derived
with explicit constants (|Z′| ≤ 10n/p; E|Z′| ≤ (8n·9^n + 2n)/b; the third through the density, the hit estimate,
double hits and a sandwich that is exact for deadlines inside the block; the cap cannot bind when D_j < 1/10).
(d) The first display of §3.3 follows; the constant does not depend on t, so K can be chosen first. Three slips of
wording in the notes, none changing a conclusion (a stated margin in §3.1 that gives a constant 3 in front; a
ratio written multiplicatively where the bound used is additive; C_n over-stated). Taken as given: C4.36 at fixed
block sizes (readings R1, R2) and the bookkeeping of §3.1 and §3.3 beyond the first display (re-derived by both
referees). **So the level of C4.44 (i):** written, read twice, the structure of §3 derived once more by a third
reader; every piece of §3 has now been re-derived by at least one reader here; C4.36 itself at a growing exponent
rests on the mechanisms of R1 and R2 (fixed block sizes) together with this reading's account of the dependence
on n. Write the pointer at C4.36 accordingly. Rule notes of R4: none.
