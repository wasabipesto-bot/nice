import sys
sys.set_int_max_str_digits(100000)
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/C6M')
import c6m_lib
def digits(x, b):
    out = []
    while x: out.append(x % b); x //= b
    return out
e = {3: 20, 5: 2162580180,
     6: 13 * ((64**13 - 1) // 63) + 19,
     7: 7 * ((128**26 - 1) // 127) - 100,
     13: 425491602 * 8192**1636 + (8192**1636 - 1) // 8191 + 24794972}
assert (64**13-1) % 63 == 0 and (128**26-1) % 127 == 0 and (8192**1636-1) % 8191 == 0
assert 7 * ((128**26 - 1) // 127) >= 100
assert e[13] == c6m_lib.root(c6m_lib.params(13))
assert e[6] == 62365220853135632028512 and e[7] == 337873032631849512079005643781170528671847995442053923
for k, n in e.items():
    b = 2**k; s, c = digits(n*n, b), digits(n**3, b)
    D = len(set(s+c))
    print(k, n < b**((b-2)//5+1), len(s), len(c), len(s)+len(c) == b, D, 3*b <= 4*D, n*n < b**len(s), n**3 < b**len(c))
