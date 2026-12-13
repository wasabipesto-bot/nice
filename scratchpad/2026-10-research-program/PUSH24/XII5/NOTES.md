# XII-5 notes: what is proved, tested, guessed; the bridge (2026-12-12)

Files: `SKETCH.md` (19:46 UTC), `PROOF.md`, `lib5.py` (shared exact routines), `check.py` → `check.out`,
`enum.py` + `run_enum.sh` → `enum_101_30001.out` (every digit with an end ≥ ⌈3m/40⌉, every base 101–30,001),
`bridge_time.py` → `bridge_time.out`.

## Proved (written, checked by me only; not yet independently read)

- **Theorem C.** For m ≥ B₁(α), an end ≥ αm forces q·x³ ≡ τ (mod m) with the structure r | m/d, r < R(α),
  q ∈ {p, 2p}, p < 2e₀r, 0 < |τ| ≤ H·e₀·r^{3/4} (doubled for even r). **α = 3/40: B₁ = 7,940,196, R = 11,174,
  H = 87.32. α = 1/10: B₁ = 2,496,644, R = 6,250, H = 56.66. α = 1/8: B₁ = 1,016,260, R = 3,978, H = 40.51.**
- **Corollary P (m/g prime):** q < 2e₀, e₀ | g, q·(x³/e₀) ≡ τ″, 0 < |τ″| ≤ H. Prime m: x³ ≡ τ, |τ| ≤ 87.
- **Corollary P′:** prime m ≥ 22,026,351: |τ| ≤ 13 (α = 3/40); prime m ≥ 6,880,923: |τ| ≤ 10 (α = 1/10).
- **Proposition D** (composite m): the divisor-cover sieve, with the subgroup mass bound (Lemma 9).
- **Corollary E:** for m ≥ 7,940,196 an end-passing pair has both digits in 𝒞(3/40) or one digit with an end ≥ m/8 in
  𝒞(1/8); the longer end's digit is always in 𝒞(1/10). No end upper bound is assumed.

Relative to the outside model's turn 2: same skeleton; H is smaller by π/2 (arcsin instead of sin y ≥ 2y); low
square position 1 is excluded (a carry when b | x², found by the digit test); B₁ has a monotonicity proof; the composite
example is corrected (cutoff 225 fails, 500 holds), and its (g, d) = (2, 2) is not realisable for that m.

## Tested (check.py, exit 0; see check.out)

`check.out` holds two runs (parts A–J, then K, each under the 300 s limit), both exit 0, 2026-12-12 21:5x–22:03 UTC.
The enumeration ran 19:48–21:58 UTC in sequential 280 s chunks (`enum_runs.log`).

Every identity and inequality of PROOF.md at small and medium m: the minorant and its transform (numerical integral
within 3·10⁻¹¹), the digit forms (72,000 digits), the median split and the mass bound (**attained with ratio
1.0000000000**, so it cannot be improved as an inequality), the subgroup bound, the expansion |c_t| = r^(−1/2) for every
(a, r ≤ 60), both bounds on U(h) for 36,000 (digit, h) pairs (the cosecant bound is attained), the certificate on 25
real ends (the full periodised sum is ≤ 0; max|U| ≥ 106·δ_T at m ≈ 600–2,000: the certificate is far from tight on
real digits), the constants, the prime-m refinement, the composite example and a survey.

**Enumeration (every base 101–30,001, every digit).** 34,811 digits with an end ≥ ⌈3m/40⌉
(3,218 of them with m ≥ 10,000), 11,033 with an end ≥ m/10; numbers in `check.out` part K. What it shows:
- Every long digit (end ≥ αm) lies in 𝒞(α) as defined with the B₁-constants **from the smallest m on**, but that is
  vacuous below B₁: for small m every r | m/d is below R, including r = m/d itself. So this test says nothing about
  how conservative B₁ is.
