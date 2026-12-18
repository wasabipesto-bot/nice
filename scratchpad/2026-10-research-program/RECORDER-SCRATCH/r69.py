import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-18"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def rrep(p, pat, new, n=1):
    t = get(p); t2, c = re.subn(pat, lambda m: new, t); assert c == n, (p, pat[:70], c); files[p] = t2
def since(p, head, line):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5)
    files[p] = t[:i] + t[i:j].rstrip("\n") + "\n" + line + "\n\n" + t[j+1:]

TRUST = ("contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input "
         "checked twice by independent referees here (C12.45 three times), the logic of each synthesis by two; a third reading "
         "of the whole chain at 10¹⁴ started 2026-12-18 05:57 UTC (`contrib-checks/pr72/CHECK-C.md` when in); pieces in Lean "
         "(the local lemmas of the contributions and C12.52), not the chain; not read by a human.")
CONSEQ = ("no nice two-run number in any base with b − 1 ≥ 10¹⁴; with the exact run (C12.44), conjecture 12 is open only for "
          "16,000,000 < b − 1 < 10¹⁴.")
TABLE_OLD = "| open; verified to 1.6·10⁷; settled above 2·10¹⁷ outside a thin family |"
TABLE_NEW = "| open only for 1.6·10⁷ < b − 1 < 10¹⁴; settled above in writing (checked twice), verified below |"
WHERE = ("- **Where it stands (2026-12-18):** verified in every base b ≤ 16,000,000 (C12.44, exact computation); **open only for "
         "16,000,000 < b − 1 < 10¹⁴**; no nice two-run number for every b − 1 ≥ 10¹⁴ by written proofs (C12.53: " + TRUST +
         "); in Lean for every b ≥ 10^5,592,406 + 1 (C12.24, audited).")
REC47 = ("**C12.47 (2026-12-18, contributed by Lumen, pull request 64, checked twice):** for every m = b − 1 ≥ 10¹⁶ and every "
         "digit x with gcd(x², m) = 4 and x³ = 2mA + 8ε, A odd, ε = ±1 (the class (4; 2; 16)): J(x), K(x) < m/16 + 100√m, with "
         "no condition on the odd part of m; this closes XII16 O2 from 10¹⁶. The law is sharp (x = m/2 + 2ε reaches m/16) and "
         "the √m term is needed (`contrib/lumen/four-sixteenth/`).")
REC48 = ("**C12.48 (2026-12-18, contributed by Lumen, pull request 66, checked twice):** for m = b − 1 ≥ 10¹⁶ with "
         "7 ≤ m₆ ≤ 31,886 (m₆ = m/(2^{v₂(m)}·3^{v₃(m)})), every digit with gcd(x², m) = 9 has J(x), K(x) < ⌈m/10⌉. It rests on "
         "Theorem S(a) at its own threshold 10¹⁶; the local step is in Lean (`Nine.lean`, compiled) (`contrib/lumen/heavy-nine/`).")
REC49 = ("**C12.49 (2026-12-18, contributed by Lumen, pull request 68 (i), checked twice):** for m = b − 1 = 7·2^i ≥ 2·10¹⁷ "
         "(i ≥ 55), a nice two-run number has no run of length ≥ m/10 whose digit has gcd(x², m) = 7 (a statement about pairs). "
         "Used at 10¹⁶ (i ≥ 51; its numerical rows re-checked at 10¹⁶ by both readers of pull request 70) and re-proved at 10¹⁴ "
         "(i ≥ 44) in pull request 72 (`contrib/lumen/heavy-seven/`).")
REC50 = ("**C12.50 (2026-12-18, contributed by Lumen, pull request 70, checked twice):** for every m = b − 1 ≥ 10¹⁶ no unit "
         "digit has an end ≥ ⌈m/10⌉; hence Corollary 12 from 10¹⁶: no nice two-run number when m ≥ 10¹⁶ and m₆ > 10,560 "
         "(`contrib/lumen/unit-cutoff/`).")
REC51 = ("**C12.51 (2026-12-18, contributed by Lumen, pull request 72 (i), checked twice):** for every m = b − 1 ≥ 10¹⁴ no unit "
         "digit has an end ≥ ⌈m/10⌉, and if 5 ∤ m and m ≢ 2 (mod 4) a digit with such an end lies in one of eleven classes; "
         "hence Corollary 12 from 10¹⁴: no nice two-run number when m ≥ 10¹⁴ and m₆ > 10,560 (`contrib/lumen/joint-cutoff/`).")
REC52 = ("**C12.52 (2026-12-18, contributed by Lumen, pull request 74; Lean, statements audited by one referee):** XII16 "
         "Lemmas 1–3, Proposition 4 and its two sufficient tests in Lean (integer form); in writing still: the rational reading "
         "of the integer statements, Corollary 5, Propositions 6 and 7, §§4–8 (`contrib/lumen/two-pair/`).")
REC53 = ("**C12.53 (2026-12-18):** three conditional syntheses, at 2·10¹⁷ (pull request 68 §6), 10¹⁶ (pull request 70 §6) "
         "and 10¹⁴ (pull request 72 §5), each input a recorded result with its own label; consequence: " + CONSEQ +
         " It supersedes in range C12.43, C12.26 (10^72,000) and C12.24 (10^5,592,406, which stays the lowest threshold in "
         "Lean). Trust: " + TRUST)
RECS = [REC47, REC48, REC49, REC50, REC51, REC52, REC53]
LABEL45_OLD = "pull request 60, checked twice; a third reading of its analytic inputs is running)"
LABEL45_NEW = "pull request 60, checked three times)"

