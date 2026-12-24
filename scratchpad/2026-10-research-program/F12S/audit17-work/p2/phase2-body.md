## State and next step (phase 2)

(2026-12-24 11:11 UTC) **Phase 2 finished. Verdict: VERIFIED WITH RESERVATIONS (R1 to R4).** Rebuild from empty: 90 of 90 exit 0;
my Expr comparison, axioms and a second kernel all pass. Next step (the director's): the integration decision,
with K1 recorded as a primed statement. Nothing of mine runs on eventeo or ivory; my hold file is removed.

**Verdict: VERIFIED WITH RESERVATIONS.** What is verified: the stand-alone theorem
`F12S.R12.c12_39_R12 : Field39` (no nice two-run number in base 9·2^i + 1 for i ≥ 58). It is a Lean proof of that
one hypothesis from its written proof (nine-dyadic). It is **not integrated** into `F12S/conj12s/`, and it is
**not a Lean proof of conjecture 12**. Its checks:
- its type is the constant `Field39`, whose body is Expr-equal (alpha and strict) to the type of the package's
  field `Remaining11.c12_39`;
- its axioms are exactly `[propext, Classical.choice, Quot.sound]`, from my own rebuild from empty;
- a second kernel (nanoda) accepted its closure.

Reservations:
- **R1. One frozen statement is false and is not proved.**
  - K1 `count2` is false at P = 1. Its negation is proved (`k1_count2_false`), and so is the primed
    `count2'`, which adds `0 ≤ Bq`.
  - `count_end` uses `count2'`. Every other frozen statement is proved exactly as frozen.
  - The defect is the freeze's, and my phase-1 audit missed it (§1).
- **R2. Raised limits.** 12 `set_option` lines, not the seven the builders' notes name (§4). All are resource
  limits; none weakens checking.
- **R3. Routes.** Several legs take routes other than the text's (§5). Each is inside a proof whose statement is
  frozen and kernel-checked twice, so none changes what is proved. They belong in the integration notes.
- **R4. Sampled reading.** As in rounds 10 and 11, the proof bodies were sampled, not read line by line. The
  earlier rounds' compiled modules come from their audited from-empty trees, not rebuilt here.

Evidence in `F12S/audit17-work/p2/`:
- sources and order: `ivory-src.sha256`, `extra-src.sha256`, `order.py`, `order.txt`, `order-all.txt`;
- drivers and build logs: `batch.sh`, `batch2.sh`, `run.log`, `driver.log`, `modtable.md`;
- statement comparison: `txtcmp.py`/`.out`, `gen_aud12.py`, `AuditR12.lean`/`.log`, `AuditR12b`, `AuditR12c`;
- greps: `set_option.txt`, `forbidden.txt`, `meta.txt`;
- second kernel: `cmp.sh`, `export.log`, `nanoda.log`, `r12.nanoda.json`.

## (a) The rebuild from empty

- **Tree.** eventeo `~/research/f12s-r12-audit/`, created 10:40 UTC with empty `src/`, `build/` and `logs/`.
  - Toolchain `leanprover/lean4:v4.36.0`.
  - Hold file `~/research/keep-up.f12s-r12-audit` from 10:40 to 11:11 UTC.
  - Nothing written in `f12s-r6` or in any other tree.
- **Sources.**
  - The 89 `R12*.lean` of ivory `F12S/r12-work/src/`, 11,532 lines, were hashed on ivory and copied:
    `sha256sum -c` gives 89 OK.
  - The shared `~/research/f12s-r6/src/` has exactly 89 `R12*` files, all with the same hashes.
  - `R12Defs`, `R12Half` and `R12Local` are byte-identical to the sketch.
  - The package's `LayerSin.lean` (sha256 `6dc6ae9b…`) is equal on ivory `conj12s/R9/`, in the shared build and
    in the round-9 audit tree. I compiled it from source, because no audited tree on my path contains it.
  - The driver checked each file's hash again immediately before compiling it.
- **Earlier rounds, taken not rebuilt.** `LEAN_PATH` is, in this order:
  - the round-8 auditor's `leanpath.txt` (Mathlib, the conjectures' author's package);
  - `f12s-r8-audit/build` (`DONE`: status 0);
  - `f12s-r10-audit/build`: its 53 R10 sources equal the shared build's;
  - `f12s-r11-audit/build`: `R11Defs`, `R11Y1Cert`, `R11M1Seg7`, `R11M1Quad` and `R11M2Cross` have exactly the
    sha256 the round-12 builders compiled against (`4063bf93…`, `517bd55d…`, `25223af5…`, `b8122097…`,
    `1560df0b…`);
  - then my `build/`.
- **No foreign round-12 file.** No `R12*` file and no `LayerSin` exists in any `LEAN_PATH` directory except my
  `build/` (`find` over all of them). So every `import R12…` and `import LayerSin` resolved to my own olean.
- **Compiles.** 90 modules in topological order (my `order.py`; the graph is acyclic), one lock acquisition per
  module (`flock ~/research/pr-lean.lock`, `timeout 900`, nice 10, as `compile.sh` does), 10:40:53 to 10:54:22
  UTC.
  - **90 of 90 exit 0.** Total wall 804.2 s; 2.7–39.1 s per module; peak 1,861–6,887 MB.
  - Available memory before each compile was ≥ 14,875 MB.
  - No log contains "error" or "declaration uses `sorry`".
  - The warnings are linter and deprecation warnings only (unused bindings, `if_pos`/`if_neg` deprecated,
    unused tactics).
- **My audit modules.** `AuditR12`, `AuditR12b` and `AuditR12c` were hashed separately (`audit-src.sha256`) and
  compiled after the chain, 11:06–11:08 UTC, each exit 0 (4.4–5.8 s).
  - `AuditR12` carries 36 deliberate `sorry`: the restated sketch statements, in `F12S.R12.Aud`, used only for
    comparison.
  - It is not imported by any round-12 module.

The per-module table (from `run.log`):

| # | module | exit | start (UTC) | wall s | peak MB |
|---|---|---|---|---|---|
| 1 | `LayerSin` | 0 | 10:40:53 | 16.8 | 6605 |
| 2 | `R12Defs` | 0 | 10:41:10 | 18.6 | 6588 |
| 3 | `R12G3Quad` | 0 | 10:41:28 | 6.7 | 6577 |
| 4 | `R12C0Cube` | 0 | 10:41:35 | 6.0 | 6606 |
| 5 | `R12C1Cert` | 0 | 10:41:41 | 6.0 | 6580 |
| 6 | `R12R1Int` | 0 | 10:41:47 | 13.0 | 6667 |
| 7 | `R12C4Even` | 0 | 10:42:00 | 23.3 | 6722 |
| 8 | `R12C4bGrid` | 0 | 10:42:24 | 8.2 | 6588 |
| 9 | `R12C5Odd` | 0 | 10:42:32 | 15.0 | 6666 |
| 10 | `R12N1aCore` | 0 | 10:42:47 | 11.0 | 6622 |
| 11 | `R12N1aTabA` | 0 | 10:42:58 | 5.9 | 6559 |
| 12 | `R12N1aTabB` | 0 | 10:43:04 | 6.6 | 6583 |
| 13 | `R12N1aSin` | 0 | 10:43:11 | 4.6 | 6551 |
| 14 | `R12C6Five` | 0 | 10:43:15 | 39.1 | 6753 |
| 15 | `R12Half` | 0 | 10:43:54 | 2.7 | 1861 |
| 16 | `R12R2Half` | 0 | 10:43:57 | 8.4 | 6614 |
| 17 | `R12N1bCore` | 0 | 10:44:05 | 5.4 | 6656 |
| 18 | `R12N1bTab1` | 0 | 10:44:11 | 9.4 | 6758 |
| 19 | `R12N1bTab9` | 0 | 10:44:20 | 9.2 | 6757 |
| 20 | `R12N1bTab8a` | 0 | 10:44:30 | 17.9 | 6767 |
| 21 | `R12N1bTab8b` | 0 | 10:44:48 | 12.6 | 6675 |
| 22 | `R12N1bTab` | 0 | 10:45:00 | 5.2 | 6578 |
| 23 | `R12C7Pairs` | 0 | 10:45:06 | 7.6 | 6627 |
| 24 | `R12G1Seg` | 0 | 10:45:13 | 4.6 | 6550 |
| 25 | `R12CheckL1` | 0 | 10:45:18 | 4.3 | 6529 |
| 26 | `R12CheckL10` | 0 | 10:45:22 | 4.4 | 6546 |
| 27 | `R12CheckL11` | 0 | 10:45:27 | 4.3 | 6543 |
| 28 | `R12CheckL12` | 0 | 10:45:31 | 4.3 | 6533 |
| 29 | `R12CheckL13` | 0 | 10:45:36 | 4.3 | 6531 |
| 30 | `R12CheckL14` | 0 | 10:45:40 | 4.3 | 6553 |
| 31 | `R12CheckL15` | 0 | 10:45:44 | 4.3 | 6556 |
| 32 | `R12K1Count` | 0 | 10:45:49 | 6.5 | 6577 |
| 33 | `R12CheckL16` | 0 | 10:45:55 | 4.4 | 6532 |
| 34 | `R12K2Quad` | 0 | 10:46:00 | 23.5 | 6640 |
| 35 | `R12CheckL17` | 0 | 10:46:23 | 4.3 | 6541 |
| 36 | `R12K3Mass` | 0 | 10:46:28 | 9.6 | 6633 |
| 37 | `R12CheckL18` | 0 | 10:46:37 | 4.4 | 6533 |
| 38 | `R12K4Sep` | 0 | 10:46:42 | 7.5 | 6596 |
| 39 | `R12CheckL19` | 0 | 10:46:49 | 4.3 | 6530 |
| 40 | `R12CheckL2` | 0 | 10:46:54 | 4.4 | 6540 |
| 41 | `R12K5aScal` | 0 | 10:46:58 | 36.4 | 6756 |
| 42 | `R12K5aLem` | 0 | 10:47:35 | 14.2 | 6706 |
| 43 | `R12K5aSetup` | 0 | 10:47:49 | 32.9 | 6673 |
| 44 | `R12CheckL20` | 0 | 10:48:22 | 4.5 | 6536 |
| 45 | `R12K5End` | 0 | 10:48:26 | 10.8 | 6619 |
| 46 | `R12CheckL21` | 0 | 10:48:37 | 4.4 | 6548 |
| 47 | `R12V1Shape` | 0 | 10:48:42 | 27.1 | 6622 |
| 48 | `R12CheckL22` | 0 | 10:49:09 | 4.3 | 6530 |
| 49 | `R12V3Lem` | 0 | 10:49:13 | 17.9 | 6836 |
| 50 | `R12V2Per` | 0 | 10:49:31 | 8.9 | 6786 |
| 51 | `R12V2T58p` | 0 | 10:49:40 | 8.7 | 6744 |
| 52 | `R12V2T58n` | 0 | 10:49:49 | 8.7 | 6741 |
| 53 | `R12V2T59p` | 0 | 10:49:57 | 8.6 | 6746 |
| 54 | `R12V2T59n` | 0 | 10:50:06 | 8.6 | 6739 |
| 55 | `R12V2T60p` | 0 | 10:50:15 | 8.8 | 6744 |
| 56 | `R12V2T60n` | 0 | 10:50:24 | 8.7 | 6740 |
| 57 | `R12V2T61p` | 0 | 10:50:32 | 8.7 | 6747 |
| 58 | `R12V2T61n` | 0 | 10:50:41 | 8.5 | 6740 |
| 59 | `R12V2T62p` | 0 | 10:50:50 | 8.6 | 6744 |
| 60 | `R12V2T62n` | 0 | 10:50:58 | 8.7 | 6738 |
| 61 | `R12V2T63p` | 0 | 10:51:07 | 8.7 | 6745 |
| 62 | `R12V2T63n` | 0 | 10:51:16 | 8.7 | 6740 |
| 63 | `R12V2Arc` | 0 | 10:51:25 | 4.7 | 6554 |
| 64 | `R12CheckL23` | 0 | 10:51:29 | 4.3 | 6536 |
| 65 | `R12V3Hit` | 0 | 10:51:34 | 36.1 | 6887 |
| 66 | `R12CheckL24` | 0 | 10:52:10 | 4.3 | 6532 |
| 67 | `R12F1Rows` | 0 | 10:52:14 | 5.7 | 6591 |
| 68 | `R12CheckL25` | 0 | 10:52:20 | 4.4 | 6530 |
| 69 | `R12F2NoEnd` | 0 | 10:52:24 | 4.5 | 6581 |
| 70 | `R12CheckL26` | 0 | 10:52:29 | 4.4 | 6572 |
| 71 | `R12Local` | 0 | 10:52:33 | 4.7 | 1867 |
| 72 | `R12F3End` | 0 | 10:52:38 | 10.0 | 6805 |
| 73 | `R12CheckL27` | 0 | 10:52:48 | 4.3 | 6562 |
| 74 | `R12S1Seg` | 0 | 10:52:53 | 7.9 | 6642 |
| 75 | `R12S2Seg` | 0 | 10:53:01 | 7.1 | 6610 |
| 76 | `R12F4Int` | 0 | 10:53:08 | 6.9 | 6646 |
| 77 | `R12CheckL28` | 0 | 10:53:15 | 4.3 | 6563 |
| 78 | `R12F5Two` | 0 | 10:53:19 | 6.5 | 6633 |
| 79 | `R12CheckL29` | 0 | 10:53:26 | 4.4 | 6576 |
| 80 | `R12CheckL3` | 0 | 10:53:30 | 4.4 | 6541 |
| 81 | `R12F6Sum` | 0 | 10:53:34 | 7.2 | 6636 |
| 82 | `R12CheckL30` | 0 | 10:53:42 | 4.4 | 6530 |
| 83 | `R12CheckL4` | 0 | 10:53:46 | 4.4 | 6537 |
| 84 | `R12CheckL5` | 0 | 10:53:51 | 4.4 | 6540 |
| 85 | `R12CheckL6` | 0 | 10:53:55 | 4.4 | 6530 |
| 86 | `R12CheckL7` | 0 | 10:53:59 | 4.4 | 6530 |
| 87 | `R12CheckL8` | 0 | 10:54:04 | 4.4 | 6536 |
| 88 | `R12CheckL9` | 0 | 10:54:08 | 4.3 | 6537 |
| 89 | `R12F7Field` | 0 | 10:54:13 | 4.6 | 6605 |
| 90 | `R12CheckM3` | 0 | 10:54:17 | 4.5 | 6648 |

## (b) Axioms and forbidden constructs

- **Axioms.** `#print axioms` in my `AuditR12`, from my build, for 38 theorems: each is exactly
  `[propext, Classical.choice, Quot.sound]`. The 38 are:
  - `c12_39_R12`;
  - the 31 frozen leg theorems that are proved as frozen;
  - `cube_end`, `tab_split` and `no_end_12`;
  - `count2'`, `k1_count2_false` and `k5a_scalars`.
- **Grep of the 89 sources** for `sorry`, `admit`, `axiom`, `native_decide`, `ofReduceBool`, `trustCompiler`,
  `unsafe`, `implemented_by`, `extern`, `csimp`, `opaque`, `decreasing_by` and `partial` (whole words, `#print
  axioms` lines excluded): **one hit, the word "sorry" in a docstring of `R12Defs` (l. 7).**
- **Other metaprogramming.** It is harmless:
  - three `Decidable` instances: `Adm` and `ArcOK` in `R12Defs` (frozen), `v2_decShape` in `R12V2Per`, each by
    `unfold; infer_instance` or decidable structure;
  - one `run_cmd` (the Expr probe of `R12CheckM3`).
  - There is no `macro`, `syntax`, `elab` or `attribute`.
- **`decide +kernel`.** About 590 uses, in the tables (`R12N1a*`, `R12N1b*`, `R12V2*`) and `R12Local`. This is
  kernel evaluation, not `native_decide`; nanoda re-checked all of them (§d).

## (c) The statements and the field

- **Textual comparison** (my `txtcmp.py`; statement = text from `theorem NAME` to the `:=` that opens the proof,
  `let`s skipped, comments removed, whitespace normalised). Of the 36 theorems of `R12Layer`, `R12Ends` and
  `R12Final`:
  - 35 are IDENTICAL, each defined in exactly one round-12 module, and no name is defined twice;
  - `count2` is defined nowhere;
  - the only primed name is `count2'`.
- **Expr comparison** (my `AuditR12.lean`, generated by `gen_aud12.py`; it imports `F12S.Remaining11`,
  `R12F7Field`, `R12K1Count` and `R12K5aScal`). The 36 are restated verbatim with the sketch's `open` line in
  `F12S.R12.Aud`, and each compiled `F12S.R12.<name>` is compared with its restatement:
  - **for all 35: alpha-equal true, strictly equal (`Expr.equal`, binder names and info) true, universe
    parameters equal true;**
  - `k1_count2_false`'s type is alpha- and strictly equal to `¬` (the frozen `count2`), so the negation proved is
    the negation of the frozen statement itself;
  - `count2'` (`AuditR12b`): its first 18 binders are equal to the frozen ones, then one extra binder
    `hBq : 0 ≤ Bq`. The rest, with that binder removed, is strictly equal to the frozen remainder, and does not
    mention `hBq`. So `count2'` is exactly the frozen statement with one added hypothesis.
- **The field.**
  - The body of `Remaining11.c12_39`'s type is closed and alpha- and strictly equal to the value of `Field39`.
  - `c12_39_R12`'s type is the constant `Field39`.
  - `example (R : Remaining11) : Field39 := R.c12_39` and `example : ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1) :=
    c12_39_R12` elaborate.
  - `Remaining11` is the structure the design fixes and the one the builders' probe uses. The package after INT11
    (`Remaining16.lean` l. 70) has the same field text, `c12_39 : ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1)`.
  - I did not import `Remaining16`: its olean exists only in the integration audit's tree, and I keep trees
    unmixed.
  - The builders' `R12CheckM3` probe log line agrees; my check is independent of it.

## (d) A second kernel

My driver `cmp.sh` uses the program's tools (`TOOLS/CMP`; lean4export `cd26dd8c`, nanoda_lib `7aa17cf6`, as
recorded in eventeo `~/research/cmp/TOOLS.txt`), with the same settings as round 11.
- **Export** of the closure of `c12_39_R12` from my `R12F7Field`, under the lock, at nice 10:
  - 11:08:30–11:09:07 UTC, exit 0, 37.0 s, peak 6,765 MiB;
  - 426 MB, 8,037,900 lines (sha256 `17322068…`).
