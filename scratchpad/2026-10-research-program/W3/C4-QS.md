# C4QS: conjecture 4, leg 2: the counting statement (Q_S) and its constructive form

Brief: the director's message of 2026-12-24 (leg 2 of `W3/BRIEF-C4Q.md`; rules of that brief). Working files: `W3/c4qs/`.
The first report `W3/C4-Q.md` is with a referee and is not changed; its numbering (Lemma S, Theorem P, Corollary P′,
Proposition F, (Q_S)) is cited as [C4-Q]. Labels: [P] proved here, [C] computed, [J] judgement, [L] read, not re-proved.

## State and next step

- (2026-12-24 18:54 UTC) Started leg 2. Read `Machine.lean`.
- (18:57 UTC) Family G and Lemma Z checked on the M4 (`W3/c4qs/famg_check.py`, output `famg_check.out`: 605
  factorisations, 0 failures).
- (19:00 UTC) **Finished.** §0–§6 written; Lemma R2 checked (`r2_check.out`, 5,850 instances, 0 failures).
  Next step for a successor: statement (C) of §3, the leading digits of (R·b^m)^(3/2) for R with prescribed digits
  (prefix side), or (E) of §4 (suffix side).

- **Repairs after the referee's report** (`W3/C4-QS-REFEREE.md`; applied 2026-12-24 19:21 UTC; the text before the
  repairs is kept as `W3/c4qs/C4-QS.before-repairs.md`; nothing else changed):
  - D1 (error 1/2): §1 Theorem I step 8 now stops at three times the expected time, one-sided error at most 1/3.
  - D2 (real δ in the cut): step 6 uses a rational 0 < δ′ ≤ δ and an integer T₁ ≥ M^(2−δ′); step 8 now reads δ′.
  - D3 (remark (2) not sharp): §1 remark (2) now states b ≥ 5d − 3 for even d, b ≥ 5d + 2 for odd d (case d = 3,
    b = 12), and that Proposition E is not affected.
  - D4 (Lemma R2, foreign primes in Mx): §3 Lemma R2 now assumes every prime of Mx divides b.

## Running processes

None.

## 0. Result in short

1. **[P] Target 1, the implication (§1).** Proposition E below (an encoding of Orthogonal Vectors into one separated
   family, with markers) implies: *under the Orthogonal Vectors conjecture, conjecture 4 as pinned is false.* Every step
   is proved here or cited [L] (Lemma 1.1 of C4.3, refereed; Theorem P of [C4-Q], under referee). **The constructive
   form is more than is needed:** a sampler whose output encodes the given vector with probability 2^(−o(b)) suffices,
   provided b = O(d); the deterministic poly(b) form with b ≤ poly(d) also suffices. The one step not available is
   Proposition E itself.
2. **[P] A better family (§2).** Family G (b = P·Q coprime, P ≥ 3): P^(2s+e)·Q^e | x and Q^s | y. Prefixes are
   constrained only by P^(2s+e)Q^e | x, so for fixed P all but O(s·log_b P) of their s + e digits are free.
   |F_x| ≥ (1 − 1/b)(Q/P)^s − 1 and |F_y| = P^s. **Lemma Z:** if y³ < b^L the window is s zeros. For
   b^(1/3) < P < b^(1/2), family G has e^(Θ(b ln b)) suffixes with zero window, so S(y) = E(y) ∪ {0}.
3. **[P] Prefix side, partial (§3).** Lemma R2: for every square string R of r ≤ s + e − log_b(3·Mx) digits, a prefix
   x ∈ F_x whose D(x) begins with R is computed in poly(b) operations. The cube list D_cube(x) is then a function of
   x. **I stop at the cube list.** The missing statement (C) is: for many good square strings R, the s leading digits
   of x(R)³ are good. The same obstacle stops a proof of Target 2 on the prefix side.
4. **Target 2: not proved on either side.** On the suffix side (with family G and Lemma Z) only the bottom digits
   E(y) of y = Q^s·η remain. The digits at positions above about 2s/3 are forced carries of y², y³ there
   (§4, missing statement (E)).

## 1. Target 1: the encoding proposition and what it implies

