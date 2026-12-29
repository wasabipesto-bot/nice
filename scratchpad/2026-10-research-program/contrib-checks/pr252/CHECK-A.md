# Pull request 252 (`contrib/lumen/every-suffix/`), referee A

Brief `contrib-checks/BRIEF-CHECK.md`; assignment `ASSIGNMENTS-2026-12-29h.md` §252 with the parts of `-29b`, `-29g`
and `-26` it names. Working copy at `026be8a9`, which contains the merge `1f785189`. First date -u reading 17:51 UTC (FIRST.md
written 17:51 UTC, before the proofs, the notes' audit section and `check.py` were read); report written 17:59 UTC
(`date -u`). Files: `pr252/A/` (`FIRST.md`; `every_a.py`, my program written from the Lean definitions; outputs
`out_small.txt`, `out_big.txt`, `out_theirs.txt`). **Lean not compiled by me.** Referee B's files not read; the folders
of pull requests 250 and 254 not read. Marks: [P] derived by me in writing, [R] read (file, line), [C] computed by my
program, [J] judgement. Conjecture 4 is OPEN; C4.55 is on paper, conditional, asymptotic, read here only.

## Verdict

**PROVED AS STATED (as finite statements; given a clean compile).** No error, no gap, no hypothesis that the
application cannot meet. `per_value` is exactly the per-value statement both referees of 248 said was missing.
Two remarks of sense, not defects: (1) the uniqueness of u is uniqueness *below b − 1*, forced by the residue
condition alone; (2) `per_value` uses of the class e ≡ a (mod p^(2s)) only e ≡ Q^δ·y (mod p^s), so it is stronger
than needed (my mutant with the class taken mod p^(2s−1) survives, as predicted in FIRST.md).

### Errors or gaps
None found, in the contribution or in its notes. Nothing in our report `W3/C4-FW.md` is shown wrong by it.

### Remarks (sense of the statements; none changes a statement)
1. **"Exactly one u" is relative to the bound u < b − 1 inside `works`** [R `EverySuffix.lean` l. 14–16, 25–35; P].
   `unique` uses only the residue Y ≡ r (mod b − 1) at one representative h; it holds for ANY L, A, whether or not the
   fibre part of `passes` holds. Without the bound, u + (b − 1) also works [C]: at (2, 45, 9) and (2, 65, 13) Y < B
   still holds (slack Q^δp^(3δ)/(b·p^(2s)) = 1.978 and 8.381) and every tested fibre count is ≥ L^(3δ) (512/512,
   1/1, 27 and 7 ≥ 1; 4096/4096, 133 and 164 ≥ 1). It is exactly what SUF⁺ step (4) needs: the trial takes the least
   u ≥ 0 with the residue (C4-FW l. 144–145), i.e. the unique one below b − 1, and `per_value` says that this u works.
2. **The class.** The proof uses `he` only through η ≡ a ≡ Q^δy (mod p^s) (l. 49–51, 63); zone L uses η ≡ e
   (mod p^(2s+m)) from `complete`, not `he`. So the theorem stays true with e ≡ Q^δy (mod p^s) alone [P; C mutant].
   The class mod p^(2s) only matters to `count` and to the shape of SUF⁺ (e after step (2)).
3. **`count` and `necessary` need less than `per_value`**: `count` has no b = 10s, no fit, no y (hypotheses
   0 < p, Q, s; gcd(p, 3Q) = 1; 3δ ≤ s; gcd(p, a) = 1; a < p^(2s); `Bins`); `necessary` has no fit, no `Bins`, no class
   and no range (0 < p, Q; gcd(p, Q) = 1; b = 10s; 3δ ≤ s; L > 0) [R AllChoices l. 11–13, 38–40].

## (a) Statement audit [R; P]

Definitions (EverySuffix l. 10–16, AllChoices l. 29–31), with m = s − 3δ, V = p^(s+m), M = p^(2s)Q^(2δ), C = p^(3s−3δ):
- `lowerOK p Q s δ h₀ e A` := ∀ i < m, dig b (W e h₀) i ∈ A. **Identical, symbol for symbol, to the third conjunct of
  `suffix_count`** (DeepStages l. 22) with h := h₀; W is `Lumen.Deep.W` = readout(zeta) (DeepZones l. 8).
- `works … h₀ e u A` := u < b − 1 ∧ ∀ h < M, h ≡ h₀ [MOD p^(s+(s−3δ))] → `passes p Q s δ y r h (e + C·u) L A`.
  **This is deep_trial's per-e conclusion verbatim** (DeepTrial l. 41–42), with `passes` the imported
  `Lumen.Deep.passes` (no redefinition in either new module; `open Lumen.Deep`), hence the same `joinWindow` and
  `lowDigits` of the pinned extract.
- `choices` := filter of range(C) by e ≡ a [MOD p^(2s)] ∧ lowerOK (noncomputable only because of `open scoped Classical`).

| theorem | statement (ordinary mathematics) | against the request |
|---|---|---|
| `representative` | ∀ h₀ ∃ h < M, h ≡ h₀ (mod V) (h = h₀ mod M; V ∣ M since s + m ≤ 2s) | makes `works` non-vacuous |
| `unique` | 0 < p, Q, 1 < pQ, works u, works v ⇒ u = v | Remark 1 |
| `per_value` | hyps of `deep_trial` **minus a < p^(2s)**, plus e < C, e ≡ a (mod p^(2s)), lowerOK(e, h₀) ⇒ ∃! u, works | exactly the missing statement |
| `necessary` | L > 0, works(e, u) ⇒ lowerOK(e, h₀) | converse |
| `mem_choices` | e ∈ choices ⇔ e < C ∧ e ≡ a ∧ lowerOK | definition unfolded |
| `count` | gcd(p, a) = 1, a < p^(2s), Bins, … ⇒ #choices ≥ L^m | suffix_count's bound, same exponent |
| `exact_choices` | per_value's hyps + L > 0 ⇒ (e ∈ choices ⇔ e < C ∧ e ≡ a ∧ ∃! u, works) | the working set is choices |

**Is `per_value` the statement both referees of 248 asked for?** Yes. Referee B's wording (pr248 CHECK-B l. 24–25):
"for EVERY e < p^(2s+m), e ≡ a (mod p^(2s)), whose zone-L digits at h₀ lie in A, there is one u with ∀ h ≡ h₀:
passes"; referee A's (CHECK-A l. 25): "∀ e < p^(3s−3δ), e ≡ a, zone-L letters in A → ∃ u …". `per_value` gives this
with ∃! and u < b − 1. Hypotheses beside `deep_trial` (DeepTrial l. 34–38): hp, hq, co, h3, hs, hb (pQ = 10s), hd,
hfit, hy, ha' (a ≡ Q^δy mod p^s), bins, r: all kept; **dropped**: a < p^(2s) (harmless: only a mod p^s is used, and e's
class is unchanged by reducing a); **added**: only the three facts about e. h₀ is an implicit variable fixed by `hl`.
Against D3/D6 of `W3/C4-FW.md` (l. 141–145, 160–168, 187–190): SUF⁺'s output after step (3) is some e < p^(2s+m) in
the class of the e of step (2) whose zone-L digits at h_p mod p^(2s−3δ) lie in T ∖ E; `per_value` applies to it with
A = T ∖ E(y) **given `Bins` for that A**, and gives the pass of the whole window for every h of the class, with the
step-(4) u. The walk itself (no dead end) is still `children` + `suffix_sweep` of 248, not this pull request [R].

