# N12: bases all of whose prime-power components are large (first b = p·q)

Marks [P] proved on paper here, [L] read in the Lean text (declaration named) or in a record, [C] computed (file
named), [J] judgement. Files `Z12/n12/` (`kill.py` → `kill.out`). No source text of the outside package or of its
modified copy is reproduced: declaration names, single quoted statements, words. `Z12/N11-ODD-FAMILY.md` was not used.

## State and next step

- 03:00 UTC (date -u): brief read; file created.
- 03:03–03:06 UTC: read in the archive and the leg-17 patch `clear_dyadic`, `small_near`, `restore_coeff`,
  `make_rows`, `bridge_at`, `bridge_input`, `height_min`, `height_max`, `choose_length`; Z12.13 and N9 §3.2.
  `kill.py` T1–T3 on ivory, one at a time, each under `timeout 20` with nice/ionice/ulimit, load ≤ 0.42. The first T1
  run hit the 20 s cap (my range included 13³ residues cubed); it was rerun on smaller ranges in seconds.
- 03:07 UTC (date -u): report written; wording fixes 03:09 UTC (date -u). **Nothing of mine runs anywhere**; the M4 and eventeo were not used.
- **Next step (for the director):** referee N12.1–N12.5; a compile with F₃ in place of `primePowFamily` (N10
  referee's §5 recipe) would settle the census part by machine.

## 0. Result in brief (limits first)

**Limits.**
- Nothing is compiled; no Lean was written. Every restated step is a paper argument by one author, not yet refereed.
- The step "the rest of the proof is base-general" is read off the TYPES of the compiled port. This is N10's method;
  its census was confirmed by N10's referee, with one gap (G1, `PairedLayout.Scale.locate`) that only a compile
  closes.
- Read by nobody for this family (§6): the bodies of `mean_start` beyond its use of the failure bound; N2's
  Lemma 2.7, which I read only through N6.3; the proof of Proposition TV.
- **Nothing about the existence of nice numbers is claimed as proved.**

**The family** [P, §1]:
F₃ = { b = p·q : p < q primes, q < p⁹ (i.e. p > b^(1/10)), pq ≡ 1 (mod 4), pq ≢ 1 (mod 5) }.
- It is non-empty and infinite. For example take p, q ≡ 13 (mod 20) with p < q < 2p: then pq ≡ 9 (mod 20). Such
  pairs exist for all large p by the prime number theorem in progressions [L, standard].
- The binding threshold is the middle divisibility (R16/R20) at b^(1/10). Clearing needs only b^(1/40), the low
  transfer only components above a fixed size (2^200 suffices).
- "Admissible in the package's sense" is the port's family conditions minus "power of one prime": b % 4 ≠ 3,
  b % 5 ≠ 1, 8 ≤ b. For odd b the class of A_b is non-empty iff b ≡ 1 mod 4 (N6.0 [L]).

**Answer.** On F₃ every one of the four prime-power sites is served on paper. None is open:
- **(1) `clear_dyadic`:** every small frequency is cleared. Lemma N12.1 [P]: the exact condition is p^(a+1) > height
  and q^(a+1) > height at the bridge's own a. It holds because `bridge_at` supplies height⁴⁰ ≤ b^a [L] and
  p, q > b^(1/40).
- **(2) `eventual_exterior`:**
  - the low start by Lemma N12.2 [P], with scale ⌊p/4⌋ in place of 2^⌊s/3⌋;
  - the low transfer by Lemma N12.3 [P, given TV]: N8.2's projection with the trivial class, every mode killed by a
    large prime, per ν and per step. Z12.11's weighted bound and the 2-adic exact part are not needed.
  - `high_law` and `decouple_relative` are base-general (N10 §2).
- **(3) `Core.band`, (4) `upper_estimate`:** N7.2 verbatim (powers of b); N7.3/N7.4 with q (the larger prime,
  q > √b) in place of ℓ; N7.1 and N6.6 replaced by Lemmas N12.4 and N12.5 [P]. These take apart the divisibility by
  b^A through the b-part with BOTH primes ("component transfer") instead of one prime.
- **`BridgeInput`** (mask by mask) holds on F₃ on paper. The port's proof of `bridge_input` reads the family only
  through `clear_dyadic` (N10 census) and `legal_bands` (2 ≤ b).
- **The N9.1 witness with p in place of 2 is harmless.** At levels f ≤ a the frequency is cleared, hence in the
  model. At levels f > a, p^f > height, so the frequency is not small at all, and its Gauss-sum size p^(−f/2) is
  below height^(−1/2) ≤ e^(−5·10^7·b) (§3.2).

**Resulting statement (candidate, on paper; for the referee)** (§4): there is B (at least 2^120000; not effective,
from the proof's own ∃) such that every b ∈ F₃ with b ≥ B has a nice number. Given:
- the compiled port at leg 17 for every step marked C in §3, read off its types [L];
- the restatements N12.1–N12.5 [P, this report, unrefereed];
- N7.2, N7.3, N7.4 with q (Z12.10, refereed once);
- Proposition TV (proved, read twice);
- N6.0 (refereed once).
NO open statement remains in the chain as read. The weakest hypotheses and the kill attempts are in §4–§5.

**Most exposed:** N12.2 (rests on N6.3's form of N2's recursion, not read in N2).

## 1. The family and why every small frequency is cleared

**Where the condition comes from [L].**
- `clear_dyadic` (ClearDyadic), port form: "0 < q ≤ height p b, height p b ≤ b^a ⟹ r·b^a/q = θ + z with θ ∈
  spectrum p b". The spectrum is the fractions with denominator coprime to b (port `fractions`, "Nat.Coprime b u.2").
- Its only callers are `small_near` → `restore_coeff` (LowCoeff) → `pack` (TierMass, field `near`) → `make_rows`
  (AssembleCut) → `bridge_at` (SparseAll).
- `make_rows` takes "height p b ^ 40 ≤ b^a" (hypothesis `hu`) and derives "height ≤ b^a" from it, at the same a.
- `bridge_at` sets a := guard p b − w and proves "height ^ 40 ≤ b^a" from `choose_length`'s "height⁴⁰ ≤ b^ℓ" with
  ℓ ≤ a. `height_min`: height ≥ e^(10^8·b).

**Lemma N12.1 [P] (clearing).** Let b ≥ 2, a ≥ 1, H ≥ 1 with H⁴⁰ ≤ b^a, and suppose every prime power p^e ∥ b
satisfies p^(40e) ≥ b. Then for every 0 < q ≤ H and r ∈ ℤ, r·b^a/q ≡ θ (mod 1) with θ = j/d, 0 ≤ j < d, gcd(d, b) =
1, d ≤ H.
*Proof.*
- Write q = q₁·d with q₁ composed of the primes of b and gcd(d, b) = 1.
- For p^e ∥ b: p^(v_p(q)) ≤ q ≤ H ≤ b^(a/40) ≤ p^(ea), so v_p(q) ≤ ea = v_p(b^a). Hence q₁ ∣ b^a. Write b^a = q₁u.
- Then r·b^a/q = ru/d, with d ≤ q ≤ H and d coprime to b. Reduce ru mod d. ∎
This is the port's proof with q₁ in place of P^i. The restatement changes the hypothesis of `clear_dyadic`,
`small_near`, `restore_coeff` and `pack` from "height ≤ b^a" to "height⁴⁰ ≤ b^a", which `make_rows` already holds.

**The exact condition** [P]. By Prop N6.1 [L, refereed], clearing for all q ≤ H holds iff ⌊log_p H⌋ ≤ a·v_p(b) for
every p ∣ b. At the bridge this is p^(a+1) > height for b = pq. A sufficient condition uniform in the bridge's
choices is p^(40 v_p(b)) ≥ b; for b = pq it reads q ≤ p³⁹.
- [C, `kill.out` T2] the iff checked exhaustively for b = 35, 77, 65, a ≤ 3, H ≤ min(b^a, 2000) in steps of 7:
  1631 cases, 0 mismatches.

**Consequence.** In N9 §3.2's split, the "2-adic" class (here the "p-adic" or "q-adic" class: v_p(q) > a) is EMPTY
for every small frequency. N9.3 [L, refereed] then gives NearGrid with the coprime spectrum for every small k, and
the bridge's other consumers of the spectrum are untouched (`echo_off`, `sample_l1` → `large_sieve`, `decode_inj`).

**The family.** The binding row is R16/R20 (Lemma N12.5 needs p^10 > b), so F₃ is as in §0. Non-empty, infinite
[P given Dirichlet/PNT in progressions, L]. Admissible:
- pq ≡ 1 (mod 4) iff p ≡ q (mod 4);
- pq ≢ 1 (mod 5) iff q ≢ p⁻¹ (mod 5);
- `full_sieve`'s port hypotheses "512 ≤ b, b % 5 ≠ 1, Even b ∨ b % 4 = 1" hold [L].
Targets: for odd b only t = none, as the port already does for odd prime powers (`finite_bounds_pp … (Or.inl rfl)`)
[L].

**Does anything depend on the number of prime factors?** Yes, in two places, so the general family is not done:
- N12.4 and N7.4's `small_rate` use one prime r with r^g ≥ R^(1/2) (the largest prime, q > √b). With three or more
  components the largest may be below √b.
- N12.5's slack is per component (component > b^(1/10)), which allows up to 9 components.
For "all components > b^(1/10)" with at most two components the arguments below go through unchanged [J]. For three
or more, R17 needs a joint version, not written.

## 2. The four sites on F₃

### 2.1 `clear_dyadic` (the bridge): served by N12.1

- The port's `bridge_input` → `bridge_at` → `make_rows` → `pack` → `restore_coeff` → `small_near` → `clear_dyadic`.
  It reads the family through `family_primePow` only in `clear_dyadic`, and otherwise through `legal_bands`
  (2 ≤ b) and sizes (2^s ≤ b in the port; `priceAL s` with s a size) [L, N10 census, its referee §2(ii) and §4 D].
- `bridge_at` also needs b ≥ 4·10^8 and the `choose_length` relations: base-general [L].
- So `BridgeInput p (density p)` over F₃ holds on paper for every p with C₀ = 100000001, 0 < η ≤ 1/20: the
  compiled proof with N12.1 in place of the port's `clear_dyadic` [P for N12.1; J for "compiled by type"].

### 2.2 `Low.eventual_exterior`

The pair (P, k) went only to `inventory_start` → `mean_start` → `low_failures` (R6) and to `high_first` →
`transfer` (R14) [L, N10 §2, confirmed by its referee].

**Lemma N12.2 [P, with N2's recursion as N6.3 states it, L] (low start at b = pq, p, q ≥ 5).**
In N2 Lemma 2.7's notation (W_k, good, F, m = |F|): b·#{n < b^k : n mod b irregular or W_k(n) not good} ≤
b^k·(3(p + q) + 2·startCost(k, m)). Hence the conclusion of `low_failures` holds with Λ := ⌊p/4⌋ in place of
2^⌊s/3⌋: Λ·failures ≤ 2·b^k·startCost.
*Proof.*
- **Irregular first digits:** x₀ ≡ 0, 1 or 2·3⁻¹ modulo p or modulo q. That is at most 3q + 3p residues in [0, b).
- **Regular x₀:** by CRT the fibres of x ↦ x² and x ↦ x³ on ℤ/b have at most 2·2 and 3·3 elements, so
  f₁ ≤ 3(p + q) + 13m.
- **Next digit (N2's computation, as in N6.3):**
  - the digits are d_k(n²) ≡ c₂ + 2x₀z and d_k(n³) ≡ c₃ + 3x₀²z;
  - for regular x₀: gcd(2x₀, b) = gcd(3x₀², b) = gcd(x₀(3x₀ − 2), b) = 1 (p, q odd, ≠ 3, units);
  - so at most 2|D| + 1 bad z, with |D| ≤ 2k + m.
- **Induction:** b·f_k ≤ b^k[3(p+q) + 13m + Σ_{i<k}(4i + 1 + 2m)] ≤ b^k[3(p+q) + 2·startCost].
- **The scale:** with S = startCost ≥ 3 and Λ ≤ p/4,
  Λ(3(p+q) + 2S) ≤ (p/4)·6q + (p/4)·2S ≤ 1.5b + pS/2 ≤ 2bS. ∎

**Consumer [L, port `mean_start`, `inventory_start`].** They use the failure bound through the number 2^(s/3) only.
Restated with Λ, `mean_start` gives |mean − 1| ≤ 6·startCost/Λ. `inventory_start` needs 2000·startCost(T) ≤ Λ for
T ≤ 1152, about 10^10 ≤ b^(1/10)/4: true for b ≥ 2^400. It is a changed constant, class (b). The port's statement
holds verbatim only when p/4 ≥ 2^(s/3), i.e. p ≳ 4b^(1/3).
- Not computed at small b: that needs N2's definition of "good", which I did not read [limit].

**Lemma N12.3 [P, given Proposition TV] (low transfer, per ν, per step).** Let b ≥ 2^120000 have all prime factors
≥ 5, with c := min over p^e ∥ b of p^e ≥ 2^200. For μ with D μ ≤ 4, i ≥ 1152 and room size μ − 2i ≥ b/2:
|ρ_i(μ) − ρ_(i−1)(μ)| ≤ E(i) := 16^i·(32·c^(−(m−1)/4) + 64·b^(−m/32)), with m = ⌊i/6⌋.
*Proof.* This is Lemma N8.2 (as repaired: any 1 ≤ n ≤ m) with steps (a)–(d) verbatim and L := (b^(m−1)ℤ/B)², i.e. the
retained top word is a single digit pair and no 2-adic class is kept.
- (c′) The modes of f = φ − E[φ | W mod L] are the p ∉ ann(L) = (b ℤ/B)², i.e. b ∤ (p₁, p₂). For such p some prime
  r ∣ b has min v_r(p_i) < v_r(b) = e_r, so v_r(Q_p) ≥ (m−1)e_r + 1.
- (d′) The survival count (N8.2 (d), needs r ≠ 2, 3) gives Pr_a ≤ 2r^(−⌈β/2⌉) ≤ 2c^(−(m−1)/2). So E_unif Ψ ≤
  32c^(−(m−1)/2). TV applies: τ(b^r) = (r+1)² ≤ b^(m/16) for b = pq; for any fixed number of components it is
  (r+1)^ω.
- (e′) E[φ | W mod L] averages the top digit pair uniformly. Undoing the signs, the φ̃ part equals ρ_(i−1)(μ)
  exactly (`mass_add`; D ≡ 1).
- Sizes: c ≥ 2^200 and b ≥ 2^120000 give 16^i·32·c^(−(m−1)/4) ≤ 2^(4i+5−50(i/6−2)) = 2^(105−4.33i). The b-part is
  ≤ 2^(262−38.6i) as in N8. ∎
**Consequence.** Σ_(i=1153..g) E(i) < 2^(−4800). So |mixed ν g g − mixed ν g 1152| ≤ high ν g·2^(−4800) (`expose_high`,
weights ≥ 0) ≤ 0.035·|A_b| (high ≤ 2a by `HighLaw`). That is h₁ of `independent_bound` [L, budget 0.035 + 0.055 +
0.01]. Neither the start estimate at depths below 1152 nor a weighting is needed.
- **The package's own uniform lemma is false at pq** [P, C]. With `low_pair_bound`/`pp_active_count` in the form
  "X² ≤ K", a mode carrying only p-part gives N/B = 2p^(−⌈(k+1)/2⌉) at best (T1: the bound 2r^(−⌈e/2⌉) is attained,
  ratio exactly 1.0000 at r = 5, 7, 11, 13, e ≤ 3). Then X = b^(k/2) > p^((k+1)/2)/2 for k ≥ 3: false as stated. It
  is off the path after N12.3. The instance block_mix uses (X = b^u, k+1 = 16u) would need p ≥ b^(1/8); not used.

### 2.3 `Core.band` (middle) and 2.4 `upper_estimate` (upper): the divisibility rows

Rows and arguments (N6's numbering; consumers as read by N7 and its referee [L]):
- **R15a** (powers of b totally ordered by divisibility) [P]: true for any b.
- **R21** (`ratiosAH`), **R15b** (`dy_pow`): N7.2 verbatim. Bands are `bandAI` with start b^place and width b^len,
  and U = b^(L−g−q) from `baseAI`; powers of b are comparable. R15b is not needed after R19 and R21.
- **R18** (`drop_shift`): subsumed by R19, as in N7.
- **R19** (`no_smallAC` → `slope_testAC` chain): Lemma N12.4.
- **R16, R20, R22** (`separateAG`, `prime_splitAG`, `BaseAG.dy`; R22's Lean step): Lemma N12.5.
- **R17** (`Retained.no_small`, `Selection.pool`, `small_rate`): N7.3, N7.4 with q in place of ℓ (below).

**Lemma N12.4 [P] (W ∤ a′m; replaces N7.1; holds for every b ≥ 6).** Hypotheses as N7.1
[L, N7-REFEREE §B]: R = b^g, A = R⁴², W = b^x, R⁴³⁰ ≤ L, L¹⁶ ≤ W, 0 < c ≤ R¹⁷, 0 < |j| < J ≤ R⁵, a ∈ ℤ, 0 < m ≤ 4L⁴,
a′ = 3cj + Aa. Then W ∤ a′m.
*Proof.*
- Let S be the set of primes r ∣ b with v_r(3cj) ≥ 42g·e_r. Then Π_{r∈S} r^(e_r) ≤ (3c|j|)^(1/(42g)) <
  (3R²²)^(1/(42g)) ≤ b^(0.53).
- So the complementary part D := Π_{r∉S} r^(e_r) is ≥ b^(0.47), and in particular S^c is non-empty.
- For r ∉ S: v_r(Aa) ≥ 42g·e_r > v_r(3cj), so v_r(a′) = v_r(3cj).
- If W ∣ a′m then D^x ∣ a′m, so D^x divides (the S^c-part of 3cj)·m, whose size is ≤ 3R²²·4L⁴ < L^(4.06).
- But D^x ≥ b^(0.47x) ≥ L^(16·0.47) > L^(4.06). Contradiction. (a′ ≠ 0 as in N7.1.) ∎
The consumer takes only the non-divisibility (`nonzeroAC`, `modular_strideAC`) [L, N7 referee §B]. The added
hypothesis is ScaleAC's c ≤ R¹⁷, J ≤ R⁵, as in N7.

**Lemma N12.5 [P] (`separateAG` at R = b^g, every component > b^(1/10)).** Hypotheses as N6.6 [L]: R⁴²W = UQ,
R⁷³⁰ ∣ Q, 0 < C < R⁷⁰⁰, |r|, |j| ≤ R, rU + jV ≠ 0, V ≤ U·R¹⁰ or (U·R¹⁰ ∣ V and r ≠ 0). Then R⁴²W ∤ C(rU + jV).
*Proof.*
- The size branch is base-free (`tinyAG`).
- Otherwise V = U·R¹⁰·d and the claim is Q ∤ C·X with X = r + jR¹⁰d.
- For each r′^e ∥ b: v_{r′}(r) ≤ g·log_{r′} b < 10g·e ≤ v_{r′}(jR¹⁰d) (the component exceeds b^(1/10)). So
  v_{r′}(X) = v_{r′}(r) for every r′ ∣ b, and the b-part of X equals that of r, which is ≤ |r| ≤ b^g.
- If Q ∣ CX, then b^(730g) ∣ CX, so the b-part of C is ≥ b^(730g)/b^g > b^(700g) > C. Contradiction. ∎
At b = pq this needs q < p⁹: the threshold of F₃. N6.6's one-prime argument would need q > b^(0.96), which never
holds for b = pq with large p.

**R17 with q** [P, by substitution in N7.3/N7.4 as the N7 referee derived them]. Use the larger prime q (q > √b).
- **N7.3:** v_q(3·q′·j) ≤ log_q(3R⁴) ≤ 8g + 1 (q′, j ≤ R²); with q^g ∤ m and q^g ∤ d: total ≤ 10g − 1 < 15g ≤ v_q(G).
- **N7.4:** discarded a ≤ 2R²¹⁰/q^g + 6R¹⁰⁰(210g+1)² (τ(R²¹⁰) = (210g+1)² at b = pq); C ≤ 7 with ℓ^g → q^g.
- **`small_rate`:** 1/q^g ≤ b^(−g/2) = R^(−1/2) ≤ y² (from 1/R ≤ y⁴). This is where q > √b is used.
- **Upper scales:** `Pick.cell` builds P, Q, R as powers of b; `Window.retained` uses them only for positivity, the
  divisibility P²R³⁸ ∣ Q (R15a) and the field `dyadic`, read only by `Retained.no_small` [L, N10 §3, its referee §4].
- **Fields to change:** `DataAH` (`prime`, `dw`, `dl` → powers of b), `BoxAC.powers` (removed: N12.4 needs only
  W = b^x), `BaseAG.dy` (→ R = b^g), `Retained.dyadic` (→ R = b^g with the q^g exclusions), `discarded`/`badD`.

### 2.5 What used "2" specifically

- `alphabet_gap` is "Even b ∨ 9 ≤ b" [L]: holds.
- Targets "t = none ∨ Even b": only t = none for odd b, as in the port's odd prime powers [L].
- N8.1 parity forcing: irrelevant (b odd).
- Z12.11's exact 2-adic part D_n: not needed (N12.3).
- `absorb_signs` in powers of 2 is a size [L, port log leg 9].
- The `Nat.prime_two` sites in the closure (`units_separate`, `affine_injective`, `first_clean`, `pp_mode_block`)
  lie below rows 14/15, replaced by N12.2/N12.3 [L, N10 referee E1].
- `Dyadic` has no closure user [L, N10 referee].

## 3. The 25 steps of N10, on F₃, and the sparse comparison

### 3.1 Table

C = compiled, base-general (types read; hypotheses true on F₃). S = holds on paper on F₃ (argument named). O = open.
F = false and off the path.

| # | Step | N10 status on F₂ | On F₃ | Evidence |
|---|---|---|---|---|
| 1 | interface facts (2 ≤ b, mod 4, mod 5) | C | C | pq ≡ 1 mod 4, ≢ 1 mod 5 by definition of F₃ |
| 2 | `legal_bands` | C | C | 2 ≤ b |
| 3 | `full_sieve`, `A_pos_pp`, `normalize`, admissibility | C | C | "Even b ∨ b%4=1", b%5≠1, 512 ≤ b; N6.0 for odd b |
| 4 | `dual_cover` | C | C | ∀ b ≥ N |
| 5 | spectrum, `fraction_props`, `echo_off`, `restore`, `sample_l1`, `decode_inj` | C | C | coprime-to-b spectrum |
| 6 | `rep_mem` | C | C | gcd(b, b−1) = 1 |
| 7 | `alphabet_gap` | C | C | 9 ≤ b |
| 8 | targets (`inventory_sum`, …) | C | C | t = none for odd b (as for odd prime powers) |
| 9 | sizes (LowBand, LowHead, LowHeadInit, `boundAL`) | C | C | 2^s ≤ b |
| 10 | `high_law` | C | C | N10 §2: 2 ≤ b, sizes |
| 11 | `decouple_relative`, `low_first` | C | C | N10 §2 |
| 12 | `sparse_of_bridge`, `two_bands`, `sparse_band` | C | C | consume `BridgeInput` |
| 13 | `exponent_cutoff`, `guard_room`, `has_room` | C | C | sizes |
| 14 | low start (R6, R25) | S (N6.3) | S (N12.2, scale ⌊p/4⌋) | §2.2 |
| 15 | low transfer (R14, R12) | S (Z12.11) | S (N12.3 per step; chain bypassed) | §2.2; R12 not needed |
| 16 | exterior forwarding | S | S | (P, k) only to 14, 15 [L] |
| 17 | R15b | S (N7) | S (N7.2 verbatim; not needed) | §2.3 |
| 18 | R16, R20, R22 (`separateAG`) | S (N6.6, ℓ > 2^24.2) | S (N12.5, q < p⁹) | §2.3 |
| 19 | R17, R15a (upper) | S (N7.3/N7.4, ℓ) | S (N7.3/N7.4 with q > √b) | §2.3 |
| 20 | R18 | S | S (subsumed by 21) | §2.3 |
| 21 | R19 (`no_smallAC` chain) | S (N7.1, ℓ) | S (N12.4, both primes) | §2.3 |
| 22 | R21 | S (N7.2) | S (N7.2 verbatim) | §2.3 |
| 23 | middle/upper forwarding | S | S | dy/PScale forwarded to 17–22 only [L, N10 referee §4] |
| 24 | the bridge (`clear_dyadic` …) | O (and false, Z12.13) | **S (N12.1)** | §1, §2.1 |
| 25 | `low_pair_bound`/`low_grid_mixing`; `family_primePow` | F, off path | F, off path | §2.2 (false at pq in the "X² ≤ K" form); b = pq is not a prime power |

Counts on F₃: C 13, S 11 (rows 14–24), O 0, F off the path 1 group.

### 3.2 `BridgeInput` on F₃ and the analogue of N9.1

- **True on paper** (§2.1), for every p with C₀ = 100000001 and 0 < η ≤ 1/20, mask by mask: the compiled proof
  plus N12.1. So CommonSparse (Z12.13) is not needed here: the stronger form holds.
- **The analogue of N9.1** [P]: masks f_i(d) = e(−d·b^i/p^F) at every position make the digit word e(−n²/p^F).
  - If F ≤ a: p^F ∣ b^a, the frequency is cleared (N12.1) and the model contains it; the restore bound of N9.3
    applies.
  - If F > a: p^F ≥ p^(a+1) > height ≥ e^(10^8·b), so the frequency is not small. The band average is a Gauss sum
    of modulus about p^(−F/2) ≤ height^(−1/2) ≤ e^(−5·10^7·b), far below the budget e^(−101b)·|A_b|/|band|
    (|band| ≥ |A_b|/b).
  - The difference with F₂: there 2^(G+2) ≤ height while 2^(G+2) ∤ b^a. A prime that is small against b is what
    makes a small frequency uncleared. On F₃ no prime is small.
## 4. The resulting statement and its hypotheses

**Statement (candidate; on paper; not compiled; unrefereed).** There is B such that every b = pq ∈ F₃ with b ≥ B has
a nice number. B ≥ 2^120000 (`eventual_exterior`'s cutoff), and B also absorbs the bridge's N and the other ∃'s of
the proof: not effective.

**Restated steps** (all others: compiled port, by type): N12.1 (rows 24, 5), N12.2 (14), N12.3 (15, 16), N12.4
(20, 21), N12.5 (18), N7.2 verbatim (17, 22), N7.3/N7.4 with q (19), and the field changes of §2.3.
**Cited:** Proposition TV (W3, read twice), N6.0, N6.1, N9.3 (refereed), N8.2's steps (a)–(d) (refereed in Z12.11).

**Every hypothesis, and why it is not false:**
- **"p, q primes, p < q, q < p⁹":**
  - satisfiable (pairs p < q < 2p exist for large p);
  - N12.5 needs exactly p¹⁰ > b; N12.1 needs only p⁴⁰ ≥ b;
  - N12.3 needs p ≥ 2^200, implied by b ≥ 2^120000 and p > b^(1/10).
- **"pq ≡ 1 (mod 4)":** needed for the digit-sum class at odd b (N6.0); satisfiable (p ≡ q mod 4).
- **"pq ≢ 1 (mod 5)":** `full_sieve` (N2 Lemma 2.2); satisfiable (p ≡ q ≡ 3 mod 5 gives pq ≡ 4).
- **"b ≥ B":** B exists by the proof's own ∃. The lower bound 2^120000 is consistent with p > b^(1/10) (p ≥ 2^12000).
- **"height⁴⁰ ≤ b^a" at the bridge:** supplied by `bridge_at` from `choose_length` [L]; not an added hypothesis.
- **"room size μ − 2i ≥ b/2" in N12.3:** μ = ν − heads, size b − 2g, 8g ≤ b (`guard_room`) [L].
- **"c ≤ R¹⁷, J ≤ R⁵" in N12.4:** fields of ScaleAC (`actual_scaleAC`'s hypotheses ju, cu) [L via N7 referee].
- **"q > √b" in R17:** automatic for b = pq with p < q.
- **No hypothesis of the form "the sparse comparison holds":** it is derived (§3.2).
- **Exposed** (could be false, not shown false):
  - N12.2's reliance on N2's recursion in N6.3's form;
  - the claim that the rest is base-general by type (G1 of N10's referee: `PairedLayout.Scale.locate` runs `tauto`
    with the membership in context).

## 5. Kill attempts [C, `kill.out`]

- **T1** (the survival count behind N12.3 and the falsity of the uniform lemma): for r ∈ {5, 7, 11, 13}, e ≤ 3
  (r^(3e) ≤ 2·10^6), all modes (u, v) mod r^e not both divisible by r: N_r/r^e ≤ 2r^(−⌈e/2⌉) holds, with equality
  attained. It cannot show the TV part of N12.3 (needs r ≥ 5m and huge b).
- **T2** (clearing iff, N12.1 and N6.1): b ∈ {35, 77, 65}, a ≤ 3, H ≤ 2000: 1631 cases, 0 mismatches. It cannot
  reach the bridge's true sizes (H ≥ e^(10^8 b)).
- **T3** (b = 35, B = 35², K = 35, a thin sample of non-killed modes): N/B ≤ 0.2, half of 2/5 (CRT product form).
- **Not computed, and why:**
  - N12.2 needs N2's definition of "good", not read;
  - N12.4 and N12.5 have exponents in the hundreds (R⁷³⁰), out of reach at small b; their proofs are two lines of
    valuations;
  - the N9.1-analogue band average at small pq cannot exhibit the regime F > a with p^(a+1) > height: that needs
    height ≥ e^(10^8 b).
- **Kill attempt on the weakest hypothesis (q < p⁹) by argument** [P]. At q ≥ p^10 N12.5's proof breaks: v_p(r) can
  reach g·log_p b ≥ 10g. A counterexample to `separateAG` itself would need C ≈ b^(700g) with exact valuations at
  b ≈ p^11; not attempted. So the threshold is where the argument stops, not a proven boundary.

## Kill criterion

Not met. No step on the path is false without a restatement serving its consumer, and no open statement remains,
at the levels above. This is [J] until refereed: three of the five restatements are new here.

## What was read, what was not

- **Read [L]:**
  - the archive and the port's `clear_dyadic`, `small_near`, `restore_coeff`, `make_rows` (signature),
    `bridge_at`, `bridge_input`, `height_min`, `height_max`, `choose_length`;
  - the records Z12.13 and N9 §3.2;
  - from earlier legs: N6, N7, N8 and N10 with their referees.
- **Not read:**
  - N2 Lemma 2.7 itself (used through N6.3);
  - the bodies of `mean_start`, `pack`, `apply_rows`;
  - the proof of TV;
  - N11 (not used);
  - N9 beyond §3.2 and the record.
- **Not done:** the general family with three or more components (R17 needs a joint argument); a compile (it would
  settle the census and G1).

## Slips

The first T1 run hit its own `timeout 20` cap (range too large); it was killed by the cap, not by me, and rerun
smaller. Otherwise none: one process at a time, nothing under /tmp, no Lean, no subagents, the public working copy
untouched, the patch only read, nothing sent.
