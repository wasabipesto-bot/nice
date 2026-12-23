# Referee report on W2/P4T-TOP-BAND.md (P4T: the top band)

*Written 2026-12-23 22:40 UTC (`date -u` 22:39:32) by an independent referee of this program (the referee of P4),
working alone. The author's files and the record were only read. Labels: [P] proved by me here, [C] computed
(program, range), [J] my judgement. Working files: `W2/p4t-ref/` (`u2ref.py`, `u2ref_out.txt`, `rho23_out.txt`); the
count used the `rho` mode added to my existing single C file `W2/p4-ref/ref.c` (no second C file on ivory). The M4 was
not used.*

## 1. Verdict

| statement | verdict |
|---|---|
| Lemma T′ (shifted determined set) | proved as stated |
| Lemma TOP′ (one top digit on a sub-interval) | proved as stated |
| **Lemma JT** (joint top hits at separated scales) | **proved as stated** |
| Lemma BAND | proved as stated (not used by any theorem) |
| **Theorem U2** (explicit bound, §4.1) | **proved as stated**, conditional on line E's E1, M1 and Lemma 1.2 (each checked once) and on the report's lemmas (refereed) |
| **Corollary U2** (§0: ε ≤ 1/8, c₀ < 1/(2 ln 2·ln 3), q ≤ c₀(ln b)², m ≡ 1, ratio in [1 − 2ε, 1 + 3ε], b ≥ b₃) | **proved as stated**; b₃ is not computed (existence only) |
| Figure "q up to 1,436 at b = 2^100" | reproduced exactly [C]; the comparison "against 7.9" mixes kinds (repair 4) |
| **Theorem S** ((TBA) ⇒ upper bound, m ≡ 1, q ≤ b^(1/3−δ)) | **proved as stated** |
| **Proposition 5.2** ((TB*) ⇒ (TBA), C_A = 2C) | **proved as stated** |
| "(TB) suffices" (§0, §5.3) | proved for **(TB*)**, not for the report's (TB): wording repair (repair 1) |
| (TBA), (TB*) | well posed; open; not refuted by any observation I know (incl. my P4 constant-digit argument) |
| §5.3 items 1, 3; Remark 6.1 | item 2: [P], fine; item 1 "does not imply" and Remark 6.1's construction: sketches, label [J] (repair 2) |
| Tests §2 | protocol fixed before the programs and runs (file times); verdict "no evidence either way" is what the rules give; counts reproduced at b = 23 |

## 2. Line by line

**Lemma TOP′.** Run of TOP (ii) on [A′, B′) ⊆ [A, B): for k ≥ k₀ + 2, y_k > A′^e and the sum telescopes to
≤ (B′ − A′)/b; the two first k give ≤ 2b^t f′(A′^e) ≤ (2/e)A b^t/A^e ≤ A b^(1−d) (A′ ≥ A, f′ decreasing,
A^e ≥ b^(ℓ_e−1)); #K ≤ (B′^e − A′^e)/b^(t+1) + 2 [P].

**Lemma JT.** The number of changes of ⌊n^e/b^t⌋ on I_b is ≤ (B^e − A^e)/b^t + 1 ≤ 2b^(d_j) (A^e/b^t ≥ b^(d−1) ≥ 1), so
N_(i−1) ≤ 1 + 2(i − 1)b^(d_(i−1)) ≤ 3(i − 1)b^(d_(i−1)); TOP′ on each cell of S_(i−1) and each w ∈ J, with Σ(B′^e − A′^e) ≤
B^e ≤ 2b^(ℓ_e), gives the recursion exactly as written; the side terms are ≤ 3q(i − 1)b^(1−D)#I_b (via d_i − d_(i−1) ≥ D,
A ≤ #I_b) and ≤ 8qi·b^(L/2) ≤ qi·b^(1−D)#I_b (d_i ≤ L/2, D ≤ L/4, #I_b ≥ 0.8b^(L−2/3)); i = 1 uses d₁ ≥ D; unrolling,
x_r ≤ (q/b)^r + 4qb^(1−D)Σ_(i≤r) i ≤ (q/b)^r + 4qr²b^(1−D) [P]. Weak point (1) is sound.

