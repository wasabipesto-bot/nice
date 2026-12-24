# Referee report on `W3/C4-QS.md` (conjecture 4, leg 2: Theorem I, family G, Lemmas Z and R2)

Brief: `W3/BRIEF-C4Q-REF.md` (rules), the director's message of 2026-12-24 (scope). My files: `W3/c4qs-ref/`
(the script `gzr.py` with my transcription `pinned_ref.py` and the outputs, produced on the M4 in its folder
`w3-c4qs-ref` and copied here). Started 19:06 UTC (`date -u`). No code of the author's was used.

**First line.** The implication of Theorem I is proved (after two small repairs below). It does NOT refute
conjecture 4: a refutation along this line would still need (1) a proof of Proposition E, whose open core is the
author's statement (C) on the prefix side and its marker version on the suffix side, at a density 2^(−o(b)) that
the random-digit heuristic does not give (it gives 2^(−Θ(b))), and (2) the Orthogonal Vectors conjecture itself,
which is a hypothesis, so the result would be "conj4 is false under the Orthogonal Vectors conjecture".

## 1. Verdict table

| # | Statement | Verdict | One line |
|---|---|---|---|
| 1 | Theorem I (Proposition E + `conj4` contradict the Orthogonal Vectors conjecture) | **proved after the repairs I give** | Quantifiers, valid inputs, pass ⇔ orthogonal, read-back, cost cut, simulation all check; repairs: error 1/2 → 1/3 and a rational δ′. |
| 2 | Variant E_det | **proved** (same proof) | Encoding is deterministic, N·d^κ; b ≤ d^κ makes b^k polylog N. |
| 3 | Remark: a sampler of success 2^(−o(b)) at b = O(d) suffices | **proved** (a reading of Theorem I) | The proviso b = O(d) is needed and stated. |
| 4 | Remark (2) of Proposition E: b ≥ 5d − 3 forced | **true but not sharp** | The necessary condition is 2⌊L/2⌋ ≥ d; for odd d it gives b ≥ 5d + 2 (defect 3). |
| 5 | Proposition E itself | **consistent; not proved by anyone** | No trivial obstruction (alphabet count, family sizes) once b is chosen as in defect 3. |
| 6 | Proposition G | **proved as stated** | Holds with and without the factor 3 (P = 3, 3 \| Q included); 605 splits, 0 failures. |
| 7 | Lemma Z and Corollary GZ | **proved as stated** | Count formula, lower bound, zero windows (alone and in pairs), η distinct mod P^s: 0 failures. |
| 8 | Lemma R2 | **proved after a one-word repair** | Needs every prime of Mx to divide b (for gcd(Mx, b − 1) = 1); true for families F and G. |
| 9 | (C) and (E) (where the author stops) | **precise enough to attack, after fixing quantifiers**; (C) **implausible** at 2^(−o(b)) under the random-digit model, (E) plausible | §4 below. |

## 2. Theorem I, step by step against the pinned text

`conj4` (Statements.lean): ∃ δ > 0, ∃ program p, ∃ C, k ∈ ℕ, ∀ b ≥ 2, ∀ X Y with `JoinInput b X Y`:
`RunsWithin p ([b, |X|] ++ X ++ [|Y|] ++ Y) (C·b^k·(1 + max(|X|,|Y|)^(2−δ) + |joinOutput b X Y|))
(fun t => (outputPairs t).Perm (joinOutput b X Y))`. `RunsWithin` = there exist t, c with `RunsTo p (initState
input) t c`, the postcondition, and c ≤ T; c is the sum of the logarithmic step costs of `Machine.lean`.

- **Quantifiers.** δ, p, C, k are fixed first; the base is chosen by the reduction (Proposition E, per d), which
  `∀ b` allows; the OV conjecture's c is arbitrary and enters only through d. Correct.
- **Valid inputs (step 3).** U/b = b^(L−s−1), U = b^(L−s), y < B from (P1), (S1); no repeats because the marker
  part of set(D(x_u)) is A_u (markers outside Z_D) and U₀ has been de-duplicated. Correct.
- **Pass ⇔ orthogonal (step 4).** Mx | x_u, My | y_v give (S1)–(S3) of Lemma S; Theorem P of `W3/C4-Q.md` (proved,
  my report `W3/C4-Q-REFEREE.md`) applied to the one-pair rectangle; (a) from (P2), (S2); (c) from x ∈ I, y < B and
  the residues; and (Z_D ∪ A_u) ∩ (Z_S ∪ A_v) = A_u ∩ A_v because Z_D ∩ Z_S = ∅ and no marker lies in Z_D ∪ Z_S, with
  ⊇ from A_u ⊆ D, A_v ⊆ S. Correct.
