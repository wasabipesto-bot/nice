import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-27"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
# pointers first (before new entries add the same strings)
PZ = f" [{DAY}: widened on paper to every whole component above a constant, conditional, Z12.18]"
rep(E, "no existence theorem) (2026", "no existence theorem)" + PZ + " (2026", n=2)
rep(E, "Z12.17; both conditional, not compiled]", "Z12.17; both conditional, not compiled]" + PZ)
PQ = f"[{DAY}: reduced in one three-part family to two exact open statements, C4.35; not settled]"
rep(E, "so it does not exclude sides 2^(c·b)].", "so it does not exclude sides 2^(c·b)] " + PQ + ".")
rep(E, "a yes to (Q) contradicts nothing (the pinned bound", "a yes to (Q) contradicts nothing " + PQ + " (the pinned bound")
rep(E, "*(Q) Are there c > 0", PQ + " *(Q) Are there c > 0")

C35 = (
"## C4.35 Conjecture 4, all-pass rectangles on valid lists: neither a bound that excludes large ones nor a construction; the two exact open statements (Y0) and (X) (ours; written, one author; one referee who re-derived every [P] statement and tested with its own programs; five errors of wording and scope found and repaired in one round, the repair round not re-read by the referee; the line closed by its kill criterion; NEITHER a proof NOR a refutation of conjecture 4, and neither a construction nor a bound would decide it) (2026-12-27; author 14:24–15:27 UTC, referee 15:29–15:53 UTC, repairs 16:01 UTC; `W3/C4-AP.md`, files `W3/c4ap/`; referee `W3/C4-AP-REFEREE.md`, files `W3/c4ap-ref/`)\n"
"\n"
"- **Limits first.** Written; one author, one referee; not in Lean. Nothing here proves or refutes conjecture 4, and neither\n"
"  outcome of this line would decide it: the pinned bound pays for the output, so an all-pass rectangle contradicts nothing\n"
"  (C4.22), and (Q), (b) are only necessary conditions for pointwise Orthogonal Vectors reductions. The repair round was not\n"
"  re-read by the referee, so three repaired items are not results of the record: the limit of common-missed-set arguments\n"
"  is recorded in the author's weaker form B^(1/9 − o(1)) (the referee's reading gave c·B^(1/9), which the author disputes);\n"
"  the step \"a common missed set Φ gains |Φ|^q on C4.34\" was written out after the referee and has not been checked (no\n"
"  gain is stated as proved); the remark on the existence proof's high transfer is a lead in the author's judgement, not a\n"
"  result. Computations at small bases and at the three smallest TZ3 bases; asymptotic statements checked in writing only.\n"
"- **The targets and the verdict.** (Q) (C4.4): c > 0 and infinitely many b with an all-pass rectangle on valid lists with\n"
"  both sides at least 2^(b^c); (b) (C4.32): the same with one mask on each side and sides at least 2^(cb). [P] (b) ⇒ (Q);\n"
"  splitting by keys cuts an all-pass rectangle into at most ((b − 1)·2^b)² single-mask ones. The kill criterion, written\n"
"  before the leg: (K1) a bound on the smaller side that excludes sides 2^(cb), (K2) (Q) or (b) proved, (K3) the exact open\n"
"  statements and where each method stops. (K1) not met, (K2) not met, (K3) met: the line is closed.\n"
"- **Lemma FZ** [P, refereed]: if b^a divides a valid prefix x and 2a ≥ s + e + 2, the digit 0 is a forced digit of x; at\n"
"  2a = s + e + 1 it is not forced. Exhaustive at 32 ≤ b ≤ 67 (1,667,442 prefixes) and sampled at larger bases; the boundary\n"
"  mutant (2a ≥ s + e + 1) fails at all 22 boundary cases.\n"
"- **Lemma 2P** [P, refereed]: in two-part separated families with equal exponents at every prime of a part, a twin class meets\n"
"  the zero window in at most one suffix (s ≥ 10).\n"
"- **Theorem TZ** [P, refereed; a sufficient condition, not an equivalence]: in the three-part family TZ3 (b = P₁P₂Q pairwise\n"
"  coprime, P₁ ≥ 3), (Y0) and (X) together give all-pass, and single-mask, rectangles on valid lists; both statements are open.\n"
"  As families both sides are e^(Θ(b ln b)) when P₁ < b^(1/6); the smallest TZ3 base is 924 = 3·28·11 under the pinned\n"
"  criterion. The rectangle is EMPTY at the TZ3 bases computed: 924 and 1410 (at 1410 the referee checked every\n"
"  residue-compatible pair, 349,221), and at 1830 none of 2,000 random prefixes is duplicate-free. Lemma TZ (d) is proved in\n"
"  its literal form; the wider claim that nothing else forces a 0 or a repeat into D(x) on TZ3 is open.\n"
"- **(Y0)** (the referee's wording): let b = P·R with gcd(P, R) = 1, P ≥ 3, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋; is there an integer η\n"
"  prime to P such that, with y = R^s·η, the s lowest base-b digits of y² and the s lowest base-b digits of y³ are 2s pairwise\n"
"  distinct nonzero digits? Wanted: infinitely many b with P < b^(1/6) (e.g. P = 3). Proved for b = 2P, P prime ≥ 5, and b = 15\n"
"  only (Lemma G), where TZ3 needs P < b^(1/6); found by computer at every base where the search finished (P = 3 at the 16\n"
"  bases b = 102 to 4332, and at the TZ3 bases 924, 1410, 1830, 3354, 7872); not tested at b = 4593, 4665, 4998, 5664, 5997.\n"
"- **(X)** (the referee's wording): let b = P₁P₂Q (pairwise coprime, P₁ ≥ 3), e = L − 2s, B = b^s, U = b^(s+e),\n"
"  a₀ = ⌊(s+e+1)/2⌋, γ₂ = ⌈s/2⌉, α₂ = max(⌈e/3⌉, ⌈(s+e−γ₂)/2⌉, 2s+e−2γ₂), Mx = P₁^(2s+e)·P₂^(α₂)·Q^(a₀). For U/b ≤ x < U let\n"
"  D(x) list the common leading base-b digits (at most s) of (xB)² and (xB + B − 1)², then the same for the cubes. Given the\n"
"  2s nonzero digits E₀ of (Y0) and a residue r₁ mod b − 1, count the multiples x of Mx in [U/b, U) with x ≡ r₁ (mod b − 1),\n"
"  len(n²) + len(n³) = b for every n in [xB, xB + B), and D(x) without repeats inside {1, …, b−1} ∖ E₀. Wanted: count ≥ 2^(b^c)\n"
"  (for (Q)), or with set D(x) one prescribed H, ≥ 2^(cb) (for (b)), at infinitely many such b. Equivalently: many j in an\n"
"  interval with the ≈ s digits of K²j² and the leading ≤ s digits of K³j³ (K = Mx/b^(a₀)) pairwise distinct inside a\n"
"  prescribed set of b − 1 − 2s digits.\n"
"- **Proposition SF** [P, refereed with its own enumeration]: every separated family has smaller side below 2.9·B^(1/3); some\n"
"  reach about 1.4·B^(1/3) (b = 252). The extremal families are dead on valid lists: SF bounds families, not live sides.\n"
"- **The bound side.** No bound on the smaller side below what C4.34 allows (about B^(1/2)) was found. Arguments that use only\n"
"  a common set missed by every window cannot go below B^(1/9 − o(1)) (the author's form; see the limits). The extremal\n"
"  columns of C4.13 (kB/3) are dead on valid lists [P]. The gain of a common missed set Φ on C4.34 is written out but not\n"
"  checked.\n"
"- **Where the record's counting methods stop short of (X)** (the referee's wording): the existence proof counts over all\n"
"  roots, or progressions of step at most b, in prime-power bases; EX.18 to EX.21 cover other digit positions over all roots.\n"
"  The author's lead [J]: at b = 2^k the existence proof's high transfer admits head depth s with the inventory of Z₀; what is\n"
"  missing even there is a start at bounded depth for an inventory missing about b/5 labels, and the domain (multiples of Mx)\n"
"  and the bases (three coprime parts) stop it besides.\n"
"- **Model** [J]: in a random-digit model both sides of TZ3 are nonempty for (Q) from about b ≈ 7.5·10³ and for (b) from about\n"
"  b ≈ 4.9·10⁹. A model figure only.\n"
"- **Data** [C]. Largest all-pass rectangles on complete valid lists (exhaustive unless capped): smallest side at most 7 at\n"
"  b ≤ 30 (2, 1, 2, 1, 2, 2 at b = 10, 12, 13, 14, 17, 18; 3, 5, 5 at 20, 22, 24; at least 7, 5, 5, 5 at 25, 28, 29, 30, where\n"
"  the search stopped at its cap); single mask at most 2 × 2 at b ≤ 30 (re-checked with the pinned test) and smaller side at\n"
"  most 3 at b ≤ 40. The referee recomputed the TZ3 data (924, 1410, 1830) and the small-base share at b = 138, not the\n"
"  all-pass maxima at b ≤ 40.\n"
"- **Slips.** The author: detached starts without an execute bit, a run stopped by PID at 4.2 GB, no memory bound on the second\n"
"  machine (a rule breach), shared busy counts, inline Python without the full wrappers, scripts replaced while drivers ran.\n"
"  The referee: one first run without a memory cap stopped by PID, six runs after one busy count, a first enumeration that\n"
"  missed families (fixed in a copy). No computed claim lost its evidence except the five untested (Y0) bases.\n"
"\n")
t = get(E); i = t.index("## C4.34 "); files[E] = t[:i] + C35 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.35 above C4.34", "times": 1})

