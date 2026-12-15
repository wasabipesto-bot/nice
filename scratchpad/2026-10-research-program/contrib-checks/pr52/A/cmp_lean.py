import re,sys
src=open(sys.argv[1]).read()
hexs=re.search(r'allowed \(x : ℤ\) : Bool := \((0x[0-9a-f]+)',src).group(1)
val=int(hexs,16)
# how is the bit read? print the decoding expression
print(re.search(r'allowed \(x : ℤ\) : Bool := (.*)',src).group(1)[-80:])
bits={i for i in range(6561) if (val>>i)&1}
mine=set(map(int,open("residues.txt").read().split()))
print("bitset size",len(bits),"mine",len(mine),"equal",bits==mine)
rows=re.findall(r'\((\d+), (\d+), (\d+), (\d+), (\d+)\)',src)
lp=[(int(a),int(b)) for a,b,*_ in rows]
mp=[tuple(map(int,l.split())) for l in open("pairs.txt")]
print("lean rows",len(lp),"mine",len(mp),"equal as sets",set(lp)==set(mp))
roots=list(map(int,re.search(r'def roots : List ℤ := \[([^\]]*)\]',src).group(1).split(',')))
mr=[x for x in range(2187) if x%3 and pow(x,3,6561) in mine]
print("roots equal",roots==mr, len(roots))