# ================= EXPERIMENTS =================
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
LOGIC = "logic checked by two referees: every open cell of Theorem L's table lands in exactly one input, used in its stated form and range"
T53 = f"""## C12.53 Conjecture 12: no nice two-run number in any base with b − 1 ≥ 10¹⁴; with the exact run, open only for 16,000,000 < b − 1 < 10¹⁴: three conditional syntheses (Lumen, pull requests 68 §6, 70 §6, 72 §5), each input recorded with its own label, the logic of each checked by two referees (2026-12-18; `contrib/lumen/heavy-seven/`, `contrib/lumen/unit-cutoff/`, `contrib/lumen/joint-cutoff/`, `contrib-checks/pr68/`, `pr70/`, `pr72/`)

- **(S1) At 2·10¹⁷** (pull request 68 §6). IF XII14 Proposition V (5 | m or m ≡ 2 mod 4: no nice number; written, checked
  twice); XII15 Theorem S(a) from 10¹⁶ and (b) from 2·10¹⁷ (C12.42, written, checked twice); XII16 Theorem L, its table,
  Proposition L′ and Corollary 12 with [C3], [C4], [C8], [C9] at m ≥ 2·10¹⁷ (C12.43, written, checked three times; the
  cofactor theorems with their own labels); the rows C12.35 (3^e, e ≥ 16), C12.37 (2^e, e ≥ 24), C12.38 (4·3^j, j ≥ 14),
  C12.39 + C12.40 (9·2^i, i ≥ 21), C12.41 (3·2^i, i ≥ 23) (contributed, checked twice or three times); C12.45 (2^i·3^j,
  i, j ≥ 3, m ≥ 10¹⁶; contributed, checked three times); C12.47 ((4; 2; 16) from 10¹⁶; contributed, checked twice);
  C12.48 (g = 9, 7 ≤ m₆ ≤ 31,886, from 10¹⁶; contributed, checked twice); C12.49 (7·2^i ≥ 2·10¹⁷; contributed, checked
  twice) — THEN no base b with b − 1 ≥ 2·10¹⁷ has a nice two-run number. {LOGIC} (`pr68/CHECK-A.md`, `CHECK-B.md`).
  Every input is used in its stated form and range.
- **(S2) At 10¹⁶** (pull request 70 §6). IF C12.50 (unit digits from 10¹⁶, and Corollary 12 from 10¹⁶ for m₆ > 10,560;
  contributed, checked twice; with S(a) from 10¹⁶, V, XII16 L₀ from 1.02·10¹⁰, L′, [C3], [C4], [C8], [C9] with
  P ≥ m/9 > 1.1·10¹⁵); the five rows as in (S1); C12.45; C12.47; C12.48; and C12.49 **extended to m = 7·2^i ≥ 10¹⁶
  (i ≥ 51)** — THEN no base b with b − 1 ≥ 10¹⁶ has a nice two-run number. {LOGIC}, except the one extended use: C12.49
  at 10¹⁶ is NOT its stated range (2·10¹⁷); both referees of pull request 70 recomputed its seven numerical rows at 10¹⁶
  (all hold; left/cost 3.10–15.92 in B's run) and its other size uses, and found no other size use; its algebra is
  unchanged (`pr70/CHECK-A.md`, `CHECK-B.md`).
- **(S3) At 10¹⁴** (pull request 72 §5). IF C12.51 (i) (unit digits from 10¹⁴, the eleven classes, Corollary 12 from 10¹⁴
  for m₆ > 10,560; contributed, checked twice; with XII16 L₀, L′ (from 1.02·10¹⁰), V, [C3], [C4], [C8], [C9] (P ≥ m/9 ≥
  1.1·10¹³), XII15 Proposition 6 (from 10¹²) and Lemma T, at their own thresholds); the five rows as in (S1) (thresholds
  below 5·10⁷); C12.46 (2^i·3^j, i, j ≥ 3, 1.6·10⁷ < m < 10¹⁶; contributed, checked twice, computation re-run) and C12.45
  (m ≥ 10¹⁶) for the family 2^i·3^j; C12.47 §§1.2–4 **with its §1.1 replaced** by pull request 72's zero-mode test at the
  bar .1 (giving the line ±(1, −1) and m | 4r(X − 4x); every size use of §§2–4 re-checked at N = √m ≥ 10⁷); C12.48's Lean
  theorem `nine` (size-free) **with its size hypothesis** R = m/(9H) ≥ 50,000·H checked at 10¹⁴ for 7 ≤ H ≤ 10,560 (its
  written passage citing S(a) at 10¹⁶ replaced by C12.51 (i)(b)); C12.49 **re-proved at 10¹⁴** (i ≥ 44) with pull request
  72's error bound and new progression lengths (all rows re-checked) — THEN no base b with b − 1 ≥ 10¹⁴ has a nice two-run
  number. {LOGIC}; the extended or re-proved uses are the three named in bold, each re-checked by both referees of pull
  request 72 (`pr72/CHECK-A.md`, `CHECK-B.md`).
- **Consequence:** {CONSEQ}
- **Supersedes in range:** C12.43 (2·10¹⁷ outside the heavy-smooth family), C12.26 (10^72,000) and C12.24 (10^5,592,406,
  which stays the lowest threshold IN LEAN). (S1) and (S2) are kept: they use fewer extended inputs.
- **Not checked by these referees:** the inputs themselves (each has its own entry and readings); XII15 and XII16 lemmas
  beyond their readings; no interval arithmetic for the 10¹⁴ ledgers (floating point with rigorous tails; least margin
  ratio 1.26–1.28); exact ends near 10¹⁴ (out of reach).
- **Trust:** {TRUST}

"""
T52 = """## C12.52 Conjecture 12: XII16 Lemmas 1–3, Proposition 4 and its two sufficient tests in Lean (integer form): contributed (Lumen, pull request 74); Lean, statements audited by one referee (2026-12-18; `contrib/lumen/two-pair/`, `contrib-checks/pr74/`)

- **Statement** (referee A): in Lean (Mathlib v4.36.0, `fc4f59e`; axioms ⊆ {propext, Classical.choice, Quot.sound}): for
  all integers with m > 0, m = D·N, q·X = m·ζ + τ, τ(s − 1) + 2ζ = N·t, and the wall parity (s even, or s odd, qD odd and
  t even): Lemma 1 (`pair`, `pair_raw`, `indices`) for every j ≡ s (mod 2); Lemma 2 (`miss`) for any integer drift,
  without jε < 1; Lemma 3 (`left_difference`) as an exact integer identity before reduction mod 1, with the parity claims
  (`even_halfTerm`); Proposition 4 (`criterion`) for all i, j ≥ 0 of the parity of s, without j₁ < j₂ and without
  j₂ε < 1; the two tests (`even_far`: H even and ‖Ω‖ ≥ pε; `double_far`: ‖2Ω‖ ≥ 2pε). The digit is ⌊b·P/T⌋ mod b with
  Euclidean division, T = 2m³, and equals Z(k) of XII16 §1 for every integer k (`digit_eq` plus the written step
  φ = (P mod T)/T).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED in Lean, and the Lean statements are the statements of XII16 Lemmas 1, 2,
  3, Proposition 4 and its two tests, read through the dictionary of `NOTES.md` (checked line by line and tested): every
  Lean hypothesis is implied by the paper's, every Lean conclusion implies the paper's. Scan clean; `Wall.lean` compiled
  (exit 0, warnings as errors); independent exact tests (dictionary 17,784 cases; Lemma 1 113,310; walls 56,655;
  Proposition 4 at 3,061 applying instances; `two_misses` exhaustively, 4.37 M cases), 0 failures; the XII16 §0 example
  reproduced. Slip (harmless): NOTES says nine printed axiom lists (ten with `pair_raw`).
- **In writing only:** the rational reading of the integer statements (the dictionary, one line each); Corollary 5, the
  "data form fails" analysis, Propositions 6 and 7, §§4–8; the identification Z(k) ↔ cube digits ([X5.1], cited).
- **Not checked:** Lemma W of XII-14 as a special case (not stated in Lean); non-vacuity in Lean (tested numerically
  only); `test.py` not run. One referee only.
- **Trust:** Lean, statements audited by one referee. Contributed by Lumen.

"""
T51 = """## C12.51 Conjecture 12: from b − 1 ≥ 10¹⁴ no unit digit has a long end, a long digit lies in the eleven classes (5 ∤ m, m ≢ 2 mod 4), and Corollary 12 holds for m₆ > 10,560: a contributed written proof (Lumen, pull request 72 (i)), checked twice here (2026-12-18; `contrib/lumen/joint-cutoff/`, `contrib-checks/pr72/`)

- **Theorem** (the referees' statement): let m = b − 1 ≥ 10¹⁴ and 1 ≤ x ≤ m − 1. (a) If gcd(x, m) = 1 then J(x),
  K(x) < ⌈m/10⌉ (no condition on m). (b) If 5 ∤ m, m ≢ 2 (mod 4) and J(x) or K(x) ≥ ⌈m/10⌉, then Q·x³ = g·m·A + τ,
  gcd(Q, A) = 1, g = gcd(x², m), with (g; Q; |τ|) one of the eleven classes (3;1;9), (4;1;8), (4;1;16), (4;2;16),
  (7;1;49), (8;1;64), (9;1;27), (9;1;54), (9;2;27), (9;2;54), (9;3;27). (c) Hence XII16 Corollary 12 for every m ≥ 10¹⁴
  with m₆ > 10,560 (through XII16 Theorem L₀ from 1.02·10¹⁰, Proposition L′, XII14 V, [C3], [C4], [C8], [C9] with
  P ≥ m/9 > 1.1·10¹³). It does not use Theorem S below its thresholds: both passes are re-run at 10¹⁴; it cites XII15
  Lemmas A–H, R′, the proofs of Propositions 1–3, 5′, 7, and Lemma T and Proposition 6 at their own thresholds.
- **New ingredient:** a reduced modulus Z = m/gcd(m, Q²X) with the block lemma of pull request 70 (all but two l per
  block of 100 cost 10·(dQ²/m)^{1/3}); `Reduced.lean` proves the reduced-denominator criterion, the gcd factor and the
  axis bound.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; all 45 ledger lines at 10¹⁴ hold; binding line unit pass 2,
  (Q, t) = (4, 4), ratio 1.267, failing below m ≈ 5.57·10¹³ (5.46·10¹³ with 40,000 terms); exact tests on 14,760
  (m, x, Q), 0 failures; `Reduced.lean` compiled (exit 0, standard axioms). Slips: the diagonal cap is 9, not 10, with
  40,000 terms; §5's R ≤ 22, H ≤ 968: in fact R ≤ 21. **Referee B** (`CHECK-B.md`): PROVED AS STATED; its own ledger
  (N = 200,000), at least 27 % slack on every cost; binding Q = t = 4 fails below ≈ 5.4·10¹³; exact controls on 243,780
  cases, 0 failures. Slips: §5's "r ≤ 22" is loose (r ≤ 4 with exact gcd weights, so R ∈ {1, 3}); §1's "Q ≤ 80" (the
  passes use 60).
- **Not checked:** XII15/XII16 lemmas themselves (their readings); `bounds.py`, `test.py` (not run); B did not compile;
  interval arithmetic (both ledgers floating point with rigorous tails); exact ends near 10¹⁴.
- **Trust:** a written proof by an outside contributor, read twice independently here; Lean for three algebraic lemmas
  only; no human has read it. Its §5 (the synthesis at 10¹⁴) is C12.53 (S3). Contributed by Lumen.

"""
T50 = """## C12.50 Conjecture 12: from b − 1 ≥ 10¹⁶ no unit digit has a long end, and Corollary 12 holds from 10¹⁶ for m₆ > 10,560: a contributed written proof (Lumen, pull request 70 (i) and §5), checked twice here (2026-12-18; `contrib/lumen/unit-cutoff/`, `contrib-checks/pr70/`)

- **Theorem** (the referees' statement): (1) for every m = b − 1 ≥ 10¹⁶ and every x with 1 ≤ x < m, gcd(x, m) = 1:
  J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ (XII15 Theorem S(b) with 2·10¹⁷ replaced by 10¹⁶). (2) Corollary 12 from 10¹⁶: every
  base with m ≥ 10¹⁶ and m₆ > 10,560 has no nice two-run number (inputs: (1), XII15 Theorem S(a) from 10¹⁶, XII14
  Proposition V, XII16 Theorem L₀ (from 1.02·10¹⁰), Proposition L′, [C3], [C4], [C8], [C9] with P ≥ m/9 > 1.1·10¹⁵).
- **New ingredient:** a three-divisor block lemma (no three gcds > L·m^{1/3} in a block of L), replacing Corollary D's
  off-line estimate in XII15 Proposition 1's first pass; `Block.lean` (`triple`, `block`, `diagonal`).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (both); ledger recomputed in integer fixed point with upward rounding
  at 10¹⁶ (every line holds); smallest relative margin the diagonal exclusion Q = 1, r = 5 (3.6 %, independent of m);
  binding m-dependent line Q 8–15, least m ≈ 7·10¹⁵; block lemma tested (112,500 translates, 4,000 CRT constructions,
  200,000 triples: never three; the divisibility is sharp); `Block.lean` compiled (exit 0). Slips: `bounds.py` tails
  coarse but rigorous; NOTES' axiom list for `diagonal` is a superset. **Referee B** (`CHECK-B.md`): (1) PROVED AS
  STATED, §5 PROVED; the lemma tested exhaustively for m ≤ 40 and on every cyclic window for m ≤ 2,000 (19,974,680
  windows): never three; its ledger (floating point) holds; pass 1 alone would hold down to ≈ 2.0·10¹⁴. Remarks: a loose
  bound in §2; XII16's "> 2·10¹⁶" becomes "> 1.1·10¹⁵" at 10¹⁶, harmless.
- **Not checked:** XII15 Proposition 6 / Lemma U and its 17,656-class table (cited); interval evaluation (B floating
  point); B did not compile.
- **Trust:** a written proof by an outside contributor, read twice independently here; Lean for the block lemma and two
  identities only; no human has read it. Extended to 10¹⁴ by C12.51. Its §6 (the synthesis at 10¹⁶) is C12.53 (S2).
  Contributed by Lumen.

"""
T49 = """## C12.49 Conjecture 12, b − 1 = 7·2^i ≥ 2·10¹⁷: a nice two-run number has no run ≥ m/10 of a digit with gcd(x², m) = 7: a contributed written proof (Lumen, pull request 68 (i)), checked twice here (2026-12-18; `contrib/lumen/heavy-seven/`, `contrib-checks/pr68/`)

- **Theorem** (the referees' statement): let m = b − 1 = 7·2^i ≥ 2·10¹⁷ (i ≥ 55). If n = [a]^u[c]^v (a ≠ c) is a nice
  two-run number in base b, then neither run has length ≥ m/10 with a digit x such that gcd(x², m) = 7 (a statement
  about pairs, not single digits). On the way: a digit with gcd(x², m) = 7 and an end ≥ ⌈.085m⌉ has x³ ≡ ±49 (mod 7m)
  (exactly two such digits, summing to m), and no such digit has an end ≥ ⌈.115m⌉. Inputs: [C12], [X5.1], XII15 Lemmas
  A–F, H and the proofs of Propositions 1, 2 (re-run with d = 7 and an external cube), XII8 Lemmas 1, 3; not Theorem S,
  not any pending pull request.
- **Referee A** (`CHECK-A.md`): PROVED, WITH THE GAPS FILLED (four unstated verifications, none changes the statement:
  the external cube in Lemma A; the axis bound gcd(RX, m) = 7; Lemma B for a run; the span constants); all seven ledger
  rows recomputed; exact digit tests (177,084 checks at i = 8–10; 33,552 addresses at i = 55–128, all equal);
  `Seven.lean` compiled (the §4 algebra and the circuit lemma only). **Referee B** (`CHECK-B.md`): PROVED AS STATED (two
  harmless slips: a plateau condition stronger than needed; a crude error column); all rows recomputed; 2,700 digit
  comparisons and 34,782 predicted collisions at i = 55–100, all equal; exact ends at i = 6–13: longest .0915m, none
  ≥ .115m.
- **Extended forms used by the syntheses (C12.53):** at 10¹⁶ (m = 7·2^i ≥ 10¹⁶, i ≥ 51), used by pull request 70: not
  its stated range; it rests on its seven numerical rows and size facts re-evaluated at 10¹⁶ by both referees of pull
  request 70 (all hold), its algebra unchanged. At 10¹⁴ (i ≥ 44), used by pull request 72: re-proved there with 72's
  error bound and new progression lengths; all rows re-checked by both referees of pull request 72 (A: lowest ratio 1.32).
- **Not checked:** XII15's lemmas themselves (their readings); `bounds.py`, `test.py` (not run); B did not compile.
- **Trust:** a written proof by an outside contributor, read twice independently here; Lean for the algebra and the
  circuit lemma only; no human has read it. Its §6 (the synthesis at 2·10¹⁷) is C12.53 (S1). Contributed by Lumen.

"""
T48 = """## C12.48 Conjecture 12, digits with gcd(x², m) = 9 when 7 ≤ m₆ ≤ 31,886: no end ≥ ⌈m/10⌉ for b − 1 ≥ 10¹⁶: a contributed proof, local step in Lean (Lumen, pull request 66), checked twice here (2026-12-18; `contrib/lumen/heavy-nine/`, `contrib-checks/pr66/`)

- **Theorem** (the referees' statement): let m = b − 1 ≥ 10¹⁶ and H = m₆ = m/(2^{v₂(m)}·3^{v₃(m)}) with 7 ≤ H ≤ 31,886
  (no condition on 5 | m or m mod 4). Every digit x with gcd(x², m) = 9 has J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. Conditional
  only on XII15 Theorem S(a) (at its own threshold 10¹⁶ and bar ⌈m/10⌉) and XII16 §1 (E) / [X5.1]. Shape: S(a) puts a
  long-end digit in one of the five g = 9 classes; three are impossible by congruences; for the two survivors (1; 27),
  (2; 54) the Lean theorem `Lumen.HeavyNine.nine` gives a collision Z(l) = Z(l + 2R) within every ⌈m/20⌉ consecutive
  cube positions, so J ≤ ⌈m/20⌉ − 1, K ≤ ⌈m/20⌉ + 5. The local part needs only R = m/(9H) ≥ 50,000·H, i.e.
  m ≥ 450,000·H² (A); H ≤ (m/450,000)^{1/2}, 149,071 at m = 10¹⁶ (B).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; statement audit of `nine` (Euclidean division, each hypothesis case by
  case); `Nine.lean` compiled (propext, Classical.choice, Quot.sound); 504/504 collisions confirmed by independent digits
  at 12 moduli (seven ≥ 10¹⁶); a class-digit search found exactly the two surviving classes. No gap. **Referee B**
  (`CHECK-B.md`): PROVED AS STATED, re-derived by its own route; slips of presentation only.
- **Not checked:** Theorem S(a) itself (two readings) and nothing below 10¹⁶; `check.py`, `reproduce.sh` (not run); the
  remark on XII16 O1 (B); B did not compile.
- **Trust:** a proof by an outside contributor, read twice independently here; the local step in Lean (compiled here),
  the reduction to it in writing; rests on Theorem S(a) (written, checked twice); no human has read it. Contributed by
  Lumen.

"""
T47 = """## C12.47 Conjecture 12, the class (4; 2; 16): for b − 1 ≥ 10¹⁶ its ends are < m/16 + 100√m (closes XII16 O2 from 10¹⁶): a contributed written proof with a finite table (Lumen, pull request 64), checked twice here (2026-12-18; `contrib/lumen/four-sixteenth/`, `contrib-checks/pr64/`)

- **Theorem** (the referees' statement): for every m = b − 1 ≥ 10¹⁶ and every digit 1 ≤ x < m with gcd(x², m) = 4 and
  x³ = 2mA + 8ε (equivalently 2x³ = 4mA + 16ε), A odd, ε = ±1: J(x) < m/16 + 100√m and K(x) < m/16 + 100√m. No condition
  on the odd part of m, on v₂(m) ≥ 2 or on 5 | m. Hence no digit of this class has an end ≥ ⌈m/10⌉ from 10¹⁶; this removes
  (4; 2; 16) from Theorem L's table (XII16 O2).
- **Sharpness** (B's controls): x = m/2 + 2ε is always a class digit and reaches m/16; the √m term is needed (at
  m = 2,400,000,712 = 8P, K = m/16 + 1.715√m); the largest (end − m/16)/√m over every class digit for m = 4M,
  3 ≤ M ≤ 25,000 is 2.335; the constant 100 is not sharp.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; 49 ledger checks in exact fractions at 10¹⁶, 0 failures; the
  18,848-case table recomputed; brute force over every class digit for every 4 | m ≤ 16,000 (25,678 digits); `Sweep.lean`
  compiled (two local algebraic steps, not the theorem). At m = 9.8·10¹⁵ two of the text's constants fail. Slips: r ≤ 361
  and R ≤ 361 where r ≤ 360, R ≤ 359 (only more conservative); a remark on (L3). **Referee B** (`CHECK-B.md`): PROVED AS
  STATED (on the analytic side, given XII15's lemmas as checked in their readings); its own ledger; 103,309 exact pairs
  for §3, 0 failures; exact ends of 189,424 class digits and at 16 moduli up to 2.5·10⁹; the threshold 10¹⁶ is bound by
  the sweep (H/N < 1/380: m ≥ 9.8·10¹⁵), not by the Fourier step. Remarks: the true bounds are smaller than r ≤ 361,
  H ≤ 260,642 (B: r ≤ 300).
- **Not checked:** B did not recompute the R = 1, 7 interval table (A did); `sweep.py`'s extra bisection tests (read,
  not run); XII15 beyond the lemmas named; B did not compile.
- **Correction to XII16:** its §8 O2 remark "ends ≤ m/16 at 4P, 8P" is not exact; a dated note points here
  (`PUSH24/XII16/PROOF.md` §8).
- **Trust:** a written proof with a finite table by an outside contributor, read twice independently here, the table
  recomputed here; Lean for two local steps only; no human has read it. Contributed by Lumen.

"""
rep(E, HDR, HDR + T53 + T52 + T51 + T50 + T49 + T48 + T47)
# C12.45: third reading
rep(E, "(Lumen, pull request 60), checked twice here; a third reading of its analytic inputs is running (2026-12-18;",
    "(Lumen, pull request 60), checked three times here (2026-12-18;")
