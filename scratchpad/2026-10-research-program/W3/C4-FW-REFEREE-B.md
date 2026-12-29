# Referee B on `W3/C4-FW.md` (Theorem D: the full window on the deep translated family)

Brief: `W3/BRIEF-C4FW-REF.md`, sections "What is claimed", "Common to both", "Referee B", "Hand-back". Files:
`W3/c4fw/refB/`. Written 2026-12-29, report drafted after 06:53 UTC (`date -u`). Referee A's files were not read.
Marks: [P] proved by me in writing, [L] read elsewhere (place), [C] computed by my own program (file; exhaustive or
not), [J] judgement. **Nothing here proves or refutes conjecture 4.**

## Failing steps first

**None found.** No step of Lemma W, facts (a)/(b), D1 to D6, Proposition H or Lemma T fails. Four corrections, none
of which changes the argument:

1. **D4 wording.** "by fact (a) the bins of all digits and digits below i stay" is false for the digits ABOVE i: when
   digit i moves inside its bin, the residues mod Q of higher digits move (fact (a) makes the bin of digit j depend on
   digits 0 … j−1). [C] `refb_check.py`: at (7, 500), 2046 of 2052 zone-T sweeps move some higher bin; the six that do
   not are i = s − 1. What holds, and is all D4 uses: W mod Q^s is unchanged (2052/2052), digits below i are unchanged,
   digit i keeps its residue mod Q and runs over p letters (each 2052/2052; same at (7, 510) and (7, 1000)). The
   exposure argument computes each bin at the moment it is exposed, so the product bound stands. [P]
