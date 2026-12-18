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

TRUST = ("contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; checked "
         "twice by independent referees here, the tight inequalities in exact arithmetic by both; the chain has the "
         "structure of C12.53, which was read a third time as one argument at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`); the "
         "chain at 9·10¹² itself has had no third reading; pieces in Lean, not the chain; not read by a human.")
CC = "it classifies no digit and by itself closes no base"
TABLE_OLD = "| open only for 1.6·10⁷ < b − 1 < 10¹⁴; settled above in writing (checked twice), verified below |"
TABLE_NEW = "| open only for 1.6·10⁷ < b − 1 < 9·10¹²; settled above in writing (checked twice), verified below |"
CLASSIF = ("the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven "
           "classes) for 16,000,000 < b − 1 < 9·10¹²")
REDUCT = ("for 16,000,000 < m = b − 1 < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4): IF every digit with an end ≥ ⌈m/10⌉ lies in "
          "one of the eleven classes (in particular no unit digit has such an end), THEN there is no nice two-run number in "
          "that base")
WHERE = (f"- **Where it stands ({DAY}, updated {ST} UTC):** verified in every base b ≤ 16,000,000 (C12.44, exact computation); "
         "**open only for 16,000,000 < b − 1 < 9·10¹²**; no nice two-run number for every b − 1 ≥ 9·10¹² by written proofs "
         "(C12.55: " + TRUST + "); in Lean for every b ≥ 10^5,592,406 + 1 (C12.24, audited). [Earlier on 2026-12-18 the "
         "written range began at 10¹⁴ (C12.53, read a third time as one argument; superseded in range by C12.55).] What "
         "remains is one statement (C12.59, a conditional reduction, derived independently by both referees of pull request "
         "80, not a theorem of ours): " + REDUCT + "; so what is open is " + CLASSIF + ". It is proved from 9·10¹² (C12.54); "
         "below 16,000,000 the exact run found no nice number, which does not verify the classification there.")
REC54 = ("**C12.54 (2026-12-18, contributed by Lumen, pull request 76 (i), checked twice):** for every m = b − 1 ≥ 9·10¹² no "
         "unit digit has an end ≥ ⌈m/10⌉, and if 5 ∤ m and m ≢ 2 (mod 4) a digit with such an end lies in one of the eleven "
         "classes; hence Corollary 12 from 9·10¹² (no nice two-run number when m₆ > 10,560). Tight lines in exact arithmetic: "
         "the unit first pass sets the cutoff (A [1.051, 1.092], B [1.060, 1.085]; fails below about 7.5–7.7·10¹²) "
         "(`contrib/lumen/divisor-ranks/`).")
REC55 = ("**C12.55 (2026-12-18, contributed by Lumen, pull request 76 (ii); logic checked by two referees):** a conditional "
         "synthesis at 9·10¹² (C12.54 and three inputs re-proved at 9·10¹², the rest cited in their own ranges); "
         "consequence: **no nice two-run number in any base with b − 1 ≥ 9·10¹²**. It supersedes C12.53 in range. Trust: " + TRUST)
REC56 = ("**C12.56 (2026-12-18, contributed by Lumen, pull request 78, checked twice; CLASS-CONDITIONAL):** for m > 16,000,000, "
         "5 ∤ m, m/9 composite with a prime factor other than 2 and 3, a digit assumed in one of the g = 9 classes has two "
         "equal cube labels in every window of m/12, so J ≤ ⌈m/12⌉ − 1, K ≤ ⌈m/12⌉ + 5; the class (3, 27) is empty there; "
         + CC + " (`contrib/lumen/nine-translates/`).")
REC57 = ("**C12.57 (2026-12-18, contributed by Lumen, pull request 80, checked twice; CLASS-CONDITIONAL):** for m > 16,000,000, "
         "5 ∤ m, m ≢ 2 (mod 4), a digit assumed in one of the six classes with g = 3, 4, 7, 8 has two equal cube labels in "
         "every window of 49m/500 unless m is 3P or 3·2^i ((3;1;9)), 4P, 8P, 2^i or 3·2^i ((4;1;8), (4;2;16)), 4P ((4;1;16)), "
         "7·2^i ((7;1;49)) (none for (8;1;64)); " + CC + " (`contrib/lumen/six-classes/`).")
REC58 = ("**C12.58 (2026-12-18, contributed by Lumen, pull request 82, checked twice, the computation re-run in full here):** "
         "for the 22 bases b − 1 = 7·2^i, 22 ≤ i ≤ 43, every digit has both ends < ⌈.092m⌉; no nice two-run number there. "
         "With the exact run and the chain the row 7·2^i is closed for every i (`contrib/lumen/seven-dyadic/`).")
