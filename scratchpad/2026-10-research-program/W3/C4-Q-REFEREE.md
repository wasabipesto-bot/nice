# Referee report on `W3/C4-Q.md` (conjecture 4: all-pass rectangles, separated families)

Brief: `W3/BRIEF-C4Q-REF.md`. My files: `W3/c4q-ref/` (scripts and their outputs side by side; the outputs were
produced on the M4 in its folder `w3-c4q-ref` and copied here). My programs are written from the Lean text
(`Z12/src-df752ab/.../Basic.lean`, `Statements.lean`) and the record's Lemma 1.1 (`W3/C4-PROVE.md`); no code of the
author's was imported or copied. Started 18:50 UTC (2026-12-24, `date -u`).

## 1. Verdict table

| # | Statement | Verdict | One line |
|---|---|---|---|
| D | §1 definitions | **agree with the pinned text**, one divergence elsewhere | `commonTop`, `forcedDigits` (order), `joinWindow`, `JoinPasses`, A_b, `JoinInput`, (Q) match symbol by symbol; `JoinPasses_w` is a labelled relative, used only in the sweeps. The divergence is between §3 and the code: see defect 1. |
| 1 | Lemma S | **proved as stated** | Every step checked; also 0 failures on every pair of 60+ families (§3 below). |
| 2 | Family inequalities ⇒ (S1)–(S3) | **proved as stated** | Prime by prime; sufficient, not necessary: at p = 3 the factor 3 of 3x²y, 3xy² gives one unit of slack (defect 1). |
| 3 | Theorem P | **proved as stated** | Needs only Lemma S and Lemma 1.1; holds verbatim for every rectangle on which (S1)–(S3) hold pairwise. |
| 4 | Corollary P′ | **proved as stated** | Both directions. |
| 5 | Proposition F (inequalities, sizes, γ bound, b = 3Q) | **proved as stated** | Checked by hand and on all 2,986 coprime splits of all 7 ≤ b ≤ 1000. Sizes are of VALID entries (all multiples in the valid ranges), not of live ones; Θ is as b → ∞ along b = 3Q, 9 ∤ b, with s, e, L fixed by b. |
| 6 | Remark (twins) | **proved as stated** | 0 violations in every split tested. |
| 7 | "Why g and not more" (2α ≥ s + e + 3 ⇒ D(x) has a repeat) | **proved as stated** | One broken sentence ("The same / Likewise"), no gap. |
| 8 | Proposition PP | **proved as stated** | Also with the factor 3 kept at p = 3 (same proof, α ≥ a(2s+e−1) gives Mx ≥ U); 454,114 exponent pairs at prime powers ≤ 400: 0 failures. |
| 9 | (Q_S) ⇔ (Q) inside one separated family, and (Q_S) ⇒ yes to (Q) | **proved as stated** | Directions right; the loss is a factor b − 1 and 2 entries; "live" in PP is a necessary condition of membership in Y_Z, so PP says (Q_S) has no instance at prime powers. |
| 10 | [P, small] Proposition Q's rate hypothesis fails for live pairs in separated families | **correct, wording to repair** | Proposition Q's p is a property of an encoding, not of a family: "an encoding inside a separated family need not satisfy p ≤ e^(−γb); it can have p = 1". |
| C | [C] largest rectangles b = 17, 18, 20 | **reproduced exactly** | F(k), F′(j), max min 2, 2, 3, max products 11/10, 11/8, 18/18 (any / both sides ≥ 2). |
| J | [J] extrapolation, "(Q) expected YES" | **labelled honestly** | Except that "reverses the record's expectation" overstates the record (§4 below). |

## 2. Defects

1. **The families of §5 are not families of §3.** §3 defines the family conditions without the factor 3
   ("3α ≥ a·e, 2α + γ ≥ a(s + e), α + 2γ ≥ a(2s + e)") and says "the factor 3 is not needed"; `family.py` (line 8,
   49–53) adds v_p(3) to the second and third inequality. The exhibited families of §5 at b = 30 (Mx = 243 = 3⁵,
   My = 1000) and b = 33 (Mx = 8019 = 3⁶·11, My = 1331) satisfy only the version with the factor 3: at b = 30, p = 3:
   α + 2γ = 5 < a(2s + e) = 6. They do satisfy (S1)–(S3), so Lemma S and Theorem P apply to them (my exhaustive
   run on the b = 30 family: 4 passing pairs among 564 live pairs, as the author says, 0 mismatches). **Repair:**
   state the family conditions as 3α ≥ a·e, 2α + γ + v_p(3) ≥ a(s + e), α + 2γ + v_p(3) ≥ a(2s + e). Then Lemma S,
   Theorem P, Corollary P′, the equivalence and PP hold with the same proofs (for PP at p = 3: if 2γ ≤ a − 1 then
   α ≥ a(2s + e) − 1 − 2γ ≥ a(2s + e − 1), so Mx ≥ b^(2s+e−1) ≥ U and F_x is empty; checked, defect-free). My
   mutation "α of p = 3 lowered by one" shows the slack: Lemma S survived it (0 failures) at b = 12, 18, 30, 33, 45,
   60, where the lowered exponent still satisfies the version with the factor 3; at b = 24 the lowering broke (S1)
   itself and Lemma S failed on 136 of 200 pairs.
