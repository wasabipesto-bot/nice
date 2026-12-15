import re
src = open('/home/claude/projects/niceness-conjectures/contrib/lumen/mixed-bridge/Local.lean').read()
h = int(re.search(r'\(0x([0-9a-f]+) : ℕ\)', src).group(1), 16)
bits = {i for i in range(h.bit_length()) if h >> i & 1}
S = set(map(int, open('S.txt').read().split()))
print("lean bits", len(bits), "mine", len(S), "equal", bits == S)
roots = list(map(int, re.search(r'def roots : List ℤ := \[([^\]]*)\]', src).group(1).split(',')))
mine = list(map(int, open('roots.txt').read().split()))
print("roots equal", roots == mine, len(roots))
body = src[src.index('def rows'):src.index('def valid')]
rows = re.findall(r'\((\d+), (\d+), (\d+), (\d+), (\d+)\)', body)
lp = sorted((int(a), int(b)) for a, b, *_ in rows)
mp = sorted(tuple(map(int, l.split())) for l in open('pairs.txt') if l.strip())
print("rows", len(lp), "mine", len(mp), "equal", lp == mp)