REC59 = ("**C12.59 (2026-12-18; a conditional reduction derived independently by both referees of pull request 80; not a "
         "theorem of ours):** " + REDUCT + ". So what remains of conjecture 12 is one statement: " + CLASSIF + ".")
RECS = [REC54, REC55, REC56, REC57, REC58, REC59]

# ================= EXPERIMENTS =================
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
T59 = f"""## C12.59 Conjecture 12: what is left is one statement, the classification of long ends for 16,000,000 < b − 1 < 9·10¹²: a conditional reduction, derived independently by both referees of pull request 80 (not a theorem of ours) (2026-12-18; `contrib-checks/pr80/CHECK-A.md`, `CHECK-B.md`)

- **Statement (conditional):** {REDUCT}.
- **Inputs:** [C12] (XII2 §0: a nice two-run word [a]^u[c]^v has u + v = ⌈b/5⌉, so one run, hence one end, is
  ≥ ⌈m/10⌉); the class-conditional bounds C12.56 (g = 9) and C12.57 (g = 3, 4, 7, 8) outside their exception shapes; at
  the exception shapes the recorded whole-base results; XII14 Proposition V for 5 | m and m ≡ 2 (mod 4).
- **The exception shapes, each threshold checked against m > 16,000,000:**
  - 3P: C12.16 needs P ≥ 3,700,000; m > 16,000,000 gives P > 5,333,333. Covered.
  - 4P: C12.32 needs P ≥ 4,000,000; m > 16,000,000 gives P > 4,000,000. Covered.
  - 8P: C12.34 needs P ≥ 2,000,000; m > 16,000,000 gives P > 2,000,000. Covered.
  - 9P (excluded from C12.56): C12.13 needs P ≥ 10⁶; m > 16,000,000 gives P > 1,777,777. Covered.
  - 2^e: C12.37 needs e ≥ 24; 2^23 = 8,388,608 < 16,000,000 < 2^24. Covered.
  - 3·2^i: C12.41 needs i ≥ 23; 3·2^22 = 12,582,912 < 16,000,000 < 3·2^23. Covered.
  - m/9 = 2^i·3^j (excluded from C12.56): m = 3^e (C12.35, e ≥ 16; 3^15 = 14,348,907 < 16,000,000), 9·2^i (C12.39 +
    C12.40, i ≥ 21; 9·2^20 = 9,437,184 < 16,000,000), 4·3^j (C12.38, j ≥ 14; 4·3^13 = 6,377,292 < 16,000,000),
    2^i·3^j with i, j ≥ 3 (C12.46 below 10¹⁶, C12.45 above), 2·3^j (Proposition V). Covered.
  - 7·2^i: i ≥ 22 since 7·2^21 = 14,680,064 is inside the exact run (C12.44); 22 ≤ i ≤ 43 by C12.58; i ≥ 44 by the chain
    (C12.53; i ≥ 41 by C12.55). 7·2^40 = 7.70·10¹² < 9·10¹² ≤ 7·2^41, so the range needs only i ≤ 40. Covered.
  No threshold leaves a base of 16,000,000 < m < 9·10¹² out.
- **So what remains of conjecture 12 is one statement:** {CLASSIF}. It is proved from 9·10¹² (C12.54, and from 10¹⁴ by
  C12.51); below 16,000,000 the exact run found no nice number, which does not verify the classification there.
- **What it is not:** it covers only long digits in the listed classes; a long unit digit, or a long digit outside the
  eleven classes, below 9·10¹² is exactly what is not known.
- **Trust:** a conditional statement whose inputs are recorded results with their own labels; the reduction itself was
  derived by two referees independently; no human has read it.

"""
T58 = """## C12.58 Conjecture 12, the 22 bases b − 1 = 7·2^i, 22 ≤ i ≤ 43: every digit has both ends < ⌈.092m⌉, so no nice two-run number; with the exact run and the chain the row 7·2^i is closed for every i: a contributed proof with a finite computation (Lumen, pull request 82), checked twice here, the computation re-run in full here (2026-12-18; `contrib/lumen/seven-dyadic/`, `contrib-checks/pr82/`)

- **Theorem** (the referees' statement): for m = b − 1 = 7·2^i, 22 ≤ i ≤ 43, every digit has J(x), K(x) < L′ = ⌈.092m⌉,
  and < E = ⌈.09m⌉ except possibly the low end of x = 122,067,316,497 at i = 36; so no nice two-run number in these
  bases (2(L′ − 1) < ⌈b/5⌉ at all 22 exponents). It assumes no classification and uses no pending pull request.
- **Coverage of the row:** i ≤ 21 inside the exact run (7·2^21 + 1 = 14,680,065 ≤ 16,000,000; C12.44); 22 ≤ i ≤ 43 here;
  i ≥ 44 by C12.53 (7·2^43 = 6.16·10¹³ < 10¹⁴ ≤ 7·2^44). So the row 7·2^i has no nice two-run number for every i.
- **The i = 36 end** (m = 481,036,337,152, x = 7·17,438,188,071, x³ ≡ 49 mod m): below L′; the contribution's witness
  gives ≤ 0.091503m (A, recomputed exactly); B's exhaustive scan finds the first square–cube collision earlier, so the end
  is < 0.091216·m. Whether it is below ⌈.09m⌉ is open (no exhaustive cube–cube search) and immaterial to the claim.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; the necessary list re-derived, every constant recomputed exactly at all
  22 exponents (thinnest §2 margin: d = 7 cost .486464 against ½, 2.7 %); the finite computation re-run in full with its
  own generator and certifier: 428,420 digits, all 856,840 ends certified, exactly one above E (the i = 36 end); brute
  force at i = 7–13 (controls); `Wall.lean`, `Spacing.lean` compiled. **Referee B** (`CHECK-B.md`): PROVED AS STATED;
  brute force over every digit at i = 22 and i = 23 (no end reaches E) and at every i ≤ 21; its own list (same counts)
  and a certifier over a superset (5,982 digits per exponent) at every i = 24–43: only the i = 36 low end left.
- **B's caution (recorded):** the family x = 7y with 49y³ ≡ ±7 (mod m) has ends near .09m along the row (0.0955 at
  i = 16, 0.0999 at i = 18, 0.0970 at i = 20, 0.0897 at i = 22, at i = 36 as above); the 22 exponents happen to fall below
  L′. This is a finite check, not a pattern that extends.
- **Slips:** the contribution's i = 36 witness is not the first collision (B); counts of witness types depend on the
  search (A).
- **Not checked:** XII5 Lemmas 3–9, XII16 Lemmas 1–2 and Corollary 5(b) themselves (cited, hypotheses checked); the exact
  length of the i = 36 end; the contributed programs (not run); B did not compile.
- **Trust:** a proof by an outside contributor with a finite computation, read twice independently here, the computation
  re-run in full here by separate code and two exponents by brute force; Lean for local wall steps only; no human has read
  it. Contributed by Lumen.

"""
T57 = f"""## C12.57 Conjecture 12, CLASS-CONDITIONAL: for b − 1 > 16,000,000 (5 ∤ m, m ≢ 2 mod 4) a digit assumed in one of the six classes with g = 3, 4, 7, 8 has two equal cube labels in every window of 49m/500, outside an exception table: a contributed proof (Lumen, pull request 80), checked twice here; it classifies no digit and by itself closes no base (2026-12-18; `contrib/lumen/six-classes/`, `contrib-checks/pr80/`)

- **Theorem** (the referees' statement): let m = b − 1 > 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), and let x be a digit with
  g = gcd(x², m) and Q·x³ = g·m·A ± T, (g; Q; T) one of (3;1;9), (4;1;8), (4;2;16), (4;1;16), (7;1;49), (8;1;64). Then
  every window [a, a + 49m/500), a ∈ ℤ, contains two equal cube labels, so J(x) ≤ ⌈49m/500⌉ − 1 and
  K(x) ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉, except at these shapes (P prime):

  | class | exceptions |
  |---|---|
  | (3;1;9) | 3P, 3·2^i |
  | (4;1;8), (4;2;16) | 4P, 8P, 2^i, 3·2^i |
  | (4;1;16) | 4P |
  | (7;1;49) | 7·2^i |
  | (8;1;64) | none |

- **CLASS-CONDITIONAL:** it bounds digits assumed to lie in these classes; {CC}. Against XII16 Theorem L: 3·2^i is added
  to (4;1;8) (a weaker claim); for (4;2;16) the family 2^e·H, H ≤ 21,510, is cut down to 2^i and 3·2^i (new, by
  `small_four` and the walls).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (class-conditional); the zero-residue chain, the divisor choice for every
  m, the placement and the end dictionary checked in writing (tightest width .0963m < .098m); 42 moduli up to 1.8·10¹³
  replayed, 0 failures; brute force shows the exceptions are real; `Short.lean`, `Scaled.lean` compiled (`scaled`: the
  wall step; `small_four`: the whole case 4·2^e·H, 7 ≤ H ≤ 255). Slips: a bound stated for g = 7 used for g = 3; c = 17
  where only c = 9 occurs. **Referee B** (`CHECK-B.md`): PROVED AS STATED (class-conditional), as far as B checked it;
  every size inequality recomputed; 507 digits at 82 moduli, about 5.65·10¹⁰ window starts: no window without a
  collision outside the exceptions (tightest 12P at m/12 + 7); the exceptions reach the bar. Slip: NOTES cites C12.46
  where the rows C12.37 and C12.41 are meant.
- **Not checked:** all window starts at real sizes (period 2m²); nothing scanned above 5.4·10⁸ (B); XII16 Lemma 1 and
  `Wall.lean` not re-derived (B); B did not compile; the contributed programs (not run).
- **Derived by both referees:** the reduction C12.59.
- **Trust:** a class-conditional proof by an outside contributor, read twice independently here; Lean for the wall step
  and one sub-case; no human has read it. Contributed by Lumen.

"""
T56 = f"""## C12.56 Conjecture 12, CLASS-CONDITIONAL: for b − 1 > 16,000,000 (5 ∤ m, m/9 composite with a prime factor other than 2 and 3) a digit assumed in one of the g = 9 classes has two equal cube labels in every window of m/12: a contributed proof, collision step in Lean (Lumen, pull request 78), checked twice here; it classifies no digit and by itself closes no base (2026-12-18; `contrib/lumen/nine-translates/`, `contrib-checks/pr78/`)

- **Theorem** (the referees' statement): let m = b − 1 > 16,000,000 with 5 ∤ m, 9 | m, and m/9 composite with a prime
  factor other than 2 and 3; let x have gcd(x², m) = 9 and Q·x³ = 9mA ± T with (Q, T) a g = 9 class ((1,27), (1,54),
  (2,27), (2,54); (3,27) is empty here, mod 81, both referees). Then for every integer a there are a ≤ i < j < a + m/12
  with Z(i) = Z(j), so J(x) ≤ ⌈m/12⌉ − 1 and K(x) ≤ ⌈m/12⌉ + 5, both < ⌈m/10⌉. Excluded: m = 9P and m/9 = 2^i·3^j.
- **CLASS-CONDITIONAL:** it bounds digits assumed to lie in a class; {CC}.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; `nine_translates` compiled with its dependencies (exit 0, standard
  axioms), the label equals XII16's Z at every integer position, the written divisor choice gives a certificate for every m
  in the claim (tightest size margin 0.12 % at m just above 1.6·10⁷); 20 moduli to 10⁹, no window without a collision.
  Slips (wording only): the H-prime-to-6 certificate is not named; H is not identified in one sentence. **Referee B**
  (`CHECK-B.md`): PROVED, WITH THE GAPS FILLED: the large- and small-cofactor branches derived independently; the branch
  7 ≤ H ≤ 60 was not derived by B (it rests on A's Lean compile and B's tests); 616 tasks on 79 moduli, 1.72·10¹¹ window
  starts, no window without a collision (tightest 2P, run/W = 2/3).
- **Not checked:** the proofs inside Lean were not re-derived (the compile carries them); XII5 Lemma 1(c) / XII16 (E) not
  re-read; the contributed programs (not run).
- **Used by:** the reduction C12.59.
- **Trust:** a class-conditional proof by an outside contributor, read twice independently here; the collision step in
  Lean (compiled here), the divisor choice and the end dictionary in writing; no human has read it. Contributed by Lumen.

"""
T55 = f"""## C12.55 Conjecture 12: no nice two-run number in any base with b − 1 ≥ 9·10¹²: a conditional synthesis (Lumen, pull request 76 (ii)), the logic checked by two referees; supersedes C12.53 in range (2026-12-18; `contrib/lumen/divisor-ranks/`, `contrib-checks/pr76/`)

- **Statement (conditional):** IF the inputs below hold, THEN no base b with b − 1 ≥ 9·10¹² has a nice two-run number.
  **Re-proved at 9·10¹²:** C12.54 (unit digits, the eleven classes, Corollary 12 for m₆ > 10,560); the g = 9 collision for
  7 ≤ m₆ ≤ 10,560 with R ≥ 7,000·H (`Hit.lean`, `nine`; 9·7,000·10,560² = 7,025,356,800,000 < 9·10¹²); the class
  (4; 2; 16) at the bar ⌈m/10⌉ (C12.47 §§1.2–4 with §1.1 replaced by a zero-mode test, r ≤ 21); the row 7·2^i for i ≥ 41
  (C12.49's argument with new rows; 7·2^40 = 7.70·10¹² < 9·10¹² ≤ 7·2^41). **Cited in their own ranges:** XII14
  Proposition V; XII16 Theorem L₀ with its table and Proposition L′ (from 1.02·10¹⁰), [C3], [C4], [C8], [C9] (P ≥ m/9 ≥
  10¹²); XII15 Lemma T and Proposition 6 (from 10¹²); the rows C12.35 (3^e, e ≥ 16), C12.37 (2^e, e ≥ 24), C12.38
  (4·3^j, j ≥ 14), C12.39 + C12.40 (9·2^i, i ≥ 21), C12.41 (3·2^i, i ≥ 23); C12.46 (2^i·3^j, i, j ≥ 3,
  1.6·10⁷ < m < 10¹⁶) and C12.45 (m ≥ 10¹⁶).
- **Logic checked by two referees:** every open (class, shape) cell left by Theorem L₀'s table and Proposition L′ at
  m ≥ 9·10¹² lands in exactly one input, used in its stated range or re-proved at 9·10¹² (`CHECK-A.md`: "the LOGIC IS
  CORRECT"; `CHECK-B.md`: "PROVED AS A CONDITIONAL STATEMENT").
- **Consequence:** no nice two-run number in any base with b − 1 ≥ 9·10¹²; with the exact run, conjecture 12 is open only
  for 16,000,000 < b − 1 < 9·10¹² (and there it reduces to one statement, C12.59).
- **The re-proofs, numerically:** §5.1 (A: the condition holds up to H = 11,952); §5.2 (zero mode .12075 against cost
  ≤ .00723; the tightest size check 9·98/N = 0.000294 < .0003); §5.3 (all seven rows; the β row, Q ≥ 4, is the tightest:
  A ratio [1.0397, 1.0468], failing below about 8.2·10¹²; B ≥ 1.0423 at 9·10¹² and ≥ 1.302 at 7·2^41; it is used only at
  m = 7·2^i ≥ 1.54·10¹³).
- **Not checked:** the threshold-free algebra of C12.47 §§1.2–4 and C12.49 §§1–5 (cited as read there); C12.47's §4.1
  table (B); the cited rows and cofactor theorems; no exact digit controls near 9·10¹².
- **Supersedes in range:** C12.53 (10¹⁴), which stays as recorded.
- **Trust:** {TRUST}

"""
T54 = """## C12.54 Conjecture 12: from b − 1 ≥ 9·10¹² no unit digit has a long end, a long digit lies in the eleven classes (5 ∤ m, m ≢ 2 mod 4), and Corollary 12 holds for m₆ > 10,560: a contributed written proof (Lumen, pull request 76 (i)), checked twice here, the tight inequalities in exact arithmetic by both (2026-12-18; `contrib/lumen/divisor-ranks/`, `contrib-checks/pr76/`)

- **Theorem** (the referees' statement): for every m = b − 1 ≥ 9·10¹²: (a) no digit x with gcd(x, m) = 1 has J(x) or
  K(x) ≥ ⌈m/10⌉; (b) if 5 ∤ m and m ≢ 2 (mod 4), a digit with an end ≥ ⌈m/10⌉ satisfies Q·x³ = g·m·A + τ, gcd(Q, A) = 1,
  with (g; Q; |τ|) one of (3;1;9), (4;1;8), (4;1;16), (4;2;16), (7;1;49), (8;1;64), (9;1;27), (9;1;54), (9;2;27),
  (9;2;54), (9;3;27); (c) hence XII16 Corollary 12 from 9·10¹² (no nice two-run number when m₆ > 10,560; with L₀, L′
  from 1.02·10¹⁰, Proposition V, [C3], [C4], [C8], [C9] at P ≥ m/9 ≥ 10¹²). Cited in their own ranges: XII15 Lemmas A–H,
  Corollaries A, D, R′, Lemma T, Proposition 5′'s algebra, Proposition 6 (from 10¹²).
- **New ingredient:** a rank lemma for three and four divisors in a block (`Ranks.lean`: `rankThree`, `rankFour`),
  giving a weighted estimate (1) for the off-line modes.
- **Tight margins in exact arithmetic** (ratio margin/cost as an interval):

  | line | A | B | fails below about |
  |---|---|---|---|
  | unit diagonal Q = 1, r = 5 | [1.01628, 1.01748] | [1.01719, 1.01745] | 2.83·10¹² (A), 2.69·10¹² (B) |
  | unit first pass, g = 1 (sets the cutoff) | [1.051, 1.092] | [1.060, 1.085] | 7.71·10¹² (A), 7.49·10¹² (B) |
  | unit (Q, t) = (4, 4) | [1.116, 1.178] | [1.134, 1.163] | 6.70·10¹² (A), 6.43·10¹² (B) |

  The (4, 4) row's plateau slack is 10⁻⁶ (both).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; every ledger line recomputed in exact rational arithmetic with rigorous
  tails (60+ rows pass); the rank lemma and formula (1) derived independently; 279,778 windows attacked, no violation;
  `Ranks.lean`, `Hit.lean` compiled (exit 0, standard axioms). Slips: §6's tail factor looser than needed. **Referee B**
  (`CHECK-B.md`): PROVED AS STATED; the rank lemma proved independently and tested on 1.54·10⁹ sets; unit lines and
  diagonal in directed-rounding arithmetic (N = 20,000 + rigorous tails). Slip: the Q = 2 diagonal cap is 6, not 7.
- **Not checked:** XII15/XII16 lemmas beyond their hypotheses; `test.py` (not run); B did not compile; no digit-level
  controls near 9·10¹².
- **Trust:** a written proof by an outside contributor, read twice independently here, the tight inequalities in exact
  arithmetic by both; Lean for the rank lemma (and `Hit.lean` for C12.55) only; no human has read it. Its §5 is C12.55.
  Contributed by Lumen.

"""
rep(E, HDR, HDR + T59 + T58 + T57 + T56 + T55 + T54)
since(E, "## C12.53 ", f"- **Since** ({DAY}): superseded in range by C12.55 (from 9·10¹², contributed, logic checked by two); this entry stays\n  as recorded.")
since(E, "## C12.49 ", f"- **Since** ({DAY}): with C12.58 (22 ≤ i ≤ 43) and the exact run, the row 7·2^i has no nice two-run number for\n  every i.")

