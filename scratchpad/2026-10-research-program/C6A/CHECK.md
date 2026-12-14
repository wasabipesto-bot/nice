# C6A: referee A's check (2026-12-14, 18:14–18:30 UTC)

## Verdict

**No error found. The theorem holds as stated, with k₀ = 27.** Every lemma was re-derived line by line (the prefix
identities of Lemma 2.2 and the anchor of Lemma 2.4 by hand, every coefficient of Lemma 2.1, the digit lemma 3.2 with
its margins and tail, the closed forms 4.1–4.3, the injectivity 5.1, the carry count 5.2, the bound 5.4 and all of
Theorem 7.1). The computations that are part of the result were redone with my own code from my own derivation and
agree to the digit: L(k) for every admissible 29 ≤ k ≤ 41, and G = 101,276,666 at k = 27. The gap the author left is
closed: **at k = 27 (and 26) the full n², n³ were computed exactly (GMP), every digit read, and the formulas agree with
the true digits at every one of the 128,040,751 used positions (0 mismatches); the exact count is D(n₂₇) =
101,716,160 = 0.757844·b ≥ 3b/4 = 100,663,296.** So k = 27 now stands on an exact computation of D itself, not only on
the proved G. Findings: four GAPs (all closed below, none threatening), five SLIPs.

## The theorem as I would sign it

b = 2ᵏ, k ≥ 27, 4 ∤ k; p = b − 1, L = ⌊(b + 3)/5⌋. Parameters (PROOF §1, all re-implemented in `check2/params.py`):
(μ, γ) = (5, 9) for odd k, (15, 3) for even k; j = the unique j with 5 | p − γ2^{k−j} and b/216 ≤ (μ2ʲ)³ < 512b/27;
m = μ2ʲ, F = (p − γ2^{k−j})/5, s = ⌊F/m⌋, E = sm, V = F − E; J ∈ {1, 2} with Jp ≡ m (mod 3) (J = 1 for even k),
D* = (Jp − m)/3; δ_min = max(6V − 66, −30), v₀ = least integer with 12v₀ − p − s − 6V ≥ δ_min (raised to a multiple of
3 for even k), v₂ = v₀ − V; h, z, κ₀, κ₂, β, a = nint(8p/180), c = nint(14p/180) (even k: raised by < 3 to the stated
residues mod 3), T₀, T_s, T_ι, c* = ⌊b^t⌋ (t = 1/5, 3/5, 2/5 for k ≡ 1, 2, 3 mod 4) exactly as in the table of §1;

n_k = c*·p²·b^{L−3} + (b^E − 1)/p + Σ_{ι=0}^{s} (H_ι + pT_ι)·b^{E−ιm}, H = (h, D*, …, D*, z).

**Theorem.** For every k ≥ 27 with 4 ∤ k, n_k ∈ I_b and the base-b digits of n_k² and n_k³ take at least 3b/4 distinct
values. n_k is computed from k in poly(b) bit operations (the parameters are O(k)-bit modular arithmetic, n_k has L
digits placed at explicit positions).

Existence of the parameters for every such k (part of the theorem; the text gives only the uniqueness argument and a
check to k = 2000, see GAP 1): 𝒥(k) is one residue class mod 4 (p ≢ 0 mod 5, 2 has order 4 mod 5), the window for
2ʲ is [b^{1/3}/(6μ), 16·b^{1/3}/(6μ)), of ratio 16, so it holds exactly one j of that class; j ≥ k/3 − log₂(6μ) ≥ 4 for
k ≥ 27, so 2ʲ > γ + 1 and p > γ2^{k−j}; j < k; s ≥ F/m − 1 ≥ b^{2/3}/20 ≥ 2. Lemma 3.2's conditions follow from
v₀ = (p + e₀)/12, e₀ ≤ s + 12V + 5, v₁ᶜ = p − 1 − v₀ − v₂ ≈ 5p/6, m < 3b^{1/3}, and o = L − 3 − E ≥ 9b/m + V − 3 > 0.

## What it means for the conjecture, and what not