- **nanoda**, 2 threads, nice 19, permitted axioms exactly the three (any other a hard error), Nat/String
  extensions on:
  - 11:09:13–11:10:17 UTC, exit 0, 64.4 s, peak 830 MiB;
  - **"Checked 54387 declarations with no errors"**;
  - it prints `theorem F12S.R12.c12_39_R12 : F12S.R12.Field39`, `Field39 := forall (i : Nat), LE.le (OfNat.ofNat 58)
    i → F12S.NoTwoRun (HAdd.hAdd (HMul.hMul (OfNat.ofNat 9) (HPow.hPow (OfNat.ofNat 2) i)) (OfNat.ofNat 1))`, and
    exactly the axioms `propext`, `Classical.choice`, `Quot.sound`.
- The export file was deleted afterwards; its hash is above.

## Point 1: the false frozen statement K1 `count2`

- **It is false as the sketch has it.**
  - At P = 1 every a₀ is divisible by P, so `h8` is empty and `Bq` is unconstrained.
  - With P = H₀ = S = R = 1, s = 1, `Zf = 0`, u₀ = z₀ = h₀ = 0 and Bq = −1, every hypothesis holds and the
    conclusion reads |cnt − Mm| ≤ −1, which is false.
  - For P ≥ 2, `h8` at a₀ = 1 forces Bq ≥ 0, and the statement holds by the Fourier argument.
  - I re-derived this myself. Lean's `k1_count2_false` proves exactly ¬(frozen `count2`) (Expr-equal, §c).
