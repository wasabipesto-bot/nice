# PUSH24 line T: notes of the blueprint runner (Fable), 2026-12-12

Files: `BLUEPRINT-T.md` (the deliverable), `blueprintT_check.py` + `blueprintT_check_out.txt` (0 failures,
9 s), appended `LEANC/IDEAS.md` ("Blueprint T"). Scratch Lake package
`claude@eventeo:~/research/leanc/scratch-t/`: `lakefile.toml` requires mathlib v4.36.0, `WeylTop`
(`../weyl-top`), `digitsumCrude`, `digitsumExact` by path; `.lake/packages` is a symbolic link to
`../../digitsum-crude/.lake/packages`; `lake-manifest.json` = `digitsum-exact`'s plus one path entry for
`digitsumExact`. Nothing was downloaded; the first build replayed 18,310 jobs. Hold file untouched.

In the scratch package: `ScratchT/Probe.lean` (`#check` of names used; 5 errors = names that live in modules it
does not import, see below), `ScratchT/Defs.lean` (**every definition and statement of the blueprint, 17
`sorry`, no error**; `lowExpo_table` proved by `decide`; `low_C` and `low_C_written` are one-line instances of
`low_C_gen`), `ScratchT/Names.lean` (`#check` of the Mathlib names cited; the two errors are names I do not
cite), logs `logs/probe1.log`, `logs/defs1.log`, `logs/names1.log`. Build: `export PATH=$HOME/.elan/bin:$PATH;
nice -n 10 lake build ScratchT.Defs`.

## Log (UTC, from `date -u`)

- 02:15 start; read PLAN, BRIEF-BLUEPRINT, PROOF.md (all), LEANC/BLUEPRINT.md (all), IDEAS.md, WeylTop/Main,
  WeylTop/Expo, Core/Compare (CoreHyp, level_mass, shells, compare, G_pow_le), Core/Generic, the statements
  of Exact/Edge, TheoremB, Lambda.
- 02:24 scratch-t created; Probe built (names).
- 02:33 this file started; mathematics worked out (levers, V', the quadratic case, the recursion, dyadic arcs).
- 02:40 check script: first run timed out at 300 s (big integers b^(km) in §5) and the quadratic test had 0
  admissible cases (γ₁ random kills the sum). Rewritten with exponent arithmetic for b = 2^n and γ₁ near a
  multiple of 1/(2q): 9 s, 0 failures.
- 02:45 `ScratchT/Defs.lean` compiles (17 sorry). 02:51 names checked. 02:52 blueprint complete; IDEAS appended.

## Decisions and why

1. Kill criterion not met: lever (a) alone gives 2.5–2.8 in ln B0 at k = 4 (4.1–3.5 in the limit).
2. Three stages (BLUEPRINT §0). S1: parameters only, generic in the exponents of Theorem A (`low_C_gen`
   takes `hA : InvTop d a e c f`, `5 ≤ 2e+f`, `d ≤ f`). S2: `WeylLow` (Lemma V', quadratic case, recursion).
   S3: dyadic arcs with `CoreHypD`.
3. The final theorem has the exact package's conclusion (window C ≤ 0.33 sqrt(ln w), U_w main term) but the
   crude package's way of stating the range (w ≥ W and (C+1)D/sqrt(w) ≤ 1/1000) and natural-number parameters.
   G is the real number ln b + 4 (the crude ⌊log₂ b⌋ + 5 would cost about ln 1.44 per unit of g).
4. Why S3 copies the big half of `Compare`: `big_sum`/`mid_*` take `CoreHyp`, whose `hsmall` is unsatisfiable
   for any level sequence when (2e+f) ln G ≥ ln b (terms grow like T^(κ−1)); `hsmall`, `hTmono`, `hT` are used
   only in `shells` (grep: Compare lines 223, 224, 241, 275; Generic line 140 uses `hsmall 0` for 0 ≤ Esmall).
5. Rejected or deferred (BLUEPRINT §1.9): f'_2 = 3 (fractional powers), g = 4 for squares (joint bound plus a
   restricted range), a sharper envelope, a bilinear Vinogradov lemma, a restricted-range Theorem A.

## Things a successor should know

- The paper proofs of §1.3–§1.6, §2.2, §2.3 have had no second reader. Numerical evidence: [tc §3] (V'),
  [tc §4] (quadratic; only 67 admissible sums, all with q ≤ 5), [tc §2] (recursion), [tc §5, §6] (parameters).
- `main_lower_gen`, `epsB_le_gen` were not compiled as proofs; I read `epsB_le` in full (it uses `HypB` only
  for b ≥ 2^151 ≥ 1000, `item4` (2D ≤ w), `item8` (N' ≥ 64), D ≥ 4) and the head of `main_lower` only.
- In `quad_main` the constant 2^8 in the hypothesis and (3, 13) in `invTop_two` are tied: a + c = 16.
- Fallbacks. If §1.4 (quadratic case) fails: Theorem A' by the V'-step from (0, 0, 0, 1) gives (6, 2, 12, 6)
  at d = 2 and f = 18, 58 at d = 3, 4 (g = 10, 38, 142; computed by hand, not in the script). If V' fails but
  §1.4 stands: the written step from (3, 2, 13, 4) gives f_3 = 26 (the entry d(4e+4) − e_d binds), g_3 = 46:
  no gain at d ≥ 3, only g_2 = 8.
