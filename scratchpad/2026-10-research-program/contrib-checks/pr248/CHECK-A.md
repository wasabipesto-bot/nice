# Pull request 248 (`contrib/lumen/deep-window/`), referee A

Brief `contrib-checks/BRIEF-CHECK.md`; assignment `ASSIGNMENTS-2026-12-29g.md` §248, with the parts of `-29b`, `-29d`
and `-26` it names. Working copy at `14d7c9b2`; `git diff 9f2f0633 HEAD -- contrib/lumen/deep-window` empty. Started
11:54 UTC, report written 12:13 UTC on 2026-12-29 (`date -u`). Files: `pr248/A/` (`FIRST.md`, written 11:55 UTC before
the proofs and `check.py` were read; `deepA.py`, my program from the Lean definitions; outputs `outWF.txt`,
`outSP.txt`, `outT.txt`, `outU.txt`, `out275.txt`). **Lean not compiled by me.** Referee B's files not read; the
folder of pull request 246 not read. Marks: [P] derived by me in writing, [R] read (place), [C] computed by my program
(exhaustive or not), [J] judgement. Conjecture 4 is OPEN; C4.55 is on paper, conditional, asymptotic, read here only.

## Verdict

**PROVED AS STATED (as finite statements; given the clean compile), with one difference of form in `deep_trial`.**
No error and no missing hypothesis found in the contribution. **In our report `W3/C4-FW.md`: no step is shown wrong
by the formalisation or by my computation; one wording slip in D5 (below), not a failing step.**

### Errors or gaps, contribution
1. **`deep_trial` quantifies over an existential set E, not over every output of the trial** [R `DeepTrial.lean`
   l. 39–42; P]. It says: there is a set E of at least L^m suffix values, each of which works. SUF⁺ step (3) draws
   uniformly among the allowed children; nothing in the statement says that the drawn e lies in E. The proof uses of
   e only e < p^(3s−3δ), e ≡ a (mod p^(2s)) and "zone-L letters of W(e, h₀) in A" (l. 48, 72), so the statement holds
   for EVERY such e, and "no dead end" at EVERY state is `suffix_sweep` + `children` (public theorems, any unit η, any
   i < m). So what D3 needs is proved by the public theorems with the assembly of `deep_trial`'s proof, not by the
   statement of `deep_trial` itself. My enumeration [C, below] confirms it for every filtered e. Repair (wording or
   Lean): "∀ e < p^(3s−3δ), e ≡ a, zone-L letters in A → ∃ u …" plus `children`/`suffix_sweep` for the walk. Not a
   mathematical gap; the record should cite the components for the trial's walk.
2. None other. `passes` asks more than the report on one side only (low words for every d ≥ 2; the pinned predicate
   uses d = 2, 3): harmless.

### Errors or gaps, our report (`W3/C4-FW.md`)
- **Wording slip, D5 (l. 180):** "The residue in (4) exists with u < b − 1 since Q^δp^(3δ) ≥ b·p^(2s)". The existence
  of u < b − 1 comes from Q^k·p^(3s−3δ) being a unit mod b − 1 (gcd(pQ, b − 1) = 1); the split inequality gives
  η < p^sQ^δ (hence y < B). Lean separates them (`affine` / `complete` for u; `fit` for the bound) [R `DeepFit.lean`
  l. 52–95; P]. The first reading (`C4-FW-REFEREE-A.md` §A, D5) already gives the right reason. Corrected line: "u < b − 1
  exists because Q^k·p^(3s−3δ) is a unit mod b − 1; η < p^(3s−3δ)(u + 1) ≤ p^s·Q^δ by Q^δp^(3δ) ≥ b·p^(2s)". No
  statement changes; a dated note is optional [J].