- **The written text is not false.** ND §4.3 states the bound with the explicit error "at most H₀√P SR", a
  nonnegative quantity, over P = 2^k. The freeze generalised it to an abstract `Bq` and lost the nonnegativity.
  The defect is the design's, not the text's.
- **My own slip in phase 1.**
  - I judged K1 TRUE ("routes" item 3 and the statements table), and the design's R-3 cites my derivation.
  - That derivation bounds the a₀ ≠ 0 terms by (Bq/P)·Σ over ALL a₀. Multiplying an upper bound by `Bq` assumes
    `Bq ≥ 0`, which I did not check.
  - The degenerate case P = 1, where there is no a₀ ≠ 0, was exactly the one I missed.
- **`count2'` says what the text's step needs.** It is the frozen statement plus `0 ≤ Bq`. `count_end` (in
  `R12K5End`, the only user) calls it with P = 2^kcnt ≥ 2^55 and Bq = H₀·√P, discharging `0 ≤ Bq` by positivity.
  That is the text's error term.
- **Nothing else uses the false statement or a consequence of it.** `count2` does not exist in any module; the
  only references to K1 are `count2'` (in `R12K5End`, `R12CheckL21`, `R12CheckL16`) and `k1_count2_false` (in
  `R12CheckL16`). Every other frozen statement is proved exactly as frozen (§c).
