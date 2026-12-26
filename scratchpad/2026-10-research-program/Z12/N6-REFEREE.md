Verdicts: 1 N6.0 CONFIRMED · 2 N6.1 and its reading CONFIRMED · 3 N6.2 CONFIRMED AFTER THE REPAIR GIVEN (the proposition is right; the consumer chain it names is not in the closure; the right one is `sample_l1` at position ℓ, §B) · 4 N6.3, N6.5, N6.6 CONFIRMED, R14 paragraph CONFIRMED AFTER THE REPAIR GIVEN (§C4) · 5 table and C1–C10 CONFIRMED AFTER THE REPAIR GIVEN (C3 violates the package form's hypothesis; repaired example computed, §C) · 6 verdict CONFIRMED AFTER THE REPAIR GIVEN (wording, §E).

# Referee report on N6 (bases that are not prime powers)

Report of brief `Z12/BRIEF-N6-REFEREE.md`. Working files `Z12/n6-ref/` (`check.py` → `check.out`, `p2roots.py` →
`p2roots.out`; exact Python integers and `Fraction`). Labels: [P] proved here by the referee, [C] computed here
(program and range), [L] read in the source or elsewhere, not re-proved, [J] judgement. No text of the outside package
or of the port is copied here: declaration names, single quoted statements, words.

## State and next step

- 21:26 UTC (`date -u`): file created; brief, `TOOLS/IVORY-RULES.md`, rules of `W3/BRIEF.md`, N6 read whole.
- 21:26–21:30 UTC: read in the archive (`Z12/src-df752ab/.../Niceness-1-Lean-494/`): `ClearDyadic`, `GridRestore`,
  `PhaseEscape`, `BlockPairs`, `GuardScales`, `SparseAll`, `BridgeInput`, `TierMass`, `GridGram`, `InnerMass`,
  `LargeSieve`, `Decode`, `SignedBlocks`, `SparseSeries`, `MixingRange`, `LowCoeff`; regenerated `TariffBase`,
  `Tariff`, `AuxSlopes`, `AuxDense`, `LowArithmetic`, `AuxVertical`, `AuxDistribution` in `Z12/audit-lean/gen39/`;
  `UpperSlopeDelta`; the closure tables `Z12/audit-lean/closure-conjecture_one-*.tsv`; the port patch (read in place
  with `grep`/`sed`, not copied).
- 21:29–21:33 UTC: `check.py` run twice (under 10 s each); `p2roots.py` first run hit its 120 s cap (slip, §F),
  rerun with t ≤ 7 in 5 s.
- 21:33 UTC: report written. 21:35 UTC (`date -u`): `ps -o pid,ni,etimes,cmd -u $USER` read: no python process
  of mine. Nothing of mine runs. The M4 and eventeo were not used.

## Errors and missed hypotheses (first)

1. **N6.2's consumer chain is wrong** (N6 §0, §4.1, table row R2's consumer). `phase_escape` and `block_witness` are
   NOT in the dependency closure of `Niceness.conjecture_one` [L: `closure-conjecture_one-modules.tsv`: `MixingRange`
   0 declarations in the closure, `PhaseEscape` 2 (`Spaced`, `spaced_gap`), `BlockPairs` 3 (`spaced_sub` and its
   auxiliaries); `closure-summary.txt` lists `MixingRange` among the 25 modules with nothing in the closure]. The
   spacing of the spectrum enters the sparse bridge through `echo_off` (inside `restore`, position 0) and through
   `sample_l1` → `sample_l2` at positions 0 AND ℓ → `Perm.large_sieve` → `spaced_alphabet` → `separated_reduced` →
   `spaced_sub` / `spaced_gap`; `sample_l1` feeds the field `projected` of `pack`, whose field `near` is
   `restore_coeff` → `restore` → `small_near`. So the "one set for both" claim is TRUE (both fields of the same
   `Rows` object use `spectrum p b`), but via `sample_l1`, and the decisive position is ℓ, not 1. N6.2 still applies:
   §B gives the repair (and a stronger form).
