import pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
F = R / "DAN12/FOR-DAN.md"; t = F.read_text()
lines = t.split("\n")
hi = next(i for i, l in enumerate(lines) if l.startswith("| # | conjecture | status after this work | how | what it is not |"))
i = hi + 2; rows = []
while lines[i].startswith("| "): rows.append(lines[i]); i += 1
assert lines[i] == "" and lines[i+1].startswith("Conjectures 2, 3 and 11 are not in the table"), lines[i+1][:40]
note_end = i + 3  # blank, two note lines
assert lines[i+3] == "", repr(lines[i+3])
NAMES = {1:"completing a near miss",2:"listing nice numbers faster",3:"distinct exterior letters",4:"listing end-passing pairs",5:"k-nice numbers",6:"atypically diverse roots",7:"no Fourier bias in pandigital words",8:"near-miss ratio for n and its square",9:"pandigital cubes at bases 27, 28, 30",10:"half the digits in the lower half",11:"collision-free endings",12:"two-run roots"}
def slug(s): s = s.lower(); s = re.sub(r"[^a-z0-9 \-]", "", s); return s.replace(" ", "-")
pub = (R / "PUBLIC/README.md").read_text().split("\n")
tbl = [l for l in pub if re.match(r"^\| (1[0-2]|[1-9]) \|", l)]
assert len(tbl) == 12
newtbl = ["| # | conjecture (paraphrase) | status | details |", "|---|---|---|---|"]
for l in tbl:
    n = int(l.split("|")[1])
    newtbl.append(re.sub(r"\[section\]\(#", "[README](README.md#", l))
def cells(row):
    parts = re.split(r"(?<!\\)\|", row); return [p.strip() for p in parts[1:-1]]
det = []
for row in sorted(rows, key=lambda r: int(cells(r)[0])):
    c = cells(row); n = int(c[0])
    c = [x.replace("\\|", "|") for x in c]
    if n == 6:
        old = "no verified program covers k < 36, and `conj6constructive` itself is open"
        assert c[4].count(old) == 1
        c[4] = c[4].replace(old, "and since 2026-12-16 `conj6constructive` itself is proved in Lean (`Conj6Full.conj6constructive`, audited; for k < 36 a table of stored roots chosen from existence facts, for k ≥ 36 the explicit program; C = 5191, exponent 3; section on conjecture 6 below)")
    extra = ""
    if n == 12:
        extra = " Rows without a large prime factor (since 2026-12-15/16, contributed): 2^e every e; 3^e from e = 16; 4·3^j from j = 14; 9·2^i from i = 21; 3·2^i from i = 23 (the rest of each row inside the exact run to 16,000,000)."
    det.append(f"- **Conjecture {n} ({c[1]}).** Status: {c[2]}. How: {c[3]}. What it is not: {c[4]}.{extra}")
note = ("- Conjectures 2, 3 and 11 had no line in the old table: 2 and 3 are open here (3 is assessed in "
        "[`DEAD-ENDS.md`](DEAD-ENDS.md) §3a), and 11 is proved on the conjectures page; conjecture 2 has a section below on "
        "what its statement can mean, and conjecture 5 has a section below on its proof and on the analytic route.")
block = ["<!-- Editing rule (2026-12-15): a new result goes into its conjecture's section (here and in README.md). The table",
         "line changes only when the few-word status of that conjecture changes. Keep every table cell to a few words. -->", ""] + newtbl + [
         "", "The status of each conjecture in detail (status, how it was proved or counted, and what it is not) is below; the",
         "README has the same twelve lines and one section per conjecture.", ""] + det + [note]
lines[hi:note_end] = block
F.write_text("\n".join(lines))
(R / "RECORDER-SCRATCH/findings-status.md").write_text("\n".join(block[3:]) + "\n")
print("ok", len(det))