- **Verdict sentence.** The frozen K1 is false only at P = 1, a missing side condition of an inner statement. The
  round proves the text's statement in a form that carries the condition, and the final theorem is unaffected.
  For the record, K1 stays NOT DONE as frozen.

## Point 2: `k5a_scalars`

- **It has no frozen counterpart. Compared with A.2 (a)–(e) and ND §4.1 line by line, it is the same quantities
  with the same ranges, and nothing is weakened.**
  - Ranges: 58 ≤ i, d ∈ {1, 8, 9}, (q, t) ∈ `NonCube d`.
  - Definitions: m = 9·2^i, g = 1, 4, 9, l = `lstr d`, λ = `lamc d`, P = 2^`kcnt d i`, N₀ = m/g (exact),
    H₀ = `H0c P`, S = `Scn P`, R = `Rcn P`, E = `E39 m`.
  - (a) max(0, (g·gcd(q, d/g)/q − .08·d·t/q)/2) + d·t/m < .69;
  - (b) d·t·λ·H₀/m ≤ .0071;
  - (c) .29·N₀ − 8 > 4lR;
  - (d) E − 7 − 2qλH₀ ≥ .08m;
  - (e) l(2S + 2) ≤ E − 3;
  - all in ℚ, strict or non-strict as in A.2.
  - These are ND's |δ(0)| bound, the variation ≤ .0071, the arc (7) longer than 4lR, the interval of length .08m
    for k₀ ("E − 7 − 2qλH₀ ≥ .08m"), and the fit of p = p₀ + lh in the window ("l(2S + 2) ≤ E − 3").
