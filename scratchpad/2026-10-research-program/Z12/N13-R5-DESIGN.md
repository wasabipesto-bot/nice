# N13-R5 design: bases whose components are above a constant

State (19:24 UTC, `date -u`): done. Kill criterion NOT met: R5 can start. Pilot compiled (exit 0, axioms propext,
Classical.choice, Quot.sound): both adapters and the whole transfer replacement up to `high_first_const`. Two legs,
about 575 new lines, only new leaf modules; no package module changes. eventeo: my hold file removed, idle-off run (stays up for the audit's hold file).

Labels: **[C]** compiled in the pilot (`Z12/n13/R5/R5Pilot.lean`, 247 lines, ours); **[T]** compiled in the tree at
`924fbbb` (not audited); **[R]** read in the tree's sources; **[J]** judgement, not compiled.

## 1. Verdict against the kill criterion (written before the leg)

- (a) Not met. Every step of the contributed argument that R5 needs is either a package declaration already compiled
  in the tree or one of the new statements below; none needs a restated package declaration that the check reports
  leave unlisted. The contributed one-step transfer estimate (§3.3 of the notes, Proposition TV, the survival count)
  is NOT used: the package's own per-step bound `block_mix_of` [T] is fed a depth-dependent rate (§3) [C].
- (b) Not met. No definition in the closure of any target's type changes: everything is new (`TransferRateAt`,
  `lossRate`, new theorems) in new modules downstream of `LowComplete`, `SparseAll`, `Corollaries`. Declarations
  restated as copies with a new hypothesis: 6 (`block_step_pt`, `adjacent_at`, `independent_bound_const`,
  `exterior_const`, `exterior_bound_const`, `exteriorSite_const`), far under 40.
- (c) Not met. No statement the wiring needs is false. One constant changes: the package's decomposition quantifies
  the block depth d = r+k+1 over 96u ≤ d ≤ 192u (`TransferRate`), so the saving is only K^(d/24−1) at the worst
  block; the rate whose reciprocal is the notes' `loss d` then needs every component ≥ 2^1024, not 2^200 [C]. The
  notes' 2^200 is for their own decomposition, not checked here; the target has ∃ K, so nothing is lost.
- (d) Not met: two legs of 235 and about 340 lines (§4).
- (e) Not met: the pilot compiled at its second compile of the file (§5).

## 2. What the tree has now, and what the constant case needs [R, T]