2. **Pinned-size run.** `pinned_deep.out` uses δ = 214 at (p, Q, s) = (7, 1000, 700). The least δ with
   Q^δ·p^(3δ) ≥ b·p^(2s) is **215** [C, exact integers, ivory, under a second]: with 214, log₁₀(p^(3s−3δ)(b−1)) ≈ 1236.0
   > log₁₀(p^s Q^δ) ≈ 1233.6, so step (4) puts y ≥ B for most u [P]. T1 to T4 do not use the inequality, so that run
   stands for what it tested; it is not "the δ of the theorem". (7, 1000) also has Q < p^6 (outside C4.44's (1)).
3. **Toy splits of `deep_check.py`.** (5, 4096, 12, 3) has p = 5 (the setting asks p > 5) and fails
   Q^δp^(3δ) ≥ b·p^(2s) (least δ = 4) [C]. (7, 10⁴, 16, 5) and (11, 2²⁰, 14, 4) meet every inequality. The toy claims
   (T1 to T5) use only 3δ < s, 2k ≥ s and Q^δ ≥ p^(2s−3δ) (the script's assert), which all four splits meet; step (4)
   and y < B are never tested there. [read, not run]
4. **D6's "N ≥ b^(0.76s)".** The transfer needs N ≥ b^((1−c+6γ)s) = b^(0.7606s) [L pr218 CHECK-B lines 21–37]. With
   M_x = p^(2s)Q^(2δ) this reads 2·log_b p + (2δ/s)·log_b Q + log_b(b−1)/s ≤ 0.2394, i.e. about log_p Q ≥ 22 (C4.44's
   modulus p^(2s) needs about log_p Q ≥ 7.4) [P arithmetic, δ/s ≈ 2/(log_p Q + 3)]. True eventually since log_p Q → ∞;
   false at §9's L = 8. Asymptotic only, as the report's limits already say.

## Verdict on Theorem D

**Holds as a conditional written result, no failing step found by this referee**, conditional on: C4.44 (i); the
per-bin lower bound (every bin holds ≥ .03p letters of T ∖ E(y) on the good event of C4.44 §5 under the match); and
C4.43 with C4.44 §7's changes at the modulus p^(2s)Q^(2δ), which I find enters only through N_x and the offset (item
6 below) [L + P]. Regime: C4.44's (1) with log_p Q → ∞; thresholds not effective.

| report item | verdict |
|---|---|
| δ bounds (§3 setting) | holds [P]: δ ≤ (2s + 1 + log_p Q)/(log_p Q + 3) + 1 ≤ 2s/(log_p Q + 3) + 2 |
| Lemma W | holds [P]; identical to my FIRST formula after expanding ζ³ |
| facts (a), (b) | hold [P]; (b) needs p ∤ 3ζ, and ζ ≡ η (mod p) |
| D1 | holds [P, own derivation, item 7] [C] |
| D2 | holds [P] [C: ordered lists equal; mutant without Q^δ differs] |
| D3 | holds [P] [C] (conditional on the per-bin bound) |
| D4 | holds with correction 1 [P] [C] |
| D5 | holds [P] [C] |
| D6 | holds given the inputs [P bookkeeping; L for C4.43 at this modulus, item 6] |
| Theorem D "polynomial time" | holds [P]: ≤ s·p + b window evaluations of poly(b) bits |
| F1 "window determines η up to three values" | holds given h [P] |
| F0 / Lemma T | holds [P]: range of A over the block ≥ (3/4)B/p^r − 1 |
| Proposition H | holds [P], C4.41 `step` [L]; with h₁ ≠ 0 the step follows from Lemma W at δ = 0 |
| F2, F4, §3 idea (c), §4 equidistribution [J] | not checked |

## Item 5: my first page against the report

`W3/c4fw/refB/FIRST.md` was written from lines 117–133 and the pinned file only (06:43 UTC), before the rest was read.
- **Lemma W**: my W = (3x²y + ⌊(3xy²B + y³)/B²⌋) mod B with G = 3x·p^sQ^δη² + η³ is the report's ⌊Q^(s−3δ)ζ³/p^(2s)⌋ mod B:
  the two remaining terms of ζ³ give 3x²y and B·x³ ≡ 0. Agree. [P]
- **Facts (a), (b), D3**: I found digit i (i < s − 3δ) a function of (η mod p^(2s+i+1), h mod p^(2s−3δ)), the depth-2s+i
  digit z moving digit i through its whole bin and nothing below, the bin fixed beforehand. Agree. [P]
- **D2**: I had E(Q^kη) = E(Q^sη′). Agree. [P]
- **D4**: I predicted the first failure here: the unread shift has p^(3δ)·Q^(2δ) values against b^(3δ) top patterns and
  T_v := ⌊W/b^(s−3δ)⌋ mod b^(3δ) is fixed mod Q^δ by the read data [P; C 11/11 at three bases]. The report avoids the
  objection: it uses only the p^(3δ) top digits of h_p, each sweeping one zone-T digit inside a bin that is fixed
  anyway, so the deficit costs nothing beyond needing the per-bin bound for EVERY bin, which C4.44 §5 asserts on its
  good event [L low-sampler line 471]. My other two worries do not apply: invertibility of 3η² mod Q is not used (only
  mod p; [C] passes at Q = 510 with 3 | Q), and the quadratic term in h is harmless because zone-T digit i depends on h_p
  only to depth 2s − 3δ + j (Lemma W), so exposure in order is exact. [P]
- **D1, D5**: agree.

## Item 6: the prefix side at M_x = p^(2s)Q^(2δ)

Read: prefix-sampler NOTES §1–§8 (lines 1–514), low-sampler §7 (559–614), pr218 CHECK-A (b) (lines 36–72) and CHECK-B
lines 1–48, by grep the rest of both checks. Every place the modulus or the progression enters:

| place | how M_x enters | verdict |
|---|---|---|
| grid 𝒳 (P§1–2) | x ≡ h (mod M), x ≡ −r (mod b−1), u = x/B ∈ [1/2, 199/200): u = (j + ξ)/N, ξ = x₀/(M(b−1)), x₀ by CRT (M is a unit mod b−1: p, Q are) | through N and ξ only [P] |
| size N_x | N = B/((b−1)p^(2s)Q^(2δ)) = b^(s − 1 − 2s·log_b p − 2δ·log_b Q) = b^(s−o(s)) | [P] |
| transfer C4.37 (5) | "any real N > 0, any offset ξ; no modulus enters (5)"; needs N ≥ b^(0.7606s) | [L CHECK-B 21–25, CHECK-A 47–62]; condition: correction 4 |
| start C4.38 §2 | continuous, then grid passage O(b^T/N) | N only [L CHECK-B 31–32] |
| schedule R | largest even R ≤ s with b^(R+4) ≤ N; s − R = 2s·log_b p + 2δ·log_b Q + O(1) = o(b); R > 2s/3 + 2 and h < s/3 eventually | N only [P] |
| (3)–(6) clean counts, avoidance, next slot | uniform grid law; constants uniform in ξ | N, ξ [L P§3] |
| background (P§4–5) | not run in C4.44 (random Z); §7 bullets of low-sampler need z ≥ .7b only | no modulus [L] |
| thin cells, slope, retention (P§6) | grid rounding O(q/N); band endpoints O(b^(−h) + 1/N) | N only [L] |
| local fractions (P§7) | grid count error O(b/N), parent N|C| + O(1), O(b^(i+2)/(NΔ)) ≤ O(b^(−4)/Δ) via i + 2 ≤ R | N only [L] |
| sum of P§8 | −log ≤ O(h + s − R + bθ/δ + b√δ log b + 1); s − R gains 2δ·log_b Q ≈ 4s/(log_p Q + 3) | o(b) [P] |
| checks U ⊆ D ⊆ Z ∪ U, D repeat-free | D(x) = capped common tops of the powers of xB and xB + B − 1: a function of u to precision 1/B | no modulus [P from Statements.lean 77–84] |
| residue mod b − 1, band, A_b | x ≡ −r, y ≡ r ⇒ n ≡ 0 and b(b−1)/2 ≡ 0 mod b−1 (b even); lengths from the band | no modulus [P] |

**Low digits of x.** Nothing on the prefix side reads them: P reads only the leading digits of u², u³ (H and D), the
sieve reads lengths and n mod b − 1. That x is fixed mod b^(2δ) (indeed mod p^(2s)Q^(2δ)) is invisible to every
estimate except through N. [P from the list above; J that the list is complete — it is every use I found in P§1–§8.]
**Uniformity in h.** Every cited estimate is uniform in ξ [L CHECK-A line 40, CHECK-B line 21, low-sampler §7], so
min_h Pr[PRE] ≥ 2^(−o(b)) as D6 uses it; D6's product Pr ≥ min_h Pr[PRE]·E_h Pr[SUF⁺] is correct because the two
private draws are independent given (public data, h) and SUF⁺'s zone-T bound averages over the top digits of h_p
only, which neither SUF⁺'s choices nor its E(y) read [P]. h mod p^s ≠ 0 (C4.44 had x ≡ 0 mod p^s) changes nothing:
the prefix sees it through ξ, the suffix through Lemma W. [P]

## Item 7: t-independence from the cube expansion

n³ = x³B³ + 3x²yB² + 3xy²B + y³, window = ⌊n³/B²⌋ mod B = (3x²y + ⌊(3xy²B + y³)/B²⌋) mod B. Put x = h + tM, M =
p^(2s)Q^(2δ), y = Q^(s−δ)η. In 3x²y the t-terms 3(2htM + t²M²)Q^(s−δ)η carry p^(2s)·Q^(2δ+s−δ), a multiple of B.
In the carry, 3tM·y²B/B² = 3tM·Q^(2s−2δ)η²/(p^sQ^s) = 3t·p^sQ^s·η² = 3tBη², an integer multiple of B, so the floor
moves by a multiple of B. Hence the window depends on (h, y) only. [P] Both exponents are needed: [C] the mutant
modulus p^(2s)Q^(2δ−1) changes the window at every instance (11/11).

## Item 8: my programs

`W3/c4fw/refB/refb_check.py` (my own; transcribes `rootLen`, `dig`, `lowDigits`, `Nat.digits`, `commonTop`,
`forcedDigits`, `joinWindow`, `A` and `JoinPasses`; windows always from the digits of n³ for n = x·B + y, x in the
band and in both progressions). PINNED bases, s = rootLen/2, the least δ, all inequalities met: (p, Q) = (7, 500)
b = 3500, s = 350, δ = 114, zone L = 8 (6 reps, `run3500.out`); (7, 510) b = 3570, 3 | Q, δ = 116 (3 reps,
`run3570.out`); (7, 1000) b = 7000, s = 700, δ = 215, zone L = 55 (2 reps, `run7000.out`). On the M4, nice 19,
06:49–06:53 UTC. Random instances; exhaustive over z at EVERY zone-L level and EVERY zone-T position of each instance.
Toy public data: random permutation, 10 markers, |Z| = b/50 (the prefix is not simulated, so Z is shrunk to let a
plain walk find clean low words); step (1) replaced by a uniform walk on η′ mod p^s with distinct nonzero letters in
T ∪ markers, V := the markers hit.

| claim (all runs together) | checks | false |
|---|---|---|
| D3 digit i a function of (e, h_p mod p^(2s−3δ)) (random completions, random h_Q and top of h_p) | 1295 | 0 |
| D3 lower digits fixed / bin fixed / p distinct values, each | 185 | 0 |
| mutant depth 2s + i + 1 sweeps digit i | 185 | 185 (as required) |
| D5 u < b − 1, η < p^sQ^δ, y < B, p ∤ η, y ≡ r, each | 11 | 0 |
| D2 E(Q^kη) = E(Q^sη′) as ordered lists / mutant without Q^δ | 11 / 11 | 0 / 11 |
| D1 window independent of t / mutant modulus | 33 / 11 | 0 / 11 |
| zone L of the actual output in T ∖ E | 11 | 0 |
| D4 lower digits fixed; W mod Q^s fixed; digit-i bin fixed; p values, each | 4386 | 0 |
| D4 as worded ("bins of all digits") | 4386 | 4375 (correction 1) |
| mutant: h_Q change keeps all bins | 33 | 33 (as required) |
| FIRST: T_v mod Q^δ fixed under the unread shift | 11 | 0 |
| test-only completion of zone T (top digits of h_p chosen greedily; NOT the trial) | 11 | 2 |
| pinned n ∈ A_b on the completed pairs | 11 | 0 |

The two failed completions are at instances where some bin of the toy T ∖ E(y) is empty (`bins_ok=False`), the case
the per-bin bound excludes. **Full `JoinPasses`**: on all 11 completed pairs conjunct 1 (n ∈ A_b) is true, the E(y)
part of `forcedDigits` is repeat-free and the window misses E(y) (9/9 complete windows), but `JoinPasses` is FALSE
because D(x) of an arbitrary x in the progression has repeats (e.g. 1161 distinct of 1398 at b = 7000) and meets the
window: no prefix trial was run. At computable pinned sizes the prefix cannot be run either (s − R is most of s:
N ≈ b^(8.4) at b = 3500, b^(56) at b = 7000), so **the iff of D6 was not tested by computation**; it is proved in
writing below.

## Point 4 (a): δ

- Q^δp^(3δ) ≥ b·p^(2s) is used exactly once, for η < p^sQ^δ: e < p^(3s−3δ) after step (3), u ≤ b − 2 (Q^k p^(3s−3δ)
  is a unit mod b − 1, so u is unique mod b − 1), η < p^(3s−3δ)(b − 1) < p^sQ^δ ⇒ y < Q^kp^sQ^δ = B. [P]
- 3δ < s: zone L nonempty and Q^(s−3δ−i) ≥ Q in fact (b) at i ≤ s − 3δ − 1; 2k ≥ s: y² ≡ 0 mod Q^s (D2), and 3k ≥ s.
  Both hold eventually (δ/s ≤ 2/(log_p Q + 3) + 2/s). [P]
- δ = o(s) iff log_p Q → ∞, which (1) gives (log_b p → 0). Losses: .03^(3δ) = exp(−10.5δ) ≈ exp(−2.1b/(log_p Q + 3));
  Q^(2δ) adds 2δ·log_b Q ≈ 4s/(log_p Q + 3) to s − R. At §9 step 1, Q ≈ 100p^(L−1), so log_p Q ≈ L − 1: at L = 8,
  3δ ≈ 0.6s and the window loss is ≈ e^(−0.21b) (a constant fraction of b) and the transfer condition fails
  (correction 4); both are o(b) only as L = ⌊(log₂log₂ d)^(1/10)⌋ → ∞. [P arithmetic]
- δ = 214 at (7, 1000, 700) is not the theorem's δ (215); toy splits: correction 3.

## Point 4 (b): validity of the suffix list

`JoinInput` asks of Y only: distinct entries and y < b^s [L Statements.lean 104–110]; no band or length on y, no
condition on p ∤ η. y < B: point (a). Distinctness: E(y) ∩ M = V because V ⊆ E(y) ⊆ T ∪ V and T ∩ M = ∅, so distinct
vectors give distinct y (repeated vectors removed, §9 step 2). C4.44's (2): y ≡ r by step (4); E(y) repeat-free and
V ⊆ E ⊆ T ∪ V by D2 from step (1); y = Q^kη instead of Q^sη′, which (2) as written does not allow literally, but every
use of (2) downstream is through E(y), y < B and the residue [P from low-sampler lines 41–48 and §9]. The sieve A_b
is met by the pair: lengths from the band x/B ∈ [1/2, 199/200) with y < B, digit sum from n ≡ 0 mod b − 1 [P, C].

## Point 4 (c): the pass equivalence

Pinned [L Statements.lean 93–95]: `JoinPasses` = n ∈ A_b ∧ `forcedDigits` repeat-free ∧ no forced digit in the
window. The window is not tested for repeats or for 0: **window digits may repeat and may be 0** (confirmed).
On verified outputs: forcedDigits = E(y) ++ D(x) with E(y) repeat-free ⊆ T ∪ V, D(x) repeat-free ⊆ Z ∪ U, U, V ⊆ M,
and T, Z, M disjoint, so E ∩ D ⊆ U ∩ V. If U ∩ V = ∅: forced digits repeat-free; the window ⊆ T ∖ E(y) misses E(y)
and misses D(x) ⊆ Z ∪ U; n ∈ A_b; so the pair passes. If U ∩ V ∋ m: m ∈ V ⊆ E(y) and m ∈ U ⊆ D(x), a repeat, so it
fails. Since the window depends on (h, y) only (item 7) and every retained x shares h, the window test of SUF⁺'s
step (5) holds for EVERY retained cross pair, not just the witness. [P]

## Point 4 (d): §9 at full width

Read low-sampler lines 679–749.
1. **Step 1** (base): unchanged; it must also deliver log_p Q → ∞ (for δ = o(s) and correction 4): it does,
   log_p Q ≈ L − 1 with L → ∞. [P]
2. **Step 2** (one repetition): public data drawn once, now including h mod p^(2s)Q^(2δ); PRE per U, SUF⁺ per V;
   lists valid (4(b)); label recovery; residues sum to 0 and lengths correct (A_b); every retained pair passes the
   PINNED `JoinPasses` iff U ∩ V = ∅ (4(c)); the fixed witness is kept with probability ≥ 2^(−o(b)) (Theorem D). [P
   given Theorem D]
3. **Step 3** (cutoff simulation): needs only that probability n₀^(−o(1)), b = Θ(log n₀). Unchanged. [L, read]
So: **if the pinned bound of conjecture 4 (pinned `JoinPasses`, pinned output and output charge) holds on valid lists,
then the randomized Orthogonal Vectors conjecture of `W3/C4-QS.md` §1 fails**, conditional on Theorem D and on the
chain C4.36 to C4.44 as listed. |I| = o(b) entered §9 only through the window cost (step 2's probability feeding step
3); elsewhere §9 uses the window only through "window ⊆ T ∖ E, depending on (shared shift, y) only", which Theorem D's
family keeps. [P + J that I found no other use]

## The sentence the record may state

"Theorem D (`W3/C4-FW.md`) was read by Referee B, who found no failing step (four corrections, none affecting the
argument): in C4.44's regime with log_p Q → ∞, conditional on C4.44 (i), on its per-bin bound (≥ .03p letters of
T ∖ E(y) in every residue class mod Q on the good matches of its §5), and on C4.43 with C4.44 §7's changes at the
prefix modulus p^(2s)Q^(2δ) (which enters only through N_x and the offset), a suffix trial on y = Q^(s−δ)η puts all s
pinned window positions in T ∖ E(y) for one fixed pair with probability 2^(−o(b)) over all draws; with §9 this makes
the pinned bound of conjecture 4 imply the failure of the randomized OV conjecture, on paper, asymptotically."
**Weakest link**: the estimates of C4.44 §3–§6 behind (i) and the per-bin bound, which neither the author nor I read
in full; the per-bin bound is now load-bearing at all s positions. Second: correction 4's threshold (log_p Q ≳ 22).

