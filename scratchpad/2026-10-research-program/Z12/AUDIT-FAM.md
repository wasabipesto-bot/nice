ACCEPTED WITH RESERVATIONS (924fbbb): `Niceness.Fam.every_large_base_comp`, `many_nice_comp`, `every_large_base_two_primes`, `many_nice_two_primes`, `sites_`/`every_large_base_`/`many_nice_` OF `FWide`, `F3`, `F16`, `sites_of_comp`, AND `Niceness.Audit.Corollaries.every_large_base_of_sites`, `many_nice_of_sites`, `primePow_sites` COMPILE FROM COMMIT 924fbbb (TREE 6364644a) BUILT AFRESH ON MATHLIB ALONE WITH LEAN 4.36.0 (513 MODULES, 0 FAILURES), AXIOMS [propext, Classical.choice, Quot.sound]; THE PLAIN FORMS' TYPES ARE CLOSED OVER UNCHANGED STATEMENT-FILE DEFINITIONS AND `mainTerm` ONLY; `every_large_base_comp` PRINTS EXACTLY AS THE BUILDERS CLAIM; THE PRIME-POWER STATEMENTS OF THE SECOND AUDIT PRINT WORD FOR WORD; THE CLOSURES OF THE TWO `_of_sites` TARGETS ASSUME NO PRIME POWER; SECOND KERNEL (nanoda): "Checked 60951 declarations with no errors"; CONTRARY TO THE BUILDERS' CLAIM 15 `set_option` LINES WERE ADDED (LIMITS ONLY)
ACCEPTED WITH RESERVATIONS (984c6ba): `Niceness.Fam.every_large_base_const`, `many_nice_const`, `nice_multiples`, `every_large_base_comp40`, `many_nice_comp40` AND `sites_grow` COMPILE FROM COMMIT 984c6ba (TREE ecea8c00): NINE NEW LEAF MODULES, NO EXISTING FILE CHANGED, BUILT ON THE FRESH BUILD OF 924fbbb (0 FAILURES), AXIOMS [propext, Classical.choice, Quot.sound], NO `set_option`; THE FIVE PLAIN TYPES ARE CLOSED OVER UNCHANGED STATEMENT-FILE DEFINITIONS AND `mainTerm` ONLY AND PRINT AS CLAIMED; THE `assembly` HYPOTHESIS OF `cutoff`/`progression` IS DISCHARGED BY THE PROVED `eventually_nice_grow`/`eventually_many_grow`; SECOND KERNEL (nanoda): "Checked 60904 declarations with no errors"; K, B AND M ARE NOT EXPLICIT (AN ARGUMENT BY CONTRADICTION)

# FAM audit: independent audit of the generalisation to families of bases (commit 924fbbb, increment 984c6ba)

*Redacted by the research coordinator before publication: the labels of the builders' commits, the names of two patch
files and of three briefs are replaced by descriptions in six places. Nothing else is changed.*

