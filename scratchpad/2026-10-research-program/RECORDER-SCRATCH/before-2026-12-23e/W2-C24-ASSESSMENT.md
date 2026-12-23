# C24: conjectures 2 and 4 after the outside proof of conjecture 3

*Repairs of the referee's report (`W2/REFEREE-C24.md`) applied, 2026-12-23 15:25 UTC.*

Written 2026-12-23 15:09–15:11 UTC by agent C24 of wave 2, alone. P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`.
Labels (rule 8 of `EX/BRIEF-2.md`): **proved here**, **verified by computation**, **read**, **a source's claim
(unchecked)**, **my judgement**. "CT" = the conditional theorem `EX/CONDITIONAL.md` with its hypotheses H1, H2, H3
exactly as in its §2. "Paper" = the outside proof (zeolite311/Nice3-proof @ 389b0ab), known to me only through
`Z3/READING-PAPER.md` and CT; I did not open it.

## In short

1. **Pinned statements** (read, quoted in §1). Conjecture 2: one fixed program on a logarithmic-cost RAM, for every b ≥ 2,
   writes `niceList b` within cost b^((1/2−ε)L + g(b)), g = o(L); the bound does not contain the output size.
   Conjecture 4: one fixed program, for every b ≥ 2 and every pair of valid lists, writes the passing pairs within
   C·b^k·(1 + M^(2−δ) + Z); the output size Z is in the bound.
2. **Literal conjecture 2 at large bases** (proved here, §2). The cost of any run that writes `niceList b` is at least its
   length Z_b (Lemma 1), so conjecture 2 implies Z_b ≤ b^((1/2−ε)L+g(b)) at every base. **Corollary 2: H1 ∧ H2 ∧ H3 ⇒ ¬conj2.**
   It needs H1 only on an infinite set S of admissible prime powers (Corollary 2′, proved, following the referee's §4),
   and the size lemma |A_b| ≥ b^(L−2) for admissible b ≥ 128 (Lemma 3, proved here and verified by computation for
   b ≤ 400). Nothing unconditional follows: the routes in the record give no lower bound on Z_b in large bases, not even
   Z_b ≥ 1 (the outside count allows repeated middle digits). Conjecture 4 is not affected by any count (its bound
   contains Z).
3. **R1 to R6** (§3): none is met. R4's existence clause is met *conditionally* on H1–H3 (its explicit-error clause is
   not met even conditionally), which is exactly what refutes the literal statement; by my judgement R2 is met in a weak
   sense by C4.2 (a relative, before this round), which does not reopen anything. My judgement: no technique of the
   outside proof changes the listing problem, because its estimates are proved only for P = A_b and classes mod b − 1
   (read, via `Z3/READING-PAPER.md`) and a single comparison uniform over bounded tests cannot certify a set empty under
   the hypothesis of Lemma 4 (proved here).
4. **My angle** (criterion fixed beforehand in `W2/c24/PLAN.md`): the three readings of conjecture 2 under CT.
   **Outcome: success by the criterion.** Literal: false (Corollary 2). Output-sensitive with b^(o(L)) slack on the
   output: true at large admissible prime powers by exhaustive search after an admissibility test (Proposition 5), so it
   has no algorithmic content there. Output-sensitive with only a factor b^(O(1)) on the output: at those bases equivalent to listing the
   nice numbers in b^(O(1)) operations per nice number, with ε playing no role (Proposition 6); this needs a saving of at
   least e^((0.478+o(1))b) over exhaustive search, and e^((1−o(1))b) if Z_b is near the model. This sharpens §1.1 of
   `DAN12/C2/ASSESSMENT.md`, which called "b^((1/2−ε)L) plus output" a reading with content without fixing its form.
5. Verdict (my judgement): nothing changes for the listing problem; conjectures 2 and 4 stay parked. One sentence of the
   public record should change: the literal conjecture 2 is refuted *conditionally on H1 (on an infinite set of
   admissible prime powers), H2, H3* (not only "in the model").

## 1. The pinned statements

**Read**: `/home/claude/projects/nice/scratchpad/2026-11-external/dan-1214/conjectures/lean/NicenessConjectures/Statements.lean`
(clone of `github.com/danstoyell/nice_numbers_research`, head 2c578d29373c, 2026-12-13), lines 22–32 and 61–122; the
2026-11-30 clone `dan-1130` (head 7eb2feab) has an identical `Statements.lean` (`diff -q`: no output). Definitions from
`Basic.lean` and `Machine.lean` of the same clone. The search path the brief names (`nice_numbers_research`) has no clone
under `2026-09-external-repos/`; the two under `2026-11-external/` are the ones above.

Conjecture 2, verbatim:

    /-- There are `ε > 0`, a fixed program and a function `g = o(L)` such that, for
    every base `b ≥ 2`, the program, given `b`, outputs the nice numbers of base `b`
    in increasing order at cost at most `b^{(1/2-ε)L + g(b)}`. -/
    def conj2 : Prop :=
      ∃ ε : ℝ, 0 < ε ∧ ∃ p : RAM.Program, ∃ g : ℕ → ℝ,
        g =o[atTop] (fun b => (rootLen b : ℝ)) ∧
        ∀ b : ℕ, 2 ≤ b →
          RAM.RunsWithin p [b] ((b : ℝ) ^ ((1 / 2 - ε) * rootLen b + g b))
            (fun t => RAM.outputList t = niceList b)

Conjecture 4, verbatim (with its definitions):

    def commonTop (b u v k : ℕ) : List ℕ :=
      if len b u = len b v then
        ((((Nat.digits b u).reverse.zip (Nat.digits b v).reverse).takeWhile
            (fun q => decide (q.1 = q.2))).map Prod.fst).take k
      else []
    def forcedDigits (b x y : ℕ) : List ℕ :=
      let s := rootLen b / 2
      let B := b ^ s
      let n := x * B + y
      lowDigits b (n ^ 2) s ++ lowDigits b (n ^ 3) s ++
        commonTop b ((x * B) ^ 2) ((x * B + B - 1) ^ 2) s ++
        commonTop b ((x * B) ^ 3) ((x * B + B - 1) ^ 3) s
    def joinWindow (b x y : ℕ) : List ℕ :=
      let s := rootLen b / 2
      let n := x * b ^ s + y
      (List.range s).map (fun i => dig b (n ^ 3) (rootLen b + i))
    def JoinPasses (b x y : ℕ) : Prop :=
      x * b ^ (rootLen b / 2) + y ∈ A b ∧ (forcedDigits b x y).Nodup ∧
        ∀ d ∈ forcedDigits b x y, d ∉ joinWindow b x y
    def joinOutput (b : ℕ) (X Y : List ℕ) : List (ℕ × ℕ) :=
      (X ×ˢ Y).filter (fun q => decide (JoinPasses b q.1 q.2))
    def JoinInput (b : ℕ) (X Y : List ℕ) : Prop :=
      let s := rootLen b / 2
      X.Nodup ∧ Y.Nodup ∧
        (∀ x ∈ X, b ^ (rootLen b - s - 1) ≤ x ∧ x < b ^ (rootLen b - s)) ∧
        (∀ y ∈ Y, y < b ^ s)
    def conj4 : Prop :=
      ∃ δ : ℝ, 0 < δ ∧ ∃ p : RAM.Program, ∃ C k : ℕ,
        ∀ b : ℕ, 2 ≤ b → ∀ X Y : List ℕ, JoinInput b X Y →
          RAM.RunsWithin p ([b, X.length] ++ X ++ [Y.length] ++ Y)
            (C * (b : ℝ) ^ k *
              (1 + (max X.length Y.length : ℝ) ^ (2 - δ) + (joinOutput b X Y).length))
            (fun t => (RAM.outputPairs t).Perm (joinOutput b X Y))

Symbols (read, `Basic.lean`, `Machine.lean`): rootLen b = L = ⌊(b+3)/5⌋; `niceList b` = the n in `I b` with `Nice b n`
(n², n³ together use each digit 0…b−1 once), sorted; `I b` = the n < b^((b−2)/5+1) with len(n²) + len(n³) = b; `A b` =
those with n² + n³ ≡ b(b−1)/2 (mod b − 1); `lowDigits b m s` = the bottom s digits of m, zeros included; `dig b m i` =
⌊m/bⁱ⌋ mod b. `RunsWithin p input T post`: p halts from the state with the input in cells 0, 1, … (all other cells 0)
after total cost c ≤ T in a state satisfying post. Each instruction writes at most one cell and costs 1 plus the bit
lengths it touches; `outputList t` = cells 1…t.mem 0; `outputPairs t` = (cells 2i+1, 2i+2), i < t.mem 0.

What is quantified (my reading of the text above, which is unambiguous on these points):
- **conj2**: ∃ ε > 0, ∃ one program, ∃ g : ℕ → ℝ with g = o(L), such that **for every b ≥ 2** (admissible or not) the run
  on input [b] halts with exactly `niceList b` in increasing order within b^((1/2−ε)L+g(b)). g may be anything at small b
  (on any finite set of bases the cost bound is free, since g is chosen after p; correctness of the output is still
  required at every b ≥ 2), but ε is fixed and g/L → 0. The cost of writing the output is part of the run and
  the bound does **not** contain the output size. Deterministic, exact, worst case over b only (the input is just b).
- **conj4**: ∃ δ > 0, ∃ one program, ∃ C, k ∈ ℕ such that **for every b ≥ 2 and every pair of lists X, Y** satisfying
  `JoinInput` (no density assumption; M = max(|X|, |Y|) may be anything from 0 to about b^(⌈L/2⌉)), the run lists every
  pair of X × Y passing `JoinPasses` exactly once within C·b^k·(1 + M^(2−δ) + Z), Z = |joinOutput|. Worst case over
  arbitrary valid lists; output-sensitive (Z additive, with factor C·b^k).

## 2. The literal conjecture 2 once a lower bound on the count is known

Write Z_b = |niceList b|.

**Lemma 1 (output cost) — proved here.** If `RunsTo p (initState [b]) t c` and every entry of `outputList t` is
non-zero, then c ≥ |outputList t|. *Proof.* In `initState [b]` cell 0 holds b and every cell i ≥ 1 holds 0. By `step`,
each instruction changes at most one cell (`Function.update` at one address; `jz`, `jmp` change none) and costs at least
1. Let K = t.mem 0. For 1 ≤ i ≤ K the final value t.mem i is non-zero while the initial value is 0, so each of these K
distinct cells is written by at least one step, and distinct cells need distinct steps. Hence the run has at least K
steps and, by induction on `RunsTo`, c is the sum of the step costs, so c ≥ K. ∎ Every nice number is ≥ 1 (for n = 0
the word is empty, not a permutation of the b ≥ 2 digits). So **conj2 implies Z_b ≤ b^((1/2−ε)L+g(b)) for every b ≥ 2**
(proved here). This is Lemma 1 of `DAN12/C2/ASSESSMENT.md` §1.1, now checked against the pinned cost model.

**Lemma 3 (sizes) — proved here; verified by computation for every admissible b ≤ 400.** Let b be admissible
(b mod 5 ≠ 1, b mod 4 ≠ 3) and L = ⌊(b+3)/5⌋.
(a) With x = log_b n, len(n²) + len(n³) = ⌊2x⌋ + ⌊3x⌋ + 2. This is non-decreasing in n; for x < L − 1 it is ≤ 5L − 5 < b,
for x ≥ L it is ≥ 5L + 2 > b. Since b ∈ {5L−3, 5L−2, 5L−1, 5L}, solving ⌊2x⌋ + ⌊3x⌋ = b − 2 case by case gives
I_b = {n : b^(x₁) ≤ n < b^(x₂)} with (x₁, x₂) = (L−1, L−2/3), (L−2/3, L−1/2), (L−1/2, L−1/3), (L−1/3, L) respectively.
So every n ∈ I_b has exactly L digits, (b−2)/5 + 1 = L in all four cases, and Lean's `I b` (cut at b^((b−2)/5+1)) is the
whole set; x₂ − x₁ ≥ 1/6, so |I_b| ≥ b^(L−1)(b^(1/6) − 1) − 1 ≥ b^(L−1) once b^(1/6) ≥ 2 + b^(1−L), e.g. for b ≥ 128.
(b) The residue r₀ = 0 (b even) or r₀ = (b − 3)/2 (b ≡ 1 mod 4) satisfies r₀²(r₀ + 1) ≡ b(b − 1)/2 (mod b − 1): for b even
the right side is (b/2)(b − 1) ≡ 0; for b ≡ 1 (mod 4), M = b − 1 ≡ 0 (mod 4), the right side is ≡ M/2, and
r₀²(r₀+1) = (M/2 − 1)²·(M/2) ≡ M/2 because (M/2 − 1)² is odd. So A_b ⊇ {n ∈ I_b : n ≡ r₀ (mod b − 1)} and
|A_b| ≥ ⌊|I_b|/(b − 1)⌋ ≥ b^(L−2) for admissible b ≥ 128 (|I_b|/(b−1) > b^(L−2), an integer bound). ∎
*Computation:* `W2/c24/sizes.py`, run on ivory under the IVORY-RULES wrapper
(`nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 300 python3 -I sizes.py'`), output `W2/c24/sizes.out`: for
every admissible b from 6 to 400 the interval of (a) is exact at both ends, the witness of (b) is in the class,
|I_b| ≥ b^(L−1) fails last at b = 8, and |A_b| ≥ b^(L−2) never fails (exact residue counts). The witnesses agree with
`Z3/b1/legal.py` (our reader's check of the paper's §1, b = 6…200).