2. **Overstatement about the record** (no mathematical error): §0.4 and §4 say the result "reverses the record's
   expectation" (C4.4 §6.1). The record states no expectation about the answer to (Q); §6.1 is a model computation
   that ends by saying the rectangle "can only come from a family whose windows are very far from independent, that
   is from algebraic control of the window". Separated families are such a family. See §4.
3. **Wording.** §7(3) "no such theorem holds": correct for any form in which the window digits vary with x
   independently on large rectangles of valid entries (Lemma S makes them constant along x on F_x × F_y); a
   statement of equidistribution over the pairs of a rectangle as a multiset is not refuted, but it would not
   answer (Q) either. The sentence should say which form is false.
4. The bound |F_x| ≥ (1 − 1/b)(b/3)^(s/2)/3^s − 1 = (1 − 1/b)(b/27)^(s/2) − 1 is below 1 for b ≤ 27 and small
   for some way above; "both e^(Θ(b ln b))" is an asymptotic statement only (true: log|F_x| ≥ (s/2)ln(b/27) − O(1),
   log|F_y| ≥ ((s − 4)/4) ln(b/3), both ≍ b ln b since s ≍ b/10; upper bounds b^(s+1), b^s). Who fixes s, e, L:
   b alone, through L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋, e = L − 2s; there is no free parameter.

## 3. My own checks, step by step

**Definitions.** §1 against `Statements.lean` lines 67–113 and `Basic.lean`: same lists in the same order
(`lowDigits n² s ++ lowDigits n³ s ++ commonTop (xB)² (xB+B−1)² s ++ commonTop (xB)³ (xB+B−1)³ s`), window
positions L … L + s − 1 of n³, `A = sieveRoots b 2 3` with `rootBound b 2 3 = (b−2)/5 + 1 = L`, `JoinInput` bounds
b^(L−s−1) ≤ x < b^(L−s), y < b^s. (Q) as in C4.4 and `W3/C4-REFUTE.md` §8. Theorem P is stated for the pinned
`JoinPasses` through Lemma 1.1 [L, refereed], not for a variant.

**Lemma S.** n³ − y³ = b^(3s)x³ + b^(2s)·3x²y + b^s·3xy², b^(L+s) = b^(3s+e); each term divisible by b^(3s+e) by
(S1), (S2), (S3). ⌊n³/b^L⌋ = ⌊y³/b^L⌋ + B·K, so the digits L + i, i < s, agree; y³ < b^(3s) ≤ b^(L+s). Correct.

**Families.** v_p(x³) ≥ 3α ≥ ae; v_p(x²y) ≥ 2α + γ ≥ a(s + e); v_p(xy²) ≥ α + 2γ ≥ a(2s + e); b^k | m iff
v_p(m) ≥ k·v_p(b) for every p | b. Correct (x = 0 or y = 0 trivially).

**Theorem P.** By Lemma 1.1 a pair passes iff (i)–(iv); by Lemma S the window list is win(y). (iii) ∧ (iv) ⟺
D(x) nodup ∧ E(y) nodup ∧ D ∩ E = ∅ ∧ win ∩ D = ∅ ∧ win ∩ E = ∅. Quantified over all pairs of nonempty X, Y,
the single-entry parts become per-entry conditions. Correct. **Corollary P′**: x ∈ I and y < B put n in
[n_lo, n_hi); residues add. Converse with Z = ⋃ set(D(x)) from (b). Correct.

**Proposition F**, prime by prime. p | P (a = v_p(P) = v_p(b) by coprimality, any power): α = a(2s + e),
γ_p = 0; the three inequalities read 3(2s+e) ≥ e, 2(2s+e) ≥ s+e, 2s+e ≥ 2s+e. p | Q: α = ag, γ_p = aγ; 3g ≥ e
(g ≥ 1 when e = 1 since s ≥ 1); 2g + γ ≥ s + e because 2g ≥ s + e − 1 and γ ≥ 1; g + 2γ ≥ 2s + e by the ceiling.
Sizes: U/Mx = Q^h/P^s; multiples of M in a half-open interval of length ℓ ≥ ⌊ℓ/M⌋; γ ≤ s ⟺ g ≥ e, so Q^γ | B and
|F_y| = B/Q^γ exactly; γ ≤ (2s + e − g + 1)/2 ≤ (3s + e + 3)/4. b = 2Q, b = 3Q, higher powers in P or Q, three
primes: the argument does not depend on the shape. `famtest.py propf 1000` → `propf.out`: all coprime splits of
all 7 ≤ b ≤ 1000 (805 bases, 2,986 splits): inequalities, the |F_x| bound, |F_y| exact, γ bound, h bound:
0 failures.

