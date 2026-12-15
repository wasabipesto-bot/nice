# BLUEPRINT-F12C: working notes (designer, one Fable agent, alone)

## WHERE I AM (update at every step; newest line first)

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