Z18 = (
"## Z12.18 Conjecture 1 beyond prime powers, on paper: a constant lower bound on every whole prime-power component would suffice (contributed by Lumen; pull request 202, issue 201; a written argument read by two referees here, no error, no counterexample; five Lean files compiled here unmodified, carrying local arithmetic and the logical consequences, the analytic steps and the assembly hypotheses there or absent; conditional; NOT a theorem of the record and not an existence theorem; nothing effective; nothing at b = 2ℓ) (2026-12-27; `contrib/lumen/linear-guard/`; checks `contrib-checks/pr202/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-27d.md`; Lean compile `contrib-checks/compile-2026-12-27d/`)\n"
"\n"
"- **Limits first.** A written argument by the contributor, read by two independent referees (A line by line with every\n"
"  inequality recomputed in exact arithmetic; B rebuilt from the cited sources with programs of its own, mutants fail): no\n"
"  error, no counterexample. Conditional on: (1) the census of Z12.15 read as text, with its known gap G1; (2) changes of\n"
"  statements and calls that are written and not compiled (the clearing hypothesis passed down to the replacement of\n"
"  `clear_dyadic`; the use of `high_first` in `independent_bound` replaced by the weighted drift; the ratio and retention\n"
"  fields of Z12.16 and Z12.17); (3) `BridgeInput` as in Z12.15; (4) the cited inputs (Proposition TV, the weighted\n"
"  consumer, the start counts of `joint-retention`, the separation of `band-ratio`, the retention test); (5) the cut window\n"
"  as read from the earlier cross-reading, not from the compiled sources. Not a theorem of the record; no existence theorem;\n"
"  nothing effective; nothing at b = 2ℓ or at any base with a whole component below the constant K.\n"
"- **The statement the record may state** (both verdicts): there are constants K, N, not effective, with\n"
"  K ≥ max(2^200, e^(4C₀/η)) (C₀ = 100000001, η the proof's mixing parameter, η ≤ 1/20, so K ≥ e^(8·10⁹)), such that every\n"
"  b ≥ N with b mod 4 ≠ 3, b mod 5 ≠ 1 and every whole prime-power component p^(v_p(b)) ≥ K WOULD have a nice number, under the\n"
"  conditions above. Consequences (proved implications in Lean, `multiples`, `progression`, given that conditional assembly as\n"
"  a hypothesis): every positive multiple of M = 20(N+1)(K!)^K; a set of bases of positive LOWER density, at least\n"
"  (1/4 + 1/D₂)(3/5 + 1/D₅)·Π_{p<K, p≠2,5}(1 − 1/p + 1/D_p) with D_p the least power of p that is ≥ K (K ≥ 6; referee B).\n"
"  The η-free special case: every admissible b ≥ 2^120000 all of whose whole components satisfy A_p^40 ≥ b, with any number\n"
"  of components.\n"
"- **The three mechanisms.** The guard: the cut window gives 4a ≥ ηb once ηb ≥ 20, so a component above e^(4C₀/η) clears every\n"
"  small frequency at every cut, even below the fortieth root of b. The low side: the start needs only a constant scale\n"
"  (Λ ≥ 2^64 from a component ≥ 2^200), and the divisor loss of Proposition TV is charged to each component separately, so the\n"
"  number of components does not enter. The transfer, a paper replacement: the drift summed over the depth is geometric once\n"
"  every component exceeds 2^96 and is below the budget at 2^200, with no factor b, τ(b) or number of components.\n"
"- **Referee A.** Every inequality in exact arithmetic: the guard on 12,709,324 cuts over six values of η, least ratio\n"
"  4a/(ηb) = 1.107, both mutants fail; the clearing criterion on 2,392,000 cases; the per-mode survival exhaustively (largest\n"
"  Pr·J = 3 against the 7 used); the drift bound per inventory, T_1152 = 2^(−4608); the mutant c = 2^96 diverges; the 25 rows\n"
"  against the assembly (no row needs a component bound in terms of b); the density by exact counts over one period at\n"
"  K = 6, 8, 10.\n"
"- **Referee B.** `FIRST.md` written before reading; the guard to b = 2·10⁵ at five values of η (worst ηb/a 3.615); the\n"
"  clearing criterion on 31,059 cases (its mutant fails 82 times); an exact toy model of the transfer with the product\n"
"  structure over the components (0 mismatches of the per-mode probability with the product over primes); its attempt at a\n"
"  counterexample with many components near the constant fails (components near 2^96 diverge, at 2^110 and above the sum is\n"
"  below 1/1000); the density formula against its own enumeration for K = 6 to 10.\n"
"- **Slips of the notes** (none load-bearing): \"at most seven classes\" where at most four occur; L ≥ (b−2)/5 where (b−1)/5\n"
"  holds; a 2^200 that is not needed for the divisor bound; a wording gap at the hypothesis of Proposition TV (it needs\n"
"  m ≥ 192, i.e. i ≥ 1152, stated elsewhere).\n"
"- **What must not be said** (both verdicts): a theorem; an effective K or N; anything about a base with a whole component\n"
"  below K (b = 2ℓ, 3ℓ, a bounded component such as v₂(b) = 1); that the compiled transfer chain (`block_step`, `transfer`)\n"
"  holds at components of constant size: it does not, and the notes do not claim it.\n"
"- **Not read.** Referee A: the port's sources, the proof of Proposition TV, the Lean bodies of Z12.16 and Z12.17, the checks of\n"
"  pull requests 198 and 200; referee B: the port (the cut window), the proofs of TV and of the weighted consumer, the start\n"
"  counts of pull request 198, the SceneAG branch count. Slips of the referees: two runs of A ended by their own timeouts;\n"
"  one of B's mutants (β = me) was not discriminating, said so.\n"
"- **Compile.** The five files (`Guard`, `Clearing`, `Components`, `Transfer`, `Family`) compile unmodified against our Lean and\n"
"  Mathlib, warnings as errors; the 18 public theorems depend on subsets of propext, Classical.choice and Quot.sound; the\n"
"  assembly is the explicit hypothesis `assembly` of `cutoff` and `progression`.\n"
"- **Effect on the open list** (conditional, on paper): 3(d1) answered; 3(d2) answered for components at least K, open below K;\n"
"  3(d3) untouched.\n"
"\n")
t = get(E); i = t.index("## Z12.17 "); files[E] = t[:i] + Z18 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.18 above Z12.17", "times": 1})

