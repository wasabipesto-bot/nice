# S2L-R1: what budget does the consumer of the sparse comparison need? (reading leg, 2027-01-01)

Report of `Z12/BRIEF-S2L-R1.md`. One reader, reading only; one Python check of a few lines (nice 19, timeout 20).
Labels: **[V]** checked against the Lean statement and its proof text; **[R]** read and agreed, not checked line by
line; **[J]** judgement. Setting: b = 2ℓ, ℓ an odd prime, ℓ ≢ 3 (mod 5) (the family F₂); H(x) = −x ln x − (1−x) ln(1−x).

## Verdict: THE SMALL BUDGET SUFFICES

The consumer needs CommonSparse only at a budget e^(−c₁b) with c₁ > 0 and the entropy condition below, not c₁ > ln 3.
The ln 3 comes from bounding all 3^b branch weights at once. Nothing downstream needs more than a common rate c > 0.
- **Condition (Lean split, σ = ρ/2):** c₁ > H(ρ/2) + (ρ/2)·ln 2, with CommonSparse at exception density ρ.
- **Condition (free split, restated `near_bound`):** c₁ > H(σ) + σ·ln 2 for some σ ∈ (0, ρ). This holds for every
  c₁ > 0, ρ > 0, since the right side tends to 0 with σ.
- **Against the sketch's rate** (|D(F)| ≤ 2^(|T|/2)·2^(−G/10) + e^(−100b), rate (0.06η − ρ/2)·ln 2):
  **H(ρ/2) + ρ·ln 2 < 0.06η·ln 2.** For every fixed η ∈ (0, 1/20] this holds for all small enough ρ > 0. At η = 1/20 it
  holds for ρ up to 3.78·10⁻⁴ with the Lean split; at the sketch's own ρ = η/(32·10⁶) the left side is 1.8·10⁻⁸ against
  2.1·10⁻³ [V, arithmetic checked numerically]. With a free split every ρ < 0.12η works.
- **Kill criterion not met.** (i) The many-small estimate is a hypothesis at EVERY density and rate (`ManyEstimates`,
  ∀ λ, rate > 0) [V]; that it holds on F₂ is N10's census (it is not one of the four one-prime places) [R]. (ii) No
  downstream step needs the common rate above a constant: only 0 < c ≤ 1 [V].
- **Limits.** This is a statement about what the consumer needs. The sketch (20) itself is NOT checked here and stays a
  lead. Also needed: a restatement of `near_bound`, `common_of_split` and `common_of_character` with a budget parameter
  (and, optionally, a free split). It is not written in Lean [J: each step carries over, see Q1]. Nothing about
  existence at b = 2ℓ is claimed.

## Q1. Which branches use which estimate

**`near_bound`** (statement and body read) [V]. Hypotheses: `SparseComparison D Character ρ` (budget e^(−100b), masks
`Character` off T, |T| ≤ ρb) and `ManySmall D Small (ρ/2) 100`; a word f with f_i = χ + 2w off T, |T| ≤ (ρ/2)b, one χ
with `Character χ`, w `Small`. It writes f = 1·W + 2·G, where W = f on T and χ off T, and G = 0 on T and w off T. Then
`expansion_bound` gives Σ_S 2^|S|·‖D(branch W G S)‖ over all S ⊆ Fin b. For each branch S:
- **|S| ≤ (ρ/2)b:** the sparse comparison, with exceptional set T ∪ S (|T ∪ S| ≤ ρb) and the one χ off it. These are
  exactly CommonSparse's masks (one common character) [V].
- **|S| > (ρ/2)b and S ∩ T ≠ ∅:** the product is 0 [V].
- **|S| > (ρ/2)b, S ∩ T = ∅:** `ManySmall` at density ρ/2 and rate 100, designated set S carrying w [V].
- Total: Σ_S 2^|S|·e^(−100b) = 3^b e^(−100b) ≤ e^(−98b). No finer counting is done [V].

**The split point.** In the Lean it is fixed at (ρ/2)b, tied to the bound |T| ≤ (ρ/2)b. It is not a parameter [V].
Nothing depends on it, though. The branches are bounded one by one, and the only constraints are |T| + σb ≤ ρb
(sparse) and σb < |S| (many-small). So a split at any σ with ρ₁ + σ ≤ ρ (|T| ≤ ρ₁b) works verbatim [J, from the body].
The contour lemma already splits this way: `contour_inputs` picks its density λ after the rate c by `choose_density`,
an exponential tilt [V].