- **Use.** `count_setup` obtains all five from `k5a_scalars` and passes them to `k5a_core`. My `AuditR12c`
  confirms in the compiled proof term of `k5a_core` that **each of `sa`, `sb`, `sc`, `sd`, `se` occurs**:
  - (a) with (d) bounds |Δ₀| = m²|δ(0)| < .69m², the choice of k₀ and C;
  - (b) bounds the drift D₁ ≤ .0071m²;
  - (c) gives the room of the arc (7);
  - (e) puts the square addresses in the window.
  - These are the uses ND §4.1 makes of the five inequalities.

## Point 3: `ArcOK` and V3 `arc_hit`

- **`ArcOK` is unchanged.** `R12Defs` is byte-identical to the sketch.
- **`arc_hit` is the frozen statement** (Expr-equal, §c), proved with standard axioms and re-checked by nanoda.
- **The route differs from ND §5; the statement does not.**
  - The labels come from `digit`/`square_eq` directly, not via `lemmaA`.
  - The walk stops at the first index j with σΨ(j) ≥ τ, bounded by `v3_jbound`, instead of running ⌊2√m/R⌋
    steps.
  - The hit is within m/500 of the midpoint instead of .001m. With intervals longer than .01 this leaves margins
    ≥ .003, as the text's.
