# PUSH24/V — conjecture 5 through the digit-count vector of (n², n³): sketch

Written 2026-12-12 04:34 UTC (leg started 04:19:55 UTC). Status of every sentence: **plan and unverified
reasoning**, unless marked "read" (read in the Lean source) or "computed by hand". Nothing here is proved yet.

## 1. The statement, in plain mathematics (read in `Statements.lean` §5, `Basic.lean`)

- word(n) := the base-b digits of n² followed by those of n³ (no leading zeros). N_c(n) := the number of
  occurrences of the digit c in word(n), c = 0, …, b − 1; N(n) ∈ ℤ^b.
- `KNice b k n`: N_c(n) = k for every c < b.
- `KFeasible b k`: there is n with ℓ(n²) + ℓ(n³) = k·b **and** n² + n³ ≡ k·b(b − 1)/2 (mod b − 1), the **same** n
  for both (ℓ = number of digits).
- `conj5`: ∃ b₀ ∀ b ≥ b₀ ∃ K ∀ k ≥ K: KFeasible b k → ∃ n, KNice b k n.

`KFeasible` in closed form (computed by hand, to be proved in PROOF.md and tested in check.py): for a root with L
digits the total length is 5L − 3, 5L − 2, 5L − 1, 5L on the four intervals cut at b^{L−2/3}, b^{L−1/2}, b^{L−1/3};
so the total length is never ≡ 1 (mod 5) and every other length ≥ 2 is taken on a whole interval of roots. The
congruence asks for r²(r + 1) ≡ t_k (mod b − 1) with t_k = 0 (b even, or k even) or (b − 1)/2 (b, k odd); 0 is
always a value, (b − 1)/2 is a value iff b ≡ 1 (mod 4). Expected: **for k large, KFeasible b k ⟺ k·b ≢ 1 (mod 5)
and not (b ≡ 3 (mod 4) and k odd).** The necessary lattice conditions on N(n) are exactly: Σ_c N_c = ℓ(n²) + ℓ(n³)
and Σ_c c·N_c ≡ n² + n³ (mod b − 1). Whether the attainable vectors fill that lattice coset is question (2) of the
brief; the probe tests it in small bases.

## 2. Where the count vector stands against the tools (the analysis that chooses the route)

χ(θ) := Σ_n e(θ·N(n)) = Σ_n Π_i f_θ(digit_i n²)·Π_i f_θ(digit_i n³), f_θ(c) := e(θ_c): the "arbitrary digit
function" of `PUSH24/L` (`Loc`, `Arcs`, `HypL`, `compareL`). Three facts decide everything.

**(F1) The comparison is uniform in θ, so integrating over the torus costs nothing.** `compareL` bounds
|χ_f − χ_f^mod| by M·(E_small + E_big) for every f that satisfies `Loc` with the same (G, ρ). The edge size D is a
free parameter: E ≤ b^{−Y} costs D ≈ 84·447·Y·(log₂ b + 1). In a fixed base one can afford Y ≈ b·log_b w
(error below the point probability w^{−(b−1)/2}) with D ≈ 4·10⁴·b·log₂ w ≪ √w. The edges then move the target by
a vector of size ≤ 4D, which a multinomial with w − 4D trials does not see (relative O(b·D²/k)). So questions
(1) and (3) of the brief are **not** the obstacle: the D/√w + w^{−1/3} of the one-dimensional theorem is the price of
an asymptotic formula, and existence needs only a lower bound.

**(F2) The obstacle is the L¹ condition, i.e. which f_θ satisfy `Loc` with a small G.** The method needs
G^{447} ≤ b-type smallness of G ≥ sup_y Σ_{a<b} |φ_f((y + a)/b)| (the L¹ norm of the local Fourier transform). For a
block-constant f with m blocks G ≈ m·ln b (hence m^447·polylog ≤ b in `mainJ`). For a **generic** unimodular f on
ℤ/b, Parseval forces G ≈ 0.886·√b; then Σ_h |F̂(h)| ≈ b^{0.5·w} against a Weyl saving of at most b^{w/g}, g ≥ 34
for cubes. The full torus (ℝ/ℤ)^b consists almost entirely of generic f_θ. The local limit theorem needs
|χ(θ)| ≤ w^{−(b−1)/2−ε} there.

