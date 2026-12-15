# AUDIT of `conj6x` (library `F6X`): independent rebuild and statement audit

Auditor: one agent, alone, 2026-12-15 (14:44–15:04 UTC by `date -u`). Brief: `LEANC/BRIEF-AUDIT.md` with the
director's substitutions for `conj6x`. I did not write this proof and changed nothing in it. Evidence:
`F6X/conj6x-audit/`.

## Verdict

**PASSED.** The mirror rebuilds from an empty build directory on a separate checkout, module by module, every exit
status 0, no `sorry`, no warning in any `F6X` file; `leanchecker` replays each of the six modules (exit 0);
`F6X.conj6_constructive_29`, `family_root_29`, `side_29 … side_35`, `cert_29 … cert_35` depend only on
`[propext, Classical.choice, Quot.sound]`. The statement is, structurally (kernel `Expr` equality), the statement of
the audited `F6A.conj6_constructive` with the literal 36 replaced by 29 and nothing else, about the same
`F6A.root`. It is **strictly stronger than `F6A.conj6_constructive`** (adds k = 29, 30, 31, 33, 34, 35), still
**weaker than the written theorem** (k ≥ 27: k = 27 is not covered) and, like F6A, it **does not prove** the
repository's `conj6` or `conj6constructive`. My own exact computation reproduces every certified count and shows the
count fails at k = 25, 26, 27; at k = 18, 19, 22, 23 the two new families give true digits of the cube, injective
and disjoint from everything else.

## Part 1: rebuild

**Sources.** `sha256sum -c F6X/conj6x.MIRROR.sha256` in the mirror: all 18 files OK. rsync of the mirror to
`eventeo:~/research/leanc/audit-conj6x/`; checkout hashes = mirror hashes (`conj6x-audit/eventeo-checkout.txt`), and
again after all runs (`eventeo-checkout-after.sha256`: unchanged; only my `Audit.lean` and a no-build log added).
I did not read or touch `eventeo:~/research/leanc/conj6x/` or `scratch-6x/`.

