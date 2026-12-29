# Referee C, first page (written before reading referee A §B and referee B item 6)

Read so far: `W3/C4-FW.md` whole (its dated notes included; they name the referees' conclusions in one line each,
which I could not avoid seeing); low-sampler NOTES §1–§10 whole; prefix-sampler NOTES §1–§9 whole; `ShiftCount.lean`
whole; pr220 CHECK-A (d)–(f) lines 100–130, CHECK-B lines 115–160; pr218 CHECK-A/B by grep at the grid and transfer
lines. Marks: [P] mine in writing, [L] read (place), [J] judgement.

## Input S

(a) The event of C4.44 §6 [L NOTES 507–550]: triples (permutation+schedule, private lifts) whose terminal root u is
GOOD (§4: (3) for the listed tests, NOTES 385), whose seed MATCHES u's low list (§5, NOTES 421–424) and satisfies
§5's concentration list for u (NOTES 465–477; "for a matched seed satisfying §5", 509–510). Mass: Σ_good u
(1−o(1))π·|S| seeds × 1/(N∏q_i) ≥ exp(−o(b)) (NOTES 540–546), times 1/(b−1) for the residue in C4.44's own trial.
(b) Yes. Third bullet of §5's list (471–474): "Every bin contains at least .03p letters of T_0", T_0 = the letters of
T off E (437–438); on a match T ∖ E = T_0 exactly (background slots of E are in T, markers are not) [P]. It is
for every bin (union over ≤ p^A bins, 503) and E is the low list of u, i.e. E(y) for the y the trial outputs [L 118–119].
(c) Proved at sketch level, not asserted: mean |bin ∩ T_0| = |bin ∩ C|·(l−m+a)/(b−m) = p(l−m+a)/b + O(εp) by (5) at
i = 0, and l−m+a ≥ l − b/5 ≥ .04b (l ≥ .24b), so mean ≥ .04p − O(εp) [P]; tail 2exp(−cp t²) by the bounded-difference
martingale (492–503), at t = .01 this is exp(−Ω(p)), beating Q·(b+1)^5·poly(b) = exp(O(A log p)) [P]. Read by the pr220
checks: CHECK-A (d) lines 107–112 ("T₀ ≥ .03p and T ≤ .26p per bin up to O(pε)", concentration re-derived), CHECK-B
lines 130–131 ("Every bin has ≥ .03p letters of T₀ (mean ≥ .04p) ... over Q ≤ p^A bins") [L].
(d) Same event, same mass [P]. §2–§6 see the suffix only through u mod p^s (the root), the schedule and the
permutation; the residue is a separate independent factor 1/(b−1) (546–547) that SUF⁺ does not need in step (1)
(step (4) sets the residue deterministically; requiring it anyway costs only 1/(b−1)); the size y < B is D5; the
bin check (.4p) is public and is passed on the counted event since §5 gives ≤ .26p letters of T per bin (648). D2
gives E(Q^kη) = E(Q^sη′) for η ≡ Q^δη′ (mod p^s), and steps (2)–(4) move η only at depths ≥ s. p ∤ η holds.
(e) Covers every position [P]. Zone L: the allowed children at level i are in bijection with bin ∩ (T∖E) (fact (b)),
so ≥ ⌈.03p⌉ ≥ 1 children, no FAIL, cost factor 1 (the draw among allowed children loses nothing in a lower bound on
success). Zone T: exposing digits 2s−3δ … 2s−1 of h_p in order, digit i = s−3δ+j depends on h only through
h mod p^(2s−3δ+j+1) given W mod Q^s (fixed: G mod Q^s moves by multiples of Q^(s−3δ)·Q^(3δ), G mod p^(2s) by multiples
of p^(3s−3δ)) and runs bijectively over its bin as digit j varies; conditional pass ≥ ⌈.03p⌉/p; product ≥ .03^(3δ).
No adaptivity problem: T is public, E = E(y) is fixed once step (1) is done, nothing later changes either, and the
bound is for EVERY bin, so a bin chosen by later suffix choices or by earlier h digits is covered. `ShiftCount.shifts`
is the F1 form (`start + Q^s·3η²·h`) and does not cover zone T; its hypothesis `hl` is exactly "every bin ≥ lo letters".
Verdict S: holds as Theorem D uses it, on the event of (a) (not on every match).