- **Verdict sentence.** Since the theorem proved is the frozen `arc_hit`, the deviation changes only the route.
  The text's step "w/m within .001 of the midpoint" is replaced by an equivalent bound with a different constant
  inside a proof the kernel accepted twice.

## Point 4: every raised option (R2)

12 `set_option` lines in the 89 files. The two in `R12Local` are file-level; the other ten are scoped by `in` to
the one declaration named.

| file | line | option | value | covers |
|---|---|---|---|---|
| `R12Local` | 14 | `maxRecDepth` | 10,000 | the rest of `R12Local` (`test`, `last`, `obstruction`) |
| `R12Local` | 15 | `maxHeartbeats` | 10,000,000 | the same |
| `R12K5aScal` | 48 | `maxHeartbeats` | 1,000,000 | `k5a_d1` |
| `R12K5aScal` | 93 | `maxHeartbeats` | 1,000,000 | `k5a_d8` |
| `R12K5aScal` | 140 | `maxHeartbeats` | 1,000,000 | `k5a_d9` |
| `R12K5aSetup` | 16 | `maxHeartbeats` | 1,000,000 | `k5a_core` |
| `R12K5aSetup` | 264 | `maxHeartbeats` | 1,000,000 | `count_setup` |
| `R12K5aLem` | 455 | `maxHeartbeats` | 1,000,000 | `k5a_match` |
| `R12K5End` | 54 | `maxHeartbeats` | 1,000,000 | `count_end` |
| `R12K2Quad` | 49 | `maxHeartbeats` | 400,000 | `k2_core` |
| `R12K4Sep` | 150 | `maxHeartbeats` | 400,000 | `sep_noncube` |
| `R12V3Hit` | 13 | `maxHeartbeats` | 4,000,000 | `arc_hit` |

