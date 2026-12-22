import json, pathlib
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
LOG = R / "RECORDER-SCRATCH/cs_log.json"
class Doc:
    def __init__(self, rel):
        self.rel = rel; self.t = (R / rel).read_text(); self.n = 0; self.claims = []
    def rep(self, old, new, claim=False, n=1, note=""):
        c = self.t.count(old); assert c == n, (self.rel, old[:90], c)
        self.t = self.t.replace(old, new); self.n += 1
        if claim: self.claims.append({"old": old, "new": new, "note": note})
    def save(self):
        (R / self.rel).write_text(self.t)
        log = json.loads(LOG.read_text()) if LOG.exists() else {}
        e = log.setdefault(self.rel, {"passages": 0, "claims": []})
        e["passages"] += self.n; e["claims"] += self.claims
        LOG.write_text(json.dumps(log, ensure_ascii=False, indent=1))
        print(self.rel, "passages", self.n, "claims", len(self.claims))