rep(E, "  started at 05:25 UTC (`contrib-checks/pr60/CHECK-C.md` when in).\n",
    "  started at 05:25 UTC (`contrib-checks/pr60/CHECK-C.md` when in) [done 2026-12-18: next bullet].\n"
    "- **Third reading** (`CHECK-C.md`, 2026-12-18 05:36 UTC; the analytic inputs only): SOUND AS USED. The XII15\n"
    "  projection inequalities at the bar .0888 (the bar enters in exactly four places, each re-derived), the ledger in\n"
    "  rigorous interval arithmetic (all 23 projection lines hold at 10¹⁶; binding line pass 2, g = 4, Q 3–5, U 6–11, margin\n"
    "  in [2.0886·10⁻³, 2.2589·10⁻³], 13 %; it fails near 6.2·10¹⁵), the unit argument through XII5 Lemma 9 with two\n"
    "  residues (tested exactly), and the size hypotheses of the XII16 reflections (the false form of Corollary 5 is never\n"
    "  used). Not redone: §1 case table, §4 certificates, brute force, §5, Lean.\n")
rep(E, "- **Trust:** a written proof by an outside contributor, read twice independently here, no gap that changes the\n  statement; not formalised (the Lean file proves auxiliary lemmas only); no human has read it. Contributed by Lumen.\n",
    "- **Trust:** a written proof by an outside contributor, read twice independently here and its analytic inputs a third\n  time, no gap that changes the statement; not formalised (the Lean file proves auxiliary lemmas only); no human has\n  read it. Contributed by Lumen.\n")
