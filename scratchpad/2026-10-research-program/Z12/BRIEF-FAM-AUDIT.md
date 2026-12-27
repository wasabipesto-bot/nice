# Brief FAM audit: an independent audit of the Lean generalisation to bases with large prime-power components

From the research coordinator. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. You work alone; no subagents. You took no
part in the work you audit or in the earlier audits. **Treat everything the builders wrote (`Z12/N13-LOG.md`, the
design `Z12/N13-DESIGN.md`, the commit messages) as claims to check, not as facts.** Nothing is claimed by this
program before your verdict. **The commit to audit and the names of the target theorems are in your prompt.**

## What is audited

The second audit of the port (`Z12/AUDIT-N5B.md`, evidence `Z12/audit-n5b/`; its brief `Z12/BRIEF-N5-AUDIT2.md` and
the first brief `Z12/BRIEF-N5-AUDIT.md`; read all four whole first: they define the method, the labels
**[verified]**, **[read]**, **[observed]**, **[claim]**, **[judgement]**, the two stages and the rules, which bind you
unchanged; this file only says what differs) accepted commit `4b7358e` of `~/research/nice1-port/tree` on eventeo:
two theorems for the family `primePowFamily`. Since then eleven legs in another tree, `~/research/nice1-fam/tree`
(local git, no remote; it started from a snapshot of `4b7358e`), changed about a hundred files. The builders' claims,
to be checked:

- the family became a parameter (`BaseFamily`), and the four places that used "b is a power of one prime" became the
  fields of a structure `Sites Φ`; two general targets are proved from `Sites Φ` alone
  (`every_large_base_of_sites`, `many_nice_of_sites`), and their dependency closure contains no declaration that
  assumes a prime power;
- `Sites Φ` is proved for every family Φ in which every whole prime-power component t^v of every base b has
  b ≤ (t^v)^10 and every large base has a prime factor other than 2; from it the target theorems named in your
  prompt (families and plain forms), with the three standard axioms only;
- seven contributed Lean files (`Low`, `Separate`, `Band`, `Slack`, `Retention`, `Selection`, `Pool`) are in the tree
  byte for byte as in the public repository (`~/projects/niceness-conjectures/contrib/lumen/joint-retention/` and
  `band-ratio/`, read only);
- the prime-power statements accepted by the second audit (`primePowFamily`, `every_large_base_primePow`,
  `many_nice_primePow`, the two `_pp` theorems, the old five) hold word for word; the pinned statement files are
  untouched;
- no `sorry`, no new axiom, no `native_decide`, no `set_option` added since `4b7358e`; two definitions changed in
  substance (`UpperSlope.Retained`, `Bucket.Plenty`: the log's section "Leg C3"), the others only by the family
  parameter; what else the log's sections say.

## The checks (A to G of the first brief, with these differences)

A. **Fresh build on Mathlib alone** in YOUR directory `~/research/nice1-fam-audit/` (sources by `git archive` of the
   commit in your prompt from `~/research/nice1-fam/tree`; full hash and tree hash recorded; `git status` clean; no
   remote). `LEAN_PATH` = the Mathlib packages and your build only: no other build of this project on the path, in
   particular not `~/research/nice1-fam/build`. The second audit's driver is `Z12/audit-n5b/build-n5b.sh` (ours:
   read it, copy it, change the directories; the module order is the tree's `order.txt`, checked by you against the
   imports). Detached, one log line per module, end marker `ALL-DONE`; expect about an hour for some 515 modules.
B. **The statements.** `#check` and `#print axioms` of every target in your prompt, of the two general targets, of
   `primePow_sites`, and of the prime-power theorems of the second audit; `#print` of `BaseFamily`, `Sites`, each
   family in your prompt, `primePowFamily`, `Nice`, `Pandigital`, `niceList`, `mainTerm`. The prime-power statements
   and the old definitions: identical to the second audit's record (`Z12/audit-n5b/`), by `diff`. Pinned statement
   files: sha256 equal to the second audit's. **Closure of the TYPES** of the new targets: every project constant
   in it is unchanged from the outside audited sources, or is `mainTerm`, or is `BaseFamily` or one of the family
   definitions in your prompt; for the plain forms (no family in the statement) nothing but `Nice`, `niceList`,
   `mainTerm` and what they unfold to; report any other. Membership, as `example`s without `native_decide`, for
   each family: at least six members and six non-members of your own choice, among them a product of two primes on
   each side of the bound, an even base with an odd factor, a power of 2, a base with one small component (such as
   2ℓ with ℓ a large prime), and a base excluded by each residue condition. In words, for each family: exactly
   which set of bases is it, and is it infinite (give an explicit infinite subfamily)?
