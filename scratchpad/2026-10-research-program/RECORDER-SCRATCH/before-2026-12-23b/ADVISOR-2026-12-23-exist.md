# Consultation 2026-12-23: from conjecture 3's proof to existence of a nice number (prefix exist)

*Written 2026-12-23 04:33 UTC by the liaison, alone. Labels: **[V]** verified by me (how stated); **[R]** read and agreed,
not checked line by line; **[A, untested]** the outside model's claim, not tested; **[J]** my judgement.*

- **Why.** An outside written proof (Lean for b = 2^k) gives Pr(X ∩ Y) ≥ (1 − o(1))·b!L^L/(L!b^b) for large admissible
  prime powers. A nice number is X ∩ Y plus "the middle is a bijection onto D", model cost (b − 1)·L!/L^L ≈ e^(−0.2b).
  Question: a route from the proof's tools to the bijection event, a precise obstruction, or a reachable intermediate event.
- **Sources read.** `Z3/READING-PAPER.md` (all); `Z3/READING-EXTENSIONS.md` §1–2; the outside paper
  (`../2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`) §1, §5 (statement and §1–3), §15 (statement), §16, §17
  in full; `MB/PROOF.md` §0–4; `AGENDA/ROUND2-2026-12-22.md`; `PUBLIC/DEAD-ENDS.md` §§1–3a; the 12-22 log for form.
- **Lookup.** The brief's of 2026-12-12 03:06 UTC: `openai/gpt-6.3-astra`, $8/M in, $40/M out. Not repeated (no other
  network call allowed).