**The proof** [R l. 47–71; P, each step re-derived]: `complete` (u < b − 1 with η ≡ e mod p^(2s+m), Y ≡ r, Y < B;
needs 1 < pQ, from pQ = 10s, s > 0); η ≡ a (mod p^(2s)) by `hue` then `he`; η ≡ Q^δy (mod p^s) by `ha`; p ∤ η by
`unit_of_congr` with p ∣ p^s (s > 0) and gcd(p, Q^δy) = 1; `unique` for ∃!; for each h: `shift_count` at this unit η
(S ⊆ fibre(h), #S ≥ L^(3δ), digits m … s − 1 of W(η, H) in A); for each H ∈ S and x ≡ H (mod M): `low_power` (low
words, every d ≥ 2) and `window` (joinWindow = lowDigits of W(η, H) mod b^s, using rootLen(10s) = 2s by omega); for
i < m: `bottom co le_rfl hue (H ≡ h ≡ h₀ mod V)` gives W(η, H) ≡ W(e, h₀) (mod b^m), so digit i is that of `hl`;
for m ≤ i < s: `shift_count`. This is deep_trial's proof with `hgood` replaced by `hl` and `bottom` applied once from
(η, H) to (e, h₀) instead of through W(η, h). Nothing else of E was used by deep_trial, as both referees of 248 said.