- The informative measure is the **r = 1 list** (the form Theorem C takes for m/g prime): q < 2e₀, e₀ | d,
  |τ″| ≤ H. Long digits outside it occur up to m = 1,685 (α = 3/40) and m = 900 (α = 1/10), never above (to 30,000).
  Above m = 3,000 the largest needed |τ″| is 9 (α = 3/40), 4 (α = 1/10): H = 87 is about 10× too generous, and the
  form holds about 4,700× below B₁. That is the measure of how conservative B₁ is: very.
- Long ends for prime m: 23 in m ∈ [1,000, 3,000) (α = 3/40), none for m ≥ 3,000 to 30,000.
- Classes seen for m ≥ 10,000 (α = 3/40): (g, q, τ) = (4,1,∓8) 2,278, (3,1,±9) 328, (4,1,±16) 214, (9,2,±27) 126,
  (5,1,±25) 117, (4,1,±24) 99, (6,1,±36) 42, (9,1,±27) 10, and singletons (4,1,−32), (9,1,81), (9,2,±54). All q ≤ 2,
  |τ| ≤ 81.
- **Ends above m/8 exist**: up to 0.144m (m = 1,101, a G3 digit, J), 0.131m (m = 3,678, G3, J), and the digit x = m − 2
  (g = 4, x³ ≡ −8) has K ≈ 0.13m near m = 1,000–1,600, decreasing slowly: the largest end/m for m ∈ [10⁴, 3·10⁴] is
  0.1257 (m = 10,072, x = m − 2, K). So the roadmap's "every end
  ≤ m/8, so the partner reaches 3m/40" is **false at these sizes**; Corollary E's second branch is populated. Whether
  ends exceed m/8 + o(m) asymptotically is open (the walls give m/8 + O(√m)-type bounds for F only).

## Guessed / not done

- That ends of non-slow digits are O(√(m ln m)) (data, not proved; the lemma uses only αm).
- That the composite list can be made uniform: not done; Proposition D is per m. The survey (§7) shows that at B₁ about
  half the m have a list with at least m conditions (useless), falling to about a fifth at 16·B₁.

## The bridge

The bridge must cover (10⁵, B₁] for all digits, or the proof must lower B₁.

**All-digit exact ends (the roadmap's scaling).** 850 core-hours at 10⁶ times (B₁/10⁶)^2.5: **1.5·10⁵ core-hours
for B₁ = 7.94·10⁶** (α = 3/40), 8.3·10³ for B₁ = 2.50·10⁶ (α = 1/10, but then Corollary E's partner needs 3/40
anyway), infeasible as the roadmap says.

**A cheaper bridge: the probe sieve (implemented, `lib5.sieve_low/high`, used for the enumeration).** To decide
"end ≥ E₀" it is enough to exhibit one square–cube coincidence with both positions inside the window. Walk the cube
positions; for each, invert the square progression (one modular inverse per digit, O(1) per probe: the square digits
are an AP mod m) to get the unique square position carrying that digit; stop at the first one inside the window. A
generic digit is rejected after about m/E₀ = 1/α probes (13 at 3/40, 10 at L/2), so a base costs O(m/α) instead of
O(m·√(m ln m)). Only the few survivors get the exact end. It never loses a digit (it rejects only on an exhibited
collision); `check.py` K2/K3 compare it with the exact ends on every digit of 14 bases and on every b | x² digit.
- **Measured** (Python, one thread, `bridge_time.out`): 6.3 µs per digit-end at b = 10⁵ and at b = 10⁶ (constant in b);
  b = 10⁶ takes 12.6 s for both ends at E₀ = 3m/40, with 1 survivor per end.
- **Cost** ∝ Σ_b 2b·c ≈ c·B²: from 10⁵ to B₁ = 7.94·10⁶, **≈ 1.1·10⁵ Python core-hours**, i.e. **about 1–4·10³
  core-hours in compiled code** (my estimate: a 30–100× speedup for C with 128-bit or split base-m arithmetic; not
  measured). To 10⁶: ≈ 1.7·10³ Python core-hours, ≈ 20–60 C core-hours. So the bridge to B₁ is **≈ 40–150× cheaper
  than the all-digit scaling** and feasible on the order of weeks of one multi-core machine, not hours.
- For the conjecture the sieve runs at E₀ = ⌈L/2⌉ on both ends (one end of a pair is ≥ L/2), then only for the few
  survivors' partners at E₀ = L − (survivor's exact end). Same order of cost.

