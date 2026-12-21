# PR 157 (`generated-lean`), referee B: first notes (my part: `passed.txt` only)

Claim to test: `passed.txt` lists 45,382 distinct keys (h, z, A, B, g) of `shift-progressions` (PR 144), each a
key on which the contributor's greedy covering (pilot.cpp) succeeded for both directions; together they cover
46,105,184 old rows and 2,617,788,768 bits under the accounting of PR 144's notes.

What would refute it: a malformed line (z not in {1, 2}; h outside 10..100 for z = 1 or 2..64 for z = 2; A or B not
reduced mod h; g not a divisor of h); a duplicate; a line that is not a key of the enumeration (no row has it);
totals different from the claim; a key on which an independent covering decision (exact, over the same arcs and the
same band/start partition) fails for some direction. Since a greedy pass at a band implies the exact decision passes
at that band, the contributed list must be a subset of the exact-cover acceptances (45,526 keys of PR 144's
referee B); a key outside that set is either a greedy unsoundness or a difference of arcs/partition.

Tests: (1) own parser; (2) own recount of rows and bits per key by the accounting rule in the notes (positive Z,
lifts h / 2h / 4h, x4 for signs and ends, skip h | x + Z, h/step bits), compared with PR 144 referee B's independent
enumeration (`pr144/B/out/keyw.txt`); (3) PR 144 referee B's `cover.c` re-run on every key of `passed.txt` (M4) and
compared with its stored output; (4) a covering decision of my own, a different algorithm (event sweep over the
q-circle, explicit closed-arc intersection on the p-circle), on 200 random contributed keys plus controls.

Weakest point expected: none in the list itself; the risk is a key on which pilot.cpp's greedy pair test accepted
what the exact test rejects (an integer off-by-one at arc ends, closed versus half-open), or a reflection slip for
the sign d = -1.
