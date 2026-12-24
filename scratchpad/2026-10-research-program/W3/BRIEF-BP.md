# Brief BP: the count (B′) of unbalanced nodes, or any other way from depth b/16 to depth b/5 at b = 2q

Written by the director, 2026-12-24. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your report: `W3/TL-2Q-BP.md`; working files `W3/tl2q-bp/` (these names are fixed: they keep the files out of the
public copy). Rules: `TOOLS/IVORY-RULES.md` binds, and the section "Rules (all assignments)" of `W3/BRIEF.md` holds
word for word, with your id `tl2q-bp` (M4 folder `~/claude/w3-tl2q-bp/`, eventeo folder `~/research/w3-tl2q-bp/`,
hold file `~/research/keep-up.w3-tl2q-bp`). eventeo is full of Lean builds today: compute on the M4 if you compute
(read the busy count in a call of its own before every start; never poll a running job: set its end marker and
read it once). Create the report file in your first ten minutes and keep its "State and next step" section
current. Labels [P] proved in your text, [C] computed (program, range), [J] judgement, [L] quoted from elsewhere.
No write-up beyond the report. Times only from `date -u` in the same call.

## Where this stands (read these first, in this order)

1. `W3/TL-2Q-PE.md` (the report you continue; §§2, 3, 4, 5 in full; its notation is yours), with its referee
   `W3/TL-2Q-PE-REFEREE.md` (every statement of §§2 to 4 "proved as stated"; §3 there is Proposition TV, the
   base-free total-variation estimate that replaces the outside paper's [L]; second reading
   `W3/TL-2Q-TV-READER.md`). So "[P given L]" in the report now reads "[P]" for ln b ≥ 2,760.
2. `W3/TL-2Q.md` §§2, 3 (Theorem R, the recursion, the forbidden-list form in §4) and `W3/TL-2Q-REFEREE.md` §13.

In short: b = 2q, q ≥ 5 prime; T_d the number of residues mod b^d whose square and cube have 2d distinct low
digits; M_d the model count. **Proved (TL.2):** |T_d/M_d − 1| ≤ 3·q^(−1/6) for every d ≤ b/16 (Theorem A), by the
contraction Lemma C with the worst-case bound on the letter set; that bound stops at depth 0.067·b. **Theorem B**
carries the one-step relation to every d ≤ (1 − ε)q on the nodes whose letter set is κ-balanced, and **Corollary
B′ (ii)** gives the weak tail law to d ≤ (1 − ε)q from the single statement

  **(B′)  #{v ∈ N_j(2q): U(v) is not κ-balanced} ≤ q^(−2−2log₂(1/ε))·M_j(2q)  for b/16 − n_κ ≤ j ≤ (1 − ε)q.**

(B′) is NOT proved. For existence of nice numbers the depth needed is about b/5 (ε = 3/5; the exponent is above
−3.48). §5 of the report says what was tried: the exact Laplace identity (item 1), why the induction on depth with
random forbidden lists does not close (item 2: the list grows by a ≈ q^κ·log q at each look-back of n ≈ log q
levels, hence by more than b over a linear range), a supermartingale route not attempted (item 3), three routes
that fail (item 4).

Why it matters: the tail law to depth b/5 at b = 2q is the first step of an existence proof of nice numbers in
bases that are not prime powers. Nothing of this kind is known.

## The assignment

Prove the weak tail law at b = 2q on a range of depths reaching b/5: |T_d/M_d − 1| = o(1) uniformly for
d ≤ (2/5)·q, for b large. The expected way is to prove (B′) on the range above for some κ ∈ (0, 1/6) and ε = 3/5,
but any complete route counts, and you may change the definition of "balanced", the parameters, or the form of
Theorem B if the changed statements are proved in your text. If you cannot reach b/5: a complete proof of a
strictly larger range than b/16 (an explicit c > 1/16 with d ≤ c·b) is a real result; so is (B′) on a shorter
range; so is a reduction of (B′) to ONE explicit inequality that is strictly simpler, with the exact reason why
you stop there. A complete proof of less is worth more than a sketch of the whole. A polynomial loss is allowed
everywhere in (B′): the model probability of the bad event is below q·exp(−c·q^κ), so there is room.

## Leads of the director (derived quickly, NOT checked: verify each before use, and say where one is wrong)