Notation of [C4-Q] §1 and §3: L, s, e, B = b^s, U = b^(s+e); D(x), E(y), win(y), S(y) = set(E(y)) ∪ set(win(y));
n_lo, n_hi, R_b; I = {x : n_lo ≤ xB, xB + B − 1 < n_hi}; a pair (Mx, My) satisfies the *family conditions* if for every
prime p, with a = v_p(b), α = v_p(Mx), γ = v_p(My): 3α ≥ ae, 2α + γ ≥ a(s + e), α + 2γ ≥ a(2s + e).

**Proposition E (encoding of Orthogonal Vectors into a separated family).** There are a constant κ ≥ 1 and a function
ε(d) → 0 such that for every integer d ≥ 2 the following data are computable in d^κ operations:
- a base b with 5d − 3 ≤ b ≤ κ·d;
- moduli (Mx, My) satisfying the family conditions for b; residues r₁, r₂ ∈ [0, b − 1) with (r₁ + r₂) mod (b − 1) ∈ R_b;
- distinct digits a₁, …, a_d and disjoint digit sets Z_D, Z_S that contain no a_j;
- randomized procedures PRE and SUF. On input u ∈ {0,1}^d, PRE runs at most d^κ operations and outputs an integer x
  or FAIL. Every integer output x has:
  - (P1) U/b ≤ x < U, Mx | x, x ≡ r₁ (mod b − 1), x ∈ I;
  - (P2) D(x) has no repeat;
  - (P3) set(D(x)) ⊆ Z_D ∪ A_u and A_u ⊆ set(D(x)), where A_u = {a_j : u_j = 1}.
  Pr[PRE(u) ≠ FAIL] ≥ 2^(−ε(d)·d) for every u. SUF has the same cost and success bound, and every integer output y has:
  - (S1) 0 ≤ y < B, My | y, y ≡ r₂ (mod b − 1);
  - (S2) E(y) has no repeat and set(win(y)) ∩ set(E(y)) = ∅;
  - (S3) S(y) ⊆ Z_S ∪ A_v and A_v ⊆ S(y).

*Variant E_det:* b ≤ d^κ, PRE and SUF deterministic and never FAIL. (E_det implies the conclusion below by the same
proof; the factor b^k there is then (log N)^O(1) as well.)

*Remarks [P].* (1) PRE and SUF can be assumed to output only verified entries: (P1)–(P3) and (S1)–(S3) are checked
in poly(b) operations (lengths, digits, one bisection for n_lo, n_hi). (2) The all-ones vector forces d ≤ |D(x)| ≤ 2s = 2⌊L/2⌋, L = ⌊(b + 3)/5⌋: so b ≥ 5d − 3 for even d and
b ≥ 5d + 2 for odd d (for odd d and b = 5d − 3, L = d and 2s = d − 1 < d; smallest case d = 3, b = 12, |D(x)| ≤ 2).
Proposition E asks only for some b in [5d − 3, κd], so it is not affected; the sharp lower end is 5d − 3 or 5d + 2
by the parity of d. [Repair D3, 2026-12-24.]

**The Orthogonal Vectors conjecture** in the form used in C4.4 §1 [L]: for every ε > 0 there is c ≥ 1 such that no
randomized algorithm decides, for two sets of N vectors in {0,1}^d with d = ⌈c·log₂ N⌉, whether some u in the first
and v in the second have ⟨u, v⟩ = 0, in time O(N^(2−ε)) on a word RAM with O(log N)-bit words.

**Theorem I [P].** Proposition E and conjecture 4 (`conj4` as pinned) together contradict the Orthogonal Vectors
conjecture. So under the Orthogonal Vectors conjecture, Proposition E implies that `conj4` is false. The same holds
with E_det.

*Proof.* Let δ, p, C, k be given by `conj4`. Fix c ≥ 1, let N be large, d = ⌈c log₂ N⌉, and let U₀, V₀ ⊆ {0,1}^d
(|U₀|, |V₀| ≤ N) be an instance.
1. *Preparation.* Remove repeated vectors (sort: O(N·d·log N) word operations). Compute the data of Proposition E for
   d (d^κ = polylog N operations).
2. *Encoding.* For each u ∈ U₀ run PRE(u) until it returns an integer x_u. The expected number of runs is at most
   2^(ε(d)d), so the expected cost is N·d^κ·2^(ε(d)d) = N^(1+o(1)), because ε(d)·d = o(log N). Likewise y_v = SUF(v).
   X = (x_u) and Y = (y_v) are lists of at most N entries each.
