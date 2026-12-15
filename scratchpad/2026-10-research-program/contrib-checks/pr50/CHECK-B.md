# PR 50 (`contrib/lumen/mixed-ends/`): referee B

Working files: `contrib-checks/pr50/B/` (FIRST.md written before the proof body was read; `local.py` → `local.out`,
`search.py` → `search.out`, `lemmas.py` → `lemmas-arith.out`, `lemmas-seg.out`, `lemmas-short.out`, `adv.py` → `adv.out`).
Read at `48838db`. No contributed script was run; all code is my own, from the mathematics. All runs on ivory,
niced, each under 5 minutes, one at a time; nothing on eventeo.

## Verdict: PROVED AS STATED

**Statement that may be recorded.** For every j ≥ 29 and b = 4·3^j + 1 (m = b − 1 = 4·3^j) there is no nice two-run
word n = [a]^u[c]^v (u, v ≥ 1, a ≠ c, a ≠ 0) in base b. Written proof with a finite residue table (76 pairs (q, |t|),
120 residues mod 6561) recomputed here; the final pair filter is in Lean (`Local.lean`, kernel `decide`), the
analytic reduction and the generation of the table are not. Nothing for j < 29, nothing for other rows. It uses
neither the exact run nor PRs 46/48 (only XII2 §0 [C12], XII5 §0–§4 Lemmas 1–8, XII8 Lemmas 1–3, and its own
re-derivation of the XII14 §2 short displacement): checked by reading every citation.

**Binding inequality (where j ≥ 29 enters).** The reset step at the end of §2 for d = 1 (D = 36):
7.1·d·D²·|t_new|·q_new ≤ m with |t_new| < 2BD²d|t| = 2592B|t| and |t| < 11,000,000, i.e.
7.1·36²·2592·B·1.1·10⁷ = 2.62356·10¹⁴ < m. At j = 29, m = 2.74521·10¹⁴: margin m/LHS = 1.0464 (4.6 %). At
j = 28, m/LHS = 0.349: fails. The 11,000,000 is loose for d = 1 (that case only arises in use II, where my bound is
|t| ≤ 9.42·10⁶, margin 22 %); d = 4 and d = 27 resets need only 1.6·10¹³ and 1.5·10¹³. Every other place m enters
(6561 | m/g needs j ≥ 13; 215·1200·4·430 = 4.4·10⁸ ≤ m; room M + J + 2qD ≤ (α − ε)m needs m ≳ 10¹¹; the T/m
lower bounds .06499/.03499/.04439; 2/m in (6)) is satisfied with orders of magnitude to spare at j = 29.

**Cost of taking the whole 2-part out of the centre modulus.** M = m/(dD) must be odd (C(k + M, 2) − C(k, 2) ∈ Mℤ and
the inversion of 2t in (2)), so D carries the full 4 when 4 ∤ d; the extra 9 in D (d = 1, 4) is forced by fitting
M + J = 2m/(dD) into the .07m window (dD ≥ 29). D enters the binding inequality as 2·7.1·d·D⁴; the 2-part's share is
4⁴ = 256 (d = 1). Bounded, as claimed; it is what puts the threshold at j = 29.

## Foundations (do the cited statements hold for m = 4·3^j?)

- XII2 §0 [C12] reduction, XII2 Lemma N(i), XII5 Lemma 1, 2, XII8 Lemmas 1–3: exact digit formulas valid for every b
  (XII8 Lemma 3(c) is stated for m = G·M but (a), (b), (d) and the proof of the linear term need nothing about M; the
  contribution uses only those). No large-prime hypothesis anywhere.
- XII5 Lemmas 3–8 (minorant, median split, mass, certificate, Gauss expansion, two bounds): valid for every m; the
  proof of Lemma 8 allows an arbitrary linear term β (the bound is r^(−1/2)Σ_t D_T((t + η)/r + β)), as the contribution
  says. Theorem C and its corollaries (which need m ≥ B₁ and m/g prime etc.) are NOT used; correct.
- Interior form (1) with η = −1: from XII8 Lemma 3's R, F(k) = Q(k) + (W₁ − (k + 1)X)/m + X/m², Q(k) = X·C(k,2) + c₁k + c₀,
  c₁ = −Σ_{f>k}(f − 2)Y_f = Σ_{f≤k}(f − 2)Y_f (ΣY_f = Σ fY_f = 0). So W = c₁/d is integral when d divides the upper (or the
  lower) Y_f. I re-derived it.

## Step by step (my derivations; all agree with the text)