**Proposition PP.** 2γ ≥ a ⇒ p^a | y², y³, both bottom digits 0; 2γ ≤ a − 1 ⇒ α ≥ a(2s + e − 1) + 1 ⇒ Mx > U.
Correct. `famtest.py pp 400` → `pp.out`: every exponent pair (α, γ) ≤ a(2s+e)+2 satisfying the conditions at
every prime power 7 ≤ b ≤ 400 (and, for p = 3, the conditions with the factor 3): F_x empty or 2γ ≥ a, and a
direct check of dig₀(y²) = dig₀(y³) on F_y where |F_y| ≤ 5000: 454,114 pairs, 0 failures.

**Equivalence.** (⇐) Corollary P′. (⇒) most frequent residues r₁, r₂ give a passing pair, so r₁ + r₂ ∈ R_b; an x
outside I has n_lo or n_hi in (xB, xB + B − 1], at most one x for each; Y_Z ⊇ Y ∩ (class r₂) by Theorem P (a),
(b). |X_Z| ≥ |X|/(b − 1) − 2, |Y_Z| ≥ |Y|/(b − 1). Correct.

## 4. Enumerations (`W3/c4q-ref/`)

- **(a) Largest all-pass rectangles, complete lists** (`rect_small.py 17 18 20` → `rect_small.out`; every valid x
  against every y < B with my pinned `join_passes`; exact by enumeration of the closed sets of both sides, two
  independent closures that agree). b = 17: F(k) = 2 2 2 2 2 1 …, F′(j) = 11 5; b = 18: 4 3 2 2 1 …, 11 4 2 1;
  b = 20: 13 8 5 3 3 3 2 2 1 …, 17 8 6 3 3 2 2 2 1 …; max min 2, 2, 3; max product 11, 11, 18 (both sides ≥ 2:
  10, 8, 18). **Exhaustive; identical to the author's table** (his lists stop at the crossing).
- **(b) Theorem P by enumeration.** `famtest.py pairs` → `pairs.out`, `pairs2.out`: at b = 12, 18, 20, 24, 30, 33,
  34, 38, 40, 42, 45, 50, 60, 66 (70: see the end of `pairs2.out`) every Proposition F family with F_x ≠ ∅ and the four largest
  families of all exponent vectors: every pair where |F_x||F_y| ≤ 60,000 (all families at b ≤ 45 except a few),
  60,000 random pairs otherwise. Lemma S (cube congruence and window equality) and pinned `JoinPasses` against
  the reduced condition (a) ∧ (b) ∧ (c), with (c) from my own n_lo, n_hi, R_b: **0 failures, 0 mismatches**.
  Passing pairs are rare there, so `famtest.py livefull` → `livefull.out` tests EVERY pair of live x × live y of
  whole families: b = 30 (729, 1000): 192 pairs, 1 passing; b = 30 (243, 1000): 564, 4; b = 42: 1,176, 1;
  b = 57 (3¹², 19⁶): 772,966 pairs, 106 passing; b = 60 (13286025, 12800000): 230,888, 145; b = 60 Proposition F
  P = 3: 3,600, 4. **0 mismatches** in all.
- **(c) Mutations.** M1 (reduced condition with the window dropped, S(y) = E(y)): mismatches 2, 6, 1, 321, 311, 8
  in the six exhaustive runs above: detected. M2 (one exponent lowered so that one inequality fails): Lemma S fails
  on 6 … 56,747 pairs per family at every base (`pairs.out`, lines "M2"), except where the factor-3 slack keeps
  (S1)–(S3) (defect 1). On whole live rectangles (`famtest.py livefull` → `mutation2.out`, every live pair, the
  exponent of the largest prime of My lowered by one): b = 30 (729, 200): window ≠ win(y) on 589 of 800 pairs,
  JoinPasses ≠ reduced on 3; b = 42 (1102248, 2744): 6,776 of 7,952, mismatches 2; b = 60 (13286025, 2560000):
  843,318 of 1,114,946, mismatches 364. Both mutations are detected at the level of Theorem P itself.

## 5. The statements about the record

