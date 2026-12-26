# ours (N5 audit): normalise a `diff -ruN` output for comparison: the new-side prefix becomes NEW/, the old-side
# prefix OLD/, and timestamps on ---/+++ lines are dropped. Prints sha256, file count, +/- line counts.
import hashlib, re, sys
old, new = sys.argv[2], sys.argv[3]
out = []
nf = plus = minus = 0
for line in open(sys.argv[1], encoding='utf-8', errors='surrogateescape'):
    if line.startswith('diff '):
        nf += 1
        line = line.replace(old + '/', 'OLD/').replace(new + '/', 'NEW/')
    elif line.startswith('--- ') or line.startswith('+++ '):
        line = re.sub(r'\t.*$', '', line.rstrip('\n')) + '\n'
        line = line.replace(old + '/', 'OLD/').replace(new + '/', 'NEW/')
    elif line.startswith('+'):
        plus += 1
    elif line.startswith('-'):
        minus += 1
    out.append(line)
h = hashlib.sha256(''.join(out).encode('utf-8', 'surrogateescape')).hexdigest()
print(f"files {nf} added_lines {plus} removed_lines {minus} lines {len(out)} normalised_sha256 {h}")