# combined statement in C12.46: superseded marker
t = get(E)
t2, c = re.subn(r"(2·10¹⁷ outside the settled\s+families remain open)", lambda m: m.group(1) + " [superseded 2026-12-18: C12.53]", t)
assert c in (0, 1), c
files[E] = t2
# C12.44 sample note
rrep(E, r"(?s)   \*\*Note \(2026-12-18 05:25 UTC\):\*\* at 05:20 UTC on 2026-12-18, 143 of the 150 random bases.*?(?=\n- \*\*|\n\n)",
     f"   **Note (2026-12-18 05:25 UTC, updated {ST} UTC):** 146 of the 150 random bases in 7,600,001 … 16,000,000 compared\n"
     "   with the cluster run by `compare_full.py` at 05:54 UTC, 0 differences; four still running; the final count will be\n"
     "   added by the coordinator.")
since(E, "## C12.43 ", f"- **Since** ({DAY}): superseded in range by C12.53 (no nice two-run number for every b − 1 ≥ 10¹⁴; contributed,\n  each input checked twice, the logic of each synthesis by two).")
since(E, "## C12.26 ", f"- **Since** ({DAY}): superseded in range by C12.53 (b − 1 ≥ 10¹⁴, written, contributed); the deficit statement here\n  is not superseded.")
since(E, "## C12.24 ", f"- **Since** ({DAY}): superseded in range by C12.53 (b − 1 ≥ 10¹⁴, in writing); this stays the lowest threshold in\n  Lean.")

