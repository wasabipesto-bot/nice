# NOTES-E (round 8, builder E), newest leg first

## Leg S5 (`R8SMiddle`: W2 `middle_runs`): IN PROGRESS (started 18:40 UTC)

XII8 Lemma 3 read (`PUSH24/XII8/PROOF.md` §1, Lemmas 1 and 3). The frozen W2 was checked against its conditions
before proving anything:
- k at least four above the preceding exponent: `k ≥ v + 4`. Below `k` the only exponents are 0 and `v`, because
  `2v` and `L = u + v` are both `> k`.
- b ≥ 8: from `16·10⁶ ≤ m`.
- An empty middle segment: excluded by `8 ≤ E ≤ min(u, v)`.
- `m ∤ X`: the hypothesis `hX`.
No `u + v = ⌈b/5⌉` is needed. **No primed version is needed.**

Plan: an integer form of XII8 Lemma 1 (p = 3), reusing `C0.floor_key`, `C0.sq_key`, `C0.word_inj` and
`Labels.square_high`/`rat_digit`.
