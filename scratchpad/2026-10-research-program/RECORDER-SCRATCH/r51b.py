import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
J=f"""## 2026-12-15, {NOW} UTC: cycle 36: conjecture 12 in Lean from 10^5,592,406 and in writing from 10^72,000; conjecture 5 in Lean from 216 and in writing in every base; roots at every k for the constructive conjecture 6; fourteen outside contributions checked

- **In Lean and audited since the last cycle:** conjecture 12 for b − 1 prime and b ≥ 2²⁴ (C12.11); the constructive conjecture 6's explicit root for every k ≥ 36 (C6A.2; not the pinned program statement); conjecture 12 for every b ≥ 10^(10⁹) + 1 (C12.22, the contributed bound formalised), then for every b ≥ 10^5,592,406 + 1 (C12.24, a re-run with two changes designed here; no written proof at that threshold); conjecture 5 with b₀ = 216 (C5.6; was 4096); kernel-checked conjecture 6 witnesses at k = 3, 5, 6, 7, 13 (C6W.3) and 11, 14, 15 (C6W.5). `Niceness.conj12` itself is not proved: in Lean it reduces to 2 ≤ b ≤ 10^5,592,406.
- **Proved in writing here and checked:** C6M.1 (2ᵏ − 1 prime), C6A.1 (every k ≥ 27); conjecture 12 C12.10–C12.16 (the middle theorem; 9·prime from 10⁶; 3·prime from 3,700,000) and C12.23 (Theorem U: every cofactor d ≥ 11 with a prime ≥ 6216·d·min(d, 168,723)^(7/4); d = 2, 5, 6, 10 outright; d = 4, 7, 8 open).
- **C6W.4:** explicit roots at k = 11, 14, 15 (a frame plus exact control of five digits per step; each checked twice by separate code). With the earlier ones, a root with ≥ 3b/4 distinct digits is known at every b = 2ᵏ of the family; the single program of `conj6constructive` is not written.
- **Contributed by Lumen and checked here (two or three referees each):** C12.17–C12.21, C12.25, C12.26 (conjecture 12 in writing from 10^72,000; run counts made explicit), C5.5 and C5.7 (conjecture 5 in writing for every b ≥ 2), C6E.1 and C6E.2 (existence constants 0.6707, 0.7793 for large b; a partial result towards conjecture 3), CLT.2 (rate b^(−1/4) up to logs), C6W.1, C6W.2 (witnesses).
- **Readings:** fourteen of our own written proofs re-read by second or third referees, no error; slips corrected in the proof files with dated notes (one more today in `PUSH24/V2/PROOF.md`, Lemma 1.2; the Lean form there was already right). A consistency sweep of the public files against EXPERIMENTS removed five overclaims (`PUSH24/CONSISTENCY-APPLIED-2026-12-15.md`).
- **Budgets:** 95 % on both meters from 2026-12-14 16:55 UTC until the user's reset of 2026-12-15 03:23 UTC ("Usage reset to 0, both tracks."); since then the default budgets, counted from the reset.
- **Running now:** the F6R audit and referee (`conj6constructive_from36` compiles; not recorded until the audit reads); the recount of conjectures 8 and 9 (interim: no disagreement); the second, independent implementation of the conjecture 12 search; the eventeo prime-m run (due about 2026-12-17 14:30 UTC); the M4 base-32 count (piece 551 of 720); the user's Anvil job (exact search to 16,000,000).
- **Method:** a shared Lean module merged hunk by hunk by the director when legs touched it; referees' report files refused by the harness are written by the director from the returned text, on the user's word; a Lean design can lower a threshold below every written proof (C12.24).

"""
f="JOURNAL.md"; s=R(f)
a="## 2026-12-14, 05:45 UTC: cycle 35"
assert s.count(a)==1
s=s.replace(a,J+a); W(f,s)

f="LEDGER.md"; s=R(f)
l=[x for x in s.split("\n") if x.startswith("| XII-3 |")][0]
c=l.split(" | ")
# columns: id, lead, track, status, expected, cost, kill, last update
parts=re.split(r"(?<!\\)\| ",l)
cells=l.split(" | ")
assert len(cells)>=8, len(cells)
cells[3]=("**2026-12-15: in Lean, audited, for every b ≥ 10^5,592,406 + 1 (C12.24) and for prime b − 1 ≥ 2²⁴ (C12.11); in writing from "
          "10^72,000 (contributed, C12.26); 9·prime from 10⁶ and 3·prime from 3,700,000 (C12.13, C12.16, checked three times); "
          "Theorem U: every cofactor d ≥ 11 with a large prime (C12.23, checked twice), d = 2, 5, 6, 10 outright; open: d = 4, 7, 8 "
          "(an outside claim on 7, issue 31), small primes for every d, composite m without a large prime factor, and the "
          "finite range from 1.6·10⁷ (computation in progress) to 10^72,000**")
cells[-1]=f"2026-12-15 {NOW} UTC |"
s=s.replace(l," | ".join(cells))
l=[x for x in s.split("\n") if x.startswith("| DAN12 |")][0]
n=l.rstrip()
assert n.endswith("|")
n=n[:-1].rstrip()+f" **2026-12-15 ({NOW} UTC): conjecture 5 in Lean for b ≥ 216 (C5.6) and in writing for every b ≥ 2 (C5.5, C5.7, contributed); conjecture 6: existence in Lean (0.6405 from 2^100), larger constants for large b in writing (C6E.1, C6E.2, contributed), constructive roots known at every b = 2ᵏ of the family (C6W.1–C6W.5, C6M.1, C6A.1; Lean witnesses at k = 3, 5, 6, 7, 9, 10, 11, 13, 14, 15 and the explicit root for k ≥ 36), the pinned program statement not met; conjecture 12 in Lean from 10^5,592,406 + 1 and in writing from 10^72,000; conjecture 3: a contributed partial result, neither clause in full.** |"
s=s.replace(l,n)
l=[x for x in s.split("\n") if x.startswith("| C6C |")][0]
n=l.rstrip()[:-1].rstrip()+" **2026-12-15: superseded by C6A.1, C6M.1 and the witnesses (C6W.1–C6W.5): a root with ≥ 3b/4 distinct digits is known at every b = 2ᵏ of the family; the single polynomial-time program is not written.** |"
s=s.replace(l,n)
l=[x for x in s.split("\n") if x.startswith("| C12 |")][0]
n=l.rstrip()[:-1].rstrip()+" **2026-12-15: reopened and carried by XII-3** (computation to 10⁶; Lean from 10^5,592,406 + 1; writing from 10^72,000; families). |"
s=s.replace(l,n)
W(f,s)
print("ok",NOW)
