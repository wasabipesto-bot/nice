# PR 50 (`contrib/lumen/mixed-ends/`, issue 49): check by referee A

Read at `48838db`. Working files: `contrib-checks/pr50/A/` (`FIRST.md` written before the proof was read;
`local.py`/`local.out`, `consts.py`/`consts.out`, `segtest.py`/`segtest.out`, `algtest.py`/`algtest.out`, `S.txt`).
Lean on eventeo in `~/research/contrib-check-pr50-a/`. No contributed script was run; I did not read
`pr50/B/` or `CHECK-B.md`.

## Verdict

**PROVED AS STATED** (in the same sense as the earlier contributions: conditional on the cited lemmas of `PUSH24/XII2`
§0 [C12], `XII5` Lemmas 1–8, `XII8` Lemmas 1–3, which are used with the hypotheses they state; the adaptation of
`XII14` §2 was re-derived here in full rather than cited).

## Statement that may be recorded

For every j ≥ 29 and b = 4·3^j + 1 there is no nice number whose base-b digit string is two runs [a]^u[c]^v
(u, v ≥ 1, a ≠ c). Written proof only; nothing for j ≤ 28 and nothing for other rows with a power of 2 and a power of
3. It uses neither the exact run (the only base-dependent numbers are evaluated at the minimum m = 4·3^29) nor any
result of pull requests 46 or 48 (#48 is credited for the idea of the finite local test only).

## Binding inequality and where j ≥ 29 enters

The only place that needs j ≥ 29 is §2, the short-displacement test applied after the large displacement has reset
(q, t). The condition is 7.1·d·|t_new|·q_new·D² ≤ m with |t_new| ≤ 2BD²d|t| (d = 1, 4) or |2Z|_m ≤ 2BDd|t| (d = 27),
and |t| < 11,000,000 from §3. I re-derived the three residue constants 2592 = 2·36², 648 = 2·9²·4, 216 = 2·4·27 and
the identities D(F(k+M) − F(k)) ≡ ηZ, F(k + 2m/27) − F(k) ≡ 2ηZ (mod m). With |t| ≤ 10,999,999, lhs/m
(`consts.out`):

| j | d = 1 (D = 36) | d = 4 (D = 9) | d = 27 (D = 4, q = 2) |
|---|---|---|---|
| 27 | 8.60 | 0.538 | 0.478 |
| 28 | 2.87 | 0.179 | 0.159 |
| **29** | **0.9557** | 0.0597 | 0.0531 |

So the binding row is d = 1 (D = 36, the whole 2-part plus 3² taken out of the centre modulus): it closes first at
j = 29 with margin 4.4 %; d = 4 and d = 27 close at j = 27. (With the actual |t| bound of use II, 9.42·10⁶, the d = 1
ratio is 0.82 at j = 29 and 2.45 at j = 28: j ≥ 29 is genuinely needed by this route.) The "bounded cost" of taking
the whole power of two out is exactly this fixed factor D² ≤ 36², bounded because v₂(m) = 2 in this row. Other
size conditions close much earlier: room for the large displacement (M + J + 2qD with q ≤ 75,600,000) at j = 22;
6561 | m/g at j ≥ 13; 27 | n from the digit sum at j ≥ 6.

## What I checked, step by step

- **§1.** The designated interior segments and their cubes X₇ = a²(3c − 2a), X₁ = c²(3a − 2c) for both orientations
  (from the `XII8` table/Lemma 3(d)); the linear coefficient is c₁ = −Σ_{f>k} Y_f(f − 2), and d | c₁ when d divides
  the upper coefficients, or the lower ones (since ΣY_f = Σ fY_f = 0): verified by hand. η = −1 for interior
  segments follows from Lemma 3's −(k+1)X/m term. T/m, S/m lower bounds (α/2 − 3/m) give .06499, .03499, .04439. ✓
- **§2.** Every line re-derived: the two reflection identities F(z + iqD) − F(z − iqD) ≡ 2ηiDτ/m (mod m); the exact
  form of F(z − qD) − F(z − 2qD); the remainder −(Dτ/m)(3qD/2 − ηB) mod 1/2 and its bounds 2ε ≤ · ≤ 1/4 from
  qD ≥ 4 and 4(3/2 + B/4) = 7 + 1/m < 7.1; the "interval of length 2ε" argument including wrap (digit =
  ⌊B·(F mod m)⌋, BF − BG ∈ ℤ). Random exact test of all identities (2,011 cases, d ∈ {1, 4, 27}, both η): pass.
- **§3.** r < 520,000 / 700,000 from 1/γ² = 510,204 / 694,444 and the monotonicity of (1 + r²/4T²)/√r up to
  1.15T ✓; 2mθ ≤ 5.07·10⁶ (I), 9.42·10⁶ (II), 1.0022·10⁷ (III), all < 1.1·10⁷ ✓; q = 2p(d/e₀) < 4rd ≤ 75,600,000 ✓;
  3 | r ⇒ 3 ∤ t ✓; e₀ | d ✓ (v₂(m) = 2); the grid h = jm/4 (d = 1, 4), jm/108 (d = 27) by 3-adic valuation ✓;
  grid |t| bounds 741, 1376, 1171 < 1500/1500/1200 ✓. Budgets γ·2b/S = .0434, .05614, .05412 against .044, .057,
  .055 ✓ (2b/S ≤ 30.77, 40.00, 45.05). 2f(3/4) = .73754, 2f(3/2) = .09085 ✓. The r ≤ 4 expansion (nearest argument
  θ/r, others ≥ 1/(2r), total ≤ 48/T²) ✓ from `XII5` Lemmas 7–8.
- **§4.** Totals recomputed: I, |t| ≥ 12: .258; I, |t| = 6: .4900 (sine numerators .9409 ≤ .945, .6377 ≤ .65; the
  arguments 1.2250–1.2252 and 2.4501–2.4504 rad, monotone on each); II d = 1: .4904; II mixed: .4947 (margin .0053, the
  smallest of §4). Z ≡ ±2 and y²(3z − 4y) ≡ ±4 (mod 9) ✓; t ≡ ±6, ±12 (mod 27) ✓. Digit sum: n²(n + 1) ≡ 2·3^j
  (mod 4·3^j), so ≡ 2 (mod 4) ✓. **Exactly one even digit**: only the designated segment is used (X₇ for even a, X₁
  for even c), whose two upper (resp. lower) coefficients carry the factor x². Real-base test (`segtest.out`):
  b = 4·3^j + 1, j = 3..7, 300 words, both orientations: 86,628 cube digits in the segments equal ⌊b{F(k)/m}⌋ with
  η = −1 (0 mismatches); d | c₁ on 400/400 designated segments (d = 4 and d = 27), and on only 60/200 of the
  *other* segments when one digit is even — the failure the notes warn about is real, and the proof avoids it.
  w > .07m and the elimination of digits 0, m, even multiples of 3, odd multiples of 9 ✓.
- **§5.** w ≥ .0888m ✓ (4m/45 − 4); the four Z values odd and prime to 3 with d = 27 ✓; v₃(t) = v₃(q), gcd(q, t) =
  gcd(q, m), t ≠ 0 ✓; the equivalence of (5) under p′ ↦ p′H for gcd(q, H) = 1 (r = 1; r > 1 with q even, H odd;
  q odd never active) ✓; inactive cost 8.6·10⁻¹⁸ ✓; (6): 1/(3.14·.04439) = 7.1744 < 7.18 ✓, the weight bound via
  1-Lipschitz 2f ✓. A ≡ C (mod 3) via v₃ of c(c − 2a), a(2c − a) and `XII8` Lemma 2 ✓; A ≢ C (mod 9) via 27 | n and
  5L − m ∈ {1, 2, 3, 4} (checked for j < 60; m + 1 ≢ 1 mod 5 always) ✓.
- **The finite data, recomputed from (6) with my own code** (`local.out`): **76 pairs** (q, |t|), **120 residues**
  modulo 6561 (both signs of (t/g)(q/g)⁻¹), **38** roots A mod 2187 with A³ ∈ S (all prime to 3), **476** ordered
  pairs agreeing mod 3 and differing mod 9, **16** after the (3C − 2A)A² test, **0** after (3A − 2C)C². The closest
  value of the right side of (6) to .445 over every scanned (q, t) is .44526 (q = 6, |t| = 79, a pair excluded anyway
  by the 3-part condition), so float rounding cannot change the list. **My S equals the Lean bit set bit for bit**
  (120 bits, max 6560), and my 38 roots equal `roots` in `Local.lean`.

## Gaps

None found.

## Slips (none affects the result)

1. §4, use I: with r = 1 the relation is 3Z = mH + t with |t| = mθ ≤ 371, not only < 1500; and t ≡ ±6 (mod 27)
   makes the next case |t| ≥ 21, not 12. The proof uses weaker bounds; harmless.
2. §5 (6) uses c₁, c₂, c₄ for the multiplier bounds, clashing with the linear coefficient c₁ of `XII8` Lemma 3; and
   "edges" in §3 is never defined (it is the ε_b < 8/b³ term of `XII5` Lemma 6 together with the 48/T² remainders).
3. §2 "M is an odd power of three": read "M is odd (a power of three)"; M = 3^{j−2} or 3^{j−3}, of either parity of
   exponent.

## Lean (`Local.lean`)

States: `root_table` (the A ∈ [0, 2187) with `allowed (A³ mod 6561)` are exactly the 38 listed), `test` (no pair of
listed roots agreeing mod 3, differing mod 9 passes both middle tests), `reduce_middle` ((3c − 2a)a² mod 6561 depends
only on a, c mod 2187), and `no_pair`: for all integers a, c with a ≡ c (mod 3), a ≢ c (mod 9) and all four values
in the bit set, False. It does not prove the generation of the bit set (inequality (6)), nor anything analytic; that
link is my recomputation above. Scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`; four `#print axioms`;
`decide +kernel` (kernel evaluation, not `native_decide`). Compiled on eventeo (`date -u` read 14:51 UTC right after the
compile call; the compile took 29 s), Lean v4.36.0, Mathlib `fc4f59e` (the contributor's pin), in a systemd user scope
with MemoryMax = available − 3 GB (≈ 9.3 GB), `lake env lean -o build/Local.olean src/Local.lean`: **exit 0**, no
warnings printed. Axioms: `root_table`, `test`: [propext]; `reduce_middle`, `no_pair`: [propext, Quot.sound]. My own
file `src/RefA.lean` (imports `Local`, restates the hypotheses with `(3c − 2a)a²` written out and applies `no_pair`):
exit 0, `no_pair` on [propext, Quot.sound].

## Not checked

The cited lemmas themselves (`XII2` §0 [C12], `XII5` Lemmas 1–8, `XII8` Lemmas 1–3) beyond confirming their stated
hypotheses are met and the forms used are the stated ones (and the real-base digit test above); the end form
"X = x³, W = 0, η = 1, constant X/m²" was taken from `XII5` Lemma 2 without a separate real-base test.

## Rule breaches

None. One harness note: my first eventeo Lean call failed before Lean started (exit 127, `/usr/bin/time` absent);
rerun without it. Nothing of mine is left running on ivory or eventeo.
