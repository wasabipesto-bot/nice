# Brief for leg 17 of the line `W3/C4-M*.md` (conjecture 4, e = 1, COMPOSITE bases: the two-column bound at every base; the inverse statement for bases with two prime factors; the size bound there for long blocks; what is true with three prime factors)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 16 is refereed (every statement proved), independently audited (PROVED, no repair) and public as entry
C4.19. Read first: `W3/C4-M16-REFEREE.md` §6 (its opinion: composite bases next; its short argument that Lemma G
is multiplicative; what breaks is the inverse statement) and §4 (what is missing: every composite base with
e = 1; most pinned bases are composite).

**Your report for this leg: `W3/C4-M17.md`; your files: `W3/c4m17/`** (names fixed). Rules, M4 folder and hand-back
as in `W3/BRIEF-C4M16.md` (at most two processes of yours on the M4, the busy count read first in a call of its
own and no start at five or more; PIDs of the programs themselves recorded at the start; runs detached with a
marker and a due time; one look when due and NOT before; no waiting call, and no passing of time with clock
readings or idle commands: if a run is not due, write, or hand back with the marker and the due time;
nothing computed on ivory; nothing under `/tmp` or `/dev/shm` on ivory, drafts included; every tool call under
ten minutes with an explicit timeout; times only from `date -u` in the same call; `bc` only with its input
from a file or the command line).

## The aim

**The size bound |X||Y| ≤ K·b^(s+1/3) (rectangles with at least two columns, K absolute or depending only on
the number of prime factors of b) at COMPOSITE bases with e = 1 for long blocks**, as far as it can be
proved: first for bases with exactly two distinct prime factors; and an exact account of what happens with
three or more. Everything below is a sketch (the referee's and mine); nothing is checked. Verify, correct,
or discard with the reason.

## The sketch

1. **Theorem S2″: the two-column bound at every base.** Steps 1 to 3 of Theorem S2′ hold at every base (your
   own remark). Step 4 needs Σ_{h≤H} √(g′_h·gcd(h, q)) for a general q | bB: √gcd(h, q) = Σ_{d | gcd(h, q)} g(d) with
   g multiplicative, g(p^j) = p^(j/2) − p^((j−1)/2) ≥ 0, so Σ_{h≤H} √gcd(h, q) ≤ H·Π_{p | q}(1 + p^(−1/2)) =: γ_q·H; the
   factor g′ = gcd(2, q′) as at p = 2. So |X| ≤ C_a·γ_b·N_x/√q + C_b·√(bB) + C_c·b at every base, with
   q = bB/gcd(3δ, bB). State it with explicit constants (γ_b and the even case; 3 | b).
2. **What a large X forces.** As in Proposition I′: |X| ≥ m₀″ gives q ≤ c·(N_x/|X|)², i.e.
   **gcd(3δ, bB) ≥ G := bB·|X|²/(c·N_x²) for EVERY difference δ of two columns of Y.**
3. **From pairs to one class, for two prime factors (my lemma; check it).** For a prime p | b let m_p be the
   least value of v_p(y − y′) over all pairs of Y (capped at the exponent of p in bB). The pairs with
   v_p = m_p are exactly the pairs across the classes of Y modulo p^(m_p + 1): a complete multipartite graph
   with at least two parts. **Two complete multipartite graphs on the same vertex set, each with at least
   two parts, share an edge** (if u, v lie in different parts of the first and the graphs share no edge,
   u, v lie in one part of the second, and then every w does, a contradiction). So if b has exactly two
   distinct prime factors p, r, some pair has v_p = m_p and v_r = m_r at once, hence p^(m_p)·r^(m_r) ≥ G′ (G up to
   the factor 3 and the caps): **all columns of Y lie in one class modulo M := p^(m_p)·r^(m_r), a divisor of a
   power of b, with M ≥ G′.** For three prime factors the graph lemma fails (the three perfect matchings of
   K₄ are three equivalence relations with two classes each that cover every pair), so one class is not
   forced: find out whether such column sets occur in real (W\*) rectangles, and what structure is forced
   (a union of how many classes modulo which moduli).
4. **The rest of the chain with a general modulus.** Corollary PC′ (leg 15) is stated for a coset y₀ + p^μ·ℤ;
   its proof is Lemma PC0 after y = y₀ + p^μ·z and should hold verbatim for y₀ + M·ℤ, any M ≥ 1. Theorem L
   (leg 14) uses Lemma X3 for columns in one class modulo p^μ: check what it needs of the modulus (does a
   divisor M of a power of b, not a prime power, change the lattice count?). Then Theorem MR″ and
   Theorem M″ for bases with two prime factors: the threshold B ≥ B\*(b) by proof, and which pinned bases
   with e = 1 and two prime factors it covers (for all b from some b₀ on, by proof, if the pinned block
   length allows; the list up to 3000 by program).
5. **Prime powers** (b = p^a, a ≥ 2: 4, 8, 9, 16, 25, 27, …): one prime factor, so step 3 is trivial; check
   that the chain of leg 16 goes through with b in place of p (where did legs 11, 14, 15, 16 use that the
   base itself is prime, not only that q is a prime power?).

## What I ask

1. **[P] Theorem S2″** with explicit constants at every base. **[C]** tested at every column pair of
   composite sets (6, 10, 12, 14, 15, 18, 20, 21, 30 at s = 1, 2 or 3 as size allows; the t = 3 family of leg 10
   as a test case), with a mutant.
2. **[P] The inverse statement for two prime factors** (steps 2 and 3), every constant; the graph lemma
   proved; the caps handled (v_p beyond the exponent of p in bB; the factor 3 when 3 | b or not). **[C]** at
   composite sets with two prime factors: for every closed rectangle with |X| above the threshold (if any
   is in reach; say plainly if none is), the modulus M and the claim.
3. **[P]/[C] Three prime factors:** either a proof of a structure statement, or an example (b = 30 or 42,
   small s) of a (W\*) rectangle whose columns are not in one class modulo a large M although every pair
   has a large gcd; or the plain statement that neither is in reach, with what you tried.
4. **[P] Step 4 and step 5** as far as they go: Theorem M″ for bases with at most two distinct prime factors
   (the constant K and the threshold explicit; no claim beyond what is proved), the pinned list. If only
   part of the chain is done in this leg, hand back the part with its tests and say what remains.
5. **What the record may state and must not state**, in your words, for the referee to check.

Start any run early and write while it runs.

## Standards

As in `W3/BRIEF-C4M16.md`. Label [P], [C], [J] strictly; test with the constants you prove; round every constant
in the SAFE direction and say which way; every mutant strong enough to fail somewhere, or the plain statement
that none is in reach. A claimed proof goes to the referee and to an independent audit before it is recorded.
Do not claim anything about conjecture 4 itself. No model names, login names or home paths in the report or
the files. **A failure of a proved statement on exact data (also of an earlier leg's statement at a
composite base): report it first.**
