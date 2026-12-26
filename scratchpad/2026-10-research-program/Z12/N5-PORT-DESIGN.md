# N5: design of the Lean port of the outside existence proof to odd admissible prime powers, with a pilot

Report of leg N5 (`Z12/BRIEF-N5.md`). One agent, alone. Files: `Z12/n5/` on ivory (ours only), `~/research/nice1-port/`
on eventeo (the fork), one patch file in `~/projects/nice/scratchpad/2026-12-nice1-port/` (not synced). Labels:
**[C]** compiled or computed here; **[R]** read in source or in earlier reports; **[J]** judgement.

## State and next step

- 06:50:44 UTC (`date -u`): brief, rules, N3 with `n3/consumers.txt`, N2 (§0, §1, statements of §2, §3, §4),
  `AUDIT-LEAN.md` read. 06:51:56 eventeo woken, hold file `~/research/keep-up.n5`. 06:53 fork made, import graph
  (`n5/graph.tsv`). 06:57–07:07 pilot: compiles 1 and 2. 07:08–07:30 compiles 3 to 5: the rest of the downstream cone.
- 07:28 UTC: cone compiled, STALE empty; patch file `2026-12-nice1-port/n5-pilot.patch` (9 files) on ivory;
  scripts, tables and `port.log` in `n5/` (the edit script stays on eventeo: it carries source text). Then hold
  file removed and eventeo powered off. The leg is finished. Next step: the director's decision on leg 2.

## 0. Verdict against the kill criterion

**The port can start: none of (a) to (d) holds.**
- (a) Two definitions change, both pure generalisations. `Joint.fractions` (289 modules downstream of `Joint`):
  the condition `u.2 % 2 = 1` becomes `Nat.Coprime b u.2`, the same set for every b = 2^k, k ≥ 1; the whole
  downstream cone, `Corollaries.every_large_base` included, recompiled unchanged with it [C, §3]. The family's
  definition changes only in the last leg, to a superset of `powTwoFamily`, after every proof stops opening it (§1).
- (b) I read the lines of all 74 consumers that touch the family, `Even`/`Odd`, `Dyadic`, `b = 2^s`, `2^_`, `s` or a
  `/ 2` (a filtered reading of the 1,873 lines, not every line) [R]. Each use is a row of N2 Table A/C replaced by a
  Lemma 2.1 to 2.10 or a size, except three I flag with five-line replacements in §2 (the `bandBlock` identity of
  `LowBand`, the `2^(s/3)` stand-ins of `LowInit`, the explicit k mod 4 witnesses of `SievePos.A_pos`).
- (c) Everything downstream of the first leaf: 289 modules, 1,744 s in the audit's times; measured in the fork
  1,719 s of compile (06:57:40–07:28:27 UTC wall, five calls), far under three hours. STALE.txt is empty after it.
- (d) The pilot compiled at the second attempt (first failure: `positivity` cannot see 0 < P^i, and `field_simp`
  needed (P:ℝ) ≠ 0 in context; both are the missing primality facts, fixed in two lines).

## 1. The central choice: (G), generalise in place, by an interface and hypothesis weakening

Reasons (15 lines):
1. With (G) every leg leaves a tree that compiles and still proves the 2^k theorems; the pilot shows it on real code.
   With (O) a leaf restated for the odd family breaks every caller holding `b ∈ powTwoFamily` until all are ported.
2. Leaves are restated with the WEAKEST hypothesis their proof needs, never with the odd family: the pilot needed
   none for `fraction_props` and `rep_mem`, `Nat.Coprime b d` for `reduced_mem`, and "b is a prime power" for
   `clear_dyadic`. Callers that still hold `hf : b ∈ powTwoFamily` reach the weaker hypothesis through one interface
   lemma; after its leg, no ported proof opens the family.
3. Interface (proved for `powTwoFamily` now; re-proved once for the new family in the last leg): `family_primePow`
   (∃ P s, P.Prime ∧ b = P^s; added in the pilot), and, as legs need them, `family_mod_four` (b % 4 ≠ 3, with b even
   or b % 4 = 1), `family_not_five` (¬ 5 ∣ b), `family_two_le`, `family_size`.
4. Replacement hypothesis (last leg; first target p ∉ {3, 5}): `ppFamily : Set ℕ := {b | ∃ P a, P.Prime ∧ P ≠ 3 ∧
   P ≠ 5 ∧ 1 ≤ a ∧ b = P ^ a ∧ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b}`; its P = 2 part is exactly `powTwoFamily`, so the old
   statements are instances. Statements with `he : b = 2^s` get `(P a) (hP : P.Prime) (he : b = P^a)`.
5. M3, what s becomes: BOTH roles are kept apart. The exponent (c1a identities `b^k = 2^(s·k)`, moduli 2^e) becomes
   a with b = P^a. The size becomes `s := Nat.log 2 b` with 2^s ≤ b < 2^(s+1); thresholds `K ≤ s` stay literally
   (`2^K ≤ b → K ≤ Nat.log 2 b`); `Tariff.boundAL` needs b ≤ 2^s and takes s + 1. Stand-ins `2^(s/3)`,
   `2^(s·h/6)` stay powers of 2 (within a factor 2^(h/6+1) of b^(h/6) for any b), so they cost constants, not new
   arguments, wherever only their size is used; where an identity `2·b·bandBlock s h = 2^(s·h/6)` is used it
   becomes two inequalities (§2). For P = 2, a = s and every old statement is recovered.