PP = "PUBLIC/publish.py"
t = get(PP); a = t.index('    ("W3/C4-WQR.md"'); e = t.index("\n", a) + 1
files[PP] = t[:e] + ("    # C4.35 (the report, its referee's report, both folders whole; not BRIEF-C4AP*.md)\n"
    '    ("W3/C4-AP.md", "W3/C4-AP.md"), ("W3/C4-AP-REFEREE.md", "W3/C4-AP-REFEREE.md"), ("W3/c4ap", "W3/c4ap"), ("W3/c4ap-ref", "W3/c4ap-ref"),\n') + t[e:]
rep(PP, '                    "contrib-checks/pr202/", "contrib-checks/compile-2026-12-27d/",\n',
        "                    # an empty output file of a run that hit its timeout\n"
        '                    "contrib-checks/pr202/A/out.txt",\n'
        "                    # the compile report names another agent's work on the second machine; held back for the coordinator\n"
        '                    "contrib-checks/compile-2026-12-27d/REPORT.md",\n')
rep(PP, '"C4.33", "C4.34", "Z12.9"', '"C4.33", "C4.34", "C4.35", "Z12.9"', log=False)
rep(PP, '"Z12.16", "Z12.17", "F12S.23"', '"Z12.16", "Z12.17", "Z12.18", "F12S.23"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Claimed: nothing open. Under check: the contribution"); z = t.index("In work here: (i) a machine check", a)
files[OP] = t[:a] + "Claimed: nothing. Under check: nothing. " + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "1(e) claimed/under check", "new": "nothing/nothing", "times": 1})
t = get(OP); a = t.index("In work here: (i) a machine check of the candidate for bases with large"); z = t.index("Existence at prime powers is", a)
seg = t[a:z]
assert "(ii) conjecture 4" in seg
new = seg.replace("In work here: (i) a machine check", "In work here: a machine check")
k = new.index("; (ii) conjecture 4")
new = new[:k] + ". " 
files[OP] = t[:a] + new + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": seg, "new": new, "times": 1})
rep(OP, "Z12.15 to Z12.17. Pull requests\n  46 to 200 are checked and recorded; every\n  claim up to issue 199 was delivered",
        "Z12.15 to Z12.18. Pull requests\n  46 to 202 are checked and recorded; every\n  claim up to issue 201 was delivered")