3. *The lists are valid* (`JoinInput b X Y`). The ranges come from (P1) (U/b = b^(L−s−1), U = b^(L−s)) and (S1). No
   repeats: by (P3), set(D(x_u)) ∩ {a₁, …, a_d} = A_u, since the markers are not in Z_D; so x_u = x_u′ forces
   A_u = A_u′, i.e. u = u′, and U₀ has no repeats. The same holds for Y by (S3) and Z_S.
4. *Passing iff orthogonal.* Fix u, v. Mx | x_u and My | y_v with the family conditions give (S1)–(S3) of Lemma S
   [C4-Q §3]: the valuations of x_u, y_v are at least those of Mx, My, prime by prime. By Theorem P [C4-Q] (resting
   on Lemma 1.1 of C4.3 [L]), `JoinPasses b x_u y_v` holds iff
   - (a) holds: (P2), (S2);
   - (c) holds: n_lo ≤ x_uB ≤ x_uB + y_v ≤ x_uB + B − 1 < n_hi by (P1), (S1), and (x_u + y_v) mod (b − 1) =
     (r₁ + r₂) mod (b − 1) ∈ R_b;
   - set(D(x_u)) ∩ S(y_v) = ∅.
   By (P3), (S3) and Z_D ∩ Z_S = ∅ with no marker in Z_D ∪ Z_S, this intersection lies in (Z_D ∪ A_u) ∩ (Z_S ∪ A_v)
   = A_u ∩ A_v, and it contains A_u ∩ A_v. So it equals {a_j : u_j = v_j = 1}, which is empty iff ⟨u, v⟩ = 0.
   Hence `joinOutput b X Y` = {(x_u, y_v) : ⟨u, v⟩ = 0}, and it is nonempty iff the instance is a yes-instance.
5. *Determinism [P].* `step p` is a function, so by induction on `RunsTo`, RunsTo p s t c and RunsTo p s t′ c′ imply
   t = t′ and c = c′. The run from `initState input` is unique when it halts.
6. *Decision rule.* Let input = [b, |X|] ++ X ++ [|Y|] ++ Y, M = max(|X|, |Y|) ≤ N, and T₀ = C·b^k·(2 + T₁), where
   δ′ is a fixed rational with 0 < δ′ ≤ δ and T₁ is an integer with T₁ ≥ M^(2−δ′) (computable from M and δ′; δ is a real
   number given by an existential). Since M ≥ 1, M^(2−δ′) ≥ M^(2−δ), so T₀ ≥ C·b^k·(2 + M^(2−δ)). [Repair D2.]
   Simulate p on input, summing the step costs of `Machine.lean`, and stop once the running cost exceeds T₀.
   Answer "no orthogonal pair" iff p halted within T₀ with m[0] = 0.
   - *No orthogonal pair:* `joinOutput` = [], so `conj4` gives a halting run of cost at most C·b^k·(1 + M^(2−δ)) ≤ T₀
     whose final state t satisfies `(outputPairs t).Perm []`, i.e. t.mem 0 = 0. By item 5 the simulation reaches that
     state, and the answer is "no".
   - *An orthogonal pair exists:* `joinOutput` ≠ [] and `conj4` gives a halting run whose final state t has
     `outputPairs t` a permutation of a nonempty list, so t.mem 0 ≥ 1. By item 5 every halting run ends in that
     state. So either p does not halt within T₀, or it halts with m[0] ≥ 1. Either way the answer is "yes".
7. *Simulation cost [P, given the arithmetic bounds cited].* Each instruction of `Machine.lean` costs c = 1 plus
   the bit lengths of the values and addresses it touches. On a word RAM with w = Θ(log N)-bit words it is simulated
   in O(c·log² (c + T₀)) word operations:
   - numbers are stored as arrays of words;
   - +, −, comparison and jumps are linear;
   - ×, / and % of c-bit numbers take O(c log c) bit operations by fast multiplication and Newton division [L, the
     standard bounds], hence O(c log c) word operations;
   - memory is a balanced search tree keyed by address; each run-time address has at most c bits (it is charged), and
     the tree has at most T₀ nodes, so a lookup costs O(log T₀) comparisons of O(c/w + 1) words.
   Summed over the run, the simulation takes O(T₀·log² T₀) word operations up to the cut at T₀.
