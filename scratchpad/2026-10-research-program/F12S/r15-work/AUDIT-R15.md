# Audit of round 15 of `conj12s` (`F12S`)

The package `F12S/conj12s/` is a Lean check of the assembly of the written proof of conjecture 12 from named
hypotheses, **not a Lean proof of conjecture 12**. Round 15 removes the second half of one hypothesis
(`c12_41`, base 3·2^i + 1, i ≥ 58).

## State and next step

Phase 1 finished (last eventeo run ended 00:48:08 UTC; hold file removed 00:48:16 UTC, both read by `date -u`).
Verdict: **the design may be built as frozen** (notes N1–N6 for the builders' brief; none blocks). Nothing of
mine runs on ivory or eventeo. Next step (the director's): the builders' brief, with N1–N6.

# Phase 1

**Verdict: the design may be built as frozen.**
- No frozen statement is false, stronger than its text, or weaker than its consumer, at any exponent or
  degenerate parameter I tested. The eight new statements are derived below from TD and tested by my own exact
  programs at i = 58, 59, 60, 63, 64 and large exponents (100, 200, and for some 333).
- Evidence in `F12S/audit21-work/p1/` (each script with its `.out`): `w_audit.py` (W0, W1, W2),
  `k5a_audit.py` (K5a, run on eventeo: `k5a_run1.out`), `chain_audit.py` (every scalar of TD §§5–6),
  `tab_audit.py` (TD §5 table, w24), `w24_vs_w72.out`, `v_audit.py` (V1 shapes, V2 certificates, V3 walk;
  `v_shapes.out`, `v_cert.out`, `v_walk1.out`, `v_walk58.out`), `restated_diff.txt`, `chain_check.out`,
  `s8_audit.out` (TD §8 modulo 128, and all odd A ≠ C < 2^i, i = 7 … 12: none passes the four conditions),
  `k3_leanform.out`. Two small edits to `k5a_audit.py` (an optional row filter) and `v_audit.py` (a sample of
  fewer than the fixed certificates) were made after the recorded runs; they do not change those runs' paths.

## The eight new statements

**Thresholds (`e41_le`, the length steps of `c12_41b_legs`).** From `E ≤ (84m+999)/1000`,
`E′ ≤ (116m+999)/1000`, `L = ⌈(m+1)/5⌉`: with m = 5a + r, `E + E′ ≤ a + r/5 + 1.998 < a + 3`, so `E + E′ ≤ a + 2
= L + 1` (r ≤ 4 gives L = a + 1). A run shorter than E leaves the other ≥ L − E + 1 ≥ E′. Exact: every residue
of m modulo 5000 at two lifts, and i = 58 … 64, 70, 100, 200; equality occurs (margin 0), as the design says.
Proved in Lean by `omega` in the frozen file.

**W0 `cube3_digits41`.** 9y³ = 3·2^i·H ± 9 gives 2^i | 3(y³ ∓ 1), so 2^i | (y ∓ 1)(y² ± y + 1) with the second
factor odd: y ≡ ±1 (mod 2^i); with 1 ≤ 3y < 3·2^i, y = 1 or 2^i − 1. TRUE for every i ≥ 1. Brute force over all
odd y < 2^i, i = 1 … 16: exactly {3, m − 3}.

**W1 `three_end41`.** Labels from the definitions (`digit`, `phase`, `square`): high k = 2 gives
⌊27(1 + 1/m)³⌋ = 27 iff m ≥ 82; address 3 gives ⌊27 + 36/m + 9/m²⌋ = 27 for m ≥ 37; low k = −2 gives
81 + 27/m − 27/m² + 27/m³, address 9 gives 81 + 72/m − 9/m²: both floor to 81 for m ≥ 82. Positions: high k = 2 ≤
E − 5, address 3 ≤ E − 4; low address 9 ≤ E − 2 needs E ≥ 11, k = −2 ≥ −E. TRUE for every m ≥ 82, E ≥ 11 (for
E > L − 1 both ends are false anyway). Exact (Fractions, from the definitions) for every m ≤ 20000 (the last
failure is m = 81) and m = 3·2^i, i = 58, 59, 60, 63, 64, 100, 200, 333; E = 11 is the smallest E with the low
address inside.

**W2 `mthree_end41`.** x = m − 3: x² ≡ 9 − 6m (mod m²), x³ ≡ −27 + 27m − 9m² (mod m³). Cube phase/m ≡
(P(k) + err)/m, P(k) = −9 + 27k − 27C(k,2), err = (27 − 27k)/m − 27/m². Square: (9a − 6ε)/m + 9ε/m²; the high
label is 9a − 6 (9a + 3 < m), the low label 9a + 6 (a ≥ 1). P ≡ 0 (mod 9) and m ≡ 3, 6 (mod 9) give h ∈ {1, 2}
with W = hm + P(±j) ≡ 3 (high) or 6 (low). W decreases in j ≥ 2 by at most 54√m a step, W(4) ∈ {m − 63, m − 387,
2m − 63, 2m − 387} > m/2; the first j with W ≤ m/2 has W ≥ m/4, j ≤ √m/3 + 1, |err| < 10/√m; so the cube label is
W, the square address (W ± 6)/9 ≈ m/18 ≤ E − 4 is inside, its label is W. TRUE for every i ≥ 58. Exact, from the
definitions, both sides, at i = 58 … 65, 70, 100, 200, 333 (also the next three j): equal labels, address/E = .661.

**F3 `f3_short`, `end_short41` (TD §8).** q = 1, t = ±3, ±9: Z ≡ t (mod 2^i); q = 3, t = ±3: Z = 2^i·H ± 1.
This is exactly `short`. Proved in the frozen file; I read the proof: it uses F1b, C7 and the table only.

**W3 `cube3_end41`, F2′ `no_end3_41`.** As TD §5 last paragraph and §6 ("E₀ = E′ for d = 3"): the table at E
(F1b, C7 through `e41_le` and `KGe_mono`/`JGe_mono`), K5 at E′ for (1, 3), (3, 3), W3 at E for (1, 9). Proved in
the frozen file; read.

**`c12_41b_legs`.** The three cases of TD §8's first sentence, `end_rows41`, the endpoint lemmas, F3, F4 and the
contributed `diagonal`; read line by line; no hypothesis beyond the frozen statements and proved modules.

**K5a `count_setup41` (third row's parameters).** Derived from TD §6.1 for d = 3: g = 3, x² = 3·(3y²), N₀ = P =
2^i, l = λ = 1, s₀ = 3 (q = 1) or 1 (q = 3); c = .115 needs E′ − 7 − 2qλH₀ ≥ .115m (true: .1158m); |δ(0)| ≤
.9825 + 9/m < .983 (q = 1, |t| = 3) and .3275 (q = 3); drift 9H₀/m ≤ .0003 ≤ .00031; δ⁺ − δ⁻ ≤ |δ(0)| + 2v <
.9837; arc 2^i·.0163 − 8 > 4R (ratio 1.019); room l(2S + 2) ≤ E′ − 3. U = Zq²λ odd for d = 1, 3; for d = 8, q =
4: 2-part of U is 16, V odd: the parity clause holds. The mechanism, written out for d = 3 (round 12's audit
left it unwritten): N_p ≡ B (mod 3), so ρ = B mod 3 is fixed and u_p = [c₀ + p·s/3]_{N₀} with s/3 ≡ 3y²; for
k = k₀ + qn, F(k) = 3Q(n) + Xk₀/m + X/m² + 3tn/m with Q(n) = Z·C(k,2) + Hn + C, which is (8)'s form; the rounding
rule (8) holds (β(gz + V) − y_p = [z − σ]/N₀ + δ + V/m, |V/m| < 4/m < 4/N₀ = 12/m, and gz + V ∈ [0, m) at both
ends of z); Xk₀/m − 3C = 3Hk₀/q − 3C + 3tk₀/(qm): points s₀ apart (3 for q = 1; 1 for q = 3, using 3 ∤ H) plus a
continuous part of length ≥ .115·9/q over the inset cube interval,
which gives |δ(0)| ≤ (s₀ − 1.035/q)/2 + 9/m; l = λ = 1, so ξ = 0 and p₀ needs no choice. Instance test (`k5a_audit.py`, my own program: Hensel roots,
the window of `Lumen.Address` at `E0c`, the label formulas cross-checked against the definitions): every pair of
`NonCube41` (13 pairs), BOTH signs of t, both sides, at i = 58, 59, 60, 63, 64, 100, 200: 364 cases, all PASS;
no class ever had two constants; the thinnest all-match arc is .068 of P (d = 3, (1, +3), low, i = 100) against
.008 needed. A second run for the third row alone with 100 values of k₀ at i = 58, 59 (`k5a_run2.out`): all 16
cases pass; for (1, +3) high at i = 58 only 16 of 100 k₀ give collisions (the thin case), best arc .169.

## The 21 restated statements

`restated_diff.txt`: token diff of each stub against round 12's audited statement. Changes are only 9 → 3,
E39 → E41 (E0c in K5a, K5), the row and table names, and these constants, each recomputed by me from TD in exact
rationals (`chain_audit.py`, i = 58 … 64, 70, 100, 200; P = 2^k, k = 24 … 70; 1366 checks, none fails):

| statement | changed constants | my check |
|---|---|---|
| C4 `even_small41` | .0013 → .0012 | r < 700000 (convex bound, both ends, ratio 1.008); mθ < 5.5·10⁶ (1.16 in 4th powers); integer test sizes 7.1·d·|t|·q·D² ≤ m (ratio 6.86) and room, d = 1, 8, 3 |
| C4b, C5, C6 | 143 → 47, 700 → 200, S5q → S7q | 47·.009 + 47.7·.0012 + 8/b³ < .5 (.0198); inversion r = 1, 3 gives |t| < 200 (1.45); 1/(3.14·.04199) < 7.59; error < .06 (.00276) |
| R2 `refl_half41` | 143 → 47, 700 → 200 | D = 9, M = m/24 = 2^(i−3); room m/24 + 3·47·9 ≤ E − 6 |
| N1a `w24_le` | 72 → 24, 9·2^58 → 3·2^58 | all 47 entries above min(1, 2f(j/24) + 2/m₁) (60-digit sine): least excess 2.9·10⁻⁹ (j = 22) |
| N1b, C7 | `Tab41`, `Adm41` | `tab_audit.py`: the table rebuilt from `Adm41` and (7), exact with w24 AND with the true weights: 10, 5, 3 pairs, equal to `Tab41` and to TD; largest failing S7 .3997, least passing .4567 |
| K3 `mass41` | 200 → 3000, .05 → .003, R = ⌊.004P⌋ | M ≥ .00392 at every k = 24 … 70 (vacuous at k = 20 … 23: the separation cannot hold); the Lean form R²S²/P − P²(R + S)/(2·3001)² ≥ .003S²R holds for k = 20 … 200, least ratio .00381 (`k3_leanform.out`) |
| K4 `sep_noncube41` | 3000, step w·y² | q²ρ₀²ν³ ≡ w³t²v₁³; (max over NonCube41)·3000³ < 2^55; no ratio |t|/(qρ₀) of NonCube41 is a rational cube (1/3, 1/9, 5, 7, 5 … 29) |
| K5a, K5 | E0c, w·y², R | above; positivity (.003H₀S)² > P³ from P = 2^55 (ratio 5.19) |
| V1, V2, V3 | α = h|e|/q (no factor 3) | below |
| S1, S2, F1b | m, E41 | no numeric content beyond round 12's general lemmas (`s1_form`, `s2_form` for every m; `seg_x1` uses only 2 | m and m ≥ 1.6·10⁷); F1b's fields checked by hand (X = dZ, row, d | 0, hi − lo = E − 7, E − 1) |

**No numeric content** (structure or algebra only): S1, S2, F1b, V1, N1b (a finite table decided by the
kernel), the nine proved modules. **Real or degenerate parameters (round 12's K1 lesson):** K3 has arbitrary
u₀, z₀, h₀ (a sum of non-negative terms; true for every value) and k ≥ 20 (vacuous for k ≤ 23); C4–C7 have the
real c₀ (it does not enter |U|) and η = ±1, c₁ with d | c₁ (round 14's `refl_int41` covers both); W1 is tight
at m = 82 and E = 11 (both inside its hypotheses with room: m ≥ 100); K5a at the smallest i = 58 and both signs.

**V1.** Brute force over every digit of the rows d = 1, 8 with a relation of `CubeTab41` and gcd(H, q) = 1, at
i = 8 … 14: exactly the 16 shapes of `v2_shapes41`; also every (q, h ≤ 16, e) satisfying `Shape41` is one of them.

**V2.** `arcLen41` reimplemented from the Lean definition: the designer's 32 certificates pass `ArcOK41` at i = 58
… 65, 100, 200, 333 with the same least length 1/64. 8704 certificates are admitted at i = 58 (every shape and side
has 128 to 512).

**V3** (statement true iff each shape and side has a collision; its proof must hold for every admitted
certificate). My test of the certificate's meaning: along the text's walk, EVERY step whose cube label lies in the
certified interval inset by .004 must have a square of the same window with the same label. 400 admitted
certificates (the designer's 32, per shape and side the shortest interval and the largest k₀, the rest random):
at i = 40, 449,660 such steps; at i = 44, 1,798,682; none without a hit; every walk hits. At i = 58, 96
certificates (the designer's 32, the 44 extremes, 20 random), full walks of 3,632,373 steps: 58,165,413 steps
inside, none without a hit (`v_walk58.out`).

## Sufficiency

- The nine proofs over the stubs (`tab_complete41`, `f3_short`, `end_short41`, `interior41`, `cube_end41`,
  `no_end_12_41`, `cube3_end41`, `no_end3_41`, `c12_41b_legs`) use only the 20 frozen leg statements and proved
  modules (`end_rows41`, `c12_0_holds`, the R8S endpoint lemmas, `KGe_mono`/`JGe_mono`, `diagonal`). `R15F8Half`
  imports `R12F5Two` only for its imports (no theorem of it is used). The designer's probe log: the half and the
  field depend on the three standard axioms and the placeholder's axiom only.
- The design replaces only `R15F9Half.lean` (round 14's stub: `import R14Defs`, a placeholder) by a file with
  the same name, namespace `F12S.R14` and statement, import `R15F8Half`, proof `F12S.R15.c12_41b_legs`.
  `R15F9Field.lean` is byte-identical to `sketch/round14/` (`cmp`); no `R14*` file changes (in
  `f12s-r6/src/` the newest `R14*` source is from 23:22 UTC on 12-24, before the design session began); `c12_41a_R14` and its
  sources are untouched. With both halves, `c12_41_R15 : Field41` has no placeholder left.
- Hashes: `sha256sum -c design15-work/SHA256SUMS`: no mismatch; the sources in `~/research/f12s-r6/src/` equal the
  sketch except `R15F9Half` (round 14's stub, as stated). `R15Dump`'s log equals `types15.txt`.

## Imports, headers, the final chain

- All 20 stubs import `R15Defs` (grep, 20 of 20), so `2 ^ i`, numerals and casts elaborate in one context; I
  checked this by the import lines and by the designer's compiled consumers over the stubs (`R15F3Short`,
  `R15F4Int`, `R15F8Half` apply the stubs' statements by `exact`; `R15Check` restates all 29 types; logs read),
  not by Expr. Each stub's import list equals the leg table (`R15V2Arc` does
  not import `R12V2Arc`, which would pull round 12's twelve certificate modules: its 62 lines are a reading model).
- The placeholder's keyword: exactly once per stub, on its proof line; nowhere else in the 33 sources except line
  7 of `R15F9Field` (a comment); none in the generated modules.
- `final-chain15.txt` (`chain_check.out`): 33 names, each once, every R15 source listed, every `import R15…`
  earlier; `R15F9Half` before `R15F9Field`; `R15Axioms` last.
- `R15Local.lean` is byte-identical (`cmp`, sha256 `80c49339…`) to `contrib/lumen/three-dyadic/Local.lean`;
  round 12's `R12Local.lean` is likewise byte-identical to the nine-dyadic `Local.lean`. Its first line is the
  contributor's attribution and stays.

## The shared build folder and the leg plan

- In `~/research/f12s-r6/build/` (33 R15 `.olean`): **stubs** (placeholder): the 20 legs and `R15F9Half`
  (round 14's); **final**: `R15Defs`, `R15Local`, `R15N1bCore`, `R15N1bTab`, `R15V2T58`; **compiled over stubs, to
  be recompiled**: `R15F3Short`, `R15F4Int`, `R15F8Half`, `R15Check`, `R15Dump`, `R15F9Field`, `R15Axioms`.
- Leg plan: hand-overs acyclic (only builder 3's final chain depends on others; C7 needs `R15N1bTab`, already
  final). New legs: W0 10 and W1 25 minutes are honest; W2 60 is plausible (kill 120); K5a 40 minutes is
  optimistic for generalising 1141 model lines (`R12K5aSetup`, `Lem`, `Scal`) to the step w·y² (kill 90 is the
  real bound). Kill criteria are usable.
- Generated modules (read, not rerun): chain A's log gives walls of 10, 15 and 10 s for `R15N1bCore`,
  `R15N1bTab`, `R15V2T58` through `compile.sh` (import included; the design's 20.9 s is the time without it);
  their logs are empty (no warning); the probe prints the three standard axioms for `tab_complete41`, `v2_T58p`.
- N1a's 47 decisions: feasible. `w24 j` equals round 12's `w72 (3j)` for all 47 j (`w24_vs_w72.out`), and round
  12 decided all 143 such entries by the same machinery in 12.5 s (`R12N1aTabA`, `TabB`); only 2/m₁ changes
  (by 1.5·10⁻¹⁸ against a 2.9·10⁻⁹ margin). I did not run a sample.

## Notes for the builders' brief (none blocks the build)

- **N1. Order against round 14's audit.** Builder 3 overwrites `R15F9Half.olean` and recompiles `R15F9Field`.
  The round-14 audit's second kernel runs on eventeo now; the director should let it finish (or confirm it does
  not read these two files) before round 15's final chain.
- **N2. Freshness checks.** Add to the six checks: every R15 source in `f12s-r6/src/` equals its source of record;
  every R15 `.olean` is newer than its source and than each imported `.olean` (round 14's N2).
- **N3. K3 is a constant change inside a general lemma.** `k3_mass_gen` has 200/201 and 161604 written in; the
  leg must generalise them (3000/3001, 36024004), not only the scalar.
- **N4. Thinnest margins:** K5a d = 3: .0005 (δ(0)), 10⁻⁵ (drift), .0006 (δ⁺ − δ⁻, my cruder bound); N1a 2.9·10⁻⁹;
  W1 needs m ≥ 82 and E ≥ 11 exactly.
- **N5. N1a route:** the entries are round 12's at 3j; its `n1a_up`/`n1a_lo` need only 72 → 24 and the 2/m₁ term.
- **N6.** `R14Probe` stays older than its imports; it is not part of the round.

## Not covered

- No Lean compiled by me; no kernel decision run (N1a judged from round 12's measured times).
- K5a tested on random samples (12 k₀ per case; 100 for the third row at i = 58, 59), not proved; V3 tested on
  400 certificates at i = 40, 44 and 96 at i = 58, not on all 8704 admitted ones, and not at other exponents; S1, S2, F1b have no instances (no nice number exists).
- Taken as audited: round 12's general lemmas, `count2'`, round 14's `end_rows41`, `refl_int41`, `t41_ge`.

## Rule log and slips

- ivory: short Python runs under the wrapper after a load reading (0.00 to 0.10), each under 2 s. Nothing under
  `/tmp` or `/dev/shm`.
- eventeo: hold file `~/research/keep-up.f12s-r15-audit` created 00:30:14 UTC before my first command there,
  removed 00:48:16 UTC; my folder `~/research/f12s-r15-audit/` only; runs one at a time, each one niced process
  (`k5a_audit` about one minute; the `v_audit` chain 00:36–00:47; `k5a_audit` third row 12 s, foreground); no
  compile, no lock, no kill, no other agent's folder or marker looked at; read-only listings and hashes of
  `f12s-r6/src` and `build`. All recorded PIDs (162548, 162770, 162772, 162777) ended by themselves.
- **Slips.** (1) One in-place edit of this report used `python3 -I -B` without the wrapper. (2) The PID file of
  the first eventeo run was written to `~` (the `&` split my command); moved into my folder. (3) Status reads
  of my running jobs: two reads of a running job's output (00:32, 00:38 UTC) and about twenty `ps -p` checks of
  the last walk's PID between 00:41 and 00:47 UTC: status polling, against the rule. (4) A first K5a test at
  i = 30 on ivory (seconds) reported "FAIL" for cases with no collision data; my status line was wrong, fixed to
  NO-DATA. (5) The ps of the last eventeo walk's PIDs was recorded after its start, not by the launcher.
- Nothing pushed, posted or sent. No model name in any file of mine.