- §1 lengths: l ≥ L/2 ≥ (m + 1)/10; E ≤ m/g + 4 (XII8 Lemma 2(c)); 0 and m have ends ≤ 2 (XII5 §0).
- §2 short displacement: F(z + iqD) − F(z − iqD) = iqD(2z − 1)X + 2dWiqD + 2ηXiqD/m ≡ iDd·[t(2z − 1) + 2qW + 2ηH] + 2ηiDτ/m,
  and the bracket is ≡ 0 mod M = m/(dD), so ≡ 2ηiDτ/m (mod m). Non-collision of both pairs puts ψ(z − qD), ψ(z − 2qD) in
  one interval of length 2ε at 1 (or 0); the difference B(F(z − qD) − F(z − 2qD)) ≡ −(Dτ/m)(3qD/2 − ηB) (mod 1/2) (I
  re-derived the displayed expression, including mh/2 with b odd) has absolute value in [2ε, 1/4] because qD ≥ 4 gives
  3qD/2 − B ≥ 4B and 4(3/2 + B/4) = 7 + 1/m < 7.1. Correct.
- §2 large displacement: D(F(k + M) − F(k)) ≡ ηZ (d = 1, 4; uses M odd, dDM = m) and F(k + 2m/27) − F(k) ≡ 2ηZ (d = 27,
  J = 8M): verified symbolically and on 2,700 random exact instances (0 bad). From ‖BR‖ < ε: |Z|_m < 2BD²d|t| =
  2592B|t|, 648B|t|; |2Z|_m < 2BDd|t| = 216B|t|. Correct. Room: M + J = m/18, m/18, m/12 within .07m − 6, .07m − 6, .0888m − 6.
- §3 frequency restriction: r < 1/γ² (510,204 < 520,000; 694,444 < 700,000); mθ ≤ r^(3/4)/((T/m)·3.14·√γ) gives
  |t| ≤ 2mθ ≤ 9.42·10⁶ (I, II) and 1.0024·10⁷ (III), < 1.1·10⁷; q = 2p(d/e₀) < 4dr ≤ 4·27·700,000. 3 | r ⇒ 3 ∤ p and
  v₃(e₀) = v₃(d), so 3 ∤ q, 3 ∤ t. 3 ∤ r ⇒ ℓ | 4 (d = 1, 4) or ℓ | 108 (d = 27), giving the grid and θ = ‖p′Z/m + [r > 1]/2‖.
  Grid residues: |t| ≤ 741 (I), 1,376 (II) < 1,500; 1,172 (III) < 1,200. Weights 2f(3/4) = .73754 ≤ .738,
  2f(3/2) = .09085 ≤ .091. Budgets γ·2b/S = .04308, .05600, .05405 at j = 29 (claimed totals .044, .057, .055; the rest,
  48/T², 8/b³, the inactive terms, are < 10⁻⁶).
- §4: Z = 2y³ ≡ ±2 (mod 9) ⇒ t ≡ ±6 (mod 27); y²(3z − 4y) ≡ ±4 (mod 9) ⇒ t ≡ ±12 (mod 27) (enumerated). Totals
  .258 (|t| ≥ 12), .4900 (|t| = 6; sine numerators .9409 ≤ .945, .6377 ≤ .65), .4904 (odd prime to 3, r = 4, 2),
  .4947 (mixed pair), all < .5. Both-even: m(m + 1)/2 ≡ 2 (mod 4) for every j ≥ 1. **One even digit:** only the
  designated segment is used (X₇ for even a, X₁ for even c), in both orientations; on real words (below) 4 | c₁ held on
  every designated segment and failed on most of the other ones (9/72, 2/74), exactly as the notes warn — the proof
  never uses the other segment. The length chain (even < .13m, odd prime to 3 < .07m, 3‖x ≤ m/9 + 4, so w > .07m) is right.
- §5: Y_f are all products of three of a, c, c − a, so 27 | every Y_f; four Z values odd, prime to 3. Square restriction:
  the two sums c(c − 2a), a(2c − a) and their intervals re-derived; for A ≢ C (mod 3) one sum has v₃ = 3 exactly
  (enumerated A, C < 243: 0 exceptions), so XII8 Lemma 2(c) gives period m/27 < w − 3. Mod-9 restriction: 3^j | n² ⇒ 27 | n;
  5L − m ∈ {1, 2, 3, 4} for j = 1…79 and 9 ∤ L. Active test (5) with the shift: equivalent to θ = p′|t|/(qm) (derived;
  0 mismatches in tests). Lipschitz weight, 7.18 > 1/(3.14·.04439) = 7.1744. Residues depend on A, C mod 2187 (f′ = 6A(C − A)).

## Tests on real bases b = 4·3^j + 1 (own code)

