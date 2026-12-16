# XII-15 notes (newest state first)

## 2026-12-16 02:53 UTC: Theorem S proved in writing (PROOF.md); no independent check yet

**Proved (PROOF.md, with ledger and tests):**
- **Theorem S(a)**, m ≥ 10¹⁶, non-unit digits: a long end (≥ ⌈m/10⌉) forces 2 ≤ g ≤ 9 and (S): Q·x³ = g·m·A + τ,
  gcd(Q, A) = 1, τ ≠ 0, 2Q + |τ|/g ≤ 10 (so Q ≤ 4, |τ| ≤ 8g), g·rad(g) | τ; sharpened to **(S⁺): one of 15 classes
  (g; Q; |τ|)** (11 when 5 ∤ m, m ≢ 2 mod 4). No exception: the rational-cube digits are inside (S⁺).
- **Theorem S(b)**, m ≥ 2·10¹⁷: **no unit digit has a long end.**
- Chain: Lemma A (square-address criterion, exact) → Lemma B (windows) → Lemma C (Fejér average of a quadratic phase,
  via XII5 Lemma 7) → Lemma D (determinant: small modes on one line) → Lemma E (projection) → Lemma F (first
  coordinate) → Proposition 1 (pass 1: Q ≤ 60, |τ| ≤ 300g) → Lemmas G, H → Proposition 2 (pass 2: 2Q + |τ|/g ≤ 10).
  Units: Proposition 3 (two-dimensional step + resultant: only cube pairs), 4 ((1, 8) impossible), 5 (r₀ ≤ 4),
  5′ (reduction to ≤ 18 explicit digits 𝔈(m) = ±1 + a·m/h, h ∈ {2, 3, 9}), Lemma U + Proposition 6 (those digits have an
  explicit square–cube collision: deterministic sweep + finite table of 17,656 residue classes). Non-units again:
  Lemma R′ + Proposition 7 (two-dimensional pruning of the (S) table from 36 to 15 classes).
- Ledger binding lines: (a) pass 1 at g = 2, least m 4.57·10¹⁵ (for g ≥ 3: pass 2 at g = 3, Q = 4, |τ| = 9, 2.46·10¹⁵);
  (b) pass 1 at g = 1, least m 1.72·10¹⁷ (margin 5 % at 2·10¹⁷).

**Not from the outside sketch / not used:** its Theorem C-free route is used; its second-pass ledger (A.7) and its
unit-digit part (C.1–C.2) were NOT audited and are replaced by my own (Lemma G makes A.7's hard row disappear; C.2 is
replaced by Proposition 6). Its Fourier norms were analytic over-estimates (factor ≈ 3); mine are evaluated series
with rigorous tails.

**Not proved / open (PROOF §12, §13):**
- Nothing about the size of the ends inside (S⁺) (m/8, m/9 laws) except the bar-1/10 pruning.
- The bar 3m/40 (needed for the second digit of a pair): **Theorem S′ (PROOF §13.2)**, non-unit digits only, m ≥ 10²⁰
  (4·10¹⁸ when 5 ∤ m, m ≢ 2 mod 4): g ≤ 12, 2Q + |τ|/g ≤ 13, 25 classes. Derived late by changing the one parameter
  (ledger `tests/ledger_a075.out`, run once): to be checked after Theorem S. Unit digits at 3/40 NOT done (larger box,
  cube pairs (4, 4) and (1, 8) come back, new table for Proposition 6).
- §13.4–13.5: conditional structure statement (uses the general-divisor reflection wall [W-D], NOT re-proved here) and
  Conjectures L and P; the balanced semiprime cofactor, heavy-smooth m, and G = 7 are the open cases.
- Unused improvements of the threshold: axis modes out of B₁ (factor 3 in M₀), (l² + n²)^{1/4}, the m^{−1/2} off-line bound.

**Next (for whoever continues):** (1) an independent referee on PROOF.md, first at ledger line 1, Lemma A, Lemma D(i)
with Q > 1, Proposition 6's table (recompute independently); (2) the bar 3/40 including unit digits; (3) [W-D] in
general-divisor form and a three-pair wall lemma for D ≈ √m (PROOF §13.5 item 2); (4) Lean, if wanted: Lemma A and the
arithmetic lemmas (D, G, R, R′, U) are exact and elementary; the analytic part is not.

**Verification done on my own work (not an independent check):** `ledger.py` re-run after the library was
parametrised by the bar: output identical (`ledger_rerun.out`); line 1 cross-checked with 10⁶ terms
(`ledger_crosscheck.out`); every one of the 17,656 classes of Proposition 6's table checked once by exact digits on a
real base (`t6.out`, part 4).

## Files
- `PROOF.md`: the theorem, proofs, ledger (§10), tests (§11), what fails (§12), conjecture 12 (§13), referee's list (§14).
- `tests/ledger_lib.py`, `ledger.py` → `ledger.out` (first run with unit threshold 10¹⁸: `ledger_run1_MB1e18.out`);
  `ledger6.py` → `ledger6.out` (Proposition 7); `ledger_values.py` → `ledger_values.out` (norms of the binding lines);
  `ledger_a075.py` → `ledger_a075.out` (bar 3/40, non-unit digits).
- `tests/t1_address.py` (Lemma A), `t2_arith.py` (D, G, H, R, progressions), `t3_analytic.py` (C, E, F),
  `t4_data.py`, `t4b_classes.py` (data to 10⁶), `t5_except.py` (exact ends of 𝔈(m)), `t6_sweep.py` (Lemma U, the table,
  predicted collisions), `t7_resultant.py` (Lemma R′); outputs `t*.out`. `explore*.py/.out`: parameter searches, not
  part of the proof. `t5_partial_first_run.out`, `t6_run2_part3_print_bug.out`: superseded runs, kept.
- `exp1/` is the director's experiment, not mine.
- Everything heavy ran on eventeo in `~/research/xii15/tests/` (one process at a time, `nice -n 15`,
  `ulimit -v 2000000`); a few runs of under ten seconds ran on ivory with `nice -n 19 ionice -c3`, `ulimit -v 1500000`,
  `timeout`. Nothing under /tmp.

## Earlier state (01:40–02:15 UTC)
Read the report and the three answers; derived Lemma A myself and tested it (318,729 cases); wrote the ledger library;
found that the evaluated norms give pass 1 at 1.7·10¹⁷ for unit digits and below 5·10¹⁵ for non-unit digits.