- **Model and effort.** `openai/gpt-6.3-astra`, effort high, three turns.
- **Files.** Prompt `2026-12-23-exist.prompt.txt` (3,048 words); replies `.reply2.txt` (1,208), `.reply3.txt` (1,109);
  answers `.astra63-{1,2,3}.txt` (sent back unchanged); raw JSON `.reply-1223-exist-astra63-{1,2,3}.json`. Tests in
  `2026-12-23-exist-tests/`: `t0_budgets.py`, `t0_partition.py` (the director's notes), `t1_finite.py`, `t2_turn2.py`,
  `t2b_gadget.py`, `t3_turn3.py`, each with its `.out`; call logs `turn{1,2,3}.log`.
- **Lint.** Run on the prompt, both replies and answers 1 and 2 before each send: empty every time.
- **Machine.** ivory only, every run under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 300`, one at a time,
  load ≤ 0.15 at each start, each run under a minute. Nothing under /tmp. Nothing of mine left running.

| turn | sent (UTC) | max_tokens | effort | in | out (reasoning) | finish | cost |
|---|---|---|---|---|---|---|---|
| 1 | 03:59:32 | 48,000 | high | 4,954 | 14,855 (7,198) | stop | $0.644 |
| 2 | 04:14:26 | 30,000 | high | 14,599 | 24,335 (8,089) | stop | $1.072 |
| 3 | 04:27:47 | 25,000 | high | 32,722 | 10,621 (5,440) | stop | $0.612 |
| **total** | | | | | | | **$2.328** of $3.00 |

- **Month.** The 12-22 log closed December at about $34.58 of $40; with this dialogue about **$36.91 of $40** (dialogues
  run in parallel, if any, not counted).

## The director's notes, checked before sending

| note | verdict |
|---|---|
| (i) cancellation budgets | **corrected** [V, `t0_budgets.out`, exact to L = 240 and asymptotic sup]: inclusion–exclusion e^(1.2785L) (not "c above 1" only: 1.28); sign-averaging e^(0.4114L) (not L/2); torus e^(0.0896L) (not 0.15–0.2: the Gaussian heuristic gives 0.153, the true large deviation 0.0896) |
| (ii) two precision regimes | agreed [R]; added that the absolute size is not the issue (b^(−δL) ≪ e^(−2.6L)), only which products the tools accept |
| (iii) partition mixture | **corrected weight** [V, `t0_partition.out`, exhaustive at L ≤ 6]: the average is 1[block alphabets disjoint]·∏(d_j)_(a_j)/(L)_(Σa_j), a_j = number of distinct letters per block (not multiplicities) |
| (iv) window route | sent as the director's reasoning; not checked |
| (v) digit sum mod b − 1 | agreed [V, by hand] |

## Turn 1: a word-law obstruction from one hidden bit

**Answer.** Every permutation of D has Σ = s exactly, so Σ ≡ s (mod 2(b − 1)); the model conditioned on the other class
mod 2(b − 1) has no permutations. A multiplicative ANOVA correction V(1 + g) (Lemma 1: g in the span of functions of the
exterior and ≤ k = M/16 central coordinates, phase-coefficient mass e^(−Ω(M)), from max |φ(a/2m)| ≤ 2/π) gives a law μ_D
with: (A) the compulsory congruence and zero permutations; (B) exact agreement outside a central interval J (3L/5) and on
any k inside; (C) power saving on products with ηL small-Gowers factors; (D) relative e^(−cL) accuracy on Fourier-uniform
mask products (so μ(D^L) is the model's); (E) the sparse comparison with the rational projection, power-saving. So the
tools' output classes A–E cannot certify a permutation. Diagnostic statistic T_D = e((Σ − s)/(2(b − 1))).

| claim | test | outcome |
|---|---|---|
| Lemma 1 and the construction (ANOVA bound, frequency count, inversion, normalisation, nonnegativity) | read line by line | **verified by me** (by reading) |
| C, D, E (incl. Lemma 2, both cases; (26) via self-adjointness) | read | **verified by me** (by reading); ε ≈ 2b·e^(−0.014b), so only for b in the thousands |
| finite prediction b = 97, L = 20 | `t1_finite.py`, exact rationals (stdlib, own solver) | **verified**: u > 0, 20u ∈ [0.99371, 1.00602], D^20 ratio 0.998684, masses equal, no permutation |
| the obstruction applies to the proof's actual tools | my reading of the paper's (6): per-digit real-frequency characters have weight O(log b), so the sparse comparison accepts e(z/2m) at every core position | **refuted as a model of the tools** (my argument, accepted by the outside model in turn 2): T_D is unbiased on X ∩ Y, D typical, given the dense estimate for modulated h_D (an assumption: S3's proof uses only U^j bounds) |

## Turn 2: quadratic hidden statistics; the digit-sum local limit theorem

**Answer.** (1) Agrees with the objection. (2) A **quadratic** hidden statistic survives the enlarged classes C+ (small in
every U^j), D+ (rectangle-normalised; literal relative accuracy on all complex products would identify the law), E+
(low-weight sparse comparison), and the fixed-label factorial moments: V = W(1 − H), H = average over a ≠ 0 of
e(a(Q − q_D)/b), Q = Σ z_i² (prime b); per-digit Gauss sums give a power-saving correction (any k/M < 1/2). Thin masks
need the **interval-quadratic** version (r = ⌈log b⌉ quadratic checks on digit intervals; Lemma 2:
E|H_*| ≤ e^(−Ω(log² b)) on Fourier-uniform masks). (3) A coarsened-digit quadratic e(a·⌊d/√b⌋²/q) is orthogonal to all
fixed-degree polynomial phases, so no finite polynomial-phase hierarchy closes the class (needs an inverse-Weyl input).
(4) QW (quadratic digital Weyl sum along cubes, conditioned) would defeat the scalar law; a U^3-type lifting cannot give
it: ‖∏_j e(a x_j²/b)‖_(U³(Z/b^M)) ≥ (C log b)^(−O(M)). (5) The middle digit-sum local limit theorem
Pr(Σ = Σ D | X, Y, D typical) = (1 + o(1))·√(6/(πL)) follows from the extended sparse comparison plus a guard CLT
lemma (needed; ordinary weak convergence of the end-window digit sums suffices).

| claim | test | outcome |
|---|---|---|
| scalar and interval-quadratic obstruction (Lemma 1 power-saving correction, C+ via (15)–(16)/(28), E+ via (17)–(18), Lemma 2) | read | **verified by me** (by reading, not line by line in Lemma 2's conditioning) |
| Test 1: deleting a quadratic residue moves every two-coordinate fiber by < 2.5e-7 | `t2_turn2.py`, exact | **verified**, far stronger: 2.6e-14; per-digit max 0.168 (bound 0.320) |
| Test 2: gadget with equal first and second power sums reaching all 11 coarsened residues | `t2_turn2.py`, `t2b_gadget.py` | **refuted as written** (|D| = 18, not 20: the triples at 8 and 12 overlap); **phenomenon verified** with disjoint shifts 3, 12, 21, 30 (changes 1, 3, 5, 7; all 11 residues); the words are multisets, not permutations, which is all it claims to show |
| Test 3: exact Pr(Σ = 815 | Σ ≡ 815 mod 96) on D^20 in (0.30, 0.34) | `t2_turn2.py`, exact DP | **verified**: 0.31491 vs 0.3175 (ratio 0.992); guard-smoothed 0.3164 |
| coarsened-digit orthogonality (44) | — | **untested lead** (rests on a quantitative inverse theorem for polynomial Weyl sums on boxes) |
| the LLT (59) with the guard CLT lemma | — | **untested lead** (asymptotic; needs the extended sparse comparison uniformly in real t) |

## Turn 3: does a U²-only dense estimate give existence?

**My synthesis (sent).** Torus formula 1[bij] = ∫_(T^D) ∏ e(−θ_a) ∏_i v_θ(z_i), v_θ = e(θ_d)1_D(d); decompose each v_θ
into a low-weight smoothing plus a Fourier-flat remainder; dense terms by a U²-only dense estimate ("Lemma F"), sparse
terms by the proved comparison, reassemble, integrate over θ before evaluating the projection, so every error is absolute
and the budget of note (i) never arises; then the projection of the full bijection indicator needs S4 for a full
permutation.

**Answer.** (1) The torus step and the order "compare uniformly, integrate, then evaluate" are right. (2) My
decomposition (Bohr kernel with power-small weight and power-small remainder) is **impossible**: a v with r generic phases
forces the kernel onto a Bohr box of density b^(−ar/4) (Lemma 1). (3) Repair: threshold ε = (log b)^(−1/3), Bohr rank ε^(−2)
gives |s| ≤ 1, weight b^(o(1)), F(r) ≤ (log b)^(−1/4); so the needed dense statement is **Lemma F′**: products with ≥ τL
interior factors of Fourier supremum ≤ (log b)^(−1/4) have root average ≤ e^(−Kb) for every fixed K, uniformly against the
exterior and end tests (model-true: (log b)^(−τL/4) = e^(−ω(b))). (4) **Full-permutation rational phases** (Lemma 2):
Σ over θ ∈ Θ off (1/(b − 1))ℤ of |E_σ e(θS_σ)| = o(1) for a Fourier-typical alphabet, by private-reservoir swaps
(dense phase configurations, two-block large sieve) and centered-digit coding (sparse ones); gives Π_core(1_bij) =
(M!/b^M)((b − 1) + o(1)), hence the model count, for a lower bound after discarding atypical end alphabets. (5) Barrier for
F/F′: four linear windows x + jh with flat quadratic digit factors (c_j) = (1, −3, 3, −1) have average ≥ c^M (third
differences cancel the phases exactly, no carries), so no generic Fourier-flatness estimate on linear windows can work; the
cubic reduction must retain more. (6) Correction to my analogy: the binary block-11 parity sequence is Gowers-uniform and
known normal along squares, so it is no example.

| claim | test | outcome |
|---|---|---|
| (2) positive smoothing obstruction | read | **verified by me** (by reading; it disproves my step 2 as stated) |
| (3) the (log b)^(−1/3) decomposition | read | **verified by me** (by reading: rank ε^(−2), density b^(−o(1)), Cauchy–Parseval weight bound); the F(r) interpolation step only skimmed |
| A3: the sparse comparison tolerates weight b^(o(1)) per digit | checked against the paper's §17 (6): the cost is charged only on the u + v = O(log_b Z) frequency digits near the core ends | **verified by me** (by reading the paper) |
| (4) full-permutation Lemma 2 | read once | **untested lead**; plausible; it settles the step the reader of the paper had flagged (S4 extended to t ≈ L) |
| (5) four-window resonance, b = 97, two-digit windows | `t3_turn3.py`, exhaustive | **verified**: 14,641 = 121² pairs, 0 progression or phase failures; F(1_I e(c d²/97)) = 0.087 and 0.068 |
| (6) the block-11 parity sequence is Gowers-uniform (fixed orders) and normal along squares | not checkable here (no literature access by rule) | **untested**; it matches my recollection, and it withdraws my "open problem" reduction |

## What to do with it

- **Lead 1 (the first lemma worth a prover): Lemma F′ on roots**, the dense estimate with constant-flatness hypothesis
  (Fourier supremum ≤ (log b)^(−1/4) on τL interior factors) and saving e^(−Kb) for every K. With the proved sparse
  machinery, the (log b)^(−1/3) decomposition and the full-permutation Lemma 2, it gives nice numbers at the model rate in
  large admissible prime powers [A, chain checked by me by reading; nobody has checked it line by line]. Its known enemy is
  (5): the proof must use the specific cubic window configuration, since four linear windows with flat quadratic factors
  resonate. Next step: one prover leg to locate, in the paper's §§11–15, the configuration that survives the two
  Cauchy–Schwarz steps, and decide whether it is a third-difference cube (then (5) kills F′ by this route) or not. Kill:
  the surviving configuration contains x, x+h, x+2h, x+3h with free x, h over a full digit range.
- **Lead 2 (cheap, self-contained, new): the full-permutation rational-phase lemma (Lemma 2 of turn 3).** A checking leg,
  and a small-parameter experiment: Σ over reduced p/q, q ≤ Q, gcd(q, b) = 1, (b − 1)p/q ∉ ℤ, of |E_σ e(pS_σ/q)| for
  every permutation of an alphabet of size 7–9 at b = 31–47. Kill: the sum not decreasing as the alphabet grows at fixed
  density.
- **Lead 3 (intermediate theorem): the middle digit-sum LLT** (59), Pr(X, Y, Σ = Σ D) = (1 + o(1))√(6/(πL))·Pr(X, Y),
  needs the paper's sparse comparison for real-phase digit factors and a guard CLT; new, provable-looking, but buys
  nothing towards the bijection (the quadratic obstruction is compatible with it).
- **For the record (DEAD-ENDS candidate): the obstruction theorem.** No argument whose information about the middle is
  power-saving dense products (factors small in every U^j), relative estimates on Fourier-uniform mask products, sparse
  comparisons with low-weight factors and the rational projection, and fixed-label moments can certify a single
  permutation (interval-quadratic law, turn 2 §3) [A, read by me]. A referee leg should check Lemma 2 of turn 2.
- **Dead:** the director's cancellation-budget framing (i) as the obstruction (it disappears when errors are absolute;
  the real issue is which products the dense estimate accepts); "a finite list of polynomial phases closes the class"
  (coarsened-digit quadratic, untested); my Bohr decomposition with power-small weight (Lemma 1, turn 3); the claim that
  Lemma F reduces to a known open binary problem (the sequence I named is Gowers-uniform).

**Recommendation.** Yes, one first lemma is worth a prover: **Lemma F′** (the constant-flatness dense estimate), preceded
by a one-leg check of whether the paper's surviving window configuration after its two Cauchy–Schwarz steps is a
third-difference cube (if it is, F′ is dead by this route and the program should record the obstruction theorem instead).
Lead 2 is a cheap checking leg worth running in parallel.
