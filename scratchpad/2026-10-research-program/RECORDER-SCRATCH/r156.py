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
CC = "compile `contrib-checks/compile-2026-12-27c/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-27c.md`"
C34 = (
"## C4.34 Conjecture 4: a bound on rectangles in which every suffix has a digit missing from the middle window: for b ≥ 2, s ≥ 1, e ∈ {0, 1}, L = 2s + e, B = b^s, X ⊂ [0, b^e·B), Y ⊂ [0, B), if each y ∈ Y has a digit f(y) that occurs at none of the positions L, …, L + s − 1 of (xB + y)³ for any x ∈ X, then |X|·|Y| ≤ b^(e+2)·B·τ(B)·(122·b⁵)^(1+⌈log₂ s⌉); it applies to every all-pass rectangle on valid lists and says something only at large bases (at pinned lengths from b = 437) (contributed by Lumen; pull request 196, issue 195; written, checked twice; ten local lemmas in Lean, compiled here unmodified, none stating the bound; NEITHER a proof NOR a refutation of conjecture 4) (2026-12-27; `contrib/lumen/missing-digit/`; checks `contrib-checks/pr196/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** Written, checked twice; the ten Lean lemmas are local arithmetic and none states the bound or anything\n"
"  about digits of cubes. True at every base, it says something only at large bases (below). It allows sides up to about\n"
"  B^(1/2), so it does NOT exclude all-pass rectangles with sides 2^(c·b): it answers the \"or a bound\" half of open statement\n"
"  (b) of C4.32 only in the sense that a bound exists. Nothing on the construction half of (b), on (Q), on listing or on\n"
"  conjecture 4. No test can reach the bound itself: it is far from binding at every size a program reaches.\n"
"- **The route** (§2 to §4, re-derived by both referees with every constant): the affine dependence of the window digits on j,\n"
"  a common offset after T rows, the cyclic count h(M − h)/N² ≤ 1/(4D²), the root count, the one-step factor 121.5·b⁵·T, and a\n"
"  schedule of 1 + ⌈log₂ s⌉ halvings with its number of tests.\n"
"- **The application** (derived by both from the pinned definitions): the window is the same positions; for s ≥ 1 the first\n"
"  forced digit is y² mod b, and the last clause of `JoinPasses` keeps it out of every passing window, so f(y) = y² mod b; a\n"
"  suffix with b ∣ y never passes. So every all-pass rectangle on valid lists obeys the bound, for any masks. At prime-power\n"
"  bases the same lines give 122·b⁸·B (the sum over proper divisors is below b), stronger than the 122·b⁹·B stated.\n"
"- **Where it says something** (exact integers, both referees): at the pinned lengths the bound is weaker than the trivial\n"
"  |X|·|Y| ≤ b^e·B² at every base b ≤ 436 and at 438, 440, 442, 444, and stronger at 437, 439, 441, 443 and at every base from\n"
"  445 on (computed to 20,000 by referee A, to 5,000 by referee B). The bound on the smaller side is below the trivial B from\n"
"  b = 457. The exponent of B on the smaller side is 0.940 at b = 500, 0.746 at 1000, 0.636 at 2000, 0.559 at 5000, 0.517 at\n"
"  20,000. With s free the bound needs s ≥ 105 at b = 2, 56 at b = 10, 47 at b = 100, 44 at b = 1000. The prime-power bound\n"
"  says something from the pinned base 103.\n"
"- **Compile.** `Digit.lean` (namespace `Lumen.Missing`, ten lemmas) compiles unmodified against Lean 4.36.0 and Mathlib\n"
"  `fc4f59e5`, warnings as errors; every theorem depends on a subset of propext, Classical.choice and Quot.sound.\n"
"- **Tests** (the referees' own programs; the contributed scripts read, not run). The application on real data: 766,734 valid\n"
"  pairs at bases 7 to 40 and 201,714 passing pairs at bases 2 to 26: y² mod b is never in a passing window and no pair with\n"
"  b ∣ y passes; the largest all-pass rectangles found are tiny (2 × 2 at b = 10, 3 × 6 at b = 20, 642 × 1 at b = 25). The\n"
"  one-step estimate on real cube residues; the cyclic count exhaustively (1,112 cases); the schedule in exact integers (8,360\n"
"  and 3,108 cases) and by valuations (2,118,602 runs, the number of tests attained): no failure. The mutants fail as they must\n"
"  (the difference formula without the factor 3, the period T/p, the root bound without the factor 2, the constant 1/(8D²));\n"
"  one mutant of the lower bound did not fail, so that step is tested only as stated.\n"
"- **Small points** (none changes a statement): \"T ∣ B/K since BC ∣ K²(B/K)\" and \"N/b is an integer at least 2\" are terse but\n"
"  right; \"assume s ≥ 2\" is harmless (s = 1 is the trivial bound); one referee notes that the prefix count of a terminal\n"
"  rectangle can be taken as ⌈B/(b·H)⌉, which would save up to a factor b.\n"
"- **Slips of the check.** Referee B looked at its detached run against the one-look rule (eighteen reads of its output, two\n"
"  process listings and one copy before it was due); referee A read the notes before writing its own first derivation, two of\n"
"  its runs on the second machine ended by their own timeouts, and it made one instant inline edit without the wrapper; the\n"
"  harness declined the compile agent's write of its report, which the coordinator recorded from the returned text.\n"
"\n")
C33 = (
"## C4.33 Conjecture 4, the size bound at s = 1 with a moderate constant at every base: for every b ≥ 2, X ⊂ [b, b²), Y ⊂ [0, b) with |Y| ≥ 2 and the digit ⌊(xb + y)³/b³⌋ mod b constant on X for each y, |X|·|Y| ≤ 10000·b^(4/3); the open range of C4.31 is closed (contributed by Lumen; pull request 194, issue 193; written, checked twice by the two referees of C4.31; the finite comparison recomputed twice in exact fractions; nine local lemmas in Lean, compiled here unmodified; NEITHER a proof NOR a refutation of conjecture 4) (2026-12-27; `contrib/lumen/common-shifts/`; checks `contrib-checks/pr194/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** Written; checked twice (one referee followed the text, one rebuilt it from the definitions). The nine Lean\n"
"  lemmas are local identities and inequalities; the counting (the rank reduction, §2, the root counts, the Chinese remainder\n"
"  step, the divisor choice, (10), the application to the sets) is NOT in Lean. Both referees are the two referees of C4.31 and\n"
"  rely on their own earlier checks of C4.31, C4.23 and the three facts of C4.25 §3. Two of referee B's tests were vacuous on\n"
"  real data (below). Nothing for one column (the bound fails there, C4.28); nothing on listing.\n"
"- **The statement and what it rests on.** C4.23 for b ≤ 209; C4.31 outside its open range; inside it, a violation gives the\n"
"  reduction (1): b ≥ 2,162,160, T > √b, 161 ≤ n < 10·b^(1/3), n > 89·b^(1/12), 1000b < m ≤ 112·b^(5/4) (from C4.31 (2) with\n"
"  τ(b) ≤ 9·b^(1/4)), and τ(t) ≤ 4·t^(1/3) for every t (supremum 3.527, at t = 2520); each clause follows from the open range and\n"
"  a violation, and nothing is lost.\n"
"- **The route, section by section** (both referees re-derived every step). §2: every hypothesis of the cover estimate (8), (9)\n"
"  of C4.31 holds for the sub-rectangle X × Y₀; it needs neither a violation by the sub-rectangle nor n₀ ≥ 161; the endpoint\n"
"  terms come to 0.512 < 0.52 at every b, and mn₀ ≤ 3920·b^(4/3). §3: T³ divides the three-row determinant because each row\n"
"  carries one common w = 6jr, with no coprimality needed; at most 665 codes, m ≤ 666b. §4: the integer generators of the rays\n"
"  satisfy the same congruence, so the determinant bound holds for them; nL_q ≤ 48q; 1152·b^(4/3). §5: the large rank-one\n"
"  classes lie on one line; (6); (7) by the Chinese remainder theorem. §6: the root counts, the divisor choice (the removed part\n"
"  is at most Q, so D ≥ S) and the product discount. §7: 10 + 1152 + 480 + 7200 = 8842 < 10000.\n"
"- **The finite comparison (10)**, recomputed in exact fractions by both referees with their own programs: the sixth root is\n"
"  1764.14, under the 1800 used, with the tails proved (p ≥ 64; k ≥ 40). Without the discount at j = k the same product is\n"
"  142,816: the choice of the divisor is what makes the budget hold.\n"
"- **Why the factor (1 + H(t_y))^(2/3) of C4.31 does not appear:** no single column's shift count is used; the local factors grow\n"
"  linearly in k against p^(k/3), uniformly in b and in the number of prime factors.\n"
"- **Compile.** `Shifts.lean` and `Rank.lean` compile unmodified (after the five files of C4.28) against Lean 4.36.0 and Mathlib\n"
"  `fc4f59e5`, warnings as errors; the nine theorems depend on subsets of propext, Classical.choice and Quot.sound. One point:\n"
"  `minor` models the remainder as a multiple of T², while in a class it is a multiple of Tq only, so the lemma is less general\n"
"  than the step it is cited for; the written one-line computation is right in general.\n"
"- **Tests** (referee B's own programs; the contributed scripts read, not run). Real floors at every base 6 to 60: 20,362\n"
"  rectangles, 251,813 error coordinates, 76,886 normalised vectors: no failure of (2), (3) or the multiplicity bound (the\n"
"  mutant without gcd(6, q) fails 19 times); 27 rank-two classes: no failure, and loose (largest nL_q/q = 1.05); 14,103 large\n"
"  rank-one classes: all on one line, (7) found in every instance. (9) and the divisor choice on 14,370 synthetic instances: no\n"
"  failure, the halved-root mutant fails. Two tests were vacuous on real data: every three-row determinant at these bases is\n"
"  zero (the rank is at most 2 there), so that step is tested only as an identity (20,000 random rows; the mutant T⁴ fails);\n"
"  and no synthetic rank-two plane was found, so that step rests on the derivation and the 27 real classes.\n"
"- **Refutation search.** Bases 1440, 1680, 2160, 2520 with progressions, multiples of b/T and suffixes near 0: the largest\n"
"  mn/b^(4/3) is 0.2204 (b = 2520, Y = {0, 1260}, m = 3779); with the earlier search at 256 to 1260 the largest value found\n"
"  anywhere is 0.3765. No search can reach b ≥ 2,162,160, where the new content lies.\n"
"- **Small points** (none changes a result): the integer step k_J < m ⇒ k_J ≤ m − 1 is implicit in §2; T ≤ b is used silently\n"
"  in §7; the determinant bound in §3 is strict only through j < b; \"48·6\" hides that the 6 is the multiplicity gcd(6, q) ≤ 6.\n"
"- **What follows.** With C4.23, C4.25, C4.29 and C4.30: the size bound at e = 1 with a moderate constant at every base and\n"
"  every block length s ≥ 1, |Y| ≥ 2: 1000 for s ≥ 2, 10000 at s = 1.\n"
"- **Slips of the check.** Referee A first copied its script to the home directory of the second machine and moved it into its\n"
"  own folder in the next command, nothing left outside; the harness declined the compile agent's write of its report, which\n"
"  the coordinator recorded from the returned text.\n"
"\n")
t = get(E); i = t.index("## C4.32 "); files[E] = t[:i] + C34 + C33 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.34, C4.33 above C4.32", "times": 1})
Z17 = (
"## Z12.17 The separation step for two scales of one base: `band_separate` (in Lean, local) replaces the single comparison of Lemma N12.5 and extends the candidate of Z12.15, on paper, for b = p·q from q < p⁹ to q ≤ p³⁹ (contributed by Lumen; pull request 200, issue 199; the lemma compiled here unmodified, both referees: sound; the extension conditional on a rewiring that is not compiled, on the census and on its known gap; NOT a theorem of the record; no existence theorem) (2026-12-27; `contrib/lumen/band-ratio/`; checks `contrib-checks/pr200/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** The lemma is local and in Lean (referee A: proved with gaps filled; referee B: proved as stated). §1 (which\n"
"  scales reach `separateAG`) is a reading of declarations by two routes, not compiled. The application is an extension of\n"
"  the candidate Z12.15 on paper: for b = p·q (pq ≡ 1 mod 4, pq ≢ 1 mod 5, b large) its range changes from q < p⁹ to q ≤ p³⁹,\n"
"  conditional on the rewiring below, on the census of the remaining steps by type and on its known gap G1. Not compiled; NOT\n"
"  a theorem of the record; no existence theorem. A compile with the family in place would settle the census, G1 and the wiring.\n"
"- **The lemma** (`Lumen.Band.band_separate`): for integers b ≥ 2, g ≥ 1, R = b^g, U = b^u, W = b^w, with b^σ·b^λ ∣ (R⁴²W)² and\n"
"  V = (R⁴²W)²/(b^σ·b^λ): if R⁴²W = UQ with Q > 0 and R⁷³⁰ ∣ Q, 0 < C < R⁷⁰⁰, |r|, |j| ≤ R, rU + jV ≠ 0, and (V ≤ U·R¹⁰ or\n"
"  r ≠ 0), then R⁴²W ∤ C(rU + jV). Both referees re-derived both cases by hand; the conclusion, the caps, the signs and the\n"
"  zero-coefficient guard are those of the consumer `separateAG`, and the guard here is weaker than the consumer's.\n"
"- **Which scales occur** (§1, both referees from the declarations, by two routes: the text of the generalised proof; the\n"
"  regenerated layer with the closure table): every V that reaches `separateAG` satisfies V ≤ U·R¹⁰ or is the scale of a\n"
"  `bandAI` band; R, U, W and the band's start and width are powers of the same b; `targetBandAH` has no user on the path, and\n"
"  no other producer was found. A reading of text, not compiled.\n"
"- **The window.** With this argument the second comparison works at exponents 25 to 28, and 28 is the largest (referee A's\n"
"  report says 26 to 28, from a strict inequality where the closed one suffices; nothing depends on it); the cap 700 has no\n"
"  slack against the short case.\n"
"- **The counterexample to the single comparison** (§3): correct in exact arithmetic at p = 5, q = 9,765,629 (prime), g = 1 and\n"
"  2, and at p = 13, q = 13¹⁰ + 4; it concerns the abstract interface only (those V are not band scales).\n"
"- **Where q < p⁹ entered** (§4): only through Lemma N12.5; every other threshold (the clearing lemma, the low start, the low\n"
"  transfer, the retained scale, the congruences) is served once p⁴⁰ ≥ b.\n"
"- **The rewiring.** The second comparison has to be carried from `ratiosAH` through `SceneAG.cross`, `SceneAG.lower`,\n"
"  `cube_fitAG` and `quadAG`, with the body of `separateAG` replaced; the notes describe it in words, referee A wrote out the\n"
"  list of declarations it changes; not in Lean, not compiled.\n"
"- **The joint version with Z12.16** (every whole component at least b^(1/40)): its margins were checked as arithmetic by the\n"
"  referees of this pull request; the steps of Z12.16 were checked at b^(1/10) only. Not a result of the record.\n"
"- **Compile.** `Separate.lean`, `Band.lean` and `Slack.lean` compile unmodified against Lean 4.36.0 and Mathlib `fc4f59e5`,\n"
"  warnings as errors; every theorem depends on a subset of propext, Classical.choice and Quot.sound. `band_separate` takes\n"
"  g ≥ 1 as a hypothesis; `Slack.lean` is not used by it.\n"
"- **Tests** (the referees' own programs; the contributed scripts read, not run). 234,324 signed tuples with the real exponents\n"
"  at the endpoints (V at U·R¹⁰ ± 1, U·R²⁸ ± 1, up to U·R⁸⁰⁰; C up to R⁷⁰⁰ − 1): no failure. Three mutants fail as they must:\n"
"  the guard removed; the cap raised to R⁷⁰²; the second comparison moved to 24 (an explicit instance at p = 2,\n"
"  q = 8,388,617). A scaled version of the lemma, exhaustively: 260,874 cases, no failure.\n"
"- **Small point.** Only two SceneAG branches consume the ratio (`cross`, `lower`), not three; the others pass the size\n"
"  alternative, where the second comparison is immediate.\n"
"- **Slips of the check.** None reported by either referee; the harness declined the compile agent's write of its report, which\n"
"  the coordinator recorded from the returned text.\n"
"\n")
Z16 = (
"## Z12.16 Bases with two to nine large prime-power components, even bases included: a joint retention rule (in Lean, local) and a low start and transfer from one whole component (written) extend the candidate of Z12.15, on paper, to b ≥ 2^120000, b mod 4 ≠ 3, b mod 5 ≠ 1, every whole prime-power component above b^(1/10) (contributed by Lumen; pull request 198, issue 197; the Lean lemmas compiled here unmodified; the written parts checked twice; the extension conditional on a wiring that is not compiled, on the census by type and on its known gap; NOT a theorem of the record; no existence theorem) (2026-12-27; `contrib/lumen/joint-retention/`; checks `contrib-checks/pr198/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** The retention rule, the discard counts, the pool term and the rate inequality are local results in Lean.\n"
"  The low start from one whole component and the transfer are written, checked twice (referee A: proved with gaps filled;\n"
"  referee B: proved, no unserved row). The application is an extension of the candidate Z12.15 on paper, conditional on: the\n"
"  wiring of the strengthened retention fields through the package's declarations up to the pool (in words only, read, not\n"
"  compiled); the census of the remaining steps by type, with its one known gap G1 (rows 1 to 13 at even bases with several\n"
"  components rest on it); the natural-number statements against the package's integers (a restated field must read\n"
"  gcd(R^15, |m|) < R⁵; a trivial cast adapter for the real tolerance). Not compiled; NOT a theorem of the record; no existence\n"
"  theorem; no effective threshold. Nothing for components at or below b^(1/10) from this alone (the joint version with Z12.17:\n"
"  see there); nothing for b = 2ℓ. A compile with the family in place would settle the census, G1 and the wiring.\n"
"- **The retention rule** (§2, in Lean, local). For every integer R ≥ 4: with t retained only if R ∤ t and gcd(R^15, t) < R⁵ (for\n"
"  the multiplier and for the shift), G ∤ 3·q·j·m·d whenever R^15 ∣ G and 1 ≤ q, j ≤ R²; under the actual selection tolerance\n"
"  at most 24·R^209 indices and 5·R^24 shifts are discarded; the normalised pool term is at most 58/R (exact counts for every R\n"
"  from 4 to 60: at most 14.01/R, so 58/R is safe and not sharp); `small_rate` holds with that constant. Both referees\n"
"  re-derived every step (the exclusion: R^15 would divide 3qj·gcd(R^15, m)·gcd(R^15, d) < 3R^14; τ(R^15) ≤ R⁴; the strip\n"
"  count 6E; the conversion from the real tolerance to integers).\n"
"- **The low start and the transfer** (§3, §4, written; both referees re-derived them): from one whole component, components at\n"
"  2 and 3 allowed (irregular digits, root counts 4 and 3, the three gcd bounds, the recurrences and the induction); the\n"
"  transfer with the refresh and split identities, Proposition TV used inside its proved range since 144(3 + s + m) ≤ sm, the\n"
"  kernel divisor 6, survival at most 7/L, per-step error at most b^(−4), total at most b^(−3).\n"
"- **The rows** (§5): no unserved row found for two to nine components, prime-power components or even bases; b mod 4 ≠ 3 and\n"
"  b mod 5 ≠ 1 are the sieve's conditions; both example families of §1 are right.\n"
"- **Compile.** `Retention.lean`, `Selection.lean`, `Pool.lean`, `Low.lean` (namespace `Lumen.Retention`) compile unmodified\n"
"  against Lean 4.36.0 and Mathlib `fc4f59e5`, warnings as errors; every theorem depends on a subset of propext,\n"
"  Classical.choice and Quot.sound. They prove the local inequalities only: not the low start's counting, not the transfer,\n"
"  not the family.\n"
"- **Tests** (the referees' own programs; the contributed scripts read, not run). The exclusion exhaustively by valuations at\n"
"  fourteen values of R from 4 to 36, split valuations included: no failure; the mutants fail as they must (threshold R⁶ at\n"
"  R = 6, 12, 15; the old rule alone at R = 6, 10, 12; q ≤ R³ at R = 6). The R = 385 witness (m = 5^15, d = 77^15·(385^10 + 1))\n"
"  is correct in exact integers, as a statement about the abstract interface. The strip count exhaustively at four moduli: no\n"
"  failure. The low start at 26 (base, component) cases with components 2^a, 3^a, 5^a and exact Fourier identities at small\n"
"  bases: no failure; the mutant Q = p^a fails.\n"
"- **Points the record carries** (none is an error of the submission): (1) the consumers are changed in words only (the wiring\n"
"  above); (2) the Lean statements are over the naturals, the package's retained multiplier and shift are integers: they agree\n"
"  on the path used, a restated field must read gcd(R^15, |m|) < R⁵, and the real tolerance needs a trivial cast adapter;\n"
"  (3) rows 1 to 13 at even bases with several components rest on the census with its known gap, as the candidate does;\n"
"  (4) one sentence in our own report on the candidate (that its Lemma N12.4 uses one large prime) was stale: corrected in\n"
"  `Z12/N12-LARGE-COMPONENTS.md` §1.\n"
"- **Slips of the check.** Referee B wrote its first derivation after reading the proof, and its first run stopped on its own\n"
"  bug and was rerun; the harness declined the compile agent's write of its report, which the coordinator recorded from the\n"
"  returned text.\n"
"\n")
t = get(E); i = t.index("## Z12.15 "); files[E] = t[:i] + Z17 + Z16 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries Z12.17, Z12.16 above Z12.15", "times": 1})
rep(E, "## C4.31 Conjecture 4 at e = 1, s = 1 (|Y| ≥ 2): a partial size bound with constant 10000:", f"## C4.31 Conjecture 4 at e = 1, s = 1 (|Y| ≥ 2) [{DAY}: its open range is closed, constant 10000 at every base, C4.33]: a partial size bound with constant 10000:")
old = "inside the open range of C4.31]"
rep(E, old, old + f" [{DAY}: superseded at s = 1 by 10000 at every base, C4.33]", n=2)
rep(E, "least 2^(c·b) at infinitely many b (necessary for any pointwise Orthogonal Vectors refutation, Lemma T′).",
       f"least 2^(c·b) at infinitely many b (necessary for any pointwise Orthogonal Vectors refutation, Lemma T′) [{DAY}: a bound is on record, C4.34: it says something from b ≈ 445 and allows sides up to about B^(1/2), so it does not exclude sides 2^(c·b)].")