- **Read-back (steps 5, 6).** `step` is a function and `RunsTo.done` needs `step = none` while `next` needs
  `some`, so the halting run from `initState input` is unique (induction on `RunsTo`). No orthogonal pair: Z = 0 and
  the run costs ≤ C·b^k·(1 + M^(2−δ)) ≤ T₀ with `t.mem 0 = 0`. An orthogonal pair: the unique halting state has
  `outputPairs` a permutation of a nonempty list, so `t.mem 0 ≥ 1`; a run that does not halt within T₀ is read as
  "yes". The Z-term of `conj4`, possibly N², is never needed. Correct.
- **Cost cut.** T₀ = C·b^k·(2 + M^(2−δ)) with b ≤ κd = O(log N): b^k = (log N)^O(1), harmless. *Repair 1:* δ is a
  real number given by an existential; the simulator must use a rational 0 < δ′ ≤ δ (M ≥ 1 gives M^(2−δ′) ≥ M^(2−δ))
  and an integer upper bound for M^(2−δ′). Trivial.
- **Machine model (step 7).** Logarithmic cost 1 + bit lengths, multiplication/division charged linearly; on a word
  RAM with Θ(log N)-bit words, an instruction of cost c is simulated in O(c log c) word operations with fast
  multiplication and Newton division (standard, e.g. Schönhage–Strassen with an extra log log factor, which is
  harmless), memory in a balanced tree of ≤ T₀ nodes with keys of ≤ c bits: O(T₀ log² T₀) up to the cut. The input
  cells (free in the pinned model) cost O(N·b log b) bits to write. Correct.
- **Time and error (steps 2, 8).** Expected runs per entry ≤ 2^(ε(d)d) = N^(o(1)) because d = ⌈c log₂ N⌉ with c
  fixed; total expected N^(1+o(1)) + N^(2−δ+o(1)). *Repair 2:* stopping at twice the expected time gives one-sided
  error ≤ 1/2; the conjecture's "randomized algorithm" is read with error ≤ 1/3: stop at three times the expected
  time (or repeat). Then time O(N^(2−δ/2)) for every c.
- **Which form of the OV conjecture.** The proof gives, for one ε = δ/2 and EVERY c, an algorithm in dimension
  ⌈c log₂ N⌉; this contradicts exactly the form quoted (C4.4 §1): "for every ε > 0 there is c ≥ 1 such that no
  randomized algorithm …". The proof uses that form and nothing stronger. It would not contradict a weaker form
  that lets the forbidden time depend on c in another way (e.g. only d = ω(log N)).

## 3. Defects

