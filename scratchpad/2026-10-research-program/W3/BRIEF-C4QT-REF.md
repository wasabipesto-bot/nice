# Brief for the referee of `W3/C4-QT.md` (conjecture 4: congruence rectangles, Theorems C, R, T′, Corollary P″, Part 2)

Written by the director, 2026-12-24. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
ivory. You are the second referee of this line (your report `W3/C4-QCE-REFEREE-2.md` found the hole this report
is about). You did not write `W3/C4-QT.md` and have no stake in its being right. You work alone; no subagents.
**Your report: `W3/C4-QT-REFEREE.md`; your files: `W3/c4qt-ref/`** (names fixed). You edit nothing else.

## What is claimed (the author's hand-back; the report is the authority)

- **Theorem C** [P]: for every prime p | b, the congruence (C) (b^s·x + y)³ ≡ y³ (mod b^(L+s)) holds at p EXACTLY
  when either (S1)–(S3) hold at p (with the factor 3 at p = 3) or a new condition (L)_p holds, never both; (L)_p
  needs e = 1, p ≡ 1 (mod 3), and with a = v_p(b): 3·v_p(x) < a, v_p(y) = a·s + v_p(x), and n/y after removing
  the common power of p a nontrivial cube root of unity mod p^(a − 3v_p(x)).
- **Theorem R** [P]: at each prime a congruence rectangle is either separated or of the kind (R-L) (one fixed
  suffix valuation; prefix valuations ξ₀ or at least a − 2ξ₀; unit parts in at most 2 classes per side;
  (prefix classes + 1)·(suffix classes) ≤ 4).
- **Theorem T′** [P]: for every b ≥ 7, every nonempty X of valid prefixes and every Y containing a nonzero suffix
  with (C) on X × Y: |X|·|Y| ≤ 4·3^(2/3)·κ·b^(s + e/3) < 18.72·b^(s + e/3), κ = 27/(7·13·19)^(1/3); with no (L)_p
  pair the constant is 4·3^(2/3). Excluding Y = {0} is necessary (b = 2¹⁸).
- **Corollary P″** [P]: Theorem P's reduction holds on every congruence rectangle.
- **Part 2** [P]: Lemma W0 ((W) as an interval condition); W1 (y = 0 never gives (W) without (C)); W2 (an
  explicit family X_W × {0, 1} with (W) everywhere and (C) failing on each (x, 1)); W3 (in such a pair,
  gcd(T, b^(2s+e)) < b^(s+e)).
- [C]: Theorem C against the definition on every pair for b ≤ 26; Theorem R on 298,048 local maximal rectangles;
  the largest rectangles for every b ≤ 300 (computed THROUGH Theorem C; definition-only at b ≤ 26 and at the
  witnesses of b = 35 and 42); largest ratio with both sides ≥ 2: 0.9967; rectangles outside every separated
  family first at b = 35, at 54 bases, largest ratio 0.148. [J]: the author expects (T′_W) to hold.

## What you do (the slow reading: take the time each proof needs; no deadline)

1. **Every [P] statement, step by step,** with your own verdict: "proved as stated", "proved after the repair I
   give", or "not proved" with the exact line and the smallest counterexample. Attend to:
   - Theorem C in BOTH directions and at every case: p = 2; p = 3 with v_3(b) = 1 and ≥ 2; p ≡ 1 and p ≡ 2
     (mod 3); a = v_p(b) = 1, 2, 3, 4 (the condition 3·v_p(x) < a first bites at a ≥ 4, and ξ₀ > 0 needs a ≥ 4:
     are such bases tested at all?); e = 0; x or y divisible by high powers of p; y = 0; "never both".
   - Theorem R: the step from pairs to rectangles. Can one rectangle hold some pairs by (S1)–(S3) and others by
     (L)_p at the same prime? Different primes of b in different kinds at once? Is "(prefix classes + 1)·(suffix
     classes) ≤ 4" proved or only observed?
   - Theorem T′: where κ comes from (why only 7, 13, 19; the product over the primes p ≡ 1 mod 3 of b must be
     bounded independently of their number: check the inequality prime by prime, and for b with many such
     primes); the hypothesis is weaker than "both sides ≥ 2" (Proposition T excluded one-entry sides): test
     |X| = 1 with Y as large as (C) allows, and |Y| = 1 nonzero with X as large as possible; b ≥ 7 (what fails
     below?); every rounding in the passage from moduli to counts.
   - Corollary P″: does Theorem P's proof use anything of a separated family beyond the window equality?
   - W2: verify the family from the pinned definition at the smallest bases; W3's proof.
2. **Your own programs, from the pinned definitions and not from the author's code:** (a) Theorem C against the
   definition, exhaustively, at pinned parameters for small b AND at virtual parameters (small s, e, L chosen by
   you) for bases with a ≥ 2 and a ≥ 4 at a prime p ≡ 1 (mod 3) (for instance 7²·k, 7⁴·k), p = 3 with a ≥ 2, and
   a base with two primes ≡ 1 (mod 3) (7·13); (b) the largest congruence rectangles by definition alone at bases
   of your choice including 35 or 42, against the author's table; (c) T′ at one-entry sides; (d) one mutation
   test per statement that must fail (Theorem C without the valuation condition of (L)_p; T′ with the constant
   of Proposition T at a base where (L)_p pairs exist, if the author says it is exceeded; R with 3 classes).
3. Say what the public record may state: for each theorem, the sentence you would sign.
4. Not your task: proving (T′_W); the [J] parts beyond their labelling.

## Rules (binding)

As in `W3/BRIEF-C4Q-REF2.md`, section "Rules", word for word, with your M4 folder `~/claude/w3-c4qt-ref/` and at
most TWO processes of yours there. In short: `TOOLS/IVORY-RULES.md`; ivory for reading and writing only; nothing
under `/tmp` or `/dev/shm`, drafts included; every tool call under ten minutes with an explicit timeout; no
sleep, wait loop or polling; long jobs detached with a marker; kill only PIDs you recorded, never `pkill` or
`pgrep -f`; clock times only from `date -u` in the same call; no AI model name in any file; "the M4" in files,
never its login or a home path; nothing pushed, posted or sent; Python on ivory with `-I` (and
`PYTHONDONTWRITEBYTECODE=1`, so that no cache folder is written).

## Hand back

One message, full sentences, under 400 words: the verdict table first (statement, verdict, one line), then
defects by number with the repair or the smallest counterexample, your tests (what, exhaustive or not, ranges,
the mutation tests), the sentences the record may state, what you did not cover, your slips, what still runs.