**Is the many-small estimate available at every rate?** Yes, as a hypothesis. `ManyEstimates p` := ∀ λ rate > 0, ∃ t,
∃ d > 0, ∃ N, ∀ b in the family, N ≤ b → `ManySmall (functional p b) (Uniform t d) λ rate` [V]. The same shape holds in
the family form, with Φ in place of the prime-power family; the patches change only the family [V]. It is derived
from `ActualMany` by `many_of_actual` at density λ/2 and rate + 1 [V, statement]. The threshold N and the class
`Uniform t d` depend on (λ, rate) [V].
- The order of choices in `common_of_character` is [V]: (1) the sparse estimate (ρ); (2) `ManyEstimates` at (ρ/2, 100),
  which fixes t, d; (3) `FarEstimate` at ζ = 2·cutoff t d, which gives ρ′, c_far; (4) `near_decomposition` puts w in
  `Uniform t d`.
- CommonSparse's (ρ, c₁) do not depend on t, d. So asking `ManyEstimates` for a larger rate A (in step 2) is free.
  It changes t, d, ζ and so ρ′ and c_far, and no quantity earlier in the chain depends on them [V].
- The many-small estimate therefore holds at every rate at density ρ/2, or at any σ > 0 [V as hypothesis; R on F₂].

## Q2. Every downstream use of the common estimate's rate

- `common_of_split`: needs c ≤ 1 (`hc`). It uses near_bound's e^(−98b) ≤ e^(−cb) and the far case at its own c [V].
- `common_of_character`: sets c = min(c_far, 1) and ρ₁ = min(ρ′, ρ/2) [V].
- `CommonEstimate p` := ∃ c ρ, 0 < c ∧ c ≤ 1 ∧ 0 < ρ ∧ ∃ N, ∀ b, `CommonMask (functional p b) ρ c` [V].
- `discrepancy_of_products` → `coefficient_from_products` (0 < c ≤ 1, 0 < ρ) → `coefficient_from_masks` (same) [V]:
  - inside it, b ≥ L with L > 9/c, so 3 ≤ (c/3)·b (the input of `coefficient_of_indicator`): a threshold only [V];
  - → `contour` (0 < c ≤ 1): `parameters` at ε = c/8 > 0 [V];
  - `contour_inputs` (0 < c): `choose_density` gives λ ≤ min(ρ/2, (c/8)/L) and `subset_cost` gives
    Σ_(|S| ≤ λb) X^|S| ≤ e^(cb/4) [V];
  - `normalized_bound`: B^b e^(−cb) e^(cb/4) plus e^(−100b) [V];
  - `coefficient_rate` (0 < c ≤ 1, 1 ≤ K): the coefficient is ≤ e^(−(1+c/3)b) for b ≥ N(c, K) [V].
- `ManySmall` at density λ(c) and rate 100 + log 4K: supplied by `ManyEstimates` at every λ > 0 [V].
- Every use needs only 0 < c ≤ 1, with thresholds N depending on c [V]. No use needs c above ln 3, 100, a multiple of
  η, or any other fixed constant [V]. The cap c ≤ 1 is harmless, because a smaller rate is always allowed [V].

## Q3. The exact condition, and the sketch

**Restated near bound** [V for the structure, R for the binomial estimate]. Assume CommonSparse(ρ, c₁): masks with one
phased χ off E, |E| ≤ ρb, give |functional| ≤ e^(−c₁b). Take σ ∈ (0, min(ρ, 1/2)), ρ₁ = ρ − σ, and many-small at
density σ and rate A. Then for u = χ + 2w off T, |T| ≤ ρ₁b:
  ‖D‖ ≤ Σ_(j ≤ σb) C(b, j)·2^j·e^(−c₁b) + 3^b e^(−Ab) ≤ e^((H(σ) + σ ln 2 − c₁)·b) + e^((ln 3 − A)·b),
using Σ_(j ≤ σb) C(b, j) ≤ e^(bH(σ)) for σ ≤ 1/2 [R, standard]. Take A = 100.
- With c_near := c₁ − H(σ) − σ ln 2 > 0, `CommonMask` follows at rate min(c_far, 1, c_near/2) for large b, by the
  unchanged `common_of_split` argument with e^(−98b) replaced [V for the rest of the chain, Q2].
