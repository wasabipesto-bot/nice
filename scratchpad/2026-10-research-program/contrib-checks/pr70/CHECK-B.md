# PR 70 (`unit-cutoff`), referee B (2026-12-18, written 05:40 UTC)

Contribution read: `~/projects/niceness-conjectures/contrib/lumen/unit-cutoff/` (PROOF.md, NOTES.md, Block.lean read;
bounds.py skimmed for its assertions only; test.py and reproduce.sh not read, nothing contributed was run).
Working files: `contrib-checks/pr70/B/` (FIRST.md written before reading the proof; scripts/ledger.py, block.py,
ledger68.py; outputs ledger.out, block.out, ledger68.out, computed on the M4 in `~/claude/contrib-check-pr70-b/`,
one niced process at a time, standard library only).

## Verdicts

- **(i) Unit theorem: PROVED AS STATED** (m ≥ 10¹⁶, gcd(x, m) = 1 ⟹ J(x), K(x) < ⌈m/10⌉), on the cited XII15
  lemmas, Lemma T and Proposition 6 (from 10¹²) as stated there.
- **§5 (Corollary 12 from 10¹⁶, m₆ > 10,560): PROVED**, given (i).
- **§6 synthesis: the LOGIC of the handoffs is correct at 10¹⁶** (every open cell lands in exactly one input at a
  threshold ≤ 10¹⁶); the input from #68 is used in a form NOT stated by #68 (m ≥ 10¹⁶ instead of 2·10¹⁷), and I
  confirmed the numerical part of that change and found no other size use (below).

## Recordable statements

1. **Local.** For every m ≥ 10¹⁶ and every digit 1 ≤ x ≤ m − 1 with gcd(x, m) = 1: J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉.
   Consequently (with XII15 Theorem S(a), XII16 Theorem L₀, Proposition L′, [V], [C3], [C4], [C8], [C9]): no nice
   two-run number in base b when b − 1 ≥ 10¹⁶ and m₆ = (b − 1)/(2^v₂ 3^v₃) > 10,560.
2. **Conditional synthesis.** IF (a) #60: no nice two-run number for m = 2^i 3^j, i, j ≥ 3, m ≥ 10¹⁶ (as stated);
   (b) the rows C12.35 (3^e, e ≥ 16), C12.37 (2^e, e ≥ 24), C12.38 (4·3^j, j ≥ 14), C12.39+C12.40 (9·2^i, i ≥ 21),
   C12.41 (3·2^i, i ≥ 23) (as recorded); (c) #64: m ≥ 10¹⁶, class (4; 2; 16) ⟹ J, K < m/16 + 100√m (as stated);
   (d) #66: m ≥ 10¹⁶, 7 ≤ m₆ ≤ 31,886, gcd(x², m) = 9 ⟹ J, K < ⌈m/10⌉ (as stated); (e) #68's local theorem
   **extended to m = 7·2^i ≥ 10¹⁶ (i ≥ 51)**: no nice n = [a]^u[c]^v has a run of length ≥ m/10 whose digit has
   gcd(x², m) = 7 — this is NOT #68's stated range (2·10¹⁷); its extension rests on re-run numerical rows, which I
   recomputed; plus statement 1, XII15 S(a), XII16 L₀/L′, [V] — THEN no nice two-run number for any b with
   b − 1 ≥ 10¹⁶.

## (a) The three-divisor lemma

Derived independently: for G₁ | gcd(m, A), G₂ | gcd(m, B), G₃ | gcd(m, C), G₁G₂G₃ divides each of m·BC(C−B),
m·AC(A−C), m·AB(B−A) (one factor from m, two from the letters) and their sum is the Vandermonde
(B−A)(C−A)(C−B) (identity checked at A = 0 and B = 0, antisymmetric cubic). For distinct indices in a block of L,
|V| ≤ (L−1)³/4 < L³, so three gcds > L·m^(1/3) are impossible. Correct; the bound has slack 4. `Block.lean`'s
`block` states exactly this (arbitrary divisors, integer indices, cubed cutoff).
Numerical attack (`block.out`): exhaustive divisibility for m ≤ 40, all 896,260 triples: 0 failures; every cyclic
window, m ≤ 2,000, L ∈ {1,…,256} (19,974,680 windows): 0 windows with three large gcds, largest third gcd
0.476·L·m^(1/3) (≤ 4^(−1/3) = 0.63 as the proof predicts); CRT/adversarial m (primorial 1.3·10¹⁶, 2^10·3^6·…·29,
2^54, 3^34, 2^27·3^17, 7^19, 2^20·3^10·5^5·7^3, products of three primes ≈ m^(1/3), the same padded by
2^6·3^4·5^2·7·11·13), pairs of large divisors placed by CRT within one block: at most 2 large per block, and
G₁G₂G₃/(m|V|) ≤ 1 with equality attained (the divisibility is sharp); 9,000 random windows at smooth m ≈ 10¹⁵–10¹⁷:
0 violations.

## (b) How it enters XII15

