# BLUEPRINT-F12: designer's notes (what was tried, in order)

2026-12-14, 06:56–08:32 UTC, one designer, alone. Authority for every statement: `BLUEPRINT-F12.md`.

## Files

- `BLUEPRINT-F12.md`: the design. `blueprint_check.py`, `blueprint_check.out`: the tests (run on eventeo,
  `~/research/f12/`; about three minutes; sections A–I follow the Lean modules). `extract_statements.py`: makes
  Appendix C from the snapshot. `scratch-12-snapshot/`: sources (`F12/*.lean`, `F12.lean`, `Check.lean`,
  `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `build.sh`) and logs of
  `eventeo:~/research/leanc/scratch-12/`.
- Logs: `b01` first build of the ten modules (Main failed: pitfall 1 of Appendix A); `b02` after the fix;
  `b03` after `gauss_fejer` was generalised; `b04` full build (`lake build F12`, exit 0, 82 `sorry`); `b05` Main
  with the numeral in the statement; `check-01` (`Check.lean`: the type ascription to the target statement and
  `#print axioms`); `probe0` … `probe4` (Mathlib names; `Probe1` also the finite check of the endgame; `Probe2` the
  four numerical patterns).

## Decisions and what led to them

1. **Bridge by one approximation lemma.** First plan: follow XII2 Lemma N / XII5 Lemma 1 (b-adic expansions of
   −R/Q, the "−1 and carry" trick for the low square). Re-deriving the low square showed that the carry
   disappears for positions i ≥ 2 if one starts from m²n² ≡ c² directly (c² < bⁱ), and that all four cases have the
   shape |Q·N − Z·b^{i+1}| < bⁱ. The price is the low cube window starting at position 3 instead of 0.
2. **Windows without leading zeros.** Position 2L − 1 − k is a digit of n² as soon as k ≥ 1, whatever len(n²) is.
3. **Minorant.** Computed the Fourier coefficients of the written periodisation (Fejér part + a sine part with
   1/π), found its closed form, then noticed that replacing b/π by 1/sin(π/b) in the sine part makes the bracket
   constant: the closed form becomes sin²(2bφ)·sin²α/(4b²·sin²φ·(sin²α − sin²φ)), the exact discrete analogue of
   sinc²(2z)/(1 − 4z²), with resonant coefficient exactly (b + 2)/(4b²). Both telescoping identities were found by
   hand and tested before the Lean statements were written.
4. **Gauss.** Tried on paper: (a) Mathlib `gaussSum` + finite Fourier expansion (XII5 Lemma 7): long; (b) operator
   norm of a circulant: needs spectral theory; (c) Cauchy–Schwarz in k′ and extension to a full period: 12 lines.
   (c) needs no integrality of c·u(u − 1)/2 (the difference of two phases is linear in k′ as a real identity) and no
   primality (only m ∤ c·d for 0 < |d| < T).
5. **Mass without Cauchy–Schwarz and without equal half-samples** (2xy ≤ x² + y²; |I|, |J| ≥ T/2).
6. **Endgame constants.** The τ = ±8 residue (x ≡ ±2) cannot be excluded by the crude bound |sin| ≤ 1
   (1/(0.4π)² = 0.633 > 0.609): one cosine bound is unavoidable; cos(π/10) ≤ 0.96 from `Real.cos_bound` is enough.
   β = 7/10 removes √2. Residue bound 250: 250³ + 392 < 2²⁴ − 1 and half-samples ≤ 0.7612.
7. **Compositions in Lean.** `Main`, then `core`, `core_hi`, `core_lo` were proved from the `sorry` lemmas to test
   the interfaces. Found: the cast of the literal in `cubeDig b 1 2`. Nothing else.

## Tests that changed a statement

- `cubeDig_one`, `cubeDig_top1`: `((2 : ℕ) : ℤ)` (Lean).
- `gauss_fejer`: generalised from prime m to "m ∤ c·d for 0 < |d| < T" after the proof showed primality unused
  (tested with composite m; fails without the hypothesis in 42 of 260).
- Special digits: the first test loop did not check the hypothesis `hd` on the number (u = 0, v = 0 cases); it
  does now.
- `sqHi_form` / `sqLo_form` hold also when x² mod m = 0 and x ≥ 1 (control); the hypothesis 0 < x² mod m is kept
  (it is available at every use).

## Not done

- No lemma with a real proof obligation was proved (only compositions and four numerical probes).
- The monotonicity statements of XII7 §3.1, §3.6 (κ(m) increasing, D_{t(m)}(8/m) decreasing, ν decreasing) were
  not re-derived: the formal route does not use them.
- XII7 §4 (the computation for 6,880,923 ≤ m < B_P) and §5–6 were read, not checked: outside the target.
- `IDEAS`: (1) `conj12_prime` holds without `a ≠ c`; (2) `gauss_fejer` for any modulus is the Lean form of XII7
  Remark (b); (3) the polynomial `Psi` could replace the periodised f in the written proofs (no Poisson, exact
  resonant coefficient); (4) the low cube formula for i ≤ 2 (true, not needed).
