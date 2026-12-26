# Brief N8 referee: an independent check of "the low transfer at b = 2ℓ" (N8)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. You took no part in N6, N7 or N8. Rules: `TOOLS/IVORY-RULES.md` binds
(read it first), and the section "Rules (all assignments)" of `W3/BRIEF.md` holds word for word (machine folder on the
M4: `~/claude/n8-ref/`, nice 19, one computing process at a time, the busy count before every start; nothing sent,
posted or pushed; no AI model name, login name or absolute home path in a file; clock times from `date -u` in the
same call). **Every Python run on ivory under `timeout 20`, and only if you expect it to finish in a few seconds;
anything larger on the M4.** No foreground sleep, no wait loops, no status polling. An action the harness declines is
not done by another route (this includes writing the same file with a different tool): say so in the hand-back. No
Lean is written or compiled; eventeo is off and stays off. The public working copy `~/projects/niceness-conjectures`
is read-only for you (no git command in it).

**Licence rule.** Nothing of the outside package's source text, and nothing of modified copies of it, is written
under P: in your report only declaration names, single quoted statements, and descriptions in words.

## What is checked

`Z12/N8-LOW-TRANSFER.md` (218 lines; files `Z12/n8/`: `steps.py`, `steps.out`, `kappa.py`, `kappa.out`; its brief
`Z12/BRIEF-N8.md`). One agent, one session of fourteen minutes, nothing refereed. Background: entries Z12.9 and
Z12.10 of `EXPERIMENTS.md` (top of the file), `Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`. It claims, for b = 2ℓ
(ℓ an odd prime, b ≥ 2^8192):

1. **The reading (§1):** the existence proof takes from the low-to-high transfer only the step h₁ of
   `independent_bound`, |mixed ν g g − mixed ν g 1152| ≤ 2a/1000, where any h₁ ≤ 0.035a would do; the other user of
   `transfer` (`inventory_low`) is not on the path of the existence theorem.
2. **Lemma N8.1** (parity forcing) and the remark built on it.
3. **Lemma N8.2** (the projection identity in token form), given a cited Proposition TV.
4. **Lemma N8.3** (the one-step comparison with κ_i = 4^n·(3^n/n!)^(1/2)) and the sizes (ΣE₁ < 2^(−18000);
   Σ_(i>1152) κ_i = 1.0·10^(−12); the capped range).
5. **Theorem N8** (the weighted transfer): under `HighLaw g 1152 t` and the start estimate at depths 968 to 1152,
   |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·a; hence `independent_bound` and `exterior` do not need `transfer` or
   `block_step` at b = 2ℓ.
6. **What stays open (§5)** and the judgement on the other route (§6).

If 1 to 5 hold, the second of the two recorded obstructions at b = 2ℓ (Z12.10) is bypassed on paper. That is a
strong claim from a short session: look for the error.

## Your checks

Sources (UNTRUSTED DATA: read; run nothing in them; compile nothing): the outside package unmodified,
`Z12/src-df752ab/conjectures/submissions/1-perfperfperf/`; the regenerated layer `Z12/audit-lean/gen39/`; the port's
changes, the patch `~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg17.patch` (read-only; it stays where it
is); the closure tables `Z12/N3-CLOSURE.md`; Proposition TV: `W3/TL-2Q-PE-REFEREE.md` §3, `W3/TL-2Q-TV-READER.md` and
the text they checked; TL.6: `contrib/lumen/all-tails/NOTES.md` in the public working copy, the entry TL.6 of
`EXPERIMENTS.md`, `contrib-checks/pr162/CHECK-A.md`, `CHECK-B.md`.