1. Error probability 1/2 (step 8): repair as above.
2. Real δ in the simulator's cut (step 6): repair as above.
3. Remark (2) of Proposition E says "b ≥ 5d − 3 is forced". The all-ones vector needs d ≤ |D(x)| ≤ 2s = 2⌊L/2⌋.
   For odd d and b = 5d − 3: L = d, 2s = d − 1 < d, so Proposition E is impossible at that base (smallest case:
   d = 3, b = 12, L = 3, s = 1, |D(x)| ≤ 2). The necessary bound is b ≥ 5d − 3 for even d and b ≥ 5d + 2 for odd d.
   Proposition E only asks for some b in [5d − 3, κd], so it is not made inconsistent, but the remark (and C4.4
   Proposition Q′'s "b ≥ 5d − 3" as a bound, which is correct as a necessary condition) is not sharp.
4. Lemma R2 "let (Mx, My) be any family": the family conditions constrain only primes of b, so Mx may carry other
   primes and gcd(Mx, b − 1) = 1 can fail. Repair: "with every prime of Mx dividing b". The proof also uses r ≥ 1
   (for U/b ≤ x and M′ + 1 ≤ U, which follows from 3(M′ + 2)U ≤ b^m ≤ U²/b); implicit in "R has r digits, leading
   digit ≥ 1". Otherwise every inequality checks: x ≤ x₀ + M′ − 1, (x₀ + M′)² ≤ R b^m + 3(M′ + 1)U ≤ (R + 1)b^m,
   both squares in [R·b^(m+2s), (R + 1)·b^(m+2s)) hence of equal length with leading digits R.

## 4. Proposition E, (C) and (E)

- **Consistency.** Alphabet: d markers, |Z_S| ≥ 2s + 1 (E(y) of the zero vector plus the window digit 0 under
  Lemma Z), Z_D can be small (D(x) may be short): d + 2s + 1 ≤ b holds for b ≥ 5d − 3. Sizes: 2^d distinct prefixes
  are needed, and family sizes are b^(Θ(s)) ≥ 2^d. Markers must sit in the square string R of Lemma R2 if (C) is
  the route: r ≈ s(1 − 2π) − O(1) entries must hold up to d markers, which needs κ large (b ≳ 10d/(1 − 2π)), allowed
  by "b ≤ κd". No trivial obstruction found.
- **(C) as stated** needs: fixed u (all u, uniformly), marker positions inside R, the share taken over the strings R
  with those markers, and x ∈ I (Lemma R2 does not give I). With these quantifiers it is precise. Under the
  random-digit model the s cube entries must be distinct, avoid R and fall in Z_D with |Z_D| ≤ b − d − 2s − 1:
  probability ≤ ((b − 2s)/b)^s·(collisions) = 2^(−Θ(b)) since s ≈ b/10 is fixed by b and no choice of κ changes
  that. So (C) at density 2^(−o(b)) is **implausible for generic R**: it would need the cube digits of
  x(R) ≈ (R b^m)^(3/2) to be strongly biased, which nothing suggests. The author says the same ([J], §3).
- **(E)** (Target 2, suffix side) needs 2^(b^c) good η among b^(s(π−1/3)) = e^(Θ(b ln b)) zero-window suffixes;
  the random-digit density 2^(−Θ(b)) leaves e^(Θ(b ln b)) of them, so (E) is **plausible**; "together with the
  controlled ones" should name the list (all 2s entries of E(y)) and the set to avoid (Z ∪ {0}).

## 5. Own checks (`gzr.py`)

- **G** (`gzr.py G 300` → `G.out`): every coprime split b = P·Q with P ≥ 3, 7 ≤ b ≤ 300 (605 splits): the family
  conditions without and with the factor 3, |F_y| = P^s exactly, the |F_x| bound in exact integers, and the pinned
  window against win(y) on 2,040 random family pairs (b ≤ 150). 0 failures.
- **Z / GZ** (`gzr.py Z 300` → `Z.out`): same 605 splits; the number of zero-window suffixes by exact integer cube
  root, compared with a direct count where it is ≤ 3,000; the lower bound count³·Q^s ≥ P^(2s); for 13,548 such
  suffixes the pinned window of y alone and of (x, y) with a random x ∈ F_x is s zeros; every count ≤ P^s (η
  distinct mod P^s). 0 failures.
- **R2** (`gzr.py R2 40 400 12` → `R2.out`): every G split of every 40 ≤ b ≤ 400 with 1 ≤ r ≤ s, 12 strings each
  (the smallest b^(r−1), the largest b^r − 1, and 10 random; random residue r₁): 3,576 strings, x in [U/b, U),
  Mx | x, the residue, and the pinned square `commonTop` beginning with R. 0 failures. **Mutation:** the same with
  m chosen so that b^m ≤ M′ (hypothesis broken): 5,772 of 5,772 fail, so the test can fail.

## 6. Not covered, slips, what runs

Not covered: the author's [C] runs (not re-run, as instructed); §5 (the director's four thoughts); the literature
fact about fast arithmetic beyond its standard statement.

Runs, on the M4 in folder `w3-c4qs-ref`, nice 19, one process at a time, busy count 0 before each start: PID 21144
(19:08:43 UTC, G then Z then R2): G finished; I stopped it at 19:10:08 with its child 21146 (read from `ps` by parent
PID) because my cube-root count used a float estimate and a unit-step correction that could not end for large b;
fixed to exact bisection; PID 21300 (19:10:13, Z and R2) finished with marker `MARK_2`. Nothing of mine runs.
Slips: the child PID read from `ps`; the float bug; on ivory only syntax checks and text replacements with
`python3 -I` (under a second, without `nice`).

## 7. Repairs confirmed (2026-12-24, 19:22–19:30 UTC)

Compared `W3/C4-QS.md` with `W3/c4qs/C4-QS.before-repairs.md` (text diff). Only the four repairs and the State
section's repair list changed.

| Defect | Verdict |
|---|---|
| 1 (error 1/2) | **Repaired correctly**: three times the expected time, one-sided error ≤ 1/3. |
| 2 (real δ) | **Repaired correctly**: rational 0 < δ′ ≤ δ, integer T₁ ≥ M^(2−δ′) with T₁ ≤ 2M^(2−δ′) + 1; T₀ still bounds the `conj4` cost; ε = δ′/2 in step 8. |
| 3 (remark (2)) | **Repaired correctly**: 2⌊L/2⌋ ≥ d, b ≥ 5d − 3 (even d) or 5d + 2 (odd d), Proposition E unaffected. |
| 4 (Lemma R2, foreign primes) | **Repaired correctly**: every prime of Mx divides b. |

**The family conditions in §1 without v_p(3).** Right: the old form implies the repaired form of `W3/C4-Q.md` §3
(adding v_p(3) ≥ 0 to a left side only weakens a condition), so it is a stronger, sufficient hypothesis. Theorem I
uses the conditions only to obtain (S1)–(S3) of Lemma S and then Theorem P, which the repaired §3 proves for the
larger class; so the use is consistent. Proposition E could be weakened to the repaired form with no change to the
proof; family G satisfies both forms.
