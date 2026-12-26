# Brief N3: the dependency closure of the outside existence proof, and what an odd-prime-power version must touch

Written by the director, 2026-12-26 06:19 UTC. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`
on the machine ivory. You work alone; no subagents. **Your report: `Z12/N3-CLOSURE.md`; your files: `Z12/n3/`** (names
fixed). You edit nothing else. One leg: about forty minutes; a report of at most 200 lines; keep it current from
the first quarter of an hour on.

## Why

Existence of a nice number is settled only on the family b = 2^k (the outside Lean proof of conjecture 1, audited
here: `EXPERIMENTS.md` Z12.2; our audit `Z12/AUDIT-LEAN.md`). For odd admissible prime powers our reading
`Z12/N2-ODD-PRIME-POWERS.md` (entry Z12.5; ten replacement lemmas proved and refereed) ends with an exact list of
what is missing (its §4.2, M1 to M6) and names the step with the most leverage: **"(1) the dependency closure
(settles M2, shrinks M1)"**: which statements of the package the final theorem really uses, read from the COMPILED
environment and not from text. In particular whether D7 to D10 of its Table D are used, and above all D10
(`AuxInclusion`'s block argument with a scale q, q⁶ ∣ b), which has no replacement for b = p, p², …, p⁵. This leg
does that measurement and nothing else. It decides whether a nice number in every large odd admissible prime
power base is a finishing job or needs a new argument.

## Kill criterion (written before the leg)

The line "odd prime powers by transfer of the outside proof" continues only if the closure shows that (a) every
place where the family b = 2^k or the evenness of b is consumed inside the closure is one of the leaves A1 to A11
of N2's Table A, a pass-through of its Table B, or a statement of its Table D with a named replacement, AND (b)
D10 is either outside the closure or you can state exactly which quantity it needs at b = p^a with a ≤ 5 and why
the argument of N2 for leaf A6 does or does not carry over. If the closure contains a consumer of the family
that N2 does not list and for which you see no replacement, the line stops there with that declaration named.

## What to do

1. Read `TOOLS/IVORY-RULES.md` (whole), `Z12/N2-ODD-PRIME-POWERS.md` §0, §1 (Tables A, B), §3 (Table D), §4, and
   `Z12/AUDIT-LEAN.md` (where the compiled package lives on eventeo: `~/research/nice1-audit/`; which closure and
   declaration tables the audit already wrote: `audit-lean/eventeo-logs/closure.log`, `decls-all.tsv`; how its check
   files were compiled against the build). Use what exists before computing anything.
2. On eventeo (`ssh claude@eventeo`; normally off: wake it from ivory with `~/.local/bin/wake-eventeo`, one call;
   create your hold file `~/research/keep-up.n3`; only under `~/research/n3/` for your own files; the audit's
   directories are READ-ONLY for you): a small Lean file of your own that imports the package's compiled final
   module and prints, for the theorems that give EXISTENCE on the family (the lower bound for the count, `finite_bounds`
   with 11·M ≤ 25·observed, and whatever theorem the audit names as giving a nice number in every large 2^k: take
   the exact names from `Z12/AUDIT-LEAN.md` §0 and the entries Z12.2 and Z12.4; `conjecture_one` by itself is the bare
   inequality and gives no nice number) and, separately, for `conjecture_one`, the transitive closure of the
   constants it depends on, restricted to the package's own modules (name, module, kind), by a short `Lean.Elab`
   command or `Lean.Environment` walk (the audit's `CountR3.lean` / closure scripts are the model). Compile it under
   `flock ~/research/pr-lean.lock`, `nice -n 10`, `timeout` under ten minutes, in a call of its own. NEVER
   `lake update`, `lake exe cache get` or a `lake build` of Mathlib; nothing is rebuilt of the package.
3. From the closure: (i) its size (declarations, modules) against the package's 17,462 declarations; (ii) every
   declaration in it whose TYPE or whose proof term mentions the family predicate (`powTwoFamily` or its name in
   the package), `Dyadic`, `b = 2 ^ s`, parity of b, or a literal power of two used as a divisor of b: a table
   with, per declaration, the row of N2's Table A, B or D it belongs to, or "NOT LISTED"; (iii) D7 to D10: in or
   out; for D10 the exact statement and what it needs; (iv) the count of declarations a port to b = p^a would have
   to restate (type mentions the family) against those that only pass a hypothesis on.
4. A measured estimate, in declarations and lines, of a Lean port of the closure to `b = p^a` (how many
   declarations restated, how many proofs touched), and the first three leaves in the order a port would take
   them. No port is started in this leg.
5. When done: copy your outputs to `Z12/n3/` on ivory (one command per call), remove your hold file, run
   `bash -l ~/research/scripts/off_if_idle.sh`.

## Rules (binding)

`TOOLS/IVORY-RULES.md`: ivory for reading and writing only; nothing under `/tmp` or `/dev/shm`, drafts included;
every tool call under ten minutes with an explicit timeout; no sleep, no wait loop, no polling, no clock readings
to pass time. Nothing is pushed to any git remote from eventeo. The outside package is someone else's work: it is
read and compiled against, never modified, and none of its source text is copied into your report beyond single
statements quoted with their declaration names. Clock times only from `date -u` in the same call. No AI model
name, login name or absolute home path in any file (write `~/research/...`). Never `pkill` or `pgrep -f`. An action
the harness declines is not done by another route: say so (if it declines the write of your report, return it as
text).

## Hand back

One message, full sentences, under 300 words: the verdict against the kill criterion first; the closure's size;
the table of family consumers with "listed / NOT LISTED" counts; D7 to D10; the port estimate; the state of
eventeo; your slips.
