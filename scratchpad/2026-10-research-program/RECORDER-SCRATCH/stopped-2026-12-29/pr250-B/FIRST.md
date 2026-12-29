# FIRST.md — referee B, PR 250 (tuple-loss), written from the record only

Written before reading the contributed Lean proofs or `check.py`. Based on: C4.36
`offset-words/NOTES.md` §5, §5.1, §5.2 and display (4); C4.44 `low-sampler/NOTES.md`
§3.2; C4.52 `moving-centres` (`alive`, `hit`, `lost`, `exact_loss`); C4.53 `final-hits`
(coarse single/double hit); C4.57 `avoidance-law` (`estimate_five`, (5)); EXPERIMENTS.md
C4.36/C4.44/C4.52/C4.53/C4.57.

## 1. What the loss of a test at the last pair is

Index convention (notes/Lean): `i` = LONGER depth; step `i → i+1`; `j = r+k = i−n`;
`n+1` new pairs drawn by C4.51's continued square-first draw from a frozen legal history
of `r` lower pairs and `k` frozen pairs (`k+n+1 ≤ m`). The record (C4.36 §5, C4.44 §3.2)
writes `i` for the step `i−1 → i`; same object, shifted name.

- **Draw.** At pair step `l` two letters are drawn: the SQUARE at path index `2l` and the
  CUBE at path index `2l+1` (C4.47 path order, units then square before cube). The "last
  pair" is step `i → i+1`: the letters `d(2i)`, `d(2i+1)`.
- **Which event / which coordinates count.** A test `H` is a mass on ordered distinct
  tuples (atoms); each coordinate `q` carries a deadline `d_q`. Coordinate `q` is PRESENT
  at depth `l` iff its (nonzero) letter is absent from the first `min(l,d_q)` pairs
  (C4.52 `alive`: `∀q, digits∈history i d (due q)`). `H_l` = total weight of atoms with
  all coordinates present. The LOSS at step `i` is `H_i − H_{i+1} = L_i` (C4.52
  `exact_loss`): the weight of atoms that are alive at `i` and HIT — some coordinate `q`
  with `d_q > i` has `digits = d(2i)` or `d(2i+1)` (C4.52 `hit`). A double hit (two
  coordinates of one atom hit) removes the atom's weight once.
- **What a deadline does.** Once `l ≥ d_q`, membership of `q` is frozen (tested only
  through `min(l,d_q) = d_q`). So a coordinate with `d_q ≤ i` CANNOT be lost at the last
  pair: only coordinates with `d_q > i` are losable. `A := #{q : d_q > i}`. A deadline
  strictly inside the block is allowed; a tuple already lost at `j` stays lost; `A = 0` ⇒
  loss identically 0.

## 2. Leading term and explicit error I expect

- **Single hit (5), C4.36 §5.1 / C4.44 §3.2 / C4.57.** Either specified slot hits a fixed
  value `z ∈ S` while the first `n` pairs avoid the tuple containing `z`, with probability
  `(bλ_j)^{−1}(1+O(D+1/p))`. C4.57 `estimate_five`: `|b·u·P − 1| ≤ K_n(D+1/p)`,
  `u = λ_j`, `K_n = [8((3/2)^T−1)T + 4 + 6n² + 2n + 1]·(4/3)^{2n+1}`, `T = 2(n+1)`.
- **Leading term of the loss.** Sum (5) over the `A` active coordinates and the 2 slots:
  `E[H_i − H_{i+1}] ≈ 2A·H_j/(b·λ_j) = M·H_j`, `M = 2A/(bu)`. (Record §5.2: `2a H(S)/(bλ_j)`.)
- **Explicit error I expect.**
  - single-hit part: `A` coordinates × 2 slots × per-slot error `K_n(D+1/p)/(bu)` ⇒
    `2A·K_n(D+1/p)/(bu)`.
  - double-hit part (overlap, C4.53 coarse): both slots hit ⇒ an ordered pair `(q,q')` of
    active coordinates is witnessed; coarse double hit `≤ 4·9^{n+1}/b²` per ordered pair
    (C4.53 `final_hits`); the number of ordered pairs of active coordinates is at most
    `A²` (true count of distinct ordered pairs is `A(A−1)`; `A²` is the loose upper bound
    the contributor uses). ⇒ `4A²·9^{n+1}/b²`.
  - Total `E = 2A·K_n(D+1/p)/(bu) + 4A²·9^{n+1}/b²`. This is exactly the claim's `E`.

## 3. The third inequality of (4) and its hypotheses

Display (4), C4.36 §5 (= C4.44 §3.2 (4)): three bounds on `Z = δ_{H,i}(S_+) − δ_{H,i−1}(S_−)`
(record index), where `δ = H − λ^a` (centred test):
1. `|Z| ≤ C/p`;  2. `E|Z| ≤ C/b`;  3. `|E[JZ]| ≤ C(D+1/p)/b`.
The **third** is `|E[JZ]| ≤ C(D+1/p)/b` (C4.44 §3.2: `|E[JZ']| ≤ C_n(D_j+1/p)/b`).
Hypotheses it needs (record): `J` = survival through the first `n` pairs (through depth
`i`); `u = λ_j`; `2(i+1) ≤ b` (no cap intervenes; record also `λ_j ≥ 3/4`, i.e.
depth condition); initial test discrepancy `|δ_j| ≤ D`; and for an ORDINARY-centred test,
every deadline beyond the step (C4.52 (iii): otherwise the centre moves with no loss). The
centred move `E[Z] + Mδ_j` must retain the sign of the deterministic correction (one-sided
`restore`/`drift`), then mask by `J` and bound absolutely.

## 4. Where I expect a formal statement of this to be weakest

- **`A²` vs `A(A−1)`**: fine as an upper bound, but check the overlap counts every ordered
  pair including possibly `q=q'` (same coordinate hit by both slots) — within a
  distinct-letter atom the two drawn letters differ, so `q≠q'`; the loose `A²` must still
  dominate.
- **Expired coordinates**: the claim says a coordinate past its deadline "need not be
  fresh"; the lower avoidance event must still be enough for `estimate_five` (which needs
  only the specified letter fresh). Check the event definitions `slot`,`pair`,`firstLoss`.
- **Sign / masking**: `restore` must keep the deterministic sign; `uniform_drift` must be
  the THIRD inequality, not a two-sided (1)-style bound. Check that `aligned` really
  forbids ordinary-centre deadlines ≤ i.
- **Content at size**: `K_800 ≈ 10^486`, `9^801 ≈ 10^764`; so the `A²·9^{n+1}/b²` term
  dominates `C_n`; `C_n = 3n(K_n+1)+4n²(9^{n+1}+n+1)` should be ≈ `10^770`–`10^771` at
  n=800. Content only for astronomically small `D+1/p`; confirm.
- **`u` in the leading term**: `M = 2A/(bu)` — dropping `u` would be a leading-order error.
