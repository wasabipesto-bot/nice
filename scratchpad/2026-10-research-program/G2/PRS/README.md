# The pull-request series, cut and unopened (started 2026-12-02)

**Standing rule:** NO pull request is opened from this work until the maintainer says so in their own words.
This directory prepares the series so that opening it is one command per branch on the day they do.

**Source of truth:** the fork branch `dev/mo-server` (remote `fork` = `wasabipesto-bot/nice`), final head as given
in `STATE.md`. **Base:** `origin/main` at `4c4432fa` (or newer, if main has moved: say so in `STATE.md`).

**What "done" means**
1. A chain of branches on the fork, named `prs/midout-NN-<slug>` (NN = 01, 02, …; these names are new: no
   existing branch is renamed, deleted or force-pushed), each cut from the one before, the first from the base.
   **The tree of the last branch is identical to the source of truth** (`git diff --quiet`), and each branch
   adds one discrete change, in the order of `G2/PR-PLAN-2.md` (series A for base 64, with the device path as
   four stacked pieces and the server as its own pieces: schema and queries; endpoints; jobs; insertion script
   and operator notes; site; then series B for base 65).
2. Every branch on its own: builds with every feature set CI uses; `just lint` clean; the tests present at that
   point pass (CPU tests and database tests locally; device tests on the RTX 3060 through CUDA and Vulkan for
   every branch that changes device code); nothing in it refers to a later branch.
3. Commits made fresh for the series, with plain technical messages; no mention of plans, briefs, agents,
   reviews or this directory; the trailer of the model that wrote them.
4. For each branch a drafted description in `bodies/<branch>.md`: what it changes and why, how it was tested
   (which machine, which backend, exact counts), what a wgpu device should expect where the measurement is
   CUDA, what it deliberately leaves to later branches; no reference to this directory or to how the work was
   produced; a changelog line of one short sentence with `#NNN` where the pull request's number will go, only
   where a user sees a change; nothing that changes `detailed` or `niceonly` unless the body says exactly what.
5. `STATE.md`: the table of branches (name, head, parent, files, lines, what was run on it and where, body
   drafted or not), the cut's design (which file and which part of a file belongs to which branch, and why),
   what is left, and the exact commands to verify item 1 and to open the series.

This is a relay: a runner works until about two thirds of its context is used, updates `STATE.md`, and hands
over; the next runner starts from `STATE.md` alone.