rep(E, "`Z12/N12-CROSS-A.md`, `Z12/N12-CROSS-B.md`] (ours;", f"`Z12/N12-CROSS-A.md`, `Z12/N12-CROSS-B.md`] [{DAY}: extended on paper to two to nine prime-power components above b^(1/10), even bases included, Z12.16, and for b = p·q to q ≤ p³⁹, Z12.17; both conditional, not compiled] (ours;")

NR = "Z12/N12-LARGE-COMPONENTS.md"
rep(NR, "- N12.4 and N7.4's `small_rate` use one prime r with r^g ≥ R^(1/2) (the largest prime, q > √b). With three or more\n  components the largest may be below √b.\n",
        "- N12.4 and N7.4's `small_rate` use one prime r with r^g ≥ R^(1/2) (the largest prime, q > √b). With three or more\n  components the largest may be below √b.\n"
        "  [Coordinator's correction, 2026-12-27: N12.4's own proof (§2.3) already works with the complementary product over several primes; only `small_rate` used the large prime (found by the second referee of pull request 198; Z12.16 removes that use on paper).]\n")

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr194/", "contrib-checks/pr196/", "contrib-checks/pr198/", "contrib-checks/pr200/", "contrib-checks/compile-2026-12-27c/",\n', "")
rep(PP, '                    "contrib-checks/BRIEF-RECOMP.md",\n',
        '                    "contrib-checks/BRIEF-RECOMP.md",\n'
        "                    # it rebuilds the outside package's modified tree from a patch that is not public (same rule as Z12/n12-refA/port.py)\n"
        '                    "contrib-checks/pr200/A/port.py",\n')