Written 2026-12-27 by one agent of this program, working alone (under a brief of the coordinator, with the rules and
checks of the two earlier audits' briefs; the briefs are not public); it took no part in the work or in the earlier audits. Labels as
in `Z12/AUDIT-LEAN.md`: **[verified]** = checked by me, with how; **[read]** = read only; **[observed]** = seen in
somebody else's record; **[claim]** = the builders' claim, unchecked; **[judgement]**. Evidence: `Z12/audit-fam/`
(scripts, check files) and `Z12/audit-fam/eventeo-logs/` (logs, outputs); on eventeo `~/research/nice1-fam-audit/`
(sources, build, diffs, checks) and `~/research/nice1-fam-audit-cmp/` (export, nanoda). All times from `date -u`.

## State and next step

- **State (2026-12-27T20:48:38Z): the audit is finished (stages 1–3).** Fresh build PID 1972 (19:10:33Z → `ALL-DONE
  20:06:20Z failures 0`); second kernel PID 21003 (20:34:39Z → 20:36:34Z); increment build PID 21205 (20:35:17Z →
  `ALL-DONE 20:36:01Z failures 0`); increment kernel PID 22712 (20:45:27Z → 20:47:18Z). Nothing of mine runs on
  eventeo or ivory; my hold file removed; `off_if_idle.sh` powered eventeo off at 20:48:38Z. Left on eventeo:
  `~/research/nice1-fam-audit/` (~0.35 GB), `~/research/nice1-fam-audit-cmp/` (~1 GB, two exports); deletable.

## The theorems in words (commit 924fbbb)

- `every_large_base_comp`: there is a B such that every base b ≥ B with b ≢ 3 (mod 4) and b ≢ 1 (mod 5) in which
  every whole prime-power component t^v (t^v ∥ b) satisfies t^v ≥ b^(1/10) (stated as b ≤ (t^v)^10) has a nice
  number (an n whose square and cube together use each base-b digit exactly once).
- `many_nice_comp`: for the same bases, the number of nice numbers is at least 11/25 of the main term
  M(b) = |A_b|·(b−1)·b!/b^b.
- `every_large_base_two_primes`, `many_nice_two_primes`: the same two conclusions for b = p·q with primes p < q ≤ p^9,
  p·q ≥ B, and the two residue conditions.

## Reservations (924fbbb)

1. **No threshold is a number [read].** `every_large_base_comp`'s B is `max (max B₁ B₂) 8` with B₂ the B of
   `every_large_base_primePow`, which the second audit traced to a witness ≥ 2^120000 (`LowComplete.lean` 212 and,
   for the new exterior site, 253: `max (2^120000) (5*K)`). So B ≥ 2^120000; nothing follows for any base one can
   compute with. The same holds for every target here.
2. **Which bases [verified for the examples, read for the rest].** The plain forms cover every b ≥ B with b mod 4 ≠ 3,
   b mod 5 ≠ 1 and every whole component ≥ b^(1/10): all admissible prime powers (one component, b itself), and bases
   with two to ten distinct prime factors whose components are balanced to within a 10th power. NOT covered: every
   base with a whole component below b^(1/10), in particular b = 2ℓ for every prime ℓ > 512 (component 2 < b^(1/10)
   as soon as b > 2^10), more generally every b ≡ 2 (mod 4) above 1024, and every base with a small prime to a
   small power (2·3^7 = 4374 is out); every b ≡ 3 (mod 4) or ≡ 1 (mod 5); b < B. Whether such bases have nice numbers
   is not a question of this audit.
3. **Existence only**: no n is constructed or bounded; the count is a lower bound in terms of M(b).
4. **Builders' claim "no `set_option` added since 4b7358e" is false in letter** (check C): 15 added, all limits.
5. **A helper changed form [verified]**: `Joint.pp_mem_primePow` concludes `b ∈ primePowBase`, not `b ∈ primePowFamily`
   (definitionally equal; the second audit's `ppFamily ⊆ primePowFamily` still compiles). Proofs checked by machine only.

## Setup **[verified]** (`audit-fam/setup.txt`)

- `~/research/nice1-fam/tree` at stage 1 (19:09:50Z): HEAD = `main` = `924fbbb9b8a674368eb2e846c0761597a9a85ac3`, tree
  `6364644a…`, clean, no remote or `remote.*` configuration; a root whose tree is `8c27e8ed…` (= the tree of `4b7358e`),
  then ten commits of the builders (the brief says eleven steps; one of them was a reading and made no commit). Head now `984c6ba`.
- Sources: `git archive 924fbbb` (tar sha256 `ebef2178…01b18e`), read-only: 513 `.lean` files = the 498 of `4b7358e`
  + 15 new (7 contributed, 8 `Fam/*`), none removed. A re-hash after all checks equals the list made before the build.
- Order: the builders' order file, checked by our script against every project `import` (513 distinct modules, same
  set, 0 violations). Driver `audit-fam/build-fam.sh` = the second audit's with only the directory changed (lock,
  `nice -n 10`, 12 GiB cap without swap, `timeout 7200`, `lean -o`, Lean 4.36.0 611c117b). `LEAN_PATH`: the
  Mathlib packages of the second audit's `leanpath.txt` and our `build/` only.

## A. The fresh build **[verified]** (`eventeo-logs/build.log`, `END`)

- Driver PID 1972, started 2026-12-27T19:10:33Z, `ALL-DONE 2026-12-27T20:06:20Z failures 0`: 56 min wall, 3,327 s of
  compile time; `AuxNice3` 173 s, `AssembleCut` 102 s, `LowHead` 77 s; peak memory 7.20 GiB.
- 513 module lines, **every exit code 0**; 513 `.olean`, none shadowed by a `LEAN_PATH` library. **0 "declaration uses
  'sorry'"**; "error" only inside names; 228 `depends on axioms` lines, all `[propext, Classical.choice, Quot.sound]`.