1. **Fewer look-backs: a long top block.** In item 2 of §5 the list grows by a ≈ 20·q^κ·ln q each time the
   recursion looks back, and it looks back once per block length n; over the range that is (q/n)·a, which is below
   b/16 as soon as n ≥ q^(2κ), say. Theorem R′ allows every block length 1 ≤ n ≤ m − 1 (m of order d). Question:
   do Lemma C and the proof of Theorem B survive a top block of length n ≈ q^(2κ) or q^(3κ) (the class is then
   taken mod 2^n with 2^n far above b; the factors of Λ at the levels h > log₂ b; the bound D ≤ q^(1−κ) + 2n; the
   trivial bound ε^(−2) on unbalanced nodes; the error term b^(−(d−1)/300))? If the one-digit contraction keeps
   n ≈ log q but the BALANCE is only needed at depths j₀ on a sparse grid (see lead 2), the same counting applies.
2. **Balance on a grid of depths.** |U(v) ∩ C| changes by at most 2 per level. So a node at depth j whose
   ancestor at depth j₀ ≥ j − q^(1−κ)/8 is balanced with half the threshold is balanced. What is then needed is a
   bound for the number of depth-j nodes with an UNBALANCED ancestor at depth j₀, relative to M_j: the unbalanced
   ancestors are few (a Chernoff bound from the Laplace identity at depth j₀), but one must bound how many
   descendants they have compared with M_j/M_{j₀}. The trivial bound loses e^(O(j − j₀)). Is there a bound for the
   number of descendants of a single node at relative depth k of the form (model count)·e^(o(gain))? (Our product
   bound for the whole tree, `W3/P1T-MIDDLE.md`, `W3/P1T-SMALL-PRIMES.md`, is of this kind for the root; for a
   node it would be an upper bound "with a forbidden list" U(v): compare §4 of `W3/TL-2Q.md`.) If the look-backs
   happen only on a grid of spacing q^(1−2κ), there are q^(2κ) of them and the lists grow by q^(3κ)·log q in all.
3. **Only upper bounds with a list are needed, and only up to a polynomial factor.** By the Laplace identity,
   Σ_v (1 − λ)^|U(v) ∩ C| = E_A[T_j(A)]: a bound T_j(A) ≤ q^K·M_j(A) for every list A of at most s letters inside
   one class, with T_j ≥ q^(−K)·M_j, gives the Chernoff bound up to q^(2K). So the inductive statement can be the
   TWO-SIDED TAIL LAW WITH A LIST UP TO A FACTOR q^K (K fixed), which is much weaker than Theorem A's o(1); check
   whether the recursion of Theorem B keeps a polynomial factor from degrading (its multiplicative errors are
   1 + θ̄ with θ̄ summable; the list enters through U ∪ A in Lemma C and through the balance of U ∪ A).
4. **The supermartingale (item 3 of §5 of the report).** A weighted form of Lemma C / Theorem R′ with n = 1 and the
   product weight e^(±λD(v)), D the difference of two sibling class counts: the drift is restoring whatever the
   parity does. The author names the obstacle (the comparison with T_{j+1}/T_j carries the parity bias of the same
   step; the classes at the levels h ≤ 4 need a separate count). This avoids forbidden lists altogether.
5. **Bounded moments are enough in principle** (deviation q^(1−κ) against a standard deviation of √q: a moment of
   order 2p with p·(1 − 2κ) > 5 gives a power saving q^(−5)), but centred moments through inclusion and exclusion
   over avoidance counts need a relative precision q^(−p) that the tail law does not have (item 4 (ii) of §5). A
   positive-weight form of a bounded moment (no cancellation) would do: is there one?

These are leads, not results. If a lead is wrong or leads nowhere, say so early in the report, with the reason.

## Computation (cheap, optional, to guide the proof)

The programs of `W3/tl2q/` (`tl.c`, `tlpe.c`) and of `W3/tl2q-pe/` may be read and reused (say so). Useful: on the
exact trees at b = 22, 26, 34 the share of nodes that are unbalanced at each depth against the hypergeometric
model, and the number of descendants of single nodes against M_j/M_{j₀} (lead 2). Small bases only guide: nothing
computed there is near the theorem's range, say so.

## Hand back

One message in full sentences: what is proved (each statement in full, with its range and constants), what is
computed, what is judgement, the exact place where you stop and the inequality that is missing there, what was not
covered, any slip against the rules, what still runs and where. A claimed proof goes to an independent referee
before anything is recorded: write so that a referee can check each step without you.