rep(PP, '"C4.31", "C4.32", "Z12.9"', '"C4.31", "C4.32", "C4.33", "C4.34", "Z12.9"', log=False)
rep(PP, '"Z12.14", "Z12.15", "F12S.23"', '"Z12.14", "Z12.15", "Z12.16", "Z12.17", "F12S.23"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Claimed: nothing. Under check (contributed by Lumen;"); z = t.index("Existence at prime powers is\n", a)
files[OP] = t[:a] + "Claimed: nothing. Under check: nothing. In work here: nothing. " + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "1(e) under check", "new": "nothing", "times": 1})
rep(OP, "at bases b = p·q with both primes large a candidate on paper, not compiled, Z12.15. Pull requests\n  46 to 192 are checked and recorded; every\n  claim up to issue 191 was delivered",
        "at bases all of whose prime-power components are large a candidate on paper, not compiled, Z12.15 to Z12.17. Pull requests\n  46 to 200 are checked and recorded; every\n  claim up to issue 199 was delivered")
rep(OP, "computation and four auxiliary inequalities in Lean (`contrib/lumen/one-digit/`; `EXPERIMENTS.md` C4.31).\n",
    "computation and four auxiliary inequalities in Lean (`contrib/lumen/one-digit/`; `EXPERIMENTS.md` C4.31; its open range: C4.33).\n"
    "- **The size bound at one digit at every base** (contributed by Lumen, pull request 194, checked twice here: `contrib-checks/pr194/`):\n"
    "  for |Y| ≥ 2 at s = 1, |X|·|Y| ≤ 10000·b^(4/3) at every base; written, with a finite exact computation recomputed twice and\n"
    "  nine local lemmas in Lean, the counting in writing (`contrib/lumen/common-shifts/`; `EXPERIMENTS.md` C4.33).\n"
    "- **A bound on rectangles in which every suffix misses a window digit** (contributed by Lumen, pull request 196, checked twice\n"
    "  here: `contrib-checks/pr196/`): |X|·|Y| ≤ b^(e+2)·B·τ(B)·(122·b⁵)^(1+⌈log₂ s⌉), so for every all-pass rectangle on valid\n"
    "  lists; written, ten local lemmas in Lean; it says something only from b = 437 at pinned lengths and allows sides up to\n"
    "  about B^(1/2) (`contrib/lumen/missing-digit/`; `EXPERIMENTS.md` C4.34).\n"
    "- **A joint retention rule and a low side from one whole component** (contributed by Lumen, pull request 198, checked twice\n"
    "  here: `contrib-checks/pr198/`): local lemmas in Lean and a written low start and transfer; they extend the candidate Z12.15 on\n"
    "  paper to two to nine prime-power components above b^(1/10), even bases included; conditional, not compiled, not a theorem\n"
    "  of the record (`contrib/lumen/joint-retention/`; `EXPERIMENTS.md` Z12.16).\n"
    "- **A separation step for two scales of one base** (contributed by Lumen, pull request 200, checked twice here:\n"
    "  `contrib-checks/pr200/`): a local lemma in Lean; it extends the candidate Z12.15 on paper for b = p·q to q ≤ p³⁹;\n"
    "  conditional, not compiled, not a theorem of the record (`contrib/lumen/band-ratio/`; `EXPERIMENTS.md` Z12.17).\n")