# ================= XII16 correction =================
X = "PUSH24/XII16/PROOF.md"
rep(X, "  The walls cannot do it (Q even: no type H; the type I centres are P apart). Similarly (9; 2; 54) at 9P (no long end\n  in the data; allowed here).\n",
    "  The walls cannot do it (Q even: no type H; the type I centres are P apart). Similarly (9; 2; 54) at 9P (no long end\n  in the data; allowed here).\n"
    f"  *Correction ({DAY}):* \"ends ≤ m/16 at 4P, 8P\" is not exact: exact ends exceed m/16 by up to about 2.3·√m (at\n"
    "  m = 2,400,000,712 = 8P, K = m/16 + 1.715·√m). The law J, K < m/16 + 100√m is proved from m ≥ 10¹⁶ (contributed, pull\n"
    "  request 64, checked twice: `contrib-checks/pr64/`; `EXPERIMENTS.md` C12.47).\n")

# ================= READMEs, FINDINGS =================
for p in ["PUBLIC/README.md", "DAN12/README.md", "DAN12/FOR-DAN.md"]:
    rep(p, TABLE_OLD, TABLE_NEW)
    t = get(p); c = t.count(LABEL45_OLD); assert c >= 1, (p, c); files[p] = t.replace(LABEL45_OLD, LABEL45_NEW)
    t = get(p)
    t2, c = re.subn(r"(2·10¹⁷ outside the settled\s+families remain open)", lambda m: m.group(1) + " [superseded 2026-12-18: C12.53]", t)
    assert c == 1, (p, c); files[p] = t2
