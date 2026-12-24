# builder 2: compare each frozen statement (sketch) with the leg's theorem header, token for token (whitespace-normalised)
import re, sys
sk = '/home/claude/projects/nice/scratchpad/2026-10-research-program/F12S/sketch/round11/'
src = open(sk + 'R11Layer.lean').read() + open(sk + 'R11Eight.lean').read()
def hdr(text, name):
    i = text.index('theorem ' + name + ' ')
    j = text.index(':=', i)
    return ' '.join(text[i:j].split())
for name, mod in [(a.split(':')[0], a.split(':')[1]) for a in sys.argv[1:]]:
    mine = open('src/' + mod + '.lean').read()
    a, b = hdr(src, name), hdr(mine, name)
    print(name, mod, 'IDENTICAL' if a == b else 'DIFFERENT')
    if a != b: print(' sketch:', a); print(' mine  :', b)
