# F12S, round 4: what the 28 remaining fields need, and the blueprint for `c12_43L0`

Written 2026-12-20, 04:09–04:15 UTC (times from `date -u`), by one designer, alone. It changes no file of
`F12S/conj12s/`.

**Sources.**
- The `EXPERIMENTS.md` entries of the 28 fields.
- The contributed texts, scanned for the kind of argument each uses: every `PROOF.md` of `four-sixteenth`,
  `heavy-seven`, `smooth-interior`, `nine-dyadic`, `mixed-bridge`, `four-bridge`, `eight-bridge`, `three-dyadic`,
  `nine-bridge`, `ternary-ends`, `smooth-ends`, `seven-dyadic`, `smooth-bridge`, `spaced-lifts` and `two-lifts`.
- `PUSH24/XII16/PROOF.md` §§3–6: Propositions 6 and 7, Lemma 8, Theorem B′, Theorem L and its proof.

**The compiled sketch.** `F12S/sketch/C43.lean` (148 lines, sha256 `4851d3c8…`) compiled with exit 0 on eventeo in
`~/research/f12s-design/`, under the lock, against `~/research/f12s-c55a/build`. It holds the first blueprint's
lemmas, 18 of them with `sorry`. **`c12_43L0_holds` is assembled from them, with exactly the field's type.**

## Part 1. The 28 fields

**Legend.**
- **DO NOW:** a few hours, two to four provers; the needed engines exist.
- **LATER:** needs a layer that does not exist in Lean. Two such layers recur:
  - **(F)** the projection framework of XII15 (Lemmas A–H: exponential sums of the labels, Fejér/tent kernels,
    the address/arc tests) as Lean theorems with explicit constants;
  - **(I)** certified interval evaluation of the ledgers. These contain sin, π and sinc sums with explicit tails.
    Mathlib has bounds for π and sin, but no interval tactic that would evaluate hundreds to tens of thousands of
    such rows.
- **NEVER IN THE KERNEL:** the field rests on a computation of 10⁵ digits/rows or more. A Lean term listing such
  a certificate, even checked by a proved checker under `decide`, is not realistic. What is trusted instead is
  named in the table.

Several of these fields also have a written part that could go to LATER; the judgment is for the field as used in
the chain.