`conj6`'s constructive form asks, for b ∈ ℬ = {2ᵏ : k ≥ 3, 4 ∤ k}, for a poly(b) algorithm outputting n ∈ I_b with
D(n) ≥ 3b/4. I checked against `Basic.lean` (via `DAN12/C6/PROOF.md` §0): I_b = {n < b^L : ℓ(n²) + ℓ(n³) = b}; n_k
satisfies the length equation (proved, Lemma 1.2; confirmed by big integers at k = 18, 21, 26, 27, 29) and is < b^L;
D counts distinct values among the digits of n² and n³ below their lengths, and every used position lies below
3E ≤ ℓ(n³) resp. 2E ≤ ℓ(n²), so G ≤ D. 𝒥/admissibility: b = 2ᵏ is admissible iff 4 ∤ k (b % 4 = 0, b % 5 ≠ 1).

- **Holds:** the constructive form for every b = 2ᵏ in ℬ with k ≥ 27, and (with C6M) for k = 13, 17, 19.
- **Not settled:** k ∈ {3, 5, 6, 7, 9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}. At k = 26 the canonical member has
  exact D = 49,441,736 = 0.736739·b < 3b/4 (my run), so this root does not do it there; nothing here says another
  root could not.
- Whether the conjecture's "for b ∈ ℬ" is read as "for every sufficiently large b ∈ ℬ" is for the reader: under that
  reading the constructive form is proved; under "every b ∈ ℬ" it is not.

## Findings

No ERROR.

**GAP 1 (§1, "canonical member … exists for every k ≥ 22 (check.out A)"; Lemma 3.2 "true for all larger k by the bounds
of §7").** Existence of the canonical j and the five conditions of Lemma 3.2 beyond k = 2000 are asserted from a
computation to 2000 plus a pointer. The argument is two lines (given above under the theorem); closed.

**GAP 2 (Lemma 5.4 / §5, Ext′ "enlarged by one at the top … and reduced mod p").** If a lane extent wraps past p, the
digit value p (= b − 1, produced by Y = p − 1 with a carry) is not in the set so defined, so "every digit of a lane
lies in its Ext′" fails for that one value. Fix: enlarge each piece of the reduced extent by one (what my
`lanes.py` does). Effect ≤ one value per pair of wrapping lanes; my L(k) with the fix agrees with the author's to five
decimals and the margins are ≥ 0.0128·b; in §7 the +2 per contact pair absorbs it. Closed.

**GAP 3 (Lemma 5.1, the injectivity flag).** The proof is correct, and H1b is not needed: inside one lane the lifted
pre-carry values are distinct as integers (the parity/2s argument for third 0, the ≥ s steps for thirds 1, 2), and an
extent shorter than p (H1c) reduces injectively mod p; different lanes are handled by H1c. **On the flagged members:**
at (k, j) = (18, 6) a cube lane extent is 3.63p long (the length part of H1c fails) and at (21, 7) lanes of one third
overlap mod p (H1c fails; H1b also fails). So the lemma's hypothesis is false there and so is the conclusion
(my run reproduces the counts: third 0 at (18, 6): 43,999 distinct pre-carry values on 48,516 positions; at (21, 7):
357,414 on 373,317). Neither is a canonical member for k ≥ 27; neither is used. **For the members the theorem uses
the hypothesis is proved for k ≥ 42 (Theorem 7.1(c), re-derived) and checked exactly for every admissible
29 ≤ k ≤ 41 (my `lanes.py`, all of H1a, H1c, square-Ext′ disjointness, H1b: true);** at k = 27 Lemma 5.1 is not used
(G is computed exactly), but it holds there as well (3 thirds injective on real digits, below). The author's naming of
H1b as the failing hypothesis is a slip; the kill-test protocol listing the lemma without its hypothesis was a defect
of the protocol, not of the proof.

**GAP 4 (§6 / status table, K2 at k = 26, 27 not completed).** Closed by this check: see "Computations" (c).

**SLIPs.** (1) §7(b), third 1: the stated deviation 2.34m² + 3.84s + 5m + 6 omits the "+ s" of the upper end (upper
deviation |ε| + s ≤ m²/3 + 4.84s + 5m + 6); both still ≤ η*. (2) §7(b), square half 0: 120xU ≡ 60·(2x mod 3)U mod p,
so the band index is κ ≡ 2(κ₀ + Jℓ), not κ₀ + Jℓ (mod 3); still a permutation, nothing changes. (3) Lemma 1.1(iii)
proof sentence "12v₀ − p − 6V ≡ s + δ…" is garbled; the facts used (e₀ odd, δ − δ_min < 12 resp. 36, e₀ ≤ s + 12V + 5,
e₂ ≥ s − 66, e₂ ≤ s + 5, e₁ ≥ s − 30, e₁ ≤ s + 6m) are true. (4) NOTES/PROOF attribute the (18, 6), (21, 7) failures to
H1b; the operative failure is H1c (GAP 3). (5) §7(d) "|I⁺ ∩ J⁺ ∩ ℤ| ≤ |I ∩ J| + 2η* + 2": true counting the top
enlargement and the integer rounding, as stated; just terse.