6. M5: 11/25 stays. The changed constants (factor 2 of Lemma 2.7, √12 only at p = 3) enter error terms that go to 0
   and thresholds; `finite_bounds` derives 11·M ≤ 25·observed from relative errors ≤ 1/10 for large b [J]; the
   compiler confirms it at leg 14. B grows.
7. Regenerated layer (Table D rows D1 to D6): its generated `.lean` files in the fork are edited by hand like any
   other; `prepare.py` is never rerun; the patch file records the edits.

## 2. The port table

`n5/port-table.tsv`: one row per consumer (74): position in import order, module, declaration, kind consumed,
replacement (N2 lemma or "size"), new statement needed, source lines, estimated lines (`n5/plan.py`: source lines
× a factor by replacement kind + 4 signature lines [J]). Total 2,510 estimated lines for 1,873 source lines. New
statements (not only restated): A5 `alphabet_gap` (2.6), `LowSieve`/`Sieve`/`SievePos` (2.3, 2.4), `IntegralCover`
(2.10), `LowStart`/`LowArithmetic` (2.7, 2.8 b c; for P = 2 the old q³ ∣ b proof stays in a case split),
`LowFourier` (2.9 with τ(P^e) = e + 1), A12 trio and `many_nice` split by target. The three rows not in N2 by name:
- `LowBand.band_index`, `span_bounds`, `root_cap` use `2·b·bandBlock s h = 2^(s·h/6)` exactly. Replacement:
  define `bandBlock` through `Nat.log 2 b` and use `b·bandBlock ≤ 2^(s·h/6) < 4·b·bandBlock` (size).
- `LowInit.inventory_start` takes `2^(s/3) ≤ b` and `1000(2T+10)² ≤ 2^(s/3)`: true with s = Nat.log 2 b (size); its
  divisibility use sits only in `low_failures` (Lemma 2.7).
- `SievePos.A_pos` argues by k mod 4 with witnesses `(2^k − 2)/5`, `2^(k/2)`: replacement for odd P is Lemma 2.4
  (|A_b| ≥ b^(L−2) > 0 for b ≡ 1 mod 4, b ≢ 1 mod 5, b ≥ 64), the 2^k case kept.

## 3. Legs, recompile sets and wall time (`n5/legs.tsv`, `n5/plan.out`)

Recompile set of a leg = its modules and everything downstream (so the tree compiles after each leg); seconds from
the audit's per-module times, which the fork reproduced (e.g. `AssembleCut` 101 s against 99 s).

| Leg | Modules | Est. lines | Recompile modules | Seconds |
|---|---|---|---|---|
| 1 (done: pilot) | `Joint.fractions`, SeparationPair, Diagonal, ClearDyadic | 74 | 289 | 1,744 |
| 2 | AuxVertical, AuxDistribution, AuxSlopes | 151 | 251 | 1,497 |
| 3 | AuxDense, AuxSelection, Sieve, Joint | 157 | 304 | 1,837 |
| 4 | TokenKernel, Bands, IntegralConclusion, IntegralCover, Compatibility | 170 | 285 | 1,720 |
| 5 | LowArithmetic | 244 | 239 | 1,508 |
| 6 | LowFourier, UpperSlopeDelta, UpperSlopePowers | 158 | 238 | 1,501 |
| 7 | MiddleSelected, PermAlphabet, MixingTheorem, LowMix | 224 | 192 | 1,223 |
| 8 | LowTransfer, LowStart, LowInit | 201 | 110 | 773 |
| 9 | LowSieve, LowExterior | 189 | 106 | 748 |
| 10 | LowHead (can join leg 9: 258 lines) | 69 | 64 | 420 |
| 11 | LowBand | 318 | 63 | 345 |
| 12 | LowHeadInit, LowComplete | 255 | 62 | 335 |
| 13 | Tariff, SparseAll, MiddleBand, UpperComplete | 155 | 82 | 549 |
| 14 | SievePos, Corollaries; the family switch; target theorems | 151 + family | all (498) | ≈ 3,400 |

Totals: 13 legs to go (12 if 9 and 10 merge), about 2,440 estimated lines; compile wall time about 14,200 s
(≈ 3.9 h) for legs 1 to 13 plus ≈ 3,400 s for leg 14, ≈ 4.9 h on eventeo in all, in batches of ≤ 10 minutes.
The 153 pass-through statements change only in leg 14 (type of `hf`, `he` → `P a hP he`): mechanical, ≈ 300
signature lines. Side by side (edit sets disjoint and neither downstream of the other): legs 2 with 4, 5, 6, 8, 9,
10, 11, 12; 3 with 5, 6; 4 with 5, 6. Compiles still share the one lock, so parallel legs save editing time only.
Correction to the brief's import order: the 39 regenerated modules come first in `order.txt`, so legs 2, 3, 5, 6
touch the regenerated layer early.

