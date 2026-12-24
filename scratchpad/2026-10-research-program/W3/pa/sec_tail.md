
## 6. The narrowest open statement, and what the three losses of §4 are

With §§4–5 the single-label line for "every label of J exactly once" is closed up to q = b^(1/3−δ) (subject to the
referee): two-sided count, (TBA) summed and per position. What is open next, as narrowly as I can state it:

**(N) [open].** For every δ > 0 and b ≥ b(δ), b mod 5 ≠ 1: for every J with b^(1/3−δ) < |J| ≤ b^(1/2−δ),
#E(J, 1_J) = (1 + o(1))·#I_b·P_b(1_J).

Why I state it with the same main term [P for the model identity, J for the rest]: Lemma W (a) gives
P_(b−1)(1_J − e_w) = P_b(1_J) = P_(b−1)(1_J) exactly (w ∈ J). So in the model, whatever value one digit takes, in J
or not, the other b − 1 digits complete the event with the same probability: the non-uniform law of the two
leading digits does not change the main term. The exponent 1/3 enters §4 through three losses, each of the
method and each with a named repair:
1. *The leading digits* (ℓ₂(J) ≈ √q·b^(−1/6) in 𝒯₀, and the same term in Theorem B's τ_top): a one-sided bound, because
 a majorant cannot express "this top digit is not in J". Lemma ME is an equality with an absolute error and
 holds for any trigonometric polynomials, so it also holds for minorants; with both, the events
 {the set of J-hits in top_i is exactly 𝔪} can be weighted two-sidedly and the term disappears. Not done.
2. *Two hits in two gaps* (the factor y² ≈ γ²q/b in 𝒯₀): the one-power bound gives (q/b)^(max(k₂,k₃)), which for one
 square and one cube position is q/b instead of (q/b)². Lemma PL gives (q/b)² when the positions of one power
 are deep, as in 5.3; with it the gap sums need γ·q/b ≪ 1, i.e. q² ≪ b/4200. Not done inside §4.
3. *The bottom* (q/R_b = ε and e^(2qβ*/b) with β* ⊇ 2R_bλ: q³b^(δ/2)ln b ≪ b): Lemma G averages over R_b bands. A bottom
 ladder "first clean band Γ_u" needs no averaging (the digits below u are functions of the low part a, no
 marks are needed), but it needs the joint law of J-hits in several low bands (a Lemma LOW for k digits). Not
 done.
Beyond q ≈ b^(1/2) the gap of G₁ = Θ(q) levels is hit with probability Θ(q²/b) ≳ 1, and the route needs an inverse
theorem with G₁ = o(b/q): the wall of line E's j ≈ b/(10⁴ log b), reached from the top band.
**These routes fail beyond b^(1/3−δ) for the three reasons above; none of the three is the joint control of an
unbounded number of band digits** (the brief's kill criterion does not apply: §4 controls any number r ≤ q of
band digits jointly with the middle through Lemma ME, and the band's own law is used only one power at a time,
in 5.3 two powers for a bounded number of digits).
Also open in this line, unchanged by this report: multiplicities ≥ 2 (P4T §5.4). [J] With marks, the factor
m!/(m − c)! ≤ M̄^(|c|) of Lemma W (e) is paid per mark, so bounded M̄ looks reachable for the top; the bottom needs
the joint law of low digits as in 3.

## 7. Table: used / proved here / taken from where

| Statement | Status here | Source |
|---|---|---|
| `invTop` (d = 2, 3), `linear_sum_bound` | [L] used | `LEAN610/BLUEPRINT-6.md` D2 (Lean library of the record) |
| (F0)–(F8), D4.1, D4.2, D4.5; Lemmas C, R, B, F; Proposition X (its proof) | [L] used | `LEAN610/BLUEPRINT-6.md` D3, D4; `PUSH24/E/PROOF.md` §§2–5 |
| Lemma 1.1 (I_b an interval), #I_b ≥ (b^(1/3) − 1)P − 1 | [L] used | `PUSH24/E/PROOF.md` §1 |
| Lemmas W, LOW, TOP, G; Corollary B1 | [L] used (refereed in the record) | `W2/P4-SINGLE-LABELS.md` §§4, 5 |
| Lemma TOP-k | [L] used (refereed in the record) | `W2/P4T2-BAND-JOINT.md` §3 |
| Lemma AC, Lemma AC′ | [P] here | §2 |
| Marks (ψ1)–(ψ4), Proposition X′, Lemma ME | [P] here | §3 |
| Theorem U4, Corollary U4 (with Lemma EN, the window count, 4.3 (c)) | [P] here | §4 |
| Proposition 5.1 (summed (TBA)) | [P] here | §5.1 |
| Lemmas TOP-k′, TOP-low, PL; Theorem TBA ((TBA) with C_A = 6) | [P] here | §§5.2, 5.3 |
| Toy test of the mechanism of Lemma ME | [C] | §3.5; `W3/pa/me_test.py`, outputs `W3/pa/me_test_out_b6*.txt` |
| The outside proof of conjecture 1 does not give (TBA) | [L] statements, [J] method | §9 |
| (N), the three repairs, multiplicities | open; [J] | §6 |

## 8. Conjectures 1, 2, 4; not checked; weak points; rules; what runs

**Conjectures.** Nothing here bears on the existence of nice numbers: the statements are for |J| ≤ b^(1/3−δ), far from
|J| = b, and no claim about the existence or non-existence of nice numbers is made.

**Not checked / weak points (for the referee, in the order of risk as I see it).**
1. *Lemma ME, step (b)–(c):* the passage from "‖Qγ_i‖ small" to "Qγ_i^mid ∈ ℤ" through the bound Ω on the marks'
 share and the lattice b^(κ+1)X^(−i)ℤ; in particular that ONE Q serves all three coefficients (this is why
 Lemma AC is needed instead of `es_chain`), and the bound |π_1|X ≤ 3rN·b^(ω+1) (it uses n₀ < b^(m+1) and X = b^(m−s)).
2. *Lemma AC:* the Abel step on pieces and Remark (M) (a large sum over a short piece gives the bound at the
 long length because f ≥ d in `invTop`); the exponents 226/74, 269/90, 554/182, 785/257 were computed by hand,
 once, and not by a program. Only B₀ ≤ b^(74d+3), B′ ≤ b^(257d+8) are used later; a slip in the exponents would
 change κ_Q, κ_B, G₁ by constants and nothing else.
3. *Step 2 of 4.3:* Lemma B's upper inequality multiplied by ψ_𝔪 ≥ 0, with the absolute error of Lemma ME summed
 over patterns; the identity "coefficients × b^(−#positions) = E_mod T_k".
4. *4.3 (c) and (d):* the counting of position sets by gaps, and the sizes of the error sums; (S₄) is asserted
 for b ≥ b₅(δ) from orders of magnitude (4.4), no explicit b₅ was computed; the constant 7 of Corollary U4 has
 the margin shown in 4.4 only for b^(δ/2) large against ≈ 10⁵ (so b₅(δ) is at least 10^(10/δ)).
5. *5.3:* the split by an empty window, the sums of the small sets, and the claim Θ₁ ⊆ top_0 (it compares the
 record's parameters with mine: d_rec ≤ d).
6. I used the record's lemmas as stated in the files; I did not re-derive Lemma TOP-k or Proposition X; for
 Proposition X′ I checked that the proof of X does not use (S) or the top discard, by reading it.
7. The test of §3.5 is at toy size (b = 6, 46,656 values of x per fibre, sharp marks): it supports the picture
 (decay b^(−g) in the gap g, the same for every leading digit H), not the lemma.
No independent referee has read §§2–5. By the rules, nothing of this is to be recorded as proved before that.

**Rules.** No subagent; nothing sent, posted or pushed; no outside model; other agents' files and the outside
clone were read only (nothing run from the clone). Computation: two runs of `me_test.py` on ivory, 2 s and 1 s,
under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 60`, the load read first in a call of its own
(0.63 and 0.56); nothing under /tmp or /dev/shm; no ssh to the M4 or eventeo. **Slips:** (1) three clock times
in the "State" section (04:02, 04:40, 04:50 UTC) were typed by hand from the `date -u` output of neighbouring
calls instead of being produced in the same call; the later ones are produced by the call. (2) The second load
reading and its run were sent as two calls in one message (the reading came back first, 0.56).
