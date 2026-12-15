# BLUEPRINT-F6R-NOTES (designer's working notes; newest "where I am" first)

## Where I am
- 2026-12-15 03:30 UTC: **kill test 1 passed in Lean**: `F6R.conj6constructive_from36` (Main.lean) compiles,
  derived from `main_run` (Spec.lean, proved from the 17 segment statements `seg0..seg16` + `cost_sum`),
  `compile_sound` (Machine.lean, proved from `reaches_prog`), `F6A.conj6_constructive`. Build `logs/build7.log`
  exit 0. Constants: C = K0 = 5190, e = 3. Width analysis tested on real runs (k = 14, 15, 18; `logs/testsw1.log`).
  Pitfall: `omega` timed out (whnf) on the 17-term cost sum; replaced by explicit `Nat.add_le_add` + `ring` + `linarith`.
  One tool call (03:08, build + TestsW) exceeded the harness's default 120 s and was moved to the background by
  the harness (its output file is under /tmp on ivory, a few kB); since then every call carries an explicit timeout.
  Next: TestsS (facts at every boundary), lower-level statements (mirror lemmas, loop lemmas), blueprint text.
- 2026-12-15 03:07 UTC: **the program exists and runs** (`scratch-6rb-snapshot/F6R/Prog.lean`, 273 instructions,
  a flat list of 17 segments: 9 straight blocks, 8 loops, compiled by `F6R.compile` of `Machine.lean`).
  `Tests.lean` (log `logs/tests1.log` on eventeo): output cell 0 = `F6A.root k` at k = 14, 15, 18, 19; all 30
  named registers equal the `F6A` definitions at k = 14, 15, 18; array executor = his `RAM.step` on b = 2..2^11
  (all cells, cost, final pc 273); measured cost 0.040·k·b² at k = 14..19.
  Design decided: flat language (`Op`, `Seg`), `compile_sound` (statement compiles, composition proved),
  cost by a syntactic width analysis in units U = k·2^k (`Width.lean`, next), correctness by `Holds` fact lists.
  Next: `Width.lean` (defs + numerals), `Spec.lean` (17 segment statements), `Main.lean` (the reduction, kill
  test 1), then the blueprint text. If interrupted here: the program and the tests are the main asset; the
  proof architecture is in this note and in the thinking recorded below.
- 2026-12-15 02:54 UTC: started. Read IVORY-RULES, BRIEF-BLUEPRINT, ASSESSMENT, Machine.lean, Basic.lean,
  Restricted.lean, F6A/Defs.lean, F6A/Main.lean.

## Log

- Scratch package: `eventeo:~/research/leanc/scratch-6rb/` (lakefile requires mathlib v4.36.0, his package at
  7eb2feab, `conj6a` by `path = "../conj6a"`; `.lake/packages` = links as in conj6a; manifest = conj6a's plus the
  path entry). `F6A.olean` (the root module) does not exist in conj6a: import `F6A.Main`, never `F6A` (a build of
  the root module would write into conj6a).
- Kill test 3 (computability), settled by the program itself: every conditional of `F6A.Defs` is arithmetic
  (`mu = 15 - 10(k%2)`, `gam = 3 + 6(k%2)`, eps = 2 - t1 - t1*t2 with t1 = (k%4)%2, t2 = (k%4)/2,
  `tnum = 2 - (t1 - t1 t2) + (t2 - t1 t2)`, `JJ = 1 + ((p+2m)%3 + 1)/2`, the `if 6 <= VV` is the truncated
  `6VV - 36`, the parity cases are a factor `1 - k%2`); integers are pairs (P, N) with
  `(P - N) emod p = (P%p + p - N%p) % p` and `kap0 = (3h - v0)/p` as the pair
  `((3h -. v0)/p, (v0 -. 3h + p - 1)/p)` (exact floor division for either sign, no sign fact needed);
  `third p y` is branch-free because `pp k % 3 <= 1`; `2^(k-jj) = b / 2^jj`; `Nat.findGreatest` is an upward
  scan with the test `(X + 1 - (c+1)^5) * (b + 1 - (c+1)) != 0`. The only fact about the parameters that the
  program needs is `1 <= ss k` (the three cases of `TT`); it fails at k = 13, 17 (ss = 0), where the output
  differs from `root k`, as expected.