## What I read, what I did not

Read in full: the brief; `TOOLS/IVORY-RULES.md`; "Rules" of `W3/BRIEF-C4FW.md`; `W3/C4-FW.md` (lines 117–133 first,
then all); Statements.lean lines 1–127 and the Basic.lean definitions used; low-sampler §1, §2, §5 (to line 506),
§7, §8, §9; prefix-sampler §1–§8; pr218 CHECK-A (b), CHECK-B lines 1–48. Skimmed (not run): the author's two
scripts. **Not read or not checked**: low-sampler §3, §4, §6 (only skimmed), §10, `ShiftCount.lean`; pr218 checks
beyond the lines named (grep only); C4.37/C4.38 themselves (taken from the checks); C4-QS §1; F2, F4, §3 idea (c), §4
equidistribution; the iff of D6 by computation; Referee A's files (not opened, by the brief).

## Slips, machines, processes

No Lean, cargo, lake or npm. ivory: one Python run (δ arithmetic, < 1 s, rule wrapper, load 0.00) , two `timeout
20` Python edits and one `sed` edit of my own script; nothing under /tmp or /dev/shm. M4: busy count 1 before each launch, only my
folder, nice 19, at most two processes (one detached run at b = 7000, started once, looked at once at 06:52:58 UTC,
finished); `python3 -I`. No processes of mine left on either machine (checked 06:53:48 UTC).