rep(OP, "conditional, not compiled, not a theorem of the record (`contrib/lumen/band-ratio/`; `EXPERIMENTS.md` Z12.17).\n",
    "conditional, not compiled, not a theorem of the record (`contrib/lumen/band-ratio/`; `EXPERIMENTS.md` Z12.17).\n"
    "- **Every whole prime-power component above a constant** (contributed by Lumen, pull request 202, checked twice here:\n"
    "  `contrib-checks/pr202/`): a written argument with five Lean files of local arithmetic; it extends the candidate Z12.15 on\n"
    "  paper to every admissible b ≥ N all of whose whole prime-power components are at least a constant K ≥ e^(8·10⁹) (K, N not\n"
    "  effective); conditional on the census with its known gap, on rewirings not compiled and on cited inputs; not a theorem of\n"
    "  the record (`contrib/lumen/linear-guard/`; `EXPERIMENTS.md` Z12.18).\n")
t = get(OP); a = t.index("(b) a single-mask all-pass\n   rectangle with sides at least 2^(c·b) at infinitely many b, or a bound that excludes one (in work here):")
z = t.index("(c) any lemma toward the bound of", a)
files[OP] = t[:a] + ("(b) a single-mask all-pass\n"
    "   rectangle with sides at least 2^(c·b) at infinitely many b, or a bound that excludes one. Known: the bound of C4.34\n"
    "   (contributed; it holds for every all-pass rectangle on valid lists, says something only from b ≈ 445 at pinned lengths and\n"
    "   allows sides up to about B^(1/2)); every separated family has smaller side below 2.9·B^(1/3) (C4.35); on real lists at small\n"
    "   bases all-pass rectangles are tiny (single mask at most 2 × 2 at b ≤ 30); in one three-part family a construction is\n"
    "   reduced to two exact open statements, (Y0) and (X) (`W3/C4-AP.md` §1.1; items 8 and 9 below), and its rectangle is empty\n"
    "   at the bases computed (C4.35); ") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 1 (b)", "new": "rewritten", "times": 1})