- **Sharpening, not an error:** the Setting's "eventually 3δ < s and 2k ≥ s" holds at EVERY base of C4.44's (1):
  `parameters` with D = 6 needs only p^6 ≤ Q and s ≥ 16 (s = pQ/10 ≥ 7^7/10 there) [P; C 945 cases + the 275 of
  `check.py`, 0 violations]. Consistent with C4.55's "from L ≥ 8".
- The report states more hypotheses than D1 to D5 use (p > 5 prime, p^6 ≤ Q ≤ p^A): Lean needs gcd(p, 3Q) = 1, b = 10s,
  3δ ≤ s and the split inequality only. Not a defect.

## (a) Statement audit (S = the report's statement; St = stronger; W = weaker; D = different)

| Lean | report | verdict [P/R] |
|---|---|---|
| `splitMod`, `digit_eq`, `low_eq` | carries of Lemma W's proof | auxiliary; exact integer division, carries kept |
| `zeta`, `readout`, `W` | ζ, ⌊G/p^(2s)⌋ (untruncated), W(η, h) | S |
| `factor`, `quotient` | Lemma W: n = Q^kζ, ⌊n³/b^(2s)⌋ = ⌊Q^mζ³/p^(2s)⌋ | S (needs only Q > 0, 3δ ≤ s) |
| `locality` | Lemma W's locality, any j: mod p^(2s+j) and Q^max(0, j−m) (truncated subtraction) | S |
| `translated` | "does not depend on t" | St (any x ≡ h mod M) |
| `window` | D1 (joinWindow = low s digits of W(η, h)) under rootLen = 2s | S |
| `low_power` | D2, low words of Q^kη = those of Q^sη′, η ≡ Q^δη′ mod p^s | St (all d ≥ 2) |
| `Sweep` (`lower`, `bin`, `full`) | fact (b)'s conclusion as repaired: digits < i fixed, digit i once over each letter of one bin, nothing above i | S |
| `whole`, `cube_cancel`, `lower_bin`, `recover` | fact (a); unit 3ζ² | S; `lower_bin` = "W mod Q^(i+1) and W mod p^i unchanged" (the repaired hypothesis) |
| `sweep` | fact (b) as repaired, with arbitrary completions per child, any unit C | St |
| `zeta_unit`, `bottom` | p ∤ ζ; zone L reads η mod p^(2s+m), h mod p^(s+m) only; later steps keep W mod b^m | S |
| `suffix_sweep` | D3 per level (C = 1, Q-condition empty, shift needed mod p^(s+i+1) only) | St (Q coordinate of the shift free) |
| `shift_sweep`, `shifts` | D4 as repaired (Δ ≡ p^(s+i)z, Q^(2δ) coordinate fixed) | St (higher p-digits free; any i < s) |
| `parameters` | Setting's bound on δ, 3δ < s, 2k ≥ s "eventually" | D: finite (D ≥ 6, p^D ≤ Q, s ≥ 16; δ ≤ ⌊(2s+2D+3)/(D+3)⌋), covers all of C4.44's (1) |
| `affine`, `fit`, `complete` | D5 (u, y < B, residue r) | S (with the reason corrected, above) |
| `Bins` | per-bin bound ≥ L letters of A in every class mod Q | S as hypothesis |
| `children`, `grow` | "each level keeps ≥ L children"; product over exposures | S (as counts of distinct terminal states) |
| `unit_of_congr`, `initial` | p ∤ η; step (2) e := a + p^s·m | S |
| `suffix_count` | none (the report charges nothing for zone L) | D, harmless |
| `fiber`, `fiber_size` | "top 3δ digits of h_p uniform given the rest" | S as count (exactly p^(3δ)) |
| `shift_count` | D4's Pr[zone T] ≥ (L/p)^(3δ) | S as count |
| `passes`, `deep_trial` | D1–D5 assembled, suffix side of D6 | S except item 1 (form) |