It replaces one step only: in the proof of XII15 Proposition 1 at g = d = 1 (ledger line 1), the off-line bound
"(d/m)^{1/4}B₁ + (√m/T)B₀" from Corollary D. I re-derived the replacement (2) term by term: l = 0 via Lemma D(ii)
(r ≥ m/|n|); ordinary l via the block cutoff (r^{−1/2} ≤ √L m^{−1/3}, valid on or off the line); at most 2 exceptional
l per block per side per n, costed by Lemma D(iv) (valid: off the line every vector is not small), with
|P̂| ≤ p, √|l||P̂| ≤ √(p/π) in block 0 and the 1/(π²c l²) tail in block j ≥ 1 (Σj⁻² ≤ 2, Σj^{−3/2} ≤ 3); the
Lemma F(i) expansion and Lemma C are uniform in the linear phase; the line projection (Lemma E) and Lemma F(ii) are
untouched. Unit X is what makes r(l, n) = m/gcd(m, l + nR); Q = 1 in pass 1. The rest of XII15 is used as follows,
all re-evaluated at 10¹⁶ by the contribution and by me: Proposition 2 (new table), the Proposition 3 argument for
Q ≤ 7, |τ| ≤ 9 (Lemma R generic; the box is larger than XII15's, the cube argument is right: e³ | Q ≤ 7 ⟹ e = 1),
Proposition 4 ((1, 8) with Lemma E's refinement), Proposition 5 replaced by §4 (the identity m | rsQ²(l + n) is
correct: `diagonal`), Proposition 5′ verbatim, Lemma T, Proposition 6 (stated from m ≥ 10¹²). Nothing else of
XII15 needs a size beyond these.

Ledger, own code, series to N = 200,000 with the §5 tail bounds, floating point (margins below dwarf rounding):
pass 1 (w − p)λ = 1.1865·10⁻³ against (2) = 3.742·10⁻⁴ (claimed ≤ 3.79·10⁻⁴), margin ×3.17; with these trapezoids
(2) would suffice down to ≈ 2.0·10¹⁴. Pass 2 rows: Err = 15,609 / 17,964 / 8,242 / 10,258 / 8,539 millionths against
23,000 / 20,000 / 31,000 / 12,000 / 23,000; all plateau and support conditions hold (row (4, 4): p − c = .0766 ≥
D + 2/M = .0763). 2D step: μ = .0390 > .03, √r|ln| ≤ 13.6 < 18, resultant bound 2.34·10⁹ < M. (1, 8): .048962 >
.003525. §4: survivors exactly {1, 2, 3, 4}, {1, 2}, {1} (closest exclusion r = 5 at Q = 1 by 1.7·10⁻³; r = 4 at
Q = 1 survives by 1.7·10⁻⁵, which only enlarges the list handed to 5′). Not interval arithmetic; the contribution's
bounds.py claims rational rounding (not run here).

## (c) §5 and §6 at 10¹⁶

XII16's size uses (its §10): lines 1–2 are [S](a) (10¹⁶) and [S](b) (now statement 1, 10¹⁶); lines 3–16, 18 hold from
1.02·10¹⁰ (Theorem L₀; Step 2(b) needs only m > 1.017·10¹⁰; L′ needs S > 110); Law B′ and Proposition 6 need only
N ≥ N_min; Corollary 12 needs P ≥ 44,184,955 and has P ≥ 10¹⁶/9; Theorem P is not used. The sentences "P ≥ m/9 >
2·10¹⁶" and "H ≥ 2·10¹⁶" in XII16 become "> 1.1·10¹⁵", harmless. So §5 holds.
§6 handoff (m ≥ 10¹⁶, 5 ∤ m, m ≢ 2 mod 4, m₆ ≤ 10,560, so G·P is impossible: P ≥ 1.1·10¹⁵ would divide m₆):
m₆ = 1 → rows (i ∈ {0, 2} or j ∈ {0, 1, 2}; i = 1 is [V]) or #60 (i, j ≥ 3); m₆ ≥ 7: units → statement 1;
(3; 1; 9), (4; 1; 8), (4; 1; 16), (8; 1; 64) → no cell with m₆ ≥ 7 in the L/L′ table; (4; 2; 16) → #64;
(7; 1; 49) → only 7·2^e, #68 extended; the five g = 9 classes → #66 (7 ≤ m₆ ≤ 10,560 ⊂ [7, 31,886]). No cell
uncovered, none outside its input's range except #68.
#68 at 10¹⁶: I read #68's PROOF for every size use. Its rows (`ledger68.out`, own code, same trapezoids):
left/cost = 4.26, 5.43, 4.05, 4.70, 4.70, 15.92, 3.10 at 10¹⁶ (extraction, long, short Q = 3, short Q ≥ 4, U₀ ≥ 14,
interior, cross), all support/plateau conditions true; costs agree with the contribution's table to ≤ 3 %. The other
size uses (i ≥ 55 → i ≥ 4 suffices for g ∈ {1, 4, 7}; m/7 > 80; T₁ ≥ .0424m; qT ≤ .0008m; 49(.098 − 24/M) > 4;
245(.083 − 9/M) > 7; the 1/M terms) hold at 10¹⁶. So the change is re-proved in its numerical part, not just
asserted; the rest of #68 I do not vouch for.

## Gaps / slips

None that affect a conclusion. Remarks: (1) §2's "at most m L³" is true but loose (≤ m(L−1)³/4). (2) XII16's
literal "H ≥ 2·10¹⁶", "P ≥ m/9 > 2·10¹⁶" must be read as ≥ 1.1·10¹⁵ at 10¹⁶ (no effect). (3) §6 relies on #68
in a modified form; record it as such.

## Not checked

Proposition 6 / Lemma U and its 17,656-class table (cited from XII15 as stated); #60, #64, #66, #68 themselves and
the row proofs (cited as stated); rigorous interval evaluation of the ledgers (mine is floating point with rigorous
tails); Block.lean not compiled (A's job; statement read). Rule breaches: none. Nothing of mine runs on ivory or
the M4 (a `b66.py` process there is not mine).
