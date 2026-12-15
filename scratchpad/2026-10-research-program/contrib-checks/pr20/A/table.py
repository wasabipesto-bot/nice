# Recompute the §6 table: for b=2..19, excluded k mod 5 (kb = 1 mod 5) and parity condition (b = 3 mod 4)
claimed = {}
rows = [((2,12,17),'3','none'),((7,),'3','even'),((3,),'2','even'),((8,13,18),'2','none'),((4,9,14),'4','none'),
        ((19,),'4','even'),((5,10),'none','none'),((15,),'none','even'),((6,16),'1','none'),((11,),'1','even')]
for bs, ex, par in rows:
    for b in bs: claimed[b] = (ex, par)
ok = True
for b in range(2, 20):
    ex = [k for k in range(5) if (k*b) % 5 == 1]
    exs = str(ex[0]) if ex else 'none'
    par = 'even' if b % 4 == 3 else 'none'
    # also: odd kb with b = 1 mod 4: r = p/2-1 works
    p = b-1
    if b % 2 == 1 and b % 4 == 1:
        r = p//2 - 1
        assert (r*r*(r+1) - p//2) % p == 0, b
    got = (exs, par)
    print(b, got, claimed.get(b), got == claimed.get(b)); ok &= got == claimed.get(b)
print("all rows match:", ok, "bases covered:", sorted(claimed) == list(range(2,20)))
