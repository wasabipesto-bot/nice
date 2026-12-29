# CHECK-B: pull request 252 (`contrib/lumen/every-suffix/`, namespace `Lumen.Every`), referee B

Merged at `1f785189`; read in the working copy at `026be8a9` (contains it; `git diff 1f785189 HEAD` on both
`every-suffix/` and `deep-window/` is empty). Lean not compiled by me. Marks: [W] proved in writing by me, [R] read
(file, line), [C] computed by my own program, [J] my judgement. My files: `contrib-checks/pr252/B/` (`FIRST.md`
written before reading the contributed proofs or `check.py`; `own.py`; outputs `out_45.txt` … `out_95.txt`).

## Verdict

**PROVED AS STATED (as finite statements, given the clean compile of `compile-2026-12-29h`).** No error, no gap and
no missing hypothesis found. `per_value` is exactly the per-value statement both referees of 248 named as missing
(their G1 / item 1), with the hypotheses of `deep_trial` minus one (a < p^(2s), not needed), and stronger in one way
(∃! in place of ∃). Full enumeration over EVERY admissible e at the four complete b = 10s cases: no failure [C].

## Errors or gaps, first

None found. Remarks (not gaps):
- R1 [J]. Uniqueness is only uniqueness modulo the residue condition inside `works` (u < b − 1 and Y ≡ r): it is
  the trivial uniqueness of a residue class representative, not a statement about the pass. Harmless; the report's
  step (4) takes the least u ≥ 0 with the residue, which is this one (asserted for every e in [C]).
- R2 [J]. `per_value` covers the END point of the walk. That the walk of SUF⁺ step (3) has no dead end and that its
  output is `lowerOK` at h₀ = h mod p^(s+m) stays with C4.58 (`children`, `suffix_sweep`, Sweep's `lower` field) and
  with D3's written argument (later levels leave lower digits fixed). Not new here and not claimed here.
- R3 [R]. The p = 1 row of `check.py` is inside the Lean hypotheses (gcd(1, 3Q) = 1, 40 ≤ 40^δ at δ = 1) but
  degenerate (P = V = 1, one shift per fibre): it tests the Q side only. Not a defect; say so if it is cited.

## (a) Statement audit [R `EverySuffix.lean` l. 10-71, `AllChoices.lean` l. 11-61; compile report l. 137-157]

My statement PV (written in `B/FIRST.md` from C4-FW §3 and the two 248 reports before reading the proofs): for EVERY
e < p^(2s+m) with e ≡ a (mod p^(2s)) and digits 0 … m − 1 of W(e, h₀) in A, ∃ u < b − 1 ∀ h < M with h ≡ h₀ (mod V):
`passes` p Q s δ y r h (e + p^(2s+m)·u) L A. Set beside it:

| piece | `per_value` / `works` / `lowerOK` | against PV and `deep_trial` |
|---|---|---|
| range of e | `hlt : e < p^(3s−3δ)` | = p^(2s+m) (3s − 3δ = 2s + m since 3δ ≤ s) |
| class of e | `he : e ≡ a [MOD p^(2s)]` | same as `deep_trial` |
| zone-L test | `lowerOK`: ∀ i < s − 3δ, dig (pQ) (W e h₀) i ∈ A | W is C4.58's `W` (readout of ζ(e, h₀)), digits with zeros; same as `suffix_count`'s membership |
| u | `works`: u < pQ − 1 ∧ ∀ h < M, h ≡ h₀ [MOD p^(s+m)] → passes … h (e + p^(3s−3δ)u) | same quantifier block as `deep_trial` after ∃ u |
| `passes` | `Lumen.Deep.passes` unchanged (opened namespace) | same `joinWindow`, `lowDigits` (from `Pinned`), same fibre, same L^(3δ) |
| hypotheses | hp, hq, co, h3, hs, hb : pQ = 10s, hd, hfit, hy, ha : a ≡ Q^δ y [MOD p^s], bins, r | `deep_trial`'s list minus `a < p^(2s)`; nothing added |
| conclusion | ∃! u | ∃ u in PV: stronger |

So `per_value` is PV word for word, for every e, with no membership in a set made by `grow` [R]. The compile report
prints the same statements (l. 143-153) and says the 7 theorems are on the standard axioms (`representative` on two of
them) with exit 0 and no warning; this agrees with my reading [R]. Scan of the brief's rule 5 over both files: no
hit [C, grep]. `per_value`'s proof uses only `complete`, `unit_of_congr`, `shift_count` (for every unit η and every
h < M), `low_power`, `window`, `low_eq`, `bottom`, `digit_eq`, `unique` [R l. 47-71]: exactly the seven-line
assembly that 248's referee B said would give it; no member of E is used.