**Dependencies.** `.lake/packages` = a real directory of ten absolute symbolic links, `readlink -f` of each entry of
`~/research/leanc/conj6a/.lake/packages` (same layout as `audit-conj6a`, `audit-conj6r`). Every linked clone is at
its manifest revision with a clean tree (mathlib `fc4f59e5…`, batteries `b4b25a38…`, aesop, Qq, plausible,
LeanSearchClient, importGraph, proofwidgets, Cli). The pinned conjectures repository → `conj10/.lake/packages/
niceness-conjectures`, HEAD `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, clean; `Statements.lean 4cea6a1a…b08646`,
`Basic.lean eca15a04…883a32`, `Machine.lean a1657185…084af` = the reference copies in
`2026-11-external/dan-1130/` (the copies the F6A audit used). No `cache get`, no `update`; nothing downloaded (no
clone/fetch/update line in any log).

**`conj6a` (path dependency, not rebuilt, not edited).** `eventeo:~/research/leanc/conj6a` is at git `604cf0b`,
clean; sha256 of its 14 source/config files = the mirror `F6A/conj6a/` = what `F6A/conj6a/AUDIT.md` recorded
(`audit/mirror.sha256`): **no difference** (`conj6x-audit/conj6a-*.sha256`). `lake build --no-build F6A.Main`: up to
date (exit 0). (`--no-build F6A`, the root module `F6A.lean`, reports "needs to be rebuilt": its olean was never
built in that directory; nothing in `F6X` or `Check.lean` imports it, and my builds did not build it.) After all my
runs its oleans keep their 2026-12-14 timestamps; lake only "Replayed" F6A logs.

**What `build.sh` and `run.sh` do (read before running).** `build.sh`: (1) regenerates `F6X/Cert.lean` with
`tools/gen_cert.py` into `logs/` and compares with `cmp`; (2) `rm -rf .lake/build` (its own directory only) and
`lake build` of `F6X.Defs, Rows, Phase, Count, Cert, Main`, then `F6X`, one at a time; (3) `lake env lean
Check.lean`; (4) `lake env leanchecker <module>`, one module per process; (5) a raw grep and `tools/forbidden.py`
(same words outside comments). Every Lean step: waits while `MemAvailable − 3 GB < 8 GB` (30 s steps, at most 20
min), then `systemd-run --user --scope -p MemoryMax=(avail−3 GB) -p MemorySwapMax=0 nice -n 19 timeout 540
python3 -I tools/wrap.py <cmd>` (`wrap.py` prints wall time, peak RSS of the children, exit code). `run.sh` does one
such step in the foreground (`build` or `lean` mode), refusing to start below the 8 GB cap. Neither touches anything
outside its directory. I ran `nohup ./build.sh full` (PID 1141677, 14:46:49–14:56:15 UTC; `free -g` showed 13 GB
available) and my `Audit.lean` through `./run.sh audit lean Audit.lean`.

**Results** (`conj6x-audit/logs/full.log`; eventeo load 7–13 from other work):

| step | exit | wall s | peak RSS MiB |
|---|---|---|---|
| `gen_cert.py` → identical to `F6X/Cert.lean` (`cmp`) | 0 | – | – |
| `lake build F6X.Defs` | 0 | 30.2 | 6,563 |
| `lake build F6X.Rows` | 0 | 32.7 | 6,584 |
| `lake build F6X.Phase` | 0 | 66.6 | 6,640 |
| `lake build F6X.Count` | 0 | 44.2 | 6,568 |
| `lake build F6X.Cert` | 0 | 89.7 | 6,790 |
| `lake build F6X.Main` | 0 | 89.2 | 6,573 |
| `lake build F6X` | 0 | 71.0 | 6,539 |
| `lake env lean Check.lean` | 0 | 12.4 | 6,540 |
| `leanchecker F6X.Defs / Rows / Phase / Count / Cert / Main` | 0 each | 16.7 / 15.9 / 20.6 / 21.8 / 35.5 / 16.4 | ≤ 6,297 |
| `tools/forbidden.py` (0 hits outside comments) | 0 | – | – |
| `lake env lean Audit.lean` (mine, last version) | 0 | 17.3 | – |

Each module is "Built" (not replayed) in the log. No log line mentions `sorry`; the only warnings are F6A's
(deprecated `if_pos`/`if_neg`, unused names/simp args, module-system notices), replayed.

**Axioms** (`Check.lean` and my `Audit.lean`): `conj6_constructive_29`, `family_root_29`, `side_29`, `side_30`,
`side_31`, `side_33`, `side_34`, `side_35`, `cert_29`, `cert_30`, `cert_31`, `cert_33`, `cert_34`, `cert_35`,
`of_cert`, `count_X`, `GsetX_card`, `GsetX_sub`, `ph_Gset`, and my `audit_t29`, `audit_imp`, `audit_range`,
`audit_new`, `audit_family`, `audit_six`, `audit_w00`, `audit_w23`, `audit_wT1`: each
`[propext, Classical.choice, Quot.sound]`.

**Step 3, my grep over `F6X.lean`, `F6X/*.lean`, `Check.lean`, `lakefile.toml`** for `sorry admit axiom
native_decide unsafe implemented_by extern opaque partial noncomputable private notation macro syntax elab attribute
instance set_option local scoped export _root_ decide @[`. Hits:
- `F6X/Cert.lean:5,7`: the words `decide +kernel` and `native_decide` in the module docstring. **Harmless**: comment.
- `F6X/Cert.lean`: 150 tactic calls `decide +kernel` (25 lines per exponent, the `cstar_k` line holding three) and 12
  `decide` (`k12`, `h4`). **Harmless**: kernel evaluation of closed decidable propositions; proof term
  `of_decide_eq_true (Eq.refl true)`, no axiom added (the axiom lists above), unlike `native_decide`.
- `Check.lean:6–22`: `#print axioms`. **Harmless**.
- `lakefile.toml`: `autoImplicit = false` (stricter than the default). No `set_option` anywhere, no `instance`, no
  attribute, no notation, no `noncomputable`.
- Namespace: a kernel-side scan in `Audit.lean` lists every constant declared by an `F6X.*` module: **284 constants,
  none outside `F6X`** (nothing in `Niceness`, `F6A`, `Nat`, `Finset`).
- The package's statements equal the design skeleton's: diff of `F6X/*.lean` against
  `F6X/scratch-6x-snapshot/F6X/*.lean` removes exactly 11 lines `  sorry` (5 in `Rows`, 6 in `Phase`) and nothing
  else; all other diff lines are added proof lines.

## Part 2: statement audit

### The statement, as printed by Lean

```
F6X.conj6_constructive_29 : ∀ (k : ℕ), 29 ≤ k → ¬4 ∣ k →
  F6A.root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k)
F6X.family_root_29 : ∀ {b : ℕ}, b ∈ Niceness.powTwoFamily → 2 ^ 29 ≤ b →
  ∃ n ∈ Niceness.I b, 3 * b ≤ 4 * Niceness.distinctLetters b n
```

**In ordinary mathematics.** For every integer k ≥ 29 with 4 ∤ k, put b = 2ᵏ and n = n_k = `F6A.root k`, the
explicit block-reset root of the F6A package (a closed, computable expression in k; F6A's audit shows it equals the
written n_k for these k: the same function, unchanged here). Then (a) n < b^(⌊(b−2)/5⌋+1) and n² and n³ have b
base-b digits in total (`I b` is a filter of `range (b^rootBound)` with `len b x = (Nat.digits b x).length`), and
(b) the set of digit values occurring in the base-b expansions of n² and n³ (no leading zeros; `distinctLetters` =
card of the `toFinset` of the concatenated digit lists) has at least 3b/4 elements (`3·2ᵏ ≤ 4·D`, exact in ℕ).
The literal readings are as in `F6A/conj6a/AUDIT.md` §(ii) (same definitions, same pinned file); nothing
degenerate: b ≥ 2²⁹, natural subtraction does not occur in the statement.

### Check (1): token for token, and what it implies

Compiled in `conj6x-audit/Audit.lean` (output `conj6x-audit/logs/audit.log`):
- (1a) my transcription with bound 29 is **structurally equal** (`Expr ==`) to the type of `conj6_constructive_29`;
  (1b) the same transcription with 36 is structurally equal to the type of `F6A.conj6_constructive`;
  (1c) the type of `F6A.conj6_constructive` with every raw literal 36 replaced by 29 is structurally equal to the
  type of `F6X.conj6_constructive_29`; (1d) 36 occurs in F6A's type, 29 does not; 36 does not occur in F6X's.
  So the two statements differ in exactly the bound, nothing else (same `F6A.root`, same `Niceness.I`,
  `distinctLetters`, same `2 ^ k`).
- `audit_imp : auditStmt 29 → auditStmt 36` (it implies F6A's statement).
- `audit_range : (29 ≤ k ∧ ¬ 4 ∣ k) ↔ (29 ≤ k ∧ 2 ^ k ∈ Niceness.powTwoFamily)`: the hypotheses are exactly "b = 2ᵏ
  is a member of the repository's family ℬ and b ≥ 2²⁹".
- `audit_new : (29 ≤ k ∧ ¬ 4 ∣ k ∧ ¬ 36 ≤ k) ↔ k ∈ {29, 30, 31, 33, 34, 35}`; `audit_six`: the root property at each
  of these six, from the theorem alone; `audit_family`: every b ∈ ℬ with b ≥ 2²⁹ has b = 2ᵏ and `root k` works.
  So, with nothing else, the theorem gives the root property at exactly the admissible k ≥ 29 (k = 32 excluded by
  4 ∣ 32; in the proof k = 32 is closed by `omega` from `¬ 4 ∣ 32`).

**Classification.** Against `F6A.conj6_constructive`: **stronger** (implies it; adds six exponents). Against the
written theorem (k ≥ 27, same root): **weaker** by k = 27 only (the conclusion is the same where both apply).
Against the repository: `conj6` is not proved (only the ℬ-family form, as in F6A); `conj6constructive`: **not
comparable** exactly as in F6A's audit (no RAM program, no cost bound, not every b ∈ ℬ: k = 3 … 27 open in Lean);
its post-condition is now given for every b = 2ᵏ ∈ ℬ with k ≥ 29.

**Non-vacuity of the main statement.** Hypotheses hold at k = 29, 30, 31, 33, … (infinitely many). The conclusion
is not automatic for this root: at k = 18, 19, 22, 23 the same `F6A.root k` lies in I_b but has D/b = 0.258, 0.402,
0.257, 0.399 (< 3/4; my computation, check (4)); D ≤ b, so 3b ≤ 4D is satisfiable.

### Check (2): `F6X/Cert.lean`, the generator, the closed facts

- Regenerated on eventeo twice (by `build.sh` and by me: `python3 -I tools/gen_cert.py`): sha256
  `3f4bfbe1…7609fdbdb` = the mirror's file. **Identical.**
- The generator (54 lines, read in full): fixed text plus, per k ∈ {29, 30, 31, 33, 34, 35}, the number
  c = ⌊2^{k·t/5}⌋ (t = 1, 3, 2 for k ≡ 1, 2, 3 mod 4) by integer 5th root. It prints `cstar_eq` (a general lemma:
  `c ≤ 2ᵏ`, `c⁵ ≤ 2^{k·t}`, `2^{k·t} < (c+1)⁵` ⇒ `cstar k = c`, proved from `Nat.findGreatest_eq_iff`) and, per k,
  `cstar_k` (the three inequalities by `decide +kernel`), `side_k`, `big_k`, `head_k`, `t1_k`, `cnt_k`, `cert_k`.
  Its only computed input is c, and the kernel checks the three inequalities that pin c: a wrong c could not
  compile. c = 55, 262144, 5404, 97, 1383604, 16384 (equal to my own computation).
- **Every closed fact the kernel evaluates per exponent** (collected from the proof terms of `cert_k` and the
  auxiliary theorems they use, `of_decide_eq_true`/`decide` occurrences, deduplicated; printed in full for k = 29 in
  `logs/audit.log`), 29 per exponent: `c ≤ 2ᵏ`; `c⁵ ≤ 2^(k·tnum k)`; `2^(k·tnum k) < (c+1)⁵`; `12 ≤ k`; `¬ 4 ∣ k`;
  `Fpos: gam·2^(k − jj) < pp`; `s2: 2 ≤ ss`; `Vv: VV ≤ v0`; `vm: v0 + v2 + 2mm ≤ pp`; `oE: EE + 3 ≤ LL`;
  `cs: c + ss + 1 ≤ 2ᵏ`; the fifteen `Big` fields (`4 ∣ mm`, `0 ≤ e2`, `ss ≤ e0 + 30`, `ss ≤ e1 + 30`,
  `ss ≤ e2 + 66`, `mm(e0 + 12mm) + 24ss < pp`, `EE + 3mm < pp`, the band order `c2 … c8`, `car`); `HeadOK` with c
  substituted (the `if` on k mod 4 included); `0 ≤ bT1hi k`; `3·2ᵏ ≤ 4·boundX k`. (A 30th occurrence is omega's
  internal `{lowerBound := some 1, upperBound := some 0}.isImpossible = true` inside the general lemma `cstar_eq`.)
  **None mentions `cstar`, `Nat.choose` or `root`**, and none reaches them: the set of constants reachable from each
  fact and its decidability instance by unfolding definitions (429 constants) contains none of `F6A.cstar`,
  `F6A.root`, `Nat.choose`, `Nat.findGreatest`, `F6A.bet`, `F6A.TT`, at each of the six exponents.
- **What `Cert k` asserts, in words:** the exponent k satisfies F6A's side conditions under which the digit formulas
  and the length lemma hold (`Side k`, `HeadOK k`), F6A's numerical conditions under which the five old families are
  injective and pairwise disjoint and the phase bands are in order (`Big k`), the sign `0 ≤ bT1hi k` (no carry in
  family T00), and the count `4·boundX(k) ≥ 3·2ᵏ`, where boundX(k) = s·(2|rowsS| + 2|rowsC ∩ {r ≡ 1, 2 mod 4}| +
  |rowsC ∩ {r ≥ 1}|) − 3Λ + Σ_{r ∈ rows00}(hi00 − lo00) + Σ_{r ∈ rows23}(hi23 − lo23) is the number of distinct digit
  values the proof delivers (F6A's count with exact row numbers and its proved loss 3Λ at the middle-third cuts, plus
  the sizes of the two new families). `count_X` turns `Cert k` into 3·2ᵏ ≤ 4·|GsetX k|; `of_cert` into the root
  property.

### Check (3): my own exact computation (`conj6x-audit/aud_defs.py`, `aud_count.py` → `aud_count.out`, on eventeo)

Every definition re-typed from the Lean source (ℕ truncated subtraction, floor division, `Int.emod`, `toNat`,
`findGreatest` capped at 2ᵏ), not from the designer's scripts.

| k | Λ | Σ T00 | Σ T23 | boundX | boundX/b | Side, Big, HeadOK, t1 | 3b ≤ 4·boundX |
|---|---|---|---|---|---|---|---|
| 25 | 3,251,657 | 654,072 | 0 | 14,830,441 | 0.44198 | all true | **false** |
| 26 | 8,939,658 | 1,095,276 | 0 | 24,151,777 | 0.35989 | all true | **false** |
| 27 | 12,761,937 | 3,223,898 | 0 | 66,411,597 | 0.49480 | all true | **false** |
| 29 | 108,662 | 17,099,240 | 5,361,280 | 405,053,159 | **0.75447** | all true | true |
| 30 | 320,141 | 34,426,281 | 8,257,003 | 838,062,211 | **0.78051** | all true | true |
| 31 | 3,909,608 | 67,664,016 | 11,287,169 | 1,690,813,566 | **0.78735** | all true | true |
| 33 | 0 | 286,878,627 | 80,754,582 | 6,494,355,759 | **0.75604** | all true | true |
| 34 | 0 | 563,518,895 | 118,074,106 | 13,423,048,746 | **0.78132** | all true | true |
| 35 | 0 | 1,161,625,684 | 177,031,887 | 27,316,182,046 | **0.79501** | all true | true |

The six ratios are the expected ones; every piece equals the design's table (BLUEPRINT-F6X §0). At 25, 26, 27 every
other field of `Cert` holds and only the count fails, so the theorem's range is honest: the method cannot certify 27.
(NOTES.md's "0.7293·b" at k = 27 is the true size of the disjoint families, not `boundX 27` = 0.4948·b; the
blueprint states both; no conflict.)

### Check (4): true digits where they can be computed (`aud_digits.py` → `aud_digits_18_19.out`, `aud_digits_22_23.out`)

I built `F6A.root k` from my transcription of its definition, computed n², n³ exactly and read their base-2ᵏ digits.

| k | root ∈ I_b (len n² + len n³ = b, range cut) | positions T00 / T23 | predicted = true digit | T00, T23 injective | T00∩Gset, T23∩Gset, T00∩T23 | old 5 families predicted = true |
|---|---|---|---|---|---|---|
| 18 | yes (104,858 + 157,286 = 2¹⁸) | 1,215 / 1,308 | all | yes | 0, 0, 0 | all 29,430 |
| 19 | yes | 5,342 / 6,303 | all | yes | 0, 0, 0 | all 123,184 |
| 22 | yes | 38,445 / 38,445 | all | yes | 0, 0, 0 | all 657,060 |
| 23 | yes | 119,275 / 128,450 | all | yes | 0, 0, 0 | all 2,165,300 |

`Side`, `Big`, `HeadOK`, the sign hold at all four; |IT00|, |IT23| equal the closed sums `Σ (hi − lo)`; the new
families' values are digits of n³ at `posC k 0 i r`, `posC k 2 i r` (the positions of `F6A.dig_T0`, `dig_T2`).
**At k = 29 … 35 no true digit can be computed here** (n has ⌊(b+3)/5⌋ ≈ 1.1·10⁸ to 6.9·10⁹ digits of k bits; its
cube is gigabytes to tens of gigabytes). There the result rests on Lean alone: `F6A.dig_T0`, `dig_T2`, `dig_S*`,
`root_len`, `pos_lt` (proved for every k under `Side k`/`HeadOK k`, audited with F6A), the new counting lemmas, and
the kernel's evaluation of `Cert k`.

### Check (5): the eleven lemmas open in the design, and `ph_Gset`'s T1 case (statements only)

`Rows` (no hypothesis on k):
- `card_rowwise s R lo hi (h : ∀ r ∈ R, hi r ≤ s)`: the number of pairs (i, r) with r ∈ R, i < s and
  lo(r) ≤ i < hi(r) is Σ_{r ∈ R} (hi(r) − lo(r)) (truncated). Hypothesis satisfiable (it is applied with
  hi = min(ss, …)).
- `mem_IT00`: each (i, r) ∈ IT00 k has i < s, r ∈ rowsC k, r ≡ 0 (mod 4) and bT1hi < Φ_T0(i, r) < bS0lo, i.e. its
  third-0 phase lies strictly in the gap between F6A's bands 2 and 3.
- `mem_IT23`: each (i, r) ∈ IT23 k has i < s, r ∈ rowsC k, r ≡ 3 (mod 4), bS1hi + p < Φ_T2(i, r) and
  Φ_T2(i, r) + 3 < lowT1(1) + p.
- `card_IT00`, `card_IT23`: |IT00 k| = Σ_{r ∈ rows00}(hi00 − lo00), |IT23 k| = Σ_{r ∈ rows23}(hi23 − lo23).

`Phase` (hypotheses `Side k`, `Big k`, for T00 also `0 ≤ bT1hi k`):
- `ph_T00`: for (i, r) ∈ IT00 k the cube digit fT0 is (yT0 mod p) with no carry, and 3·fT0 ≡ Φ (mod p) for some
  Φ with bT1hi < Φ < bS0lo.
- `lowT1_le`: lowT1(k, 1) ≤ bT1hi(k) (the lowest odd-row middle-third phase is below its top).
- `injOn_T00`: fT0 is injective on IT00 k. `injOn_T23`: fT2 is injective on IT23 k.
- `ph_T23`: for (i, r) ∈ IT23 k, 3·fT2 ≡ Φ (mod p) for some Φ with bS1hi < Φ < lowT1(1) (the phase with its carry,
  one turn p down).
- `ph_Gset`: every v ∈ Gset k (F6A's five families) has 3v ≡ Φ (mod p) with Φ in one of three zones:
  [bS1lo, bS1hi] (band 1, the lower square half); [max(cutA, lowT1(1)), bT1hi] (odd rows of the middle third);
  [bS0lo, bS1lo + p) (bands 3–8). **T1 case:** a middle-third value on an odd row has phase (carry included) at
  least cutA (its selection) and at least lowT1(1) (new: from `F6A.phT1_pre`) and at most bT1hi; on an even row it
  lies in [cutBlo, cutBhi + 3] ⊂ zone 3 (by `band_order`).
These place T23 strictly between zones 1 and 2 and T00 strictly between zones 2 and 3, all inside one window of
length < p; with `disj_vals` (phases separated by less than p are distinct mod p) this gives `GsetX_card`.
**Non-vacuity at k = 29** (compiled in `Audit.lean`): `side_29`, `big_29`, `t1_29` give the k-hypotheses;
`audit_w00 : (0, 0) ∈ IT00 29`, `audit_w23 : (138488, 475) ∈ IT23 29`, `audit_wT1 : (0, 1) ∈ IT1 29` (odd row 1, so
fT1 29 (0, 1) ∈ Gset 29 falls in the T1 odd-row case), each by tactic proof and `decide +kernel`; the lemmas
specialised to k = 29 type-check with `side_29`, `big_29`, `t1_29` (printed in the log). Every hypothesis is
satisfiable and the sets are non-empty (by check (3)–(4) they have 10⁷–10⁹ elements at k = 29–35).

### Check (6): the package name in `lake-manifest.json`

The manifest differs from conj6a's only by the root `"name": "conj6x"` (was `conj6a`) and one added `path` entry
for `conj6a` (`dir ../conj6a`); every git entry (url, rev, inputRev) is identical. The root name only labels the
workspace; it matches `lakefile.toml` (`name = "conj6x"`). Lake used the manifest without complaint and without
rewriting it (sha256 `f2e6ed0d…` before and after every lake command); nothing was cloned or fetched; all ten
packages resolved to the pinned, clean revisions. **Harmless.**

## What I did not check
- I did not read the proofs line by line (Phase and Rows proofs skimmed; F6A's 4,500 lines not re-read); the
  kernel, `leanchecker` and the axiom lists are the evidence for them. `leanchecker` replayed the six `F6X` modules,
  not Mathlib or `F6A`.
- No true-digit comparison at k = 29–35 (above); no full-integer comparison of `root k` with the written n_k here
  (done in the F6A audit for k ≤ 19 and structurally to k = 420; the function is unchanged).
- The written proof for k = 27 and the poly(b) running time are outside this package.
- In `Audit.lean`, using the closed membership theorems (`(0,0) ∈ IT00 29`) as terms against an expected type makes
  Lean's elaborator unfold the Finset and hit `maxRecDepth` (reproduced with `sorry` proofs in
  `conj6x-audit/Diag-elaborator-limit.lean`); I therefore show non-vacuity with the witnesses and the specialised
  lemma types separately rather than one compiled conjunction. An elaborator limit of my file, not a property of the
  package.

Nothing of mine is left running on ivory or eventeo (checked with `ps` at the end; the Lean processes running on
eventeo belong to another agent); `keep-up.w51` and `~/research/xii6prime/` untouched.