**Corollary 2 — proved here, from CT.** *Assume H1, H2, H3 of CT §2. Then ¬conj2.* More precisely, along the admissible
prime powers ln Z_b/(L·ln b) → 1, while conj2 forces lim sup ln Z_b/(L·ln b) ≤ 1/2 − ε.
*Proof.* Lean's Z_b equals CT's #{n ∈ A_b : n nice}: a nice n has len(n²) + len(n³) = b (a permutation of b letters),
lies in `I b` by Lemma 3 (a), and lies in `A b` since n² + n³ ≡ its digit sum = Σ_{d<b} d = b(b − 1)/2 (mod b − 1); CT's
"nice" (X and a bijection of the middle onto D, on canonical positions) is the same event on I_b (read, CT §0; CT's
L = ⌈b/5⌉ equals ⌊(b+3)/5⌋ for b mod 5 ≠ 1). CT §1 gives b₁ such that for admissible prime powers b ≥ b₁,
Z_b ≥ ½(b − 1)·b!/b^b·|A_b| ≥ ½·e^(−b)·b^(L−2) (b! ≥ (b/e)^b; Lemma 3 (b)). Take b = 2^k with k odd, k ≥ 7: admissible
(2^k mod 4 = 0; 2^k ≡ 1 mod 5 iff 4 | k). If conj2 held with ε, p, g, Lemma 1 would give, for these b ≥ b₁,
L − 2 − b/ln b − log_b 2 ≤ (1/2 − ε)L + g(b). Since b ≤ 5L + 1, dividing by L gives 1/2 + ε ≤ g(b)/L + O(1/ln b) + O(1/L),
whose right side tends to 0: a contradiction. The upper limit: Z_b ≤ |A_b| ≤ b^L. ∎

