import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
# ---------- PUBLIC README ----------
P = R / "PUBLIC/README.md"; t = P.read_text()
a = t.index("## Status of the twelve conjectures"); b = t.index("## Side results")
new = (R / "RECORDER-SCRATCH/status-public.md").read_text()
t = t[:a] + new + t[b:]
old = "(`contrib/lumen/smooth-ends/`, checked three times here). All twenty-four contributed by Lumen."
assert t.count(old) == 1
t = t.replace(old, "(`contrib/lumen/smooth-ends/`, checked three times here); conjecture 12 for b − 1 = 4·3^j, j ≥ 14 (`contrib/lumen/mixed-bridge/`, checked twice here), and for b − 1 = 9·2^i, i ≥ 21 (`contrib/lumen/nine-dyadic/`, checked twice and its finite table a third time, and `contrib/lumen/nine-bridge/`, checked twice here). All twenty-seven contributed by Lumen.")
P.write_text(t)
# ---------- DAN12 README ----------
D = R / "DAN12/README.md"; t = D.read_text()
old = "so the row 2^e is settled for every e.**"
assert t.count(old) == 1
t = t.replace(old, old + " **C12.38–C12.40 (2026-12-15, contributed by Lumen, each checked twice; C12.39's §5 table a third time): 4·3^j for j ≥ 14 (supersedes C12.36), 9·2^i for i ≥ 58 and for 21 ≤ i ≤ 57 (computation re-run here at all 37 exponents). Rows without a large prime factor now: 2^e every e; 3^e from e = 16; 4·3^j from j = 14; 9·2^i from i = 21 (the rest inside the exact run to 1.6·10⁷); 3·2^i claimed (issue 57).**")
t = t.replace("Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {ST} UTC: **C12.38–C12.40 recorded** (Lumen, PRs 52, 54, 56): #12 rows 4·3^j from 14 and 9·2^i from 21; status section restructured into a compact table and one section per conjecture (the user's request).\n", 1)
lines = t.split("\n")
hi = next(i for i, l in enumerate(lines) if l.startswith("| # | conjecture (short) | kind |"))
rows = []
i = hi + 2
while lines[i].startswith("| "):
    rows.append(lines[i]); i += 1
end = i
assert len(rows) == 12, len(rows)
NAMES = ["completing a near miss", "listing nice numbers faster", "distinct exterior letters", "listing end-passing pairs",
         "k-nice numbers", "atypically diverse roots", "no Fourier bias in pandigital words", "near-miss ratio for n and its square",
         "pandigital cubes at bases 27, 28, 30", "half the digits in the lower half", "collision-free endings", "two-run roots"]
SHORT = ["a near miss is completed at no less than a quarter of the fair rate",
         "all nice numbers of a base listed in b^((1/2−ε)L) operations",
         "many roots have distinct exterior letters and a disjoint cube middle",
         "end-passing pairs listed in M^(2−δ) + Z operations",
         "k-nice numbers exist in a fixed base for all large k",
         "some root has more than (1 − 1/e)·b distinct digits; constructive 3b/4",
         "pandigital digit words have no Fourier bias beyond the digit sum",
         "a near-miss ratio for (n, n²) lies in [½, 2] at bases 24, 26, 30",
         "pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1",
         "for b = 2ᵏ, c·\\|A_b\\|/√b roots have exactly b/2 low output digits",
         "collision-free endings for primes p ≡ 13 mod 20",
         "the only nice root made of two constant runs is 69"]
STAT = ["open; base-32 count running", "open", "open; judged out of reach here", "open; its claimed payoff does not follow",
        "proved in Lean (b ≥ 20); in writing for every b", "proved in Lean (existence); constructive form reduced to k = 27",
        "proved in Lean", "true (counted, partly recounted)", "true (counted, partly recounted)", "proved in Lean",
        "proved elsewhere", "open; reduced to finitely many bases; many rows settled"]
def slug(s):
    s = s.lower(); s = re.sub(r"[^a-z0-9 \-]", "", s); return s.replace(" ", "-")
def cells(row):
    parts = re.split(r"(?<!\\)\|", row)
    return [p.strip() for p in parts[1:-1]]
def split_record(s):
    pieces = re.split(r";\s+(?=\*\*)|(?<=\*\*);\s+", s)
    out = []
    for p in pieces:
        if out and out[-1].count("**") % 2 == 1:
            out[-1] = out[-1] + "; " + p
        else:
            out.append(p)
    return out
table = ["| # | conjecture (paraphrase) | status | details |", "|---|---|---|---|"]
secs = []
for n, row in enumerate(rows, 1):
    c = cells(row)
    assert len(c) == 6, (n, len(c))
    head = f"Conjecture {n}: {NAMES[n-1]}"
    table.append(f"| {n} | {SHORT[n-1]} | {STAT[n-1]} | [section](#{slug(head)}) |")
    rec = split_record(c[3].replace("\\|", "|"))
    body = [f"### {head}", "", f"- **Statement:** {c[1].replace(chr(92)+'|', '|')}", f"- **Kind:** {c[2]}", f"- **Status:** {STAT[n-1]}.",
            "- **Record** (results with their identifiers; details in `EXPERIMENTS.md`):"]
    body += [f"  - {r.strip()}" for r in rec if r.strip()]
    body += [f"- **Angles tried:** {c[4].replace(chr(92)+'|', '|')}", f"- **Angles not yet tried:** {c[5].replace(chr(92)+'|', '|')}", ""]
    secs += body
# verify nothing lost: every non-space char of old cells appears in new text
newblock = ["<!-- Editing rule (2026-12-15): a new result goes into its conjecture's section below. The table line changes only",
            "when the few-word status of that conjecture changes. Keep every table cell to a few words. -->", ""] + table + [""] + secs
old_text = "".join(re.sub(r"\s+|\\", "", "".join(cells(r)[1:])) for r in rows)
new_text = re.sub(r"\s+|\\", "", "\n".join(secs))
missing = sum(1 for ch in set(old_text) if old_text.count(ch) > new_text.count(ch))
print("char classes short:", missing)
lines[hi:end] = newblock
D.write_text("\n".join(lines))
print("ok")