rep(OP, "The targets that would change the record most, each with the item below that carries the definitions and the state. A claim\nnames the item (for example `claim: P16`).\n",
    "The targets that would change the record most, each with the item below that carries the definitions and the state. A claim\nnames the item (for example `claim: P16`).\n\n"
    "First, what would turn the candidates on paper for bases with large prime-power components (Z12.15 to Z12.18) into theorems:\n"
    "a machine check of the generalised existence proof with the family in place (in work here for the families with large\n"
    "components, items 3(b) and 3(d)); the transfer by weighted drift at components of constant size (Z12.18) is written only and\n"
    "not part of that check.\n\n")
t = get(OP); a = t.index("(d) bases all of whose prime-power components are\n   large. A candidate on paper"); z = t.index("4. **The middle digits**", a)
files[OP] = t[:a] + ("(d) bases all of whose prime-power components are\n"
    "   large. A candidate on paper, read as text, not compiled, not a theorem of the record: each of the four places is replaced\n"
    "   by statements proved for these b. For b = p·q (p < q primes, pq ≡ 1 mod 4, pq ≢ 1 mod 5) with q < p⁹ every lemma was read\n"
    "   by two referees (Z12.15); contributed extensions on paper: to q ≤ p³⁹ (Z12.17), to two to nine whole components above\n"
    "   b^(1/10), even bases included (Z12.16), and to every admissible b ≥ N all of whose whole components are at least a\n"
    "   constant K (Z12.18; K ≥ e^(8·10⁹)). All of it is conditional on the census of the remaining steps with its one known gap\n"
    "   and on wirings of the package's declarations that are described and not compiled. On it: (d1) **to be compiled**: the\n"
    "   case of components above a constant is answered on paper, conditionally (Z12.18); what remains is the machine check above;\n"
    "   (d2) **a whole component below the constant K**, where the clearing and the transfer of Z12.18 stop: b = 2ℓ is the first\n"
    "   case (targets (a) and (b) above), and every base with a bounded component such as v₂(b) = 1; (d3) **an effective\n"
    "   threshold**: K ≥ e^(8·10⁹), and N is not effective at all (the candidate's threshold is at least 2^120000).\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 3(d)", "new": "rewritten", "times": 1})