2. **C3 does not satisfy the package statement's hypothesis.** The ported `pp_active_count` assumes "2*a+1 ≤ k"
   (X = P^a, K = P^k); C3 takes X = b, K = b² (a = 1, k = 2). It refutes the X² ≤ K form of N2 Cor. 2.9′ with b in
   place of p, not the package's form. Repaired example [C]: a = 1, k = 3, e = 4, B = b⁴, u = v = ℓ⁴: hypothesis
   holds, N = 4ℓ⁴, X·N = 8ℓ⁵ > 2B = 32ℓ⁴ for ℓ ≥ 5 (b = 10: 25000 > 20000; b = 14: 134456 > 76832). Row R14 stays (d).
3. **R14 paragraph cites N2 Lemma 2.9 at p = 2**, where that lemma (stated for odd p) does not apply. [C] exhaustive
   for t ≤ 7 (all u, v mod 2^t not both even): max N·2^(t/2)/2^t = 2 ≤ √12, so the bound is plausible; not proved.
4. Minor: `smallAL` is defined in the regenerated `Tariff`, `high` in `TariffBase` (N6 cites `TariffBase` for both).

## A. The mathematics of N6.1 and N6.2 [P]

**N6.1.** (⇐) For p ∣ b, v_p(q) ≤ ⌊log_p q⌋ ≤ ⌊log_p H⌋ ≤ a·v_p(b), so the b-part q₁ of q divides b^a; then
r·b^a/q = (r·b^a/q₁)/q₂ with integer numerator and q₂ coprime to b, so the reduced denominator divides q₂. (⇒) e =
⌊log_p H⌋ > a·v_p(b): q = p^e ≤ H, r = 1, b^a/p^e has reduced denominator exactly p^(e − a·v_p(b)) > 1. Correct; the
hypothesis H ≤ b^a is not needed. [C] the equivalence by exhaustion, 2 ≤ b ≤ 30, a ≤ 3, H ≤ min(b^a, 60): 3638 cases,
0 disagreements. The reading [L]: `height` = ⌊e^(C₀b)⌋, `rate` = 100000001, a = guard − w ≤ guard = ⌊3η·rootLen⌋;
for η = 1/20, a ≤ 0.03(b + 3), so 10^8·b/a ≥ 3·10^9 for b ≥ 27: the stated threshold is right (it drops a ln p term
from the floor, harmless at the package's sizes). Fails at every b = 2ℓ (v₂ = 1): confirmed.

**N6.2 as stated.** Checked every step. k₀ = 0 is small (q = 1, z = 0); k₁ = A/2^(av+1) is an integer < A because
v(2a + m) ≥ av + 1, and small (q = 2^(av+1) ≤ H, z = 1, remainder 0); k₁/b^(a+m) = o^a/2 ≡ 1/2. (i) gives θ₀, θ₁
within δ = H/b^(a+m) of ℤ and of 1/2 + ℤ. δ < 1/4: δ ≤ b^(−3a/4−m) and b ≥ 6. θ₁ − θ₀ ∉ ℤ since its distance to ℤ is
≥ 1/2 − 2δ > 0. At i = 1: distance of (θ₁ − θ₀)b to ℤ ≤ 2δb ≤ 2H/b^a (m ≥ 1) ≤ 2H^(−3) (H⁴ ≤ b^a) < H^(−2) (H ≥ 3).
All correct. The b = 2^k remark is right (2^(av+1) ≤ H and H⁴ ≤ 2^(av) are incompatible). [C] four small instances
and one with the package's relations (b = 2·3^27, a = ℓ = 12, m = 24, H = 2^13: H⁴⁰ ≤ b^ℓ, 2^(a+1) ≤ H): k₀, k₁ small
by the definition of `high`, k₁/b^(a+m) ≡ 1/2 exactly, the chain of inequalities holds.

**Attempts to break it.** (1) Θ with no element near 1/2: excluded by (i) at k₁, which is genuinely small. (2) Θ
with θ₁ = 1/2 + ε, ε ≠ 0, chosen so that the pair escapes later: (ii) for all i fails already at i = 1; even for the
weaker "window" use (gap needed only at the window start s, as in `phase_escape`), any s with 2δb^s < H^(−2) fails.
(3) θ₁ with denominator coprime to b: then |θ₁ − 1/2| ≥ 1/(2·den), so den ≥ b^(a+m)/(2H) ≫ H², and the pair is not
`Spaced` with bound H² anyway. (4) Reading (ii) over a window excluding i = 1: answered from the source in §B; the
closure uses i = ℓ, where the same argument works. No escape found.

**Extension (N6 §5) [P].** For p ∣ b with p^(a·v_p(b)+1) ≤ H: k₁ = A/p^(a·v_p(b)+1), k₁/b^(a+m) = c/p with p ∤ c,
θ₁ within δ of c/p + ℤ, 2δ < 1/p (δ ≤ b^(−7/4), p ≤ b), and (θ₁ − θ₀)b^i ≡ εb^i mod 1 for i ≥ 1 since p ∣ b. Correct.

## B. The reading of the package [L, each read by me]

- `smallAL A Z` = the k < A that are not `high A k Z`; `high A κ H`: every q ≠ 0 with |q| ≤ H has H < |qκ − zA| for
  every z. So k₀, k₁ are small as N6 says.
- `NearGrid p b U V x`: some θ ∈ `spectrum p b` and z with |x − (θ + z)|·V ≤ height/U; `small_near` gives it for
  x = k/b^(a+m+a)·b^a, U = b^a, V = b^m, every k ∈ `smallAL (b^(a+m+a)) (height p b)`: this is N6.2's (i).
- `spaced_sub`: two members of `fractions p b` with non-integral difference give
  `Spaced b (height p b ^ 2) (freq u - freq v)`; the port keeps this (family hypothesis dropped, `fractions` now
  "Nat.Coprime b u.2").
- **The decisive question.** The statement of `spaced_gap` is
  `theorem spaced_gap {b H : ℕ} {x : ℝ} (hx : Spaced b H x) (s : ℕ) (j : ℤ) : 1 ≤ (H:ℝ) * |x * (b:ℝ)^s - j|`:
  its conclusion ranges over EVERY s : ℕ, not a window. So N6.2's (ii) (all i ≥ 0, bound H²) is exactly what
  `Spaced b (H²)` yields. In the closure it is invoked at: s = 0 (`echo_off`, via `spaced_alphabet … 0 V`); s = 0 and
  s = ℓ (`sample_l1` calls `sample_l2` with s = 0 and with s = ℓ, block length b^(m−ℓ)); s = k·ℓ, k < J (`decode_inj`
  via `block_series`, `sum_at_ref`, `sparse_bound` in `MixBoth`: the permutation side, which shares `fractions p b`).
  `phase_escape` (gap only at the window start s) is outside the closure. Position ℓ ≥ 1 is used, so the
  obstruction applies.
- **Repair of N6.2's relevance, with a stronger form [P].** In `pack`: (H+1)⁴ ≤ b^ℓ and 2ℓ ≤ m; in `bridge_at`:
  H⁴⁰ ≤ b^ℓ and ℓ ≤ a (from "hpow (by unfold a; omega)"). Put x = (θ₁ − θ₀)·b^ℓ, N = b^(m−ℓ). Then b^ℓ/2 ∈ ℤ and
  ‖x‖ ≤ 2δb^ℓ = 2H·b^ℓ/b^(a+m) ≤ 2H/b^(a+ℓ) < H^(−2), so `spaced_gap` at s = ℓ fails. More: N·‖x‖ ≤ 2H/b^a < 1/2, so
  either ‖x‖ = 0 and |Σ_{k<N} e(kx)| = N, or |sin(πN‖x‖)|/|sin(π‖x‖)| ≥ 2N‖x‖/(π‖x‖) = 2N/π; and 2N/π > H² because
  N ≥ b^ℓ ≥ H⁴⁰. So the off-diagonal Gram bound "≤ height²" that `large_sieve` assumes (through `gram_bound`, D =
  height²) is FALSE for the pair (θ₀, θ₁), not merely unprovable by spacing. [C] at the package-shaped instance:
  N·2δb^ℓ ≈ 1.0·10^(−154) < 1/2 and 2N/π > H². Hence: no set Θ satisfies NearGrid for every small k AND the Gram
  hypothesis of `large_sieve` at position ℓ, at every even b ≠ 2^k (and every b with p^(a·v_p(b)+1) ≤ H) under the
  bridge's relations.
- `restore` itself is NOT obstructed: it needs spacing only at position 0 (`echo_off`), where θ₁ − θ₀ ≈ 1/2.
- Parameter relations: H⁴⁰ ≤ b^a in `bridge_at` ("ha"); `height_min`: e^(10^8·b) ≤ height; a = guard − w ≤ guard ≤
  3η·rootLen < b. Confirmed. The bridge's `Rows.near` is ‖coefficient of the digit word − coefficient of its
  projection onto `spectrum p b`‖ ≤ loss for every small k: confirmed.
- Port vs archive: the port changes `fractions` to denominators coprime to b, drops the family hypothesis from
  `spaced_sub`, `echo_off`, `restore`, `sample_l1`, `decode`, and generalises `clear_dyadic` to b = P^s through
  `family_primePow`; `BridgeInput` is restated over `primePowFamily`. None of these changes touches the positions or
  the shared spectrum, so the difference does not matter for N6.2.

## C. Lemmas and counterexamples

- **N6.0 [P, C].** b = 2ℓ: b mod 4 = 2; 2ℓ ≡ 1 mod 5 iff ℓ ≡ 3. Digit-sum: b even gives b(b−1)/2 ≡ 0 mod b − 1
  (ρ = 0); b ≡ 1 mod 4 with ρ = (b − 3)/2 (N2 Lemma 2.3, re-derived); b ≡ 3 mod 4 impossible (parity). A_b is
  "length roots filtered by the digit-sum congruence" [L, `Basic.sieveRoots`], so N2 Lemma 2.4's counting (re-read;
  it uses only a residue class mod b − 1) gives |A_b| ≥ b^(L−2) for b ≥ 64; b ≡ 1 mod 5 empties I_b (N2 Lemma 2.2,
  read). The ported `full_sieve` has exactly these hypotheses (512 ≤ b, b mod 5 ≠ 1, b even or ≡ 1 mod 4) [L].
  [C] the class exists iff b mod 4 ≠ 3, and ρ = 0 / (b−3)/2 work, for every 3 ≤ b < 400.