## Input P

(a) Places where the modulus enters [L prefix NOTES; low-sampler §7]: grid X and N = B/((b−1)M_x) (84); offset ξ
(85–86; with a translate h: ξ = (h + M_x t_0)/((b−1)M_x) ∈ [0,1), t_0 < b−1, needs M_x a unit mod b−1: true for
p^(2s)Q^(2δ) since gcd(b, b−1) = 1) [P]; |X| = |I|N + O(1) (87); R = largest even ≤ s with b^(R+4) ≤ N, needing
R > 2s/3 + 2 (108–109); TRANSFER N ≥ b^((1−c+6γ)s) = b^(.7606s), c = .24, γ = 10^(−4), c < 1/4 forced (139–140, pr218
CHECK-B 21–24); grid passage at T, error O(b^T/N) (148); §6 slope rounding O(q/N) (369), band endpoint O(b^−h + 1/N)
(384); §7 error O(b^(i+2)/(NΔ)) ≤ O(b^(−4)/Δ) by i+2 ≤ R (450–453); §8 cost s − R (502). None uses that M_x is a power
of P, coprime to Q, or that low digits of x are free: everything is in u = (j+ξ)/N (TRANSFER: arbitrary ξ, N; pr218
CHECK-B 21–24 "no modulus"). The line tests of P§4 and (11) do not involve N, so suitability is modulus-free. Residue
mod b−1: as above. p^(2s)Q^(2δ) can replace p^(2s) everywhere, subject to the N inequalities [P].
(b) log_b N = s − 2s log_b p − 2δ log_b Q − log_b(b−1); with ℓ = log_p Q, log_b p = 1/(1+ℓ), δ = 2s/(ℓ+3) + O(1):
(s − log_b N)/s → 6/(ℓ+3). TRANSFER needs 6/(ℓ+3) ≤ .2394 − o(1): ℓ ≥ 22.06 (at p^(2s) alone: 2/(1+ℓ) ≤ .2394,
ℓ ≥ 7.35). R > 2s/3+2 needs ℓ > 15. Even with c → 1/4, γ → 0: ℓ > 21 [P]. Schedule (C4.44 §9 step 1): ℓ = L − 1 +
(ln 100 − L ln c′)/ln p with p = c′d^(1/L), c′ ∈ [1,2], so ℓ → L − 1 from either side: L = 23 gives ℓ ≈ 22.00 < 22.06
(fails), L = 24 gives ℓ ≈ 23 (holds). First L = 24, i.e. ⌊log2⌊log2 d⌋⌋ ≥ 24^10 ≈ 6.3·10^13 [P, arithmetic].
(c) "Suitable": Z satisfies §5's last bullet (P(11) with error O(ε)) and z ≥ .7b, a function of the public partition
only [L low §1 45–48, §7 576–614]; the prefix bound then holds for every H (here every h) and every U, and every r. The
counted event of Input S implies suitability (the last bullet is part of §5's concentration list) [L 475–477]. h is
independent of the partition, so suitability does not correlate with h.
Verdict P: holds as Theorem D uses it, with the correction that the transfer needs log_p Q ≥ 22.06 (eventual; L ≥ 24).

## Joint (D6), first sketch
Pr[PRE ∧ SUF⁺] = E[Pr(PRE | pub, h)·Pr(SUF⁺ | pub, h)] (private draws independent given pub, h) ≥ min_{suitable, h}
Pr(PRE) · E[1_suit·Pr(SUF⁺ | pub, h)] ≥ 2^(−o(b)) · Pr[counted event] · .03^(3δ) [P]. Valid; bits: .03^(3δ) is
3.04·b/(ℓ+3) bits (2.10·b/(ℓ+3) nats).
