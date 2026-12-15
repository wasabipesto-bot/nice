# BLUEPRINT-F12C: working notes (designer, one Fable agent, alone)

## WHERE I AM (update at every step; newest line first)

- 2026-12-15 03:40 UTC: **FINISHED.** Blueprint `BLUEPRINT-F12C.md` complete (§0–§10, Appendices A–C); skeleton
  compiles in full (logs b01–b03; `Check` exit 0); interface probes `Probe3` compile; script rerun with the
  sensitivity group (15 groups, 244,353 checks, 0 failures); snapshot synced; PLAN line written. Nothing of mine
  is running on eventeo or ivory. If this session is resumed: nothing is pending.
- 2026-12-15 03:21 UTC: **kill test 2 PASSED**: `ledger_check.py` (run on eventeo, 12 s; output `ledger_check.out`):
  14 groups, 244,352 checks, 0 failures. Route A closes with Λ^440,287 ≤ m against a capacity Λ^670,000 ≤ m that
  holds from b ≥ 10^5,592,406 + 1 (Λ ≥ 2²⁴). Design fixed: `Large b := 2^24 ≤ LL (b-1) ∧ LL (b-1)^670000 ≤ b-1`;
  new modules `Defs, Scale, Freq, Binary, Decomp, Short, Long, Main` in library `F12C`; statements being written
  in `scratch-12c-snapshot/F12C/` (Defs, Scale, Freq written; NEXT: Binary, Decomp, Short, Long, Main, then build
  module by module on eventeo, then the blueprint text). Director's note on referee C's ledger finding: verified
  in group R of the script (7,692,000 / 7,445,856 / 5,769,000.6 / 6,204,880); route A does not contain the
  inequality A ≤ m^(1/12) at all.
- 2026-12-15 03:09 UTC: kill test 1 PASSED (log below). Route found on paper (see "Route" below): **the target
  closes WITHOUT the uniform ℓ^(101/100) linear lemma**, by (i) a Frequency lemma with log-free outputs (F12B's
  proof with an auxiliary A₁ = 48ΛA and a tightening step) and (ii) a binary obstruction with separate parameters
  (W, G, K, Θ) instead of one H. Rough ledger: ≈ 10^(3.1·10⁶) (route A), ≈ 10^(1.6·10⁶) with the uniform lemma
  added (route B). NEXT: exact ledger script `F12C/ledger_check.py` (kill test 2), then skeleton package, then
  the blueprint file section by section.
- 2026-12-15 02:52 UTC: started. Read IVORY-RULES, BRIEF-BLUEPRINT, ASSESSMENT, F12B blueprint §0–§10, Lumen
  `c12-density/PROOF.md`, F12B `Scale`, `Main`, `Defs`, statements of `Freq`, `Binary`.

## Log

### Kill test 1: the numeral `10 ^ 8000000` (eventeo, `scratch-12c`, logs `p02.log`, `p03.log`)

