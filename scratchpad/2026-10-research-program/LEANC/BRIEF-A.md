# Brief for the formaliser of package A: a Lean 4 proof of Theorem A (work until about two thirds of your context is used, then hand over)

You formalise a proved theorem in Lean 4 with Mathlib. Work alone: do NOT spawn subagents. Read first, on this
host (ivory), in `~/projects/nice/scratchpad/2026-10-research-program/`: **`LEANC/README.md`** (authority, the
packages, definition of done, how the relay runs, milestones: follow it), `LEANC/weyl-top/NOTES.md` if it
exists (the hand-over file of the runner before you: then continue from it), and
`DAN12/C10U/PROOF.md` §0.1, §0.2 and §1 (the mathematics: Theorem A, Lemmas 1.1–1.5; two pages). For how an
earlier formalisation here was organised, `LEAN7/NOTES.md` is a model of a hand-over file.

## The target (package `WeylTop`)

In Lean 4 (v4.36.0) with Mathlib (v4.36.0), prove Theorem A of §0.2. Fix the statement early and do not change
its meaning; if you must restate something, say so in your hand-back. A form to aim at (adapt the syntax, not
the content):

```lean
/-- distance of a real number to the nearest integer -/
noncomputable def distInt (x : ℝ) : ℝ := |x - round x|

/-- the exponents (a_d, e_d, c_d, f_d) of Theorem A: (0, 0, 0, 1) at d = 1 and the recursion of §0.2 -/
def expo : ℕ → ℕ × ℕ × ℕ × ℕ := ...

theorem top_coefficient_inverse (d : ℕ) (hd : 1 ≤ d) (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M)
    (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (h : δ * M ≤ ‖∑ m ∈ Finset.range M,
           Complex.exp (2 * Real.pi * Complex.I * (∑ i ∈ Finset.range (d + 1), γ i * (m : ℝ) ^ i : ℝ))‖) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ (a d) * δ⁻¹ ^ (e d) ∧
      distInt (Q * γ d) ≤ 2 ^ (c d) * δ⁻¹ ^ (f d) * ((M : ℝ)⁻¹) ^ d
```

together with: the closed forms e_d = (2/3)(4^(d−1) − 1) and f_d = (d − 1)e_d + 2d for d ≥ 2 (in ℕ, without
division: 3·e_d = 2·(4^(d−1) − 1)); the table of §0.2 for d ≤ 6 (by evaluation); and for every d ≥ 2:
g_d := 2e_d + f_d ≥ 10, f_d ≥ e_d, f_d ≥ d, e_d + f_d ≥ 8. In the recursion, ⌈log₂ d⌉ is `Nat.clog 2 d` and the
two ceilings of quotients by d − 1 are natural-number ceiling divisions; γ_d = 0 is allowed; the polynomial has
degree at most d.

Freedom you have: the internal lemmas, their order and their exact statements (the written proof's Lemmas
1.1–1.4 are a guide: Mathlib has Dirichlet's approximation theorem; van der Corput's inequality for finite sums
and the Vinogradov-type lemma are not in Mathlib and must be proved). You may prove the main case with slack and
then weaken to the stated constants, but the final statement carries exactly the exponents of the recursion.

## Where you work

- **eventeo:** `ssh -o BatchMode=yes claude@eventeo` (15 GB of memory, 6 slow cores, no sudo, write only under
  `/home/claude`). First check that the hold file exists: `ls ~/research/keep-up.leanc` (it keeps the machine on:
  leave it; never power the machine off). `export PATH=$HOME/.elan/bin:$PATH` (elan and Lean v4.36.0 are
  installed). Work under `~/research/leanc/weyl-top/`: a new Lake package `WeylTop` (`lakefile.toml` requiring
  mathlib `v4.36.0`, `lean-toolchain` `leanprover/lean4:v4.36.0`). Get Mathlib's prebuilt cache
  (`lake exe cache get`); never compile Mathlib from source. An existing package with the same versions is at
  `~/research/lean7/conj7/` (read it for the lakefile and manifest; do not change it). Builds under `nice -n 10`.
  Another formaliser may be building on the same machine: do not use more than three build jobs at a time
  (`lake build` on one module is usually enough).
- Keep a local git repository inside the package directory (no remote); commit after every lemma.
- After every milestone, mirror the package's sources (no `.lake`, no build products) to
  `~/projects/nice/scratchpad/2026-10-research-program/LEANC/weyl-top/` on ivory with rsync or scp.

## What to do, in order

1. **A0.** The package; the definitions; the final theorem and the chain of lemmas you intend, each with `sorry`,
   so that the whole plan type-checks. Write the Lean-level plan into `LEANC/weyl-top/NOTES.md`.
2. **A1–A3** as in `LEANC/README.md`, as far as you get. Keep every file compiling. Prefer many small lemmas with
   explicit statements over long tactic blocks. Search Mathlib before proving a standard fact (`exact?`,
   `apply?`, grep in `.lake/packages/mathlib`). No `sorry` may be hidden behind an axiom, `native_decide`,
   `unsafe` or `implemented_by`.
3. When no `sorry` remains: `#print axioms` for every main theorem (only `propext`, `Classical.choice`,
   `Quot.sound`), a clean `lake build`, the package's `README.md` (how to build; outline against the written
   proof; what differs and why), the mirror.

## Opportunities (the user asked for this)

While you work, note in `LEANC/IDEAS.md` (append, with your runner name and the date), without pursuing them:
any simplification of the written proof that Lean made visible, any place where the constants could be sharper
or the statement more general at no cost (for instance all coefficients, or several variables), any lemma you
proved that is of general use and absent from Mathlib, and any point where the written proof was unclear or
needed an argument it does not give.

## Hand-over (this is a relay: your successor has only what you write down)

Before you stop (about two thirds of your context used, or the package complete), update on ivory:
`LEANC/weyl-top/NOTES.md` (every lemma's statement and status: proved / sorry / not yet stated; what you
learned about Mathlib names and pitfalls; what to do next and in which file), the milestone table and the log in
`LEANC/README.md` (edit only the rows of package A and add one log line), and the mirror. Then hand back in under
250 words: milestones reached; the count of remaining `sorry`s with their names; the last ten lines of the last
`lake build`; anything that turned out harder or different than planned; whether the definition of done's items
1, 2, 4 and 5 are met (say yes only if `#print axioms` shows the three standard axioms and nothing else and no
`sorry` remains).

Write times you record with `date -u`. Edit files on ivory with the file-editing tool. Do not touch anything
else on eventeo or ivory, do not push to any git remote, and do not contact any service other than the Lean and
Mathlib download hosts and GitHub. If the harness declines a tool call, stop that step and say so in your
hand-back; do not do the same thing by another tool. Never kill a process you did not start.