**Corollary 2′ (H1 on a subsequence) — proved (the referee's §4 of `W2/REFEREE-C24.md`, which I accept).** Let S be any
infinite set of admissible prime powers and H1|S be H1 with "every admissible prime power b ≥ b₀" replaced by "every
b ∈ S with b ≥ b₀". Then H1|S ∧ H2 ∧ H3 ⇒ ¬conj2, and ln Z_b/(L·ln b) → 1 along S. *Proof sketch.* In CT, H1 is invoked
only in §4 step 3 (the unprojected dense terms and case B), each time at the base b under consideration; H2 is a
statement for all b, and H3 and Lemma B's thresholds hold at all large admissible prime powers. So CT's proof gives its
inequality as b → ∞ in S. The proof of Corollary 2 uses that inequality only on an infinite set of admissible b ≥ 128,
with S ∩ [128, ∞) in place of the powers of two. ∎ S need not consist of powers of two.

Remarks. (i) Superseded by Corollary 2′ (it was a judgement in the first version). (ii) **Proved here:** the corollary needs no threshold. The README's "above about 2·10⁴" is where the *model* count first
exceeds b^(L/2); the pinned statement has o(L) slack, so no single base refutes it, and CT's threshold is ineffective
anyway: even conditionally no explicit base is known at which the bound fails. (iii) **Nothing unconditional follows**
(my judgement, with the reason): the refutation needs ln Z_b ≥ (1/2 − o(1))·L·ln b on an infinite set, i.e. existence of
nice numbers in large bases; the outside proof counts roots with distinct exterior and middle in D but allows repeats in
the middle (`Z3/READING-PAPER.md` §0, read), and the routes in the record give no lower bound on Z_b in large bases, not
even Z_b ≥ 1. The tolerance looks
generous (a share b^(−L/2) of the model suffices) but does not weaken what a proof must do: a lower bound by
main term minus error must beat its error at the main term's scale, whatever the target (my judgement). (iv) **Conjecture 4
is untouched by counts** (proved here, trivially): Z is a term of its bound, so no lower bound on Z can contradict it.

## 3. Does the outside proof change the listing problem? R1 to R6

The outside proof's tools (read, `Z3/READING-PAPER.md` §2): precision bought with windows of Θ(b/log b) digits and power
savings in N = b^L; recursion over scales with a random-sign trick at both ends; comparison lemmas valid for every bounded
test; conditioning on the actual unused alphabet D; Gowers norms lifted through carries (dense products); one common
rational projection Π for the sparse products. All are statements about averages over A_b (or classes mod b − 1).

Two facts used below. **Scale.** (a) *Proved here:* in conjecture 2's metric e^(Cb) = b^(Cb/ln b) ≤ b^(5C(L+1)/ln b) =
b^(o(L)), so every e^(O(b)) loss is free there. (b) *Proved here (the referee's repaired wording):* a power-saving error
C|P|^(1−δ) with C ≥ 1 is ≥ 1 on every non-empty set; a relative error e^(−Db)·|P| is < 1 only on sets smaller than
e^(Db). (c) *Read, via `Z3/READING-PAPER.md`, not in the paper itself:* the outside estimates are proved only for
P = A_b (and classes mod b − 1), where the absolute errors |A_b|·e^(−Db) and |A_b|^(1−δ) are ≫ 1, and nothing in them gives
an estimate on sets of size e^(O(b)). (The first version said that both error shapes are ≥ 1 "unless |P| is bounded";
that was wrong for the relative shape, which is below 1 on sets smaller than e^(Db).)
**Lemma 4 (uniform comparisons cannot certify emptiness) — proved here.** Let c : P → C map a non-empty finite set of
roots to configurations (the digits a comparison looks at), π a probability on C, and suppose a bound
Σ_{n∈P} ψ(c(n)) ≤ |P|·Σ_γ π(γ)ψ(γ) + ρ holds for every ψ : C → [0, 1] with one ρ. The *certificate* for an event E ⊆ C is
the upper bound |P|·π(E) + ρ this comparison gives for #{n ∈ P : c(n) ∈ E}. If E contains a configuration of π-mass
≥ π(c(n₀)) for some n₀ ∈ P (for π uniform: E ≠ ∅), the certificate for E is ≥ 1. *Proof.* ψ = 1_{c(n₀)} gives
1 ≤ |P|π(c(n₀)) + ρ ≤ |P|π(E) + ρ. ∎ Without the hypothesis the conclusion can fail: for non-uniform π and E carrying only
configurations lighter than every attained one, |P|π(E) + ρ < 1 is not excluded. The lemma also covers one comparison
applied to one test only; an argument combining several comparisons non-linearly is outside it (my judgement). It is the analogue, for test-uniform bounds, of Lemma 2 (i) and Lemma 2b (b) of
`DAN12/C2/ASSESSMENT.md` §2.1 (nearest earlier items). The outside comparisons (§§6, 7, 10 (2e) of the paper as read in
`Z3/READING-PAPER.md` §2 items 6 and 9, and CT §2) are of this form with ρ uniform in the test. For §10 (2e), π is the law
of (D, W*) with W* uniform digits, and the hypothesis holds whenever E meets {D(n)} × [b]^(2w) for some counted n (my
judgement, on the readings cited).

- **R1** (an exact evaluation in |P|^(1−δ) of a non-trivial digit-product sum along squares, or of a pair-collision count
  for (n², n³)). **Not met by the outside proof.** Every statement in it is asymptotic with error terms; the one exact value
  it computes, Π(∏ 1_D) (§16), is the projected model value, not a sum over roots (read, `Z3/READING-PAPER.md` §2 item 11;
  agreed there: "R1 unchanged"). The inputs before this round stand as recorded: C2.2 (a fixed number of tests,
  δ = 1/176400) meets R1 only in its weakest sense (read, README); W.1 (up to √b tests in the upper positions,
  H^(ε(b))) does the same (my judgement, from EXPERIMENTS W.1). About b simultaneous tests, which niceness needs, remain without any exact sublinear method.
- **R2** (an algorithm or a lower bound for listing pairs under a sparse test on an interior block of a product, on
  structured lists). **Not met by the outside proof:** it contains no algorithm; its Cauchy–Schwarz on four translates
  (§7) is an averaging device (read). Before this round: C4.2 is an algorithm of this kind for a relative (window
  w ≤ s/2, lists with M ≥ B^(19/20), δ = 1/16 or 1/40, 2^b absorbed only from b ≈ 10^317; at w = s no saving, referee B
  of PR 155, read), so, by my judgement, R2 is met in a weak sense for a relative. **My judgement:** it does not reopen conjecture 2: in
  conjecture 2's metric its output (pairs passing ends and a short window) is still b^(L−o(L)), and it stops exactly at
  Dan's window. C4.1 (OV-hardness of a relative with one common forbidden set) is a lower bound for a relative; every
  pair it builds fails `JoinPasses` (read), so nothing follows for conjecture 4.
- **R3** (a new exact necessary condition readable from a partial view, passing the overlap-exchange benchmark).
  **Not met.** The outside proof produces no exact condition. Its §5 and H2 (CT §2: for a uniform bijection onto a
  Fourier-flat set, the rational phases with denominators ≤ e^(Cb) coprime to b, other than those of b − 1, average to
  o(1)) point the other way: no further congruence on a permutation block in aggregate (my judgement; an averaged
  statement, not one about every n; the exact question is P6, assigned elsewhere).
- **R4** (a local law at single labels with an explicit error; existence in large bases). **Not met.** Its existence
  clause is met conditionally on H1–H3 (CT); its "explicit error" clause is not met even conditionally (CT's errors are
  o(1) with ineffective thresholds, δ(b) of H2 unspecified; CT §5). Its consequence is Corollary 2. As R4's own text says,
  it does not help the search, and it does not touch conjecture 4.
- **R5** (a measured gain ≥ ×1.3 on the pairing). **Not met.** Every statement of the outside proof is asymptotic with
  thresholds of b ≥ 2^(10^15) in its Lean form (read, `Z3/READING-PAPER.md` §1); nothing is an algorithm or a pruning rule.
- **R6** (a valid upper bound on the number of nice numbers in a set, within 1/μ of the model, by a phase-sensitive
  argument that is not a smoothed count of bounded order). **Not met.** The outside proof's only upper bound for nice
  numbers is #nice ≤ |A_b|·e^(−(0.478+o(1))b) from §8 (1) (read, README; a source's claim, read once here, not refereed).
  μ is the model's mean count on the set (`DAN12/C2/ASSESSMENT.md`, angle G: 10⁻⁵ to 10⁻³ at the bases concerned; checked).
  On A_b at large b the model mean μ = (b − 1)b!/b^b·|A_b| is ≫ 1, so a bound within 1/μ of the model would be below 1;
  the §8 (1) bound exceeds the model by e^((0.522+o(1))b). On the sets with μ < 1, where R6 matters, the outside proof
  gives no estimate (Scale (c)), and its comparisons fall under Lemma 4. (The first version's parenthetical
  "≥ 1/μ at every base, since μ ≈ e^(−b)·poly" misread μ as a per-root probability and was wrong.)

**Answer to part (2), my judgement on the evidence above:** no technique of the outside proof changes the listing problem.
It shows that approximate counts reach past the middle-digit obstruction; the listing faces (O) and (H) of
`DAN12/C2/ASSESSMENT.md` §1.2 are about exact decisions and exact sums, and the outside methods give neither. Paragraph
for `DEAD-ENDS.md` §1: *"The outside proof of conjecture 3 as a listing tool [P/J]: its estimates are averages over A_b
with errors |A_b|·e^(−Db) or |A_b|^(1−δ), far above 1, and nothing in them gives an estimate on sets of size e^(O(b)),
where emptiness would have to be certified; its comparisons hold uniformly over all bounded tests, and such a bound
never proves a non-empty set free of an event E when E contains a configuration at least as likely under the
comparison's model as one actually attained (automatic for a uniform model) (C24, Lemma 4). Its one upper bound on nice numbers,
|A_b|·e^(−0.478b), is e^(0.522b) above the model. None of R1–R6 is met (R4 only conditionally on H1)."*

## 4. My angle: the readings of conjecture 2 under the conditional count

Criterion, fixed at 15:07 UTC before the work (`W2/c24/PLAN.md`): success if each of three readings is either settled by
H1–H3 at large admissible prime powers (complete proof) or shown equivalent there, under H1–H3, to a named statement
without ε; failure otherwise. The readings, with their quantifier prefixes:
- **R-lit** = conj2 (§1).
- **R-sub** = ∃ε>0 ∃p ∃g = o(L) ∀b≥2: RunsWithin p [b] ((b^((1/2−ε)L) + Z_b)·b^(g(b))) (outputList = niceList b).
- **R-poly** = ∃ε>0 ∃p ∃g = o(L) ∃C,k ∈ ℕ ∀b≥2: RunsWithin p [b] (b^((1/2−ε)L+g(b)) + C·b^k·Z_b) (outputList = niceList b). Nearest earlier item: `DAN12/C2/ASSESSMENT.md` §1.1
("the readings with content are 'b^((1/2−ε)L) plus output' and 'a cost far below Z at bases 60–200'"), and BX.4.
Throughout, "large admissible prime powers" means admissible prime powers b ≥ max(b₁, 128), b₁ from CT.

**R-lit: false under H1–H3.** Corollary 2 (proved here).

**Proposition 5 (R-sub is exhaustive search) — proved here.** Let p₀ be the program that first tests b mod 5 and b mod 4
and, if b is inadmissible, writes the empty list; otherwise it enumerates n < b^((b−2)/5+1), tests `Nice b n` digit by
digit and writes the nice ones in increasing order. (Z_b = 0 at inadmissible b, proved here: for b ≡ 1 (mod 5),
⌊2x⌋ + ⌊3x⌋ = 5L − 1 has no solution by the case analysis of Lemma 3 (a), so I_b = ∅; for b ≡ 3 (mod 4), M = b − 1 ≡ 2
(mod 4), the target M/2 is odd and n²(n + 1) is even, impossible mod 2.) Its cost is at most b^(L+O(1)) at admissible
b (b^L candidates by Lemma 3 (a), each in poly(b) bit operations in the logarithmic-cost model). Under H1–H3, at large
admissible prime powers, Z_b ≥ ½e^(−b)·b^(L−2), so b^(L+O(1)) ≤ Z_b·2e^b·b^(O(1)) = Z_b·b^(O(b/ln b)) = Z_b·b^(o(L)) by
Scale (a). Hence p₀ meets R-sub at those bases, for every ε, with g(b) = O(b/ln b). ∎ To meet R-sub at every b ≥ 2 the
same program p₀ (with its admissibility test, which disposes of the inadmissible bases at cost poly(b)) suffices as soon as Z_b ≥ b^(L−o(L)) at every large admissible base, a counting statement (call it COUNT); at
admissible bases where COUNT fails, R-sub asks what R-lit asks. **So R-sub has no algorithmic content wherever the
count is near the model.**

**Proposition 6 (R-poly is output-polynomial listing) — proved here.** Let POLY be: *there are a program and C, k such that
at all sufficiently large admissible prime powers the program writes `niceList b` within C·b^k·Z_b* (the threshold
is not explicit, since CT's b₁ is ineffective). Under H1–H3, R-poly restricted to
large admissible prime powers is equivalent to POLY. *Proof.* There ln Z_b ≥ (1 − o(1))·L·ln b (Corollary 2's proof), so
for any ε > 0 and g = o(L), b^((1/2−ε)L+g(b)) ≤ Z_b for b large: R-poly's bound lies between C·b^k·Z_b and (C+1)·b^k·Z_b.
Both directions follow (the finitely many small bases are absorbed into C). ∎ ε plays no role at those bases.
*What POLY demands* (proved here from H3's §8 (1), read in CT §2, and CT): Z_b ≤ #(X ∩ A_b) = |A_b|·e^(−(0.478+o(1))b), so
POLY needs a saving of at least e^((0.478+o(1))b)·b^(−k) over exhaustive search; any program that spends an operation on
every exterior-distinct root of A_b meets POLY only if Z_b ≥ |A_b|·e^(−(0.478+o(1))b)/(C b^k), i.e. only if the true count is
e^((0.522+o(1))b) above the model. If Z_b is within b^(O(1)) of the model value (b − 1)·b!/b^b·|A_b| (a lower bound is CT;
the matching upper bound is open, cf. `EX/C1-CONDITIONAL.md`, which needs a further hypothesis H4 for it), POLY needs a
saving e^((1−o(1))b): b^(O(1)) work per nice number. In the assessment's terms, R-poly is the gap from the view floor
N_b·e^(−0.478b) (as the count of X: a source's claim, the paper's §8 (1), part of H3, read once here, not refereed) down
to Z_b, which by my judgement is the middle problem in full; conjecture 4 is already stated in this output-polynomial form.

**Outcome by the criterion: success** (R-lit, R-sub settled by complete proofs under H1–H3 at large admissible prime
powers; R-poly shown equivalent there to POLY, which does not mention ε). What it changes: the only asymptotic reading of
conjecture 2 with algorithmic content is output-polynomial listing; the b^((1/2−ε)L) term matters only at bases where the
count is far below the model. It does not reopen conjecture 2: by my judgement POLY is (O) of the assessment at its
hardest.

## 5. What I recommend for the record (nothing done; files outside my folder untouched)

- README, conjecture 2, the framing remark ("based on the uniform-digit model and not a proof … cannot hold there"):
  add that the refutation is now a theorem conditional on H1 on an infinite set of admissible prime powers, H2 and H3 of
  `EX/CONDITIONAL.md` (C24 Corollaries 2, 2′; asymptotic, no explicit base), and that under the same hypotheses the output-sensitive reading is either trivial (slack b^(o(L)) on
  the output) or output-polynomial listing (slack b^(O(1))).
- `DAN12/C2/ASSESSMENT.md` §1.1 "readings with content": as the previous item. R1–R6 unchanged; R4 met conditionally.
- `DEAD-ENDS.md` §1: the paragraph of §3 above.
- Refereed once (`W2/REFEREE-C24.md`): Lemmas 1, 3, Corollary 2, Propositions 5, 6 proved; Lemma 4 proved once its
  certificate is defined; all repairs applied in this file.

## Author's reply

I accept every repair of the referee's report. I have no disagreement to record. I checked the R6 correction against
`DAN12/C2/ASSESSMENT.md`, angle G (lines 398–399): μ is the model mean count on the set. The referee is right that my
parenthetical misread it.

## Files

`W2/c24/PLAN.md` (criterion, 15:07 UTC), `W2/c24/sizes.py`, `W2/c24/sizes.out` (Lemma 3 check; one run on ivory, a few
seconds, under the wrapper, load 1.16). The M4 was not used, so the coordinator's corrected M4 counting rule did not
apply. No subagents, nothing under /tmp, nothing sent anywhere. `ps -o pid,ni,etimes,cmd -u $USER` at 15:11 UTC: none of
the listed processes is mine (they belong to other agents' folders and sessions).