rep(OP, "### High-value targets (2026-12-26; a judgement, highest first)", "### High-value targets (2026-12-27; a judgement, highest first)")
rep(OP, "rectangle with sides at least 2^(c·b) at infinitely many b, or a bound on the largest one (a bound is submitted, pull request 196, under check);",
        "rectangle with sides at least 2^(c·b) at infinitely many b, or a bound that excludes one: the bound on record (C4.34,\n   contributed) holds for every all-pass rectangle on valid lists, says something only from b ≈ 445 at pinned lengths, and\n   allows sides up to about B^(1/2), far above 2^(c·b);")
t = get(OP); a = t.index("2. **After the size bound** (2(g), 4)."); z = t.index("3. **A nice number in every large base that is not a prime power", a)
files[OP] = t[:a] + ("2. **After the size bound** (2(g), 4). The size bound at e = 1 holds at every base and every block length for |Y| ≥ 2 with a\n"
    "   moderate constant (P16 and P17 answered): 1000 for every s ≥ 2 (C4.23, C4.25, C4.29, C4.30); at s = 1, 1000 for b ≤ 209\n"
    "   (C4.23) and 10000 at every base (C4.33, contributed, written and checked twice, which closed the open range of C4.31; C4.26\n"
    "   and C4.27 gave it earlier with an astronomically large constant); in Lean with constant 1000 when |X| ≤ 100H or |Y| ≥ 11H,\n"
    "   H = b^(1/6)·√B (C4.28), and at s = 2 the last step from explicit hypotheses (C4.30). What is open and worth most on this line,\n"
    "   in this order: (i) **a Lean proof of the size bound for |X| > 100H, 2 ≤ |Y| < 11H** (the rest is in Lean, C4.28; at s = 2 the\n"
    "   last step is in Lean from explicit hypotheses, C4.30, the delivery of the hypotheses is not; at s = 1 the counting of C4.33\n"
    "   is not in Lean either: its nine Lean lemmas are local); (ii) on the proving side, the open statements (a) to (c) of item 1;\n"
    "   (iii) **the missing-digit bound at the bases a computer reaches**: C4.34 says nothing below b = 437 at pinned lengths; a\n"
    "   bound of its kind that beats the trivial one at b = 64 or at any base below 437 would be new. None of this decides\n"
    "   conjecture 4, which stays the one open conjecture of the twelve.\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 2", "new": "rewritten", "times": 1})