## (b) Uniqueness, converse, count [P; R]

- `unique` [P]: Q^k(e + Cu) ≡ Q^k(e + Cv) (mod b − 1) at the representative; gcd(b − 1, pQ) = 1 lets one cancel Q^k,
  then e, then C; u ≡ v (mod b − 1) with u, v < b − 1 gives u = v. Sense: Remark 1. Use in the report: SUF⁺ (4) and
  D5 ("u < b − 1"): the u of the trial is the working one.
- `necessary` [P]: at the representative h, #S ≥ L^(3δ) ≥ 1 because L > 0 (`pow_pos`) — **this is the only use of
  L > 0**; take H ∈ S and x = H; the window's letters i < m are digits of W(η, H) ≡ W(e, h₀) (mod b^m) (`bottom`, η ≡ e
  mod p^(2s+m) since C = p^(2s+m), H ≡ h ≡ h₀ mod V), so lowerOK. L > 0 is sufficient, not necessary: L^(3δ) ≥ 1 also
  at δ = 0, but δ = 0 never meets the fit (pQ·p^(2s) > 1), so in per_value's range L > 0 is the right condition.
- **Counterexample at L = 0** [C]: A = ∅ (Bins holds with L = 0), δ > 0, m > 0: `passes` holds with S = ∅, the residue
  u gives Y < B and p ∤ η, so `works` holds while lowerOK fails (digit 0 ∉ ∅). Reproduced at (1, 40, 4, 1), (1, 50, 5, 1),
  (2, 65, 13, 4), (2, 85, 17, 5), (2, 95, 19, 5), (2, 95, 19, 6) (EMPTY: lowerOK 0, works 1 for every e). At m = 0
  ((2, 45, 9, 3)) lowerOK is vacuous and there is no counterexample, as the notes say (they require m > 0).
- `exact_choices` [P]: → is `per_value`, ← is `necessary` (only the existence part of ∃! is used).
- `count` [P]: "normalised unit a" = a < p^(2s) and gcd(p, a) = 1. E of `suffix_count` (same p, Q, s, δ, a, A, L,
  h := h₀) satisfies e < p^(2s+m) = C, e ≡ a, and lowerOK verbatim, so E ⊆ choices and #choices ≥ #E ≥ L^m. **The
  bound is `suffix_count`'s L^(s−3δ)**, the same exponent. In the setting p ∤ a follows from a ≡ Q^δy (mod p^s), s > 0
  (notes l. 49–51), but `count` takes it as a hypothesis.

## (c) The order of the quantifiers [P; R]