## Re-derivation notes (what I checked by hand)

- Lemma 1.1 (i), (ii), (iv), (v); Lemma 1.2 all three residue cases (the six power inequalities are monotone in b).
- Lemma 2.1 every entry ([H²]_ι, [H²]_s, [H²]_{s+ι}, [H²]_{2s}); Lemma 2.2: start, the three in-third steps (−2, 4 + Γ,
  −2 − Γ), Γ ≡ −3 for both parities (odd: 3Γ ≡ m(V + E) = mF ≡ −9; even: 3 | 2V − E, Γ ≡ mF/3 ≡ −3), both
  transitions (the p-level sums −2 − p(v₀ + v₂) = U₁ − p² and 1 + pv₂ + p²) and the cancellation to w_{2,0} ≡ c;
  W_{3s} ≡ 0. Lemma 2.3. Lemma 2.4 for both parities (my code computes d from Lemma 2.2's definition and checks
  a + c + d ≡ V²/3 − 3s − 1 at every member I ran).
- Lemma 3.2: Q ≡ x (mod p^e) for the part above y (only ν ≤ t contribute; head terms are multiples of p³ resp. p²);
  positivity of every coefficient; the margin bounds (thirds 0, 2: ≥ p(p − v₀ − m) − 1 ≥ p²/6; third 1:
  X₀ + X₁ ≥ p forces the factor 2p, ≥ p(v₀ + v₂ + 2) ≥ p²/6; square (p − 1)/p², X₁ = 0 excluded); the tail with C from
  Lemma 3.1; the exclusion rows (grid term = row m − 1 of the block; P₀ terms at rows ≡ m − 1 − ρ, 2P₀ terms at
  m − 1 − ρ₂, both in the right thirds).
- Lemma 4.1 (⌊Z/p³⌋ ∈ {0, 1} and the two threshold forms), 4.2 (rv = t(p + e) + ρv; 6w₁ = 5p − e₁), 4.3.
- Lemma 5.2: each digit value has preimage ⊆ {v − 1, v}; a double preimage forces v ∈ [θ_min + 1, θ_max − 1].
- Theorem 7.1: the ideal configuration (I enumerated the 12 + 12 + 6 cube bands and 6 square bands: square–cube overlap
  4U + 6U per 60U, 30U = p/6 in all; 15 square–cube and 12 cube–cube contact pairs, all other gaps ≥ 1U; same-third and
  square–square gaps ≥ 8U); every deviation estimate in (b); (c) 2η* + 2 < U from b^{1/3} ≥ 2¹⁴ (needs ≈ 7812);
  (d) N_S ≥ 2E − 18s − 6, ΣN_a = 3E − 54s, ΣΘ ≤ 4m, 5E = p − 45b/m − 5V, the final constants 342, 162, 279, 438, and
  max_{x∈[1/6, 8/3]} (113.4/x + 162x²) = 1194.5 at x = 8/3; the inequality 1195y² + 744y + 438 ≤ (y³ − 10)/12 holds for
  every y ≥ 2¹⁴ (its right side minus left side is increasing there), so it is proved for all k ≥ 42, not only evaluated.

## Error budget recomputed

Theorem 7.1's bound L ≥ 5p/6 − 45b/m − 342s − 162m² − 279m − 438, evaluated with my parameters: k = 42 (m = 15360,
x = 0.938): **0.81727·b** (54η*/b = 0.0122); k = 43: 0.82008; 45: 0.82181; 46: 0.82542; 61: 0.83281; 63: 0.83283.
Agrees with PROOF §9. The exact lane bound L at k = 42 is 0.83021·b. Measured: every lane extent lies within
0.47·η* of its ideal band (worst over k = 27, 29–54, admissible), so η* has a factor ≥ 2 to spare on data.

## Audit of the computations