C. **Escape hatches.** The same scan over all sources, the contributed files and our `Fam.*` modules included;
   report the DIFFERENCE against commit `4b7358e` (the second audit's sources are in
   `~/research/nice1-port-audit2/src`, read-only) and against the outside audited sources.
D. **Definitions.** Every added, removed or changed `def`, `abbrev`, `structure` (and field), `class`, `instance`,
   `inductive`, `notation`, `macro` since `4b7358e`: name, old form, new form in words, whether in the closure of a
   target's type. For the two changed in substance: old and new form exactly, and whether either can be reached
   from a target's TYPE (the builders say no: they are inside proofs only). Then the cumulative count against the
   outside audited sources, comparable with the second audit's.
E. **Second kernel**, output in `~/research/nice1-fam-audit-cmp/`: the dependency closure of every target in your
   prompt, the two general targets, `primePow_sites`, the two prime-power theorems, `every_large_base`,
   `many_nice`, `conjecture_one`; nanoda; permitted axioms exactly {propext, Classical.choice, Quot.sound}.
F. **The census.** From the export or with a check file of yours: the list of project declarations in the
   dependency closure of `every_large_base_of_sites` and of `many_nice_of_sites` whose statement mentions a prime
   power of the base (`primePowBase`, `primePowFamily`, `ppFamily`, `powTwoFamily`, a hypothesis of the shape
   `b = p ^ a` with p prime on the BASE). The builders say there is none. Then the same for the closure of each
   plain target, where the prime-power theorems may enter only through a case split on powers of 2: say where.
G. **The theorem in words, and its limits**: one sentence per plain target that a number theorist can read; then
   the reservations (B not a number: find the witness and its size if it can be read; existence only; nothing at a
   base one can compute with; which bases are outside: any base with a whole component below b^(1/10), so b = 2ℓ
   and every base with a small prime to a small power; the residue conditions). Say only what the theorems cover.
H. **The patch on ivory is the diff**: the newest `~/projects/nice/scratchpad/2026-12-nice1-port/fam-after-leg*.patch`
   (named in your prompt) against your own `diff -ruN` of the second audit's sources and your `git archive` sources.
   **The contributed files**: sha256 of the seven in your sources against the public working copy's.

## Two stages, rules, report

- Two stages exactly as in the first brief (stage 1: read, set up, checks C, D, H, start the build detached, State
  line with PID, start and due time, hand back; stage 2 when I resume you: end marker, then B, E, F, G, the report,
  clean up).