rep(OP, "7. **A measured saving at base 64** (2(g), 4): a listing method that does the base-64 join in fewer pair tests than the\n   plain join, by measurement. The asymptotic methods on record save nothing at any computable base (C4.2).\n",
    "7. **A measured saving at base 64** (2(g), 4): a listing method that does the base-64 join in fewer pair tests than the\n   plain join, by measurement. The asymptotic methods on record save nothing at any computable base (C4.2).\n"
    "8. **(Y0) at P = 3** (item 1 (b); C4.35): for b = 3R with 3 ∤ R, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, is there an integer η prime to 3\n"
    "   such that, with y = R^s·η, the s lowest base-b digits of y² and of y³ are 2s pairwise distinct nonzero digits, at\n"
    "   infinitely many such b? Elementary; proved only for b = 2P (P prime ≥ 5) and b = 15; found by computer at every base where\n"
    "   the search finished. Settling it gives or denies one half of a construction of all-pass rectangles; it decides nothing\n"
    "   about conjecture 4 itself.\n"
    "9. **(X)** (item 1 (b); stated exactly in `W3/C4-AP.md` §1.1): for b = P₁P₂Q (pairwise coprime, P₁ ≥ 3), count the multiples\n"
    "   x of one modulus Mx in [U/b, U), in one class mod b − 1, whose list D(x) of common leading digits of the squares and\n"
    "   cubes of the ends of [xB, xB + B) is duplicate-free inside a prescribed set of b − 1 − 2s digits; wanted: at least\n"
    "   2^(b^c) of them (or 2^(cb) with one prescribed set) at infinitely many b. With (Y0) it gives all-pass rectangles\n"
    "   (C4.35, Theorem TZ); it decides nothing about conjecture 4 itself.\n")