F = "DAN12/FOR-DAN.md"
P = "PUBLIC/README.md"
rrep(P, r"- \*\*Status:\*\* open; verified in every base ≤ 16,000,000; settled for every base with b − 1 ≥ 2·10¹⁷ outside a thin\s+heavy-smooth family; many families of smaller bases settled\.",
     "- **Status:** open only for 1.6·10⁷ < b − 1 < 10¹⁴; settled above in writing (checked twice), verified below.")
rep(P, " Details in [`FINDINGS.md`](FINDINGS.md), section on conjecture 12.\n- **Every base, by size:**\n",
    " Details in [`FINDINGS.md`](FINDINGS.md), section on conjecture 12.\n" + WHERE + "\n- **Every base, by size:**\n"
    "  - none with b − 1 ≥ 10¹⁴ (C12.53: contributed, written, each input checked twice, the logic of each synthesis by two;\n    below);\n")
rep(P, "    Corollary 12 of `PUSH24/XII16/`, using Theorem S and the cofactor theorems below);\n",
    "    Corollary 12 of `PUSH24/XII16/`, using Theorem S and the cofactor theorems below) [superseded in range 2026-12-18: C12.53];\n")
rep(P, "  - none with b − 1 ≥ 10^72,000, where moreover D ≤ (1 − 10^(−12,000))·b (contributed proof, checked three times);\n",
    "  - none with b − 1 ≥ 10^72,000, where moreover D ≤ (1 − 10^(−12,000))·b (contributed proof, checked three times) [the first\n    part superseded in range 2026-12-18: C12.53];\n")
NEWB = ("- **From 10¹⁶ and 10¹⁴, and the heavy-smooth cells (contributed by Lumen, 2026-12-18; checks `contrib-checks/pr64/` to "
        "`contrib-checks/pr74/`):** " + " ".join(RECS[:6]) + "\n  " + REC53 + "\n")
rep(P, "- **Open:** (i) the heavy-smooth family above 2·10¹⁷", NEWB + "- **Open:** [superseded 2026-12-18: C12.53; open now only 16,000,000 < b − 1 < 10¹⁴, see \"Where it stands\"] (i) the heavy-smooth family above 2·10¹⁷")
rep(P, "the class (4; 2; 16) is not sharp; the bars below 1/10.", "the class (4; 2; 16) is not sharp [done 2026-12-18: C12.47]; the bars below 1/10.")
rep(P, "  bounds and the cofactors 4, 7, 8; 10^72,000 and the rows", "  bounds and the cofactors 4, 7, 8; the pieces from 10¹⁶ and 10¹⁴, C12.47–C12.51, twice, with the logic of each synthesis\n  (C12.53) by two and C12.45 three times; Lean statements of the walls, C12.52, audited once; 10^72,000 and the rows")
rep(P, "[`contrib/lumen/smooth-bridge/`](contrib/lumen/smooth-bridge/); checks:",
    "[`contrib/lumen/smooth-bridge/`](contrib/lumen/smooth-bridge/), [`contrib/lumen/four-sixteenth/`](contrib/lumen/four-sixteenth/),\n  [`contrib/lumen/heavy-nine/`](contrib/lumen/heavy-nine/), [`contrib/lumen/heavy-seven/`](contrib/lumen/heavy-seven/),\n  [`contrib/lumen/unit-cutoff/`](contrib/lumen/unit-cutoff/), [`contrib/lumen/joint-cutoff/`](contrib/lumen/joint-cutoff/),\n  [`contrib/lumen/two-pair/`](contrib/lumen/two-pair/); checks:")
rep(P, "`contrib-checks/pr32/`\n  to `contrib-checks/pr62/`.", "`contrib-checks/pr32/`\n  to `contrib-checks/pr74/`.")
rep(P, " below it, checked twice here with the computation re-run). All thirty contributed by Lumen.",
    " below it, checked twice here with the computation re-run); conjecture 12 from 10¹⁶ and 10¹⁴: the class (4; 2; 16)"
    " (`contrib/lumen/four-sixteenth/`), g = 9 at heavy-smooth m (`contrib/lumen/heavy-nine/`), 7·2^i"
    " (`contrib/lumen/heavy-seven/`), unit digits from 10¹⁶ (`contrib/lumen/unit-cutoff/`) and from 10¹⁴ with the"
    " eleven classes (`contrib/lumen/joint-cutoff/`), each checked twice here, and with them no nice two-run number for"
    " b − 1 ≥ 10¹⁴ (C12.53); the walls of XII16 in Lean (`contrib/lumen/two-pair/`, statements audited by one referee)."
    " All thirty-six contributed by Lumen.")