1. **C4.4 §6.1**, "So the rectangle of Lemma R can only come from a family whose windows are very far from
   independent, that is from algebraic control of the window, which §5.3 does not find together with clause 2."
   **Untouched**: the model bound (side ≈ 3.9 ln b) is a statement about the model; Lemma S shows the model does
   not describe separated families, which §6.1 itself allows for. Inapplicable there, not false.
2. **§5.3**, "[J] No third family was found. What would be needed is a set of prefixes and a set of suffixes, dense
   in the sense of clause 2, for which the digits s … 2s − 1 of 3x²y + (3xy² + y³/B)/B are known for all pairs."
   **True as written** (a report of a search); separated families now meet its window half (known for all pairs),
   not its density half (open: (Q_S); at computable bases the live counts are tiny). It should get a pointer.
3. **§8 and EXPERIMENTS C4.4**, "An equidistribution theorem on rectangles would answer (Q) with no." **True as an
   implication**; its hypothesis, in any form strong enough to give "no" over all rectangles of valid entries
   (window digits independent of the pair), is false on F_x × F_y. The route needs a statement on live entries,
   which is as strong as ¬(Q_S). The report's conclusion is right in substance; "no longer holds as written" is
   too strong (defect 3).
4. **Proposition Q's rate hypothesis**: Proposition Q is a correct implication; its hypothesis p ≤ e^(−γb) is not
   met by encodings inside separated families. The record's §6.2 sentence "So replication is excluded for the
   encoding of the brief (forced-digit disjointness), not for every conceivable one" needs "with the window left to
   chance" (as §8 route (1) has it).

## 6. Not covered, slips, what runs

Not covered: §2 beyond b = 17, 18, 20; the window sweeps and the model rows; §5's rates and the extrapolation
(only the labelling); the §6 leads; Lemma S families other than progressions through 0.

Runs, all on the M4 in folder `w3-c4q-ref`, at nice 19, at most two at a time, busy count read before each start
(0, 0, 1, 0, 1): job A (PID 20368, 18:55:51 UTC: `rect_small.py`, `propf`, `pp`, ended); job B (PID 20397,
18:55:59: `pairs`, stopped 18:59:35 with its child 20398 in an unbounded twin check at b = 60 (|F_y| = 4.6·10⁷);
its output up to b = 60 is `pairs.out`); job C (PID 20523, 18:57:02, `live`, ended); job D (PID 20586, 18:58:32,
`livefull`, ended); job E (PID 20794, 18:59:49, `pairs` at 60, 66, 70 with the twin check capped, stopped
19:01:47 with child 20795 during the mutation lines of b = 70; `pairs2.out`); job F (PID 20819, 18:59:56,
`livefull` on mutated families, ended). `famtest.py` here is the final version; the M4 folder holds the
intermediate copies `famtest_live.py`, `famtest_full.py`, `famtest_full2.py`, `famtest_v2.py` that the jobs ran
(each a prefix of the final file plus the two edits named in this section). Nothing of mine is running.

Slips: (1) the child PIDs 20398 and 20795 were read from `ps` by parent PID before being stopped, not recorded at
start; (2) on ivory I ran `python3 -I` only for syntax checks and two text replacements in my own script, without
`nice`/`ionice` (well under a second each); (3) job B's twin check had no size cap.

## 7. Repairs confirmed (2026-12-24, 19:22–19:30 UTC)

Compared `W3/C4-Q.md` with `W3/c4q/C4-Q.before-repairs.md` (text diff). Every changed line is one of the repairs
below or the dated repair list in the State section; nothing else that carries a claim changed.

| Defect | Verdict |
|---|---|
| 1 (factor 3) | **Repaired correctly.** §3 now has v_p(3) in the second and third inequality. The new proof of PP for p = 3 checks: with 2γ ≤ a − 1, α ≥ a(2s+e) − v_p(3) − 2γ ≥ a(2s+e−1) + 1 − v_p(3) ≥ a(2s+e−1), so Mx ≥ b^(2s+e−1) ≥ U and [U/b, U) holds no multiple. Lemma S, Theorem P, Corollary P′ and the equivalence use the conditions only through (S1)–(S3), which they still give; Proposition F's choice satisfies the old (stronger) form, hence the new one. |
| 2 ("reverses the record's expectation") | **Repaired correctly**, in §0 item 4 and §4. |
| 3 ("no such theorem holds") | **Repaired correctly**, in §0 item 5 and §7 item (3), with the multiset caveat. |
| 4 (Proposition F's bound only asymptotic) | **Repaired correctly** (not on the director's list; the author added it): the bound is written as (1 − 1/b)(b/27)^(s/2) − 1, stated as asymptotic, below 1 for b ≤ 27. |
| Not a defect: §7 "In the record" (1)–(4) and the §4 note pointing to Theorem I of `W3/C4-QS.md` | Agree with my §5 and with Theorem I (proved after repairs); the note is a correct reading. |
