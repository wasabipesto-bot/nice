# Referee report on C24 (conjectures 2 and 4 after the outside proof of conjecture 3)

Written 2026-12-23 15:17 UTC by a referee agent of this program, alone. Report under review: `W2/C24-ASSESSMENT.md`
(and `W2/c24/`), unchanged by me. P = this program's directory. Labels as in rule 8
of brief 2 of line EX (not published): **proved here**, **verified by computation**, **read**, **a source's claim (unchecked)**, **my judgement**.
My folder: `W2/c24-ref/` (`sizes_ref.py`, `sizes_ref.out`).

## Verdicts in short

| item | verdict |
|---|---|
| 1. Pinned statements and paraphrase | proved as stated (quotes exact; paraphrase right; one clarification) |
| 2. Lemma 1 | proved as stated |
| 3. Lemma 3 | proved as stated; computation reproduced independently |
| 4. Corollary 2 | proved as stated (from CT); remark (i) can be upgraded from judgement to proved, with the restricted H1 stated below |
| 5. Lemma 4, Propositions 5, 6 | Lemma 4 proved (trivial), its DEAD-ENDS wording overreaches (repair); Prop. 5 proved with a small repair (admissibility test); Prop. 6 proved; the readings need their quantifier prefix written (repair); the "Scale" paragraph is wrong as worded (repair) |
| 6. R1–R6 | verdicts "not met" consistent; two repairs (R4 wording, R6's μ) |
| 7. Labels | five places need relabelling (listed) |

## 1. The pinned statements

**Verified by computation** (`diff` of the report's quoted blocks, indentation stripped, against
`conjectures/lean/NicenessConjectures/Statements.lean` of a local clone of `github.com/danstoyell/nice_numbers_research` lines 24–32, and lines 67–122 with doc
comments and `instance` lines removed): no difference in either block. `diff -q` against the `dan-1130` clone: identical.
Clone heads: `2c578d29373c…` (commit date 2026-12-13) and `7eb2feab…`, as the report says.

**Read** (`Machine.lean`, `Basic.lean`, the whole files): every symbol gloss of the report's §1 is right: `rootLen b =
(b+3)/5` (floor); `I b = lengthRoots b 2 3`, cut at `b ^ ((b−2)/5 + 1)`; `A b` adds `n² + n³ ≡ b(b−1)/2 [MOD b−1]`;
`niceList b = ((I b).filter (Nice b)).sort`; `lowDigits`, `dig` as stated; `RunsWithin p input T post = ∃ t c, RunsTo p
(initState input) t c ∧ post t ∧ c ≤ T`; `outputList`, `outputPairs` as stated. `Lemmas.lean` line 93 also has
`mem_niceList : 2 ≤ b → (n ∈ niceList b ↔ Nice b n)`, so the cut loses no nice number at any b ≥ 2 (read; it supports
the report's identification of Z_b independently of Lemma 3 (a)).

Quantifiers (**proved here**, by reading the terms): conj2 = ∃ε>0 ∃p ∃g:ℕ→ℝ (g = o(rootLen) at atTop) ∀b≥2:
RunsWithin p [b] (b^((1/2−ε)L+g(b))) (outputList = niceList b). Every b ≥ 2 is included, admissible or not; the bound
contains no output term; the output must be exactly the sorted list. conj4 = ∃δ>0 ∃p ∃C,k∈ℕ ∀b≥2 ∀X,Y
(JoinInput b X Y →) RunsWithin … (C·b^k·(1 + max(|X|,|Y|)^(2−δ) + |joinOutput|)) (outputPairs ~ joinOutput); Z is in
the bound; every b ≥ 2, arbitrary valid lists. The report's paraphrase is exactly this.
One clarification, not an error: the report's "finitely many bases cost nothing" is true of the cost bound only (g is
chosen after p and may be huge on any finite set); correctness of the output is still required at every b ≥ 2. And
"exactly once" for conj4 holds because `JoinInput` makes X and Y duplicate-free, so `X ×ˢ Y` is duplicate-free.

## 2. Lemma 1

**Proved as stated** (checked line by line against `Machine.lean`). `step`: `const`, the five `arith` instructions and
`load` update only cell d; `store` only cell m[a]; `jz`, `jmp` none. Costs: `const` 1 + bits v, `arith` 1 + …, `load`/`store`
1 + …, `jz` 1 + bits, `jmp` 1: each ≥ 1. `RunsTo.next` adds step costs, so c = Σ step costs ≥ number of steps.
`initState [b]` has cell i = 0 for i ≥ 1. If cells 1…K of the final state are all non-zero, each was updated by some
step, and one step updates one cell, so ≥ K steps. Entries of `niceList b` are ≥ 1: `Nice b 0` would make `[]` a
permutation of `range b`, false for b ≥ 2. Hence conj2 ⇒ Z_b ≤ b^((1/2−ε)L+g(b)) at every b ≥ 2. Nothing in the
encoding escapes this: the length is read from cell 0, the entries from distinct cells 1…K.

## 3. Lemma 3

**Proved as stated** (re-derived). (a) For n ≥ 1, len(n^e) = ⌊e·x⌋ + 1, x = log_b n. With x = L − 1 + t, t ∈ [0, 1),
⌊2x⌋ + ⌊3x⌋ = 5L − 5 + (0, 1, 2, 3) on t ∈ [0, 1/3), [1/3, 1/2), [1/2, 2/3), [2/3, 1); the bounds for x < L − 1
(sum ≤ 5L − 5 < b) and x ≥ L (≥ 5L + 2 > b) are right; so b = 5L − 3 + j gives exactly the four intervals stated.
The interval lengths are 1/3, 1/6, 1/6, 1/3; the count of integers in [u, v) exceeds v − u − 1, which gives the stated
|I_b| bound; at b = 128, 2^(7/6) ≈ 2.245 > 2 + 128^(−25). (b − 2)/5 + 1 = L in all four cases. (b) b(b−1)/2 ≡ 0 for b even;
for b ≡ 1 (mod 4), with M = b − 1, b(b−1)/2 = M·(M/2) + M/2 ≡ M/2, and r₀²(r₀+1) = (M/2 − 1)²·(M/2) ≡ M/2 since M/2 − 1
is odd. A run of |I_b| consecutive integers holds ≥ ⌊|I_b|/M⌋ of each class; ⌊|I_b|/(b−1)⌋ ≥ b^(L−2) as b^(L−1)/(b−1) > b^(L−2).

**Verified by computation**, own program, written without reading the author's: `W2/c24-ref/sizes_ref.py`, run on ivory as
`nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 300 python3 -I sizes_ref.py'` (7 s), output `sizes_ref.out`.
It finds I_b by binary search on the exact length function, checks both ends (S(lo−1) < b, S(hi) > b), checks that
lo, hi equal ⌈b^(x₁)⌉, ⌈b^(x₂)⌉ by exact sixth powers, checks the Lean cut, the witness residue, and counts |A_b| exactly
over all good residues. For every admissible b in 6…400: no failure of any check; |I_b| < b^(L−1) only at b = 8;
|A_b| ≥ b^(L−2) everywhere; the r₀ class alone ≥ b^(L−2) for every b ≥ 128. Agrees with `W2/c24/sizes.out`.

## 4. Corollary 2

**Proved as stated, from CT.** Line by line:
- Form of CT used: `EX/CONDITIONAL.md` §1, as b → ∞ through admissible prime powers, #{n ∈ A_b nice} ≥ (1 − o(1))·
  (b − 1)·b!/b^b·|A_b| (the second form, which itself rests on §8 (1), part of H3). Hence a b₁ with the factor ½ (read).
- Identification Z_b = CT's count: nice ⇒ length sum b ⇒ L digits (Lemma 3 (a)) ⇒ in `I b`; nice ⇒ digit-sum
  congruence ⇒ in `A b`; CT's "X and bijection of the middle onto D" on I_b is the full-word permutation event (the cube
  has ⌊3x⌋ + 1 ≥ 3L − 2 ≥ 2L digits, so positions L…2L − 1 are real digits); CT's ⌈b/5⌉ = ⌊(b+3)/5⌋ off b ≡ 1 (mod 5).
  Correct (proved here).