- **N6.3 [P, C].** Re-derived: 6 irregular first digits (three distinct classes mod ℓ for ℓ ≥ 5, two lifts each);
  CRT fibres ≤ 2 and ≤ 3; gcds ≤ 2 (ℓ ∤ x₀, ℓ ≠ 3, ℓ ∤ 3x₀ − 2); bad z ≤ 4|D| + 2; recursion g_(k+1) ≤ g_k + 8k + 2 + 4m
  gives b·f_k ≤ b^k(4k² − 2k + 4 + (4k + 1)m); 2·startCost minus that = 4k − 4 + 5m ≥ 0. The ported
  `low_failures` counts "not good" only, a subset, and has 2^s ≤ b, so 2^(s/3) ≤ b. [C] exhaustive for b = 10, 14,
  22, 26, k ≤ 3, four sets F each: all hold (equality at k = 1, m = 0, e.g. 60 ≤ 60 at b = 10).
- **N6.5 [P, C].** τ(b^r) = (r + 1)²; (193u)^(2/u) is decreasing for u ≥ 2 and 2316^(1/6) ≈ 3.64 < 4.
- **N6.6 [P].** Hypotheses as N6 states them [L, `separateAG`, `BaseAG` fields big, dy, den, eq, up, wp]. With
  V = U·R^10·d: R⁴²W = UQ, so the claim is Q ∤ C·X; v_ℓ(r) ≤ g(1 + log_ℓ 2) < 10g ≤ v_ℓ(jR^10 d) (r ≠ 0),
  v_ℓ(C) < 700g(1 + log_ℓ 2); 701(1 + log_ℓ 2) < 730 iff ℓ > 2^(701/29). The other branch is base-free size. Correct.
