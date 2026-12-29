# C4-FW, Referee C (third reader: Input S, Input P, and their joint use in D6)

Brief: `W3/BRIEF-C4FW-R3.md`. Files: `W3/c4fw/refC/` (`FIRST.md`, `thresh.py` → `thresh.out`). Alone, no agents.
Marks: [P] proved by me in writing, [L] read (place, lines), [C] computed (file; arithmetic only, not exhaustive),
[J] judgement. Started about 07:10 UTC 2026-12-29; `FIRST.md` written 07:18–07:20, before I opened referee A §B or
referee B item 6 (`date -u` 07:18 and 07:20:57 in the calls around it). **Nothing here proves or refutes conjecture 4.**

## Failing steps first

**None found.** Input S holds as Theorem D uses it (on the event C4.44 §6 sums over, as the dated notes already
say). Input P holds, with the threshold log_p Q ≥ 22.06 (first schedule value L = 24). The joint bound of D6 holds as
corrected in the notes. Two small slips (end of this file) change nothing.

## Order and independence

I read `W3/C4-FW.md` whole first. Its dated notes (lines 15–21, 44–45, 153–154, 166–168, 188–195) state the referees'
findings in one line each, so I was not blind to their conclusions, only to their arguments. Then I read the sources
(below) and wrote `refC/FIRST.md`, and only after that referee A §B, §E–§H and referee B corrections 1–4, item 6 and
4(d). Where `FIRST.md` and this file differ, this file adds detail only: no verdict changed after the comparison.

## Input S (suffix side)

Source: low-sampler `NOTES.md` read whole (lines 1–833); `ShiftCount.lean` whole; pr220 CHECK-A lines 100–130,
CHECK-B lines 115–160, CHECK-C headings and grep.

**(a) The event and its mass.** The §6 lower bound sums over triples (seed = permutation and schedule, private lifts)
such that: the terminal root u is *good*, i.e. (3) holds for §4's tests [L 385]; the seed *matches* u's ordered low
list (marker slots get exactly the requested markers, all other slots letters of T) [L 421–424]; and the seed
*satisfies §5*: the four bullets of the concentration list hold for u [L 465–477; "For a matched seed satisfying §5",
509–510]. Its mass: each good root keeps a (1 − o(1))π share of the seeds [L 542–544], each such path has trial
probability 1/(N∏q_i) [L 540–541], and with (6) and (9) the sum is ≥ exp(−o(b)) [L 543–546]; C4.44's own residue test
is a further independent 1/(b − 1) [L 546–547]. The pr220 checks re-derive this sum: CHECK-A (e) lines 113–118,
CHECK-B lines 140–143 [L].

**(b) Per bin, every bin, with E = E(y).** Third bullet of §5's list [L 471–474]: "Every bin contains at least .03p
letters of T_0". T_0 is the set of letters of T outside E [L 437–438], and on a match T ∖ E = T_0 exactly: E's
background slots hold letters of T, its marker slots letters outside T [P]. "Every bin" means all Q residue classes
(the union bound over polynomially many tests and Q ≤ p^A bins, L 502–503). E is the low list of the root u, and the
trial's y has exactly the letters of that list [L 117–119]. So the bound holds on every seed in the event of (a), for
every bin, for E = E(y) [P from the quoted lines]. It does NOT hold on every match: off §5's 1 − o(1) set, nothing is
claimed. That is referee A's correction 4, which I reach independently (`FIRST.md` (a), (b)).