- **`R12Local`.** Its two options are the contributed file's own, present byte for byte in the design's copy.
  File-level options do not carry over to modules that import the file; no other module inherits them.
- **What the builders' notes say.**
  - Builders 1 and 2 raised none, as they say (my grep confirms: none in their files).
  - Builder 4 names its one (`arc_hit`).
  - **Builder 3's notes name only the three in `R12K5aScal`.** Builder 3's other six are unnamed: `R12K5aSetup`
    ×2, `R12K5aLem`, `R12K5End`, `R12K2Quad`, `R12K4Sep`. The one on `count_end` (`R12K5End` l. 54) is also
    missing from the director's list.
- All 12 are finite resource limits. None disables a check, and no linter option is set.

## Point 5: the deviations the builders name, and the earlier rounds

Each is inside a proof whose statement is Expr-identical to the frozen one, with clean axioms and a second
kernel's acceptance. So **none changes what is proved**; the judgement is about the route only.
- **C4 and C5 compute r = m/gcd(hX, m) instead of ℓ/e₀.** It is the same number (h/m = p/ℓ in lowest terms, so
  hX/m = pX/ℓ has denominator ℓ/gcd(ℓ, X) = ℓ/e₀): no change.
- **C5 uses the grid's e, r, N directly.** These are the text's values at h = jm/K (verified in phase 1 for
  d = 1, 8, 9): no change.
- **L5 (`R12S2Seg`) imports round 11's `R11M2Cross`, and through it `R11M1Seg7` and `R11M1Quad`.** This is the
  design's §3.5 "DONE" column. Those modules are round 11's, audited from empty in `r11-work/AUDIT-R11.md`
  phase 2 with equal sources: no change.
- **L8 (`R12C1Cert`) imports round 11's `R11Y1Cert` (`cert_cross`).** You had not listed this import. It is the
  same §3.5 column and the same audit: no change.
- **L4 restates round 8's `pair_X_eq` and `pair_Fmid_quad` as `s1_X_eq`, `s1_quad`.** They are proved inside
  `R12S1Seg` (rebuilt here), not assumed: no change.
- **L14 (`R12C6Five`) imports `R12C5Odd`** for helpers. The graph is acyclic: no change.
- **L28 (`R12F4Int`) still uses `c7_pairs` with `five`, not `pairs`.** `pairs` is defined as exactly that
  application, so the content is the same: no change.
- **L16 and L18 import round 10's `R10X6LemR` and `R10E4Mass`; L20 imports `R10E4Dig` and `R10E4Choice`.** These
  are audited round-10 modules (`r10-work/AUDIT-R10.md` phase 2; sources equal): no change.
- **L17 (`R12K2Quad`) imports `R12G3Quad`.** That is the design's route: no change.
- **K3's weaker sine bound.**
  - The route uses ‖K‖·(2|ν|)² ≤ P², so the error is P²(R + S)/402², in place of the text's (3.14·200)² form.
  - I recomputed M ≥ .06 − .1/(402²·.0016·.06) = .05355 > .05, margin .0036 against the text's .0074.
  - A different constant, still closing: no change.
- **V2 (`R12V2Per`) imports `R12V3Lem`.** It uses only the named fields of `arcLen`; `R12V3Lem` imports only
  `R12Defs`, so there is no cycle: no change.
- **Deleted timing and probe modules.** No source imports a module that is not among the 89 or in the earlier
  trees (my `order.py` lists every external import; none is an `R12` name). So nothing deleted is still imported.