- **R14 paragraph:** CRT product N = N₂·N_ℓ, the ℓ-part bound and the reduced saving are right [P]; the 2-adic
  sentence needs error 3 above.
- **Counterexamples.** Each refutes the named statement with its 2-power or prime-power hypothesis replaced by
  "power of b = 2ℓ" (as intended); none refutes a package statement as written (their family or `Dyadic`
  hypotheses exclude 2ℓ). [C] at b = 10, 14, 26, 202, 2018 unless said:
  - C1 `clear_dyadic` (port: b ∈ `primePowFamily`, 0 < q ≤ height ≤ b^a, conclusion θ ∈ spectrum, r·b^a/q = θ + z):
    with the family replaced by b = 2ℓ and height := b^a, q = 16 ≤ b³ gives ℓ³/2: holds, all five. At the true
    height the same works (a = ⌈log_b height⌉ gives 2^(a+1) ≤ height).
  - C2: not a package statement (the "natural repair"); a correct illustration, refutes nothing.
  - C3: see error 2 (as written: hypothesis "2a+1 ≤ k" fails; repaired: refutes).
  - C4 `prime_splitAG`/`pp_split` (P^(a+c) ∣ xy ⟹ P^a ∣ x ∨ P^c ∣ y) with P := b: holds, all five.
  - C5 `dyadic_three` (q = 2^a, q³ ∣ b, q ∤ x, q ∤ y, b ∣ xyz ⟹ q ∣ z) with q := b, B = b³: holds.
  - C6 `drop_shift` (M = 2^e, R = 2^r, R ∤ u, M ∣ au ⟹ M ∣ aR) with powers of b: holds.
  - C7 `no_smallAC` (W = 2^e, T = 2^r, A·T ∣ W, A ∤ a, 0 < m < T ⟹ W ∤ am): holds.
  - C8 `Retained.no_small` (fields 4 ≤ R, R = 2^e, P²R³⁸ ∣ Q ≤ P²R⁴², R ∤ m, R ∤ d; R¹⁵ ∣ G, 0 < j, q ≤ R²) with
    R = b, P = 1, Q = R³⁸: every field but `dyadic` holds and G ∣ 3qjmd: holds.
  - C9 `separateAG` without `dy`, R = b: all hypotheses (incl. 36 ≤ R, r ≠ 0) and Q ∣ C·X at ℓ = 1031, 8191, 524287.
  - C10 `ratiosAH` (W = 2^k, a band of R⁴²W ⟹ `ratioAG R U (scaleAH band)`) with powers of b: g = 1, U = 1,
    W = b⁷³⁰, a band with start·width = b^1544/V: `BaseAG` without `dy` holds, `fits` holds, ratioAG fails, at b = 38,
    74 (36 ≤ R needs b ≥ 36; N6 gave C10 by hand only).