- 28 warnings in 17 modules (second audit: 19 in 13), all linter remarks (unused variables, unused section variables,
  `<;>`, unused simp arguments, one deprecation) and one elaboration notice in `LowInit` ("exponent 1080 exceeds the
  threshold 256": a power left unevaluated, not an error).

## B. The statements **[verified]**

Check files: ours `AuditFam.lean`, `ClosureFam.lean`; the earlier audits' `StmtN5.lean`, `AuditN5B.lean`, `AuditN5.lean`
unchanged; driver `lean-check.sh` (lock, nice 10, 12 GiB, 560 s). Logs in `eventeo-logs/`.

- **Plain forms, as Lean prints them** (`AuditFam.log`):
  - `every_large_base_comp : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 → (∀ t ∈ b.primeFactors, b ≤ (t ^
    b.factorization t) ^ 10) → ∃ n, Nice b n` — **identical to the builders' claim**; it also compiles as an
    `example` with the claimed type and in the digit form `(Nat.digits b (n^2) ++ Nat.digits b (n^3)).Perm (List.range b)`.
  - `many_nice_comp`: the same hypotheses, conclusion `11 * Audit.mainTerm b ≤ 25 * ↑(niceList b).length`.
  - `every_large_base_two_primes : ∃ B, ∀ (p q : ℕ), Nat.Prime p → Nat.Prime q → p < q → q ≤ p ^ 9 → B ≤ p * q →
    p * q % 4 ≠ 3 → p * q % 5 ≠ 1 → ∃ n, Nice (p * q) n`; `many_nice_two_primes` likewise with the count.
- **Families**: `sites_X : Sites X`, `every_large_base_X : ∃ B, ∀ b ∈ X, B ≤ b → ∃ n, Nice b n`, `many_nice_X` (the
  count) for X = `FWide`, `F3`, `F16`; `sites_of_comp : ∀ {Φ}, (∀ b ∈ Φ, ∀ t ∈ b.primeFactors, b ≤ (t ^
  b.factorization t) ^ 10) → (∃ B₁, ∀ b ∈ Φ, B₁ ≤ b → ∃ q ∈ b.primeFactors, q ≠ 2) → Sites Φ`;
  `every_large_base_of_sites`, `many_nice_of_sites : ∀ {Φ}, Sites Φ → …`; `primePow_sites : Sites primePowBase`.
- **Axioms** of all seventeen: `[propext, Classical.choice, Quot.sound]`.
- **Printed definitions**: `BaseFamily` (carrier : Set ℕ and the three fields b % 4 ≠ 3, b % 5 ≠ 1, 8 ≤ b on it);
  `instMembershipNatBaseFamily` (b ∈ Φ := b ∈ Φ.carrier); `Sites Φ` (four fields `bridge`, `exterior`, `band`,
  `upper`); `FWide` = {b | b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b ∧ (∀ t ∈ b.primeFactors, b ≤ (t^v_t(b))^10) ∧ ∃ q ∈
  b.primeFactors, q ≠ 2}; `F3` = {b | ∃ p q prime, p < q < p^9, b = p·q, b % 4 = 1, b % 5 ≠ 1}; `F16` = {b | b % 4 ≠ 3
  ∧ b % 5 ≠ 1 ∧ 2 ≤ card b.primeFactors ∧ ∀ p ∈ b.primeFactors, b < (p^v_p(b))^10}; `primePowBase` (carrier
  `primePowFamily`).
- **The second audit's statements, by `diff`**: its `StmtN5.lean` on our build gives a log identical to its record
  (the old five, `conj1`, `powTwoFamily`, `Nice`, `Pandigital`, `niceList`, `mainTerm`, axioms). Its `AuditN5B.lean`
  gives a log identical except one line: `pp_mem_primePow` (reservation 5). The first audit's `AuditN5.lean` (the
  `_pp` pair, `ppFamily` and its membership examples) gives a log identical to the second audit's run of it. `primePowFamily`, `ppFamily`, both
  `_primePow` and both `_pp` theorems print word for word as accepted.
- **Pinned statement files**: sha256 equal to the outside audited sources (`7070df0c…`, `a7670b22…`, `a1657185…`,
  `4cea6a1a…`).
