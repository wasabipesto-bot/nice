# Referee B, first page (written 2026-12-29 after 06:43 UTC, from report lines 117 to 133 and the pinned file only)

Pinned: L = rootLen = (b+3)/5 = 2s here (s = b/10), B = b^s, n = xB + y, window = digits L … L+s−1 of n³, i.e.
W := ⌊n³/B²⌋ mod B, digit i of W for i < s. Forced digits E(y) = low s digits of n² and n³ = of y² and y³ mod B
(n² ≡ y², n³ ≡ y³ mod B), plus the commonTop digits set by x. [P, from Statements.lean 77–95, Basic.lean 23–26]

**Formula.** n³ = x³B³ + 3x²yB² + 3xy²B + y³, so W = (3x²y + C) mod B with C = ⌊(3xy²B + y³)/B²⌋. Put
y = Q^k η, k = s − δ, M = p^(2s)Q^(2δ), x = h + tM. Then 3xy²/B = 3x·Q^(s−2δ)η²/p^s and y³/B² = Q^(s−3δ)η³/p^(2s), so
C = ⌊Q^(s−3δ)·G/p^(2s)⌋ with G = 3x·p^s·Q^δ·η² + η³. [P]
**Independence of t** (item 7 directly). t changes 3x²y by 3(2htM + t²M²)Q^kη; each term has p^(2s)·Q^(2δ+s−δ) ⊇ B,
so ≡ 0 mod B. t changes 3xy²B/B² by 3tM·Q^(2k)η²/B = 3t·p^s·Q^s·η² = 3tBη², an integer multiple of B, so C moves by
a multiple of B. Hence W depends on (h, η) only. [P]
**Which inputs digit i reads, i < s − 3δ.** Digit i is fixed by W mod p^(i+1) and W mod Q^(i+1).
mod Q^(i+1): 3h²y ≡ 0 (Q^k, k > i); Q^(s−3δ)G ≡ 0, so p^(2s)C ≡ −(Q^(s−3δ)G mod p^(2s)): reads η mod p^(2s), h mod p^s.
mod p^(i+1): reads Q^(s−3δ)G mod p^(2s+i+1), i.e. η mod p^(2s+i+1), h mod p^(s+i+1); and 3h²Q^kη mod p^(i+1).
So digit i is a function of (η mod p^(2s+i+1), h mod p^(2s−3δ)) — never of h_Q nor of h_p's top 3δ digits. [P]
**A digit z at depth 2s+i.** η → η + p^(2s+i)z changes G by Δ ≡ 0 mod p^(2s+i), so C moves by exactly
Q^(s−3δ)Δ/p^(2s) = b^i·Q^(s−3δ−i)·w with w ≡ 3η₀²z (mod p) (η₀ = η mod p); 3h²y moves by a multiple of
p^(2s)Q^(s−δ), i.e. only digits ≥ s − δ. Hence: digits 0 … i−1 untouched; digit i keeps its residue mod Q (needs
s−3δ−i ≥ 1) and runs through all p letters of its bin as z runs mod p, provided p ∤ 3η₀ (p > 5, p ∤ η); digits
> i are moved. So the bin of position i is fixed before z is chosen and the one-at-a-time trial is coherent. [P]
**E is fixed at step (1).** y² mod B: ≡ 0 mod Q^s (2k ≥ s), ≡ Q^(2k)η² mod p^s; with η ≡ Q^δη′ mod p^s this is
Q^(2s)η′², the same as for Q^sη′; likewise y³ (3k ≥ s). So E(Q^kη) = E(Q^sη′). [P]
**What the shift moves (top 3δ positions).** Unread at the final check: h_p's digits at depths 2s−3δ … 2s−1
(p^(3δ) values) and h_Q (Q^(2δ) values). A digit w at depth 2s−3δ+j of h_p moves C by b^(s−3δ)·3wη²Q^δp^j (+ the
3h²y term at ≥ s−δ); a change Δh = p^(2s)m moves C by b^(s−2δ)·3mη²p^(2δ) and 3h²y at ≥ s−δ. Every shift is ≡ 0 mod
Q^δ·b^(s−3δ). **So T_v := ⌊W/b^(s−3δ)⌋ mod b^(3δ) has T_v mod Q^δ fixed by the read data** (e, u, h mod p^(2s−3δ)).
Count: p^(3δ)Q^(2δ) shift values against b^(3δ) top patterns, a deficit exactly Q^δ. Consequence: digit s−3δ has its
bin fixed; digits s−3δ+1 … s−2δ−1 each have bin fixed given the earlier ones; only ~2δ top positions are free. [P]

**Judgement.** The low part (positions < s−3δ) looks right to me, conditional on p ∤ η, on the per-bin count of
T∖E(y) at every bin a position can meet, and on E being fixed by step (1). [J]
**First place I expect it to fail: D4, the top 3δ positions.** (i) The shift cannot make the top block uniform on
[b]^(3δ); it is at best uniform on a coset of Q^δ·Z, so the bound needs the per-bin property (not only density) for
~δ fixed bins — fine if .03p holds for EVERY bin, a gap otherwise. (ii) Uniformity on that coset needs 3η² invertible
mod Q^(2δ): fails if 3 | Q (10 | b allows it) or gcd(η, Q) > 1 (u is chosen mod b−1, not mod Q); then more residues
are fixed. (iii) The 3h²y term is quadratic in the unread shift at positions ≥ s−δ: uniformity is not a linear count.
Second place: validity (forced digits Nodup, commonTop of x in the window, y in A_b's length range through x only;
digit sum: x ≡ −r, y ≡ r mod b−1 gives n ≡ 0, and b(b−1)/2 ≡ 0 mod b−1 as b is even — fine). Third: the prefix count
N_x = B/((b−1)M) = Q^(s−2δ)/(b·p^s) = b^(s−o(b)) holds given log_b p → 0 and δ = o(s) [P]; uniformity in h unchecked.