- Scratch package `~/research/leanc/scratch-12c/` (package `conj12c`, path deps `../weyl-top`, `../conj12p`,
  `../conj12b`; `.lake/packages` = links as in `conj12b`; manifest = `conj12b`'s plus a path entry `conj12b`).
  Lake *replays* the finished `conj12b` (no file of `conj12b`, `conj12p`, `weyl-top` is newer than my lakefile
  after the builds: checked with `find -newer`).
- `Probe.lean` (exit 0, 16 s): the target statement type-checks (`p_target`, `sorry`);
  `two_le_of_pow 8000000 hb : 2 ≤ b`; `LL_large_gen 8000000 (pow_pred 8000000 hb) : 3 * 8000000 ≤ LL (b - 1)`
  (also ascribed to `24000000 ≤ LL (b - 1)`). All through F12B's variable-exponent lemmas: nothing evaluated.
- First attempt failed: `Nat.le_sub_one_of_lt hb` with the literal in `hb` gives "maximum recursion depth has
  been reached" (the elaborator refuses `Nat.pow` above exponent 256 and unfolds the recursion instead). Fix:
  `pow_pred (e : ℕ) : 10 ^ e + 1 ≤ b → 10 ^ e ≤ b - 1` (generalize, omega), applied at `8000000`.
- `Probe2.lean` (experiments): with the literal, `Nat.one_le_pow _ _ _`, `Nat.pow_le_pow_right` on literal
  exponents, `positivity`, `rw [pow_mul]` + `Nat.pow_le_pow_left` all PASS (warning "exponent 8000000 exceeds the
  threshold 256, exponentiation operation was not evaluated"); `decide` FAILS (max recursion depth); `omega`
  with the numeral in the context PASSES but the file took 88 s instead of 16 s (the power is evaluated:
  8,000,000 < 2²⁴, the kernel's GMP limit, so unlike `10 ^ (10 ^ 9)` it is NOT refused). So here a careless
  tactic costs time and olean size rather than failing fast. Same rules as F12B: variable-exponent lemmas, a
  `Large b` predicate, numeral only in `Scale` and `Main`.

### Route (paper, before the exact ledger)

Rough decimal exponents at Λ ≈ 10^7.42 (m = 10^(8·10⁶)):

| route | linear estimate | Frequency lemma | binary | closes near |
|---|---|---|---|---|
| A0 | F12B ℓ¹ (64Λ²) | F12B as is | re-parametrised | 10^(7.1·10⁶): too tight |
| **A** | F12B ℓ¹ (64Λ²) | log-free outputs (new proof on F12B's ingredients) | re-parametrised | **10^(3.1·10⁶)** |
| B | uniform ℓ^(101/100) (Young) | log-free outputs | re-parametrised, dual-form norm | 10^(1.6·10⁶) |

Why the assessment's model said 10⁷ without the uniform norm: it kept one H for the norm, the gcd bound and the
relation height (K = H⁷ or H⁵) and the cut-off exponent 24. With separate parameters the cut-off is
Θ ≈ c·K·G²·W¹⁰ (short case: K ≈ 10⁶⁰, G = 242, W ≈ 10^17.4; long case K = G ≈ W/39000), and the size condition
is G⁴·(2·n_Q·Θ)⁹ ≲ m.

### Kill test 2: the ledger (`ledger_check.py`, eventeo, 12 s per run; three runs)

- Run 1 crashed in the optional group Y (underflow of x^202 for small random x; my test, not the mathematics);
  fixed by drawing from [0.8, 1]. Run 2: 14 groups, 0 failures. Run 3 (sensitivity group added): 15 groups,
  244,353 checks, 0 failures.
- Route A as designed: largest exponent of Λ = 440,287 (`hadd` of the long case); capacity 670,000 from Λ ≥ 2²⁴.
  Tightest row: the short-case cut-off Θ_s = Λ³⁶ (lhs/rhs 0.714 at Λ = 2²⁴). Each unit of that exponent costs
  11,616 in `hadd` (Λ³⁷ → 451,903).
- The director's message (03:14 UTC) about referee C's finding on the contributed ledger: verified in group R
  (declared 7,692,000; used A¹² = H^290.4 = 7,445,856; additivity 5,769,000.6; direct discards 6,204,880). It does
  not bear on route A, which has neither H nor the inequality A ≤ m^(1/12).

### Kill test 3: the uniform linear lemma

Not used by the design. Tested anyway (group Y) and Mathlib searched (blueprint Appendix B.3): Hölder/Minkowski
with real exponents exist, discrete Young does not.

### The skeleton (eventeo `scratch-12c`, one build at a time, foreground, each call under ten minutes)

- b01: `Defs`, `Scale` exit 0 (Scale fully proved at the first attempt). b02: `Freq` (force_lf proved), `Binary`
  (scalar_obstruction proved), `Decomp` exit 0. b03: `Short`, `Long`, `Main`, `F12C`, `Check` exit 0; axioms:
  `large_of_pow`, `large_of_numeral`, `scalar_obstruction` on the three standard axioms; `conj12_large'`,
  `conj12_ge`, `core_c`, `force_lf` with `sorryAx` (through `freq_lf` and the case theorems).
- p04: `Probe3` (fq_align at (32GA³, 1); bin_weyl at 4A from minimality) exit 0, first attempt.
- No build failed except the two probe experiments recorded above (p01: recursion depth on the literal; p03 first
  try: `ulimit -v` aborts lake; and "unknown target" before the lakefile entry was added).
- Each module took 50–75 s (eventeo load ≈ 6 from the long runs of others; not touched).

### What I did not do

- No Lean proof of `lift_fine_p`/`lift_coarse_p` from `freq_lf`, and no `BinP` record: their arithmetic is checked
  by the script only.
- I did not read the proofs inside `F12B/Binary.lean`, `Decomp.lean`, `Short.lean`, `Long.lean` (statements only),
  nor `F12B/REFEREE.md`, `conj12b/NOTES.md`, `AUDIT.md`, `CHECK-A.md`, `CHECK-B.md` of pr12 (only the director's
  summary and the first 60 lines of `CHECK-C.md`). The line ranges given to the legs in §9 are from the statement
  positions.
- `LEAN610/IDEAS.md` was not touched (not among the outputs of this brief); the by-products are in blueprint §0.3.

Harness note: no tool call was declined; no build was moved to the background; nothing was written under `/tmp`
or `/dev/shm` by any command of mine.