(a) **L(k), 29 ≤ k ≤ 41** (`check2/lanes.py`, `lanes_27_41.out`): own code from my derivation (extents from first and
last used rows of each lane, reduction mod p in pieces, Ext′ per piece, N_S with 3 subtracted for X₁ = 0, Θ from the
used-row span). Hypotheses H1a, lengths < p, H1c, square Ext′ pairwise disjoint (which gives Lemma 5.3), and H1b: all
true at every k. L/b = 0.76285 (29), 0.78419 (30), 0.79331 (31), 0.76862 (33), 0.78986 (34), 0.80051 (35),
0.81832 (37), 0.81018 (38), 0.81302 (39), 0.82894 (41): identical to the author's four-digit values; all ≥ 3/4.
Also k = 42–54 (`lanes_42_54.out`): all H true, L/b from 0.829 to 0.833.

(b) **G at k = 27** (`check2/digits.c`, bitmap of 2²⁷ values over all used positions, digits computed as ⌊bx/p^e⌋ with
x = W_t·b^r mod p^e iterated in 128-bit arithmetic from the closed-form prefixes, and separately from the closed forms
of Lemmas 4.1/4.3; the two agree at every position): **G = 101,276,666 (0.754570·b)**, |𝐂| = 70,710,183,
|𝐒| = 51,434,827, |𝐒 ∩ 𝐂| = 20,868,344, used cube positions 25,353,202 / 25,535,308 / 25,717,414: all equal to
the author's numbers.

(c) **True digits at k = 26 and 27** (`check2/digits.c` with libgmp via self-declared prototypes; base 2ᵏ, so a digit
is a k-bit field and no radix conversion is needed, which is why the author's libmpdec route was slow): n built
exactly, n² and n³ by GMP multiplication (k = 27: 30 s), then **every digit of n² and n³ read**.
- k = 27: ℓ(n) = L, ℓ(n²) + ℓ(n³) = 53,687,091 + 80,530,637 = b. **All 76,605,924 used cube positions and all
  51,434,827 used square positions: 0 mismatches.** Pre-carry values injective in each third and the square digits
  injective (as Lemmas 5.1, 5.3 predict). **Exact D = 101,716,160 = 0.757844·b** (D − G = 439,494).
- k = 26 (canonical j = 6): n ∈ I_b; 0 mismatches on all 37,656,450 cube and 25,344,149 square used positions;
  G = 49,151,682 (= author's); exact D = 49,441,736 = 0.736739·b < 3b/4.
- k = 29 (canonical j = 7, the weakest k for L): n ∈ I_b; 0 mismatches on all 291,049,350 used cube and
  196,840,449 used square positions; G = 415,273,635 = 0.773507·b (author: 0.77351), exact D = 418,727,851 =
  0.779941·b; so L = 0.76285·b ≤ G ≤ D as it must be.

(d) **k = 18 and 21** with the same program: (18, 2), (18, 6), (21, 7): n ∈ I_b; 0 mismatches at every used position;
exact D = 67,570 / 171,641 / 1,381,441 and G = 49,528 / 170,179 / 1,365,565, all equal to the author's `kill_*.out`; at
(18, 6) and (21, 7) the per-third pre-carry values are not injective (43,999/48,516, 44,895/48,984, 44,769/49,452;
357,414/373,317, 362,783/378,798, 370,605/384,279), exactly the author's flagged numbers.

## Not checked

- §8 (k ≤ 26 table, the grid search over phases) and the selection branch of the algorithm (not used by the theorem).
- C6M (the k = 13, 17, 19 cases) — not in scope.
- The author's own scripts were not read for correctness; everything above is from my own code (`check2/params.py`,
  `check2/lanes.py`, `check2/digits.c`; outputs `check2/*.out`, `check2/out_*.txt`).
- Lemma 1.2 / Lemma 3.2 inequalities were checked by hand (monotone in b) and by big integers at the k I ran, not by
  a sweep to 2000.

## Process

ivory: only parameter generation and the lane bound (each < 1 min, nice 19, ionice 3, 1.5 GB cap, load ≤ 0.8).
eventeo: `~/research/c6a-check/` only; one process at a time (nice 10, timeout); runs 18:21–18:27 UTC (k = 27: 41 s, k = 29: 189 s, 5.8 GB);
nothing left running (checked by PID).