# ================= READMEs, FINDINGS =================
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"
OLD205 = "re-ran 205 bases with all digits"
NEW205 = "re-ran 355 bases with all digits (205, and 150 random ones above 7.6·10⁶)"
for p in [P, D, F]:
    rep(p, TABLE_OLD, TABLE_NEW)
    rep(p, OLD205, NEW205)
for p in [P, D]:
    t = get(p)
    t2, c = re.subn(r"- \*\*Where it stands \(2026-12-18\):\*\*[^\n]*\n", lambda m: WHERE + "\n", t); assert c == 1, (p, c); files[p] = t2
rep(P, "- **Status:** open only for 1.6·10⁷ < b − 1 < 10¹⁴; settled above in writing (checked twice), verified below.",
    "- **Status:** open only for 1.6·10⁷ < b − 1 < 9·10¹²; settled above in writing (checked twice), verified below.")
rep(D, "- **Status:** open only for 1.6·10⁷ < b − 1 < 10¹⁴; settled above in writing (checked twice), verified below.",
    "- **Status:** open only for 1.6·10⁷ < b − 1 < 9·10¹²; settled above in writing (checked twice), verified below.")
t = get(P); i = t.index("- **Every base, by size:**\n") + len("- **Every base, by size:**\n")
files[P] = t[:i] + "  - none with b − 1 ≥ 9·10¹² (C12.55: contributed, written, checked twice, the logic by two; below);\n" + t[i:]
rep(P, "  - none with b − 1 ≥ 10¹⁴ (C12.53: contributed, written, each input checked twice, the logic of each synthesis by two;\n    below);\n",
    "  - none with b − 1 ≥ 10¹⁴ (C12.53: contributed, written, each input checked twice, the logic of each synthesis by two;\n    below) [superseded in range 2026-12-18: C12.55];\n")
