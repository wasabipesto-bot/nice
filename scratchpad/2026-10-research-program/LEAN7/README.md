# LEAN7: a Lean proof of `Niceness.conj7` (started and completed 2026-12-02)

**Done.** `Conj7.conj7_holds : Niceness.conj7` (c₀ = 100, C = 1024; 1,518 lines; `LEAN7/pkg/`), no `sorry`, axioms
`propext`, `Classical.choice`, `Quot.sound`; rebuilt clean by the director and by an independent checker
(`LEAN7/CHECK.md`).

**Authority (the user, 2026-12-02, verbatim in `DECIDED.md`):** "Have agents work on the conjecture 7 lean proof
and the full midout server+production branch continuously until complete, not just in the daily research cycles."

**Target.** `theorem conj7_holds : Niceness.conj7`, where `Niceness.conj7` is the definition in
`conjectures/lean/NicenessConjectures/Statements.lean` of danstoyell/nice_numbers_research at commit `7eb2feab`
(Lean v4.36.0, Mathlib v4.36.0), imported unchanged. The mathematics is `DAN12/C7/PROOF.md`.

## Definition of done

1. A Lake package that depends on Dan's package pinned to `7eb2feab` and contains `conj7_holds : Niceness.conj7`,
   the statement taken from his file, not restated.
2. `lake build` from a clean checkout succeeds; no `sorry`, no `admit`, no new `axiom`, no `native_decide`, no
   `unsafe`, no `implemented_by`/`extern` tricks; `#print axioms conj7_holds` shows only `propext`,
   `Classical.choice`, `Quot.sound`.
3. A fresh agent that did not write the proof rebuilds it from scratch on another checkout, confirms item 2 by
   its own commands, and confirms that the proved statement is literally his `conj7` at the pinned commit.
4. A short README: how to build, the proof's outline against `PROOF.md`, the constants used, what differs from
   the written proof and why.
5. The package is on the fork's public branch beside the written proof, and `DAN12/FOR-DAN.md` and the Claude doc
   say that conjecture 7 is closed in Lean.

## Freedom the statement leaves (use it)

`conj7` is existential in c₀ and C. A large c₀ makes every base b ≤ c₀ trivial (the arc has length at least 1, so
no phase is outside), and for larger bases it allows crude bounds. Suggested route, to be improved by whoever
finds better:
- c₀ = 16 (or larger): a pair of positions is far when its phases differ by at least c₀/(2b) = 8/b in circular
  distance. For a far pair the full geometric sum obeys |Σ_{x=1}^{n} e(xΔ)| ≤ 1/(2‖Δ‖) ≤ b/16: the fine
  analysis of the kernel's main lobe in `PROOF.md` (Lemma 5 b, c) is not needed.
- Matching: in a maximal set of disjoint far pairs, the unmatched positions are all within c₀/(2b) of one of
  them, hence in one closed arc of length c₀/b. No "diameter" argument is needed.
- No probability language: work with finite sums over bijections from a set of positions to a set of values,
  and prove by induction on the number of far pairs that the sum is at most (number of bijections)·φ^m, for
  every value set V inside {1, …, b−1} that misses at most a fixed fraction of it. One step: fix the values
  (x, y) of a far pair, pair (x, y) with (y, x), bound by Σ_{x≠y∈V} |cos(π(x−y)Δ)|, then Cauchy–Schwarz and
  |Σ_{x∈V} e(xΔ)| ≤ |Σ_{x=1}^{n} e(xΔ)| + (missing values).
- The digit 0 and the two leading positions: split the sum by the position of 0 (it is never a leading
  position); what remains is an unconstrained bijection onto {1, …, b−1}.
- The heaviest part is expected to be the bridge from his `splits b s c` (pairs of naturals with digit
  conditions) to bijections positions → digits with X = Σ σ(k)·b^k. Do it early.
- Any explicit C works (the written proof has 87 with c₀ = 2; with crude bounds take what comes out).

## Where

eventeo (`ssh claude@eventeo`; 15 GB, 6 cores; no sudo; only `/home/claude`): toolchain under `~/.elan`, work
under `~/research/lean7/`; hold file `~/research/keep-up.lean7` while the effort runs. The package is mirrored to
`LEAN7/pkg/` here after every milestone (sources only, no build products).

## State

| milestone | content | state |
|---|---|---|
| L0 | toolchain, Mathlib cache, package pinned to his commit, the theorem stated with the lemma skeleton (`sorry`s), builds | done 2026-12-02 04:01 UTC |
| L1 | the bridge: `splits` as bijections; F as a normalised sum over them | done 2026-12-02 04:10 UTC |
| L2 | the analytic lemmas: geometric sum, the dense-set bound, one pair's factor | done 2026-12-02 04:14 UTC |
| L3 | the induction over far pairs; the split by the position of 0 | done 2026-12-02 04:28 UTC |
| L4 | matching, the final inequality, `conj7_holds`; trivial bases | done 2026-12-02 04:38 UTC (no sorry; axioms propext, Classical.choice, Quot.sound) |
| L5 | clean rebuild, axioms, the independent check, README, publication | **done 2026-12-02 05:50 UTC**: the director's rebuild (04:47), the independent check (`LEAN7/CHECK.md`, 05:48: own build, byte comparison with a fresh clone of his repository, `#print axioms` on 17 lemmas, per-module kernel replay with `leanchecker`), the package on the fork's branch `research-program` under `scratchpad/2026-10-research-program/LEAN7/pkg` |

Log (newest first):
- 2026-12-02 05:50 UTC: **definition of done met** (items 1–5). Independent check: could not fault the proof; `leanchecker` replays every module of Conj7 and of his package (exit 0); the full `--fresh` replay that also re-checks Mathlib did not finish in 50 minutes and was not completed. The package README gained the checker's three notes. `DAN12/FOR-DAN.md` and the Claude doc updated. eventeo's hold file `keep-up.lean7` removed; the toolchain (`~/.elan`) and the trees under `~/research/lean7` stay.
- 2026-12-02 04:47 UTC: **the director's own clean rebuild** on eventeo from the mirrored sources (`~/research/lean7/verify-director`): `Build completed successfully (18273 jobs)`; `Conj7.conj7_holds : Niceness.conj7`; `depends on axioms: [propext, Classical.choice, Quot.sound]`; the dependency is checked out at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` with a clean status, and its `Statements.lean`, `Basic.lean`, `Machine.lean` have the same sha256 as the clone read on 2026-12-02; no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, macro or notation in the package; `conj7` is defined only in his `Statements.lean`. Items 1 and 2 of the definition of done confirmed. The independent check (item 3) started 04:44 UTC (`LEAN7/BRIEF-CHECK.md`).
- 2026-12-02 04:42 UTC: runner L0 finished L1–L4: `conj7_holds : Niceness.conj7` proved with no `sorry`, `#print axioms` = [propext, Classical.choice, Quot.sound]; fresh-clone build OK on eventeo; package README written (commit `eae50bc`, mirrored in `pkg/`). c₀ = 100, C = 1024. Open: the independent check (DoD 3) and publication (DoD 5). Details in `NOTES.md`.
- 2026-12-02 04:01 UTC: L0 done (runner L0): elan + v4.36.0 on eventeo, Mathlib cache, package `~/research/lean7/conj7` requiring Dan's repo by git at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` with `subDir` (works), skeleton of 37 lemmas builds; constants c₀ = 100, C = 1024 (see `NOTES.md`).
- 2026-12-02 03:46 UTC: plan written; eventeo woken and held; first formaliser briefed (`LEAN7/BRIEF-L0.md`).
