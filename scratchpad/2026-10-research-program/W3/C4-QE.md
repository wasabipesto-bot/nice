# C4QE: conjecture 4, leg 4: can Proposition E hold on any separated family?

Brief: the director's message of 2026-12-24 (leg 4; rules of `W3/BRIEF-C4Q.md`). Files: `W3/c4qe/`. Cited, frozen:
`W3/C4-Q.md` = [Q1], `W3/C4-QS.md` = [Q2], `W3/C4-QC.md` = [Q3]. Labels [P], [C], [J], [L] as before.

## State and next step

- **[Director's note, 2026-12-24 20:02 UTC, from the SECOND referee's report `W3/C4-QCE-REFEREE-2.md` (a slow reading with
  exhaustive tests; the text below is otherwise the author's and unchanged).]** Every [P] statement of this report
  holds as corrected by the note below; in Proposition T the factor 4 is enough and no O(1) is hidden (largest
  |F_x|·|F_y|/b^(s + e/3) seen for b ≤ 300: 0.997). **One new defect, of scope:** Lemma T0 and the sentence "so
  this covers all of them" (§0 item 1) are true only with "Lemma S holds" read as "the HYPOTHESES (S1)–(S3) of
  Lemma S hold for every pair". With the CONCLUSION of Lemma S (n³ ≡ y³ mod b^(L+s)) in their place they are false:
  b = 14 (L = 3, s = 1, e = 1), X = {32}, Y = {7}. Mechanism: at a prime p ≡ 1 (mod 3) with p ∥ b and e = 1 a
  cube root of unity mod p lets the congruence hold without (S1). Every such pair found (exhaustive for b ≤ 26)
  has a single suffix; the referee expects such rectangles to cost one factor p more than the family they imitate
  [J], and this is NOT proved. So Proposition T, as proved, covers rectangles that satisfy (S1)–(S3), and the list
  of what would evade the conditional verdict has one more item: rectangles with the congruence but without (S1).
  The smallest counterexample to T0 without v_p(3) is b = 9, X = {3}, Y = {3}.
- **[Director's note, 2026-12-24 19:29 UTC, from the referee's report `W3/C4-QE-REFEREE.md` (its defects 1 to 4); the
  text below is otherwise the author's and unchanged.]** (D1) A suffix has AT MOST s digits; §2's "the suffix
  length is s exactly" is a slip. (D2) Lemma T0 holds in the form WITH v_p(3), for rectangles of nonzero
  entries inside the valid ranges; without v_p(3) it is false (b = 30: X = {10449, 12393}, Y = {20000}).
  (D3) The verdict sentence "under (A) no separated family supports Proposition E" uses one more assumption
  that is [J] and not part of (A): |D(x₀)| ≥ 2s − O(1) (the first report's extremal rectangles use short
  D(x), so this assumption does real work). Read the verdict as: under (A) AND that assumption. (D4) (A) is
  not stated precisely ("free digit" of a progression; probability over what); the referee's report gives a
  precise form. The design half of (A) fits Lemmas A, B1 and R2 but none of them proves it; the probability
  half is pure model. (5) The restated (Q_S) is sufficient for (Q), not equivalent to the first report's
  (Q_S) (it fixes family G): "smallest" should read "a".
- (2026-12-24 19:23 UTC) Started; parameter table computed (`W3/c4qe/params.py` → `params.out`, ivory, under 1 s).
- (19:24 UTC) **Finished.** Nothing runs; nothing was started on the M4 or eventeo.

## Running processes

None.

## 0. Result in short

1. **[P] Proposition T (the trade-off, every separated family).**
   - For every prime p, with v = v_p(b), α = v_p(Mx), γ = v_p(My), t = v_p(3): α + γ ≥ (s + 2e/3)v − 2t/3.
   - Hence Mx·My ≥ b^(s + 2e/3)·3^(−2/3).
   - Hence |F_x|·|F_y| ≤ 4·3^(2/3)·b^(s + e/3) unless one side has at most one entry.
   - Without the family conditions the product would be about b^(2s+e): **the conditions remove about s + 2e/3 of the
     2s + e free digits**, whatever the family.
   - [P] Every rectangle on which Lemma S holds for all pairs lies in some separated family, so this covers all of them.
2. **[P/J] The verdict.** Under assumption (A) of §2, no separated family supports Proposition E:
   - (A) [J, the director's accounting, consistent with Lemma A of [Q3] and Lemma B1 of C4.4]: each free base-b digit
     fixes at most two of the constrained entries, and every other entry is good with probability at most
     1 − 2s/b + o(1), independently.
   - Count: there are about 4s constrained entries; a design fixes at most 2(s + e/3) + O(1) of them.
   - So at least 2s − O(1) entries are left to chance. The two sampler densities then multiply to at most
     0.81^(2s−O(1)), and one of them is 2^(−Θ(b)), against the 2^(−o(b)) that Theorem I needs.
   - e ≤ 1, y has exactly s digits, and more primes or prime powers do not change the sum. There is no regime that
     escapes. Only a mechanism outside (A) would evade it.
3. **(Q) is untouched** (§3). Its smallest sufficient statement, with Mx and My built in, needs only
   2^(b^c) = e^(o(b ln b)) entries a side. The model count is positive with room: log₂ sides ≍ s·log₂ b − O(b).

## 1. Exact parameters and the trade-off [P]

L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋, e = L − 2s ∈ {0, 1}, all fixed by b. A prefix has exactly s + e digits (U/b ≤ x < U =
b^(s+e)), a suffix at most s (y < B = b^s). The constrained entries are D(x) (two `commonTop` lists, at most 2s) and
E(y) (exactly 2s), plus the s window digits unless the window is controlled. Table (`params.out`):

| b | L | s | e | digits of x | digits of y | entries |D| + |E| ≤ | freedom bound s + e/3 + log_b(4·3^(2/3)) |
|---|---|---|---|---|---|---|---|
| 30 | 6 | 3 | 0 | 3 | 3 | 12 | 3.62 |
| 100 | 20 | 10 | 0 | 10 | 10 | 40 | 10.46 |
| 200 | 40 | 20 | 0 | 20 | 20 | 80 | 20.40 |
| 256 | 51 | 25 | 1 | 26 | 25 | 100 | 25.72 |
| 400 | 80 | 40 | 0 | 40 | 40 | 160 | 40.35 |

**Lemma T0 (separated rectangles are families) [P].** Let X, Y be nonempty sets of integers such that every
(x, y) ∈ X × Y satisfies (S1)–(S3) of Lemma S ([Q1] §3). Put α_p = min_{x∈X} v_p(x), γ_p = min_{y∈Y} v_p(y),
Mx = ∏ p^(α_p), My = ∏ p^(γ_p) over the primes p | b. Then (Mx, My) satisfies the family conditions (with v_p(3)) and
X ⊆ F_x, Y ⊆ F_y.
*Proof.* v_p(3x²y) = t + 2v_p(x) + v_p(y) is smallest at a pair of minimisers, and the same holds for 3xy² and x³.
The conditions (S1)–(S3) at that pair are the three inequalities. ∎

**Proposition T [P].** For every (Mx, My) satisfying the family conditions, Mx·My ≥ b^(s + 2e/3)·3^(−2/3). If
|F_x| ≥ 2 and |F_y| ≥ 2, then |F_x|·|F_y| ≤ 4·3^(2/3)·b^(s + e/3).
*Proof.* Add the second and third conditions: 3(α + γ) + 2t ≥ (3s + 2e)v. Take p^(·) and multiply over p:
(Mx·My)³·9^[3|b] ≥ b^(3s+2e), which gives the first claim. If |F_x| ≥ 2, then Mx < U (two multiples in an interval of
length < U), so |F_x| ≤ (U − U/b)/Mx + 1 ≤ 2U/Mx. Likewise |F_y| ≥ 2 gives My < B and |F_y| ≤ 2B/My. Multiply:
|F_x||F_y| ≤ 4·b^(2s+e)/(Mx·My) ≤ 4·3^(2/3)·b^(s + e/3). ∎
In digits: f_x + f_y ≤ s + e/3 + log_b(4·3^(2/3)), with f = log_b|F|. The unconstrained values would be s + e and s.
The director's computation is right, with the correction −2t/3 for p = 3.

## 2. The verdict for Proposition E

**Designable entries.**
- Prefix side: by Lemma A of [Q3] and Lemma R2 of [Q2], one more top digit of x fixes at most one new final entry
  of each list, after at most a bounded carry window.
- Suffix side: by C4.4 Lemma B1 [L], one more bottom digit of y moves the pair (digit of y², digit of y³) along one
  line. A top digit of y moves one window digit.

So a free base-b digit decides at most two constrained entries. I take this as assumption (A), together with the
random-digit model for the rest: every entry not so decided is good with probability at most ρ, independently.
(A) is a model, not a theorem [J]. Shortening a list does not help: by Lemma A a list ends early only where the
cylinder straddles a carry, which prescribes one digit per skipped level, so it costs as much as an entry.

**The count [P given (A)].** Take u = v = 0 in Proposition E. D(x₀) ⊆ Z_D and S(y₀) ⊆ Z_S are disjoint, |S(y₀)| ≥ 2s
and |D(x₀)| ≥ 2s − O(1) [J: the measured mean is 2s − 2, [Q1] §5]. So an entry of D is good with probability at most
|Z_D|/b ≤ 1 − 2s/b, and an entry of E with probability at most 1 − (2s − O(1))/b. Hence
ρ ≤ 1 − (b − 6)/(5b) + O(1/b) ≈ 0.8 for both sides.
- Constrained entries: at least 4s − O(1).
- Designed entries: at most 2(f_x + f_y) ≤ 2s + 2e/3 + O(1) (Proposition T).
- Undesigned entries: at least 2s − O(1).

Therefore q_x·q_y ≤ 0.81^(2s−O(1)), and min(q_x, q_y) ≤ 0.81^(s−O(1)) = e^(−0.021b + O(1)). Theorem I of [Q2]
needs both ≥ 2^(−o(b)). **So under (A) Proposition E fails on every separated family.**

**No regime escapes.**
- e ≤ 1.
- The suffix length is s exactly.
- More prime factors or prime powers only move the loss between the sides; the sum in Proposition T does not change.
- Lemma Z (zero window) removes the s window entries only by y < b^((2s+e)/3), which lowers f_y by the same amount.

**What would evade it:**
- a mechanism that makes undesigned entries good with probability → 1, i.e. explicit digits forced by the
  divisibility itself (none known; [Q3] §5 found the cosets but no explicit values);
- an encoding on rectangles where Lemma S fails but the window is controlled by other means (outside separated
  families);
- a refutation of (A) for these progressions.

## 3. What is left for (Q)

(Q) needs only 2^(b^c) entries a side, so it is not touched by the trade-off. In [Q1]'s terms, the smallest statement
that gives a yes with the divisibility built in is:

> **(Q_S, family G form).** There are c > 0 and infinitely many b = P·Q with gcd(P, Q) = 1, P ≥ 3, a digit set Z and
> residues r₁, r₂ with (r₁ + r₂) mod (b − 1) ∈ R_b, such that
> - #{j : x = P^(2s+e)Q^e·j, U/b ≤ x < U, x ∈ I, x ≡ r₁ (mod b − 1), D(x) duplicate-free ⊆ Z} ≥ 2^(b^c), and
> - #{η < P^s : y = Q^s·η ≡ r₂, E(y) duplicate-free, win(y) ∩ E(y) = ∅, (set(E(y)) ∪ set(win(y))) ∩ Z = ∅} ≥ 2^(b^c).

It implies (Q) by Corollary P′ of [Q1] and Proposition G of [Q2] [P].
- **Model count [J].** With P = b^π and |Z| = ζb:
  - log₂|X_Z| ≈ s·[(1 − 2π)·log₂ b + 2·log₂ ζ] − O(s²/(ζb));
  - log₂|Y_Z| ≈ s·[π·log₂ b + 3·log₂(1 − ζ)] − O(s²/((1 − ζ)b)).
- Both are ≍ b·log b for fixed π ∈ (0, 1/2) and ζ ∈ (0, 1) as b → ∞, far above b^c.
- The extrapolation of [Q1] §5 puts the crossover near b ≈ 3,000.
- The trade-off of §2 costs (Q) only the 2^(−Θ(b)) densities, which the e^(Θ(b log b)) family sizes absorb.