**Theorem U2.** Step 0: |Θ_i| = 3ĥ_i + 2κ + 9 + 2D_T; (i) Θ_i ⊆ T′_(i+1) iff ĥ_(i+1) ≥ eĥ_i + e + κ + 2 + D_T, true for
e ≤ 3 as ĥ_(i+1) = 3ĥ_i + κ + 6 + D_T + D; (ii) d on Θ_(i−1) ≤ eĥ_(i−1) + e + κ + 1 (ℓ_e ≤ eL), d on Θ_i ≥ ĥ_i − D_T − e + 1
(ℓ_e ≥ eL − e + 1), difference ≥ c − κ − 6 − D_T = D; d ≥ D on Θ₁, d ≤ 3ĥ_R + κ + 4 ≤ L/2 on Θ_R; (iv) (S) at ĥ_R from
H_* ≤ b/(64 log₂ b) − W [P]. Step 1 (Lemma G, bottom only) and Step 2 (first r with Z_(Θ_(r+1)) = 0) [P]. Step 3: ξ from
Lemma 1.2 (partial level-ĥ_i blocks, ĥ_i ≥ ĥ₁), #𝔈 < b^(λ−σ) (E1 with this σ, which enters W) and Lemma T′ [P]. Step 4:
on a level-(u, ĥ_(r+1)) fibre in N_(r+1), A_r is constant because Θ_i ⊆ T′_(r+1) for i ≤ r; dropping {Z_(Θ_(r+1)) = 0}
after using it to identify Y^𝓜 = m − c is legitimate for an upper bound; M1 (|y| + K′ ≤ j = q + K′ + 1), W (f), (c), (e)
with y!/(y − c)! = 1, (d) [P]. Step 5: union over tuples, each satisfying JT's hypotheses by Step 0 (ii) [P]. Step 6: on
A_(R−1) ∩ N_R fibres, E_u ⊆ {Y^𝓜 ≤ m − c}, at most 2^q vectors 1_S, each ≤ K_R·P_b(m) by W (e) with c = 1_(J∖S) [P]. The
(R + 1)ξ count is right (R chain terms plus the last). Weak points (2), (3) are sound.

