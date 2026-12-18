# PR 72 (joint-cutoff), referee A: statement before the proof

(Honesty note: NOTES.md and PROOF.md were printed in one command, so I saw the proof text before writing this;
this file records the statement and the attack plan as they stood before the line-by-line reading.)

Statement (i). For every integer m = b − 1 ≥ 10^14 and every digit 1 ≤ x ≤ m − 1:
- if gcd(x, m) = 1 then J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ (no congruence on m);
- if 5 ∤ m, m ≢ 2 (mod 4) and J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, then g = gcd(x², m) ∈ {3,4,7,8,9} and there are
  Q ≥ 1, A, τ with Q x³ = g m A + τ, gcd(Q, A) = 1, and (g; Q; |τ|) one of the 11 classes of XII15 Theorem S(a).
- Consequence: XII16 Corollary 12 (no nice two-run number) for m ≥ 10^14 with m₆ > 10,560.

Statement (ii) (conditional). IF #60, #62, #64, #66, #68 hold in the forms of §5 THEN no nice two-run number for any
m ≥ 10^14.

Refutation would be: one m ≥ 10^14 and one digit outside the 11 classes with a long end; or one ledger line false at
m = 10^14; or a step that is valid only at the old thresholds (10^16, 2·10^17).

Small exact tests: the reduced-denominator identity r(v) = Z/gcd(Z, l + nR); gcd(m, Q²X) | dQ²; the three-gcd
product bound in blocks of 100; the axis bound with R a unit mod Z; the noncube test on the 57 triples; the
enumeration of the 57.

Expected weak points: (1) the block lemma's use at a fixed n with the line removed (does the exceptional count
interact with the on-line modes / axes); (2) the tail sums over blocks (centre block, both signs); (3) T ≥ fm − 1 and
monotonicity in m; (4) the zero-mode tests (D vs the plateau of P, especially g = 9 with large D); (5) XII16's
Theorem L / L′ / constant 10,560 at 10^14 instead of 2·10^17; (6) the handoffs to #64 (sweep at N = √m = 10^7) and
#68 (i ≥ 44, longer windows).
