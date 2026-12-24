#!/usr/bin/env python3
# Referee, confirmation of the repairs: rebuild the text of W3/P4-TBA.md as I read it BEFORE the author's repair
# (from the line-numbered results of my own reads, kept in this session's transcript), and compare it with the
# repaired file, to see every changed place and to check that nothing else changed.
# Usage: diff_repair.py <transcript.jsonl> <repaired file> <output of the old text>
import difflib, json, re, sys

tr, newp, outp = sys.argv[1], sys.argv[2], sys.argv[3]
want = {}          # tool_use id -> timestamp of the call
old = {}           # line number -> text
src = {}           # line number -> timestamp of the read
CUT = "2026-12-24T06:10"     # reads before this time saw the unrepaired file

def blocks(msg):
    c = msg.get("content")
    return c if isinstance(c, list) else []

num = re.compile(r"^\s*(\d+)(?:\t|→)(.*)$")
for line in open(tr, encoding="utf-8"):
    try:
        e = json.loads(line)
    except Exception:
        continue
    ts = e.get("timestamp", "")
    msg = e.get("message") or {}
    for b in blocks(msg):
        if not isinstance(b, dict):
            continue
        if b.get("type") == "tool_use" and b.get("name") == "Read":
            fp = (b.get("input") or {}).get("file_path", "")
            if fp.endswith("/W3/P4-TBA.md"):
                want[b.get("id")] = ts
        elif b.get("type") == "tool_result" and b.get("tool_use_id") in want:
            if want[b["tool_use_id"]] >= CUT:
                continue
            c = b.get("content")
            text = c if isinstance(c, str) else "".join(x.get("text", "") for x in c if isinstance(x, dict))
            for ln in text.split("\n"):
                m = num.match(ln)
                if m:
                    k = int(m.group(1))
                    if k in old and old[k] != m.group(2):
                        print("CONFLICT between two old reads at line", k)
                    old[k] = m.group(2); src[k] = want[b["tool_use_id"]]

if not old:
    print("no old reads found"); sys.exit(1)
lo, hi = min(old), max(old)
missing = [k for k in range(lo, hi + 1) if k not in old]
print("old text: lines %d..%d recovered from reads at %s .. %s ; missing lines: %s" % (
    lo, hi, min(src.values()), max(src.values()), missing if len(missing) < 40 else "%d lines, e.g. %s" % (len(missing), missing[:10])))
oldl = [old.get(k, "<<line %d not read before the repair>>" % k) for k in range(1, hi + 1)]
open(outp, "w", encoding="utf-8").write("\n".join(oldl) + "\n")
newl = open(newp, encoding="utf-8").read().split("\n")
if newl and newl[-1] == "":
    newl.pop()
print("old: %d lines ; repaired: %d lines" % (len(oldl), len(newl)))
sm = difflib.SequenceMatcher(None, oldl, newl, autojunk=False)
nchg = 0
for tag, i1, i2, j1, j2 in sm.get_opcodes():
    if tag == "equal":
        continue
    nchg += 1
    print("\n--- %s: old lines %d-%d -> repaired lines %d-%d" % (tag, i1 + 1, i2, j1 + 1, j2))
    for k in range(i1, i2):
        print("  - %4d | %s" % (k + 1, oldl[k][:230]))
    for k in range(j1, j2):
        print("  + %4d | %s" % (k + 1, newl[k][:230]))
print("\nnumber of changed blocks: %d" % nchg)