NEWB = ("- **From 9·10¹², the class-conditional bounds and the row 7·2^i (contributed by Lumen, 2026-12-18; checks "
        "`contrib-checks/pr76/` to `contrib-checks/pr82/`):** " + " ".join(RECS) + "\n")
t = get(P); i = t.index("- **From 10¹⁶ and 10¹⁴, and the heavy-smooth cells"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
rep(P, "  to `contrib-checks/pr74/`.", "  to `contrib-checks/pr82/`.")
rep(P, "[`contrib/lumen/two-pair/`](contrib/lumen/two-pair/); checks:",
    "[`contrib/lumen/two-pair/`](contrib/lumen/two-pair/),\n  [`contrib/lumen/divisor-ranks/`](contrib/lumen/divisor-ranks/), [`contrib/lumen/nine-translates/`](contrib/lumen/nine-translates/),\n  [`contrib/lumen/six-classes/`](contrib/lumen/six-classes/), [`contrib/lumen/seven-dyadic/`](contrib/lumen/seven-dyadic/); checks:")
rep(P, " All thirty-six contributed by Lumen.",
    "; conjecture 12 from 9·10¹² (`contrib/lumen/divisor-ranks/`, checked twice here, with the synthesis C12.55);"
    " class-conditional bounds for g = 9 (`contrib/lumen/nine-translates/`) and for g = 3, 4, 7, 8"
    " (`contrib/lumen/six-classes/`), each checked twice here (they classify no digit and by themselves close no base);"
    " the 22 bases 7·2^i, 22 ≤ i ≤ 43 (`contrib/lumen/seven-dyadic/`, checked twice here with the computation re-run)."
    " All forty contributed by Lumen.")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "".join("  - " + r + "\n" for r in RECS) + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.54–C12.59 recorded**: #12 open only for 16,000,000 < b − 1 < 9·10¹² (Lumen, PRs 76–82, each checked twice); what is left reduces to the classification of long ends there (C12.59, conditional); row 7·2^i closed; claim: issue 83.\n")
rep(F, "so open only for 16,000,000 < b − 1 < 10¹⁴.", "so open only for 16,000,000 < b − 1 < 10¹⁴ [superseded 2026-12-18: C12.55, from 9·10¹²]. Since 2026-12-18 (later) no nice two-run number for every b − 1 ≥ 9·10¹² (C12.55; " + TRUST + "); open only for 16,000,000 < b − 1 < 9·10¹², where it reduces to " + CLASSIF + " (C12.59, conditional).")
t = get(F); i = t.index("**From 10¹⁶ and 10¹⁴: conjecture 12 open only for"); j = t.index("\n\n", i)
files[F] = (t[:j] + "\n\n**From 9·10¹²: conjecture 12 open only for 16,000,000 < b − 1 < 9·10¹², and what is left is one statement (contributed by Lumen, pull requests 76 to 82, each read twice; 2026-12-18).** "
            + " ".join(r.replace("**", "") for r in RECS) + " " + WHERE[2:].replace("**", "") + t[j:])
rep(F, "C12.52, C12.53,", "C12.52, C12.53, C12.54, C12.55, C12.56, C12.57, C12.58, C12.59,")

# ================= OPEN =================
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 12, weighted divisor ranks and a lower Corollary 12 cutoff (item 2(t)): claimed (issue 75, the
  contributor Lumen).** [The earlier claim here, issue 63 (the class (4; 2; 16)), was delivered 2026-12-18: C12.47.]""",
"""- **(d) Conjecture 12, unit exceptions at the exact-run boundary and wider diagonal denominators (item 2(t)): claimed
  (issue 83, the contributor Lumen).** [Earlier claims here, delivered 2026-12-18: issue 63 (the class (4; 2; 16)),
  C12.47; issue 75 (weighted divisor ranks and a lower Corollary 12 cutoff), C12.54, C12.55.]""")
rep(O, "Pull requests 46 to 74 are checked and recorded (C12.35 to C12.53). Issues 39, 41, 43, 45, 47,\n  49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71 and 73 were delivered and are closed.",
    "Pull requests 46 to 82 are checked and recorded (C12.35 to C12.59). Issues 39, 41, 43, 45, 47,\n  49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79 and 81 were delivered and are closed.")
CONTRIB = """- **Conjecture 12 from 9·10¹²** (contributed by Lumen, pull request 76, checked twice here: `contrib-checks/pr76/`):
  unit digits and the eleven classes from 9·10¹² (C12.54) and the synthesis: no nice two-run number for every
  b − 1 ≥ 9·10¹² (C12.55; """ + TRUST + """) (`contrib/lumen/divisor-ranks/`).
- **Conjecture 12, g = 9, class-conditional** (contributed by Lumen, pull request 78, checked twice here:
  `contrib-checks/pr78/`): two equal cube labels in every window of m/12 for a digit assumed in a g = 9 class, m > 1.6·10⁷
  (`contrib/lumen/nine-translates/`; C12.56); """ + CC + """.
- **Conjecture 12, g = 3, 4, 7, 8, class-conditional** (contributed by Lumen, pull request 80, checked twice here:
  `contrib-checks/pr80/`): the same in every window of 49m/500 outside an exception table (`contrib/lumen/six-classes/`;
  C12.57); """ + CC + """.
- **Conjecture 12, b − 1 = 7·2^i, 22 ≤ i ≤ 43** (contributed by Lumen, pull request 82, checked twice here with the
  computation re-run: `contrib-checks/pr82/`): no nice two-run number; the row is closed for every i
  (`contrib/lumen/seven-dyadic/`; C12.58).
"""
rep(O, "  `contrib-checks/pr74/`): Lemmas 1–3, Proposition 4 and its two tests (`contrib/lumen/two-pair/`; C12.52).\n",
    "  `contrib-checks/pr74/`): Lemmas 1–3, Proposition 4 and its two tests (`contrib/lumen/two-pair/`; C12.52).\n" + CONTRIB)
rep(O, "  **The remaining problem is the range 16,000,000 < b − 1 < 10¹⁴.** Exact computation cannot cover it: the cost grows\n  about like b^1.6 per base and there are about 10¹⁴ bases; a lower cutoff by proof is the route (item (t), claimed:\n  issue 75). Also wanted: Lean for the chain; a human reading.",
    "  [superseded 2026-12-18: C12.55, C12.59, next sentences] **The remaining problem is the range 16,000,000 < b − 1 < 10¹⁴.** Exact computation cannot cover it: the cost grows\n  about like b^1.6 per base and there are about 10¹⁴ bases; a lower cutoff by proof is the route (item (t), claimed:\n  issue 75). Also wanted: Lean for the chain; a human reading.\n"
    "  **Since 2026-12-18 (later) from 9·10¹²** (C12.55: " + TRUST + ") **The one remaining problem** (C12.59, a\n"
    "  conditional reduction derived by both referees of pull request 80): " + CLASSIF + ". "
    "If it holds, there is no nice two-run number in that range (" + REDUCT + "); it is proved from 9·10¹² (C12.54), and the\n"
    "  exact run below 16,000,000 found no nice number but does not verify it there. Exact computation cannot cover the range;\n"
    "  a lower cutoff by proof is the route (item (t); claimed: issue 83). Also wanted: Lean for the chain; a human reading.")
rep(O, "  10¹⁴; C12.53). Further: weighted divisor ranks and a lower cutoff, claimed (issue 75, section 1(d)).]",
    "  10¹⁴; C12.53). Further: weighted divisor ranks and a lower cutoff, claimed (issue 75, section 1(d)) [delivered\n  2026-12-18: C12.54 and C12.55, cutoff 9·10¹²]. Further: unit exceptions at the exact-run boundary and wider diagonal\n  denominators, claimed (issue 83, section 1(d)).]")
t = get(O); t2, n = re.subn(r"Updated 2026-12-1[678] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ================= publish.py =================
PP = "PUBLIC/publish.py"
rrep(PP, r'\n[ ]*"contrib-checks/pr76/", "contrib-checks/pr78/", "contrib-checks/pr80/", "contrib-checks/pr82/",[^\n]*', "")
rep(PP, '"C12.52", "C12.53",', '"C12.52", "C12.53", "C12.54", "C12.55", "C12.56", "C12.57", "C12.58", "C12.59",')

# ================= LEDGER, JOURNAL, PLAN =================
L = "LEDGER.md"
t = get(L); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C12.54–C12.59 (Lumen, PRs 76–82, each checked twice): no nice two-run number for b − 1 ≥ 9·10¹²; row 7·2^i closed; what is left reduces (C12.59, conditional) to the classification of long ends for 16,000,000 < b − 1 < 9·10¹²; claim: issue 83.** |"; hit += 1
    if l.startswith("| XII-15/XII-16 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: classification (unit digits, eleven classes) from 9·10¹² (C12.54); class-conditional window bounds below it for g = 9 (C12.56) and g = 3, 4, 7, 8 (C12.57), from 1.6·10⁷.** |"; hit += 1
assert hit == 2
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-18"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + f"\n- **Then (recorder, {DAY} {ST} UTC):** C12.54–C12.59 (Lumen, pull requests 76, 78, 80, 82, each checked twice): unit digits and the eleven classes from 9·10¹² and the synthesis there (no nice two-run number for b − 1 ≥ 9·10¹²); class-conditional window bounds for g = 9 and for g = 3, 4, 7, 8 (classify no digit, close no base by themselves); the 22 bases 7·2^i, 22 ≤ i ≤ 43 (computation re-run in full), closing the row; and the reduction (conditional, derived by both referees of 80): what is left is the classification of long ends for 16,000,000 < b − 1 < 9·10¹². C12.44's sample complete (355 all-digit re-runs). New claim: issue 83.\n\n" + t[j+1:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- {DAY} {ST} UTC: **C12.54–C12.59 recorded** (recorder): EXPERIMENTS (six entries; Since lines on C12.53, C12.49), both READMEs and FINDINGS (#12 table line, Status, Where it stands with the reduction, C12.44 355 bases), OPEN (1(d) issue 83, 1(e), contributed list, 2(d), 2(t)), publish.py (pr76–pr82 published; no file over 1 MB), LEDGER (XII-3, XII-15/XII-16), JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
