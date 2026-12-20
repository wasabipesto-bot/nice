# Brief for the legs of the Lean package `conj12s` (`F12S`)

You are one of three agents working at the same time on one small Lean 4 package. Work alone; do not spawn
subagents. Everything of ours is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/` on
ivory (paths below are relative to it). **The message that gives you this brief names your role (X, Y or Z),
your files and your directory on eventeo.**

## What it is

`F12S/DESIGN.md` (read it in full first; it is the specification) designs a package `F12S/conj12s/`, library
`F12S`, whose main theorem derives Dan Stoyell's `Niceness.conj12`, exactly as imported in `F12C/conj12c/`,
from a structure `Inputs` with one field per recorded result of the conjecture 12 chain. Lean checks the
assembly. The definitions, the `Inputs` structure and eight joint lemmas already compile in
`F12S/sketch/Design.lean` (on eventeo: `~/research/f12s-design/`, the model for your own directory: links to
the resolved packages, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`).

## Rules

1. First read and obey `TOOLS/IVORY-RULES.md`. ivory is shared: reading and writing files only; **nothing
   under `/tmp` or `/dev/shm` on ivory, including drafts (your default scratch directory is under /tmp: do not
   use it)**; no `lake`, no `lean` on ivory; every tool call under ten minutes with an explicit timeout; no
   foreground sleep and no background wait loops on ivory.
2. Compiling happens on eventeo (`ssh claude@eventeo`), in YOUR directory (named in your message), made like
   `~/research/f12s-design/`: **never `lake update`, never `lake exe cache get`, never `lake build` of
   Mathlib**; one file at a time:
   `export PATH=$HOME/.elan/bin:$PATH; flock ~/research/pr-lean.lock nice -n 10 timeout 900 lake env lean -o build/<F>.olean src/<F>.lean`
   (with `build/` on `LEAN_PATH` for files that import yours, as `~/research/f12s-design/leanpath.txt` shows).
   The lock serialises compiles across all agents on the machine: keep each compile short, split a file that
   takes more than a few minutes. Never touch `~/research/keep-up.*`. Never `pkill` or `pgrep -f`.
3. The source of record is on ivory: `F12S/conj12s/` (create `F12S/conj12s/F12S/` for the library files). Edit
   there, copy to eventeo (one `scp` or a tar stream), compile, repeat. **You write only the files your
   message gives you.** The definitions and the fields of `Inputs` are FROZEN as in `F12S/sketch/Design.lean`
   and `F12S/DESIGN.md` §§1–2: if you believe one must change (a definition that is wrong against the papers,
   a field that cannot be used, a statement that does not typecheck in your setting), do not change it
   silently: write the proposed change and the reason at the top of your notes file and say so in your
   hand-back; role X alone applies agreed changes.
4. No `sorry`, no `admit`, no `axiom`, no `native_decide`, no `opaque`, no `implemented_by`, no `unsafe` in
   anything you hand in. `decide` on small finite facts is fine. At the end print the axioms of your main
   results with a small check file: exactly `propext`, `Classical.choice`, `Quot.sound` (fewer is fine).
5. No model name in any file. Never state a time without `date -u`. An action the harness declines is not
   done by another route: report it (if it declines a write, return the content as text in your hand-back).
   Nothing is pushed to any git remote. Write nothing outside `F12S/`.
6. Keep notes as you go in `F12S/conj12s/NOTES-<role>.md` (what compiles, what is left, every deviation from
   the design): if you are cut off, the next agent continues from that file.

**Hand back (under 250 words):** what compiles (files, lines, exit codes, axioms); what is left; every
deviation from the design and every proposed change to a frozen statement; anything of yours still running.
