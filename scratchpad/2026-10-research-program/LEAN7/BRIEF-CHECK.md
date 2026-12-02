# Brief for the independent checker of the Lean proof of `Niceness.conj7` (2026-12-02)

A formaliser reports a complete Lean 4 proof of `Niceness.conj7`. You did not write it. Your job is to try to
show the report wrong, and to say exactly what you verified if you cannot. Work alone: do NOT spawn subagents.
Do not edit the proof. Read `LEAN7/README.md` (the definition of done) in
`~/projects/nice/scratchpad/2026-10-research-program/` on this host (ivory); the package's sources are mirrored
in `LEAN7/pkg/`; the statement's author's repository is cloned at
`~/projects/nice/scratchpad/2026-11-external/dan-1130/` (commit `7eb2feab`; `conjectures/lean/`).

## Where

eventeo: `ssh -o BatchMode=yes claude@eventeo` (on; do not power it off; do not touch `~/research/keep-up.*`;
write only under `~/research/lean7/check-independent/`; `export PATH=$HOME/.elan/bin:$PATH`; builds under
`nice -n 10`). The formaliser's own tree is `~/research/lean7/conj7`: do not build in it and do not copy its
`.lake` directory.

## What to do

1. **Your own clean build.** Copy the sources from ivory's `LEAN7/pkg/` (not from the formaliser's tree) into
   your directory, without any `.lake`; `lake exe cache get`; `lake build`. Record the last lines, the output
   of the `#check` and `#print axioms` in `Conj7/Check.lean`, and the time.
2. **The statement is the author's.** Show that `Niceness.conj7` in the build is the definition of
   `conjectures/lean/NicenessConjectures/Statements.lean` at commit
   `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` of `https://github.com/danstoyell/nice_numbers_research`: the
   manifest's revision; the checked-out dependency's `git rev-parse HEAD` and a clean `git status`; a byte
   comparison of `Basic.lean`, `Machine.lean`, `Statements.lean` in the dependency with a fresh
   `git clone` of that repository at that commit made by you; no file of the package under check defines or
   shadows anything in the namespace `Niceness` (search, and also ask Lean: add a scratch file in YOUR copy
   that prints `#print Niceness.conj7`, `#print Niceness.splitFourier`, `#print Niceness.phasesOutside`,
   `#print Niceness.splits` and compare with the author's source text).
3. **No hidden holes.** In the package's sources: no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`,
   `implemented_by`, `extern`, `opaque`, `partial`, no `macro`/`syntax`/`elab`/`notation` that could redefine
   what `theorem` or `#print axioms` mean, no `set_option` beyond linters, no local instance that changes the
   meaning of `≤`, norms, `Real.exp` or casts. Then independently of the text: in your scratch file run
   `#print axioms Conj7.conj7_holds` yourself and `#print axioms` for every theorem the README lists as a
   milestone; and, if you can do it in under an hour, re-check the compiled library with the external kernel
   replayer (`lean4checker`, the tag matching the toolchain): report its output, or say why you could not.
4. **Not vacuous.** Read `Conj7/Main.lean` to the end: confirm that the witnesses are fixed constants, that for
   bases above the trivial range the argument really bounds `‖splitFourier‖`, and name any hypothesis that is
   unsatisfiable or any lemma whose statement is weaker than its name suggests. Then state in three sentences
   what the Lean development proves and for which bases its content is not trivial.
5. **The README of the package** against what you found: wrong or missing statements.

## Output

Write `LEAN7/CHECK.md` on ivory: for each of items 1–5, the commands you ran, their output (trimmed), and your
verdict; then one line: "definition of done items 1–2 confirmed" or exactly what fails. Hand back in under 200
words. A found problem reported plainly is the best outcome; "confirmed" must mean you ran it yourself. Record
times with `date -u`. Remove nothing outside your own directory; leave your directory in place.
