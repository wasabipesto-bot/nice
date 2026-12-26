# Clerk note 143 (director, 2026-12-26, written 17:10 UTC): a Lean proof, audited, that every sufficiently large prime-power base P^a with P ∉ {3, 5} (b mod 4 ≠ 3, b mod 5 ≠ 1) has a nice number: the outside existence proof generalised from b = 2^k (ours; sources not published)

The Lean port that item 1(e) of `PUBLIC/OPEN.md` names as "in work here" is finished and independently audited:
**ACCEPTED WITH RESERVATIONS**. Sources (the authority; follow them where my lines differ, and tell me where):

- `Z12/AUDIT-N5.md` (211 lines; the audit, by an agent that took no part in the port) and its evidence `Z12/audit-n5/`
  (our scripts and check files, logs, name lists, hashes);
- the plan entries of 2026-12-26 from 14:57 UTC.
- NOT sources for public text: `Z12/N5-PORT-LOG.md`, `Z12/N5-PORT-DESIGN.md`, `Z12/BRIEF-N5*.md`, `Z12/n5/` (they stay
  out of the public repository; you may read them to understand, and take from them only what the audit confirms).

## 1. `EXPERIMENTS.md`: one new entry at the top (I suggest Z12.7; the next free Z12 number), limits first

- **Heading:** existence of a nice number, and at least 11/25 of the main term many, in every sufficiently large
  prime-power base b = P^a with P ∉ {3, 5}, b mod 4 ≠ 3, b mod 5 ≠ 1, b ≥ 8 (ours; a Lean proof: the outside package of
  Z12.2 generalised in place from b = 2^k; audited independently here: a fresh build on Mathlib alone, the axioms,
  the statements against the pinned definitions, a second kernel; the modified sources are not published).