1. **Conclusion, exact search** (`search.py`), all a ∈ [1, m], c ∈ [0, m], c ≠ a, all u with v = L − u, every L with
   5L − 3 ≤ b ≤ 5L (both orientations are the range of u), prefilter n² + n³ ≡ m(m + 1)/2 (mod m) (proved necessary), every
   survivor checked by big-integer digits: j = 1, 2, 3, 4 (b = 13, 37, 109, 325): no nice word (207,443 survivors at
   j = 4, all checked). Control b = 10 finds exactly 69 = [6][9].
2. **Cube digit forms**: 464 interior segments of real words (j = 4…7, both orientations, the three digit classes):
   D(k) = ⌊b{F(k)/m}⌋ with η = −1 at every position past the first four (0 mismatches); low-end form on 6,600 positions,
   0 mismatches.
3. **Reflection (short displacement)**: exact integers, j = 9, 11, 13, d ∈ {1, 4, 27}, both signs of ητ, centres from (2):
   pair identity holds every time; with the hypothesis 7.1d|t|qD² ≤ m, 0 failures in 9,390 random centres and in
   4,332 adversarial centres where the constant is chosen to put ψ(z − qD) inside the failing interval (so the i = 2
   pair must collide; it always did). Negative controls with the hypothesis violated 3–40×: failures appear (7, 7, 6).
4. **Frequency restriction**: |U(h)| on the d = 27 grid (j = 9, T = 400, 860 frequencies, Z with qZ = mH + t):
   |U| ≤ c_r·D_T(θ/r) + 48/T² always (max ratio 0.9997); the shifted active test agrees exactly with
   θ = p′|t|/(qm); the unshifted test would call 112 frequencies with |U| > .05 inactive (the notes' warning confirmed).
5. **Local test** (`local.py`): (6) over q ∈ 3ℤ ≤ 430, 1 ≤ |t| ≤ 1200, v₃(t) = v₃(q), gcd(q, t) = gcd(q, m): **76 pairs**
   kept (closest bound to .445 is .0018 away, so floating point is safe), **120 residues**, **38** roots A mod 2187,
   **476** pairs, **16** after X₇, **0** after X₁. The Lean bit set equals my 120-residue set bit for bit, and the Lean
   `roots` list equals my 38.

## Gaps

None found.

## Slips (none affects the result)

1. §2 large displacement: "‖B(F(k + J) − F(k))‖ ≤ ε" — strictly < ε; harmless.
2. "M is an odd power of three": M = 3^(j−2) or 3^(j−3), odd as an integer; the exponent need not be odd.
3. The letter D is used both for the digit function D(k) and the constant D ∈ {36, 9, 4}.
4. (3) states |t| < 11,000,000 uniformly; the d = 1 case needs only 9.42·10⁶. Not an error; it hides margin.
5. §3 "r < 520000 … by (4) and monotonicity up to T" — also needs r ≥ T excluded via √r/T ≤ √m/T < γ; immediate.

## Lean file (`Local.lean`, scanned only, not compiled by me)

States: `root_table` (the 38 residues A mod 2187 with A³ mod 6561 in the bit set), `test` (finite implication over
roots), `reduce_middle` ((3c − 2a)a² mod 6561 depends on a, c mod 2187; explicit ring witness), `in_table`, `no_pair`
(for all integers a, c with a ≡ c mod 3, a ≢ c mod 9 and the four memberships: False). Scan: the only hits are the four
`#print axioms` lines (substring "axiom"); no `sorry`, `native_decide`, `axiom` declarations, `IO`, `#eval`, macros or
`extern`. Finite checks use `decide +kernel`. It proves only the last step of §5 against a given bit set; the analytic
reduction and the generation of the set are not in Lean (the contribution says so).

## Not checked

- Lean compilation (referee A's task).
- Exact search for j ≥ 5 (b ≥ 973); [C12] covers b ≤ 100,000 but that is cited, not run by me.
- XII5 Lemmas 3–8 and XII8 Lemmas 1–3 were read and their hypotheses checked against this use, not re-proved line by line
  (they were refereed earlier). The minorant inequality was not tested end to end on a real near-nice word (none exist
  at testable sizes with long ends of these classes).
- The asymptotic length claims of §4 (even end < .13m etc.) cannot be tested at small j (their constants need m large);
  only their ingredients were tested.

## Rule breaches

None. Nothing under /tmp or /dev/shm; nothing run on eventeo; no contributed script run; referee A's files not read.

Note: while inserting the line in PLAN-2026-12-13.md (after this report was complete) I saw referee A's one-line State entry above; it played no part in this check.