t = get(OP); a = t.index("(d) bases all of whose prime-power components are\n   large:"); z = t.index("4. **The middle digits**", a)
files[OP] = t[:a] + ("(d) bases all of whose prime-power components are\n"
    "   large. A candidate on paper, read as text, not compiled, not a theorem of the record: each of the four places is replaced\n"
    "   by statements proved for these b. For b = p·q (p < q primes, pq ≡ 1 mod 4, pq ≢ 1 mod 5) with q < p⁹ every lemma was read\n"
    "   by two referees (Z12.15); a separation lemma in Lean extends it on paper to q ≤ p³⁹ (Z12.17, contributed); a joint retention\n"
    "   rule in Lean with a low start and a transfer in writing extends it on paper to b ≥ 2^120000, b mod 4 ≠ 3, b mod 5 ≠ 1, with\n"
    "   two to nine whole prime-power components each above b^(1/10), even bases included (Z12.16, contributed). All of it is\n"
    "   conditional on the census of the remaining steps with its one known gap, and each extension on a wiring of the package's\n"
    "   declarations that is described and not compiled; a compile with the family in place would settle the census, the gap and\n"
    "   the wirings. Open on it: (d1) **components between b^(1/40) and b^(1/10)**: the margins of the two extensions together are\n"
    "   right as arithmetic, the steps of Z12.16 were checked at b^(1/10) only; (d2) **a component below the clearing threshold\n"
    "   b^(1/40)**, where the clearing lemma stops: this includes b = 2ℓ (targets (a) to (c) above) and every base with a small\n"
    "   prime-power component; (d3) **an effective threshold** for the family (the candidate's is at least 2^120000).\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 3(d)", "new": "rewritten", "times": 1})