- **Also, not a deviation but a route note: N1a and N1b.**
  - Each N1b table entry is a `decide +kernel` of `S5q d q t₀ < 44/100`, with t₀ taken from the designer's file;
    a wrong t₀ would fail.
  - N1a reaches the 3·10⁻⁹ precision of phase 1's D4 with `LayerSin`'s π to 10⁻²⁰ and a new lower bound of sin.

**Earlier rounds** (direct imports outside round 12, from my import list):
- round 10: `R10Defs`, `R10X2Median`, `R10X3Gauss`, `R10X6LemR`, `R10E4Mass`, `R10E4Dig`, `R10E4Choice`;
- round 8 and the package: `R8SMiddle`, `R8SFinal`, `F12S.Next.C0`, `F12S.PropV`, `F12S.C70.Bridge`, `Windows`,
  `Labels`, `F12S.Remaining11` (only in `R12CheckM3`);
- round 9's `LayerSin` (compiled here from the package source);
- round 11: `R11Y1Cert`, `R11M2Cross` (with `R11M1Seg7`, `R11M1Quad`, `R11Defs`);
- Mathlib files: `Data.Int.ModEq`, `Tactic.Linarith`/`Ring`/`LinearCombination`/`Positivity` (the contributed
  files).

**Round 11 is audited as a stand-alone theorem and NOT integrated** (`r11-work/AUDIT-R11.md` phase 2: VERIFIED
WITH RESERVATIONS). Round 12 uses four of its modules as proved lemmas; it does not use the field `c12_34`.

## (e) What the theorem rests on that is not audited here, and what is not covered

**Rests on, audited elsewhere or trusted:**
- the round-8 tree (the package below `Remaining11`, Lumen, R8S): `r8-work/AUDIT-R8.md` phase 2;
- the round-10 modules: `r10-work/AUDIT-R10.md` phase 2;
- the round-11 modules: `r11-work/AUDIT-R11.md` phase 2;
- Mathlib and the conjectures' author's package: the pinned builds on `leanpath.txt`, not audited (as in every
  round);
- Lean's kernel, cross-checked by nanoda for this closure.

**Not covered:**
- line-by-line reading of the proof bodies (sampled at the call sites named above: `k5a_core`'s use of the
  scalars, `count2'` in `count_end`, `cert_cross` in C1, the round-11 modules in S2, the walk in V3);
- rebuilding rounds 8, 10, 11, Mathlib and the author's package;
- the builders' own comparison scripts (not used; mine replace them);
- elaboration with `autoImplicit=false` (all statements are strictly Expr-equal to the sketch);
- whether the README wording after an integration would be correct (no integration was done).

**Wording.** The notes and sources never call this a Lean proof of conjecture 12; `R12F7Field` l. 12 and
`NOTES-4.md` l. 10 deny it. No model name appears in sources or notes except line 1 of the two contributed
copies, the director's decision. README wording after a future integration, as the brief fixes it: "proved in
Lean from its written proof (nine-dyadic, with XII5 Lemmas 1–8, XII8 §0 and Lemma 3, and the contributed
`Half.lean`, `Local.lean`)". The integration notes should add R1 (K1 as `count2'`) and the routes of §5.

## Rule log (phase 2)

- **Phase 1, my slip.** K1 judged TRUE (Point 1 above).
- **Phase 2, small slips.**
  - One `sleep 2` inside the ssh call that started the chain.
  - Two incidental looks at `run.log` (10:44 UTC) while doing source comparisons.
  - No other status looks.
- **ivory.** Short scripts only (`order.py`, `txtcmp.py`, `gen_aud12.py`, table summaries; each under a second, at
  nice 19 with a timeout, load read first at 0.14). Two inline edits of my own generator ran without the
  wrapper (milliseconds). Nothing under `/tmp` or `/dev/shm`.
- **eventeo.**
  - Compiles only in my tree and only under the lock, never `lake`.
  - The export, under the lock, deleted afterwards.
  - The hold file was removed at 11:11 UTC, after confirming that no process of mine ran.
  - `keep-up.f12s-r6` untouched; the off script not run.
- **Nothing runs. Not done.** Nothing of mine runs. Nothing pushed, posted or sent.