| declaration (tree) | hypothesis on the base now | constant case |
|---|---|---|
| `clear_dyadic` | `b ∈ primePowBase` | not used (B1's general forms take `Cleared`) |
| `bridge_input_of`, `bridge_field_of` (`SparseAll`) | `∃ N₀, ∀ b ∈ Φ, N₀ ≤ b → ClearedCuts p b`, per p | unchanged; new supply `bridge_field_grow` [C] |
| `bridge_field_comp` | every component b ≤ (t^v)^κ, κ ≤ 40 | still serves the 40th-root family |
| `high_first_of` (`LowExterior`) | `TransferRate b N`, bound high·b/N | replaced by `high_first_drift` [C] (bound 2a/1000) |
| `independent_bound_of`, `exterior_of` | `TransferRate b N`, 1000·b ≤ N, the start | copies with `high_first_const` for h₁ |
| `exterior_bound_of`, `exteriorSite_of` (`LowComplete`) | same, plus 120000 ≤ s | copies |
| `transferRate_comp` (`LowMix`) | b ≤ (q^e)^10: saving b^((16u−3)/20) | `transferRateAt_const` [C]: saving min(K^(8u−1), b^u) |
| `inventory_start_1152` (`LowInit`) | odd q with b ≤ (q^e)^10 | `inventory_start_const`: odd q with q^e ≥ 2^1024 |
| `Sites.bridge` (`Corollaries`) | every η ∈ (0, 1/20] | why a fixed K cannot be fed to `Sites` (§3.3) |

`TransferRate b N` holds at a constant component for no N with 1000·b ≤ N (the saving is a power of K, the loss
b/N sums b steps); this is why the per-step rate must depend on the depth and be summed geometrically (Lumen `drift`).

## 3. The design

### 3.1 Statements, in import order (all new; modules `Fam.ConstClear`, `Fam.ConstTransfer`, `Fam.ConstExterior`, `Fam.ConstFamilies`)

Contributed modules copied unmodified into the tree under their own names: `Guard`, `Clearing`, `Components`,
`Transfer`, `Family` (sha256 as in `contrib-checks/compile-2026-12-27d/REPORT.md`; Mathlib-only imports; no
package module imports them). Token `<m`: the cone of `SparseAll`+`LowExterior`+`Fam.Active` alone already fails on
the text `0<m` (`TokTree.lean`, exit 1), so the contributed imports add no clash at these leaf positions [C].

**`Fam.ConstClear`** (imports `SparseAll`, `Family`; namespace `Niceness.SparseWork`), all [C]:
- `cleared_of_lumen : Lumen.LinearGuard.Cleared b a (height p b) → Cleared p b a` — adapter between the two
  `Cleared`: Lumen's j/t (j < t ≤ H, gcd(j,t) = gcd(b,t) = 1) is `freq (j,t)` with `(j,t) ∈ fractions p b`; the
  equality from Lumen `spectrum`. Consumes `Lumen.LinearGuard.spectrum`.
- `lumen_guard : Lumen.LinearGuard.guard p.η b = guard p b := rfl`, `lumen_height : … height p.C₀ b = height p b := rfl`.
- `clearedCuts_const` (p.C₀ = rate, 0 < η ≤ 1/20, b ≠ 0, 20 ≤ η·b, every component ≥ e^(4C₀/η) → `ClearedCuts p b`);
  consumes Lumen `clear`, `constant` (notes §2, second alternative; no height⁴⁰ bound needed).
- `bridge_field_grow {Φ} (hg : ∀ K, ∃ N, ∀ b ∈ Φ, N ≤ b → ∀ q ∈ b.primeFactors, K ≤ q ^ b.factorization q) :
  ∀ p : Params, p.C₀ = rate → 0 < p.η → p.η ≤ 1/20 → BridgeInput Φ p (density p)` — exactly `Sites.bridge`; from
  `bridge_field_of` [T] and Lumen `inputs` (η fixed before N, notes §5) with `grows` built from `hg`.
  Not needed: `allCuts` and the first alternative (the 40th-root case is `bridge_field_comp` at κ = 40 [T]).

**`Fam.ConstTransfer`** (imports `LowExterior`, `Transfer`; namespace `Niceness.Audit.Low`), all [C]:
- `lossRate d := 2^(50*(d/6-1) - (4*d+7))`; `loss_eq : 1152 ≤ d → Lumen.LinearGuard.loss d = 1/(lossRate d : ℝ)`
  (adapter: the contributed real `loss` against the package's per-step bound 1/N).
- `TransferRateAt (b) (N : ℕ → ℕ) : Prop` — `TransferRate` with `N (r+k+1)` in the rate condition.
- `transferRateAt_const : (∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q) → 120000 ≤ s → 2^s ≤ b →
  TransferRateAt b lossRate`: saving S = min((2^1024)^(8u−1), b^u); count by `Fam.comp_activeCount` [T] (every
  prime, 2 and 3 included) since e(8u−1) ≤ ⌊(e·k−1)/2⌋ at k = 16u−1; rate 111·20^(4d)·N(d)² ≤ 2^(35d+7) ≤ S by omega
  on d ≤ 192u, 12 ≤ u.
- `block_step_pt` (`block_step_of` with the rate at one block only, same proof), `adjacent_at` (bound 1/N(j+1)).
- `drift_step_const`: at such a base, for every subinventory μ (D μ ≤ 4, size μ ≤ b, room b + 4(i+1) ≤ 2·size μ)
  and every i ≥ 1152: |normalized μ (i+1) − normalized μ i| ≤ Lumen `loss (i+1)`.
- `high_first_drift` (the per-step hypothesis on every subinventory, `high ν g ≤ 2a`, 1152 ≤ g, 8g ≤ b ⇒
  |mixed ν g g − mixed ν g 1152| ≤ 2a/1000): `expose_high` [T] + Lumen `weighted` (weights w_n = weight/mass ≥ 0
  summing to `high ν g`, ρ n = normalized of the subinventory). `high_first_const`: the two composed.

**`Fam.ConstExterior`** (imports `Fam.ConstTransfer`, `LowComplete`; namespace `Niceness.Audit.Low`) [J]:
- `inventory_start_const : 2^1080 ≤ b → q ∈ b.primeFactors → q ≠ 2 → 2^1024 ≤ q ^ b.factorization q → ∀ t,
  (t = none ∨ Even b) → |normalized (Joint.inventory b t) 1152 - 1| ≤ 1/100` — `inventory_start_of` [T] with
  Λ = q^j/4 by `lowScale_comp` [T]: q ∉ {2,3}: j = (e+2)/3 (`ppScale_of`), bound by Lumen `start`; q = 3:
  j = (e+1)/3 (`ppScale_three`), e ≥ 647 from 3^e ≥ 2^1024, own two lines; Λ ≤ b as in `lowScale_large`.
- `independent_bound_const`, `exterior_const`, `exterior_bound_const`: `independent_bound_of`, `exterior_of`,
  `exterior_bound_of` with (`TransferRate b N`, 0 < N, 1000·b ≤ N) replaced by (components ≥ 2^1024, 120000 ≤ s,
  2^s ≤ b); h₁ is `high_first_const … hh'`; the rest of each proof unchanged (`low_first`, `decouple_relative`,
  `high_law`, `guard_room` are public [R]).
- `exteriorSite_const {Φ} (hK : ∃ B₀, ∀ b ∈ Φ, B₀ ≤ b → ∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q)
  (hodd : ∃ B₁, ∀ b ∈ Φ, B₁ ≤ b → ∃ q ∈ b.primeFactors, q ≠ 2) : ExteriorSite Φ` — the body of `exteriorSite_of`.

**`Fam.ConstFamilies`** (imports `Fam.ConstClear`, `Fam.ConstExterior`, `Fam.Families`; namespace `Niceness.Fam`) [J]:
- `FGrow (F : ℕ → Prop) (hF : ∀ b, F b → Lumen.LinearGuard.admissible b) : BaseFamily`, carrier
  `{b | F b ∧ 8 ≤ b ∧ ∃ q ∈ b.primeFactors, q ≠ 2}` (fields as `FWide`'s).
- `sites_grow : Lumen.LinearGuard.grows F → Sites (FGrow F hF)` := ⟨`bridge_field_grow`, `exteriorSite_const`,
  `bandSite_any _`, `upperSite_any _`⟩ (growth gives both hK and the bridge; hodd from the carrier).
- `eventually_nice_grow` / `eventually_many_grow`: the `assembly` hypothesis of Lumen `cutoff` for P b := ∃ n, Nice b n
  (resp. 11·mainTerm b ≤ 25·#niceList b): on `FGrow` by `every_large_base_of_sites`; a power of 2 by
  `mem_primePow_of_two` [T] and the prime-power targets, as in `every_large_base_comp` [T].
- The two targets, from Lumen `cutoff` and `large K b ↔ ∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t`:
  `every_large_base_const : ∃ K B, ∀ b, B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 → (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) → ∃ n, Nice b n`;
  `many_nice_const`: the same hypotheses, conclusion `11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ)`.
- Corollaries: `nice_multiples : ∃ M, 0 < M ∧ ∀ b, 0 < b → M ∣ b → ∃ n, Nice b n` (Lumen `progression`); and the
  η-free 40th-root family, no cutoff needed: `every_large_base_comp40 : ∃ B, ∀ b, B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
  (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) → ∃ n, Nice b n` (bridge: `bridge_field_comp` at κ = 40;
  exterior: `exteriorSite_const`, since b ≥ 2^40960 makes every component ≥ 2^1024), and its count form.

### 3.2 The site corollaries and the family

- Place 1 (`bridge`): `bridge_field_grow` — condition: the least whole component tends to infinity along Φ.
- Place 2 (`exterior`): `exteriorSite_const` — conditions: eventually every whole component ≥ 2^1024; eventually an
  odd prime factor. Places 3, 4: `bandSite_any`, `upperSite_any` [T], no condition.
- `FConst` of the brief cannot be a `BaseFamily` with `Sites`: `Sites.bridge` is required at every η ∈ (0, 1/20]
  and a component of fixed size K clears the cuts only for η ≥ 4C₀/ln K. The family is therefore `FGrow F` for
  every growing admissible F, and the constant is extracted by `cutoff` (notes §5, "first fix a family").

### 3.3 The constants

- K is NOT explicit in the target: `cutoff` is a proof by contradiction. η₀ is `κ/12` from `choose_blocks` and
  `aux_choice` inside `permutation_l1` [R]: chosen before Φ is used, so uniform in Φ, but existential; making K
  explicit = K ≥ max(2^1024, e^(4C₀/η₀)) with an explicit η₀ means making `choose_blocks`/`aux_choice` explicit (not
  in R5; not estimated). The alternative route (a uniform `mixing_exponential` and a `Sites` with one η) still gives
  only an existential K and changes `Sites`; not proposed.
- C₀ = `rate` = 100000001 [T]. Fixed constants of R5: 2^1024 (transfer and start), 2^120000 (`high_law`, already in
  `exteriorSite_of`), 1152 (depth), 2^40960 (40th-root corollary only).

## 4. Legs (sizes from the log: `Fam.Families` 4 runs 51 s; contributed files about 2 s each)

| leg | modules | restated | new lemmas | est. lines | recompile set | compile s |
|---|---|---|---|---|---|---|
| R5-1 | `Guard` `Clearing` `Components` `Transfer` `Family` (copied), `Fam.ConstClear`, `Fam.ConstTransfer` | `block_step_pt`, `adjacent_at` (copies) | §3.1 first two modules (pilot text, already compiled) | 235 | the 7 new modules only | ≈ 60 |
| R5-2 | `Fam.ConstExterior`, `Fam.ConstFamilies` | `independent_bound_const`, `exterior_const`, `exterior_bound_const`, `exteriorSite_const` | `inventory_start_const`, `FGrow`, `sites_grow`, two assembly lemmas, four targets, `nice_multiples` | ≈ 340 | the 2 new modules only | ≈ 120 |

Sequential (R5-2 imports R5-1's modules). Total ≈ 575 lines, ≈ 3 min of compile, two legs of 45–75 min. No package
module changes, so `primePow_sites`, the prime-power targets and `every_large_base_comp` cannot move; each leg still
reruns `Targets.lean`. `order.txt`: the five contributed modules and the two new ones after `Corollaries`/`Fam.Families`.

## 5. Pilot (`~/research/nice1-fam/side/R5/`, copies in `Z12/n13/R5/`)

- What it tests: the choices I trusted least — the adapter between the two `Cleared` predicates up to the field
  `Sites.bridge` for a growing family, and the transfer rate under the weighted drift (the package's per-step bound
  at a depth-dependent rate, against the contributed `loss`, summed by `weighted` through `expose_high`).
- How: `r5.sh` (ours, from B2s's wrapper): LEAN_PATH = Mathlib, the tree's `build/`, the snapshot `base/build/` (as
  `check.sh` does), and the contributed oleans of the 2026-12-27 compile (`~/research/compile1227d/build`, same
  Lean and Mathlib paths, read-only); `flock -w 330` on the shared lock, nice 10, 12 GiB, lean timeout 240 s; no
  olean written. Nothing written into `tree/` or `build/`; the tree is clean at `924fbbb`.
- Compiles, 3 of 6: `R5Pilot.lean` exit 1 (6 s; all eight theorems compiled, only my test line `0<m` failed to
  parse), `TokTree.lean` exit 1 as intended (4 s: the tree cone alone brings the token), `R5Pilot.lean` exit 0
  (6 s; one warning, the exponent 120000 not evaluated, harmless). Lock waits 20 s, 9 s, 1 s.
- Compiled, axioms propext, Classical.choice, Quot.sound each: `cleared_of_lumen`, `clearedCuts_const`,
  `bridge_field_grow`, `high_first_drift`, `loss_eq`, `transferRateAt_const`, `drift_step_const`, `high_first_const`
  (and `block_step_pt`, `adjacent_at`, `lumen_guard`, `lumen_height` without a print).

## 6. The check reports' conditions, one by one

| condition (CHECK-A, CHECK-B) | status |
|---|---|
| census of Z12.15 with its gap G1 | compiled: the targets from `Sites` [T, leg A2]; G1 (`PairedLayout.Scale.locate`) closed in leg A1 |
| clearing hypothesis passed from `bridge_at` to the replacement of `clear_dyadic` | compiled: `ClearedCuts`, `bridge_at_of` [T, B1]; constant supply [C] |
| `high_first` replaced by the weighted drift in `independent_bound` | drift and its sum [C]; the copies of `independent_bound` … `exteriorSite`: leg R5-2 |
| ratio fields (Z12.17) and retention fields (Z12.16) | compiled: `bandSite_any` [T, C2], `upperSite_any` [T, C3] |
| `BridgeInput` as in Z12.15 | compiled: proved by `bridge_input_of` [T, B1], no longer an assumption |
| Proposition TV, the one-step estimate (projection, refresh, Parseval, survival) | not used; served by the package's compiled chain `block_mix_of` [T, B3b/B4] at the rate of `transferRateAt_const` [C] |
| N8's weighted consumer (`expose_high`), the high law | compiled [T]; `high ν g ≤ 2·#A_b` from `HighLaw` as in `independent_bound_of` |
| start counts of joint-retention §3 | compiled: `Fam.comp_low`, `lowScale_comp` [T, B2s/B2]; at 2^1024: leg R5-2 |
| the cut window as read from the cross-reading | compiled: the producer is `choose_guard`/`choose_cut` inside `bridge_at_of` [T, B1], agreeing with the notes |
| quantifier order (η before N; `cutoff`) | `inputs` inside `bridge_field_grow` [C]; `cutoff`: leg R5-2 |
| primes 2 and 3 in the start | 3 served (`ppScale_three`); 2 not (`PPScale` needs an odd prime): powers of 2 go to the prime-power theorem, every other base has an odd component ≥ K |
| even bases with several components | compiled: `Sites` takes `t = none ∨ Even b` [T]; nothing new |
| an effective K or N | **open**: R5 proves ∃ K B, neither explicit (§3.3) |
| any base with a whole component below K (b = 2ℓ, 3ℓ, …) | **open**, not claimed |
| the per-step b^(−3) of `block_step` or b^(−2) of `transfer` at constant components | not claimed and not needed |

So R5 would prove exactly the two targets of §3.1 (`every_large_base_const`, `many_nice_const`), `nice_multiples`,
and the 40th-root forms, with K ≥ 2^1024 existential; nothing less than the notes' statement, except that K is not
tied to 2^200 (it never was explicit).

## 7. Slips

- The first pilot run carried a test line that was bound to fail if the token clashed; it cost one of the six
  compiles (the file's theorems all compiled in that run). Nothing else known.
- The contributed oleans were read from `~/research/compile1227d/build` (read-only use, outside my directory).
