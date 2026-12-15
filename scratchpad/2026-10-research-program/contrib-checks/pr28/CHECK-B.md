# PR 28 (`long-prefix`), referee B

Referee B (Claude Opus 5.5), 2026-12-15, started 05:00 UTC (`date -u` 05:00:05). Worked alone; no Lean compiled
(referee B); no contributed script run; referee A's files not read. Working files: `pr28/B/` (`FIRST.md` written
before the proofs, with the foundations; `tree_exact.py`, `tree_sis.py`, `checks.py` and their `out_*.txt`).

## Verdicts

- **`GREEDY.md` (prefix lemma (G)): PROVED AS STATED** (a written proof at the usual level of implicit constants
  "≪", all of which are explicit in principle; no step fails; slips below are presentational).
- **`PROOF.md` (Theorem): PROVED AS STATED, given (G)** and C10U Theorem A (d = 2) and Lemma 1.2, which are quoted
  exactly (checked against `DAN12/C10U/PROOF.md` §0.2 table row d = 2: Q ≤ 2⁶δ⁻², ‖Qγ‖ ≤ 2¹⁶δ⁻⁶M⁻²; Lemma 1.2 l.210).

## Statements that may be recorded

**(G).** For every α ∈ (0, 1/2) and every s = s(b) with s/b → α (all integer bases b → ∞):
#{a < b^s : the 2s digits digit_i(a²), digit_i(a³), 0 ≤ i < s (zero padded), are pairwise distinct}
≥ b^s·exp(b(∫₀^{2α} ln(1 − x)dx − o(1))). The count is already attained inside a ≡ b − 1 (mod b²). The o(1) is
uniform for s ≤ α*b, α* < 1/2 fixed; it is not evaluated (the proof's error decays like b^(−e^(−Dα*)/3) for an
unevaluated constant D, plus a probabilistic step). This is the independent model's exponential rate from below.

**Theorem.** Let θ* = 1 − (3/5)e^(−3/5) = 0.6707130183…, c* = 2/5 + (3/5)ln(3/5) = 0.0935046257…. For every θ < θ*
and c > c* there is B (effective in principle, never evaluated) such that for every b ≥ B with b mod 5 ≠ 1 and
every residue r mod b − 1, at least exp(−cb)·#{n ∈ I_b : n ≡ r} roots n ∈ I_b with n ≡ r have D(n) ≥ θb and the
2s low digits of n², n³ pairwise distinct, s = L − 1 − ⌈b/√ln b⌉ (s/L → 1). In particular (θ, c) =
(0.670713, 0.093505) is allowed (both strict: margins 1.8·10⁻⁸ and 4.7·10⁻⁷; the Bonferroni order needed for
0.670713 is j ≥ 8). Hence conjecture 6 in existence form for every θ < θ*, for b ≥ B(θ) — **not** at b ≥ 2^100:
even the leading-order bound 2s/b + (1 − 2s/b)(1 − e^(−g/b)), with s/b ≈ 1/5 − 1/√ln b and g/b ≈ 3/5 − 2/√ln b,
exceeds Lean's 0.6405 only for ln b ≥ 3568 (`checks.py` §5); at b = 2^100 it is 0.41. The T = b/√ln b cut makes
s > 0 only for ln b > 25.

## Foundations (what this adds; details in `B/FIRST.md`)

C6/PROOF.md (θ = 0.635) and Lean `Edge.theta_I` (θ = 0.6405, b ≥ 2^100, b % 5 ≠ 1): low block of s ≈ L/2 digits
(greedy of C6 Lemma 2.2, worst-case 10k + 5 exclusions, and s ≤ T so the free high part carries the Weyl sums),
so y = 2s/b → 1/5 distinct low letters and G → 4/5 equidistributed positions: 1/5 + (4/5)(1 − e^(−4/5)) = 0.640537.
W1: s ≤ b/10, rate e^(−0.1b). Independent model for a depth-s collision-free tree: b^s∏_{i<2s}(1 − i/b)
= b^s·exp(b·I(2s/b) + O(log b)), I(c) = −(1 − c)ln(1 − c) − c; at 2s/b = 2/5, I = −0.0935046. With 2b/5 frozen
distinct labels and 3b/5 uniform positions: 1 − (3/5)e^(−3/5). The contribution supplies exactly the two missing
pieces: (G) beyond k ≈ b/10 at the model's rate (typical rather than worst-case exclusions), and equidistribution
with a free part of length T = o(b) by averaging over all low parts a (differencing first, so the shifts fill a
whole interval of the class), with an exceptional set of a of proportion exp(−ω(b)), below the tree's density.