- (b − 1)·b!/b^b ≥ e^(−b) and |A_b| ≥ b^(L−2) give Z_b ≥ ½e^(−b)b^(L−2). Taking log_b and comparing with Lemma 1:
  (1/2 + ε)L ≤ 2 + b/ln b + log_b 2 + g(b); b ≤ 5L + 1 makes b/(L ln b) = O(1/ln b); g(b)/L → 0 along all b, hence
  along the subsequence. Contradiction (the argument does not even use ε > 0: it contradicts any exponent < 1).
- The limit ln Z_b/(L ln b) → 1: lower side as above, upper side Z_b ≤ |A_b| ≤ |I_b| < b^L. It follows from CT along every
  infinite set of admissible prime powers on which CT's conclusion holds. Correct.
- g and the single ε: handled correctly (g = o(L) at atTop, ε fixed before b).
- The family b = 2^k, k odd ≥ 7: admissible (2^k ≡ 1 mod 5 iff 4 | k), ≥ 128, infinite. Correct.

**Remark (i), decided: proved here, not only a judgement.** In CT (read in full) H1 is invoked only in §4 step 3
(lines 142 and 147: the unprojected dense terms and case B), each time at the base b under consideration; the ledger
§5 adds nothing that uses H1 at another base. H2 is a statement for all b, H3 and Lemma B's thresholds hold at all large
admissible prime powers. So CT's proof gives: *if H1 holds in the restricted form "there is b₀ such that for every b ∈ S
with b ≥ b₀ (the rest of H1 unchanged)", S an infinite set of admissible prime powers, and H2, H3 hold, then CT's
inequality holds as b → ∞ in S*; and the proof of Corollary 2 needs CT's inequality only on an infinite set of
admissible b ≥ 128. Hence **H1|S ∧ H2 ∧ H3 ⇒ ¬conj2 for any infinite S**; S need not consist of powers of two. Caveat:
the limit statement "ln Z_b/(L ln b) → 1" then holds along S only.