8. *Total.* b ≤ κd = O(log N), so b^k = (log N)^O(1) and T₀ = N^(2−δ′)·(log N)^O(1) (T₁ chosen at most 2M^(2−δ′) + 1). The expected total time is
   N^(1+o(1)) + N^(2−δ′+o(1)). Stopping at three times the expected time and answering "yes" on timeout (Markov's
   inequality) gives one-sided error at most 1/3 in time O(N^(2−δ′/2)) for large N. This holds for every c, against
   the conjecture with ε = δ′/2. ∎ [Repair D1: three times instead of twice, error 1/3; with D2, δ′ in place of δ.]

**Which step is not available:** only Proposition E (and with it, Theorem P of [C4-Q] is used and is under referee).
Items 1–8 use nothing else. *The constructive form asked in [C4-Q] §4 ("found in poly(b) operations") is stronger
than needed* [P, by Theorem I]. A Las-Vegas sampler with success probability 2^(−o(b)) at b = O(d) suffices. The
sentence of [C4-Q] §4 that random search "costs e^(Θ(b)) per entry … too slow; a digit-by-digit construction … is the
missing piece" is right about density e^(−Θ(b)) but overstates the need: density 2^(−o(b)) is enough.

## 2. Family G: prefixes almost free; Lemma Z: a zero window [P]

**Proposition G [P].** Let b = P·Q with gcd(P, Q) = 1, P ≥ 3, Q ≥ 2, s ≥ 1, and set Mx = P^(2s+e)·Q^e, My = Q^s. Then:
- (Mx, My) satisfy the family conditions, so Lemma S and Theorem P of [C4-Q] hold on F_x × F_y;
- |F_y| = P^s, and |F_x| ≥ (1 − 1/b)·(Q/P)^s − 1;
- a prefix x ∈ F_x is constrained only by P^(2s+e)Q^e | x, so v_b(x) can be as small as e.
*Proof.* Primes of P (a = v_p(b)): α = a(2s + e), γ = 0, and all three inequalities hold. Primes of Q: α = ae, γ = as,
so 3ae ≥ ae, a(2e + s) ≥ a(s + e), a(e + 2s) = a(2s + e). Sizes: b^s/Q^s = P^s; U/Mx = P^(s+e)Q^(s+e)/(P^(2s+e)Q^e) =
(Q/P)^s, and [U/b, U) holds at least ⌊(1 − 1/b)U/Mx⌋ multiples. ∎
Against Proposition F of [C4-Q] (Q^g | x, about s/2 forced digits on the prefix side), here the prefix carries only
P^(2s+e)Q^e. In base-b digits that is (2s + e)·log_b P + e·log_b Q digits of information, a vanishing share of s for
fixed P as b → ∞.

**Lemma Z [P].** If y³ < b^L then win(y) is the list of s zeros. Hence on a separated family, for such y,
S(y) = set(E(y)) ∪ {0}, and Theorem P reads: (x, y) passes iff D(x) has no repeat, E(y) has no repeat and 0 ∉ E(y),
D(x) ∩ (set(E(y)) ∪ {0}) = ∅, and (c). *Proof.* dig(y³, L + i) = ⌊y³/b^(L+i)⌋ mod b = 0. ∎

**Corollary GZ [P].** In family G the suffixes with zero window are y = Q^s·η with Q^(3s)η³ < b^(2s+e). Their number is
⌈b^((2s+e)/3)/Q^s⌉ ≥ P^(2s/3)·Q^(−s/3). With P = b^π, this is b^(s(π − 1/3)) and |F_x| ≈ b^(s(1 − 2π)): both are
b^(Θ(s)) = e^(Θ(b ln b)) for every fixed π in (1/3, 1/2). Bases b = P·Q with gcd(P, Q) = 1, P in (b^0.35, b^0.45),
b ≢ 1 (mod 5) and b ≢ 3 (mod 4) are infinitely many (for instance P, Q primes ≡ 1 mod 4 with P·Q ≢ 1 mod 5, which exist in the needed ranges by the prime number theorem for progressions [L]).