| # | field | what it is | judgment |
|---|---|---|---|
| 1 | `c12_43L0` | **pure mathematics**, no computation and no transcendental constant (XII16 §§3–6: walls, Lemma 8, Theorem B′, Steps 0–5). Engines exist: Wall.lean `criterion`, `pair_raw`; `placed`, `nonzero`, `zero`; `scaled`, `zero_half`, `placed_half`, `placed_both` (q = 1) | **DO NOW** (§2) |
| 2 | `c12_55f` | (4; 2; 16) at 9·10¹². A zero-mode test whose cost (7,289) and zero mode (120,750) are sinc sums, plus C12.47's sweep (`Sweep.lean`, 59 lines, auxiliary) and its §4.1 finite interval table (small, kernel-sized) | LATER (F, I) |
| 3 | `c12_55s` | 7·2^i, i ≥ 41, the pair statement. Seven projection rows with margins against sinc-sum costs (`divisor-ranks` §5.3, `heavy-seven`; `Seven.lean` auxiliary) | LATER (F, I) |
| 4 | `c12_45` | 2^i·3^j ≥ 10¹⁶. XII15 projection estimates (19 sinc, 13 π in the text) plus a finite table (§4.2); `Local.lean` auxiliary | LATER (F, I) |
| 5 | `c12_39` | 9·2^i, i ≥ 58. Reflections plus "the table of rational approximations" (§3, small) plus sinc positivity (§4.3); `Half.lean`, `Local.lean` auxiliary | LATER (F, I) |
| 6 | `c12_62` | units from 10⁹; ledger of 354 phase cases (Fejér/sinc) | LATER (F, I) |
| 7 | `c12_63i` | classification from 10⁹; 19,720 bridge combinations and a 2,826-triple grid | LATER (F, I) |
| 8 | `c12_64` | unit list; 865 phase cases | LATER (F, I) |
| 9 | `c12_65a` | small squares. One tent/Fejér margin (0.0019589), plus square labels and XII15 Lemmas A, B | LATER (F, I) |
| 10 | `c12_67` | phase box; 2,666 triples | LATER (F, I) |
| 11 | `c12_68` | box descent; 43,456 inputs, origin cost with sinc² | LATER (F, I) |
| 12 | `c12_69` | 199 analytic margins plus an exact certificate of 6,416 cases. The certificate alone is kernel-sized (integers ≤ about 10²⁷; a proved checker under `decide` is realistic), but the margins need F and I | LATER (F, I) |
| 13 | `c12_32` | 4P; written, Fourier masses on XII5 Lemmas 3–8 and pr34 (C12.29) | LATER (F, I; plus XII5's classification) |
| 14 | `c12_34` | 8P; written, Fourier; rests on pr36, pr38, XII5, XII14, XII2, XII8 | LATER (F, I) |
| 15 | `c12_65b` | rational shifts; certificate of 6.8·10⁷ rows (4.7·10⁹ bits) | NEVER IN THE KERNEL. Trusted: the certificate, run by the contributor and re-implemented and run by referee A of pr94 |
| 16 | `c12_1` | exact search, 10⁵ bases | NEVER. Trusted: two programs (C12.1, C12.7) |
| 17 | `c12_9` | exact search, 7.2·10⁵ bases | NEVER. Trusted: one program; 5,309 bases re-run by a second (C12.27) |
| 18 | `c12_44` | exact search, 1.2·10⁷ bases (cluster) | NEVER. Trusted: one run, merged and checksummed; 355 bases re-run by a different program |
| 19 | `c12_15E` | 1.36·10⁸ collision witnesses below 6.5·10⁸, plus an analytic part above | NEVER (the analytic part LATER F, I). Trusted: `wit.c`/`wver.c`/`merge.py` run |
| 20 | `c12_16` | 3P. Range A, the bridge (2.4·10⁷ digits), X and X₂, plus written Theorems R, D, C | NEVER (the written part LATER). Trusted: range A and the bridge, each run twice in full by independent programs (C12.72's "weakest inputs") |
| 21 | `c12_13` | 9P. Bridge 4·10⁵ digits, X 1.5·10⁵ digits, plus written Theorems A–D | NEVER (the written part LATER). Trusted: the bridge run and re-run in full |
| 22 | `c12_37` | 2^e; e = 24–29 exhaustive (about 10⁹ digits), which is the whole gap part; e ≥ 30 written | NEVER (e ≥ 30 LATER). Trusted: exhaustive runs by the contributor and our own program |
| 23 | `c12_41` | 3·2^i; 23 ≤ i ≤ 57 by 6.5·10⁵ certified ends; i ≥ 58 written | NEVER. Trusted: certifier run by two referees' programs |
| 24 | `c12_58` | 7·2^i, 22 ≤ i ≤ 43; 8.6·10⁵ certified ends | NEVER. Trusted: full re-run by referee A's own certifier |
| 25 | `c12_35` | 3^e; e = 16–18 exhaustive (up to 6·10⁸ windows); e ≥ 19 written | NEVER (e ≥ 19 LATER). Trusted: re-runs by independent programs |
| 26 | `c12_40` | 9·2^i, 21 ≤ i ≤ 57; 2.7·10⁶ digits disposed of | NEVER. Trusted: re-run at all 37 exponents |
| 27 | `c12_38` | 4·3^j; j = 14–18 end enumeration (m up to 1.5·10⁹); j ≥ 19 written with a 110-pair / 176-residue table (kernel-sized, already a Lean bit set) | NEVER for j = 14–18, which the gap needs; j ≥ 19 LATER (F, I) |
| 28 | `c12_46` | 2^i·3^j, i, j ≥ 3, below 10¹⁶; 2.3·10⁸ digits | NEVER. Trusted: full re-run |

**Counts.**
- **DO NOW: 1** (`c12_43L0`).
- **LATER: 13** (`c12_55f`, `c12_55s`, `c12_45`, `c12_39`, `c12_62`, `c12_63i`, `c12_64`, `c12_65a`, `c12_67`,
  `c12_68`, `c12_69`, `c12_32`, `c12_34`).
- **NEVER IN THE KERNEL: 14** (`c12_65b`, `c12_1`, `c12_9`, `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_37`,
  `c12_41`, `c12_58`, `c12_35`, `c12_40`, `c12_38`, `c12_46`).

**The coordinator's candidates, rejected for DO NOW:**
- **`c12_55f`:** the only contributed Lean is `Sweep.lean` (the sweep's integer steps). The class bound rests on a
  zero-mode test whose cost is a sinc sum, which needs layers F and I.
- **`c12_55s`:** seven ledger rows of margins against sinc-sum costs; `Seven.lean` proves only local identities.
- **`c12_45`** and **`c12_39`:** both written proofs run on XII15's projection estimates (sinc and π throughout);
  their Lean files are auxiliary.
- **`c12_38`:** the j ≥ 19 table is kernel-sized, but j ≥ 19 also needs the projection ledger. The part the gap
  needs, j = 14–18, is an end enumeration over up to 1.5·10⁹ digits.

**What this means.**
- With `c12_43L0` discharged, a Lean proof of conjecture 12 would rest on 27 named results:
  - 13 that are written mathematics which could enter Lean only after two foundational layers (F, I) exist;
  - 14 that contain computations a kernel cannot replay.
- The layers are the decisive investment. F is roughly XII15's Lemmas A–H with their Fourier analysis. I is a
  certified interval evaluator for sinc and π sums.
- I cannot estimate F honestly beyond "several days of legs, and unknown". The XII15 text is about 16,800 words.

## Part 2. Blueprint: `c12_43L0` (XII16 Theorem L₀ with Proposition L′)

### 2.0 Misfit check: none that blocks; one deviation of route, stated

**The recorded proof** (XII16 §6) applies Theorem B′ at the bar m/10. It uses XII16's constants r₀ = 4|τ| + 1,
N_min = 2(4|τ| + 2)², and the (E) bound J ≤ B, K ≤ B + 6.

**The package's engines are sharper but different.** They are Lumen's, with the multiplier chosen after dividing
out g:
- type I: c = 4u + 1 with u = |τ|/g, and H = N₀ ≥ 2(c + 2)²;
- type H: c = 2u + 1;
- the end bound goes through the window 49m/500 (`not_long_of_window`), not through m/10 with "+6".

**So the discharge re-derives Theorem L₀ with the engines' constants.** The field's conclusion is the *table*,
which does not mention the constants. It follows provided every exclusion in Steps 1–5 holds with the engines'
constants. I checked each line:
- **Step 1/2(a) in the heavy family (S ≥ 110).** The engine threshold is max(2(4u+3)² − 1, 3000(4u+1)Q/(g·44.45)),
  per class: 450, 242, 722, 722, 1,922, 2,450, 450, 1,458. Proposition L′'s H** (and its unchanged rows) are
  962, 577, 2,177, 2,177, 11,201, 16,641, 2,688, 10,560. **Every engine threshold is below the table's bound**, so
  the table's H ≤ H** follows.
- **Step 2(b) (S ≤ 10).** With m ≥ 1.02·10¹⁰, H/p₁ ≥ √H > 31,900, far above every threshold at σ ≥ 12 (at most
  about 7,200). So H is prime, as recorded.
- **Steps 4–5 (D = 1, D = h, D = 3^{f−2}).** The engine widths are m/16, m/14, m/18, m/15, m/21, m/45, m/16, m/24
  and W/4 or W/2 against .882·W. Each is below 49m/500 = .098m with room.

**One thing the engines do not yet provide:**
- `scaled` and `zero_half` fix q = 1. Steps 4–5 use type H walls with Q = 3, the class (9; 3; 27).
- B′(iv) needs centres modulo N₀/4 (A odd) or modulo N₀ for type H (A even) when u ≡ 2 (mod 4). Lemma 8(c) is not
  in Lean.

Both are small extensions of existing code, listed below. **No case cites a computation**; XII16 says "No
computation is made here", and its tests (`t6_table.py`) are not part of the proof.

### 2.1 Contributed Lean

**Nothing new to copy.** Everything is already in the package: `Wall.lean` (`criterion`, `pair_raw`, `parity`,
`left`, `right`, `drift`, `scale`, `even_far`, `even_halfTerm`), `Scaled.lean` (`scale_choice`, `scaled`),
`Integral.lean` (`nonzero`, `zero`, `adjacent`, `center`, `placed`), and `F12S/C57/Engines.lean` (`zero_half`,
`center_half`, `placed_half`, `placed_both`).

**Two engines to write:**
- **`scaled_q`:** `scaled` at f = 1 with q. It is a copy of `scaled`, passing q to `criterion` and `even_halfTerm`.
  The scaling residue becomes t·q·D (XII16 Proposition 6, type H: ω′ = τqD mod N).
- **`zero_half_q`:** `zero_half` with q; the centre shift is 2qD.

### 2.2 Lemmas (exact statements in `C43.lean`)

| # | lemma | content | source | est. lines |
|---|---|---|---|---|
| E1 | `scaled_q` | type H wall, ω′ ≠ 0, general odd q·D | XII16 Prop. 6 (H); copy of `scaled` | 60–90 |
| E2 | `zero_half_q` | type H wall, ω′ = 0, general q | Prop. 6 (H), ω′ = 0; copy of `zero_half` | 30–50 |
| X1 | `excl_I` | B′(i): `placed` (q = Q, G = g, B = gA, t = ±u, c = 4u + 1) then `not_long_of_window` | Thm B′(i) | 40–70 |
| X2 | `excl_H` | B′(iii): centre by `center_half`, E1 or E2, Prop. 7 window | Thm B′(iii), Lemma 8(b) | 80–120 |
| X3 | `excl_both` | B′(ii): D-general version of `placed_both` with q | Thm B′(ii), Lemma 8(a) | 100–150 |
| X4 | `excl_IV_odd` | B′(iv) A odd: centres one class mod N₁ = N₀/4 (new centre lemma), `nonzero`/`zero`, window N₁ + λ | Lemma 8(c), Thm B′(iv) | 80–120 |
| X5 | `excl_IV_even` | B′(iv) A even: type H walls one class of s mod N₀, E1/E2 | Lemma 8(c), Thm B′(iv) | 80–120 |
| S1 | `steps12` | Steps 1, 2(a), 2(b) for one class, with S = `piPart`, H = m/S: (S ≤ 10 ∧ H prime) ∨ (S ≥ 110 ∧ H ≤ hb) | §6 Steps 1–2 | 150–250 |
| C1 | `c391` | (3; 1; 9): S = 3 → 3P; heavy: H > 1 excluded by X2 with D = p₁ → 3·2^e | Steps 3, 5 | 60–90 |
| C2 | `c418` | (4; 1; 8): S ∈ {4, 8} → 4P, 8P; heavy: A odd X4 (D = 1), A even and H > 1 X5 (D = p₁) → 2^e | Steps 3, 5 | 80–120 |
| C3 | `c4116` | (4; 1; 16): v₂(m) = 2 (`four16_odd`) → S = 4 → 4P; no heavy case | Steps 0, 3 | 30–50 |
| C4 | `c4216` | (4; 2; 16): S ∈ {4, 8} → 4P, 8P; heavy: H ≤ 2,177 from S1 | Steps 3, 2(a) | 40–60 |
| C5 | `c7` | (7; 1; 49): odd m → X3 (D = 1) excludes; even, heavy: H > 1 excluded by X2 (D = p₁) → 7·2^e | Steps 4, 5 | 60–90 |
| C6 | `c8` | (8; 1; 64): X3 with D = 1 → False | Step 4 | 30–50 |
| C7 | `c9odd` | (9; 1; 27), (9; 3; 27): v₃ = 2, odd m → X3; heavy: f = 2, H > 1 → X2 (D = p₁) → 9·2^e; f ≥ 3 → X2 with D = 3^{f−2} → W ≤ 2,688 | Steps 4, 5 | 100–150 |
| C8 | `c9154` | (9; 1; 54): 4 ∣ m → X4/X5 with D = 3^{f−2} → W ≤ 10,560; odd m → S1 | Step 5 | 80–120 |
| C9 | `c9227` | (9; 2; 27): S = 9 → 9P; heavy → S1, written in the form 2^e·3^f·H | Steps 3, 2(a) | 60–90 |
| C10 | `c9254` | (9; 2; 54): 9P; heavy as C8 (A odd since gcd(2, A) = 1) | Steps 3, 5 | 60–90 |
| F | `c12_43L0_holds` | dispatch over the eleven, to the `TabL` disjuncts | — | **proved in the sketch** |

**Totals.** 18 open lemmas, about 1,250–1,900 lines. The engines E1–E2 and X1–X5 come to about 470–720 of them;
the rest is case analysis.

**Data tests before proofs** (`ProbeC43.lean`): `TabL`'s per-class conclusions can be `#guard`ed at small m against
the twins `jEnd`/`kEnd` of `Probe.lean`. Below 1.02·10¹⁰ the theorem need not hold, so these test the definitions
and the dispatch, not the bounds. The engine lemmas E1, E2 and X1–X5 can be tested on small m like `ProbeC57`
(equal labels inside the window).

### 2.3 Legs (new files `F12S/C43/*.lean`; nothing audited edited)

- **Leg 0** (skeleton, 15 min): split `C43.lean` into `Engines.lean` (E1, E2), `Excl.lean` (X1–X5),
  `Steps.lean` (S1, C1–C10) and `Final.lean`. Compile with `sorry`; add `ProbeC43.lean`.
- **From the skeleton, four legs in parallel**, with disjoint files:
  - Leg 1: E1, E2, X2, X5 (type H).
  - Leg 2: X1, X3, X4 (type I and both).
  - Leg 3: S1, C1–C5.
  - Leg 4: C6–C10.

  Legs 3 and 4 use the X lemmas by statement.
- **Leg 5:** `Final.lean`, `Remaining6.lean` (drops `c12_43L0`), and the axiom prints.
- **Kill criteria.**
  - If an engine resists (most likely X4, the new centre lemma), the class lemmas that need it (C2's heavy case,
    C8, C10) are reported with the exact open lemma. The others stand.
  - If a numeric line fails with the engine constants, report the class and the line. The design's margins are
    at least a factor of 2 on every threshold (smallest ratio of table bound to engine threshold: 962/450 = 2.1 at
    (3; 1; 9), then 577/242 = 2.4 at (4; 1; 8)). In that case the fallback is to state the failing exclusion with
    XII16's own constants, from the written Proposition 6, as a one-lemma hypothesis.
  - Field statements never change.

### 2.4 Audit focus

1. **That the route is a re-derivation.** XII16 §6's steps, with the engine constants in place of r₀ and N_min,
   and the bar through `not_long_of_window` (49m/500). Every engine threshold must lie below the table bound of
   its class (§2.0 list).
2. **`piPart`** against "S = the largest divisor of m composed of primes of Π, Π = primes of 2τ" for each of the
   eleven classes: {2, 3} for g = 3, 9; {2} for g = 4, 8; {2, 7} for g = 7.
3. **`scaled_q` and `zero_half_q` against Proposition 6, type H:** ω′ = τ·q·D, positions (s ∓ r′qD)/2,
   (s ∓ 3r′qD)/2.
4. **X4 and X5 against Lemma 8(c):** the classes mod N₀/4 (A odd) and mod N₀ (A even, Q·D odd), u ≡ 2 (mod 4).
5. **The dispatch**: proved, but check that `c8` really yields `False` (no shape), and that the (9; 1; 27) and
   (9; 3; 27) rows share one lemma.

## Part 3. What I would write next if resumed

There is no second DO NOW field. The next useful designs are:
- **(a)** the layer **I**: a certified interval evaluator for the ledger shape "Σ sinc² + tails ≤ margin". It
  would be validated first on the smallest ledger, `c12_62` (354 cases), as a kernel-checked certificate. Its
  design would say whether `decide` over rationals is enough or a proof-producing tactic is needed.
- **(b)** the layer **F**, scoped: the statements of XII15 Lemmas A–H that the LATER fields actually cite, as Lean
  hypotheses. Each LATER field then gets its next level, as `c12_55` did, with the layer as the only open
  dependency.
- **(c)** For the NEVER group: a page for the user stating, per field, the computation, its size, its runs and
  re-runs, and the trusted program hashes, so that the residual trust is explicit and complete.

## Rule log

- Every compile ran on eventeo under the shared lock at `nice -n 15`, one process at a time.
- Nothing ran on ivory beyond reading, writing and greps.
- Nothing was written under `/tmp`; `keep-up.*` was not touched, and nothing of mine is left running.