Remark (ii) is right: since g is arbitrary on any finite set, no single base and no finite set of bases can refute the
pinned conj2; the README's "above about 2·10⁴" is a model statement about the size of the count only (proved here).

## 5. Lemma 4 and Propositions 5, 6

**Lemma 4: proved as stated**, once "the certificate for E" is defined, which the report does not do: it must mean the
upper bound |P|·π(E) + ρ that the comparison gives for #{n ∈ P : c(n) ∈ E}. With ψ = 1_{c(n₀)}, 1 ≤ |P|π(c(n₀)) + ρ ≤
|P|π(E) + ρ because E contains some γ with π(γ) ≥ π(c(n₀)). Repair to the `DEAD-ENDS.md` paragraph of §3: "a bound uniform
over tests never proves a non-empty set free of an event" overreaches; the lemma needs the hypothesis "E contains a
configuration at least as likely under π as one actually attained" (automatic for π uniform). For non-uniform π and
E carrying only configurations lighter than every attained one, |P|π(E) + ρ < 1 is not excluded. For the outside
comparisons as read (§10 (2e): π = law of (D, W*) with W* uniform digits) the hypothesis holds whenever E meets
{D(n)} × [b]^(2w) for some counted n, so the conclusion drawn in §3 stands (my judgement, on the readings cited). Also
the lemma covers one comparison applied to one test; an argument combining several comparisons non-linearly is outside
it (my judgement; the report does not claim otherwise).