- The rules of the first brief bind you unchanged (`TOOLS/IVORY-RULES.md` first; nothing under /tmp or /dev/shm on
  either machine, drafts included; no Lean on ivory; every Python call on ivory under `timeout 20`; tool calls under
  ten minutes with an explicit timeout; no sleep, no wait loop, no polling: a detached run is looked at once, when
  it is due; never `pkill`/`pgrep -f`; a declined action is not done another way; the licence rule: nothing of the
  outside package's source text or of modified copies of it under P). Your hold file is
  `~/research/keep-up.famaudit`. **Read-only for you on eventeo:** `~/research/nice1-fam/` (all of it),
  `~/research/nice1-audit*/`, `~/research/nice1-port/`, `~/research/nice1-port-audit*/`, `~/research/cmp/`, every
  `~/research/compile*/`. Yours: `~/research/nice1-fam-audit/`, `~/research/nice1-fam-audit-cmp/`. Mathlib-importing
  files compile one at a time under `flock ~/research/pr-lean.lock`; never `lake update`, `lake exe cache get` or a
  `lake build` of Mathlib.
- The report: `Z12/AUDIT-FAM.md`, at most 250 lines, evidence folder `Z12/audit-fam/` (only names, line numbers,
  counts, hashes, logs, your own check files and scripts, the printed statements named in check B, descriptions in
  words). First line: the verdict in capitals with what exactly is accepted. The report and the evidence folder may
  be published: they do not name the builders' log or design files, the builders' hold files, a model, a login or
  an absolute home path; every clock time from `date -u` in the same call.
- Hand back in under 150 words, as the first brief says.

## Stage 3 (added by the coordinator while your build ran): the increment to commit `984c6ba`

Do stage 2 first and write its verdict on `924fbbb` complete, as the first line of the report. Then this, as a
section of its own, "Increment to 984c6ba", with its own verdict line in capitals as the SECOND line of the report
(the report may then be 330 lines).

After the commit you audited, two more legs added to the same tree (commits `6722f2f`, then `984c6ba`, the head
now). The builders' claims, to be checked:

- the increment adds nine new modules and lines in `order.txt` and changes NO existing file: five contributed files
  (`Guard`, `Clearing`, `Components`, `Transfer`, `Family`), byte for byte as in the public repository
  (`~/projects/niceness-conjectures/contrib/lumen/linear-guard/`, read only), and four of ours (`Fam.ConstClear`,
  `Fam.ConstTransfer`, `Fam.ConstExterior`, `Fam.ConstFamilies`);
- they give, with the three standard axioms only:
  `every_large_base_const : ∃ K B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 → (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) → ∃ n, Nice b n`,
  `many_nice_const` (the same hypotheses, the count), `nice_multiples : ∃ M, 0 < M ∧ ∀ (b : ℕ), 0 < b → M ∣ b → ∃ n, Nice b n`,
  `every_large_base_comp40` and `many_nice_comp40` (hypothesis `b ≤ (t ^ b.factorization t) ^ 40`, ∃ B only), and
  `sites_grow : grows F → Sites (FGrow F hF)`;
- no `sorry`, axiom, `native_decide`; the `set_option` lines, if any, limits only.

Checks, in your own directories only (the tree stays read-only for you):

1. `git archive 984c6ba` beside your sources of `924fbbb`; `diff -ruN` of the two: exactly nine added files and
   `order.txt`? Any changed existing file is a finding. sha256 of the five contributed files against the public
   working copy. The newest patch on ivory, `fam-after-legR5-2.patch`, against your own diff from the second
   audit's sources.
2. Compile the nine new modules, in import order, into your own build on top of your fresh build of `924fbbb`
   (one at a time under the lock; `LEAN_PATH` as in check A: Mathlib and your build only). Escape hatches and
   definitions in the nine files, as in checks C and D.
3. Statements: `#check` and `#print axioms` of the six theorems above and of the helpers they are built from
   (`bridge_field_grow`, `exteriorSite_const`, `eventually_nice_grow`, `eventually_many_grow`, `high_first_const`,
   `transferRateAt_const`, `cleared_of_lumen`); `#print` of `FGrow`, `F40`, `TransferRateAt`, `lossRate` and of the
   contributed `grows`, `large`, `admissible`, `Cleared`, `loss`. Closure of the TYPES of the five plain targets:
   nothing but `Nice`, `niceList`, `mainTerm` and what they unfold to, unchanged; report any other.
4. The assembly is discharged, not assumed: the contributed `cutoff` and `progression` take a hypothesis
   (`assembly`: every growing admissible family is eventually good). Show from the proof terms or the dependency
   closure that the targets apply them to a PROVED statement (`eventually_nice_grow`, `eventually_many_grow`) and
   that no target or helper carries that hypothesis in its own type. Say where the prime-power theorems enter
   (the builders say: only for bases whose only prime factor is 2).
5. Second kernel on the dependency closure of the five plain targets and `sites_grow`.
6. In words, one sentence per plain target that a number theorist can read, then the limits: K, B and M are not
   numbers (the builders say they come from an argument by contradiction: can any witness be read off? say what you
   find); existence only; which bases are covered (give an explicit infinite family for each target, and say
   whether the hypothesis on the components can hold for b in every residue class the two conditions allow) and
   which are not (every base with a whole component below K: b = 2ℓ, bases with v₂(b) = 1, …); that "positive
   density" is a consequence of `nice_multiples` in words and not a compiled statement.
