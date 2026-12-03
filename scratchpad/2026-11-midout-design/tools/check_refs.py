#!/usr/bin/env python3
"""Check every file:line reference in the interactive map: the line must contain the named identifier.
Middle-out refs are read with `git show` at the commit the document describes (DOC_HEAD below, which the map names in
its sub-title; the branch itself may be ahead of it); refs marked 'main' from
`git show origin/main:<path>` (4c4432fa on 2026-12-02; the overlap join's files are unchanged since 974d7194). Read-only. Usage: python3 tools/check_refs.py interactive/midout-map.html"""
import re, subprocess, sys, os
html = open(sys.argv[1]).read()
WT = None  # unused: refs are read with git show at DOC_HEAD
DOC_HEAD = 'dd8d9188'  # the commit the document and map describe; the worktree may be ahead of it
REPO = os.path.expanduser('~/projects/nice')
head = DOC_HEAD
main = subprocess.run(['git', '-C', REPO, 'rev-parse', '--short=8', 'origin/main'], capture_output=True, text=True).stdout.strip()
print('documented commit', head, '| origin/main', main)
consts = dict(re.findall(r"\b([A-Z]{1,2})='([^']+)'", html.split('const X1')[0]))
pat = re.compile(r"\[(?:([A-Z]{1,2})|'([^']+)'),(\d+),'((?:[^'\\]|\\.)*)'(?:,'(main)')?\]")
cache = {}
def lines(path, repo):
    key = (path, repo)
    if key not in cache:
        if repo == 'main':
            out = subprocess.run(['git', '-C', REPO, 'show', 'origin/main:' + path], capture_output=True, text=True).stdout
        else:
            out = subprocess.run(['git', '-C', REPO, 'show', DOC_HEAD + ':' + path], capture_output=True, text=True).stdout
        cache[key] = out.split('\n')
    return cache[key]
bad = n = 0
for c, lit, ln, ident, repo in pat.findall(html):
    path = consts[c] if c else lit
    ln = int(ln); n += 1
    L = lines(path, repo)
    text = L[ln - 1] if 0 < ln <= len(L) else ''
    ok = ident in text
    bad += not ok
    print(('ok  ' if ok else 'BAD ') + f"{'main' if repo else 'mo'}:{path}:{ln} [{ident}]  | {text.strip()[:90]}")
print(f'{n} refs, {bad} bad')
sys.exit(1 if bad else 0)