## (b) Uniqueness and the converse

- `unique` [R l. 25-35; W]: from works u and works v, at one compatible h (`representative`: h₀ mod M) the residues
  give Q^k(e + p^(2s+m)u) ≡ Q^k(e + p^(2s+m)v) (mod b − 1); Q and p are units mod b − 1 (b ≡ 1), so u ≡ v, and u, v <
  b − 1 gives u = v. **Unique in the sense: among u < b − 1, by the residue alone**; no property of the window enters.
  The report uses existence only (step (4), D5's dated note); the unique u is step (4)'s least u [C: asserted for all
  e and both r in every case]. Above the range: u + (b − 1) has the same residue and, at all four cases, still gives
  Y < B [C]: without the clause u < b − 1 in `works` the u would not be unique by residue and fit alone.
- `necessary` [R AllChoices l. 11-26; W]: L > 0 gives L^(3δ) > 0, so S ≠ ∅ at the representative h; one H ∈ S and
  x = H give a window in A; `bottom` (η ≡ e mod p^(2s+m), H ≡ h ≡ h₀ mod p^(s+m)) and `digit_eq` move digits i < m
  back to W(e, h₀). L > 0 is used exactly once (`card_pos`). m = 0: lowerOK is vacuous; fine.
- **Counterexample at L = 0** [W, C]: A = ∅ satisfies `Bins` with L = 0; the fit inequality forces δ ≥ 1, so
  L^(3δ) = 0 and S = ∅ satisfies `passes`; Y < B, Y ≡ r, p ∤ η hold at the residue's u; so `works` holds for every e
  while, for m ≥ 1, no e is `lowerOK`. Reproduced at (2, 65, 13), (2, 85, 17), (2, 95, 19) (m = 1, 2, 4); also with
  one bin emptied (L = 0, A ≠ ∅) [C, outputs]. At (2, 45, 9), m = 0: no counterexample (none possible).
- `exact_choices` [R l. 48-61]: per_value one way, necessary the other; the set of e (range, class) with a unique
  working u is exactly `choices`, given L > 0.
- `count` [R l. 38-46]: "normalised unit a" = gcd(p, a) = 1 and a < p^(2s), the hypotheses of `suffix_count`; the
  bound is `suffix_count`'s L^(s−3δ) = L^m carried over by inclusion (E ⊆ choices). In the trial's use a ≡ Q^δ·y
  (mod p^s) with p ∤ Qy is a unit; a < p^(2s) by taking a = e mod p^(2s). Same bound, no new content [J].

## (c) Order of the quantifiers [R; W]

`per_value`: ∀ (setting, y, a, A, L, r) ∀ h₀ ∀ e [range, class, lowerOK at h₀] ∃! u [u < b − 1] ∀ h < M [h ≡ h₀ mod
p^(s+m)] passes: ∃ S (depends on h's Q coordinate and on η) …, ∀ x ≡ H. u comes from `complete` (e, r only) [R l. 47];
e enters only through its range, class and digits of W(e, h₀), which see h₀ mod p^(s+m) only (`bottom`). Nothing
about the top 3δ p-digits of h, its Q coordinate h mod Q^(2δ), or x enters e or u. This is the order D4/D6 need
(SUF⁺ reads h_p mod p^(2s−3δ) = h mod V only, C4-FW l. 172). Any rule that picks e from private coins and h₀
(uniform among children, as SUF⁺ does) yields an e covered by `per_value`.

## (d) My own programs [C] (`B/own.py`; standard library, exact integers; M4, one process, nice 19)

Written from the outside definitions (`dig`, `lowDigits`, `rootLen`, `joinWindow` of `Basic.lean` l. 15-26, 58-85
and `Statements.lean` l. 67-95, the lines `full-heads/extract.sh` names; read, not run) and from C4-FW: the window of
every pair by direct cubing of n = x·b^s + Y, digits from position rootLen(b) = 2s; `passes` evaluated from its
definition (Y < B, Y ≡ r, p ∤ η, low words for d = 2 … 6, count of fibre shifts H with window ⊆ A against L^(3δ)).

Cases (least split computed): (2, 45, 9) δ = 3, m = 0; (2, 65, 13) δ = 4, m = 1; (2, 85, 17) δ = 5, m = 2; (2, 95, 19)
δ = 5, m = 4. Per case: one seed y, one a = (Q^δ·y mod p^s) + p^s·(random); r ∈ {0, random}; **every e < p^(2s+m) in
the class (p^m of them), whether or not lowerOK**; for each e, every u < b − 1 searched for the residue (exactly one
found; it is the least u ≥ 0); h₀: all 512 classes at (45, 9), 48 / 6 / 3 random classes mod V at the others; Q
coordinates c ∈ {0, R − 1} (+ one random at the first two cases), h = CRT(h₀, c) + V·R·(random top), fibre of h
enumerated in full (p^(3δ) = 512, 4096, 32768, 32768 shifts); five alphabets at once: all letters (L = 2), one random
letter per bin (L = 1), unequal bins of sizes 1 and 2 (L = 1), the unequal one with one bin emptied (L = 0), empty
(L = 0). Spot checks at 4 shifts per fibre: window at x = H + t·M equals the window at x = H. At every shift: zone-L
digits of the direct-cubed window = digits of W(e, h₀) by the readout formula. Windows cubed: 13.4 million.
Run: one detached process on the M4, nice 19, outputs copied to `B/out_*.txt`. **FAILS 0 in every case.**

| case | instances (alph., lowerOK) | per_value: lowerOK ⇒ passes | converse (L > 0): not lowerOK ⇒ count 0 | min count, L = 1 / L = 2 |
|---|---|---|---|---|
| (45, 9) m = 0 | 3072 each | all | — (m = 0) | 1 (one), 1 (uneq) / 512 = 2^9 exactly |
| (65, 13) m = 1 | 576 each | all | 288 + 192 instances, count 0 | 1, 1 / 4096 exactly |
| (85, 17) m = 2 | 96 each | all | 72 + 48, count 0 | 1, 4 / 32768 exactly |
| (95, 19) m = 4 | 192 each | all | 180 + 140, count 0 | 1, 15 / 32768 exactly |

- `count` / `choices`: number of lowerOK e per h₀ = p^m for "all" (2, 4, 16), exactly 1 for one-letter bins, between
  1 and 6 for unequal bins (≥ L^m = 1 in every case; 6 at (95, 19), more than L^m, as the notes say for their row).
- **L = 0 counterexample reproduced**: empty alphabet, every e not lowerOK (m ≥ 1) and `passes` true at its u
  (576 / 96 / 192 instances, count 0 ≥ 0); with one bin emptied, 192 / 48 / 148 not-lowerOK instances also "work".
- m = 0: every e (one) passes for every alphabet incl. L = 0, as it must.
- Mutants: **L^(3δ+1)** fails on every lowerOK instance of "all" (count = 2^(3δ) exactly); **a second u**: no other
  u < b − 1 has the residue (asserted), but **u + (b − 1) has it and still gives Y < B in every instance** (2, 4, 8,
  32 e·r pairs): the uniqueness of u rests on the range u < b − 1 in `works`, not on the fit (I did not evaluate
  `passes` at u + (b − 1)); **class of e mod p^(2s−1)**: cannot fail: e′ = e + p^(2s−1) is an admissible e for
  a′ = a + p^(2s−1) mod p^(2s), still ≡ Q^δ·y mod p^s (printed "admissible"), so the statement at a′ covers it; only
  the count of `choices` doubles. **A non-lowerOK e** fails `works` when L > 0 (count 0 on every sampled fibre).

## (e) The claim's rules (issue 251), one by one

- Actual `joinWindow`, `lowDigits`, `passes` of C4.58: **met** [R: `Lumen.Deep.passes`, Pinned's definitions].
- e not restricted to a witness set from `grow`: **met** (`per_value`'s e is universally quantified) [R].
- All Q coordinates (∀ h < M), every translated prefix (∀ x ≡ H mod M), the same L^(3δ) count: **met** (inside
  `passes`, unchanged) [R]; the case of no lower positions (m = 0): **met** (lowerOK vacuous; my (2, 45, 9)) [R, C].
- Every admissible e checked by direct cubing at complete small b = 10s with unequal bins: **met by `check.py`** for
  (45, 9), (65, 13), (85, 17) at one h₀ and three Q coordinates (read); **and by my run** over all four cases incl.
  (95, 19), many h₀ and Q coordinates (sampled), five alphabets [C].
- No probability or D6 claim: **met** (NOTES l. 121-125) [R].

## (f) The contributed `check.py` (read, not run) [R l. 1-90]

Four examples: (1, 40, 4, δ = 1) with ALL R = 1600 Q coordinates (p = 1: degenerate, R3), (2, 45, 9, 3), (2, 65, 13, 4),
(2, 85, 17, 5) with Q coordinates 0, ⌊R/3⌋, R − 1; one h₀ = 2M + ⌊V/3⌋ (unreduced on purpose), y = 3, r = ⌊b/3⌋,
a = (Q^δ·3 mod p^s) + ⌊p^s/3⌋·p^s. Exhaustive in: every e of the class (p^m), every u < b − 1 for the residue
(exactly one), every H of each chosen fibre (p^(3δ)), x = H and H + 3M. Four masks (unequal "even_bins_full" L = 1,
"one" L = 1, "all" L = 2, "none" L = 0). Pair count: 1600 + 1·3·512 + 2·3·4096 + 4·3·32768 = 1600 + 1536 + 24576 +
393216 = **420,928** [W, arithmetic]. Asserts per_value (accepted ⇒ count ≥ L^(3δ)), the converse for L > 0, the
L = 0 counterexample for m > 0, exact c^(3δ) for equal bins, and the zone-L locality. Not covered: one h₀, one a, one
y, one r per example; Q coordinates sampled (three); (95, 19) absent. Not vacuous [J]. Reproduced where my run covers
the same kind of case, with my own y, a, r, h₀ (not theirs): the mask-independent numbers of its table (lowerOK e:
1 for one letter per bin, p^m for all letters, 0 for none; exact counts 1 and 2^(3δ) per fibre) [C]. Its
"even_bins_full" column (1, 1, 2, 4) is for its own mask and h₀ and was not reproduced; my unequal masks give 1 to 6.

## (g) The record

**May state** (given the clean compile `compile-2026-12-29h`): "Pull request 252 (`contrib/lumen/every-suffix/`,
namespace `Lumen.Every`, compiled here unmodified, 7 theorems on the standard axioms) proves in Lean the per-value
form of C4.58's trial statement: under the hypotheses of `deep_trial` (b = pQ = 10s, gcd(p, 3Q) = 1, 3δ ≤ s,
b·p^(2s) ≤ Q^δ·p^(3δ), p ∤ y, a ≡ Q^δ·y mod p^s, `Bins` with L), for EVERY e < p^(3s−3δ) with e ≡ a (mod p^(2s)) whose
lowest s − 3δ digits of W(e, h₀) lie in A, there is exactly one u < b − 1 (unique by the residue Y ≡ r mod b − 1) such
that for every h < M with h ≡ h₀ (mod p^(2s−3δ)) C4.58's `passes` holds (Y < B, p ∤ η, at least L^(3δ) shifts of the
fibre of h with both low words kept and the whole window in A for every x ≡ H mod M) (`per_value`); conversely, for
L > 0, a working u exists only for such e (`necessary`, `exact_choices`; false at L = 0 by the empty alphabet); there
are at least L^(s−3δ) such e for a unit a < p^(2s) (`count`)."
**Item A1 after it:** "(A1) the finite identities of Theorem D of `W3/C4-FW.md`: in Lean under the bin hypothesis
`Bins` (Lemma W, D1 to D5, the two counts and the per-value form of the trial statement; contributed, C4.58 and
C4.xx); left written: the per-bin bound on C4.44 §6's counted seeds (Input S), C4.44 (i), the prefix trial at modulus
p^(2s)·Q^(2δ) (Input P), D6, the schedule and C4.44 §9." The "left of it" clause of A1 is closed.
**Must not state:** that `Bins` holds in the application (A = T ∖ E(y) is random); the seed concentration; the prefix
trial; D6 or any probability (over public or private draws); that Theorem D or C4.55 is proved or in Lean; that the
pass of `passes` is the whole pinned `JoinPasses` (suffix side only; NOTES l. 86-87 say so); anything on conjecture
4 beyond "open". C4.55 stays on paper, conditional, asymptotic, read here only.

## Not checked

Lean not compiled by me (compile report read). All Q coordinates at p = 2 (R = 45^6 … 95^10): sampled. Every h₀ at
(65, 13), (85, 17), (95, 19): sampled (all 512 at (45, 9)). Other seeds y, a beyond one per case. p > 2 at complete
size (fibres p^(3δ) out of reach). C4.58's lemmas themselves (audited twice for 248; used here as stated).

## Rules

ivory: reading and writing only; no Python run on ivory; nothing under `/tmp` or `/dev/shm`. M4: busy count in a call
of its own before the start (1); one detached run of mine (PID recorded), looked at once. Times from `date -u`.
Run started 17:57 UTC (date -u in the same call), detached, PID recorded, one look after it, outputs copied here with
the home path masked (none present). At 18:00 UTC: no process of mine on the M4 or on ivory. The compile report
`compile-2026-12-29h/REPORT.md` appeared while I worked; I read its 252 section after my FIRST.md and the Lean
sources and before writing verdicts: it agrees with my reading. I did not read `pr252/A/`, `CHECK-A.md`, `pr250/` or
`pr254/`. Slips: none known.