D = "DAN12/README.md"
rep(D, "- **Status:** open; verified to 1.6·10⁷; settled above 2·10¹⁷ outside a thin family.\n",
    "- **Status:** open only for 1.6·10⁷ < b − 1 < 10¹⁴; settled above in writing (checked twice), verified below.\n" + WHERE + "\n")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "".join("  - " + r + "\n" for r in RECS) + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.47–C12.53 recorded**: #12 open only for 16,000,000 < b − 1 < 10¹⁴ (Lumen, PRs 64–74; each input checked twice, each synthesis's logic by two; a third reading of the chain at 10¹⁴ running); C12.45 now checked three times; claim: issue 75 (lower Corollary 12 cutoff).\n")
t = get(F); a = " (C12.45, C12.46 with the rows and the exact run; contributed, each part checked at least twice)."
assert t.count(a) == 1
files[F] = t.replace(a, a + " Since 2026-12-18 no nice two-run number for every b − 1 ≥ 10¹⁴ (C12.53; " + TRUST + "), so open only for 16,000,000 < b − 1 < 10¹⁴.")
t = get(F); i = t.index("**The whole family b − 1 = 2^i·3^j (contributed by Lumen"); j = t.index("\n\n", i)
files[F] = (t[:j] + "\n\n**From 10¹⁶ and 10¹⁴: conjecture 12 open only for 16,000,000 < b − 1 < 10¹⁴ (contributed by Lumen, pull requests 64 to 74, each read twice; the syntheses' logic by two; 2026-12-18).** "
            + " ".join(r.replace("**", "") for r in RECS) + " " + WHERE[2:].replace("**", "") + t[j:])
rrep(F, r"So the uniform exclusion\nthat started at 10\^72,000 \(contributed\) now starts at 2·10¹⁷ outside the heavy-smooth family\. Conjecture 12 remains\nopen:",
     "So the uniform exclusion\nthat started at 10^72,000 (contributed) now starts at 2·10¹⁷ outside the heavy-smooth family. Conjecture 12 remains\nopen [superseded 2026-12-18: C12.53; open now only 16,000,000 < b − 1 < 10¹⁴]:")
rep(F, "C12.45, C12.46, CUBE.3,", "C12.45, C12.46, CUBE.3, C12.47, C12.48, C12.49, C12.50, C12.51, C12.52, C12.53,")

# ================= OPEN =================
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 12, the class (4; 2; 16) of `PUSH24/XII16/` (its open item O2: eliminate it from the large-m table or
  prove the m/16 law): claimed (issue 63, the contributor Lumen, `contrib/lumen/four-sixteenth`).**
- **(e) Under check here:** a third reading of the analytic inputs of pull request 60 (C12.45). Pull requests 46 to 62
  are checked and recorded (C12.35 to C12.46). Issues 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59 and 61 were delivered
  and are closed.""",
"""- **(d) Conjecture 12, weighted divisor ranks and a lower Corollary 12 cutoff (item 2(t)): claimed (issue 75, the
  contributor Lumen).** [The earlier claim here, issue 63 (the class (4; 2; 16)), was delivered 2026-12-18: C12.47.]
- **(e) Under check here:** a third reading of the whole chain at 10¹⁴ (C12.53 (S3); started 2026-12-18 05:57 UTC,
  `contrib-checks/pr72/CHECK-C.md` when in). The third reading of pull request 60's analytic inputs is done (C12.45,
  checked three times). Pull requests 46 to 74 are checked and recorded (C12.35 to C12.53). Issues 39, 41, 43, 45, 47,
  49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71 and 73 were delivered and are closed.""")
rep(O, "  progress on it here. Theorem S itself: `PUSH24/XII15/` (C12.42).",
    "  progress on it here. Theorem S itself: `PUSH24/XII15/` (C12.42). [2026-12-18: carried down to 10¹⁴ by contributed\n  proofs, C12.47–C12.53.]")
CONTRIB = """- **Conjecture 12, the family b − 1 = 2^i·3^j** (contributed by Lumen, pull requests 60 and 62, `contrib-checks/pr60/` three
  times, `contrib-checks/pr62/` twice with the computation re-run): no nice two-run number for i, j ≥ 3 above 1.6·10⁷
  (`contrib/lumen/smooth-interior/`, C12.45; `contrib/lumen/smooth-bridge/`, C12.46).
- **Conjecture 12, the class (4; 2; 16)** (contributed by Lumen, pull request 64, checked twice here: `contrib-checks/pr64/`):
  ends < m/16 + 100√m from b − 1 ≥ 10¹⁶ (`contrib/lumen/four-sixteenth/`; C12.47).
- **Conjecture 12, g = 9 at heavy-smooth m** (contributed by Lumen, pull request 66, checked twice here:
  `contrib-checks/pr66/`): no end ≥ ⌈m/10⌉ for 7 ≤ m₆ ≤ 31,886 from 10¹⁶; local step in Lean (`contrib/lumen/heavy-nine/`;
  C12.48).
- **Conjecture 12, b − 1 = 7·2^i** (contributed by Lumen, pull request 68, checked twice here: `contrib-checks/pr68/`): no
  run ≥ m/10 of a digit with gcd(x², m) = 7 in a nice two-run number from 2·10¹⁷ (`contrib/lumen/heavy-seven/`; C12.49).
- **Conjecture 12, unit digits from 10¹⁶** (contributed by Lumen, pull request 70, checked twice here:
  `contrib-checks/pr70/`): and Corollary 12 from 10¹⁶ for m₆ > 10,560 (`contrib/lumen/unit-cutoff/`; C12.50).
- **Conjecture 12, unit digits and the eleven classes from 10¹⁴** (contributed by Lumen, pull request 72, checked twice
  here: `contrib-checks/pr72/`): and Corollary 12 from 10¹⁴ for m₆ > 10,560 (`contrib/lumen/joint-cutoff/`; C12.51).
- **Conjecture 12 from 10¹⁴** (contributed by Lumen, pull requests 68, 70, 72; the logic of each synthesis checked by two
  referees here): no nice two-run number for every b − 1 ≥ 10¹⁴ (C12.53; """ + TRUST + """)
- **The walls of XII16 in Lean** (contributed by Lumen, pull request 74; statements audited by one referee here:
  `contrib-checks/pr74/`): Lemmas 1–3, Proposition 4 and its two tests (`contrib/lumen/two-pair/`; C12.52).