- **Closure of the TYPES** (`ClosureFam.log`, `closure-types.tsv`; hashes compared by name with the outside audited
  build and with the second audit's build of 4b7358e: `compare-outside.out`, `compare-4b7358e.out`):

| root | project constants | new or changed against the outside audited build |
| --- | --- | --- |
| `every_large_base_comp`, `…_two_primes` | 3 | none |
| `many_nice_comp`, `…_two_primes` | 17 | none |
| `every_large_base_X`, X ∈ {FWide, F3, F16} | 11 | `BaseFamily`, `.mk`, `.carrier`, its `Membership` instance, X and X's three field proofs |
| `many_nice_X` | 25 | the same 8 |
| `sites_X` / `sites_of_comp` / the two `_of_sites` | 112 / 108 / 110, 116 | the above, `Sites`, `Low.ExteriorSite`, `Core.BandSite` (with field proofs), `SparseWork.BridgeInput`, `Many.Top` (family parameter only, check D) |
| `primePow_sites` | 113 | as `sites_X`, with `primePowBase`, `primePowFamily` |
| old five, `_pp`, `_primePow` | as the second audit | as the second audit (`Joint.fractions` in `eventual_bounds`, `finite_bounds`) |

  The plain forms' closures are exactly `Nice`, `Pandigital`, `word`, `niceList`, `mainTerm`, `I`, `A`, `sieveRoots`,
  `lengthRoots`, `rootBound`, `len`, `DigitSumOK` and their decidability instances, all unchanged. **`Bucket.Plenty`
  and `UpperSlope.Retained` occur in no target's type closure** (0 of 1,152 rows): proofs only, as claimed.
- **Membership, without `native_decide`** (all compile; our lemmas `two_comp`, `comp_iff`, `wide_two`, `f16_two`,
  `pq_unique`, `pp_card`):
  - FWide ∋ 14 = 2·7, 33, 24 = 2^3·3, 1018 = 2·509, 65, 9; ∌ 1042 = 2·521 (2 < b^(1/10)), 4374 = 2·3^7, 32 (no odd
    prime), 19 (mod 4), 21 (mod 5), 7.
  - F3 ∋ 33, 57, 65, 77, 3·19603 (just below q < 3^9), 209; ∌ 3·19699 (q > 3^9), 14 (even), 21 (mod 5), 15 (mod 4),
    32, 105 = 3·5·7.
  - F16 ∋ 14, 1018, 33, 24, 65, 77; ∌ 1042, 4374, 32 and 9 (one prime factor), 19, 21.
  - Infinite subfamily, proved for all k ≥ 1: 45^k = 3^(2k)·5^k ∈ FWide and ∈ F16.
- **In words [verified for the examples, read for the rest]:** `FWide` = the admissible b ≥ 8 with an odd prime factor
  and every whole component ≥ b^(1/10) (odd admissible prime powers and balanced composites); `F16` = the admissible b
  with ≥ 2 prime factors, every component > b^(1/10); `F3` = the p·q, p < q < p^9 primes, p·q ≡ 1 (mod 4), p·q mod 5
  ≠ 1 (no even p·q). F3 ⊆ F16 ⊆ FWide. FWide and F16 are infinite (45^k, proved); F3 is infinite by the prime number
  theorem in progressions (p ≡ 2, 3 mod 5, a prime q ≡ p mod 20 in (p, p^9)) [judgement]; no explicit subfamily given.

## C. Escape hatches **[verified]** (`scan_n5.py` = the earlier audits' script; `scan-vs-4b7358e.out`, `scan-vs-outside.out`)

| keyword | where | outside audited | 4b7358e | 924fbbb | 984c6ba |
| --- | --- | --- | --- | --- | --- |
| sorry / admit / axiom / partial | comment | 1 / 4 / 1 / 1 | 1 / 4 / 1 / 1 | 1 / 4 / 1 / 1 | 1 / 4 / 1 / 1 |
| set_option | code | 206 | 207 | 222 | 222 |
| every other keyword | anywhere | 0 | 0 | 0 | 0 |

**Against 4b7358e: 15 `set_option` added, none removed — the builders claimed none.** All raise limits only and
cannot make a false statement provable. By module (option, value; scope; the declaration it governs):

| module, line (924fbbb) | option, value | scope | on a copy of a declaration that already carried the same option? |
| --- | --- | --- | --- |
| `AuxDense` 1170 | exponentiation.threshold 1024 | section | no: a new section (`BandRatioAH`, `ratios_bothAH`, `band_ratio_powAH`, `sep_base_ofAH`, `DataOfAH`, `DataAH.band`); every section of this file carries the same option |
| `AuxDense` 1248 | exponentiation.threshold 1024 | section | yes: `integrated_ofAH` ← `integratedAH` (1024) |
| `AuxDense` 1329 | exponentiation.threshold 1024 | section | yes: `rows_ofAH` ← `rowsAH` (1024) |
| `AuxDense` 1389 | exponentiation.threshold 1024 | section | yes: `progression_ofAH` ← `progressionAH` (1024) |
| `AuxDense` 1439 | exponentiation.threshold 1024 | section | yes: `weight_bridge_ofAH` ← `weight_bridgeAH` (1024) |
| `AuxDense` 1507 | exponentiation.threshold 33000 | section | yes: `dense_ofAH` ← `denseAH` (33000) |
| `AuxSlopes` 900 | exponentiation.threshold 1024 | section | yes: `SceneOfAG` ← `SceneAG` (1024) |
| `AuxSlopes` 1990 | exponentiation.threshold 1024 | section | yes: `exceptional_ofAG` ← `exceptionalAG` (1024) |
| `UpperSlopeEnergy` 41 | exponentiation.threshold 2048 | `in` | yes: `cell_energy_of` ← `cell_energy` (2048 `in`) |
| `MiddleEstimate` 99 | maxHeartbeats 1600000 | `in` | yes: `estimate_of` ← `estimate` (same `in`) |
| `MiddleSelected` 60 | maxHeartbeats 1800000 | `in` | yes: `selected_of` ← `selected` (same `in`) |
| `SparseAll` 27 | maxHeartbeats 1000000 | `in` | yes: `bridge_at_of` ← `bridge_at` (same `in`; now at line 120) |
| `Band` 6, `Separate` 11; `Pool` 23 | maxRecDepth 6000; 4096 | file; `in` | contributed files, byte-identical to the public copy |

(The scan matches lines as a multiset per file, so in `AuxSlopes` and `SparseAll` it printed the line numbers of the
last occurrences; the pairing above is by declaration. "Copy" is by name, `X_of`/`XOf` beside `X`; that `X` sits
under the same option was checked in the 4b7358e sources; the bodies were not compared.) **So of the builders' twelve, eleven repeat the option of the
declaration they copy and one opens a new section with the file's standing option.** Against the outside audited
sources: the same 15 plus `LowBand` 434 (`exponentiation.threshold 512 in`, first audit). Every other keyword: 0
in code everywhere, `Fam.*` and contributed files included. Compile logs: 0 "declaration uses 'sorry'".

## D. Definitions **[verified]** (`defs_n5.py`; `defs-vs-4b7358e.out`, `defs-vs-outside.out`; header grep of the diff; blocks read on eventeo with our `blockdiff.py`)

Two lines of the script are artefacts: "added instance `Corollaries.of`" is a docstring line beginning "instance";
"changed instance `Niceness.<anon>`" pairs the unchanged anonymous instance of the pinned `Statements.lean` with the
new `Membership ℕ BaseFamily` instance, which is added. Corrected: **since 4b7358e 21 changed, 27 added, 0 removed**;
no class, inductive, notation, macro, syntax, opaque or axiom; one instance added (plus one `Decidable` instance in a
contributed file).

- **Family parameter only (18):** `Circle.ActualFar`, `ActualMany`, `CommonEstimate`, `FarEstimate`, `ManyEstimates`,
  `MaskEstimates`, `SparseEstimate`; `Joint.Discrepancy`, `Mixing`, `FixedError`; `Many.Covered`, `LocalizedStep`,
  `Next`, `Prior`, `Top`, `Transition`; `Audit.Remaining`; `SparseWork.BridgeInput`: a first parameter
  `Φ : BaseFamily`, and `∀ b ∈ Φ` where it read `∀ b ∈ primePowFamily` (`Covered` passes Φ to `Prior`). `Top` and
  `BridgeInput` lie in the type closure of `Sites`; none in a plain form's.
- **`SparseWork.pack`:** hypothesis `b ∈ primePowFamily` → `b ∈ primePowBase`; its body now calls the new `pack_of`,
  with the same data fields (`size`, `f`, `g`, `err`); only the proof field `near` comes from a new lemma. The same
  rows in value [judgement]; proofs only.
- **In substance (2), as the builders claim for the upper estimate:** `Bucket.Plenty`: two hypotheses added, gcd(R^15, d) < R^5 and
  gcd(R^15, m(a)) < R^5 (fewer cases required: weaker). `UpperSlope.Retained`: field `dyadic` (∃ p e, p prime ∧
  R = p^e) removed; fields `mkeep`, `dkeep` (gcd(R^15, |m|) < R^5, gcd(R^15, |d|) < R^5) added (the script's
  "`dfree` changed" is a parser artefact: the new docstring after it). **Neither reaches any target's TYPE** (§B).
- **Added (27):** in target types `BaseFamily`, its `Membership` instance, `primePowBase`, `Fam.FWide`, `F3`, `F16`; in
  `Sites`' type `Corollaries.Sites`, `Core.BandSite`, `Low.ExteriorSite`; in proofs only 14 more of ours and 5 in
  contributed files (`defs-vs-4b7358e.out`).
- **Cumulative against the outside audited sources: 31 changed, 33 added, 0 removed** (second audit 29, 6, 0): its
  29 plus `Bucket.Plenty` and `Many.Covered`.

## E. Second kernel **[verified]** (`audit-fam/run-cmp-fam.sh`, logs `eventeo-logs/{cmp,export,nanoda}.log`)

- Tools read-only from `~/research/cmp/` (lean4export, nanoda_lib, as in the earlier audits); nothing installed.
- **Export** from the FRESH build, module `Fam.Families`, roots: the four plain forms, `sites_`/`every_large_base_`/
  `many_nice_` of FWide, F3, F16, `sites_of_comp`, `every_large_base_of_sites`, `many_nice_of_sites`,
  `primePow_sites`, `every_large_base_primePow`, `many_nice_primePow`, `every_large_base`, `many_nice`,
  `conjecture_one`; Mathlib and core included: 536,995,492 bytes, 10,138,676 lines, sha256
  `4ce46f4b661b7fd29fa31aec0b8c36369e7686dd90e343cd216e911185c40944`; 48.7 s under the lock, peak 6.9 GiB.
- **nanoda**, permitted axioms exactly {propext, Classical.choice, Quot.sound}, any other a hard error:
  **"Checked 60951 declarations with no errors"**, exit 0, 63 s, peak 0.6 GiB; admitted axioms: the three only.
  Driver started 20:34:39Z, `ALL-DONE 20:36:34Z`.
- Printed (`nanoda.log`): the roots, `FWide`, `F3`, `F16`, `BaseFamily`, `primePowBase`, `primePowFamily`, `conj1`, `Nice`, `Pandigital`, as in check B.

## F. The census **[verified]** (`ClosureFam.lean`, `ClosureFam.log`, `census.tsv`)

For each root: the FULL dependency closure (types and proofs); every project constant whose TYPE mentions
`primePowBase`, `primePowFamily`, `ppFamily` or `powTwoFamily`, or contains an equation with a power on one side
together with `Nat.Prime` (a candidate for "b = p^a", read by hand).

- `every_large_base_of_sites`: 55,449 constants, 4,485 project, **0 flagged**; `many_nice_of_sites`: 55,443, 4,479,
  **0 flagged**. As the builders say: no declaration in their closures assumes a prime power.
- Plain forms, with `every_large_base_primePow`/`many_nice_primePow` and `mem_primePow_of_two` as stop constants:
  3 flagged each: the two stops themselves and `C3.regular_cost` (hypothesis `q = p^a`, p prime, where q is a block
  length dividing a component of b, not the base: `Fam/Low.lean` 90). Without stops, `every_large_base_comp` has 67
  flagged: the whole prime-power chain. **So the prime-power theorems enter the plain forms only through the case
  split in `every_large_base_comp`/`many_nice_comp` (`Families.lean` 205–228): bases with no prime factor other than
  2, via `mem_primePow_of_two`; the two-primes forms inherit it from these** (as the builders say). The family
  targets `every_large_base_FWide`, `_F3`, `_F16` flag only `regular_cost`.

## G. The theorem in words, and its limits **[read, judgement]**

The sentences are at the top ("The theorems in words"), the covered and uncovered bases in reservation 2, the limits
in reservations 1 and 3; bases with only the prime 2 are covered through the prime-power theorem, the others through
`FWide`; the two-primes forms are the special case b = p·q, p < q ≤ p^9.

## H. The patch on ivory is the diff **[verified]** (`audit-fam/norm_patch.py`)

- The builders' cumulative patch for `924fbbb`, kept on ivory and not public (368,367 bytes, sha256 `a9d79b85…19b9ecda2`) against our `diff -ruN` of the second audit's
  sources and our archive (373,497 bytes): normalised **both 95 files, 4,555 added and 497 removed lines, 7,374 lines,
  sha256 `5d368b66c7e1a323dc1cb1c463be18065e3ede9fa66d6b287826df3f530bd665`: identical**, as claimed (15 new files,
  80 changed). Outside audited → 924fbbb: 141 files, 6,685 added, 1,310 removed lines.
- **Contributed files**: `Low`, `Separate`, `Band`, `Slack`, `Retention`, `Selection`, `Pool`: sha256 equal to the
  public working copy (clean) for all seven (`d2559a5e…`, `a610e5dc…`, `b17a30be…`, `c1fd2c62…`, `de41f89a…`,
  `bbad50f6…`, `15c35055…`). `Fam/Low`, `Fam/Separate` are the builders' own.

## Increment to 984c6ba

- **1. The diff [verified].** `~/research/nice1-fam/tree`: HEAD = `main` = `984c6ba360c22b2838a71e676ae6dde73b4928b8`
  (tree `ecea8c00…`), clean, no remote; `924fbbb` → `6722f2f` (7 files) → `984c6ba` (2 files).
  `git archive 984c6ba` (tar sha256 `5d33f20d…12f4b`): 522 files. `diff -ruN` against our 924fbbb sources: **exactly
  the nine added files** (`Guard`, `Clearing`, `Components`, `Transfer`, `Family`, `Fam.ConstClear`,
  `Fam.ConstTransfer`, `Fam.ConstExterior`, `Fam.ConstFamilies`), 958 added lines, **0 removed lines, no existing
  file changed**. The builders' order file (outside the tree) gained exactly these nine names (inserted before
  `AuditR3`, `AuditR3Cor`); 522 distinct modules, 0 import-order violations. The five contributed files: sha256 equal
  to the public working copy `contrib/lumen/linear-guard/` (clean, at `8da78a54`): `63134a56…` Guard, `429c9250…`
  Clearing, `0cbfad0c…` Components, `5abb39d2…` Transfer, `ea7d6cb7…` Family. The builders' cumulative patch for `984c6ba`, not public (418,945
  bytes, sha256 `9aff1098…f2c87`) against our diff of the second audit's sources and the 984c6ba archive: normalised
  **both 104 files, 5,513 added and 497 removed lines, 8,368 lines, sha256 `cc11e09d…aad0bc`: identical**.