rep(OP, "at b = p·q with both primes large\n  (q < p⁹) every place is replaced on paper, a candidate not compiled, Z12.15;",
        "at bases all of whose prime-power components\n  are large (b = p·q with q ≤ p³⁹, or two to nine components above b^(1/10)) every place is replaced on paper, a candidate not\n  compiled, Z12.15 to Z12.17;")
rep(OP, "for s ≤ 7 with constant 1000 at 2 ≤ s ≤ 7 (C4.29, C4.30), at s = 1 with 10000 for b < 2,162,160 (C4.31), and otherwise with the explicit,\n  astronomically large constant K = 2^(2^96035) of C4.27 (1000 at bases with its condition (A), and 1000 in Lean when |X| ≤ 100H or |Y| ≥ 11H, C4.28)",
        "for s ≤ 7 with constant 1000 at 2 ≤ s ≤ 7 (C4.29, C4.30) and 10000 at s = 1 (C4.33; 1000 at bases with condition (A) of\n  C4.27, and 1000 in Lean when |X| ≤ 100H or |Y| ≥ 11H, C4.28)")
rep(OP, "beyond 209, 1000 at 2 ≤ s ≤ 7 (C4.29, C4.30); at s = 1, 10000 for b < 2,162,160 (C4.31), and beyond that the explicit\n  K = 2^(2^96035) (C4.27), and 1000 at bases with its condition (A). What stays: a constant of moderate size at s = 1 in the open range\n  of C4.31 (high-value item 2).",
        "beyond 209, 1000 at 2 ≤ s ≤ 7 (C4.29, C4.30) and 10000 at s = 1 (C4.31, C4.33), and 1000 at bases with condition (A) of C4.27.\n  What stays: Lean for the sizes C4.28 does not cover (high-value item 2).")