**[C]** `W3/c4qs/famg_check.py` → `famg_check.out` (the M4, 18:56:58 UTC, under a second), with the pinned window
transcription of `check_q.py`. Every b in [7, 300] and every coprime split with P ≥ 3 (605 factorisations): the
family conditions and both sizes (exact integers) hold; Lemma S holds on 5,320 random family pairs; for every
zero-window suffix (18,639 suffixes, at most 200 per split) the pinned window is s zeros. 0 failures.

So, **with family G and zero-window suffixes, (Q_S) and Proposition E involve only D(x), the leading digits of x² and
x³, and E(y), the bottom digits of y² and y³.** No top digit of y and no window is left.

## 3. Target 1, prefix side: what is proved, and where I stop

**Lemma R2 (prescribing the square list) [P].** Let (Mx, My) be any family with every prime of Mx dividing b [Repair
D4: the family conditions constrain only primes of b; this hypothesis gives gcd(Mx, b − 1) = 1; families F and G
have it], M′ = Mx·(b − 1), and r₁ ∈ [0, b − 1).
Let m be an integer with 3(M′ + 2)·U ≤ b^m, and r = 2(s + e) − m ≤ s. Let R be any integer with r digits whose leading
digit is ≥ 1. Let x be the least integer x ≥ ⌈√(R·b^m)⌉ with Mx | x and x ≡ r₁ (mod b − 1) (it exists and is found by
the Chinese remainder theorem, since gcd(Mx, b − 1) = 1). Then U/b ≤ x < U, and the list
`commonTop b ((xB)²) ((xB+B−1)²) s` begins with the r digits of R. The cost is poly(b): one integer square root and
one modular inverse.
*Proof.* Put x₀ = ⌈√(R b^m)⌉ < √(R b^m) + 1; then x ≤ x₀ + M′ − 1. Both (xB)² and (xB + B − 1)² < ((x + 1)B)² lie in
[R·b^m·B², (x₀ + M′)²B²), and (x₀ + M′)² < (√(R b^m) + M′ + 1)² ≤ R b^m + 2(M′ + 1)U + (M′ + 1)² ≤ R b^m + 3(M′ + 2)U
≤ (R + 1)b^m, using √(R b^m) < U (since (R + 1)b^m ≤ b^(2(s+e)) = U²) and M′ + 1 ≤ U. So both squares lie in
[R·b^(m+2s), (R + 1)·b^(m+2s)), have the same length, and their leading r digits are those of R. The common leading
digits therefore begin with R, and the cap s ≥ r keeps them. U/b ≤ x: x² ≥ R b^m ≥ b^(2(s+e)−1) > U²/b². x < U:
x² < (R + 1)b^m ≤ U². ∎
In family G, r can be taken as s + e − ⌈log_b(3(Mx(b − 1) + 2))⌉ ≈ s − (2s + e)·log_b P − O(1) (r ≈ 0.63·s at b = 400,
P = 3).

**[C]** `W3/c4qs/r2_check.py` → `r2_check.out` (the M4, 18:59:18 UTC): family G at one split per base b in [40, 400];
5,850 random strings R with distinct digits, of the largest allowed length. For each, x has Mx | x, the residue r₁,
lies in [U/b, U), and has the pinned square list beginning with R. 0 failures. For information: 263 of the 5,850 x
(4.5 %) have a whole D(x) without repeat. The cube list and the bottom part of the square list are not controlled.

**Where I stop on the prefix side.** After Lemma R2 two parts of D(x) are uncontrolled: the last s − r ≈ 2s·log_b P
entries of the square list, and the whole cube list (s entries). x is fixed by R up to the M′-grid, so the cube list
is a function of R: x³ ≈ (R·b^m)^(3/2). The missing statement is:

> **(C)** For d markers placed in R, with all other entries of R in Z_D and distinct, a 2^(−o(b)) share of such
> strings R (or one string R, computable in poly(b), for E_det) has the property that the remaining entries of the
> square list and the s entries of the cube list of x(R) are distinct, avoid R, and lie in Z_D.

The digits of (R·b^m)^(3/2) for R with prescribed digits are not controlled by anything here.
[J] Heuristically, the share of good strings in (C) is e^(−Θ(b)) when the cube digits behave like random digits:
s entries must fall in Z_D (|Z_D| ≤ b − |Z_S| ≤ 4b/5) without collisions. That is 2^(−Θ(b)), not 2^(−o(b)). A
random R therefore does not suffice, and (C) needs real control of the cube digits, for which I have no argument. So
**our routes for Proposition E fail at (C)**, and not at the square digits or the window.