**"Scale" paragraph (§3), stated as proved: wrong as worded.** "An error that is a power saving |P|^(1−δ) or a relative
e^(−Db) on a set P of roots is ≥ 1 in absolute terms unless |P| is bounded": the first shape is ≥ 1 for every |P| ≥ 1
(no exception), the second is < 1 exactly when |P| < e^(Db), which is not bounded as b grows. Counterexample to the use
made of it in R6: on a set with |P| ≤ e^(b(1+o(1))), a relative error e^(−Db) with fixed D > 1 is below 1, so Scale does
not exclude certifying such a set. Repair: replace the sentence by "a power-saving error is ≥ 1 always; a relative error
e^(−Db)|P| is < 1 only on sets smaller than e^(Db); the outside estimates are proved only for P = A_b (and classes mod
b − 1), where the absolute errors |A_b|e^(−Db), |A_b|^(1−δ) are ≫ 1, and nothing in them gives an estimate on sets of
size e^(O(b))" (the last clause **read**, via `Z3/READING-PAPER.md`, not by me in the paper). The conclusion of §3 survives
on that repaired ground plus Lemma 4.

**Proposition 5: proved with a repair.** Cost of p₀ at admissible b: b^L candidates (the cut equals b^L for every
b ≡ 0, 2, 3, 4 mod 5 and also for b ≡ 1 mod 5), each tested in poly(b) logarithmic-cost operations, plus output
writes with addresses ≤ Z_b ≤ b^L: b^(L+O(1)). Under CT, b^(L+O(1)) ≤ Z_b·2e^b·b^(O(1)), and log_b of the factor is
(b + ln 2)/ln b + O(1) = O(b/ln b) = o(L). Correct. Repair: "to meet R-sub at every b ≥ 2 the same program suffices"
is not literally true — p₀ as defined enumerates b^L candidates at inadmissible b too; the program must first test
b mod 5 and b mod 4 and output the empty list. (Z_b = 0 there, proved here: b ≡ 1 (mod 5) gives I_b = ∅ by the case
analysis of Lemma 3 (a), since ⌊2x⌋ + ⌊3x⌋ = 5L − 1 has no solution; b ≡ 3 (mod 4) makes M = b − 1 ≡ 2 (mod 4), target
M/2 odd, n²(n + 1) even, impossible mod 2.) Then the COUNT sentence is right.

**Proposition 6: proved as stated.** Along large admissible prime powers b^((1/2−ε)L+g(b)) ≤ Z_b eventually, so R-poly's
bound lies in [C b^k Z_b, (C+1) b^k Z_b]; the finitely many bases between max(b₁, 128) and that point are absorbed into C
because Z_b ≥ 1 there (CT) and each run is finite. The "what POLY demands" arithmetic is right: ln of (b)_(b−L)/b^(b−L)
is b(−1 + 1/5 + (1/5)ln 5) + o(b) = −(0.478 + o(1))b, and the model count is e^(−(1+o(1))b)|A_b| (proved here).

