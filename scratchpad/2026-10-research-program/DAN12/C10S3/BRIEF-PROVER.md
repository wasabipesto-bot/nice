# Brief: prove a local limit theorem for the digit sum of cubes when the base grows like a power of log N

You are a prover (analytic number theory: exponential sums, digit functions, local limit theorems). Work alone:
spawn no subagents. Write only your deliverables (`PROOF.md`, `check.py`, `check_out.txt`, `NOTES.md`) inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S3/`; do not edit `SKETCH.md`, this
brief, `probe.py` or the probe outputs; no scratch files anywhere else. Edit files with the file-editing tool,
not with shell commands. Python (`python3 -I`, `nice -n 19`, at most 2 processes, a few CPU-minutes) for
numerical checks only. Touch no git repository, push nothing, contact no website. Take times from `date -u` at
the moment you write them. **If the harness declines a tool call, stop that step and say so in your hand-back;
do not do the same thing by another tool.**

## Read first

1. `SKETCH.md` here: the statement aimed at, the six points where it differs from Theorem S, the kill criterion.
2. `../C10/PROOF.md`, all of it (the proof everything builds on; three independent readers; take its lemmas as
   proved but check that each one's statement covers your use).
3. `../C10S/PROOF.md` (Theorem S, yesterday: the digit sum of n² and n³ on A_b: the shifted envelope, Lemma 6.2′
   with the threshold τ ≤ 1/(b + 1), Lemma U for sums of uniform digits, the edge average) and `../C10J/PROOF.md`
   (Theorem J: how the threshold T₀ = bᵐ and the edge length are scaled with a parameter m). Both were checked;
   cite them by lemma where their statements cover your use.
4. `probe_*.out` here: sampling at small bases (the lattice structure and the 1/√w edge effect).

## The theorem to prove

b = 2ᵏ. For w ≥ 1, 𝓘_w := {n ∈ ℕ : b^(w−1) ≤ n³ < b^w}, n uniform on 𝓘_w, s₃(n) := the sum of the w base-b digits of
n³, ν(s) := P_{n∈𝓘_w}(n³ ≡ s (mod b − 1)), U_w(x) := the probability that w independent uniform digits sum to x.

**Theorem S₃.** For every real A ≥ 1 there are explicit k₀(A) and w₀(A) such that for every b = 2ᵏ with k ≥ k₀(A),
every w with w₀(A) ≤ w ≤ b^A, and every integer s with |s − w(b − 1)/2| ≤ C·b·√w (C in an explicit range):

  |P_{n∈𝓘_w}(s₃(n) = s) − (b − 1)·ν(s)·U_w(s)| ≤ ε(b, w, C)·(b − 1)·ν(s)·U_w(s) + E_add(b, w),

with ε → 0 as w → ∞ (uniformly in b, k ≥ k₀) and E_add = o(w^(−1/2)·b^(−1)) (so that the additive error is
negligible against the main term whenever s is a cube residue mod b − 1; ν(s) ≥ 1/(b − 1)·(1 − small) then). State
it in whatever explicit form your proof gives; what matters is: main term (b − 1)ν(s)U_w(s), relative error
tending to 0 with w, the range w ≤ b^A for every fixed A, and explicit constants or effective conditions with
the binding ones named.

Corollary to state: in terms of N := b^(w/3), the theorem covers every base b = 2ᵏ ≥ max(2^(k₀(A)), (log N)^(1/A)) (make
the exact inequality precise), that is, bases growing like an arbitrarily small power of log N.

## The director's reading of what changes (verify, do not trust)

The six points of `SKETCH.md`. In particular:
- **Windows.** No periodicity. On W_J (θ = J/(b − 1) + θ′, |θ′| ≤ 1/(2(b − 1))) the model has, at the middle
  positions, the local function d ↦ μ(θ′)·e(Jd/(b − 1)), with transform μ(θ′)·φ₁(t − J/(b − 1)); it equals
  μ(θ′)^(#mid)·e(θ′Σ^edge(n))·e(J·n³/(b − 1)) because the digits of n³ sum to n³ modulo b − 1. Check the envelope for
  both the true factor φ₁(t − θ) and this model factor on W_J (both are shifts of φ₁ by a point within
  1/(2(b − 1)) of J/(b − 1); the envelope is C10S's g′ translated by the cell of J/(b − 1); its sum is unchanged).
- **Arcs on W_J.** Rational r of denominator ≤ b^K. Either bⁱr ≡ J/(b − 1) (mod 1) for all i ≥ K (then the middle
  factors of both are within the Lipschitz bound of μ(θ′)), or positions with ‖bⁱr − J/(b − 1)‖ ≥ τ recur among
  any K′ consecutive i, K′ explicit (apply the argument of C10S Lemma 6.2′ to r − J/(b − 1), a rational of
  denominator ≤ (b − 1)b^K; note that its "dyadic" case is exactly bⁱr ≡ J/(b − 1)); then both middle factors are
  ≤ 0.96 at such positions. Uniformity in J is essential: the final sum is over b − 1 windows.
- **Transfer.** n = N₁ + m, 0 ≤ m < M := #𝓘_w; apply C10 Proposition 4.5 to P(m) = α(N₁ + m)³. State and prove the
  replacement of C10 Lemma 6.1 (denominator and width of the rational approximation to α in terms of T), with
  the size of M against b^(w/3).
- **Parameters.** The target is of size about √(6/(πw))·(b−1)ν(s)/b·… ≥ c·w^(−1/2)/b; the additive error must be far
  below it for w up to b^A: T₀ = bᵐ with m chosen from A, edge length D from m and log_b w (the telescoping is
  over up to w middle factors), and the L¹ condition κ ≤ 1/3 of C10 (the envelope sum is C10S's, below C10's G).
  Say which condition fixes k₀(A) and which fixes w₀(A).
- **Inversion.** Sum over the b − 1 windows; Σ_J e(J(n³ − s)/(b − 1)) = (b − 1)·1[n³ ≡ s]; outside the windows'
  centres the model is ≤ 0.96^(#mid); then P(n³ ≡ s, Σ^edge = v) against ν(s)·P(Σ^edge = v): an elementary counting
  lemma (n mod b − 1, n mod b^D and the leading digits of n³ are jointly equidistributed up to an explicit error
  in terms of b^(2D)/M; note gcd(b − 1, b) = 1); then C10S Lemma U and its edge average.

## Rules of the proof

- **Complete, or a precise gap.** If a step does not go through, stop and write exactly what fails, what would
  be needed, and what weaker statement your argument does prove (for example w ≤ b², or s restricted to residues
  with ν(s) ≥ 1/(b − 1), or an additive error only). A precise gap is a good result; a proof with a soft step is
  not.
- Cite the three earlier proofs by lemma number where you use them unchanged, with one line on why the
  hypotheses hold. Everything that changes is proved in full. Nothing else is cited except standard facts you
  name.
- **Write every inequality in the form you actually use and check it at its extreme points** (signs for negative
  arguments, "=" against "≤", strict against non-strict at 0, constants rounded in the safe direction,
  cross-references). The last two proofs each had such slips.
- `check.py`: a numerical check of every new or changed lemma at parameters where it can fail, written so that a
  false lemma makes it exit non-zero; include the probe's numbers against your final formula at small b as a
  sanity check of the statement (they are far below the theorem's range).

## Deliver

`PROOF.md`, `check.py` with `check_out.txt`, and `NOTES.md` (at most 300 words: what is proved, with which
constants; what changed against the sketch; every point you are less than sure of, most doubtful first). Hand
back a summary of at most 250 words: proved or gap, the statement exactly as proved, the doubtful points.