**(F3) That minor-arc bound contains known hard problems, for every base of a special shape.** If b = 2^r and
θ_c = s₂(c)/2, then Π f_θ = the Thue–Morse sequence, χ(θ) = Σ_n t(n²)t(n³). If b = 3^r, θ_c = s₃(c)/3 gives the sum
of ternary digits of n² and n³ modulo 3 (Gelfond's problem for a cube, base 3). A local limit theorem for N(n)
with the lattice of §1, uniform in a central window, would imply that these sums are o(#n). So a proof of the
count-vector local limit theorem "for every b ≥ b₀" by the present tools would settle Gelfond-type questions for
cubes for **arbitrary** digit functions; the present tools (top-coefficient inverse theorem + L¹ arcs) are known
to stop at L¹ exponent < 1/g, far below 1/2. (My reading of the literature from memory, not checked in this leg:
Thue–Morse along cubes was settled by other means in 2023; arbitrary digit functions along cubes are open.)

So: **the count-vector local limit theorem in a fixed base is not reached, and the missing piece is exactly one
estimate** (stated in PROOF.md as hypothesis (MIN)): a bound for χ(θ) when f_θ is far, in ℓ², from every
function c ↦ e(Jc/(b − 1) + s).

Route (4) of the brief ("repair a bounded defect with prescribed digits") was examined by hand: any two roots
n ≠ n′ have n² − n′² ≥ n and n³ − n′³ ≥ n², so a change of the root changes ≥ L "wild" digits of each power; there
is no family in which a set of prescribed positions varies while the other digits (or their count vector) stay
fixed, and linear sub-blocks (n = A + g·b^u, digits [u, 2u) of both powers exactly linear in g) come with ≥ 5v wild
positions for b^v parameter values. I found no decoupling; this is recorded as a dead end, not as a theorem.

## 3. The route chosen: a local limit theorem **at the scale the L¹ condition allows**

Only θ in a small ℓ² ball around 0 are used. There f_θ = 1 + (small in ℓ²), and (to be proved)

  G_θ ≤ ln b + 4 + (1 + 2π)·2π·‖θ‖₂,   ρ_θ ≤ ρ(1) + 2π‖θ‖₂/√b,

so `Loc` holds with G = O(ln b) for ‖θ‖₂ ≤ R, R of order ln b (or any R ≤ b^{η}). A test function Ψ on ℤ^{b−1},

  Ψ(v) = (Δ² − ‖v‖² − (Σ_c v_c)²)·Π_c κ₁(v_c),  κ₁ ≥ 0 with κ̂₁ supported in [−ρ₀, ρ₀],  ρ₀ = R/√b,

has Fourier transform supported in the cube of half-width ρ₀, is ≤ 0 outside the ball Σ_{c<b}(N_c − k)² ≤ Δ², and
Σ_n Ψ(N(n) − k·1) = ∫ Ψ̂(θ)χ(θ)e(−kθ·1)dθ. With χ replaced by the model (edges kept, middle digits independent and
uniform) the right side is positive as soon as Δ² > (b − 1)/(2ρ₀²)(1 + small); the comparison error is below the
main term when Y ≈ (b − 1)·log_b(kb).

**Target theorem (V).** There are an explicit b₀ and an explicit K(b) such that for every integer b ≥ b₀ and every
k ≥ K(b) with k·b ≢ 1 (mod 5) there is n with ℓ(n²) + ℓ(n³) = k·b and

  Σ_{c<b} (N_c(n) − k)² ≤ Δ(b)²,  Δ(b) ≈ b/R ≤ b/ln b,

i.e. **conj5 with "exactly k" replaced by "k up to a defect bounded independently of k"** (root-mean-square defect
per digit ≈ √b/ln b, against the natural fluctuation √k → ∞). Possible strengthenings, in order of cost: (a) the
same with n² + n³ in a prescribed residue class mod b − 1 (free: the comparison is per class); (b) a two-sided
count (the number of such n, weighted by Ψ, to relative error o(1)); (c) simultaneously exact balance among m
blocks, m | b, m^{447}·polylog ≤ b (needs the mixed inversion: the ladder's code for the blocks and the kernel for
the rest).

## 4. Kill criteria

- **K1 (for conj5 itself by these tools): MET on paper**, by (F2)+(F3): there is no admissible G for generic θ.
  It would be un-met only if `compareL`-type comparisons did not need the L¹ norm, which they do (`gG`, `arc_mass`).
- **K2 (for Theorem V):** if `compareL`/`HypL`/`arcsJ` use w₂ + w₃ = b or b ≤ 3w in a way that cannot be re-read for
  w ≫ b (e.g. a level sum that grows with w, or `Setup` facts that fail for roots with more than b/5 digits), the
  fixed-base version must be rebuilt from `DAN12/C10U/PROOF.md` §7; if neither works, V falls back to one power.
- **K3:** if the envelope sum of f_θ cannot be bounded by O(ln b) + O(‖θ‖₂) (it is a Plancherel–Pólya-type
  inequality for a trigonometric polynomial of degree < b), R must be ≪ 1/√b·…, Δ ≥ b, and V is empty.
- **K4:** if the probe shows a lattice smaller than that of §1 (an extra obstruction), `conj5` as stated is false
  for that base and the statement must be changed before anything else.

## 5. What counts as a result here

1. Theorem V with every constant (the partial result the brief names: bounded defect).
2. The exact lattice statement and the closed form of `KFeasible`, proved, with the probe's evidence that no
   further obstruction exists in bases 3–8.
3. The reduction: conj5 for base b ⟸ (MIN) for base b, with the major part proved; (MIN) stated exactly.
4. The dead ends of route (4), stated so that nobody repeats them.

## 6. Order of work

Probe (lattice, point probabilities, k-nice in small bases) → read `compareL`/`HypL`/`Setup` for the fixed-base
re-reading → PROOF.md → check.py → NOTES.md → line in PLAN.md.

## 7. Outcome (added 2026-12-12 05:09 UTC; the text above is the sketch as written at 04:34 and is unchanged)

- **K1 met, as expected:** `conj5` is not reached. The gap is hypothesis (MIN) of `PROOF.md` §0.4 (the minor arcs
  in θ); Proposition G proves that the L¹ method cannot give it (Thue–Morse digit function: Σ_a g(a) ≥ b^{0.188}
  against the needed b^{1/447}).
- **K2 not met:** `Ladder.compareL` has no `Setup` and is stated for all w₂, w₃; the arcs use `Setup` only through
  `hM`, `hN`, `s2`, `s3` (source reading, not compiled: the first thing to check). The fixed-base parameters are
  `PROOF.md` §4.
- **K3 not met:** Lemma 3.1 (b) gives the envelope sum ≤ ln b + 4 + (1 + 2π)·S(f), S the ℓ² distance of f from 1.
- **K4 not met:** the probe finds the predicted lattice (index b − 1) in every class of bases 3–8 with more than
  74 roots, and k-nice numbers for every feasible k from a small k₀(b) on, as far as enumerated.
- **Proved in writing (unread):** Theorem F (closed form of `KFeasible`), **Theorem V** (stronger than the target
  of §3: j prescribed digits occur exactly k times and Σ_{c∉J}(N_c − k)² < (46(b − 1)/R₀)², for
  (⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉)^447 ≤ b and every feasible k ≥ b⁴), **Theorem R** (conj5 for a base ⟸ (MIN); the b − 1
  major arcs are coherent exactly for the feasible residue). Strengthening (a) of §3 is included; (b) and (c)
  were not written.