**Are the readings statements?** Only once the quantifier prefix is written, which §4 leaves implicit (repair). The
precise forms, which match the author's PLAN: R-sub = ∃ε>0 ∃p ∃g = o(L) ∀b≥2: RunsWithin p [b]
((b^((1/2−ε)L) + Z_b)·b^(g(b))) (outputList = niceList b); R-poly = ∃ε>0 ∃p ∃g = o(L) ∃C,k ∀b≥2: RunsWithin p [b]
(b^((1/2−ε)L+g(b)) + C·b^k·Z_b) (same post); POLY as stated, over the set {admissible prime powers b ≥ max(b₁, 128)}
(note: b₁ is CT's, ineffective, so POLY's index set is not explicit; better "for all sufficiently large admissible prime
powers"). With these, Propositions 5 and 6 are statements and are proved.

## 6. R1 to R6

Checked against `DAN12/C2/ASSESSMENT.md` §5 (wording of R1–R6, lines 523–540; μ defined at lines 399–400) and
`README.md` §§ conjecture 2 and 4 (read).
- R1, R3, R5: verdicts and reasons consistent with the wording. The README says R1 is met in its weakest sense by C2.2
  only; that W.1 does the same is the author's judgement, labelled "read" (relabel).
- R2: "met in a weak sense by C4.2 (a relative)" is the author's judgement (unlabelled); consistent with R2's wording
  ("structured lists"). C4.2's parameters as quoted (2^b absorbed from b ≈ 10^317) agree with the README's
  "ln b above about 730"; the window w ≤ s/2 and M ≥ B^(19/20) I did not check. The C4.1 remark agrees with the README.
- R4: R4 asks for "a local law at single labels with an explicit error". CT gives existence conditionally, with errors
  o(1) whose thresholds are ineffective (δ(b) of H2 unspecified). Repair: "R4's existence clause is met conditionally on
  H1–H3; its 'explicit error' clause is not met even conditionally". The report's parenthetical says nearly this.
- R6: verdict "not met" is right, but the parenthetical "(≥ 1/μ at every base, since μ ≈ e^(−b)·poly)" is wrong on two
  counts. μ in the assessment is the model *mean count* on the set (10⁻⁵ to 10⁻³ at the bases concerned; 1/μ = 8,000 at
  base 64), not a per-root probability; and with the report's own reading the inequality is backwards
  (e^(0.522b) < e^b·poly^(−1)). Repair: "on A_b at large b the model mean μ = (b − 1)b!/b^b·|A_b| is ≫ 1, so a bound within
  1/μ of the model would be below 1; the §8 (1) bound exceeds the model by e^((0.522+o(1))b). On the sets with μ < 1,
  where R6 matters, the outside proof gives no estimate (see the repaired Scale paragraph)."
- Consistency with the record: the README's conjecture-2 framing remark is a model statement; the report's proposed
  addition (refutation conditional on H1–H3, asymptotic, no explicit base) is correct by item 4; with item 4's upgrade
  it may say "H1 on an infinite set of admissible prime powers".

## 7. Labels

- In short, item 2: "no lower bound on Z_b of any size is known in large bases" is worded as a status. Reword: "the routes
  in the record give no lower bound on Z_b in large bases, not even Z_b ≥ 1 (the outside count allows repeated middle
  digits)".
- In short, item 3: "No technique of the outside proof changes the listing problem" is a judgement there (labelled only in
  §3); label it.
- §3 "Scale" is labelled proved and is wrong as worded (item 5).
- Proposition 6, "the view floor N_b·e^(−0.478b) (now a theorem at large admissible prime powers, as the count of X)": it is
  the paper's §8 (1), part of H3, read once, not refereed (the report itself says so under R6). Relabel as a source's claim.
  The closing "which is the middle problem in full" and "POLY is (O) of the assessment at its hardest" are judgements.
- R1 (W.1) and R2 (C4.2 "met in a weak sense"): judgements, not readings (item 6).
- Remark (i) of Corollary 2: can be upgraded to proved (item 4).

## What I did not check

The paper itself (outside material; I relied on CT and the report's citations of `Z3/READING-PAPER.md`), H2, H3, and CT's
own proof beyond locating every use of H1; C4.2's window and list-density parameters; W.1; the analogy of Lemma 4
with Lemmas 2 (i) and 2b (b) of the assessment.

## Rules

One rule not followed: IVORY-RULES rule 3. My guard compared the integer part of load1 with 3 instead of 2.5, and the
7-second run started at load 2.98. No other compute; the M4 was not used; no subagents; nothing under /tmp; nothing
sent. `ps -o pid,ni,etimes,cmd -u $USER` at the end: see the hand-back.
