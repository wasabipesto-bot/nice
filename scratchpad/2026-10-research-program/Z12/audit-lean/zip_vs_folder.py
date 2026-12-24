# R3 audit: compare the archive with the unpacked folder, entry by entry (reads only; nothing is extracted to disk).
import sys, zipfile, hashlib, os
zpath, folder = sys.argv[1], sys.argv[2]
z = zipfile.ZipFile(zpath)
names = [i for i in z.infolist() if not i.is_dir()]
prefixes = set(i.filename.split('/')[0] for i in names)
print("zip entries (files):", len(names), "top-level names in zip:", sorted(prefixes)[:5], len(prefixes))
# does the zip carry a top folder?
top = None
if len(prefixes) == 1:
    top = list(prefixes)[0]
same = diff = missing = 0
seen = set()
for i in names:
    rel = i.filename
    if top is not None and rel.startswith(top + '/'):
        rel2 = rel[len(top)+1:]
    else:
        rel2 = rel
    p = os.path.join(folder, rel2)
    seen.add(os.path.normpath(rel2))
    data = z.read(i)
    if not os.path.isfile(p):
        missing += 1; print("MISSING on disk:", rel2); continue
    if open(p, 'rb').read() == data:
        same += 1
    else:
        diff += 1; print("DIFFERENT:", rel2)
extra = []
for d, _, fs in os.walk(folder):
    for f in fs:
        r = os.path.normpath(os.path.relpath(os.path.join(d, f), folder))
        if r not in seen: extra.append(r)
print("same", same, "different", diff, "missing on disk", missing, "extra on disk", len(extra))
for e in extra[:20]: print("EXTRA:", e)
lean = [i for i in names if i.filename.endswith('.lean')]
lines = sum(z.read(i).count(b'\n') for i in lean)
print("lean files in zip:", len(lean), "newline count:", lines)
print("zip sha256:", hashlib.sha256(open(zpath,'rb').read()).hexdigest())