- **2. Escape hatches and definitions [verified]** (`scan-inc.out`, `defs-inc.out`). In the nine files: no
  `set_option` at all, and every keyword of check C is 0 (code and comments); the 513 shared files are identical
  (per-file sha256). Definitions: **12 added, 0 changed, 0 removed**; no structure, class, instance, notation or
  macro. Contributed (`Lumen.LinearGuard`): `guard`, `height` (Guard), `Cleared` (Clearing), `loss`, `tailBound`
  (Transfer), `admissible`, `large`, `grows` (Family). Builders': `Low.lossRate`, `Low.TransferRateAt`
  (ConstTransfer), `Fam.FGrow`, `Fam.F40` (ConstFamilies). **Compiled** (`build-inc.sh`, `build-inc.log`): the nine
  in import order into our build on top of the fresh 924fbbb build, same lock, cap and `LEAN_PATH`: started 20:35:17Z,
  `ALL-DONE 2026-12-27T20:36:01Z failures 0`; 0 sorry; 5 warning lines (one unused variable, three "exponent 120000/1024
  exceeds the threshold 256" notices: powers left unevaluated).
- **3. Statements [verified]** (`IncFam.lean`, `IncFam.log`). The six theorems print exactly as claimed (each also
  compiles as an `example` with the claimed type): `every_large_base_const : ∃ K B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 →
  b % 5 ≠ 1 → (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) → ∃ n, Nice b n`; `many_nice_const` (same, the
  count); `nice_multiples : ∃ M, 0 < M ∧ ∀ (b : ℕ), 0 < b → M ∣ b → ∃ n, Nice b n`; `every_large_base_comp40`,
  `many_nice_comp40` (`∃ B`, hypothesis `b ≤ (t ^ b.factorization t) ^ 40`); `sites_grow : grows F → Sites (FGrow F
  hF)`. Axioms of these and of the seven helpers: `[propext, Classical.choice, Quot.sound]`. Printed: `FGrow F hF` =
  {b | F b ∧ 8 ≤ b ∧ ∃ q ∈ b.primeFactors, q ≠ 2}; `F40` = `FWide` with 40 for 10; `large K b` = every prime p ∣ b has
  K ≤ p^v_p(b); `grows F` = ∀ K, ∃ N, ∀ b ≥ N, F b → large K b; `admissible b` = b % 4 ≠ 3 ∧ b % 5 ≠ 1; `Cleared`,
  `loss`, `TransferRateAt`, `lossRate` (in the log). **Type closures of the five plain targets: 3 resp. 17 project
  constants, all unchanged from the outside audited build** (`compare-inc-outside.out`): `Nice`, `niceList`,
  `mainTerm` and what they unfold to, nothing else (no `Lumen` constant, no family).
- **4. The assembly is discharged [verified]** (`IncFam2.lean`, `IncFam2.log`; the first read-off in `IncFam.lean`
  printed nothing because `ConstantInfo.value?` omits theorems in this toolchain, so it was redone on the theorem
  values). In the proof terms: `every_large_base_const` applies `cutoff` with `assembly := eventually_nice_grow`,
  `many_nice_const` with `eventually_many_grow`, `nice_multiples` applies `progression` with `eventually_nice_grow`;
  both are closed theorems (three standard axioms). No target type has a binder over `ℕ → Prop`; of the helpers only
  `sites_grow` (the family F, not an assembly), `eventually_*_grow` (they quantify over F: they ARE the assembly
  statement, proved), and `cutoff`/`progression` themselves. The `_comp40` targets do not use `cutoff` at all.
  **The prime-power theorems enter only by the case split for bases with no odd prime factor**: with
  `every_large_base_primePow`, `many_nice_primePow`, `mem_primePow_of_two` as stops, each plain target's full closure
  flags only these and `C3.regular_cost` (block length, not the base; §F); they enter through `eventually_*_grow`
  and `every_large_base_comp40`/`many_nice_comp40`, as in 924fbbb. `sites_grow`'s closure (36,304 constants) contains
  no prime-power family at all.
- **5. Second kernel [verified]** (`run-cmp-inc.sh`, `cmp-inc.log`, `nanoda-inc.log`): export from our build, module
  `Fam.ConstFamilies`, roots the five plain targets and `sites_grow`, Mathlib and core included: 537,062,083 bytes,
  sha256 `485b8ac22dc13c6867e9f257b46303849d4241c4ce82b548bb02a355baf4f386`; nanoda, permitted axioms exactly the three:
  **"Checked 60904 declarations with no errors"**, exit 0 (driver PID 22712, 20:45:27Z → `ALL-DONE 20:47:18Z`).
- **6. In words, and the limits [read, judgement].**
  - `every_large_base_const`: there are K and B such that every base b ≥ B with b ≢ 3 (mod 4), b ≢ 1 (mod 5) and every
    whole prime-power component t^v ∥ b at least K has a nice number. `many_nice_const`: the same bases have at least
    11/25·M(b) nice numbers (the K and B of the two may differ).
  - `nice_multiples`: there is an M > 0 such that every positive multiple of M has a nice number.
  - `every_large_base_comp40`, `many_nice_comp40`: as `_comp` of 924fbbb with b^(1/40) in place of b^(1/10)
    (b ≤ (t^v)^40); they contain the 10th-root forms (our `example` derives the latter from the former).
  - **K, B, M are not numbers.** `cutoff` argues by contradiction (`by_contra!`, then `choose` a sequence of
    counterexamples and apply `assembly` to the family they form): no witness for K or N can be read off.
    `multiples` builds M = 20·(N+1)·(K!)^K from them, explicit in K and N only. `every_large_base_comp40`'s B is
    `max (max B₁ B₂) 8` as in 924fbbb, so ≥ 2^120000 (its exterior site again takes `max (2^120000) (5*K)`).
  - Existence only; nothing at a base one can compute with.
  - **Covered, explicit infinite families:** 2^a (a ≥ 3, 4 ∤ a) and 45^k = 3^(2k)·5^k are covered by the four
    `_const`/`_comp40` targets from some point on (one component b itself, resp. components 9^k, 5^k, both ≥ K for large k and ≥ b^(1/40));
    for `nice_multiples` the multiples M·j, j ≥ 1. The component hypothesis can hold in every class mod 20 the two
    conditions allow except b ≡ 2 (mod 4): there v₂(b) = 1, so the component 2 must be ≥ K, i.e. K ≤ 2, which the
    statement neither asserts nor excludes; for the 40th-root forms b ≡ 2 (mod 4) is out above 2^40. Every multiple of
    M is ≡ 0 mod 20 (20 | M), so `nice_multiples` lies in one class.
  - **Not covered:** every base with a whole component below K (b = 2ℓ and all b with v₂(b) = 1 unless K ≤ 2, every
    b with v_p(b) small for a small prime p), resp. below b^(1/40); b ≡ 3 (mod 4), b ≡ 1 (mod 5); b < B.
  - "The bases with a nice number have positive lower density (≥ 1/M)" follows in words from `nice_multiples`; it is
    not a compiled statement.

## Not covered

Proofs not read; Mathlib not rebuilt; `leanchecker --fresh` not run; nanoda counts not itemised; no infinite F3 family.

## Rule notes

- No subagents. On ivory nothing written under `/tmp` or `/dev/shm` by me; no Lean or lake on ivory; only short
  niced, capped Python text scripts (load read first), each under `timeout 20`. The harness kept the output of the
  stage-1 launching ssh call in its own task folder under `/tmp` when that call outlived its 30 s timeout (a slip of
  mine: the call should have returned at once; the build was unaffected).
- On eventeo I wrote only in `~/research/nice1-fam-audit/`, `~/research/nice1-fam-audit-cmp/` and my hold file.
  `~/research/nice1-fam/` was read only (`git archive`, `rev-parse`, `log`, `status`, `remote`, `config`, its order
  file copied); `~/research/nice1-port-audit2/` and `~/research/nice1-audit/` were read only (sources, `leanpath.txt`,
  `wrap.py`, hash records, logs). Every Lean process ran one at a time under `flock ~/research/pr-lean.lock`.
- Looks at detached runs: the fresh build was looked at once to see it start (19:11:07Z) and once more, by a slip,
  for its first line (19:13:56Z), then once when due. The stage-2 second kernel (due 20:40:39Z) was looked at twice
  early: at 20:35:10Z (END not yet written) and at 20:39:17Z (finished at 20:36:34Z).
- The increment build (my due 20:47:17Z) was looked at once, 3.4 min early (20:43:54Z; it had ended 20:36:01Z); the increment kernel
  (no due time written; launched 20:45:27Z) was looked at once, at 20:48:10Z, after it had ended.
- My own check files: `AuditFam.lean` failed twice (two tactic steps in the 45^k examples), fixed; `IncFam.lean`'s
  assembly read-off printed nothing (my use of `value?`), redone in `IncFam2.lean` (whose first run hit the same).
- No source text, hunk or proof excerpt of the package is under the program directory.