## D. The table

Spot-checked in the port [L]: R1 (`fractions`: "Nat.Coprime b u.2", base-general), R2 (`fraction_props` without the
family), R4 (`rep_mem`: the `Even b` hypothesis removed), R5 (`alphabet_gap`: "Even b ∨ 9 ≤ b"), R8 (`full_sieve`, as
in C), R9 (`dual_cover`: now "∀ b : ℕ, N ≤ b"), R11 (`boundAL`: "b≤2^s", base-general), R26 (`cancel_two` and the
`Aux*` modules: not in the closure, per the closure tables), R6 and R12 (b): N6.3, N6.5 above; R20 (b): N6.6.
All agree with N6's classes. Count of `family_primePow` uses [C, `grep -n` on the patch]: exactly four (patch lines
1097 `ClearDyadic`, 3619 `LowComplete`, 5336 `MiddleBand`, 6976 `UpperComplete`), plus its declaration (2492). The
family is otherwise opened only by `family_two_le`, `family_mod_four`, `family_mod_five` (base-general),
`family_not_three`, `family_not_five` (`ppFamily`), `family_even` (`powTwoFamily`, swap targets; b = 2ℓ is even).
Missed by the table [J]: no further use of one prime found. What the table under-describes: the spectrum's
spacing consumers (`echo_off`, `sample_l1`/`large_sieve`, and on the permutation side `decode_inj`/`block_series`)
are base-general rows that constrain any repair of R3; and the permutation side uses the same `fractions p b`, so a
changed spectrum also changes its kernel. Hidden uses inside sizes or `decide` were not searched (as N6 says).

