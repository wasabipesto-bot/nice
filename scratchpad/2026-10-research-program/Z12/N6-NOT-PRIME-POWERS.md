# N6: nice numbers in bases that are not prime powers, first b = 2q (assessment with a kill criterion)

Report of brief `Z12/BRIEF-N6.md`. Working files: `Z12/n6/` (`cex.py`, `cex.out`). One agent, alone. Labels: [P] proved
here, [C] computed here (program and range), [J] judgement, [L] read as text elsewhere, not re-proved. Throughout,
b = 2ℓ with ℓ an odd prime (the brief's q; the letter q is kept for denominators, as in the package). Nothing of the
outside package's source text is in this file: declaration names, single quoted statements, words.

## State and next step

- 20:54 UTC (`date -u`): file created. Read: the brief, `TOOLS/IVORY-RULES.md`, the rules of `W3/BRIEF.md`,
  `Z12/N2-ODD-PRIME-POWERS.md` whole.
- 20:56 UTC: read `Z12/N3-CLOSURE.md`, `Z12/N5-PORT-DESIGN.md`, `Z12/N5-PORT-LOG.md` (all legs), `Z12/AUDIT-N5B.md`.
  Patch census (`grep` of `port-after-leg17.patch`, read-only, in place): the ported proof reaches "b is a prime
  power" ONLY through the interface lemma `Joint.family_primePow`, opened at four places (§1.1).
- 21:05–21:10 UTC: `n6/cex.py`; first run hit the 300 s cap (my loop over 2018³ residues), rerun in under a second.
- 21:11–21:13 UTC: read the paper's five prime-power invocations; TL.5, TL.6 entries and the first referee check of
  TL.6; the package's `ClearDyadic`, `GridRestore.restore` (statement), `PhaseEscape`, `BlockPairs`, `GuardScales`,
  `SparseAll`, `BridgeInput`; the regenerated `BaseAG`, `separateAG`, `ratiosAH`, `ratio_powAG`, `BandAB`.
- 21:16 UTC (`date -u`): report written (§0–§5). Next step if the session continues: read the consumers of the
  c2 rows (R15b–R21: `ScaleAC.box`, `rowsAH`, `progressionAH`, `Window.retained`, `cell_energy`) to decide whether
  scales that are powers of ℓ alone can replace powers of b there.
- 21:17 UTC (`date -u`): `ps` read, no process of mine; handed back.
- 21:38 UTC (`date -u`): repairs of the referee's report `Z12/N6-REFEREE.md` applied in place (last section); `n6/cex.py`
  extended (package-form C3, the p = 2 root check) and rerun under `timeout 20` in about a second. No disagreement.
- Nothing of mine runs anywhere. The M4 and eventeo were not used.

## 0. Result in brief (limits first)

- **Nothing about the existence of nice numbers in any base 2ℓ is proved or claimed.** No Lean written or compiled.
- **Verdict: no kill proved; a list.** But one row is false and, within the package's design, cannot be repaired by
  weakening statements: **the sparse bridge (rows R3 with R2, leaf A3 `clear_dyadic` and the paper's §17).**
  Propositions N6.2 and N6.2′ [P] show that at EVERY even base that is not a power of 2, under the bridge's own
  parameter relations (2^(a+1) ≤ H, H⁴⁰ ≤ b^ℓ, ℓ ≤ a, 2ℓ ≤ m), no frequency set Θ can serve both consumers of the
  spectrum inside one `Rows` object of `pack`: the near-grid property for every small frequency (field `near`:
  `restore_coeff` → `restore` → `small_near`) and the off-diagonal Gram bound of the large sieve at digit position ℓ
  (field `projected`: `sample_l1` → `sample_l2` → `Perm.large_sieve` → `spaced_alphabet` → `separated_reduced` →
  `spaced_sub`/`spaced_gap`). For the pair Θ is forced to contain, that Gram entry is ≥ 2N/π > H²: the hypothesis of
  the large sieve itself is false there. `restore` itself is not obstructed (it needs spacing at position 0 only,
  via `echo_off`). So, within the package's design, this step needs a different argument, not a restated lemma. This
  is a kill of the package's bridge at b = 2ℓ within its design, not of the theorem; a bridge that tolerates a
  structured set of clustered pairs is not excluded, and none is written.
- **Rows (27 lines, §2): (a) 13, (b) 4, (c) 1, (d) 9.** The (d) rows other than R3 have weaker true statements (one prime ℓ
  in place of b, or b-powers plus size); whether those serve their consumers is NOT decided (consumers not read).
- **Proved here [P]:** admissibility of b = 2ℓ (Prop N6.0: exactly ℓ ≢ 3 mod 5, then |A_b| ≥ b^(L−2) for b ≥ 64);
  the iff-criterion for clearing (Prop N6.1); the bridge obstruction (Props N6.2, N6.2′); the low initialisation at b = 2ℓ
  with no sub-digit scale (Lemma N6.3, the ported `low_failures` conclusion holds); the divisor bound (Lemma N6.5); roots mod 2^t (Lemma N6.7);
  `separateAG` with R = b^g true for ℓ > 2^24.2 (Lemma N6.6). Exact counterexamples [C] for nine statements (§3).
- **Hardest open row** (§4, "hardest" is [J]): the sparse comparison `BridgeInput` at b = 2ℓ, i.e. for
  C₀ = 100000001, 0 < η ≤ 1/20: ∃ N, ∀ b = 2ℓ ≥ N (ℓ ≢ 3 mod 5), ∀ m ∈ A_b, ∀ masks f, g with `FewMasks` (density
  η/(32·depth)), ‖Σ_{n ∈ band} compareAt(f, g, n)‖ ≤ e^(−101b)·|A_b|. `compareAt` subtracts the product of the
  projections onto `spectrum p b`, so this is a statement about the port's spectrum (denominators coprime to b): a
  route that changes the spectrum changes `BridgeInput` itself. It is NOT shown false at b = 2ℓ.

## 1. Where the present proof uses "one prime"

### 1.1 The interface of the port [L, C: grep of the patch]

After leg 17 the family `primePowFamily` is opened only through `family_primePow` ("b ∈ primePowFamily → ∃ P s,
P.Prime ∧ b = P^s"), `family_two_le`, `family_mod_four`, `family_mod_five` (and `family_not_three`,
`family_not_five`, now without user). `family_primePow` is opened at exactly four places [C, `grep -n` on the
patch, lines 1097, 3619, 5336, 6976]:

| consumer | what it does with b = P^s | rows |
|---|---|---|
| `SparseWork.clear_dyadic` (ClearDyadic) | q = P^i·d, P ∤ d, P^i ≤ b^a ⟹ P^i ∣ b^a | R3 (A3; paper §17) |
| `Low.eventual_exterior` (LowComplete) | P, k for `exterior_bound` → `exterior` → `transfer`/`block_mix` (moduli P^e) and `low_failures` | R6, R14 (A6–A8, D1, D3) |
| `Core.band` (MiddleBand) | "∃ p u, p.Prime ∧ b = p^u" to `estimate` → `selected` → `baseAI` → `BaseAG.dy`, `DataAH` (W, L powers of one prime) → `denseAH` | R15–R21 (D6) |
| `UpperLayout.upper_estimate` (UpperComplete) | `PScale p₀ b` → `Window.retained`, `Retained.no_small`, `cell_energy`, `cell_mean`, `cell_actual`, `Pick.*` | R15–R17 |

Everything else in the closure is base-general after the port (legal_bands: 2 ≤ b; full_sieve: 512 ≤ b, b mod 5 ≠ 1,
b even or ≡ 1 mod 4; dual_cover: every b ≥ N; sizes through Nat.log 2 b) [L: port log legs 4, 4b, 9–13, 15].

### 1.2 The paper's five invocations [L, read at the cited lines of `Conjecture_3.md`]

| line | § | used | row |
|---|---|---|---|
| 166 | 3 | "q ∣ B, q ∤ b^k, hence q > b^k" for surviving modes, then roots ≤ √(12/q) | R14 |
| 182 | 3 | b = p^e: valuations of the units digit for the initial collisions | R6 |
| 218 | 4 (4) | "q > b^k on the remaining modes because b is a prime power" | R14 |
| 1380 | 15 §2 | "Q/D₁ is a base power larger than R^10, so the base-prime valuation of a + j′Q/D₁ equals that of a" | R22 |
| 1569 | 17 | "Since b is a prime power and U ≥ b^s > Q, this reduced residue belongs to Θ" | R3 |

## 2. The table: every row at b = 2ℓ

Class: (a) true word for word; (b) true with a changed constant, proved; (c) needs a different argument, open;
(d) false, counterexample in §3. "Consumer" = who uses the statement in the closure.

| # | Row (N2 / port / paper) | Statement used | Consumer | b = 2ℓ |
|---|---|---|---|---|
| R1 | A1 `Joint.fractions` | denominators coprime to b (port definition) | everything spectral | (a) definition is base-general |
| R2 | A2 `fraction_props` | u₁ < u₂, coprime, u₂ ≤ H, gcd(b, u₂) = 1 | `spaced_sub` → `separated_reduced` → `large_sieve` (via `sample_l1`); `echo_off`; `decode_inj` | (a) as stated; see R3 |
| R3 | A3 `clear_dyadic`, `small_near`; paper l. 1569 | q ≤ H ≤ b^a ⟹ r·b^a/q ≡ θ mod 1, θ ∈ spectrum | `restore` → `restore_coeff` → `pack` (field `near`, beside `projected` from `sample_l1`) → `make_rows` → `bridge_at` → `bridge_input` | **(d)** §3 C1; Prop N6.1, N6.2; open, §4 |
| R4 | A4 `rep_mem` | i/(b−1) in the spectrum | diagonal | (a) gcd(b, b−1) = 1 |
| R5 | A5 `alphabet_gap` | ‖Σ e(xd)‖ ≤ 0.995 b | Perm side | (a) b even (package proof) |
| R6 | A6–A8, D1 `low_failures`, `pp_low`; paper l. 182 | 2^⌊s/3⌋·failures ≤ 2·b^k·startCost | `mean_start`, `inventory_start` | **(b)** Lemma N6.3 [P] |
| R7 | A9 `legal_bands` | four bands | 16 call sites | (a) needs 2 ≤ b only |
| R8 | A10 `full_sieve`, `A_pos_pp` | \|A_b\| ≥ b^(L−2) | normalisations | (a) under Prop N6.0 |
| R9 | A11 `dual_cover` | net for every b ≥ N | integral side | (a) |
| R10 | A12/A14 swap labels, `Even b` | t = none needs none | `finite_bounds_pp` | (a) (b even anyway) |
| R11 | c1b sizes, D4, D5 | s = Nat.log 2 b, `rootBlock`, `boundAL` with b ≤ 2^s | low band, tariff | (a) port is base-general [L] |
| R12 | c5 `pp_block_divisors`, `pp_divisors` | #divisors((p^A)^r) ≤ (p^A)^u, r ≤ 192u, u ≥ 12 | `block_mix` | **(b)** Lemma N6.5 [P] |
| R13 | c6 admissibility | class non-empty, bands legal | statement | (a) Prop N6.0 [P] |
| R14 | c3, c1a, D3 `pp_active_count`, `low_pair_bound` and the eight LowFourier statements; paper l. 166, 218 | X·#{x < B : B ∣ 2ux + 3vx²} ≤ 2B for not(B ∣ uK ∧ B ∣ vK), X² ≤ K, moduli b^e | `weighted_line` → `block_mix` → `transfer` → `exterior` | **(d)** §3 C3; weaker true per-prime form, §4.2 |
| R15a | c2 2.8(a) comparability of scales | two scales comparable by divisibility | `PScale.comparable`, `ratio_powAG` | (a) for powers of b (b^i ∣ b^j, i ≤ j) |
| R15b | c2 2.8(a) divisor-closure | a divisor of a scale is a scale | `dy_pow`, `ratiosAH` (`Nat.dvd_prime_pow`) | **(d)** 2 ∣ b |
| R16 | c2 2.8(b) `dyadic_split`, `pp_split`, `prime_splitAG` | b^(α+γ) ∣ xy ⟹ b^α ∣ x ∨ b^γ ∣ y | `separateAG`, LowFourier | **(d)** §3 C4 |
| R17 | c2 2.8(c,h) `dyadic_three`, `Retained.no_small`, D2 | q ∤ x, q ∤ y, q³ ∣ B ∣ xyz ⟹ q ∣ z | upper estimate | **(d)** §3 C5, C8 |
| R18 | c2 2.8(d) `drop_shift` | R ∤ u, M ∣ au ⟹ M ∣ aR | AuxShear, AuxVertical | **(d)** §3 C6 |
| R19 | c2 2.8(f) `no_smallAC`, `ScaleAC.box`, `BoxAC.powers`, `DataAH` | A·T ∣ W, A ∤ a, 0 < m < T ⟹ W ∤ am | `slope_seriesAC` chain → `denseAH` | **(d)** §3 C7 |
| R20 | c2 `BaseAG.dy` in `separateAG` | ¬ R^42·W ∣ C(rU + jV) | `quadAG` (dense) | **(b)** Lemma N6.6 [P] for ℓ > 2^24.2; (d) for some ℓ < 2^23.3, §3 C9 |
| R21 | c2 `ratiosAH`, `ratioAG` | V ≤ U·R^10 ∨ U·R^10 ∣ V for V = scale of a band | dense | **(d)** for bands whose start·width is not a power of b (§3 C10); (a) when it is |
| R22 | paper l. 1380 (§15 §2) | one-prime valuation of a + j′Q/D₁; gcd with Q ≤ 3j₀R^84\|a\| | §15 (3) | **(c)** §4.3 |
| R23 | interface `family_primePow` | b = P^s | the four places of §1.1 | **(d)** b = 2ℓ is not a prime power |
| R24 | interface `family_two_le`, `family_mod_four`, `family_mod_five`, `family_even` | 2 ≤ b; b even; b mod 5 ≠ 1; b even | bands, sieve, targets | (a) (mod 5 under Prop N6.0) |
| R25 | c4 sub-digit scales (q³ ∣ b) | a scale q with q³ ∣ b | `low_failures` (old proof) | **(b)** not needed: Lemma N6.3 uses no scale |
| R26 | c7, D7–D10 (`cancel_two`, `AuxParameters`, `AuxInclusion`, …) | — | none: outside the closure [L, N3] | (a) not on the path |

Counts: (a) R1, R2, R4, R5, R7, R8, R9, R10, R11, R13, R15a, R24, R26 = 13; (b) R6, R12, R20, R25 = 4; (c) R22 = 1;
(d) R3, R14, R15b, R16, R17, R18, R19, R21, R23 = 9 (R20 counted under (b): true above an explicit threshold on ℓ);
27 lines, R15 split in two.

**Rows that constrain any repair of R3** (base-general, so (a) above, but they consume the spectrum's spacing): `echo_off`
(inside `restore`, position 0), `sample_l1` → `sample_l2` → `Perm.large_sieve` (positions 0 and ℓ), and on the
permutation side `decode_inj`/`block_series` (positions k·ℓ), which use the same `fractions p b`: a changed spectrum
also changes the permutation side's kernel [L, referee §B, §D].

**CRT** [P, §4]: it gives R6's fibres and slope gcds (ℤ/b ≅ ℤ/2 × ℤ/ℓ), R12, and R14's count as a product N₂·N_ℓ, which
is small only if the ℓ-factor is. For R3 no CRT argument helps: the residual denominators 2^f after clearing by b^a
are not removed by b^i for i inside the digit window, since log₂ H ≫ number of digits (§4.1).

## 3. The counterexamples [C] (`n6/cex.py` → `n6/cex.out`; exact Python integers and `Fraction`; b = 10, 14, 26, 202, 2018 unless said)

- C1 (R3) `clear_dyadic`: a = 3, q = 2^(a+1) ≤ H := b^a, r = 1: r·b^a/q = ℓ³/2 ≡ 1/2 mod 1; the reduced denominator 2
  is not coprime to b. All five bases. Generally (Prop N6.1) at every b = 2ℓ and a ≥ 1 with 2^(a+1) ≤ H ≤ b^a.
- C2 (illustration, no package statement) all reduced fractions as spectrum: u = 1/3, v = 5/6, (u − v)·b^i ∈ ℤ, i ≥ 1.
- C3 (R14) the package's form of `pp_active_count` ("2a + 1 ≤ k", X = P^a, K = P^k) with b in place of P: a = 1,
  k = 3, X = b, K = b³, e = 4, B = b⁴, u = v = ℓ⁴. Hypotheses: 2a + 1 ≤ k; not(B ∣ uK ∧ B ∣ vK) (the 2-part of
  uK = ℓ⁴·b³ is 2³, and 2⁴ ∣ B). N = #{x < B : B ∣ 2ux + 3vx²} = 4ℓ⁴ (four classes mod 16 times all of ℤ/ℓ⁴):
  X·N = 8ℓ⁵ > 2B = 32ℓ⁴ for every ℓ ≥ 5. Computed: b = 10: 25000 > 20000; b = 14: 134456 > 76832; b = 26:
  2970344 > 913952. *Remark:* the earlier example (K = b², X = b, B = b³, u = v = ℓ³: X·N = 8ℓ⁴ > 16ℓ³) violates
  "2a + 1 ≤ k"; it refutes only the X² ≤ K form of N2 Cor. 2.9′ with b in place of p (still in `cex.out`).
- C4 (R16) split: x = 4, y = ℓ², b² ∣ xy, b ∤ x, b ∤ y.
- C5 (R17) `dyadic_three` with q = b: x = 8, y = ℓ³, z = 1, B = b³ ∣ xyz, b ∤ x, b ∤ y, b ∤ z.
- C6 (R18) `drop_shift`: M = b², R = b, u = 32, a = ℓ²: R ∤ u, M ∣ au = 32ℓ², but M ∤ aR = 2ℓ³.
- C7 (R19) `no_smallAC`: W = b², T = b, A = b, a = ℓ², m = 4 < T: A·T ∣ W, A ∤ a, W ∣ am = 4ℓ².
- C8 (R17) `Retained.no_small` with R = b: m = 2^15, d = ℓ^15, G = b^15, q = j = 1: R ∤ m, R ∤ d, G ∣ 3qjmd.
- C9 (R20) `separateAG` with R = b, Q = R^730 (least allowed), r = 2^10, j = 1, C = ℓ^730, d chosen mod 2^720 so that
  2^720 ∣ 1 + ℓ^10·d: all hypotheses (0 < C < R^700, 0 < |r| ≤ R, X ≠ 0) and Q ∣ C·X hold at ℓ = 1031, 8191, 524287.
- C10 (R21) by hand [P]: M = b^N, a band with start·width = b^(2N)/V for V = 2^(c−1)·ℓ^(2N) (c < 2N, ℓ^(2N−c) > 2):
  V > b^c = U·R^10 and b^c ∤ V.

## 4. Proofs and the open statements

### 4.0 Admissibility (Prop N6.0) [P]

(i) b = 2ℓ (ℓ odd prime) has b mod 4 = 2 ≠ 3, and b mod 5 ≠ 1 iff ℓ ≢ 3 (mod 5) (2ℓ ≡ 1 iff ℓ ≡ 3, as 2·3 = 6).
ℓ = 5 gives b = 10 ≡ 0 (the fourth band). (ii) The digit-sum class: b even gives b(b−1)/2 = (b/2)(b−1) ≡ 0 mod b − 1, so
every multiple of b − 1 is in the class (ρ = 0). (iii) Bands: N2 Lemma 2.2 holds for every b ≥ 2. (iv) N2 Lemma 2.4's
proof uses only a residue class ρ mod b − 1 satisfying the digit-sum congruence, so |A_b| ≥ b^(L−2) for b ≥ 64. 
**General b:** admissible (b mod 4 ≠ 3 and b mod 5 ≠ 1) is necessary (b ≡ 3 mod 4: no class, N2 Lemma 2.3; b ≡ 1 mod 5:
I_b empty, Lemma 2.2) and sufficient for |A_b| ≥ b^(L−2), b ≥ 64, with ρ = 0 (b even) or (b − 3)/2 (b ≡ 1 mod 4). This
is the hypothesis set of the ported `Low.full_sieve` [L].

### 4.1 The bridge (R3): Propositions N6.1, N6.2, N6.2′ [P]

**Prop N6.1.** Let b ≥ 2, a ≥ 1, H ≤ b^a. "For every 0 < q ≤ H and r ∈ ℤ, r·b^a/q ≡ θ (mod 1) with θ reduced and its
denominator coprime to b" holds iff ⌊log_p H⌋ ≤ a·v_p(b) for every prime p ∣ b.
*Proof.* (⇐) q = q₁q₂ with q₁ composed of primes of b, gcd(q₂, b) = 1. For p ∣ b, p^(v_p(q₁)) ≤ q ≤ H, so v_p(q₁) ≤
⌊log_p H⌋ ≤ a·v_p(b): q₁ ∣ b^a. Then r·b^a/q = (r·b^a/q₁)/q₂ with an integer numerator; its reduced denominator divides
q₂. (⇒) If ⌊log_p H⌋ = e > a·v_p(b), take q = p^e ≤ H, r = 1: b^a/p^e has reduced denominator p^(e − a v_p(b)) > 1,
divisible by p ∣ b, and so has its fractional part. ∎
*In the package* [L: `height` = ⌊e^(C₀b)⌋, C₀ = `rate` = 100000001; a = guard − w ≤ guard ≤ 3η·L, η ≤ 1/20, L =
⌊(b+3)/5⌋]: the criterion needs p^(v_p(b)) ≥ e^(10^8·b/a) ≥ e^(3·10^9) for every p ∣ b (with η = 1/20; smaller η is
worse). It fails at every b = 2ℓ (v₂ = 1) and at every base with a prime-power component below e^(3·10^9); it holds
at prime powers (one component, b itself) and at bases all of whose components are that large.

**Prop N6.2 (no spectrum serves both consumers).** Let b be even and not a power of 2, v = v₂(b), b = 2^v·o (o odd
> 1). Let a, m ≥ 1, A = b^(2a+m), H ≥ 3 with 2^(av+1) ≤ H and H⁴ ≤ b^a. Let Θ ⊂ ℝ satisfy
 (i) (NearGrid for every small k) for every k ∈ smallAL(A, H) there are θ ∈ Θ, z ∈ ℤ with |k/b^(a+m) − θ − z|·b^m ≤
     H/b^a;
 (ii) (spacing, the conclusion of `spaced_gap` with bound H²) for θ, θ′ ∈ Θ with θ − θ′ ∉ ℤ: H²·|(θ − θ′)b^i − j| ≥ 1
     for every i ≥ 0, j ∈ ℤ.
Then no such Θ exists.
*Proof.* Membership in smallAL(A, H) is "k < A and not `high`", and `high A κ H` says every q ≠ 0 with |q| ≤ H has
H < |qκ − zA| for all z [L: `smallAL` is defined in the regenerated `Tariff`, `high` in `TariffBase`]. So k₀ = 0 is small (q = 1, z = 0), and k₁ = A/2^(av+1), an integer
(v(2a + m) ≥ av + 1) below A, is small (q = 2^(av+1) ≤ H, z = 1, qk₁ − A = 0). k₁/b^(a+m) = b^a/2^(av+1) = o^a/2 ≡ 1/2. By (i) there are θ₀, θ₁ ∈ Θ with
θ₀ within δ = H/b^(a+m) of ℤ and θ₁ within δ of 1/2 + ℤ; δ < 1/4, so θ₁ − θ₀ ∉ ℤ, and θ₁ − θ₀ = 1/2 + ε + j₀ with
|ε| ≤ 2δ. With i = 1: (θ₁ − θ₀)b = b/2 + εb + j₀b and b/2 ∈ ℤ, so the distance of (θ₁ − θ₀)b to ℤ is ≤ 2δb =
2Hb/b^(a+m) ≤ 2H/b^a ≤ 2H^(−3) < H^(−2) (H ≥ 3): (ii) fails. ∎
For b = 2^k the hypothesis 2^(av+1) ≤ H contradicts H ≤ b^a, as it must.

**Where it bites in the package [L, read in `pack`, `bridge_at`, `sample_l1`, `sample_l2`, `large_sieve`].** One `Rows`
object of `pack` has field `near` (`restore_coeff` → `restore` → `small_near`: (i) with Θ = `spectrum p b`) and field
`projected` (`sample_l1`, which calls `sample_l2` at positions 0 and ℓ, the second with block length b^(m−ℓ), each by
`Perm.large_sieve`, whose off-diagonal Gram hypothesis is `spaced_alphabet` → `separated_reduced` → `spaced_sub` /
`spaced_gap`, bound D = H²). `phase_escape`, `block_witness` are NOT in the dependency closure (closure tables:
`MixingRange` 0 declarations, `PhaseEscape` only `Spaced`, `spaced_gap`). Relations: (H+1)⁴ ≤ b^ℓ and 2ℓ ≤ m (`pack`),
H⁴⁰ ≤ b^ℓ and ℓ ≤ a (`bridge_at`, from H⁴⁰ ≤ b^ℓ applied at the exponent a), H ≥ e^(10^8 b) ≥ 2^(a+1) (`height_min`,
a < b). `restore` itself is not obstructed: it needs spacing only at position 0 (`echo_off`), where θ₁ − θ₀ ≈ 1/2.

**Prop N6.2′ (the Gram entry at position ℓ).** Let b be even, not a power of 2 (v, o as above), a, m, ℓ ≥ 1 with
ℓ ≤ a, 2ℓ ≤ m, H ≥ 2, 2^(av+1) ≤ H, H⁴⁰ ≤ b^ℓ; Θ as in (i); N = b^(m−ℓ). Then Θ has θ₀ ≢ θ₁ with
|Σ_{k<N} e(k·(θ₁ − θ₀)·b^ℓ)| ≥ 2N/π > H². So the off-diagonal Gram bound "≤ H²" of `large_sieve` (used by
`sample_l2` at s = ℓ) is false for this pair, not merely unprovable from spacing.
*Proof.* H⁴ ≤ H⁴⁰ ≤ b^ℓ ≤ b^a, so N6.2's proof gives θ₀, θ₁ ∈ Θ with θ₁ − θ₀ = 1/2 + ε + j₀, |ε| ≤ 2δ, δ = H/b^(a+m),
θ₁ − θ₀ ∉ ℤ. Put x = (θ₁ − θ₀)b^ℓ; as ℓ ≥ 1 and b is even, b^ℓ/2 ∈ ℤ, so y := ‖x‖ ≤ |ε|b^ℓ ≤ 2H·b^ℓ/b^(a+m). Then
Ny ≤ 2H/b^a ≤ 2H/H⁴⁰ < 1/2. If y = 0 the sum is N. Otherwise |Σ_{k<N} e(kx)| = sin(πNy)/sin(πy) (both arguments in
(0, π/2]), and sin(πNy) ≥ 2Ny (concavity of sin on [0, π/2]), sin(πy) ≤ πy, so the modulus is ≥ 2N/π. Finally
N = b^(m−ℓ) ≥ b^ℓ ≥ H⁴⁰ (m − ℓ ≥ ℓ), and 2H⁴⁰/π > H² for H ≥ 2. ∎ (I checked each step against the referee's §B;
`alphabet N x` is Σ_{k<N} e(kx) [L, `PermAlphabet`], and `row_inner` gives the Gram entries as such sums.)

So at every admissible b = 2ℓ (indeed every even b ≠ 2^k) in the package's range, within the package's design (one
set Θ serving `near` and the large-sieve hypothesis of `projected`), the bridge cannot be repaired by changing the
spectrum or weakening `clear_dyadic`. [J] Reducing H below 2^(a+1) would need
log₂ H < a + 1 ≤ 3η(b + 3)/5, i.e. precision coarser than e^(−b/30) on the high frequencies, while the bridge's target
is e^(−101b)·|A_b|; I did not read the high-frequency side (`Tariff`) to see whether a smaller H could still close.

Two precisions [L, read]: (1) what the bridge finally consumes is `Rows.near` (TierMass: for every k ∈ smallAL, the
Fourier coefficients of the digit word and of its projection onto `spectrum p b` differ by ≤ `loss`); NearGrid is
the package's means to it. At k₁ the digit word's coefficient is the product of the position means times the signed
sum (−1)^d of the lowest position's mask, generally not small, so a Θ without an element near 1/2 would have to
match it otherwise [J]. (2) Downstream the failure is N6.2′: in the sparse bridge at `sample_l1`'s position ℓ.
The permutation side's `decode_inj`/`block_series` (positions k·ℓ, same `fractions p b`) would meet the same pair
[J; `code` not read].

**Open (the hardest row, R3, at the consumer's level; "hardest" is [J]).** `BridgeInput p (density p)` restricted
to b = 2ℓ, for C₀ = 100000001, 0 < η ≤ 1/20 (statement in §0); not shown false. Its `compareAt` subtracts the product
of the projections onto `spectrum p b`, so it is a statement about that spectrum: route (α) below changes
`BridgeInput` itself. What the bridge consumes is `Rows.near` and the CONCLUSION of `sample_l1` (an L¹ bound over Θ);
neither is excluded for a Θ with clustered pairs if proved by another argument. Within the package's design a route
must either (α) allow non-spaced off-diagonal pairs
(θ, θ + c/2^f), bounding their contribution by another argument (their number per θ grows like 2^f, f up to the
window position), or (β) keep the spectrum coprime to b and treat the frequencies near r/q with 2^(a+1) ∣ q as minor
arcs, which needs a decay bound for the digit-word Fourier coefficient at such frequencies that the package does not
have. [J] Of these, (β) looks the more natural; neither is written.

### 4.2 Low side (R6, R12, R14)

**Lemma N6.3 [P] (low initialisation at b = 2ℓ, ℓ ≥ 5 prime).** With the notation of N2 Lemma 2.7 (W_k, good, F, m =
|F|): b·#{n < b^k : n mod b irregular or W_k(n) not good} ≤ b^k·(4k² − 2k + 4 + (4k + 1)m) ≤ 2·b^k·startCost(k, m),
startCost = 2k² + k + (2k + 3)m. Hence, as 2^⌊s/3⌋ ≤ b for s = ⌊log₂ b⌋, the conclusion of the ported `low_failures`
("2^(s/3)·failures ≤ 2·(b^k·startCost)") holds at b = 2ℓ.
*Proof.* Regular: ℓ ∤ x₀, ℓ ∤ x₀ − 1, ℓ ∤ 3x₀ − 2 (three classes mod ℓ, two representatives each in [0, b): 6
irregular values). For regular x₀: ℓ ∤ x₀²(x₀ − 1), so x₀² ≢ x₀³ mod b; by CRT the fibres of x ↦ x² and x ↦ x³ on ℤ/b
have at most 1·2 and 1·3 elements (one root mod 2; at most 2, 3 mod ℓ, ℤ/ℓ* cyclic); so f₁ ≤ 6 + 5m. Next digit (N2's
computation, valid for every b): d_k(n²) ≡ c₂ + 2x₀z, d_k(n³) ≡ c₃ + 3x₀²z, difference (3x₀² − 2x₀)z + const; the number
of z ∈ [0, b) hitting one value is 0 or gcd(μ, b) (N2 F1), and gcd(2x₀, 2ℓ) = 2, gcd(3x₀², 2ℓ) ≤ 2 (ℓ ≠ 3, ℓ ∤ x₀),
gcd(x₀(3x₀ − 2), 2ℓ) ≤ 2. So at most 4|D| + 2 ≤ 8k + 4m + 2 bad z. Induction as in N2: b·f_k ≤ b^k·[6 + 5m +
Σ_{i<k}(8i + 2 + 4m)] = b^k·(4k² − 2k + 4 + (4k + 1)m); and 2·startCost − that = 4k − 4 + 5m ≥ 0. ∎
(The downstream `mean_start` (constant 6) and `inventory_start` already absorb the factor 2 since leg 16 [L].)

**Lemma N6.5 [P].** τ(b^r) = (r + 1)² for b = 2ℓ, and (r + 1)² ≤ (193u)² ≤ b^u for r ≤ 192u, u ≥ 12, b ≥ 16
((193u)^(2/u) ≤ 2316^(1/6) < 4). This is the conclusion of `pp_block_divisors` with p^A replaced by b.

**R14, what is true [P] and what is missing.** For B = b^e = 2^e ℓ^e, by CRT N(B) = N₂·N_ℓ with N_p = #{x mod p^e :
p^e ∣ 2ux + 3vx²}. If the ℓ-part survives (not ℓ^e ∣ uK_ℓ ∧ ℓ^e ∣ vK_ℓ with K_ℓ = ℓ^κ), N2 Cor. 2.9′ at ℓ gives
N_ℓ/ℓ^e ≤ 2/X for X² ≤ ℓ^κ, and N₂ ≤ 2^e: X·N ≤ 2B with X² ≤ ℓ^κ = K·2^(−κ), i.e. the saving b^(κ/2) becomes
(b/2)^(κ/2) = b^((κ/2)(1 − log_b 2)). If only the 2-part survives (C3), the saving is only 2-adic: with
t = e − min(v₂u, v₂v), N₂/2^e ≤ 2·2^(−t/2) by Lemma N6.7 below (N2 Lemma 2.9 is for odd p and is not used here).

**Lemma N6.7 [P] (roots mod 2^t).** For t ≥ 1 and u, v not both even, N = #{x mod 2^t : 2^t ∣ 2ux + 3vx²} ≤ 2·2^(t/2).
*Proof.* The polynomial is x(2u + 3vx). v odd: 3v is a unit and 2u + 3vx = 3v(x − c); 2^t ∣ x(x − c) forces 2^⌈t/2⌉ ∣ x
or 2^⌈t/2⌉ ∣ x − c, so N ≤ 2·2^⌊t/2⌋. v even, u odd: with w = 3v/2 the condition is 2^(t−1) ∣ x(u + wx). For x even,
u + wx is odd, so 2^(t−1) ∣ x: 2 values; for x odd, it needs 2^(t−1) ∣ u + wx: none if w is even and t ≥ 2, else
x ≡ −u·w⁻¹ mod 2^(t−1): 2 values. So N ≤ 4 ≤ 2·2^(t/2) for t ≥ 2, and N ≤ 2^t = 2 ≤ 2·2^(1/2) for t = 1. ∎
[C] `n6/cex.py`, all t ≤ 6 and all u, v mod 2^t not both even: max N·2^(t/2)/2^t = 2 (the bound is attained). **Missing:** that the consumer (`low_pair_bound` → `block_mix`, the
low-to-high transfer of the exterior) survives when the modes with ℓ-part killed contribute without the b-saving.
[L] TL.6 (contributed, refereed twice) does exactly this for the LOW tail law at every large base, including 2ℓ:
it conditions on classes mod h^m s^k (the small primes' part) and needs a surviving large prime only, with error
O(ln² b·τ(b)²·c(b)/b); the package's transfer is a joint low–high statement, which TL.6 does not give. [J] The
2-adic modes number 4^e of b^(2e); an L²-type consumer may absorb them; a sup-type one will not. Not read.

### 4.3 Middle and upper scales (R15–R22)

**What fails** (§3 C4–C8, C10): every statement of N2 Lemma 2.8 that infers a divisibility from a divisibility
(split, three-factor, drop, no-small, divisor-closure) is false for scales that are powers of b = 2ℓ.
**What stays true [P]:** (1) powers of b are totally ordered by divisibility and closed under products (R15a).
(2) Lemma 2.8 holds verbatim for powers of ℓ alone (p = ℓ). (3) The one-prime transfer: for m ≠ 0 with |m| < b^t,
v_ℓ(m) < t·(1 + log_ℓ 2); and b^s ∣ m ⟹ ℓ^s ∣ m. So a statement "b^A ∣ (product of factors of bounded size) is
impossible" survives at b = 2ℓ whenever its exponents have the slack A > Σ(size exponents)·(1 + log_ℓ 2).

**Lemma N6.6 [P] (`separateAG` at R = b^g, b = 2ℓ, ℓ > 2^(701/29) ≈ 2^24.2).** Under its hypotheses (`BaseAG` without
`dy`; R^730 ∣ Q, U·Q = R^42·W; 0 < C < R^700; |r|, |j| ≤ R; rU + jV ≠ 0; V ≤ U·R^10 or (U·R^10 ∣ V, r ≠ 0)),
R^42·W ∤ C(rU + jV). *Proof.* The case V ≤ U·R^10 is the package's size argument (`tinyAG`), base-free. Otherwise
V = U·R^10·d, and the claim is Q ∤ C·X, X = r + jR^10·d. As |r| ≤ R < ℓ^(10g), v_ℓ(X) = v_ℓ(r) ≤ g(1 + log_ℓ 2); and
v_ℓ(C) ≤ 700g(1 + log_ℓ 2) from C < R^700. Q ∣ CX would need v_ℓ(CX) ≥ 730g, but v_ℓ(CX) ≤ 701g(1 + log_ℓ 2) < 730g
exactly when log_ℓ 2 < 29/701. ∎ Below 2^23.3 it fails (C9). Its consumer is unaffected for large b.

**Open, by row.** R15b/R21 (`ratiosAH`): true if every band handed to the dense estimate has start·width a power of b
(then V is a power of b and (1) applies); I did not check the bands' origin. R18 (`drop_shift`), R19 (`no_smallAC`,
`ScaleAC.box`, `DataAH` requiring W and L powers of one prime): the one-prime versions with W, L powers of ℓ are
true (2), but the dense layer's W = b^(L−43g), L-scales are digit blocks (powers of b); whether the slope-series
chain can run with ℓ-adic blocks inside b-adic digit windows is not read. R17 (`Retained.no_small`): the ℓ-version
(R = ℓ^e) is true; whether the upper estimate's R can be taken ℓ-adic is not read. R22 (paper §15 §2): the
ℓ-valuation statement "v_ℓ(a + j′Q/D₁) = v_ℓ(a) when v_ℓ(a) < v_ℓ(Q/D₁)" is true, but the next step "gcd with Q ≤
3j₀R^84|a|" is false 2-adically (the 2-part of a + j′Q/D₁ is unbounded); with ℓ alone the reduced denominator is ≥
ℓ^q/(3j₀R^84|a|) = Q·2^(−q)/(…): the exponent bound R^800 holds iff the paper's exponents have slack (1 − log_b 2)
there. Not checked.

## 5. What was not read, limits, slips

- **Not read:** the consumers of R15b–R21 named above (`rowsAH`, `progressionAH`, `slope_seriesAC`, `ScaleAC.box`,
  `Window.retained`, `cell_energy` and the upper `Pick.*` lemmas) beyond their statements; the eight LowFourier
  statements' proofs and `block_mix`'s use of the saving (R14); the high-frequency side (`Tariff`, `boundAL`) for the
  question whether a smaller height could avoid N6.2; the paper outside the five cited lines; TL.6's text itself
  (only its record entry and the first referee's check). The second referee check of TL.6 and TL.5's checks were not
  read.
- **Limits:** the row list is built from N2's Tables A, C, D, the port's interface (four `family_primePow` sites) and
  the five paper lines; a use of "one prime" hidden inside a size or a `decide` is not seen (as in N2, N3). The
  counterexamples are checked by exhaustion only where stated; every other claim is by proof. N6.2 kills the
  package's bridge DESIGN at even non-2-power bases, not the existence statement. Nothing here has been refereed.
- **Odd composite b** (e.g. b = 3·ℓ, b ≡ 1 mod 4): N6.2 is stated for even b; the same argument with p = the smallest
  prime of b and k₁ = A/p^(a·v_p(b)+1) gives θ₁ ≈ c/p, and (θ₁ − θ₀)·b^i ∈ ℤ + small for i ≥ 1 whenever p ∣ b: the same
  conclusion for every b with a prime p ∣ b and p^(a·v_p(b)+1) ≤ H, H⁴ ≤ b^a [P, by the same lines]. Hence by N6.1
  the obstruction excludes every base with a prime-power component below e^(3·10^9) (b = 2ℓ, 2^i·ℓ^j with 2^i small,
  every b with a small prime-power factor); it does not touch bases all of whose prime-power components exceed that
  bound, nor prime powers.
- **Slips:** one compute call ran to its 300 s cap on ivory (my enumeration over b³ = 2018³ residues; one niced,
  capped process, killed by `timeout`), more than the brief's "a few seconds"; nothing else ran. No subagents, no
  Lean, nothing sent, posted or pushed; the patch file was read in place with `grep`/`sed`, not copied.

## Corrections after the referee

- N6.2's consumer chain: not `phase_escape`/`block_witness` (outside the closure) but `sample_l1` → `large_sieve` at
  position ℓ beside `restore_coeff` in one `Rows`; new Prop N6.2′ (Gram entry ≥ 2N/π > H²); `restore` not obstructed.
- C3 replaced by an example satisfying "2a + 1 ≤ k" (B = b⁴, u = v = ℓ⁴), recomputed; the old one kept as a remark.
- R14: the p = 2 bound is now Lemma N6.7 [P] with a check [C], not N2 Lemma 2.9.
- `smallAL` cited in `Tariff`, `high` in `TariffBase`; verdict worded "within the package's design"; `BridgeInput` is
  about `spectrum p b` and is not called false; the rows constraining any repair of R3 named after the counts in §2.