## 4. Target 2: (Q_S) for one side

Not proved for either side.
- *Prefix side.* X_Z ≥ 2^(b^c) needs, in Lemma R2's terms, 2^(b^c) strings R with digits in Z whose x(R) has a good
  cube list. This is (C) without markers and with density 2^(b^c)/(number of R) instead of 2^(−o(b)), so a far weaker
  density suffices. It still needs a lower bound for the number of R whose (R b^m)^(3/2) has s leading digits in Z
  without repeats. I have no such bound.
- *Suffix side* (family G, Lemma Z). y = Q^s·η with η < b^((2s+e)/3)/Q^s. Then y² mod B = Q^s·((Q^s η²) mod P^s) and
  y³ mod B = Q^s·((Q^(2s) η³) mod P^s), so E(y) depends only on η mod P^s ([C4-Q] remark on twins; here all η
  in range are distinct mod P^s). Bottom-up digit control in the manner of C4.4 Theorem B3 is limited in two ways.
  The digits of y below position s are constrained (y ≡ 0 mod Q^s fixes each digit modulo Q given the lower ones,
  leaving P choices). And y < b^((2s+e)/3), so the digits of y² and y³ at positions above about (2s + e)/3 are carries
  with no new digit of y to set them. That is about s/3 entries of each half of E(y). **Missing statement (E):** for
  2^(b^c) values of η in range, these forced entries, together with the controlled ones, are distinct, avoid Z ∪ {0}.
  [J] Without the zero window (y up to B) the forced entries disappear but the s window digits return. One of the two
  uncontrolled blocks is always there.
- *What one side would give.* If the prefix side held (2^(b^c) prefixes with D ⊆ Z), the suffix side would still need
  (E) for the complementary set: 2^(b^c) suffixes with S(y) ∩ Z = ∅. And conversely. The sides do not interact
  except through Z and the residues (Corollary P′ of [C4-Q]), so each is a separate digit-counting statement.

## 5. The director's four thoughts

1. *The room.* [P/J] The room is used in Theorem I: a density of 2^(−o(b)) is enough when b = O(d), so no
   construction is needed. But the natural densities are 2^(−Θ(b)) (§3 [J]), so the room does not close the gap by
   itself.
2. *The prefix side as a real-variable problem.* Right for the square list: Lemma R2 [P] prescribes all but about
   2s·log_b P of its entries in poly(b). Right that the cube list is then a function of the square string [P,
   Lemma R2's proof: x is fixed up to the M′-grid]. The slope range α between about 1.5/√b and 1.5·b^(2/3) was not
   checked. Whether a slope far from 1 makes a digit-by-digit construction work was not decided. [J] A slope far
   from 1 makes one of the two digits nearly constant over the children, which is the bad case for the pigeonhole.
3. *Pigeonhole alone does not suffice.* [J] Agreed. With an allowed set A of at most b/2 digits per level (Z_D and Z_S
   share the alphabet) and each of the two maps t ↦ σ, t ↦ κ hitting every value at least once, a child is guaranteed
   only while |A^c| < b/(m₂ + m₃ + carry ambiguity) (m the multiplicities). This holds for the first few levels, not
   for s levels. Steering the offset γ through earlier digits was not tried in a proof.
4. *Suffix side, fixed known tail.* [P] Family G with Lemma Z removes the window and makes E(y) a function of
   η mod P^s (§2, §4). The tail is not explicit: the digits of Q^s·w for w < P^s are not known in closed form. The
   blocks forced by y ≡ 0 (mod Q^s) leave P choices per digit, not explicit values.

## 6. Not covered; slips; what runs

**Not covered:** a proof of (C) or (E); any test of the one-step slope of thought 2; families other than F and G; an
Orthogonal Vectors encoding by the residue condition or the interval (excluded by C4.4 §8 [L]). Theorem I rests on
Theorem P of [C4-Q], which is under referee. Nothing in Lean.

**Slips:** none known. Busy counts were read in calls of their own before the two M4 runs (1 and 2, not mine). The
two M4 runs were foreground and under a second. Nothing ran on ivory beyond file writing; nothing on eventeo.
