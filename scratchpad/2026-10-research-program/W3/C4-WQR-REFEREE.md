# Referee report on C4WQR (`W3/C4-WQR.md`)

Marks: [P] derived here, [L] read (place named), [C] computed (file in `W3/c4wqr-ref/`, exhaustive or not),
[J] judgement. Nothing here is a proof or a refutation of conjecture 4.

## State

Started 2026-12-27 06:01 UTC, complete at the time in the last line of this file (from `date -u`). Every check
of the brief is answered below. Nothing of mine runs on any machine. All computations on ivory, one at a time,
`nice -n 19`, `ionice -c3`, 1.5 GB cap, `timeout 20`, load below 0.6 before each; the M4 was not used.

## Limits first

- Every algorithmic statement is in the word model of `W3/C4-PROVE.md` §1 (operation counts in writing, no RAM
  program), as in the report. I accept that model and check the counts, not `RunsWithin`.
- Computations are at small bases (decomposition b ≤ 24; gadgets d ≤ 4, resp. d ≤ 5). At those bases every
  one-key class has at most 3 entries (`classes.txt`), so the size-dependent steps (Lemma U with p ≥ 2, the
  τ_b split) are tested only for their bookkeeping, not on inputs where SMK_≥ says anything.
- Item 5 gives a [P] statement about what padding and black-box use of the dense bound can reach. It is not a
  proof that the dense bound fails to imply SMK_≥: if conjecture 4 holds, both are true and the implication holds.

## Errors (first)