- **Limits first** (the audit's reservations 1 to 6, in its words): the threshold B is not a number, and the B the
  proof builds is at least 2^120000: nothing at any base one can compute with. Existence and a lower bound in terms
  of the main term only: no n is constructed or bounded. Only prime powers: every base that is not a prime power is
  outside, and so are all powers of 3 and of 5; among the admissible prime powers (b mod 5 ≠ 1, b mod 4 ≠ 3) the
  ones NOT covered are exactly 3^a with a ≡ 2 (mod 4) and 5^a with a ≥ 2. Checked by machine only: nobody read the
  added proof lines; Mathlib's compiled files taken as built; `leanchecker --fresh` not run. The modified sources
  are not published here: they are identified by the commit `46f45a7` (tree `cabdff51`) of a local repository and
  by the normalised sha256 of the patch against the audited sources of Z12.2 (`4aa08940…`, 115 files, 2,227 lines
  added, 1,087 removed; take the full hash from the audit's section G). Give NO reason for not publishing them, and
  do not discuss any licence. Reservation 5: two OLD intermediate theorems (`eventual_bounds`, `Joint.finite_bounds`)
  print word for word as before but now unfold through the changed definition `Joint.fractions` ("odd" became
  "coprime to b"); on 2^k the two conditions define the same set (read, not proved in Lean); the headline old
  theorems `every_large_base`, `many_nice`, `conjecture_one` have type closures with no changed constant.
- **The statements**, as the audit's check B prints them (both theorems; `ppFamily` with its eight conjuncts), and the
  audit's sentence "The theorem in one sentence". Its powers of 2 are exactly the old family (a ≥ 3, 4 ∤ a), so the
  new content is the odd prime powers: the first statement in this record that a nice number exists in any odd
  base other than by exhibition... (check before you write this clause: if the record has an earlier existence
  statement at odd bases that is unconditional, name it instead; EX.3 is conditional on H1.)
- **What was checked** (from the audit, with its labels): the fresh build (498 modules, 0 failures, 0 `sorry`, 19
  linter warnings, 54 minutes, every module compiled there, none taken from another build); axioms of both
  theorems [propext, Classical.choice, Quot.sound]; the closure of the two statements' TYPES: only unchanged
  definitions of the pinned statement files and `mainTerm`, plus `ppFamily` (new); the pinned statement files' hashes
  equal to those of Z12.2; the membership examples; the old five theorems print identically; escape hatches: the one
  added `set_option exponentiation.threshold 512` (raises a limit only); definitions: 29 changed, 5 added, 0 removed
  (the audit's section D, in words); the second kernel: "Checked 60072 declarations with no errors", permitted
  axioms exactly the three; the patch equals the audit's own diff.
- **Whose work.** The proof's method and nearly all of its text are the outside author's (the user perfperfperf;
  Z12.1, Z12.2). Ours: the generalisation, made by AI agents of this program in fourteen legs on 2026-12-26, on the
  lemmas of our note N2 (Z12.5) where the package used b = 2^k or the prime 2 (Z12.6 counted 74 such
  declarations). What Z12.5 listed as missing for odd prime powers (M1, M3, M4, M5) is supplied inside the Lean
  proof; no separate written proof of those items exists. Say this plainly, and nothing more about how the legs
  went.
- **What changes in our record:** high-value item 3 ("a nice number in every large base of a second family") is
  answered for these prime powers; EX.3 (existence at prime powers conditional on H1) is no longer the route there,
  except that it remains the only statement in the record covering powers of 3 and of 5, conditionally; Z12.4's
  count (model count up to 1 + O(b^(−1/9))) is for 2^k only and was not ported.

## 2. Dated pointers (one line each, 2026-12-26)

Z12.6 (the 74 declarations: generalised, Z12.7), Z12.5 (the existence statement for odd prime-power bases: now
proved in Lean for P ∉ {3, 5}, Z12.7; the missing items supplied there), EX.3 (as above), Z12.2 (generalised to
prime powers in Z12.7; the audited package itself unchanged).

## 3. The public copy

- `PUBLIC/publish.py`: two COPY entries, `("Z12/AUDIT-N5.md", "Z12/AUDIT-N5.md")` and `("Z12/audit-n5", "Z12/audit-n5")`,
  on a line of their own next to the other Z12 entries, with a comment on its OWN line before them (never at the
  end of an entry line): "Z12.7 (the audit and its evidence: names, hashes, logs, our own check files; not
  BRIEF-N5*, not N5-PORT-*, not n5/)". Parse the file and show me the lines. Lint the two paths your usual way:
  `eventeo-logs/nanoda.json` and `eventeo-logs/build.log` contain absolute home paths (the publish rules must
  rewrite them: the staged copy must have 0 hits; if they do not, tell me and leave the two files out); no file
  above 100 KB, no binary; the brief `Z12/BRIEF-N5-AUDIT.md` and every `Z12/BRIEF*`, `Z12/N5-PORT-*`, `Z12/n5/` stay
  out (check: `find Z12 -name 'BRIEF*'` in the staged copy prints nothing; no path with `N5-PORT` or `/n5/`).
  Check also that no file of `Z12/audit-n5/` holds source text of the outside package (they should hold names,
  line numbers, counts, hashes and printed statements only): look at each once and tell me.
- `PUBLIC/OPEN.md` (a status document: rewrite to the current state, no dated brackets beside an older state):
  - 1(e): "In work here: nothing." The sentence on the Lean version for b = p^a becomes a result line (Z12.7).
  - P13 (its heading says "open for odd prime powers and other…"): settled elsewhere on 2^k (Z12.2); settled here in
    Lean on every large prime power P^a with P ∉ {3, 5} and the admissible residues (Z12.7); open: (i) the powers of
    3 with a ≡ 2 (mod 4) and the powers of 5 (a ≥ 2), which would complete the admissible prime powers (not done;
    conditionally on H1 they are in EX.3); (ii) every admissible base that is not a prime power, first b = 2q
    (no proof and no recorded route: the block structure both proofs use is that of a prime power); (iii) an
    explicit threshold (the proof's is at least 2^120000); (iv) the count at these bases (the analogue of Z12.4).
    H1, Lemma Q, (O1), (O2) stay as they are stated, with the sentence on what H1 carries made current: H1 is no
    longer needed for existence at prime powers with P ∉ {3, 5}; it still carries EX.3 at the powers of 3 and 5,
    the sharp constant of P15, and it is the middle-digit statement behind conjecture 4 and the listing questions.
  - The high-value block: item 3 becomes "a nice number in every large base beyond the prime powers P^a, P ∉ {3, 5}":
    (i) and (ii) above, in that order of cost ((i) is the nearer: the same Lean method; (ii) needs new
    mathematics). Item 4 (the middle digits): its sentence on what H1 carries made current as above; its value is
    now the listing side (conjecture 4) and the sharp constants, not existence at prime powers: say so.
  - "Contributed results" does not change (this is ours). The header's time from `date -u`.
- `PUBLIC/README.md`: the table of the twelve does not change (conjecture 1 is the statement for 2^k and stays
  "proved in Lean elsewhere"). In the conjecture-1 section add ONE sentence: beyond the conjecture's family, here in
  Lean (Z12.7; the outside proof generalised; audited; sources not published): a nice number in every sufficiently
  large prime-power base P^a with P ∉ {3, 5}, b mod 4 ≠ 3, b mod 5 ≠ 1; the threshold is not a number. If the README
  has a list of the program's own main results near the top, one line there too. `RESULTS.md`: if it lists the
  program's theorems, one entry in its form.
- No sentence may suggest: a nice number at any base one can compute; that all admissible prime powers or any
  composite base are covered; that a person read the proof; that the sources are available; anything about a
  licence; that conjecture 4 or any of the twelve changed status.

## 4. The usual lines

JOURNAL (one line), LEDGER (one unit: ours; Lean; audited with a second kernel), P's `README.md` state lines, the
status document's next revision (usage read by you with `TOOLS/usage.py` in the same call as the clock). Times only
from `date -u` in the same call. Log `RECORDER-SCRATCH/clerk-2026-12-26h.md`; before-copies in
`RECORDER-SCRATCH/before-2026-12-26h/`. Dry run of the publish script without pushing, as in round 142; then stop:
I read the diff and publish. The conjecture-12 Lean package's public lines and its file count (1,810) do not
change. No model name, login name, absolute home path, the platform's name or the allocation identifier in any
public file.