rep(OP, "every place is replaced on paper, a candidate not\n  compiled, Z12.15 to Z12.17;", "every place is replaced on paper, a candidate not\n  compiled, Z12.15 to Z12.17, and on paper also when every whole component is above a constant, Z12.18;")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "  bound. `W3/C4-WQR.md`, `W3/C4-WQR-REFEREE.md`.\n",
    "  bound. `W3/C4-WQR.md`, `W3/C4-WQR-REFEREE.md`.\n"
    "- [P/J] **All-pass rectangles on valid lists, a construction or a bound that excludes large ones (C4.35).** Neither outcome\n"
    "  would decide conjecture 4. A three-part separated family TZ3 reduces (Q) and statement (b) of C4.32 to (Y0), proved only for\n"
    "  b = 2P and b = 15 and found at every base where the search finished, and a prefix count (X) that no counting method in the\n"
    "  record reaches (they count over all roots, or progressions of step at most b, in prime-power bases, or at other digit\n"
    "  positions); its rectangle is empty at the bases computed. On the bound side nothing below the B^(1/2) of C4.34; arguments\n"
    "  that use only a common set missed by every window stop at B^(1/9 − o(1)). On real lists at b ≤ 30 the largest all-pass\n"
    "  rectangles have smaller side at most 7. `W3/C4-AP.md`, `W3/C4-AP-REFEREE.md`.\n")

RM = "PUBLIC/README.md"
t = get(RM); o = "single-mask all-pass rectangles with sides 2^(c·b)."; assert t.count(o) == 1, t.count(o)
files[RM] = t.replace(o, o + " In one three-part family of valid lists a construction of all-pass rectangles reduces to two exact open statements, (Y0) and (X), and the rectangle is empty at the bases computed; no bound below C4.34's was found (C4.35; ours, written, refereed once; neither outcome would decide conjecture 4).")
LOG.append({"file": RM, "line": t[:t.index(o)].count("\n") + 1, "old": o, "new": "+ C4.35 sentence", "times": 1})
rep(RM, "both contributed and conditional on wirings not compiled; read as text, not compiled, not a theorem of the record.",
        "both contributed and conditional on wirings not compiled; read as text, not compiled, not a theorem of the record. A further contributed argument (Z12.18, checked twice) would extend it on paper to every admissible base above a threshold all of whose whole prime-power components are at least a constant K ≥ e^(8·10⁹), under the same kind of conditions; K and the threshold are not effective, and nothing is said at b = 2ℓ.")
RS = "PUBLIC/RESULTS.md"
rep(RS, "conditional, not compiled: `contrib/lumen/band-ratio/NOTES.md`, `contrib/lumen/joint-retention/NOTES.md`)",
        "conditional, not compiled: `contrib/lumen/band-ratio/NOTES.md`, `contrib/lumen/joint-retention/NOTES.md`; and, on paper, to every admissible base above a threshold all of whose whole prime-power components are at least a constant K ≥ e^(8·10⁹), contributed, conditional, not compiled, K and the threshold not effective: `contrib/lumen/linear-guard/NOTES.md`)")
t = get(RS); n3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert n3 != t; files[RS] = n3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.35 recorded (ours; written, refereed once, repaired; line closed): all-pass rectangles reduced in TZ3 to (Y0) and (X), neither settled. Z12.18 recorded (pull request 202, Lumen, checked twice, compiled): the candidate on paper for every whole component above a constant, conditional, not a theorem).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 157):** C4.35 and Z12.18 recorded (notes 157, 158); pointers C4.32, C4.22, C4.4, Z12.15 to Z12.17; OPEN (1(e), contributed list, lead paragraph, item 1 (b), 3(d), new items 8, 9, P13), DEAD-ENDS, README, RESULTS; publish.py; compile report 27d held back; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 157 done).** C4.35, Z12.18 recorded; OPEN, DEAD-ENDS, README, RESULTS; publish.py (C4-AP COPY;\n"
    "  pr202 A/out.txt and compile-2026-12-27d/REPORT.md excluded); log `RECORDER-SCRATCH/clerk-2026-12-27i.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r157_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