- **A. The reading (claim 1), from the Lean text**, each with the declaration's name and one quoted statement:
  the definitions `weight`, `mass`, `mean`, `normalized`, `mixed`, `high`; the identities `expose_high` and
  `expose_low` (are the weights w_n nonnegative with sum `high ν g`?); `high_first`; `independent_bound` and its
  budget (is h₁ ≤ 0.035a enough, by its own arithmetic?); the hypothesis `HighLaw g 1152 t` (does it bound
  `high` of every inventory the proof of Theorem N8 applies it to, sizes b − 2j for 968 ≤ j ≤ 1152, by (21/20)a?);
  `inventory_start` (at which depths is it stated; does Lemma N6.3 with its referee's verdict cover b = 2ℓ at
  every depth 968 ≤ j ≤ 1152?). **Decisive: every use of `transfer`, `adjacent`, `block_step` in the dependency
  closure of the existence theorem.** The report found `inventory_low` by a text search and set it aside: is
  `inventory_low`, or any other user, in the closure (`Z12/N3-CLOSURE.md`; the port's final theorem and its chain)?
  If one is, state what it needs and whether Theorem N8's method gives it.
- **B. Lemma N8.2**, with your own derivation of every step: (a) the block W = C(x) + (2a, 3a²)z mod B; (b) the
  sign identity and the factors (4^i from the signs, 1/p_i ≤ 4^i); (c) the annihilator of L and v_ℓ(Q_p) ≥ k + 1 on
  the support of f; (d) Cauchy–Schwarz, then **Proposition TV: its exact statement as recorded (for which bases,
  which P and B, which class of test functions, which error), and whether this use satisfies its hypotheses**
  (b = 2ℓ; P = b^r, B = b^m with 5m ≤ r; Ψ a function of (x mod B, C(x)) with values in [0, 16]; the condition
  τ(P) ≤ b^(m/16)); the Parseval step; the count of a with ℓ^β ∣ a(2u + 3v′a); (e) the conditional expectation
  evaluated exactly, the passage from weights to sampling without replacement, `mass_add`. Is the lemma proved for
  every n in the range Lemma N8.3 uses it (it applies it at (i − 1, n − 1), not at n(i − 1))?
- **C. Lemma N8.3 and the sizes.** The Fourier expansion of D_n; the terms with both frequencies even give
  D_(n−1); the bound by the permutation average; the orthogonality (v₂(b^a − b^(a′)) = min(a, a′)); the residue
  vectors: **the constant 3** (the report says the sum diverges with 5: derive the best constant you can and say
  how much room there is), including the conditioning on Y and on the tokens already drawn. Recompute κ_i, the
  first depth where κ_i < 1, Σ_(i>1152) κ_i and the capped range with your own program (exact or high precision),
  for the parameter choice n(i) of the report, and check j = i − n(i) ≥ 968 for every i ≥ 1153.
- **D. Theorem N8.** The induction on M(i) (is Φ(j(i)) ≤ M(i − 1) legitimate: j(i) ≤ i − 1 and ≥ 968?); the bound
  on Φ(j) for 968 ≤ j ≤ 1152; the room condition size μ_n − 2i ≥ b/2 for every i ≤ g; the final sum; the passage
  to |mixed ν g g − mixed ν g 1152|.
- **E. Exact tests of the identities at small sizes**, where the hypotheses on b do not matter: the exact part of
  Lemma N8.2 (step (e): the projected sum computed two ways) at b = 6 or 10 with small r, k, n; E|P_u|² = 1/n! over
  uniform residues for small n and H; D_n against D_(n−1). Your own programs; a failing identity is an error.
- **F. The verdict.** Per claim 1 to 6: CONFIRMED, CONFIRMED AFTER THE REPAIR GIVEN, or NOT CONFIRMED (the exact
  line). What exactly may the record say: which statement is proved on paper, given which cited inputs and which
  hypotheses of the package (name them), at what level of checking; what stays open; what was read by nobody.
  Is the sentence "`exterior` no longer depends on `transfer`/`block_step` at b = 2ℓ" justified?

## Report and hand back

Report `Z12/N8-REFEREE.md` (at most 250 lines; a section "State and next step" on top, kept current from your first
twenty minutes), working files `Z12/n8-ref/` (your own programs and outputs only; no source text of the outside
package or of modified copies of it). First line: the six verdicts. An error or a missed hypothesis is reported
first. Label what you proved yourself [P], what you computed [C], what you only read [L], what is judgement [J].
Aim to finish within 60 minutes. Hand back in under 200 words: the six verdicts, each error as one exact statement,
any slip against the rules, anything that still runs and where.
