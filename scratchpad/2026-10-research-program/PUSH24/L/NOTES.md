# PUSH24 line L: designer's notes (blueprint L)

Kept current so that a successor can continue. Times are `date -u`.

## 2026-12-12 02:30 UTC: state

- Read: `PUSH24/PLAN.md`, `LEAN610/BRIEF-BLUEPRINT.md`, `LEAN610/BLUEPRINT-10.md` §0–§6.5, `LEAN610/IDEAS.md`,
  `DAN12/C10J/PROOF.md`, `DAN12/C10S/PROOF.md`, all of `LEAN610/conj10/Conj10/*.lean` except the proofs in
  `Bridge`, `Weyl2`, `Binom`; the core's `Basic`, `Arc`, `Phi` (ρ lemmas), `Generic`, `Compare.G_pow_le`,
  `Smooth` (statements), the crude `Params` threshold lemmas, `Flat.U_flat`.
- Scratch package `eventeo:~/research/leanc/scratch-l/` exists and builds (`logs/probe-01.log`, exit 0, nothing
  fetched). `lakefile.toml` = conj10's with names changed plus `[[require]] name = "conj10" path = "../conj10"`;
  `lake-manifest.json` = conj10's with `"name": "scratchL"` and one path entry `conj10` inserted (same shape as
  the `digitsumCrude` entry); `.lake/packages` = links (absolute targets) to each entry of conj10's packages
  directory (the Mathlib family resolves into `digitsum-crude/.lake/packages`, `niceness-conjectures` into
  conj10's clone). First build: 18332 jobs replayed, `Built ScratchL.Probe (31s)`.

## Decisions taken so far (the reasons are in the blueprint)

1. **L1** is proved directly on top of `conj10`'s chain (`chi_compare`, `inversion10`, `card_cong_lower`,
   `final_arith` unchanged): `Hyp10` and `compare10` never use b = 2ᵏ, only `Params` and three lemmas of `Main` do.
   New module `Even` (≈ 330 lines): `D = 506(⌊log₂ b⌋ + 1)`, the core's `stabIndex_log`, same threshold 2^80000.
2. **L2** is proved through an abstract comparison (`Loc`, `Arcs`, `HypL`, `chi_compareL`): a copy of `conj10`'s
   `Expand`/`Compare` with the digit function `f`, the envelope `g`, `ρ` and the arcs as parameters. The block
   function's `Loc` instance comes from the core's `phi` lemmas in base b/m (generalised D4).
3. **Range of m**: the L¹ condition is `(m(⌊log₂ b⌋+5))^447 ≤ b`, i.e. j ≤ k/447 − log₂(k+5) for b = 2ᵏ, m = 2ʲ
   (written: k/2328). Two arguments: (a) levels `T_j = (b^c 2^j)^(r+1)` with `G^(E₁(r+1)) ≤ b^r` (any κ = r/(r+1) < 1
   works; the written κ ≤ 1/3 was a choice), (b) the arc of h₃ from the top coefficient alone (`invTop 3`,
   exponents (10, 26)) and only h₂ from `invTwo` (84, 232): E₁ = 400 + 46 = 446 instead of 800. The inverse theorem
   `invTwo` itself does NOT improve on the written one (2e + f = 400 against 388).
4. **Inversion in m dimensions** by the encoding `code(N) = Σ_c N_c (b+1)^c` and the core's one-dimensional
   `coeff_extract` at modulus (b+1)^m; the model through Mathlib's `Finset.sum_pow_eq_sum_piAntidiag`.
5. **Multinomial without Stirling**: `P(B)² B^(m−1)` is nondecreasing in B (pair r with m − r), so
   `Mcen b m ≥ m!/(m^m √(B^(m−1)))`; the edge shift by `descFactorial` bounds and Bernoulli.
6. **L3** left out of the milestones (cost ≈ 550 lines on top of L2's abstract comparison; crude error
   O(D/√b), not Theorem S's O(1/b)).

## Log

- 02:19 scratch package set up; 02:22 probe build ok.
