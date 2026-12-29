# Assignments, 2026-12-29, sixth batch (pull request 244; merged 07:20 UTC, public repository at `0ea531ee`; written 07:22 UTC on 2026-12-29)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Three other referees may share the M4 today. The compile report of this batch is
`contrib-checks/compile-2026-12-29f/REPORT.md`; if it exists when your verdicts are written, compare it with your
reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 244 | `legal-completions` | `NOTES.md` (152), three Lean modules (364 lines: `LastLetter` 126, `PackingPair` 126, `PairBounds` 112), `check.py` (89), `reproduce.sh` (44) | `contrib-checks/pr244/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr244-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-29d.md` (its lines 18 to 35) is
in force: C4.50 (pull request 234: `Lumen.Narrow`, with `words`, `residue`, `Windows`, `Tests`,
`narrow_tests`, `ordinary_tests`, `product_loss`, `prescribed`, `unique_offset`, `completion`, `place`,
`earlier`, `fixed_windows`; checks `contrib-checks/pr234/`), C4.51 (pull request 236), C4.52 (pull request 238),
and what C4.36 §5.1 (`contrib/lumen/offset-words/NOTES.md`, from "Fix one of the two final letters" to (5)) and
C4.44 §3.2 say about the reference law at the last pair. **Pull requests 240 (`contrib/lumen/final-hits/`) and 242
(`contrib/lumen/fine-density/`) are merged and under check, nothing of them is recorded**; their compile reports
(`contrib-checks/compile-2026-12-29d/REPORT.md`, `compile-2026-12-29e/REPORT.md`, both clean) may be read. This
contribution imports neither. The open-items file (`OPEN.md`, target B, step (1)) asks for the last letter and (5)
of C4.36 §5.1 with the double hit. The contributor has claimed the assembly of (5) from 240, 242 and this count
(issue 245): it is not part of this batch. **Whether the event counted here is the reference-side event that (5)
needs, and at which sizes the two-sided bound has content, are the main questions.** Conjecture 4 is decided by
nothing in this batch, and the contribution says so.

## Pull request 244, `legal-completions` (claim 243; part of target B step (1): the reference count behind (5))

The notes claim, proved in Lean (19 theorems, namespace `Lumen.Completions`): for positive coprime p, R, b = pR,
two arbitrary classes of ordinary words of length n + 1 (residues A and B modulo R^(n+1)), an alphabet S, a finite
set F and a letter z < b in S ∩ F, let H count the ordered pairs of full words such that the last digit of the
first word is z, all 2(n + 1) letters are distinct and in S, and neither length-n prefix hits F (the other last
digit may lie in F). With X the narrow prefix class that z prescribes, Y the ordinary prefix class of the second
word, a the product of the numbers of internally distinct words in S in X and in Y, G the number of those pairs
that are disjoint across the words and avoid F, and bin bounds L ≤ #{d ∈ S : d < b, d ≡ s (mod R)} ≤ U for every
s < R with L ≤ p (the structure `Bins`): H is the sum over the G pairs of the number of admissible second last
digits (`count_pairs`, an exact bijection `forward`, `backward`, with no width or coprimality hypothesis);
G·L ≤ H + G·(2n + 1) and H ≤ G·U (`sandwich`, with coprimality only); and under C4.50's `Windows p R n k t`:
a·L ≤ H + (n² + 5n|F| + 2n + 1)·|X|·|Y| and H ≤ a·U (`full_hit`); the same with the roles of the two words
exchanged (`other_slot`). Left open by its own account: the identification of the legal path event of the
continued draw with this full-word predicate, the normalisation by the two class sizes, the combination with the
density error; (5), the bound on T. Points for both referees (A by derivation from the sources, B by exact
evaluation with programs of its own):

- **(a) Statement audit.** Set each named statement (`good`, `early`, `event`, `letters`, `blocked`, `size`,
  `mem_letters`, `next_good`, `next_apart`, `avoid`, `remove_last`, `stable`, `baseSet`, `extra`, `pairs`,
  `mem_base`, `split_word`, `attach_word`, `pack`, `unpack`, `forward`, `backward`, `count_pairs`,
  `binDigits`, `Bins`, `in_bin`, `per_prefix`, `sandwich`, `thin`, `full_hit`, `other_slot`) beside the
  recorded sentence it is to replace. The record (§5.1) argues in two stages: it prescribes the last OFFSET
  z mod R (one narrow word, one ordinary word), bounds the probability that both words are internally distinct, in
  S, disjoint and avoid a fixed set of at most n letters that may include z, and then takes the last LETTER
  inside its bin. The contribution counts full words with the whole last letter prescribed. Is `event` the
  record's event at the reference law: which letters must be distinct, which must lie in S, which must avoid F,
  at which positions (`hits` applied below position n only)? Is position n (the top digit, digits read from the
  least significant) the record's last letter, as in C4.50, C4.51 and pull request 240? Are the definitions of
  C4.50 (`words`, `residue`, `digit`, `hits`, `meets`, `clean`, `Tests`, `Windows`) imported and not copied?