- **Exact condition:** ρ > 0, c₁ > 0 and ∃ σ ∈ (0, ρ) with c₁ > H(σ) + σ ln 2. With the Lean's split σ = ρ/2 it is
  c₁ > H(ρ/2) + (ρ/2) ln 2. The brief's form is right for the Lean as written [V]. With a free split the condition is
  only c₁ > 0 [J, on the restatement].
- The other inputs (far estimate, many-small at every rate, contour) put no lower bound on ρ and no bound on c₁ [V].

**The proof's parameters** [V, `Joint.guard`, `Joint.height`, `rootLen`].
- G = `guard p b` = ⌊3η·⌊(b+3)/5⌋⌋ = 0.6ηb + O(1), so 2^(−G/10) = 2^(−(0.06η + o(1))b).
- H = `height p b` = ⌊e^(C₀b)⌋.
- η = p.η, with 0 ≤ η ≤ 1/20 in every statement of the chain.
- ρ (in the consumer) is CommonSparse's exception density; it only needs ρ > 0.

**Sketch against need.** The sketch gives c₁ = (0.06η − ρ/2) ln 2 − o(1) [its claim; its G/10 matches the proof's
guard, V]. So the needed inequality is
  **H(ρ/2) + (ρ/2) ln 2 < (0.06η − ρ/2) ln 2**  (Lean split),  or  **H(σ) + σ ln 2 < (0.06η − ρ/2) ln 2 for some σ < ρ**.
- It can be met. At η = 1/20: every ρ ≤ 3.78·10⁻⁴ (Lean split); η = 1/100: ρ ≤ about 5·10⁻⁵; η = 10⁻³: ρ ≤ about
  2·10⁻⁶. At ρ = η/(32·10⁶): 1.8·10⁻⁸ against 2.1·10⁻³ (η = 1/20) [V, numerical check]. In general, for fixed η > 0 the
  left side tends to 0 as ρ → 0, while the right side tends to 0.06η ln 2 > 0 [V].
- **What constrains ρ from below:** nothing in the consumer [V]; ρ₁ = ρ − σ only needs to be positive.
- **What constrains ρ from above:** the sketch itself. Its minor-arc step needs R = ⌊ρb⌋ small against G/10⁶ (it
  writes R/G ≤ 1/(19.2·10⁶), i.e. ρ ≤ about η/(32·10⁶)) [R, from the sketch's text]. This is compatible, because the
  consumer allows any ρ > 0.
- **What constrains η:** every statement of the chain requires η ≤ 1/20 [V]. The sketch's rate is positive only for
  η > 0. The exterior field needs η > 0 (threshold K > 3840/(3η)) [R, READING-MATH §1.2]. Which η Z12.9–Z12.11 allow at
  b = 2ℓ was not re-read [J: N9/N10 state 0 < η ≤ 1/20].
- The brief's "about 0.04η" is the sketch's margin 0.06η·ln 2 ≈ 0.0416η. The consumer's need lies far below it for
  small ρ [V].

## Consequence for the line

- The outside reduction (CommonSparse at c₁ > 0.3η ln 2 + ρ/(2e) implies a positive-density worst-case digit statement)
  does not bite at the consumer's true budget: that budget can be taken below any positive constant [J, given Q3].
- So the sketch's route stays alive. Its next step is the author and referee leg on (20) that the consultation names.
  That leg, not this reading, decides the line [J].

## What was not read

- The sketch's proof (Sections 3–6 of the second answer). Only its statement, its rate, its ρ-constraint and its §7
  were read.
- The proofs of `ActualMany`, `ActualFar` and `FarEstimate` on F₂ (taken from N10's census, [R]), and `IntegralCover`
  (`Approx`, `Uniform`, `cutoff` bodies).
- `parameters`, the body of `coefficient_of_indicator`, and `remove_phase`.
- The producers of `SparseEstimate` (the bridge).
- `AuxIteration`: its `near_boundAE` is a conjecture-3 auxiliary about offsets of laws, not the consumer. Only its head
  and that lemma were read.
- Of the patches, only the hunks touching `IntegralCharacter`, `IntegralProducts` and `PermMany` were read; none
  touches `Contour`.
- N9-REFEREE and N10-ASSEMBLY were read only in their consumer passages. Of EXPERIMENTS.md, only the headings of Z12.12
  to Z12.15, Z12.19 and Z12.20 were read. READING-MATH was read in §1.3 and §2 only.
