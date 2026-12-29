# Pull request 252, referee A: before reading the proofs (written 17:51 UTC on 2026-12-29, `date -u`)

Read so far: the statement section of `NOTES.md` (l. 1-57), the assignment, the two reports on 248 and the
29g compile report's prints of `deep_trial`, `passes`, `suffix_count`, `shift_count`, `Bins`, `fiber`. Not yet read:
the Lean proofs, `check.py`, the notes' audit section.

## The statement in my own words

Notation: b = pQ = 10s, B = b^s, k = s - δ, m = s - 3δ, P = p^(2s), V = p^(s+m) = p^(2s-3δ), R = Q^(2δ), M = P·R,
W(η, h) = ⌊Q^m(η + p^s Q^δ h)^3 / p^(2s)⌋.
For all naturals p, Q, s, δ, y, a, L, A (finite set), r, h₀ and e with: p, Q, s > 0; gcd(p, 3Q) = 1; 3δ ≤ s;
b·p^(2s) ≤ Q^δ p^(3δ); gcd(p, y) = 1; a ≡ Q^δ y (mod p^s); `Bins` (every class mod Q holds ≥ L letters d < b of A);
e < p^(3s-3δ); e ≡ a (mod P); `lowerOK`: digits 0 … m-1 (base b, zeros kept) of W(e, h₀) lie in A —
**there is exactly one u < b - 1** such that `works`: for EVERY h < M with h ≡ h₀ (mod V),
`passes p Q s δ y r h (e + p^(3s-3δ)u) L A` (the same `passes` as C4.58: Y = Q^k η < B, Y ≡ r (mod b-1), p ∤ η, and a
set S of ≥ L^(3δ) shifts H in h's fibre (H < M, H ≡ h mod V and mod R) such that for every x ≡ H (mod M) the low s
digits of (xB + Y)^d equal those of (Q^s y)^d for every d ≥ 2 and every letter of joinWindow b x Y is in A).
Plus: `choices` = {e < P p^m : e ≡ a (P), lowerOK}; `count`: #choices ≥ L^m when a < P, gcd(p, a) = 1;
`necessary`: L > 0 and some u working ⇒ lowerOK; `exact_choices`: for L > 0, {e in range and class : ∃ u works} = choices.

## What would refute it

- an e in range and class with lowerOK for which the residue u fails some h ≡ h₀ (fewer than L^(3δ) passing shifts
  in some fibre, low words differing, Y ≥ B, or p | η);
- two u < b - 1 that both work (impossible if the set {h < M : h ≡ h₀ mod V} is nonempty, since V | M, and
  Q^k p^(3s-3δ) is a unit mod b - 1; uniqueness is then forced by the residue alone, so "exactly one" carries nothing
  beyond existence: I will check that `works` cannot hold vacuously);
- for `necessary`: an e failing lowerOK that still works with L > 0 (would need the zone-L digits of the window to
  differ from those of W(e, h₀): locality says they do not, since η ≡ e mod p^(2s+m) and h ≡ h₀ mod p^(s+m));
- `count` with a lower bound other than suffix_count's L^m; a hidden hypothesis in `per_value` beyond deep_trial's.

## Small exact cases

Complete b = 10s, p = 2: (Q, s, δ, m) = (45, 9, 3, 0), (65, 13, 4, 1), (85, 17, 5, 2), (95, 19, 5, 4): every e < P p^m
in the class (p^m of them) and every u < b - 1, alphabets: all letters (L = 2), one letter per bin (L = 1), unequal
bins (L = 1), empty (L = 0), a bin with no letter (L = 0); several h₀; per h: the whole fibre (p^(3δ) shifts) by
direct cubing of the pinned joinWindow at x = H and H + tM, low words d = 2, 3. All Q coordinates (Q^(2δ), 45^6 and
more) are NOT reachable: sampled. m = 0 at (45, 9) (lowerOK empty). Converse: e failing lowerOK (m ≥ 1) with L > 0
must fail works; at L = 0, δ > 0, m > 0 with A empty the residue u works while lowerOK fails.
Mutants: two u (u and u + b - 1 without the bound); class of e mod p^(2s-1) (I expect `per_value` to SURVIVE this
mutant, since only e mod p^s enters the low words and e mod p^(2s+m) the window: only `count`/`choices` change);
L^(3δ+1) (fails only with exactly L ≥ 2 letters per bin, i.e. L = 2 = p here); range e < P p^(m+1).

## Where I expect a proof of this shape to be weakest

- `per_value` should be deep_trial's proof with E's membership replaced by the three facts e < p^(3s-3δ), e ≡ a and
  lowerOK; risk: a hypothesis silently changed (a < P dropped, as the notes say: harmless if only a ≡ Q^δ y mod p^s
  is used; gcd(p, a) is needed for p ∤ η and follows from a ≡ Q^δ y mod p^s with s > 0).
- `lowerOK` reads W(e, h₀) with h₀ unreduced and e (not η): must agree with digits of W(η, h) for every h ≡ h₀ (V).
- `count` re-using `suffix_count`'s E: must show E ⊆ choices with the same range p^(2s+m) = p^(3s-3δ).
- `necessary`: needs L^(3δ) ≥ 1 to get one shift; at δ = 0 it holds even with L = 0, so "L > 0" is sufficient,
  not necessary: the stated counterexample needs δ > 0 and m > 0.