per_value: ∀ data, ∀ e (e < C, e ≡ a, lowerOK(e, h₀)) ∃! u [u < b − 1 ∧ ∀ h < M (h ≡ h₀ mod V) ∃ S ⊆ fibre(h)
(#S ≥ L^(3δ)) ∀ H ∈ S ∀ x ≡ H (mod M): low words ∧ window ⊆ A]. lowerOK reads e, A and h₀, and only h₀ mod V (`bottom`
with η' = η); u depends on e and r only (the residue; uniqueness shows the working u IS the residue one); h's top 3δ
p-digits and its Q coordinate h mod Q^(2δ) are quantified after u, and S may depend on them. So u is fixed knowing
only h₀ (in fact knowing less), and nothing about the unrevealed shift digits or the Q coordinate enters e or u. This
is the order D3, D4 and D6 need (SUF⁺ reads h_p mod p^(2s−3δ) only before its final check, C4-FW l. 172–173).
[C] zone-L letters of the directly cubed window equal the digits of W(e, h₀) at every H of every tested fibre and both
translates (`zoneL_mismatch` 0 everywhere).

## (d) My programs [C] (`A/every_a.py`, exact integers, Python standard library, on the M4, one process, nice 19)

Written from the Lean definitions: `dig`, `lowDigits`, `rootLen`, `joinWindow` of the pinned extract (Basic l. 23, 26,
59; Statements l. 86–89, as `extract.sh` selects them, read not run), `W`, `fiber`, `passes`, `Bins`, `lowerOK`,
`works`, `choices`. Window and low words by **direct cubing** of n = x·b^s + Y, never through the readout; a fast digit
loop for the window was compared with the literal `dig` definition on a random 0.2 % (0 mismatches); low words compared
as residues mod B for d = 2, 3, 4, 5 and as `lowDigits` lists (d = 2, 3) on the same sample. For each case and seed:
y random coprime to p; a = Q^δy mod p^s + p^s·j random (on odd seeds a ≥ p^(2s) on purpose); r random below 3b; h₀
random and unreduced (h₀ ≥ M on most seeds); alphabets ALL (L = p), ONE (least letter per bin, L = 1), UNEQ (random
nonempty subset per bin, L = 1), EMPTY (L = 0), HOLED (one bin removed, L = 0), HALF (random, L = 0); **EVERY e < C with
e ≡ a (mod p^(2s))** (p^m of them), every u < b − 1 tested for the residue; fibres: h₀'s own Q coordinate, 0, R − 1 and
random ones, each fibre **whole** (p^(3δ) shifts), two translates x = H and H + jM (j random in 1 … 5).
Checked: lowerOK ⇒ works (`perval_fail`); L > 0 ∧ works ⇒ lowerOK, and L > 0 ∧ ¬lowerOK ⇒ every fibre count 0
(`nec_fail`); exactly one u (`uniq_fail`); #choices ≥ L^m (`cnt_fail`); low words (`low_fail`); zone-L letters
(`zoneL_mismatch`).

| (p, Q, s, δ) | m | seeds | e per seed | fibres per e (each whole) | (H, x) evaluations |
|---|---|---|---|---|---|
| (1, 40, 4, 1) | 1 | 3 | 1 | **all 1,600** (every h of the class) | 9,600 |
| (1, 50, 5, 1) | 2 | 2 | 1 | **all 2,500** | 10,000 |
| (2, 45, 9, 3) | 0 | 3 | 1 | 6 of 45^6, 512 each | 18,432 |
| (2, 65, 13, 4) | 1 | 3 | 2 | 6 of 65^8, 4,096 each | 294,912 |
| (2, 85, 17, 5) | 2 | 2 | 4 | 4, 32,768 each | 2,097,152 |
| (2, 95, 19, 5) | 4 | 1 | 16 | 3, 32,768 each | 3,145,728 |
| (2, 95, 19, 6), δ not least | 1 | 1 | 2 | 3, 262,144 each | 3,145,728 |

Results (`out_small.txt`, `out_big.txt`): 40 candidate values × 6 alphabets; **0 failures of every kind**: lowerOK ⇒
works (incl. a ≥ p^(2s) and h₀ ≥ M); exactly one u < b − 1 with the residue for every e; Y < B, p ∤ η; low words equal
the seed's for d = 2 … 5 at every evaluation; zone-L letters = digits of W(e, h₀) at every evaluation; for L > 0,
¬lowerOK ⇒ count 0 in every fibre (so works fails), and works ⇒ lowerOK; #choices ≥ L^m (= 2^m for ALL, 1 for ONE,
e.g. 16 at (2, 95, 19, 5)). Equal bins give exactly L^(3δ) in every fibre printed (ALL: 512, 4,096, 32,768, 262,144;
ONE: 1); unequal bins (UNEQ, L = 1) give 1 to 1,428. L = 0 counterexample: (b) above.
Mutants: **L^(3δ+1)** fails at every ALL candidate (2^(3δ) < 2^(3δ+1)), cannot fail at L ∈ {0, 1}; **two u** (bound
dropped): u + (b − 1) works too at (2, 45, 9), (2, 65, 13), (2, 85, 17), (2, 95, 19, 5), (2, 95, 19, 6) (Remark 1), not at
p = 1 (no slack: Y ≥ B); **class mod p^(2s−1)**: 1, 2, 4, 16, 2 extra candidates, every lowerOK one works (survives,
Remark 2); **e ≢ Q^δy (mod p^s)**: both low words differ (fails, as it must); **range**: e + C·j is the same η with
u − j, so the range bound cannot fail through the residue alone; e + C(b − 1)j first gives Y ≥ B at j = 1, 1, 2, 9, 50,
5, none below 200 (slacks 1.000, 1.000, 1.978, 8.381, 49.782, 4.855, 3689.7): the bound e < C is what `fit` needs at
slack 1 and is generous elsewhere. Not reachable: every Q coordinate at p = 2.

## (e) The claim's rules (issue 251, as the assignment lists them; the issue itself not read)

- The actual `joinWindow`, `lowDigits`, `passes` of C4.58: **met** [R: imported, not redefined].
- e not restricted to a witness set from `grow`: **met** (hypotheses on e only; `suffix_count` enters only `count`).
- All Q coordinates (∀ h < M of the class), every translated prefix (∀ x ≡ H mod M) and the same L^(3δ): **met**
  (inside `passes`, unchanged); the case of no lower positions: **met** (lowerOK is `∀ i < 0`, vacuous; (2, 45, 9) has m = 0).
- Every admissible e checked by direct cubing on complete small b = 10s examples with unequal bins: **met as to e**
  (check.py runs `range(a, upper, P)`: all p^m candidates; cubes n**3 directly; mask "even_bins_full" has bins of 1 and 2
  letters at p = 2); Q coordinates only 3 of Q^(2δ) at p = 2 (all at p = 1), which the notes state.
- No probability or D6 claim: **met** (notes, last paragraph; no probability anywhere in the Lean).

## (f) The contributed `check.py` (read, not run) [R l. 1–90]

Four examples (p, Q, s): (1, 40, 4), (2, 45, 9), (2, 65, 13), (2, 85, 17), δ least with 3δ ≤ s. Fixed data: y = 3,
r = ⌊b/3⌋, h₀ = 2M + ⌊V/3⌋ (unreduced), a = Q^δ·3 mod p^s + ⌊p^s/3⌋·p^s. Exhaustive in e (all p^m) and in each fibre
(stride V·R, p^(3δ) members: the Lean fibre exactly); Q coordinates: all R at p = 1, {0, ⌊R/3⌋, R − 1} at p = 2. Pairs:
1·1600·1 + 1·3·512 + 2·3·4096 + 4·3·32768 = 1,600 + 1,536 + 24,576 + 393,216 = **420,928** [P]. Window as
⌊n³/B²⌋ mod B (= joinWindow since rootLen = 2s), low words d = 2, 3 mod B, one translate H + 3M. Asserts: one residue
u; Y < B; p ∤ η; zone-L part of every window = that of W(e, h₀); lowerOK ⇒ count ≥ L^(3δ); for L > 0 equivalence;
exactly L^(3δ) for "one" and "all"; the empty mask at m > 0 works without lowerOK. Weak or vacuous: at p = 1 all four
masks but "none" are the same alphabet (b = Q, one letter per bin) and every fibre has one member; at (2, 45, 9) m = 0
so lowerOK and the converse are vacuous; one seed, one h₀, one r; no mutant. Not circular (direct cubing, not the
readout). **Reproduced with my program and its data taken as data** (`out_theirs.txt`): 1,600 + 1,536 + 24,576 + 393,216 =
**420,928** pairs; lower passes per mask (even, one, all, none) = (1, 1, 1, 0), (1, 1, 1, 1), (1, 1, 2, 0), (4, 1, 4, 0),
the notes' table exactly; 0 failures of its assertions as I re-implemented them; at (2, 85, 17) the unequal mask has
4 accepted values against L^m = 1, as the notes say.

## (g) The record

**May state (given a clean compile):** "The per-value form of the trial statement of C4.58 is proved in Lean (pull
request 252, namespace `Lumen.Every`, on `DeepTrial`): for b = pQ = 10s, gcd(p, 3Q) = 1, 3δ ≤ s, b·p^(2s) ≤ Q^δp^(3δ),
gcd(p, y) = 1, a ≡ Q^δy (mod p^s), **assuming `Bins`** (every class mod Q holds ≥ L letters of A), for EVERY
e < p^(3s−3δ) with e ≡ a (mod p^(2s)) whose s − 3δ lowest digits of W(e, h₀) lie in A there is exactly one u < b − 1
(the residue choice) such that for every public h < p^(2s)Q^(2δ) with h ≡ h₀ (mod p^(2s−3δ)), Y = Q^(s−δ)(e +
p^(3s−3δ)u) < b^s, Y ≡ r (mod b − 1), p ∤ η, and at least L^(3δ) of the p^(3δ) shifts of h's fibre pass the whole
pinned window (letters in A) with both low words of the seed kept, for every prefix x in the class (`per_value`); for
L > 0 these e are exactly the working ones (`exact_choices`), and there are at least L^(s−3δ) of them when a < p^(2s) is
a unit mod p (`count`)." 
**Item A1 of target A after it:** "(A1) the finite identities of Theorem D of `W3/C4-FW.md`: in Lean under `Bins`
(C4.58), with the per-value form of the trial statement (C4.xx: every zone-L-passing suffix value, one u, every shift
of the class); left written: the per-bin bound on C4.44 §6's counted seeds (A2), C4.44 (i), the prefix trial at
modulus p^(2s)Q^(2δ), D6, the schedule and §9." Item A1 is then closed as a formalisation item.
**Must not state:** that `Bins` holds in the application (A = T ∖ E(y) random; that is C4.44 §5 on §6's counted seeds,
Input S), the seed concentration, the prefix trial or Input P, D6, any probability over the public or private draws,
that the trial's walk is covered by `per_value` (it is `children`/`suffix_sweep`), the pass equivalence (`passes` is the
suffix-side part only), that Theorem D or C4.55 is "proved" or "in Lean", or anything on conjecture 4 beyond "open".