**What would bring B₁ to 10⁶.** B₁ ≈ [(2/α)(8/α − 1)]²: the threshold is √(m/d)/T·(Σ_h F|V|) < 1/2, i.e. the product of
three constants: F(0) = 1/2 (optimal: one-dimensional Cohn–Elkies/linear-programming bound for minorants with f ≤ 0
off (−1/2, 1/2) and f̂ ≥ 0), w_T(0) = 1/T (optimal for nonnegative-transform cube weights; product weights u ∗ v give
≥ 2/(N + 1) by Cauchy–Schwarz), and the square mass b/⌈T/2⌉ (the median split costs a factor 2 against b/T; the
inequality is attained, and the natural Cauchy–Schwarz bound for a split into K value-blocks is (b/T)·K/√(K − 1) ≥ 2b/T, so
no gain that way). Getting B₁ = 10⁶ at
3/40 needs a factor √(7.94) = 2.8 in that product. **I do not see how to get it** by these means; it needs arithmetic
information on the actual sums: a bound on Σ_h F(h/b)|V(h)||U(h)| over the square-concentrated frequencies that
saves against max|U| ≤ √m/T (for prime m every frequency except ±m has denominator m, so the saving must come from
the joint behaviour of V and U, e.g. from the quadratic phase's dual sum being slow only when (hX)⁻¹ is slow). The
measured certificate slack (max|U| ≥ 106·δ_T on real ends) says the truth is far better, but that is not a proof.

**Cheaper bridge: yes, the probe sieve above.** Its cost is quadratic in B₁, so the B₁ of α = 1/10 (2.5·10⁶) would cost
≈ 10× less than α = 3/40 if the partner problem were solved another way.

## For an independent checker: attack first

1. **Lemma 6 with Lemma 5** (certificate and mass): the whole B₁ rests on "1/2 − ε_b ≤ Σ_{0<|h|<2m}F|V||U|" and
   "Σ_{h≠0}F|V| ≤ b/⌈T/2⌉ − 1/2". Check the periodisation sign argument (Ψ ≤ 0 off the cell) and that the median split
   gives a fixed ε on I × J (Lemma 4, both parities of T).
2. **§5's monotonicity and the constants**: that H(B₁), R(α), δ at B₁ bound the quantities at every m ≥ B₁ (t versus
   T, the arcsin step, B_T decreasing on [1, T)).
3. **Lemma 2's window bookkeeping**: the forced-digit indices of K and the carry at low position 1 (Lemma 1(a)).
4. Composite: Lemma 9's identity {h : r_h | D} = (m/(dD))ℤ and the residue count (c_g, N_k).

## After the check (2026-12-13)

`CHECK.md`: no ERROR, no GAP; two SLIPs at PROOF.md line 222, both relying on d ≤ 27 for general α. Repaired in
`PROOF.md` (v1 kept as `PROOF-v1.md`): d ≤ D(α) = max_{g ≤ G(α)} g·Πp^⌊v_p(g)/2⌋ with G(α) = ⌊B₁/(αB₁ − 7)⌋ (D = 16, 27,
27, 27, 64, 125 for the six tabled α); τ ≢ 0 (mod m) is now proved like τ′ ≠ 0 (from m > 8d², valid for every α), not
from |τ| < m; Theorem C's range is stated as the six tabled α, with B₁ > 8D² and G² < B₁ checked (new test H4).
`check.py` re-run, both parts exit 0.
