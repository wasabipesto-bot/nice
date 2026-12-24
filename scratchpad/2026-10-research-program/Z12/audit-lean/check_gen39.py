# R3 audit: compare our regenerated modules with the digests in the package's own manifest sha256.json (data).
import json, hashlib, sys, os
man = json.load(open(sys.argv[1])); d = sys.argv[2]
ok = bad = 0
for f in sorted(os.listdir(d)):
    h = hashlib.sha256(open(os.path.join(d, f), 'rb').read()).hexdigest()
    if man.get(f) == h: ok += 1
    else: bad += 1; print("MISMATCH", f, h[:16], str(man.get(f))[:16])
print("generated files:", ok + bad, "equal to manifest:", ok, "different or absent:", bad)
pkg = sys.argv[3]
# manifest entries: which exist in the archive folder, which are the generated ones
inpkg = [k for k in man if os.path.isfile(os.path.join(pkg, k))]
notin = sorted(k for k in man if not os.path.isfile(os.path.join(pkg, k)))
print("manifest entries:", len(man), "present in archive folder:", len(inpkg), "absent:", len(notin))
print("absent == our generated set:", set(notin) == set(os.listdir(d)))
same = sum(1 for k in inpkg if hashlib.sha256(open(os.path.join(pkg, k), 'rb').read()).hexdigest() == man[k])
print("archive files equal to manifest digest:", same, "of", len(inpkg))