1. **The chain of §0 (lines 33 to 35) and of the brief's item 4 has an unsupported middle link.** It reads
   "conjecture 4 ⇒ SMK_≥ ⇒ (Theorem K's conclusion on every valid input) ⇒ the pinned bound on dense inputs".
   The report's own Theorem K\* (lines 166 to 178) gives from SMK_≥ the bound with the extra term τ_b·b·2^b·M,
   and says this term is not absorbed below the dense size. So the link is not proved; I do not claim it is
   false. [P] It is not absorbed by the two bounds that proof can give for the small pairs either. Theorem K's form (b·2^b)^γ·M^(2−γ) gives M² at M = b·2^b. Write M = (b·2^b)^t with t slightly
   above 1. The cost of the class pairs whose shorter side is below τ_b is either τ_b·Σq (the report), which
   is (b·2^b)^(t+2−2δ), or τ_b^δ·Σ q·p^(1−δ) (my variant), which is (b·2^b)^(2δ−2δ²+t(2−δ)). Both exponents
   exceed 2t − γ(t − 1) near t = 1, for every γ > 0. The obstruction is concrete: many small prefix classes,
   each with its own mask, against one large suffix class. SMK_≥ says nothing about them, and they cannot be
   merged, because merging gives more than one mask. **Repair:** "conjecture 4 ⇒ SMK ⇒ (Theorem K's conclusion
   on every valid input)", and "SMK_≥ ⇒ (Theorem K\*'s bound on every valid input) ⇒ dense". Line 183 already
   states the order correctly. Only §0 and the dead-ends paragraph inherit the wrong link (the paragraph only
   implicitly).
2. **"Strictly smaller kernel" (line 33, §0; brief item 4) is not proved in either sense.** SMK_≥ implies the
   dense bound (Theorem K\*). As a target for the dense regime it is therefore at least as hard as the dense
   bound, not smaller. It is weaker than the per-query WQ\* (WQ\* ⇒ SMK ⇒ SMK_≥), but no strictness is proved
   anywhere. **Repair:** "a statement between conjecture 4 and the dense bound, implied by the per-query
   query, about simpler inputs (one mask, no range, no disjointness)". Drop "strictly" and "smaller".
3. **Slip in Lemma P, line 112:** "Both C4.24 gadgets … have b > d > log₂N: excluded by (a)". For WQ\*_≥ the
   bound of (a) is b < (2 + o(1))·log₂N/(1 − 2δ₀), so b > d does not suffice. Gadget 2 (b = 40d + 102) is
   excluded by (a) only when 20·C·(1 − 2δ₀) > 1. For AWQ\* the claim holds when C ≥ 1. The point is moot,
   because Lemma G kills both gadgets anyway. Repair: add that condition.
4. **Minor (wording, §1 lines 69 to 70).** "The proof needs only this form" quotes only the query sum. The
   preprocessing sum Σ|A_c|^(2−δ₀) enters too; AWQ\* covers it, since it is a total cost. AWQ\* is defined on
   dense inputs only, so it suffices for Theorem K's dense clause, not for its bound "for every valid input".
   Repair: say so.
5. **Evidence gap (not an error of statement).** `sm_decomp.py` tests (i) pair by pair inside each class pair.
   It does not run the algorithm of Theorem K\* (band removal, boundary prefixes, range-free SM sub-inputs
   listed by the window alone, Lemma U blocks). My `kstar.py` does that (item 4).

No [P] statement of the report other than the §0 chain link (error 1) was found false.

## Verdicts per item

**1. WQ\* and the reading of Theorem K's proof: CONFIRMED (wording repair 4).** [P] The queries Q\*(X, Y) are
exactly those of the proof of Theorem K (`W3/C4-PROVE.md` §3.4 [L], re-read): one per alive y and class c with
H_c ∩ G(y) = ∅ and the residue condition, with F = H_c ∪ G(y), the range of (i) and A_c. By Lemma 1.1 [L] the
answers partition `joinOutput`. The per-query bounds enter the proof only through the sum
c·b^k₀·(|Y|·K + |Y|·Σ_c|A_c|^(1−δ₀) + Z), plus the preprocessing sum; Hölder turns that sum into the bound.
Padding: Y is padded with arbitrary distinct suffixes in [0, B). The padded input is valid (`JoinInput` only
asks distinctness and ranges, [L] `Statements.lean` l. 105 to 110). The classes come from X alone, so the
padding suffixes leave the classes unchanged and only add queries (y, c). [P, C] Sharper: pad X instead, with
all prefixes of the other residues mod b − 1. Any alive one-key set S of residue r is then exactly a class.
This works at every b at which a dense input exists at all. The log-scale decisions coincide with the
existence test at every b ≤ 4·10⁶ (`thresholds.txt`, row "X pad X"). The report's 1,048,937 is right but not
sharp. Large-array form (Lemma S): [P] confirmed, on dense inputs only (as stated).

**2. Proposition A: CONFIRMED.** ⇒ [P]: the answers of AWQ\* stripped of tags are `joinOutput` (any order is
allowed: `.Perm`, [L] `Statements.lean` l. 122), and on dense inputs b·2^b ≤ M^(1/2), so the bound is
M^(2−δ₀/2). ⇐ [P]: tag each output pair (x, y) by (key of x, y) at poly(b) each and group the pairs by tag at
poly(b)·Z. The constants are those of the pinned program times poly(b), uniform in the input. The report omits
one point, and it is harmless: if AWQ\* must also list the queries with empty answers, there are at most
|Y|·K ≤ |Y|·K^δ·|X|^(1−δ) ≤ (b·2^b)^δ·M^(2−δ) of them, which fits the bound. The direction ⇒ uses nothing beyond the amortised statement.
[J] The equivalence holds by construction: AWQ\* is the tagged join with a budget weaker than the dense one.
The class-sensitive amortised form (budget Σ_c|A_c|^(2−δ₀) + |Y|·K + |Y|·Σ_c|A_c|^(1−δ₀) + Z, before Hölder)
is not covered by Proposition A. [P] It is not implied by the dense bound through the pinned program: with one
class, |Y| = M and |X| = M^a with a < (1 − δ)/(1 − δ₀), it asks M^(1+a(1−δ₀)), which is below both M^(2−δ) and
the trivial M^(1+a).
"Theorem K is a restatement" holds for the post-Hölder reading the brief prescribed, not for this one.

**3. Lemma G: CONFIRMED. Lemmas T, P, S, T′: CONFIRMED (P after slip 3).**
- Lemma G [P]: re-derived. With e = 1, x = B + t, t < b^(s−3), both squares lie in [b^(4s), b^(4s) + b^(4s−2)) for
  b ≥ 3. So `commonTop` (pinned: equal lengths, common leading digits, capped at s) begins 1, 0, 0, and x is
  dead (s ≥ 3). From NOTES §1, §2 [L]: gadget 1 has P + F₀ < b^(s−2d−1) ≤ b^(s−3) and s ≥ 16d + 17; gadget 2
  has 1 + E ≤ b^(3d+5) ≤ b^(s−3) with s = 4d + 10. The suffixes are dead: gadget 1 has y ≡ c (mod b^(2d+2)) and
  c² < b, so digits 1 and 2 of y² are 0; gadget 2 has y = b. [C] `gadgets.txt` (own transcription and own
  definitions, exhaustive over {0,1}^d): gadget 1 at d = 1 to 4 (b = 372, 2892, 2892, 5052), gadget 2 at d = 1 to 5.
  Every prefix lies in [B, B + b^(s−3)), every D begins 1, 0, 0, and 0 prefixes and 0 suffixes are alive.
  Lemma G on its whole range: exhaustive at b = 52, 53, 54, random at b = 72, 73, 92, 132; 0 violations. The
  1, 0, 0 start persists to about B + (b/2)·b^(s−3), so the lemma is conservative.
- Lemma T [P]: right. Correctness on singleton instances forces passing ⟺ orthogonality. A query not asked
  because of incompatibility is consistent with this, since compatibility is necessary for passing. For (a),
  the clock argument: run the pinned program for C·b^k·(2 + N^(2−δ)) steps. If it stops in time, read its
  output. If not, Z ≥ 2, so an orthogonal pair exists. No delay bound is needed. (b) holds directly
  (Lemma R [L] `W3/C4-REFUTE.md` §6.1). (c) needs b at which dense inputs exist (≥ 1,048,752), which is
  harmless for b growing with d. **Scope: pointwise decision reductions with "some answer nonempty" as the
  test, and one entry per vector.**
- Lemma P [P]: (a) holds for ANY reduction, pointwise or not, that writes an input for AWQ\*, for the dense
  program, or (for WQ\*_≥) an array of size at least τ: b²·4^b ≤ N^(2−ε) gives b < log₂N, and
  τ ≤ N^(2−ε) gives b < (2 + o(1))·log₂N/(1 − 2δ₀). Preprocessing at |A|^(2−δ₀) gives a stronger bound,
  |A| ≤ N^((2−ε)/(2−δ₀)); the report's is weaker but valid. (b) is pointwise only, since it needs injectivity:
  2^d < U and s + e = ⌈L/2⌉ ≤ (b + 8)/10. The constants 5C(1 − 2δ₀) and 10C follow. Neither part covers
  replication with several entries per vector beyond what Lemma R's remark says.
- Lemma S [P]: small classes cost poly(b)·|Y|·K·τ ≤ M·(b·2^b)^(2−2δ₀) ≤ M^(2−δ₀) on dense inputs. Confirmed.
- Lemma T′ [P]: confirmed under its stated hypothesis that each instance can be padded to τ_b inside one key
  pair. That hypothesis presumes one-key classes of size τ_b at the b of the reduction (see item 5).

**4. §4: CONFIRMED except the chain (error 1).** SM, range-free, SMK and SMK_≥ are well defined. On a
range-free SM input, (i) to (iii) hold for every pair, so only (iv) remains, with F = H ∪ G (Lemma 1.1).
Lemma N is trivial and right. Lemma B [P]: (n_lo − y)/B runs over (n_lo/B − 1, n_lo/B], so x′(y) takes the
values ⌈n_lo/B⌉ − 1 and ⌈n_lo/B⌉. A prefix outside the band meets [n_lo, n_hi) only if it is ⌈n_lo/B⌉ − 1 or
⌈n_hi/B⌉ − 1, so at most two such prefixes exist. Lemma U [P]: with k = ⌊q/p⌋ near-equal blocks, every block
size ⌊q/k⌋ or ⌈q/k⌉ lies in [p, 2p): q/k ≥ p, and q < (k + 1)p gives q/k < 2p; ⌈q/k⌉ = 2p would need
(2p − 1)k < q < (k + 1)p, hence k = 1 and q strictly between 2p − 1 and 2p, which is impossible. The cost bound follows.
Theorem K\* [P]: the class-pair loop costs K_X·K_Y ≤ K_X^δ·|X|^(1−δ)·|Y|. Small pairs cost ≤ τ_b·q. Σq ≤
K_Y·|X| + K_X·|Y|. Σq·p^(1−δ) ≤ (K_X^δ + K_Y^δ)·M^(2−δ) by Hölder. On dense inputs τ_b·Σq ≤ 2(b·2^b)^(2−2δ)·M
≤ 2M^(2−δ), and (b·2^b)^δ·M^(2−δ) ≤ M^(2−δ/2). So dense(δ/2) follows, as claimed. For δ → 1/2, τ_b → 1 and
SMK_≥ → SMK; nothing breaks, and δ ≥ 1/2 is not needed (SMK_≥ is monotone in δ). WQ\* ⇒ SMK is right, and by
item 1 it holds at every base with a dense input, not only from 1,048,937. [C] `kstar.py` (own program)
runs the algorithm as written: band removal, ≤ 2 boundary prefixes tested by the pinned test, every compatible
band class pair checked to be range-free SM (exhaustively) and listed by the window alone, then Lemma U blocks.
On complete lists at b = 8, 9, 10, 12, 13, 14, 17, 18, 20 (`kstar_full.txt`, 18 runs, τ = 1 and 2) and on
3,000 × 576 at b = 24 (`kstar_sub24.txt`; it covers the whole band, Z = 8,830 as in the table of §3.3 [L]):
output equal to the brute-force pinned join, 0 range-free violations, 0 block-size violations, at most 2
outside prefixes meet the range over the WHOLE prefix range, and Σq and the Hölder bound hold.

**5. Is SMK_≥ really smaller? Neither circular by padding nor shown smaller (error 2).**
- [P] **Padding reaches only the top of SMK_≥.** Assume dense(δ′). Pad a range-free SM input's Y to
  M′ = max(M, b²·4^b) entries with suffixes divisible by b². These are dead (digits 0 to 3 of y² are 0) and add
  no output; there are b^(s−2) ≥ b²·4^b of them at all large b, and finitely many b cost only a constant. The
  cost is C·b^k·(1 + M′^(2−δ′) + Z) ≤ C·b^k·(1 + M^(2−δ′/2) + Z) whenever M ≥ (b·2^b)^((8−4δ′)/(4−δ′)), an
  exponent just below 2. So dense ⇒ SMK_≥ on SM inputs above that size.
- [P] **No black-box use reaches the rest.** Any call to a dense program writes at least b²·4^b = (b·2^b)²
  cells, and its guaranteed cost is C·b^k·(b·2^b)^(2(2−δ′)). For M < (b·2^b)^(2−δ′) this exceeds M², hence
  every budget M^(2−δ″) + Z with δ″ > 0 once b is large (Z ≤ M² does not help: with M ≤ (b·2^b)^(1−η) the whole
  budget is below b²·4^b). So **SMK_≥ ⟺ dense ∧ (SMK_≥ restricted to τ_b ≤ M < (b·2^b)^(2−η))**, with
  2 − η = (8 − 4δ′)/(4 − δ′), as existential statements in the exponent (SMK_≥ is monotone in δ). The second
  conjunct is SMK on single-mask inputs below the dense size. That is SMK_≥'s content beyond the dense bound,
  and no padding argument removes it. I could not prove dense ⇒ SMK_≥, and I could not prove that it fails.
  The latter cannot be proved outright while conjecture 4 is open.
- **Vacuity.** [P] Both sides of a range-free SM input lie in one residue class mod b − 1, so min side
  ≤ ⌈B/(b − 1)⌉. [C] `vacuity.txt`: this bound is below τ_b up to b = 646, 366, 86, 26, 16 for
  δ = 0.05, 0.1, 0.25, 0.4, 0.45 (the last b where it is below). SMK_≥ is empty there. Finitely many bases do
  not matter, because the statement is asymptotic in its constants. [C] `classes.txt`, exhaustive at
  b = 17 to 30 (nine bases): band prefix classes have at most 3 entries and suffix classes at most 2, and the
  largest compatible class pair has min side ≤ 2. [J, uniform-digit model] The average one-key suffix class
  first reaches τ_b at b ≈ 94,700, 47,400, 6,000, 777, 397 for the same δ values. At the dense bases
  (b ≥ 1,048,752) the model puts classes far above τ_b, so SMK_≥ is not empty where it is used. That is a
  model figure, not a lower bound: no lower bound on alive entries exists in the record (`W3/C4-PROVE.md` §4.3
  [L]). [J] SMK_≥ is not trivial in the model either. Inside an SM input every pair is forced-compatible and
  passes with rate about e^(−0.05b), so the trivial join misses the budget throughout.

**6. Side facts: CONFIRMED.** Definitions: a valid input satisfies `JoinInput` (distinct, X ⊆ [U/b, U),
Y ⊆ [0, B)); a dense input has M ≥ b²·4^b; a dense input exists iff U − U/b ≥ b²·4^b (U ≥ B). [C]
`thresholds.txt` (own program; log scan 3 ≤ b ≤ 4·10⁶, minimal |margin| 0.034; exact integer comparison at
28 bases around the transitions, 0 disagreements): dense inputs first exist at 1,048,752 and fail for the last
time at 1,048,861, not monotone in between. The Y-padding test holds from 1,048,937 on (last failure
1,048,936). Tail [P]: the Y-padding test is s·ln b ≥ 2 ln b + b·ln 4, i.e. (s − 2)·ln b ≥ b·ln 4. Since
s ≥ (b − 6)/10, the left side is at least ((b − 26)/10)·ln b. That exceeds b·ln 4 when 1.5·(b − 26) > 1.3863·b
(using ln b > 15), i.e. for b > 343, and ln(4·10⁶) = 15.2. The report's argument is right. The same tail, with
s + e ≥ s, covers the existence test above 4·10⁶.

**7. Wording I would allow in a public record (three sentences).** *Proved (in the word model):* restricted to
what its proof uses, Theorem K's window query in amortised form is equivalent to the pinned bound on inputs with
M ≥ b²·4^b. The gadgets of C4.24 consist of dead entries only. The pinned bound on range-free single-mask inputs
with both sides ≥ (b·2^b)^(1−2δ) (SMK_≥) implies the pinned bound on those dense inputs and is implied by
conjecture 4; padding gives back from the dense bound only its single-mask inputs above about (b·2^b)^(2−η).
*Conditional on the deterministic OV conjecture:* any pointwise OV reduction to the restricted query is a
pointwise reduction to the pinned join itself, so it would refute conjecture 4. *Judgement:* whether SMK_≥ is
easier than the dense bound, or follows from it, is open. No method toward its bound exists.

## What I read, what I did not

Read in full: both briefs, `TOOLS/IVORY-RULES.md`, `W3/C4-WQR.md`, `W3/C4-PROVE.md` (all), C4.24's `NOTES.md`,
`W3/C4-REFUTE.md` §6.1 (Lemma R), the pinned `conj4`, `joinOutput` and `JoinInput` (`Statements.lean`
l. 95 to 122, public copy, read only), `W3/c4a/pinned.py` (definitions only, not imported), the author's
`pad_threshold.py`, `sm_decomp.py` and the three outputs. Not read: `CHECK-A.md`, `CHECK-B.md` of PR 170;
`Query.lean`, `check.py` (not run); the author's `gadgets_dead.py`; `W3/C4-QD.md` and its referee report;
`W3/C4-REFUTE.md` outside §6.1; the EXPERIMENTS entries.

## Slips (mine)

One small file edit (making the range-free check in `kstar.py` exhaustive) was done with a Python one-liner
not wrapped in `timeout 20`/`nice`. It ended at once, but it is a breach of the letter of the rule. Nothing
else known. No agents started, nothing under /tmp, M4 not used.

Complete at 2026-12-27 06:14 UTC (from `date -u`); at that time no process of mine was running.