"""
rep(O, "  C12.41).\n\n## 2. Open and unclaimed", "  C12.41).\n" + CONTRIB + "\n## 2. Open and unclaimed")
rep(O, "  10,560; and smooth bases in general below 2·10¹⁷.",
    "  10,560; and smooth bases in general below 2·10¹⁷. [superseded 2026-12-18: C12.53, which closes these cells from 10¹⁴ with\n  C12.47 ((4; 2; 16)), C12.48 (g = 9) and C12.49 (7·2^i)]")
rep(O, "every base ≤ 16,000,000 by computation (C12.44). Open: the\n  gap",
    "every base ≤ 16,000,000 by computation (C12.44). **Since 2026-12-18 from 10¹⁴** (C12.53: " + TRUST + ")\n"
    "  **The remaining problem is the range 16,000,000 < b − 1 < 10¹⁴.** Exact computation cannot cover it: the cost grows\n"
    "  about like b^1.6 per base and there are about 10¹⁴ bases; a lower cutoff by proof is the route (item (t), claimed:\n"
    "  issue 75). Also wanted: Lean for the chain; a human reading. [The older list follows, superseded 2026-12-18:\n"
    "  C12.53.] Open: the\n  gap")
rep(O, "  section 1(d)); `PUSH24/XII16/PROOF.md`, Theorem L and Proposition L′.",
    "  section 1(d)); `PUSH24/XII16/PROOF.md`, Theorem L and Proposition L′. [done 2026-12-18, XII16 O1 from 10¹⁶ (2·10¹⁷ for\n  7·2^i) and within C12.53 from 10¹⁴: g = 9 by C12.48, 7·2^i by C12.49, (4; 2; 16) by C12.47; contributed, each checked\n  twice]")
rep(O, "- **(s) A Lean formalisation of the walls** of `PUSH24/XII16/` (they are elementary: Lemmas 1–3, Proposition 4).",
    "- **(s) A Lean formalisation of the walls** of `PUSH24/XII16/` (they are elementary: Lemmas 1–3, Proposition 4). [done\n  2026-12-18 for Lemmas 1–3, Proposition 4 and its two tests, integer form: C12.52, contributed, Lean, statements audited by\n  one referee. Still in writing: the rational reading of the integer statements, Corollary 5, Propositions 6, 7, §§4–8.]")
rep(O, "  need only 10¹⁰ (Theorem L₀ from 1.02·10¹⁰).",
    "  need only 10¹⁰ (Theorem L₀ from 1.02·10¹⁰). [2026-12-18: the lower cutoff is now 10¹⁴ (C12.50 from 10¹⁶, C12.51 from\n  10¹⁴; C12.53). Further: weighted divisor ranks and a lower cutoff, claimed (issue 75, section 1(d)).]")
rep(O, "  the factorisation of b − 1; written, checked twice). The family b − 1 = 2^i·3^j as a whole is claimed (section 1(d)).",
    "  the factorisation of b − 1; written, checked twice). The family b − 1 = 2^i·3^j as a whole is claimed (section 1(d))\n  [delivered 2026-12-18: C12.45, C12.46].")
t = get(O); t2, n = re.subn(r"Updated 2026-12-1[678] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ================= publish.py =================
PP = "PUBLIC/publish.py"
rrep(PP, r'\n[ ]*"contrib-checks/pr60/C/", "contrib-checks/pr60/CHECK-C.md",[^\n]*', "")
rrep(PP, r'"contrib-checks/pr64/", "contrib-checks/pr66/", "contrib-checks/pr68/", "contrib-checks/pr70/", "contrib-checks/pr72/", "contrib-checks/pr74/",[^\n]*',
     '"contrib-checks/pr72/C/", "contrib-checks/pr72/CHECK-C.md",   # third reading of the chain at 10¹⁴ in progress (C12.53)\n'
     '                    "contrib-checks/pr64/B/sweep_25000.out.gz",   # raw output, 2.6 MB')
rep(PP, '"C12.46", "CUBE.3",', '"C12.46", "CUBE.3", "C12.47", "C12.48", "C12.49", "C12.50", "C12.51", "C12.52", "C12.53",')

# ================= LEDGER, JOURNAL, PLAN =================
L = "LEDGER.md"
t = get(L); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C12.47–C12.53 (Lumen, PRs 64–74, each input checked twice, each synthesis's logic by two): no nice two-run number for b − 1 ≥ 10¹⁴; open only 16,000,000 < b − 1 < 10¹⁴; third reading of the chain at 10¹⁴ running.** |"; hit += 1
    if l.startswith("| XII-15/XII-16 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: carried below by contributions: unit digits from 10¹⁶ (C12.50) and 10¹⁴ (C12.51), XII16 O1/O2 cells (C12.47–C12.49), Lemmas 1–3 and Proposition 4 in Lean (C12.52, one audit); C12.53 from 10¹⁴.** |"; hit += 1
assert hit == 2
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-18"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + f"\n- **Then (recorder, {DAY} {ST} UTC):** C12.47–C12.53 (Lumen, pull requests 64, 66, 68, 70, 72, 74): the class (4; 2; 16) from 10¹⁶, g = 9 at heavy-smooth m, 7·2^i, unit digits from 10¹⁶ and 10¹⁴, the walls in Lean (one audit), and three syntheses (2·10¹⁷, 10¹⁶, 10¹⁴): no nice two-run number for b − 1 ≥ 10¹⁴, so conjecture 12 is open only for 16,000,000 < b − 1 < 10¹⁴ (each input checked twice, each synthesis's logic by two; a third reading of the chain at 10¹⁴ started 05:57 UTC). C12.45 checked three times (pr60 CHECK-C: sound as used). C12.44's sample: 146 of 150 compared, 0 differences. New claim: issue 75. XII16 §8 O2 given a dated correction.\n\n" + t[j+1:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- {DAY} {ST} UTC: **C12.47–C12.53 recorded** (recorder): EXPERIMENTS (seven entries; C12.45 third reading; C12.44 sample 146/150; Since lines on C12.43, C12.26, C12.24), XII16 §8 O2 correction note, both READMEs and FINDINGS (#12 table line, Where it stands), OPEN (1(d) issue 75, 1(e), contributed list, 2(c), 2(d), 2(q), 2(r), 2(s), 2(t)), publish.py (pr64–pr74 published; pr72/C, pr72/CHECK-C.md, pr64/B/sweep_25000.out.gz excluded), LEDGER (XII-3, XII-15/XII-16), JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