**(c) Proved, at the level of a sketch, by §5's concentration estimate.** The mean, conditional on a match, is
|bin ∩ C|·(l − m + a)/(b − m) = p(l − m + a)/b + O(εp), using (5) at i = 0 for the bin's share of C. Since
l = b − ⌊3b/4⌋ − d ≥ .24b, m = b/5 and a ≥ 0, we have l − m + a ≥ .04b, so the mean is ≥ .04p − O(εp) [P]. The
deviation .01p then costs 2·exp(−c·p·10^(−4)) by the bounded-difference martingale with Σcost² = O(1/p) [L 492–503].
The histogram step costs (b + 1)^5 [L 479–490], and the union bound over Q ≤ p^A bins costs exp(O(A log p)). All of
that is beaten, by (1) [P]. The checks of pull request 220 read exactly this: CHECK-A (d) lines 107–112 ("l − m + a ≥
.04b … hence T₀ ≥ .03p and T ≤ .26p per bin up to O(pε)", mode argument and tails re-derived) and CHECK-B lines
130–131 ("Every bin has ≥ .03p letters of T₀ (mean ≥ .04p) … over Q ≤ p^A bins") [L]. So the estimate has been read three times now (twice in the pr220 checks, once by me). In C4-FW, referee A read it
at its source and called it "as asserted" (C4-FW line 272).

**(d) Step (1) of SUF⁺ has the same event and the same mass [P].**
- §2–§6 see the suffix only through the root u mod p^s, the schedule and the permutation. The reference law lives on
  N = p^(s−1) roots [L 129], the tests are on the low list, and the path probability is over lifts of u [L 540].
- The residue is a separate factor [L 546–547]. SUF⁺ does not need it in step (1), because step (4) sets it. Keeping
  it costs at most 1/(b − 1).
- The size condition y < B is D5. I re-derived it: η < p^(3s−3δ)·b ≤ p^s·Q^δ by the choice of δ, so
  y = Q^(s−δ)·η < B [P].
- The public bin check (.4p) depends only on the partition. On the event of (a) every bin holds ≤ .26p letters of T
  (same bullet), so the check passes ("leaves every match counted in §5", L 648).
- D2 gives E(Q^kη) = E(Q^sη′) for η ≡ Q^δη′ (mod p^s): the Q-parts vanish since 2k, 3k ≥ s, and the p-parts agree
  [P]. Steps (2)–(4) move η only at depths ≥ s. p ∤ η holds because η′ is a unit (u ≡ 2 mod p).
Hence step (1) succeeds, and lands in the event of (a), with C4.44's mass.

**(e) Use at every position; no adaptivity problem [P].**
- *Zone L* (i < s − 3δ). By D3, with fact (b) corrected to "W mod Q^(i+1) unchanged", the p children
  z ↦ e + p^(2s+i)·z map bijectively onto the letters of one bin. The bin is fixed by e mod p^(2s+i), h mod p^(s+i)
  and the lower digits. So the allowed children number |bin ∩ (T ∖ E)| ≥ ⌈.03p⌉ ≥ 1, step (3) never FAILs on the
  event, and zone L costs a factor 1 (the uniform draw among the allowed children loses nothing in a lower bound).
- *Zone T* (i = s − 3δ + j, j < 3δ). Two things are fixed before the exposure:
  - W mod Q^s, since G mod Q^s moves by multiples of Q^(s−3δ)·Q^(3δ) and G mod p^(2s) by multiples of p^(3s−3δ);
  - the bin of digit i, which depends on ζ mod Q^(3δ) (η, h_Q) and on G mod p^(2s+i).

  Digit i reads h only through h mod p^(2s−3δ+j+1), and it runs bijectively over its bin as digit 2s − 3δ + j of h_p
  varies (the change of G mod p^(2s+i+1) is p^(2s+i)·Q^(s−2δ)·3ζ²·z, a unit multiple of z mod p). Expose those digits
  low first: each conditional pass probability is ≥ ⌈.03p⌉/p, so the product is ≥ .03^(3δ). The bins above i move
  with digit i (referee B's correction 1), but each is taken when it is exposed.
- *Adaptivity.* T is public, and E = E(y) is fixed once step (1) is done: steps (2)–(4) and the digits of h never
  change E or T. The bound holds for EVERY bin, so a bin picked by later suffix choices or by earlier digits of h is
  covered. Confirmed: no adaptivity problem.
- `ShiftCount.shifts` [L lines 136–142] states the F1 form dig(start + Q^s·3η²·h). Its hypothesis `hl`
  (`ceilingInBins Q (p − lo) (range b \ E)`) is exactly "every bin ≥ lo letters", but it does not cover zone T (as
  referee A's correction 5 says). The zone-T product is the argument above, not the Lean lemma.

## Input P (prefix side)

Source: prefix-sampler `NOTES.md` read whole (1–577); low-sampler §7 (559–614); pr218 CHECK-A, CHECK-B at the
grid and transfer lines (grep; CHECK-B lines 21–39, 70–71, 120–121; CHECK-A 40, 49–82); pr220 CHECK-A (f), CHECK-B (f).

**(a) Every place the modulus or the progression enters**; p^(2s)·Q^(2δ) can replace p^(2s) in each [P unless marked].
- *Grid, offset, residue* [L P 22–23, 84–87; low 562–574]: the least representative h + M_x·t₀ of x ≡ h (mod M_x),
  x ≡ −r (mod b − 1) has t₀ < b − 1 (M_x a unit mod b − 1); u = (j + ξ)/N, ξ = (h + M_x·t₀)/((b − 1)M_x) ∈ [0, 1).
  y ≡ r comes from step (4). *Size* [L P 84, 87]: N = B/((b − 1)M_x), |X| = |I|·N + O(1).
- *Transfer* [L P 139–145; pr218 CHECK-B 21–24 "any real N > 0, any offset ξ … no modulus"]: N ≥ b^((1−c+6γ)s) =
  b^(.7606s) (c = .24, γ = 10^(−4)); TRANSFER forces c < 1/4, so no constants get below b^(.75s).
- *N elsewhere*: start O(b^T/N) [L P 148]; schedule R (largest even ≤ s with b^(R+4) ≤ N, needing R > 2s/3 + 2)
  [L P 107–109]; §6 rounding O(q/N), band ends O(b^(−h) + 1/N) [L P 369, 384]; §7 O(b/N) and
  O(b^(i+2)/(NΔ)) ≤ O(b^(−4)/Δ) by i + 2 ≤ R [L P 444–453]; §8 cost s − R [L P 500–502; low 602–605].
- No step uses that M_x is a power of P, coprime to Q, or that the low digits of x are free: every estimate is in
  u = (j + ξ)/N, and H(x), D(x) read only leading digits of u², u³ [L P 25–27]. P§4's line tests and (11) do not
  involve N [L P 225–312], so "suitable" (low §5 last bullet, z ≥ .7b) is modulus-free.

**(b) The threshold.** With ℓ = log_p Q we have log_b p = 1/(1 + ℓ), log_b Q = ℓ/(1 + ℓ), and δ = ⌈(2s + ℓ + 1)/(ℓ + 3)⌉.
log_b N = s − log_b(b − 1) − 2s·log_b p − 2δ·log_b Q, so the deficit (s − log_b N)/s → 2/(1 + ℓ) + 4ℓ/((ℓ + 3)(ℓ + 1))
= **6/(ℓ + 3)** [P]. Consequences:
TRANSFER at the new modulus needs 6/(ℓ + 3) ≤ .2394, i.e. ℓ ≥ 22.063 (at C4.44's modulus 2/(1 + ℓ) ≤ .2394, ℓ ≥
7.354); R > 2s/3 + 2 needs ℓ > 15, implied. With the exact δ: ℓ = 22.06 fails, 22.07 holds [C `thresh.out`].

Along §9 step 1 [L low 696–706]: p = c′·d^(1/L) with c′ ∈ [1, 2], Q ≈ 100d/p, so ℓ = L − 1 + (ln 100 − L·ln c′)/ln p,
i.e. L − 1 up to a negligible correction (ln p ≈ (ln d)/L) [P]. L = 23 gives ℓ ≈ 22.00 < 22.06 (fails); **the first
L is 24**, i.e. ⌊log₂⌊log₂ d⌋⌋ ≥ 24^10 ≈ 6.34·10^13 [P, C].

**(c) "Uniformly in h".** The bound holds for every suitable public datum: the partition with Z suitable [L low 45–48,
576–614], every residue r, every h, every U [L low 609–611 "for each of the suitable data in §6, every H, and any
fixed U … uniformly"]. The constants are uniform in ξ [L P 145; pr218 CHECK-A 40]. Two further facts [P]:
- suitability is a property of Z alone, and the event of Input S (a) implies it (the last bullet is in the same §5
  list, L 475–477);
- h is independent of the partition, so suitability is independent of h.

## The joint use (D6)

Order of the draws: public (permutation → M, Z, T; r; the bin check; h uniform mod p^(2s)·Q^(2δ), so h_p, h_Q
independent uniform by CRT); private suffix (schedule, lifts, m, zone-L choices; u a function of these and r);
private prefix. Given (pub, h) the two private draws are independent, so [P]:
Pr[PRE ∧ SUF⁺] = E[Pr(PRE | pub, h)·Pr(SUF⁺ | pub, h)] ≥ (min over suitable pub and all h of Pr(PRE | pub, h))
· E[1_suitable·Pr(SUF⁺ | pub, h)].
This is valid because the first factor is ≥ 0 everywhere and ≥ the minimum wherever the data are suitable. For the
second factor, 1_suitable ≥ 1_(event of S(a)), which gives

E[1_suit·Pr(SUF⁺)] ≥ Pr[event S(a)] · .03^(3δ) ≥ exp(−o(b)) · .03^(3δ).

Here .03^(3δ) sits inside the expectation over the top 3δ base-p digits of h_p. Given the event, the suffix draws,
h_p mod p^(2s−3δ) and h_Q, those digits are still uniform: the event depends on no part of h; steps (2)–(4) read only
h_p mod p^(2s−3δ) (D3) and r; step (5) only tests. The prefix reads all of h, which costs nothing because its factor is
a minimum over h [P].
- *Correlations.* The bin check (a function of the permutation) and suitability (of Z) do not correlate with h [P].
- *Uniformity in (U, V).* The suffix mass is uniform in V [L low 47–48], the prefix bound in U [L low 609–611], and
  .03^(3δ), δ depend on b only: every o(b) depends on b (hence d) alone [P given the inputs].
- *Size of the loss.* .03^(3δ) is 0.6·log₂(100/3)·b/(ℓ + 3) = 3.04·b/(ℓ + 3) bits: 0.30·b at L = 8, 0.12·b at L = 24
  [C]. In nats it is 2.10·b/(ℓ + 3), which is the report's "2.1·b/(log_p Q + 3)" (slip 1).

## The regime (point 5)

| condition | holds from | d needed |
|---|---|---|
| C4.44 (1): p⁶ ≤ Q ≤ p^(2L), A = 2L ≥ 7 | every L ≥ 8 (ℓ ≈ L − 1 ≥ 7), plus the unevaluated large-p thresholds; log_b p → 0 only as L → ∞ | large |
| C4.43 / C4.44 §7 at p^(2s): ℓ ≥ 7.354 | L ≥ 9 (at L = 8, ℓ ≈ 7.0 fails) | ⌊log₂log₂ d⌋ ≥ 9^10 ≈ 3.5·10⁹ |
| Theorem D: 3δ < s (ℓ > 3), 2(s − δ) ≥ s | every L ≥ 8 | large |
| Theorem D: transfer at p^(2s)Q^(2δ), ℓ ≥ 22.063 (implies R > 2s/3 + 2) | **L ≥ 24** | ⌊log₂log₂ d⌋ ≥ 24^10 ≈ 6.34·10^13 |

All of these hold together from L = 24 on, eventually in d [P]. The o(b) of D6 is Θ(b/L) along the schedule. That is
n₀^(−o(1)), as §9 step 3 needs, because L → ∞ [P].

A remark outside Theorem D: C4.44's own §7 at L = 8 also fails the transfer, since ℓ ≈ 7 < 7.354. pr220 CHECK-A (f)'s
"2 log_b p < .2394, true" holds only from L = 9 on. This is harmless (eventual) and not a defect of C4-FW [P].

## Verdicts

- **Input S: holds as Theorem D uses it**, on the event of C4.44 §6's lower bound (good root, matched seed satisfying
  §5), for every bin and E = E(y), at every one of the s positions (zone L at no cost, zone T at .03^(3δ)). No
  further correction beyond the dated notes. [P + L]
- **Input P: holds with a correction**: the modulus enters only through N and ξ, and the transfer needs
  log_p Q ≥ 22.063, i.e. L ≥ 24 on §9's schedule. That is eventual, so it does not affect the asymptotic statement.
  [P + L; TRANSFER itself taken from the pr218 checks]
- **Joint bound (D6): holds** as corrected in the notes (minimum over suitable data and all h; the mass of §6's
  counted event in place of "Pr[C4.44 match]"). [P given the inputs]
- **Record sentence.** "Input S (C4.44 §5's per-bin bound on the seeds counted in §6, used at all s window positions)
  has now been read at its source twice in C4-FW (referees A and C). Input P (C4.43 with C4.44 §7's changes at
  p^(2s)·Q^(2δ); threshold log_p Q ≥ 22.06, L ≥ 24) has been read twice (B, C). D6's joint bound has been read whole
  twice (A §F, C), and in part by B. Read by no referee of C4-FW beyond the pr218/pr220 checks: C4.37 TRANSFER, C4.38,
  and the estimates (3), (4) and (9) of C4.44 §3–§4 and §6."

## Where I differ from referees A and B

- B's record sentence says the per-bin bound holds "on the good matches of its §5". It should say "on every matched
  seed satisfying §5's concentration, the event of §6", which is A's correction 4. Matches alone do not give it.
- B gives "about log_p Q ≥ 22". The exact threshold is 22.063, so L = 23 (ℓ ≈ 22.00) still fails and the first L is
  24. B and A say only "eventually".
- A §G.1 ("L ≥ 8 gives 3δ < s") is right, but Theorem D as a whole needs L ≥ 24 (Input P, which A did not check).
- Neither A nor B notes that C4.44's own transfer fails at L = 8 (remark above).
- Otherwise I agree with A §B, §E, §F and B item 6, step by step.

## What I did not read or check

C4.37 TRANSFER and C4.38 (taken from pr218 CHECK-A/B); C4.44 §3–§4 read, not checked, (6) and (9) taken from the
pr220 checks; pr220 CHECK-C (headings, grep) and the pr218 checks beyond the grep lines; `Witness.lean`; C4.39 `band`,
`forced_exact`; `W3/C4-QS.md` steps 5–7; Lemma W, D1 and the pass equivalence (re-read only as far as D3/D4 need). I
re-ran none of the author's or the referees' programs.

## Slips, machines, processes

1. In C4-FW, "Limits first" (line 13): "about 2.1·b/(log_p Q + 3)" is in nats. In bits, the unit 2^(−o(b)) suggests,
   it is 3.04·b/(log_p Q + 3); the dated note's "0.30·b bits" at L = 8 is right. No conclusion changes.
2. My own: `refC/thresh.py` contains a dead conditional expression in one line (harmless; the live branch is
   s − 1 − …). Its choice of s is not tied to s = b/10, which is harmless because only ratios for large s are used.

Machines: one Python run on ivory, under a second (`nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 20`, load
0.07 before it, finished 07:20:33 UTC by `date -u` in the same call). The M4 was not used. Nothing under /tmp or
/dev/shm. No git command. No contributed script was run. `ps` at 07:20:57 UTC showed no process of mine left running.