## What I checked, step by step

GREEDY. §1 (recomputed): A = c₂ − 2d, B = c₃ + 3d; 3A + 2B = I is a bijection d ↔ line (d = A + B − c₂ − c₃);
≤ gcd(5, b) d with A = B; with a ≡ b − 1 (mod b²) (digit 1 is 0; this is what produces the 2d and −6d terms),
c₂⁺ = 2d + ⌊(c₂ − 2d)/b⌋, c₃⁺ = −6d + ⌊(c₃ + 3d)/b⌋ + consts; multiplicity of I⁺ ≤ 12·gcd(6, b) ≤ 72; B_z⁺ mean
zero for z of order 2 and 3 (translation by b/2, b/3, wrap included). (9): line transform
Û(v + 3r)Û(w + 2r) − u²[…], Parseval and multiplicities 3, 2 give ≤ 5uε²; 14/b for two labels. (10) ✓. §3
first consequence (Chebyshev on (9) for fixed U_k, 72-to-one) ✓; (11) (atoms ≤ 2/(βb), Cauchy–Schwarz) ✓;
(12) (u²B_z + R_{z,0} + R_{0,z} on the valid branch; exact B_z on fallback; |Y − Z| bound) ✓. §4: the Fejér
approximation of a 4-step function including K up to b; the constant-density term vanishes because the line
average of χ_l(A + B) is 0 for l ≢ 0; (13) ✓; (14) with K = ⌊1/x⌋ chosen F_{k−2}-measurably ✓. §5: martingale
differences in the three classes mod 3 (Y_k is F_{k+1}-measurable) ✓; Hoeffding constants (e^(8t²), t = b^(−1/3)/16,
tail 2e^(−b^(1/3)/32), 6b² sums) ✓; ODE comparison y′ = Dω(y), y(t) = exp(1 − (1 − ln y₀)e^(−Dt)) ✓, y(α*) → 0;
path count: probability of a valid path is ∏N_k⁻¹, distinct paths give distinct a, Σ ln N_k = s ln b + bI(2α) + o(b) ✓.

PROOF. §1 block [HP, (H + 1)P) ⊂ I_b ✓ (exact check b ≤ 399: fails only at b = 8, 13; "large b" is claimed);
|F_a| ∈ [Y − 1, Y + 1]; g = 5m − 2s − 4T + 2 ✓, positions real and disjoint from the low 2s ✓. (12): den(Sα_e)
divides b^(em−T−s) and ≥ b^(v−w)/gcd(A, b^(μ−w)) ≥ b^(T/j)/(jR) ✓ (my derivation; also 13,281 random exact cases,
0 violations). (13): pairs in a fibre ⟺ difference ≡ 0 mod SQ inside the block ✓; ≥ YD⁻² shifts with
|Z_h| ≥ ND⁻² ✓; y²-coefficient 3hSQ³α₃ ✓; Theorem A: q ≤ 256D⁴ ≤ D⁵, ‖·‖ ≤ 2²²D¹⁶/N² ≤ D¹⁷/N² ✓; pigeonhole
YD⁻⁷ ✓; Lemma 1.2 hypotheses ✓, q′ ≤ D⁸, bound D³²/(N²Y) ✓; N²Y = b^(3m−s)/Q³ ✓; integrality and the multiplier
3Q³D¹³ < (12) ✓; square-only case (2Q²D³) ✓. §3: Markov (D^(−1/2) fraction, D^(−1/4) bound), b^(O_j(1)) phases,
exp(−ω(b)) since T ln b/b = √ln b → ∞ ✓; Fejér smoothing (τ = 1/(2Rρ), endpoint charging on the fibre using
single-pair sums with any |h| < R, including multiples of b) ✓; arc coefficients vanish at nonzero multiples of b,
so every surviving vector meets §2's hypothesis ✓; (16) ✓. §4: even Bonferroni upper bound for absence ✓,
error ≤ (j + 1)b⁻² ✓, even partial sums decrease to e^(−3/5) ✓, positive fraction of each fibre by D/b ≤ 1 ✓,
final count against ≤ bP/Q + 1 roots per class ✓; uniform in r (only the exceptional set depends on r) ✓.