## E. The verdict

- "The bridge cannot be repaired by changing the spectrum or weakening `clear_dyadic`": true within the package's
  design, i.e. one set Θ that must satisfy NearGrid for every small k (`restore_coeff`) AND the off-diagonal Gram
  bound of `large_sieve` at position ℓ (`sample_l1`); §B shows the Gram bound itself fails, so it is not only
  `spaced_gap` that breaks. As an absolute it is too strong: `Rows.near` and `sample_l1`'s CONCLUSION (an L¹ bound
  over Θ) are what the bridge consumes, and neither is excluded for a Θ with clustered pairs if proved by another
  argument (N6 says this itself in §0 and §4.1 "Open").
- "The existence statement is not excluded": correct.
- "Hardest open row = `BridgeInput` at b = 2ℓ": the transcription in N6 §0 matches the Lean statement (∃ N, ∀ b ≥ N
  in the family, ∀ m ∈ A b, ∀ f, g with `FewMasks … ρ`, ‖Σ over `Circle.band b (len b (m^2))` of `compareAt`‖ ≤
  e^(−101b)·|A b|), restricted to admissible b = 2ℓ (ℓ ≢ 3 mod 5). Missing: `compareAt` subtracts the product of the
  projections onto `spectrum p b`, so `BridgeInput` is a statement ABOUT the port's spectrum (denominators coprime
  to b); changing the spectrum (route α of N6) changes `BridgeInput` itself. "Hardest" is a judgement, not shown.

**What the record may say.** "N6 (refereed): at every even b that is not a power of 2, and every b with a prime p
with p^(a·v_p(b)+1) ≤ height, no frequency set satisfies both the near-grid property for every small frequency (used
by `restore_coeff`) and the off-diagonal Gram bound of the large sieve at position ℓ (used by `sample_l1`) under the
sparse bridge's own parameter relations; so the package's sparse bridge needs a new argument there, not a restated
lemma. Nothing about the existence of nice numbers in such bases follows. N6.0, N6.1, N6.3, N6.5, N6.6 proved;
counterexamples C1–C10 refute the prime-power statements with powers of b = 2ℓ in their place (C3 in a repaired
form)." It may NOT say that the obstruction runs through `phase_escape`/`block_witness`, nor that `BridgeInput` is
false at b = 2ℓ.

## F. Proved, computed, read; rules

- Proved here: N6.1 both directions; N6.2 and its extension; the position-ℓ form with the Gram lower bound 2N/π;
  N6.0; N6.3; N6.5; N6.6; the C10 construction. Computed: `n6-ref/check.out`, `n6-ref/p2roots.out`. Only read: the
  Lean statements named above, N2 Lemmas 2.2 and 2.4, the closure tables (built by an earlier audit, not rebuilt).
- Not checked: N6's precision (1) on the size of the digit word's coefficient at k₁; N6's open rows R15b–R22 beyond
  their statements; R14's consumers.
- Slip: the first run of `p2roots.py` (single process, nice 19, ulimit, timeout 120 s) hit its cap, longer than
  "a few seconds" on ivory; rerun with a smaller range in 5 s. Nothing under /tmp; no subagents, no Lean, nothing
  sent; the patch was read in place. End check: see the hand-back.