### 3.1 What the first target covers, and the later legs

Designed for: every admissible prime power b = P^a, P ∉ {3, 5}, b ≥ B (target statements in leg 14:
`every_large_base` and `many_nice` with `ppFamily` in place of `powTwoFamily`, 11·M ≤ 25·#nice). By N2 Lemma 2.1
that is p ≡ 9 (mod 20) with a odd; p ≡ 13, 17 with 4 ∤ a; p ≡ 7 with a ≡ 2 (mod 4); every 2^k of the old family;
all three bands, no √12. Later legs [J]: **p = 5** (b ≡ 0 mod 5, fourth band of Lemma 2.2): `legal_bands` gets a
fourth case and its 16 call sites (Table B row A9) a fourth branch, ≈ 300–450 lines, 2 legs, recompile from `Bands`
(285 modules, 1,720 s each). **p = 3** (a ≡ 2 mod 4): the p = 3 branch of Lemma 2.9 in `LowFourier` (bound
6·3^⌊(t−1)/2⌋, √12 in the constant), ≈ 150–250 lines, 1 leg, recompile ≈ 1,500 s; then drop `P ≠ 3`, `P ≠ 5`.

## 4. Pilot on the first leaf [C]

Fork: `~/research/nice1-port/tree` (copy of the audit's sources), own `build/`; `LEAN_PATH` = Mathlib packages, the
fork's build, then the audit's build (first match wins). Changes (statements quoted by name only):
- `Joint.fractions`: denominator condition `Nat.Coprime b u.2` in place of `u.2 % 2 = 1`; new interface lemma
  `Joint.family_primePow : b ∈ powTwoFamily → ∃ P s, P.Prime ∧ b = P ^ s`.
- `Joint.fraction_props`: hypothesis `hf` removed (the coprimality is now the definition); 14 call sites in 6
  modules edited (`fraction_props hf` → `fraction_props`).
- `SparseWork.reduced_mem`: `Nat.Coprime b d` in place of `Odd d`. `SparseWork.clear_dyadic`: q = P^i·d with P ∤ d
  (`Nat.exists_eq_pow_mul_and_not_dvd`), P^i ∣ b^a from P^i ≤ b^a; hypothesis unchanged, opened only through
  `family_primePow`.
- `Joint.rep_mem`: `Even b` removed (b is coprime to b − 1 for every b); 2 call sites edited.
- Compiles (each a call of its own, `port.sh`, under the lock, `nice -n 10`, `timeout` < 600 s): 1 (06:57–07:00):
  28 modules from `Joint` to `ClearDyadic`, all but `ClearDyadic` exit 0 (`Joint` 37 s, the others 5–12 s);
  2 (07:00–07:07): `ClearDyadic` 6 s exit 0, then 57 more modules exit 0; 3 to 5 (07:08–07:28): the remaining 143 + 81 + 62 modules, all exit 0, ending with `Audit` and `Corollaries`
  (7 s): with the changed definition the whole 2^k package, `every_large_base` included, still compiles. 289 modules,
  1,719 s; one failed process (the first `ClearDyadic`). Log: `n5/port.log`.
  New warnings: unused `he`/`hf` in `Diagonal.diagonal_subset`, `SeparationPair`, `BlockPairs`, `BridgeWeights`
  (now-unused hypotheses; removed in leg 14). The other warnings (`Particle*`, `WindowChoices`, `ManyStripEdges`)
  are the audit's own (e.g. `ParticleCopies` has one in the audit's log too).

## 5. The driver: `~/research/nice1-port/port.sh` (copy `n5/port.sh`, with `n5/stale.py`)

`bash port.sh MODULE…` or `bash port.sh --stale`: sorts into `order.txt` order; takes the lock (`flock -w 60`);
compiles one module at a time (`nice -n 10`, 12 GiB scope, `timeout` 560 s − elapsed; no new module after 420 s, so
a call ends within ten minutes); logs time, module, exit, wall seconds, warning count to `port.log`; treats a
`sorry` as failure; stops at the first failure and deletes that module's `.olean`. STALE enforcement: `stale.py`
marks a module valid if its olean is the audit's and its source and all imports are unchanged, or its olean is the
fork's, built from the current source (sha256 in `done/<m>.rec`) and not older than any import's; `STALE.txt` = all
others. Before each module `stale.py --check` refuses it if any transitive import is stale (it would be read from
the audit's build); after each module `STALE.txt` is rewritten.

## 6. Limits and slips

- Reading for (b) was of filtered lines, not every line of the 1,873; a 2-specific fact inside `decide`/`omega`
  with no matching text (`24 ≤ 2^5`) is not seen; the compiler finds those at leg 14 (P = 2 removed).
- Line estimates are factors on source lines [J]; LowFourier's eight D3 statements (218 lines) are not in the table.
- Slips: the brief's "at most eight compiles" was read as eight calls of the driver; five calls ran 290 Lean
  processes. The harness kept the background call's output (a few lines) under its own task folder in /tmp on
  ivory. My first `clear_dyadic` edit missed two primality facts (counted as attempt 1 under (d)).