## Compile report

`contrib-checks/compile-2026-12-29h/REPORT.md` appeared (17:56 UTC) after my verdicts were drafted; read after them.
`EverySuffix`, `AllChoices`, `Check252` exit 0, no warning; 6 theorems with the three standard axioms, `representative`
with propext and Quot.sound only. Its prints of `lowerOK`, `works`, `choices`, `per_value`, `unique`, `necessary`,
`count`, `exact_choices` (l. 143–153) agree with my reading in every hypothesis and quantifier, including "no size
condition on a in `per_value`". sha256 prefixes 6ed8ae07 and e6b71224 equal mine of the working copy.

## Lean files (read; not compiled by me)

`EverySuffix.lean` (73 lines: `lowerOK`, `works`, `representative`, `unique`, `per_value`), `AllChoices.lean` (63:
`necessary`, `choices`, `mem_choices`, `count`, `exact_choices`): 7 theorems, 3 definitions, as the notes and the
assignment count. Rule-5 scan (#eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax,
native_decide, sorry, admit, axiom, opaque): **no hit**. `open scoped Classical` in AllChoices (decidability of the
filter only). `reproduce.sh` read, not run: it offers `lake exe cache get` under `GET_CACHE=1`.

## What I did not check

The Lean proofs beyond reading them as statements with each step re-derived (no compile by me); all Q coordinates at
p = 2 (Q^(2δ) ≥ 45^6 ≈ 8.3·10^9 fibres: not reachable; sampled; all of them only at p = 1, where fibres have one
member); every d ≥ 2 in the low words (d = 2 … 5 tested; `low_power` covers all d); issue 251 itself (rules taken from
the assignment); 1 < L < p at a complete b = 10s case (p = 2 only offers L ∈ {0, 1, 2}); C4.44, C4.43, D6 (not in this
contribution).

## Rule slips

- On ivory: three Python runs (syntax check, one edit), each under `nice -n 19 ionice -c3`, `ulimit -v 1500000`,
  `timeout 20`, load read in the same call (0.10, 0.94, 0.47), each under a second. Nothing under `/tmp` or `/dev/shm`.
- On the M4: busy count alone before each of the four starts (0, 0, 0, 1); two foreground runs of 2 s, one of a few
  seconds; the one longer run (87 s) detached with PID and marker, looked at once. One `date -u` was read while
  that run was pending (with a line-number check, not to pass time). No process of mine left on the M4 or on ivory.
- No agents; no contributed script run; no model, login or home path in my files (outputs masked).