rep(OP, "at b ≥ 210 with s = 1 it is 10000 for\n    b < 2,162,160 (C4.31) and beyond that explicit but astronomically large (K = 2^(2^96035), C4.27), 1000 holds there at every base with condition (A) of C4.27, and",
        "at b ≥ 210 with s = 1 it is 10000 at\n    every base (C4.31, C4.33), 1000 holds there at every base with condition (A) of C4.27, and")
rep(OP, "Open on this side: a\n    constant of moderate size at s = 1 in the open range of C4.31 (b ≥ 2,162,160 failing (A), 161 ≤ |Y| < 10·b^(1/3)); the\n    bound in Lean for those sizes;",
        "Open on this side: the\n    bound in Lean for |X| > 100H, 2 ≤ |Y| < 11H;")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "- [J] **The one-digit route of C4.31 beyond its range (the contributor's account).** At s = 1 its shift count still costs a factor\n  (1 + H(t_y))^(2/3) when T = b, unbounded along prime powers with growing exponent, so it stops at the open range of C4.31\n  (b ≥ 2,162,160 failing condition (A) of C4.27); confirmed as an account, not as a theorem. `contrib-checks/pr192/CHECK-A.md`, `CHECK-B.md`.",
        "- [J] **The single-column shift count at s = 1 (C4.31; the contributor's account).** A bound through one column's shift count\n  costs a factor (1 + H(t_y))^(2/3) when T = b, unbounded along prime powers with growing exponent (confirmed as an account,\n  not as a theorem); the range where it stopped was closed by a route that uses no single column's shift count (C4.33).\n  `contrib-checks/pr192/CHECK-A.md`, `CHECK-B.md`, `contrib-checks/pr194/CHECK-A.md`.")