- **(b) The last letter.** `remove_last`: with z ∈ S ∩ F, after the first top digit is set to z the second top
  digit must be in S outside the two prefix alphabets and z; why z ∈ F is needed (what fails for z ∈ S ∖ F) and
  z ∈ S (H when z ∉ S); `size`: the blocked union has at most 2n + 1 letters (repeats inside a prefix; n = 0);
  `stable` (reduction modulo b^n keeps the prefix tests and the union); `next_good`, `next_apart`: the split of
  the internal and the cross conditions at the top digits. The second last digit in F: allowed by `event`; is
  that what (5) and §5.2 need ("Here the set can include z")? The second last digit equal to z: excluded how?
- **(c) The bijection.** `split_word`, `attach_word`: the modular constraint on the completion
  (x + b^n·d in the class modulo R^(n+1)), natural representatives, d < b; `pack`, `unpack`, `forward`,
  `backward`: are they inverse on the nose, on which sets; `count_pairs`: every hypothesis (0 < p, 0 < R,
  z < pR, z ∈ S, z ∈ F), no coprimality. `baseSet` against C4.50's `clean` filter of the product of the two
  restricted prefix sets: the same G as `product_loss` bounds?
- **(d) The bounds.** `Bins` (every s < R; the letter 0 and the bin of residue 0: S is arbitrary here, so nothing
  is deleted by the statement; say what the caller must supply); `in_bin`: which bin the second completion falls
  in (C4.50's `unique_offset`, `completion`) and where coprimality enters; `per_prefix`, `sandwich`; `thin`
  (the factor p of `product_loss` replaced by L ≤ p); `full_hit`: `product_loss` is applied with the constants
  4 (narrow) and 1 (ordinary), giving n²·1 + n|F|·(4 + 1): check the instantiation against C4.50's statement, the
  subsets (the internally good words inside X and Y), and that `Windows p R n k t` is taken at the prefix length
  n with M = R^(n+1) as `narrow_tests` needs it. Is U ≥ L forced? Is L ≤ p needed? The upper bound H ≤ a·U: is
  it used with G ≤ a only? `other_slot`: a relabelling of the product, nothing more?
- **(e) Against the record.** (5) asks for (b·λ_j)^(−1)·(1 + O(D + 1/p)). On the reference side: with
  a ≈ λ^(2n)·|X|·|Y| from the two tests (C4.50; with what error) and L, U ≈ p·(λ ± D), the count is
  H ≈ λ^(2n+1)·p·|X|·|Y|, and the lower bound loses (n² + 5n|F| + 2n + 1)·|X|·|Y|. **The loss is measured on the
  scale p·|X|·|Y|, not on the scale of H: relative to H it is about (n² + 5n|F| + 2n + 1)·λ^(−2n−1)/p.** At the
  record's block length (n = 800, λ ≥ 3/4, |F| ≤ n) from which p on does the lower bound have content, and from
  which p on is its relative error below 1/10? Is that consistent with the record's O(1/p) at fixed n and with
  the third reading of C4.44 (`contrib-checks/pr220/CHECK-C.md`: every n-dependent constant exp(O(n)))? What
  the normalisation must be (|W_{n+1}(A)|·|W_{n+1}(B)|; |X| against |W_{n+1}(A)|/b: exact or up to rounding, by
  which statement of C4.50), and what the count does NOT give: the path event of pull request 242's `transfer`
  (its proposal average Q, its legality indicator I, the alphabet S as the available letters at the starting
  history, the classes A, B from the lower roots, the frozen prefix) identified with `event`; the errors of the
  tests; (5) itself. Is the contributor's remark sound that counting full pairs removes the record's separate
  marginal step for the cube letter when the two last offsets coincide?
- **(f) What is delivered and what is left** of target B step (1), in the order a formalisation would have to
  proceed, and what this rests on (234 standing).
- **(g) The claim's rules** (issue 243, as the contributor wrote them): the actual two ordinary classes of length
  n + 1 are counted; explicit two-sided finite bounds using both restricted prefix counts and a bin interval; a
  loss no larger than O((n² + n|F| + n + 1)/p) on the relevant reference scale; arbitrary coprime positive
  parameters subject to stated width conditions; z available and in the set F avoided by both prefixes; other
  letters of F permitted at the last pair; exact enumeration with equal and unequal last offsets; the precise
  missing identification named if the count fails. Met or not, one by one.
- **(h) Your own programs** (exact integers, small cases, written from the Lean definitions for A and from the
  recorded definitions for B): H, G, a, |X|, |Y| by full enumeration of the two classes; the bijection pair by
  pair; `sandwich`; `full_hit` wherever `Windows` holds. Cases: n = 0; R = 1; composite R; equal and unequal
  last offsets; a second last digit in F; S with and without the letter 0; an empty restricted class (a = 0);
  |F| > n; bins of unequal size (L < U). Outside the hypotheses, to see which are needed: gcd(p, R) > 1; z ∉ S;
  z ∈ S ∖ F; `Windows` false. Mutants that must fail: the blocked union without z (2n in place of 2n + 1); the
  avoidance of F imposed on the last digits too; the completion constraint modulo R^n in place of R^(n+1); the
  second completion taken in a fixed bin (B mod R) in place of the one its prefix prescribes; the loss without
  the term 2n + 1; the coefficient 5 replaced by 1; L replaced by p in the lower bound; U replaced by L in the
  upper bound. If a mutant of this list cannot fail on any case you can reach, say why and how much room the
  bound has.
- **(i) The contributed `check.py`** (read, not run): what it really tests, what is vacuous or circular in it, and
  whether its numbers (a, G, H, equal offsets, second digit in F: 1, 1, 6, 6, 1 at (p, R, n) = (7, 4, 0);
  729, 600, 14400, 14400, 600 at (29, 1, 1); 48, 14, 51, 5, 3 at (5, 6, 2); 113288, 21078, 94936, 39792, 10640 at
  (9, 2, 3) with windows (1, 2)) are reproduced by your own count where your program covers the same cases (the
  notes do not give S, F, z, A, B for the rows: take them from `check.py` as data).
- **(j) The record.** The sentence the record may state (given a clean compile and given that 234 stands), with
  `Bins` and `Windows` named as hypotheses and the scale of the loss stated, and what it must not state: (5),
  the identification with the path event, the normalised probability, the density, (4), the bound on T, (6), the
  chain, conjecture 4.

## The compile (report `contrib-checks/compile-2026-12-29f/REPORT.md`)

The three contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`, by
the agent that made it, on top of the eighty-two contributed modules built there (count them and say so if the
number differs). The three import `Completion` of pull request 234: the same sources, hashes compared. No new
module name is among the built ones: check that before copying, and if one is, stop and report (never rename a
contributed file). READ `reproduce.sh` (do not run it or any contributed script; it offers `lake exe cache get`
under a variable: never that). The scan of the brief's rule 5 over the three files first. Order, one file at a time
under `flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground with a timeout under ten minutes,
each in a call of its own: `LastLetter`, `PackingPair`, `PairBounds`; then one check file of ours,
`Check244.lean`, with `#check` and `#print axioms` of every public theorem (19 by the notes' count) and `#print`
of the definitions named below. Hold file `~/research/keep-up.compile1229f` first thing; at the end remove it and
run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES (tables and one line per hypothesis
list): exit code, warnings, wall time per file; versions; sha256 of every file; axioms (one line if all are the
three standard ones, every exception by name); **in full as Lean prints them, and then in ordinary mathematics:
the structure `Lumen.Completions.Bins` with every field, the definitions `good`, `early`, `event`, `letters`,
`blocked`, `baseSet`, `extra`, `pairs`, `pack`, `unpack`, `binDigits`, and the cited `words`, `residue`,
`digit`, `hits`, `meets`, `clean`, `Tests`, `Windows` wherever they live; the theorems `size`,
`remove_last`, `stable`, `split_word`, `attach_word`, `forward`, `backward`, `count_pairs`, `in_bin`,
`per_prefix`, `sandwich`, `thin`, `full_hit`, `other_slot`, and the cited `product_loss`, `narrow_tests`,
`ordinary_tests`** (if a name lives elsewhere or does not exist, say so and give the nearest); every other public
declaration in one line; differences from the notes' own account. Never `lake update`, never
`lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's files or work on that machine. If
the harness declines the write of the report, the report is returned as text and not written another way.