**Corollary U2.** (1) R ≥ log₃(2H_*/c + 1) − 1 with H_* ≈ b/(40c₀ ln² b), c = O(ln² b), so R = log₃ b − O(log ln b).
(3) 5qĥ_i/b ≤ 5qH_*/b ≤ 1/8, so μ_i ≥ 7/8 − o(1), K_i ≤ (1 + 8ε/7)e^(1/2) < 1.89. (5) q|Θ_i|/b ≤ 3^(i−R)/8 and
D ≥ R + 2 give the chain O(ln⁴ b/b). (6) The last term is ≤ ε/16 + ε/(8b²) once
(R(R − 1)/2)ln 3 + (R − 1)ln 8 ≥ q ln 2 + ln(32/ε); the left side is (ln b)²/(2 ln 3) − O(ln b·ln ln b), the right side
≤ c₀ ln 2·(ln b)² + O(1): this is exactly where c₀ < 1/(2 ln 2·ln 3) = 0.6566 comes from (ln 2 from the 2^q sub-vectors,
ln 3 from the tripling ladder; the alternative Π_R/P_b(m) would give only 1/(2 ln 3) = 0.455). (7) b^(−σ) ≤ εe^(−q)/(64R̄),
P_b ≥ e^(−q)/2: (R + 1)ξ/P_b ≤ 0.28ε. (8) (1 + 1.37ε)/(1 − ε) ≤ 1 + 3ε for ε ≤ 0.21 (1.338 at ε = 1/8). Lower bound:
Theorem B with q = O(ln² b), all terms but ε/μ are o(1) [P]. Conditions: b mod 5 ≠ 1 only makes I_b non-empty;
"prescribed once" is used in W (e) (y!/(y − c)! = 1) and in Step 6 (2^q sub-vectors); both are necessary for the proof as
built [P]. Inputs from line E: E1 (the exceptional set's size at this σ, and through M1), M1 on fibres at levels
(u, ĥ_i), i ≤ R, ĥ_R ≤ b/(64 log₂ b) (inside (S); E1 holds for every h with (S), as found in my P4 report), Lemma 1.2
(partial blocks); Lemma 1.1 (shape). All checked once.

**Relation to the report.** U2 contains U1 (a) for b ≥ max(b₂(ε), b₃(ε, c₀)), since ε log₃ b ≤ c₀(ln b)² for large b.
Where U1 (b) (M̄ ≤ M̄₀, which includes m ≡ 1) and U2 both apply, their upper constants 1 + 5ε and 1 + 3ε are two valid
upper bounds from different arguments: consistent [P].

**Figure [C, `u2ref.py`, written from the statements].** Largest q on the 5 % grid with Theorem U2's bound ≤ 1 + 3ε and
1 − Δ_B ≥ 1 − 2ε, ε = 1/8, prime b: 1,436 (b = 2^100; upper 1.2863, 1 − Δ_B = 0.8745, R = 41), 8,318 (2^200),
39,634 (2^400), 279,029 (2^1000): identical to the author's. Off the grid the largest q is 1,457, 8,359, 40,426,
286,004 (steps 7, 41, 198, 1,395); the binding term is the last one (Step 6), as he says. "7.9" is ε·log₃ b, the
asymptotic range of U1 (a), not the explicit reach of Theorem U at b = 2^100; the explicit reach of Theorem U there
is of the same order (M/R_t ≤ ε with R_t = 47 gives q ≈ 6) [J], so the comparison stands in size but should say so.

**Theorem S.** E ⊆ (E ∩ {Z_(Θ₁) = 0}) ∪ ⋃(E ∩ {digit_p = w}); (1) (TBA) plus TOP (ii) (d ≥ 2, level ≤ ℓ_e − 2,
#{digit_p ∈ J} ≤ 2q#I_b/b) gives O(q²/b)·#I_bP_b; (2) Lemma G over u and Step 4 (r = 0) at the present parameters;
(3) the sizes: R_bλ = O(b^(2/3−3δ/2) log b), 2qβ₁/b = O(b^(−5δ/2) log b), S_B ≤ 2b^(−δ/2) + o, S′_T ≤ 1.02b^(−δ/2),
U₀ ≤ 1 + 4.03b^(−δ/2) + o, ratio ≤ 1 + 5.1b^(−δ/2) + o ≤ 1 + 7b^(−δ/2); σ ≥ (q + 4 ln b + 3)/ln b makes ξ ≤ b^(−4)P_b [P].

**Proposition 5.2.** The Lemma-G step restricted to {digit_p = w} is valid (p ∉ Γ_u; on E at most q of the Γ_u are hit).
On a fibre, E_u ∩ {digit_p = w} is the stated event with c(Φ) including constant band positions other than p; (TB*)
covers p ∈ D(H) (then Pr_x(digit_p = w) ∈ {0, 1}); W (e) with c + e_w ≤ m and W (d) give F̃ → 1; summing over fibres
gives Pr(digit_p = w); ξ/(1 − q/R_b) ≤ b^(−3)P_b [P]. So: (TB*) ⇒ (TBA) ⇒ (with Corollary B1) two-sided P4 for m ≡ 1
and q ≤ b^(1/3−δ), every input other than (TB*) named (E1, M1, Lemma 1.2, the report's Lemmas W, LOW, TOP, G, Theorem B
and Corollary B1, and Lemma T′ here) [P].

**Well-posedness.** (TBA): all parameters are fixed in §5.1 as functions of (δ, b, q); quantifiers complete; well posed.
(TB*): quantifiers complete (δ, b, J, u, fibre, p, w, y); for p ∈ D(H) it reduces to the unmarked clause
Pr_x(Y = y) ≤ C·P_g(y); my P4 refutation used a right side C/b at a constant-digit position and does not apply. Few-valued
non-constant band positions give bounded factors in the cases I tried by hand [J]; no refutation known. Both open.

**Tests.** File times: `PROTOCOL.md` 22:08:45 (text: 22:08:27), `tba_exh.c` 22:09:27, `tba_samp.c` 22:09:56, runs
started 22:10:54 and 22:11:03, first outputs 22:17: the protocol precedes programs and runs. By its rules: no refutation
candidate; the support rule fails (I confirmed one failure from his data: b = 29, J = {1}, second digit of n², ρ = 0.630
against the MID null maximum 0.469·1.25 = 0.586); so "no evidence either way" is the right verdict. Deviations from the
protocol, not declared: run B used 3·10⁸ samples (protocol: 2·10⁷, "fewer if timing forces it"), and the model controls
10⁸, not "the same sample size"; hence the post-hoc sentence "the iid control reaches 1.06 by noise" compares against a
control √3 noisier than the data. Independent recount [C, `ref.c rho`, ivory, seconds]: b = 23, exhaustive (546,240
roots), J = {1} and {1, 2}: N, NE and all 46 per-position pairs (Np, NEp) identical to `data/out_A_23.txt`.

## 3. Repairs for the author

1. **§0 bullet 2, §5.3 last paragraph, §9:** replace "the report's sketch is now a proof for m ≡ 1" / "(TB) suffices" by
   "(TB*) suffices for m ≡ 1 (Proposition 5.2 and Theorem S); (TB*) strengthens the report's (TB) in three ways (§5.3);
   whether the report's (TB) itself suffices is not shown."
2. **Labels.** §5.3 item 1's "(A conditional statement at s = λ does not imply the one at s = u)": [J] (no
   counterexample is given; say "does not visibly imply"). Remark 6.1: [J, sketch]: the existence of a law with the given
   band marginals and the stated hit pattern on E is asserted, not constructed. Table §8 to match.
3. **§2:** declare the two protocol deviations (3·10⁸ samples; controls 10⁸ against data 3·10⁸) and drop or rescale the
   post-hoc noise comparison (√3).
4. **§0 bullet 1 and §4.3 Numbers:** say that 7.9 is the asymptotic range ε·log₃ b of U1 (a), not an explicit evaluation
   of Theorem U at 2^100 (which gives a q of the same order).
5. **§7:** "By Theorem S it gives P4 two-sided … for |J| ≤ b^(1/3−δ)": add that below c₀(ln b)² the two-sided statement
   comes from Corollary U2 with fixed ε (1 + o(1) only by letting ε → 0 slowly), so the rate 7b^(−δ/2) holds only on the
   range where (TBA) is used.
6. **Corollary U2 (1):** R ≥ log₃ b − 4 log₃ ln b − O(1) suffices (5 is not wrong, only loose); no change needed to the
   conclusion.

## 4. Not checked

b₃, b_S beyond the grid evaluation; the composite-base absorption (taken as in the report); §5.3 item 3 ([J] there and
not needed for Proposition 5.2, since (TB*) contains the unmarked clause); §6 (a) partial-summation estimate; the C10.1
comparison; Lemma BAND's use in §1 beyond its proof; run B's sampled data, the block-level analysis and `analyze.py`;
`jt_check.py`; line E itself.

## 5. For the public record

*Established (written proofs, refereed once, conditional on line E's E1, M1 and Lemma 1.2, each checked once): over all
b digits of n² and n³, when each of q labels is prescribed exactly once, the number of roots is (1 + O(ε)) times the
model value for q ≤ c₀(ln b)² with any c₀ < 0.656 and b large, and the averaged top-band statement (TBA), which follows
from a fibre statement (TB*), would extend this to q ≤ b^(1/3−δ). Open: (TBA) for c₀(ln b)² ≤ q ≤ b^(1/3−δ), and for
multiplicities ≥ 2 also the edge moment bound (BM); the tests at b ≤ 200 give no evidence either way.*

## 6. Rules

ivory only: reading; my existing C file `W2/p4-ref/ref.c` extended by one mode and rebuilt with `cc -O2` (still one C
file); two runs of seconds (`ref rho 23`, `u2ref.py`; one more after fixing an overflow), each under `nice -n 19 ionice -c3`,
`ulimit -v 1500000`, `timeout 60`, load read in its own call before the first runs (0.81, 0.45). **Slip:** the rerun of
`u2ref.py` after the overflow fix was started in the same call as the fix, without a fresh load reading (load was 0.43
a minute later). Nothing under /tmp or /dev/shm. The M4 was not used;
`~/claude/w2-p6b/` not touched. Nothing sent or pushed. Nothing of mine runs.