RM = "PUBLIC/README.md"
rep(RM, "(C4.5–C4.31;", "(C4.5–C4.34;")
rep(RM, "at s = 1, 1000 for\n  b ≤ 209 and under condition (A) of C4.27, 10000 for 210 ≤ b < 2,162,160 (C4.31, contributed), and beyond that an explicit but\n  astronomically large constant (C4.27), with a stated open range (C4.31);",
        "at s = 1, 1000 for\n  b ≤ 209 and 10000 at every base (C4.31, C4.33, contributed; the counting in writing);")
rep(RM, "are there c > 0 and infinitely many bases with valid lists of at least 2^(b^c) entries each on which every pair passes?",
        "are there c > 0 and infinitely many bases with valid lists of at least 2^(b^c) entries each on which every pair passes? A bound on every all-pass rectangle on valid lists is on record (C4.34, contributed): it says something only from b ≈ 445 at pinned lengths and allows sides up to about B^(1/2), so it excludes neither (Q) nor single-mask all-pass rectangles with sides 2^(c·b).")
rep(RM, "replaced by statements proved for these b, each read by two referees; read as text, not compiled, not a theorem of the record (Z12.15).",
        "replaced by statements proved for these b, each read by two referees (Z12.15); extended on paper to q ≤ p³⁹ (Z12.17) and to two to nine prime-power components above b^(1/10), even bases included (Z12.16), both contributed and conditional on wirings not compiled; read as text, not compiled, not a theorem of the record.")
RS = "PUBLIC/RESULTS.md"
rep(RS, "a candidate on paper, each lemma read by two referees, read as text, not compiled, not a result: `Z12/N12-LARGE-COMPONENTS.md`)",
        "a candidate on paper, each lemma read by two referees, read as text, not compiled, not a result: `Z12/N12-LARGE-COMPONENTS.md`; extended on paper to q ≤ p³⁹ and to two to nine prime-power components above b^(1/10), even bases included, both contributed, conditional, not compiled: `contrib/lumen/band-ratio/NOTES.md`, `contrib/lumen/joint-retention/NOTES.md`)")
t = get(RS); n3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert n3 != t; files[RS] = n3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.33, C4.34, Z12.16, Z12.17 recorded (pull requests 194, 196, 198, 200, Lumen; each checked twice, compiled): size bound at s = 1 constant 10000 at every base; missing-digit bound (says something from b ≈ 445); Z12.15's candidate extended on paper (two to nine components above b^(1/10); q ≤ p³⁹), conditional, not compiled.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 156):** C4.33, C4.34, Z12.16, Z12.17 recorded (pull requests 194 to 200); pointers C4.31, C4.27, C4.26, C4.32, Z12.15; correction line in `Z12/N12-LARGE-COMPONENTS.md` §1; OPEN, README, RESULTS, DEAD-ENDS current; publish.py (exclusions, pr200/A/port.py out); not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 156 done).** C4.33, C4.34, Z12.16, Z12.17 recorded; N12 report correction line; OPEN, README,\n"
    "  RESULTS, DEAD-ENDS; publish.py; log `RECORDER-SCRATCH/clerk-2026-12-27h.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r156_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
