# Brief N8: the low transfer at b = 2ℓ (prove the conclusion of `block_step`, or name the exact gap)

Written by the director, 2026-12-26. You were the referee of N7 (`Z12/N7-REFEREE.md`) and continue from it, now as an
author: your result will be checked by somebody else. The rules of `Z12/BRIEF-N7-REFEREE.md` bind you unchanged
(`TOOLS/IVORY-RULES.md`; the rules of `W3/BRIEF.md`; **every Python run on ivory under `timeout 20` and only if it
finishes in a few seconds; anything larger on the M4, folder `~/claude/n8/`, nice 19, one process, the busy count
first**; the licence rule: no source text of the outside package or of its modified copy under P; no Lean; eventeo
stays off; labels [P], [C], [J], [L]; an action the harness declines is not done by another route).

## Where the record stands

At b = 2ℓ (ℓ an odd prime) the prime-power existence proof stops at two places. One is the sparse bridge (Z12.9; not
this assignment). The other is the low transfer: your own §A.3 shows that `low_pair_bound` and `low_grid_mixing` are
false there in their uniform form, your §A.4 that the actual centred test carries only about 0.06/ℓ^(2k) of its
energy on the modes that spoil them, your §A.5 that weights which are functions of the low word cancel the bad wave
at least for x of small 2-adic valuation. The conclusion of `Low.block_step` is open. **This assignment is that
statement.**

## The assignment

**Target (do not claim it before it is proved):** for b = 2ℓ, 8192 ≤ s, 2^s ≤ b, every ν with D ν ≤ 4 and room
b + 4(r+k+1) ≤ 2·size ν, and 12 ≤ u, 80u ≤ r, r + 16u ≤ 192u, k + 1 = 16u:
|normalized ν (r+k+1) − normalized ν (r+k)| ≤ b^(−3). Or a weaker statement that still gives what the existence
proof takes from this part (`transfer` → `high_first`, `exterior`): say first, from the Lean text, what that is
(the statement of `exterior` and of `transfer` in mathematical words: which quantity, at which depths, with what
error), and what the weakest per-step bound is that `transfer` can iterate (it takes at most b steps).

1. **What `block_step` really uses.** From the port's text: the exact definition of `normalized`, of the signed tests
   (`signedTest ν P`), of the weights in `weighted_line` (are they functions of the low word of (n², n³) only? of
   which digits?), and the exact quantity `block_mix` bounds. Write the mathematics in your own words.
2. **Route T (the tail law).** Entry TL.6 of `EXPERIMENTS.md` (line 607; contributed, checked twice here; sources
   `contrib/lumen/all-tails/` in the public working copy `~/projects/niceness-conjectures`, read-only; checks
   `contrib-checks/pr162/CHECK-A.md`, `CHECK-B.md`; also `TL/`): it proves stability of the plain low tail law
   between depths, |ρ_d − ρ_D| ≤ b^(−10), at EVERY sufficiently large base, by conditioning on classes mod 2^m·s^k and
   keeping only the large prime's saving. Decide: does TL.6 as stated give the target, or does its METHOD, when the
   plain law is replaced by `normalized ν` (prescribed tokens, D ν ≤ 4, the room condition) and the depths are
   r + k, r + k + 1? If yes, write the adapted proof in full with every constant; if no, the exact step that breaks.
3. **Route F (a bound for the actual tests).** For the tests that `block_step` sums over, bound
   Σ_p (N_p/B)·|c_p(f)|² over the non-killed modes directly. A sketch from the director, unverified, to test and
   not to trust: sort the modes by v = min(v_ℓ(p₁), v_ℓ(p₂)). For v = 0 the ℓ-part alone gives the prime-power saving.
   For v ≥ 1 write p = ℓ^v p′ and M = 2^(k+1)ℓ^(k+1−v); since b^k/M = ℓ^(v−1)/2, the top digit enters c_p only through
   the signs (−1)^(p₁′t_s + p₂′t_c), and c_p becomes the Fourier coefficient, at a frequency of small period M, of a
   function G_ε of the LOW word alone (the signed top-pair sum of the test). So the energy at level v is the energy
   of G_ε on characters of period M, and the question is how much of a digit-set test such characters can see: the
   character mod 2^(k+1) factorises over the digits, digit i meeting a character of d_i mod 2^(k+1−i), whose sum over
   a full digit range [0, 2ℓ) is O(2^(k+1−i)), not 2ℓ. Your data (energy about ℓ^(−2k) at v = k + 1) fit one factor
   1/ℓ per digit. Either turn this into a proof for the signed tests with D ν ≤ 4 (the tests are not products over
   digits: say how the distinctness or the token counts are handled, e.g. by inclusion and exclusion at a cost
   controlled by D ν ≤ 4, or by a second-moment bound), or find where it fails. Then check that the resulting
   f-specific bound is what `weighted_line` and `block_mix` need (your §A.3 shows a bound on the f side alone may not
   suffice against arbitrary weights: say exactly which property of the weights the proof must use).
4. **Exact data** where they decide something (b = 6, 10, 14, 22; k ≤ 2 or 3; the signed tests themselves, not only
   `fluct` with D = range b): energy by level v, and the quantity of step 3.

Take the routes in the order that looks shortest to you after step 1; do not stop at the first hard point of one
route without trying the other. **Kill criterion:** a proof that the target is false (a structural lower bound for
the difference), or a proof that `transfer` needs a per-step bound that fails for an exact reason. A complete proof
is welcome and will be refereed; an exact list of what is proved [P] and the one statement that is missing is the
expected outcome otherwise. A wrong "it goes through" is worse than an exact gap.

## Report and hand back

Report `Z12/N8-LOW-TRANSFER.md` (at most 450 lines; "State and next step" on top, kept current from your first
twenty minutes; then "0. Result in brief", limits first), working files `Z12/n8/` (your own programs and outputs
only). Aim to finish within 75 minutes. Hand back in under 220 words: proved or not; if not, the missing statement
exactly; what is [P], [C], [L], [J]; what was not read; any slip; anything that still runs and where.