## Gaps and slips (none affects the verdicts)

1. (Statement scope, both.) "Sufficiently large b" is effective in principle but unevaluated, and astronomically
   large: s > 0 needs ln b > 25; beating 0.6405 needs ln b ≳ 3568 at leading order. Record as asymptotic only.
2. GREEDY §5: "a deterministic bound tending to zero, chosen slowly enough" — fine (convergence in probability
   gives such a sequence), but it makes the o(1) of (G) unquantified as written.
3. GREEDY §1: "Each value of I⁺ occurs at most 72 times" is correct but loose (observed max 3 in 756 exact cases).
4. For PR 30 (which uses G alone): §§2–5 use the initial state only through u_k ≥ u* > 0, V₂ ≥ β and
   ε₂ (here ≤ 4/b); with an initial ε₂ = o(1) the comparison ODE still gives y(α*) → 0 (ln y(α*) =
   1 − (1 − ln y₀)e^(−Dα*) → −∞). I see no other use of the near-full initial set, but PR 30's §1 was not checked.
5. Lean: `Lines.lean` imports `Mathlib.Basic.Real.Basic`; I know of no such Mathlib module (`Mathlib.Data.Real.Basic`
   is the usual one): referee A's compile settles it.

## Tests (own code, `pr28/B/`)

- `tree_exact.py` → `out_tree_exact.txt`: exact tree sizes, b = 7…16, every depth up to b/2: ln(obs/model) stays
  between −1.6 and +0.02 for all a (no drift with depth, including k = b/2); the subtree a ≡ b − 1 (mod b²) sits
  ≈ 2 ln b below, as expected.
- `tree_sis.py` → `out_tree_sis.txt`: uniform random descent (Jensen lower estimate of log #tree), 60 paths,
  b = 60, 64, 96, 97, 120, 210, 211, 256, 300 (six multiples of 6): (mean Σln deg − model)/b at depth 0.2b within
  ±0.001, at 0.4b between −0.0115 and −0.0015, roughly shrinking with b (−0.0046 at b = 300). Consistent with (G).
- `checks.py` → `out_checks.txt`: transition formulas, I⁺ multiplicity, mean-zero of the order-2/3 characters
  (756 cases, 0 mismatches); block test; denominator observation (0 violations); constants c* = 0.0935046257,
  θ* = 0.6707130183, even Bonferroni values; crossover with 0.6405.

## Not checked

C10U Theorem A itself (taken from its earlier readings); numerical values of GREEDY's implicit constants and of B;
PR 30's §1 extension; the Lean files compile (A only). Lean read: `Prefix.lean` states the digit and next-carry
congruences of GREEDY §1 (for a ≡ b − 1 mod b², b² | B) and the differencing polynomial of PROOF §2; `Lines.lean`
the scalar Parseval bound of (9) (fibres ≤ 3 and ≤ 2). Auxiliary lemmas only, not (G) or the Theorem. Scan: no
`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`; three `#print axioms` lines.

## Rule breaches

None. All runs on ivory at nice 19 / ionice 3 / 1.5 GB / timeout, each under 2 s, load ≤ 1.7; nothing on eventeo;
nothing under /tmp.
