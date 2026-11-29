# Brute force at base 64 and base 65 themselves: does the join's reference keep every n it must? (brief, 2026-11-29 08:40 UTC)

You are an independent checker. Work alone (do not start subagents). **Hard stop 13:30 UTC today**; hand back
earlier if done. All paths are under `~/projects/nice/scratchpad/2026-10-research-program/` on ivory unless
they start with `~`.

## Why

"nice" searches for n whose square and cube together use every digit of base b exactly once; its expected
result is nothing found, so its value is that nothing is missed. The new GPU join ("middle-out",
`common/src/midout/`, fork branch `dev/mo-mode`, code as at `23823929`; worktree
`~/projects/nice/.worktrees/mo-group`, read-only) is tested like this: the device equals a Rust **CPU reference**
(`common/src/midout/cpu.rs`) n for n on real slices of base 64 and 65, and the CPU reference equals brute force
on **whole small bases** (10–25). This morning's audit (`AUD2/AUDIT.md`, §4) names what that leaves open: *a
defect shared by the device and the CPU reference* that shows only at the real bases (150-bit squares and
228-bit cubes, the ends of the range, base 65's non-power-of-two digits), where no brute force has ever been
compared.

**Your question: at base 64 and base 65 themselves, does the CPU reference's survivor set contain every n that
it must contain?** One n that must be there and is not is a rank-A finding: stop and report it at once with
the n and both sides' evidence.

## The test

Read `../2026-11-midout-design/DESIGN.md` §1–§3 for what a field, a slice, a top, a bottom, a survivor and the
prefilter are (its line numbers hold for `23823929`), then `cpu.rs`.

**The must-contain set, by an independent implementation.** For an interval I of consecutive n inside the
base's range (base 64: [2^75, 2^76); base 65: `coord.rs` / `base_range`), define by exact big-integer
arithmetic, written by you from the definition and sharing no code with the repository (Python integers are
fine; say what you used):

- A(I) = the n in I whose residue mod b − 1 can belong to a nice number (n²(n + 1) ≡ b(b − 1)/2 mod b − 1);
- B_L,J(I) = the n in A(I) for which the **exact** lowest L digits of n², the lowest L digits of n³, the
  highest J digits of n² and the highest J digits of n³ are pairwise distinct (2L + 2J digits, all different).

The join keeps an n unless two digits *it has certified* for that n are equal, and every digit it certifies is
a true digit of n² or n³. So for L and J at least as large as anything the join certifies (bottoms: the lowest
10 digits of each; tops: at most 17 digits in all; take L = 10 and J = 10, or justify other values from the
code), **soundness requires B ⊆ S**, where S(I) is the CPU reference's survivor set (before the prefilter)
restricted to I. With the prefilter's extra digits added to L (read `cpu::prefilter` for which exact digits it
uses, and choose L' accordingly), the same holds against the **prefiltered list**: B_L',J(I) ⊆ P(I).
Check both inclusions n for n. Also report |B|, |S|, |P| and the ratio |B| / |S| against what uniform digits
predict (a sanity check that B is neither empty nor everything).

**The reference side.** Write a small harness (an ignored test or an example on a scratch branch
**`aud/mo-brute-real`** cut from `23823929`, CPU only: no GPU feature) that runs the CPU reference's slice join
on the slices covering I and writes the survivors and the prefiltered n that lie in I. Do not change `cpu.rs`.

**Intervals** (each about 2^30 n at base 64, so that |B| is several hundred; at base 65 an interval of
comparable count aligned to its slices): at base 64 the first interval of the range (from 2^75), the last (up
to 2^76 − 1), and at least two drawn from a recorded seed; at base 65 the first, the last (the clipped ends of
the range are the least tested code) and at least one seeded. If time remains, more seeded intervals, and base
40 once as a control that your harness and brute force agree where the device tests already do.

Cost guide: the CPU reference takes about 20 s per slice per thread on a fast core (ivory's four cores are
slower); an interval of 2^30 n at base 64 with digits 0–4 free meets 64 slices. Filter the brute force by the
residue and by the low digits first (they depend on n mod b^L only) so that the big multiplications run on a
few percent of n.

## Machines and rules

- **ivory only** (this machine): four slow cores, about 19 GB of disk free. Builds are allowed here for this
  task **under `nice -n 19` with `-j 2`, CPU-only features, one cargo build at a time**, in your own worktree
  (`git -C ~/projects/nice worktree add .worktrees/mo-brute -b aud/mo-brute-real 23823929`) with its own target
  directory; remove the target directory when you are done. Do not use eventeo or mayalaran (another engineer
  has them today), no GPU, no rented machine.
- Never contact the production API; open no pull request; push only your scratch branch (new commits; never
  force-push); change nothing on `dev/mo-mode` or in the `mo-group` worktree.
- Never `pkill -f` or `pgrep -f` with a pattern that appears in the same command line; kill by recorded PID.
- If a tool or permission is denied, do not work around it: say so in the hand-back.

## Deliverable (by 13:30 UTC)

`AUD2/BRUTE.md`: the exact definitions you used (L, J, L' and why they bound what the join certifies, with
file and line), the intervals (with the seed), per interval |A|, |B|, |S|, |P| and the result of both
inclusions, anything in B and not in S or P (with the n, its digits, and which certificate the reference
believed), the commands and scripts (kept under `AUD2/brute/`), and what this test does not cover. A final
report to me of at most 12 lines.
