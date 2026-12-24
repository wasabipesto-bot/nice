# Generate the Lean list `endsSmall` from referee C's ends_small.out (rows "m x J K").
# Run on eventeo:  python3 -I gen_ends_small.py ends_small.out > ends_small.lean.txt
import sys
rows = []
for line in open(sys.argv[1]):
    f = line.split()
    if not f:
        continue
    assert len(f) == 4, line
    rows.append(tuple(int(t) for t in f))
print("/-- the rows of `ends_small.out` (m, x, J, K), %d rows -/" % len(rows))
print("def endsSmall : List (ℕ × ℕ × ℕ × ℕ) := [")
for i in range(0, len(rows), 8):
    chunk = rows[i:i + 8]
    sep = "," if i + 8 < len(rows) else ""
    print("  " + ", ".join("(%d,%d,%d,%d)" % r for r in chunk) + sep)
print("]")