Hypotheses in Lean the report does not state: none restricting (b = 10s is the report's s = b/10 with 10 | b; the seed
a unit = D5's p ∤ η′; a ≡ Q^δy mod p^s = step (1)). Hypotheses of the report Lean does not need: p prime, p > 5 (only
p ∤ 3), p^6 ≤ Q ≤ p^A (only in `parameters`, as D ≥ 6), δ least (any δ with the inequality and 3δ ≤ s). [R; P]

## (b) The pinned definitions [R `Basic.lean` l. 23, 26–28 of the vendored copy; `Statements.lean` l. 77–95]

`joinWindow b x y` = digits rootLen(b) … rootLen(b) + s − 1 of (x·b^s + y)³ with s = ⌊rootLen/2⌋; `lowDigits` least
first, zeros kept. rootLen(10s) = ⌊(10s + 3)/5⌋ = 2s exactly (inside `deep_trial`, l. 64, by `omega` from b = 10s),
so the window is digits 2s … 3s − 1 [P]. Same as our `W3/c4a/pinned.py` l. 23–73 [R] and as the report §1. `passes`
asks: Y < B, Y ≡ r, p ∤ η, and ≥ L^(3δ) fibre shifts H such that for every x ≡ H mod M the low s digits of
(xB + Y)^d equal those of (Q^s·y)^d for all d ≥ 2 (lists, zeros and order included) and every window letter is in A.
With A = T ∖ E(Q^s y) and the low lists identical, this is the report's suffix event: window ⊆ T ∖ E(y) and the low
words (hence C4.44 (2)'s list conditions) of the seed [P]. It is not `JoinPasses` (no A_b, no D(x), no Nodup): those
are the prefix and C4.39's `band`/`forced_exact`. The report needs nothing of the common high digits on the suffix
side (D(x) ⊆ Z ∪ U is the prefix trial's), so "no inference about them" loses nothing [P].

## (c) Lemma W, D1, D2 [P, each re-derived; C]

n = x(pQ)^s + Q^kη = Q^k(η + p^sQ^δx); n³/b^(2s) = Q^(3k)ζ³/(p^(2s)Q^(2s)) and 3k − 2s = m, exact cancellation by
Q^(2s) > 0. `locality`: X ≡ Y mod p^(2s)·b^j ⇒ X/p^(2s) ≡ Y/p^(2s) mod b^j (`splitMod`); p-part from x ≡ y mod
p^(2s+j); Q-part Q^m x³ ≡ Q^m y³ mod Q^(m + (j−m)) ⊇ mod Q^j, and when j ≤ m it holds trivially. `translated`: x ≡ h mod
M moves ζ mod p^(3s) and mod Q^(3δ) not at all, i.e. j = s. `low_power`: mod p^s from η ≡ Q^δy; mod Q^s both sides 0
since d(s − δ) ≥ 2(s − δ) ≥ s (from 3δ ≤ s). This is D2 as repaired, for d = 2, 3; d > 3 is worth nothing for the
pinned predicate and costs nothing; d = 1 fails (Q^(s−δ)η ≢ 0 mod Q^s), as my mutant shows.
[C `outWF.txt`] at (2, 45, 9), (2, 65, 13), (2, 85, 17), (2, 95, 19), (5, 196, 98) (the least p = 5 complete case
with zone L ≠ ∅; the least with 3δ ≤ s at all is s = 81, m = 0, not s ≈ 66 as the assignment guesses) and
(7, 1000, 700), δ least: direct cubing of the pinned `joinWindow` = W's digits, t ∈ {0, 1, random}, low words d = 2, 3, 4:
0 failures in 186 draws. Mutants fail every time: window at 2s − 1 and 2s + 1, Q^(m+1), Q^(m−1) in the readout, d = 1.
`locality` at every j at four splits, 456 tests, 0 failures; mutant modulus p^(2s+j−1) fails in most draws.

## (d) The sweeps [P; C `outSP.txt`]

`whole`: `lower` from mod b^i·Q; `bin` from the quotient mod Q; injectivity of digit i from `hit` with the common lower
part; digit/Q injective on `Fin p`, hence surjective, giving `full` with uniqueness. `recover`: Q^m x³ ≡ Q^m y³ mod
p^(2s) (x ≡ y mod p^(2s+i)) and the quotients ≡ mod p^(i+1) give mod p^(2s+i+1); cancel Q^m (gcd(p, Q) = 1), then
`cube_cancel`: x² + xy + y² ≡ 3v² mod p, a unit because p ∤ 3 and p ∤ v. `sweep`: C·a ≡ C·b mod p, C a unit, a, b < p.
3 is used exactly there; p = 3 is excluded by `h3`. D3 = `suffix_sweep` (C = 1, i < m, Q-condition Q^0, shift
only mod p^(s+i+1)); D4 = `shift_sweep` (C = Q^δ, H ≡ h + p^(s+i)c mod p^(s+i+1), H ≡ h mod Q^(2δ), so ζ unchanged mod
Q^(3δ) ⊇ Q^(i+1−m)); `shifts` by CRT with an arbitrary tail; `shift_count` re-calls `shifts`/`shift_sweep` at every
new state (`grow`'s `step` is quantified over states), so higher bins are never assumed constant.
[C] eight splits incl. composite p = 25, 35 and (7, 40353610, 7, 2): all zone-L sweeps (138) and zone-T sweeps (531)
with random per-child completions (and random Q coordinate in zone L) satisfy `Sweep`: 0 failures. **Both stronger
invariants fail, as the notes say:** W mod Q^s moved under the zone-L step in every one of the 138; the bins of higher
digits moved in every zone-T step except at i = s − 1. The report as repaired claims neither (fact (b) with
Q^(i+1); D4's note) [R l. 98–99, 175–179]. Mutants: C = 1 in zone T never sweeps (0/531); D3's step at i = m never
sweeps; the Q coordinate not held fixed fails exactly at the upper 2δ zone-T positions and still sweeps at the
first δ (e.g. 30/90 = δ/3δ): there ζ mod Q^(i+1−m), i + 1 − m ≤ δ, does not see H since p^sQ^δH ≡ 0 mod Q^δ: the
first reading's side remark, not a defect. Negative controls: p = 3 and p | η fail at every zone-L level.

## (e) D5 [P; C `outWF.txt`, `out275.txt`]

`parameters`: with k₀ = ⌊(2s+2D+3)/(D+3)⌋, (D+3)k₀ ≥ 2s+D+1, so 1+2s ≤ D(k₀−1)+3k₀ and
pQ·p^(2s) = Q·p^(1+2s) ≤ Q·(p^D)^(k₀−1)·p^(3k₀) ≤ Q^(k₀)p^(3k₀); 3k₀ < s ⇐ 3(2s+2D+3) < (D+3)s ⇐ (D−3)s > 6D+9, true
for D ≥ 6, s ≥ 16; δ ≤ k₀ < s/3 gives 2(s−δ) ≥ s. The report's bound δ ≤ 2s/(log_pQ+3)+2 is the same up to the floor
of log_pQ. [C] 945 cases (p ∈ {1, 2, 3, 5, 7, 11, 13}), 0 violations, bound attained in 673; below s = 16 it fails
(p = 2, Q = 2^6: s ∈ {1…9, 11, 12, 15}). `affine`: x ↦ a + Cx is injective on Z/m for gcd(m, C) = 1. `fit`:
η < p^(3s−3δ)(u+1) ≤ p^(3s−3δ)·b ≤ p^sQ^δ ⇔ b·p^(2s) ≤ Q^δp^(3δ); Y = Q^kη < Q^k·p^sQ^δ = B. [C] at (7, 1000, 700)
least δ 215 with the b factor, 214 without (zone L 55 / 58; Q < p^6 there); at 214, e = p^(3s−3δ) − 1, u = b − 2
gives Y ≥ B; at 215 not; 300 random (e, u) at six least splits, 0 failures. The residue r makes Y ≡ r (mod b − 1), the
suffix half of n ∈ A_b's digit-sum condition (with x ≡ −r): prefix side, not in Lean.

## (f) Counts and the order of the quantifiers [P; R `DeepTrial.lean` l. 34–42, `DeepStages.lean` l. 47–68]

`deep_trial`, in order: for all p, Q, s, δ, y, a, L, A, r, h₀ under the hypotheses, ∃ E with #E ≥ L^m such that ∀ e ∈ E:
e < p^(3s−3δ), e ≡ a mod p^(2s), and ∃ u < b − 1 such that ∀ h < M with h ≡ h₀ mod p^(s+m): Y = Q^k(e + p^(3s−3δ)u)
< B, ≡ r, p ∤ η, and ∃ S ⊆ fibre(h) (fixed p-part mod p^(s+m) and Q-part mod Q^(2δ)) with #S ≥ L^(3δ) and for all
H ∈ S, all x ≡ H mod M: low words and window ⊆ A. Who knows what: E, e and u see (y, a, A, r) and h₀; instantiating
h₀ := h mod p^(s+m) = h_p mod p^(2s−3δ), they see exactly what the report's SUF⁺ reads (D4, l. 172–173). S may depend
on η and on h_Q. **This is the order D3, D4 and D6 need**: given what the suffix read and h_Q, the top 3δ p-digits of h
are uniform on a fibre of exactly p^(3δ) (`fiber_size`), and ≥ L^(3δ) of them pass, so the conditional pass
probability is ≥ (L/p)^(3δ) ≥ .03^(3δ) at L = ⌈.03p⌉: D4's product, as a count; D6 is untouched (item 1 for the walk).
The first reading's exact c^(3δ) (exactly c letters per bin) is the equality case: each level has exactly c allowed
children, the tree's leaves biject onto the fibre [P], and my counts are exactly c^(3δ) (below).
**The notes' remark** that multiplying by (L/p)^m for zone L "would charge for drawing unfiltered children" is right:
SUF⁺ filters, D3 has no dead end, and D6 multiplies only .03^(3δ) and the mass of C4.44 §6's counted seeds [R l. 185,
188–189]. **What the counts do not say:** nothing about the public draw (A = T ∖ E(y) is random; `Bins` is assumed on
it, which is C4.44 §5's concentration on §6's counted seeds), nothing about the private draws' law or their
independence from the prefix, nothing about the prefix trial; a count is not a probability until a uniform law on the
fibre is supplied, which the record's h (uniform mod M) does.
[C `outT.txt`: full enumeration at complete cases b = 10s] (2, 45, 9) δ = 3 m = 0; (2, 65, 13) δ = 4 m = 1;
(2, 85, 17) δ = 5 m = 2; (2, 95, 19) δ = 5 m = 4: for every e ≡ a with zone-L letters of W(e, h₀) in A (all p^m
checked): u, Y < B, Y ≡ r, p ∤ η; for each sampled h in the class (random h_Q and top digits), the WHOLE fibre
(512 to 32,768 shifts), each through the pinned `joinWindow` by direct cubing at x = H + tM: passing count exactly
1 (c = 1) and exactly 2^(3δ) (c = 2 = p) every time; unequal bins (L = 1) 8 to 308; L = 0 gives 0 or 1; #E exactly
c^m; zone-L letters constant on the fibre; low words equal the seed's (sampled). At p = 2 only c ∈ {1, 2} exist,
so [C `outU.txt`] through the readout (window at depth 2s, b ≠ 10s; `shift_count`/`suffix_count` do not need b = 10s):
(5, 2^21, 7, 2) and (7, 40353610, 7, 2), full fibres 15,625 and 117,649, every e: c = 1, 2, 3 per bin give exactly c^m
extensions and exactly c^(3δ) shifts each (1, 64, 729); unequal bins exceed. Mutants: L^(3δ+1) and L^(m+1) fail for
every L ≥ 2 (64 < 128, 729 < 2187; 2 < 4); at L = 1 they cannot fail (1^k = 1) and at L = 0 neither; the fibre
taken mod p^(s+m−1) breaks the constancy of zone L (half its 2^(3δ+1) members fail at c = 1); `fiber_size` exactly
p^(3δ) by enumeration at six small (p, Q, s, δ) incl. p = 3, 4, the coarser modulus giving p^(3δ+1).

## (g) Against the report as a whole

**In Lean now (given the compile):** Lemma W, D1, D2, facts (a)/(b) as repaired, D3 per level and its no dead end, D4
per level and its count over the fibre, D5 (finite form, all of C4.44's (1)), the suffix half of D6's bookkeeping as
counts. **Not in Lean:** the bin bound (`Bins` is a hypothesis: C4.44 §5's concentration on §6's counted seeds, the
first reading's Input S), C4.44 (i) and the low-word trial (the seed y is given), the prefix trial and C4.43 at
modulus p^(2s)Q^(2δ) (Input P), D6's probability assembly, the pass equivalence (`band`, `forced_exact` not joined),
the schedule, C4.44 §9's reduction. **Does it show a step of the report wrong or needing an unstated hypothesis?** No
[P, with C]: the only slip is the D5 reason above. Rests on nothing outside the repository: `Pinned` is the 74-line
extract of the vendored statement files (compile report l. 90–102) and Mathlib.

## (h) The claim's rules (issue 247, as the assignment lists them) [R the Lean files and `check.py`; P]

Integer division with carries: met (`quotient`, `splitMod`). Lower digits fixed, current digit over exactly its p
letters, arbitrary permitted higher completions, Q coordinate fixed in D4: met (`sweep`, `shift_sweep`, `shifts`).
No constancy of higher bins, no Q^s invariant in D3: met (`Sweep` says nothing above i; `lower_bin` uses Q^(i+1−m)).
Exact small cases against direct cubing with nonzero translate, zone boundary and the b-factor control: met in
`check.py` (t = 1, 2, 3; i ∈ {0, m−1, m, s−1}; δ = 214). Stop at the first counterexample: none found. No
asymptotics, seed concentration, D6 or conjecture status: met (notes l. 188–191). **All met**, item 1 aside.

## (j) The contributed `check.py` (read, not run)

`splits` asserts `parameters`' bound on 5 × 11 × 5 = 275 grid points (Q = p^D + 1 only): reproduced, 0 violations
(`out275.txt`). `trial(5, 2^21, 7, 2)`: δ is the least (b factor); the sweeps at i ∈ {0, m−1} use per-child higher
completions and a varying Q coordinate, at i ∈ {m, s−1} the CRT shift with h_Q fixed; asserts W mod Q^s constant in zone
T and that both stronger invariants fail at least once; the exhaustive part enumerates the 5 extensions × 5^6 fibre
(78,125 pairs) with "first two letters per bin", comparing direct cubing (t = 0, 2) with the readout and the low
residues mod B (d = 2, 3) with the seed's. **Reproduced by my own count with its data (y = 2, a, r, h₀, h_Q taken as
data): 78,125 pairs, exactly 2 passing extensions, 64 shifts each** (`outU.txt`). `trial(7, 1000, 700, 3)`: δ = 215,
214 without the b factor, a path of 55 + 645 positions checked by direct cubing and by our `pinned.py`, and Y ≥ B at
214: reproduced by my own path (`outSP.txt`, random h, 700 letters in A, low words equal). Independence: `direct` is
cubing, `window` the formula: not circular; paths chosen by the formula are verified by cubing. Weak points, not
vacuous: one seed and one h; only "first ell letters" alphabets (exactly ell per bin: Lean's ≥ tested only at
equality); the exhaustive case has b ≠ 10s, so it reads depth 2s, not `joinWindow` (the notes say so); the count
`sum(allowed) == ell` follows from the bin equality.

## (k) The record

**May state (given the clean compile of `compile-2026-12-29g`):** "The finite part of Theorem D of `W3/C4-FW.md` is
proved in Lean (pull request 248, namespace `Lumen.Deep`, compiled here unmodified): for b = pQ = 10s, gcd(p, 3Q) = 1,
3δ ≤ s and Q^δp^(3δ) ≥ b·p^(2s), Lemma W and D1 (`window`, `locality`), D2 (`low_power`), the exact one-bin sweeps of
D3 and D4 as repaired (`suffix_sweep`, `shift_sweep`), D5 (`fit`, `complete`; `parameters`: for p^6 ≤ Q and s ≥ 16 the
least δ satisfies 3δ < s and 2(s−δ) ≥ s), and the counts: **assuming `Bins`** (every residue class mod Q holds at
least L letters of the alphabet A), for a unit seed and a ≡ Q^δy (mod p^s), knowing only h mod p^(s+m), there are at
least L^m suffix values e, each with one u, such that for every h in that class at least L^(3δ) of the exactly
p^(3δ) shifts of h's fibre (fixed mod p^(s+m) and mod Q^(2δ)) pass the whole pinned window with both low words of the
seed kept, for every prefix x in the class (`deep_trial`, `fiber_size`)." Add: the trial's own walk is covered by
`suffix_sweep` and `children` at every state (item 1).
**OPEN, target A item A1 after it:** "the finite identities of Theorem D: in Lean (C4.xx); left written: the per-bin
bound on C4.44 §6's counted seeds, C4.44 (i), the prefix trial at modulus p^(2s)Q^(2δ), D6, the schedule and §9".
**Must not state:** that `Bins` holds in the application, the seed concentration, the prefix trial, D6, any
probability over the public draw, the schedule, the reduction, that Theorem D or C4.55 is "proved" or "in Lean", or
anything on conjecture 4 beyond "open". C4.55 stays on paper, conditional, asymptotic, read here only.

## Compile report (compared after my verdicts)

`contrib-checks/compile-2026-12-29g/REPORT.md` existed when I finished: all seven modules and `Pinned` exit 0, no
warnings, 31 axiom reports (28 with the three standard axioms, `factor`, `quotient`, `fit` without
`Classical.choice`). Its prints of `joinWindow`, `passes`, `Sweep`, `deep_trial` and the rest agree with my reading
of the sources, and its "quantifier order: E, then for each e one u, then for every h ≡ h₀" is mine. My rule-5 scan of
the seven files: no hit; 31 theorems; the seven sha256 prefixes equal its table.

## What I did not check

The Lean proofs beyond reading them as statements with their key steps (not compiled by me); `p = 1` sweeps (only
`parameters`); full enumeration with 1 < L < p at a complete b = 10s case (none reachable: p ≥ 5 needs s ≥ 81);
C4.44, C4.43, the prefix side, D6 and §9 (not in this contribution); issue 247 itself (rules taken from the
assignment); the low words were compared on a sample of each fibre (every 97th shift), not on all.

## Rule slips

- On ivory: one Python run (an edit script for my own file, failed at once on an assertion, wrote nothing) without
  `ulimit -v` in the wrapper; three short Python runs without a load reading in the same step (loads read before and
  after: 0.91, 0.12). Every Python run was under `timeout 20` and `nice -n 19 ionice -c3`, each under a second.
- On the M4: five foreground runs with timeouts of 280 to 540 s (one stopped by its timeout at 400 s through a
  slow loop of mine, fixed); runs of several minutes should have been detached. Busy count read alone before every
  start (0, 1, 1, 1, 0). No process of mine left on the M4 or ivory (checked 12:12 UTC). Nothing under `/tmp` or
  `/dev/shm`; no agents; no contributed script run.
