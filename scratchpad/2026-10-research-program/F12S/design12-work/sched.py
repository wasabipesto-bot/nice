#!/usr/bin/env python3
"""Round 12, Amendment 1: the leg graph after the audit (leg L26 `R12F2NoEnd` added, the final theorem in its own
leg L31) and the schedules for seven and for four builders.  Written on the model of round 11's
`design11-work/sched.py` (the same two models), by the designer of round 12.

Input: the estimates of DESIGN-ROUND12.md Part 6.2 (minutes, lines) and the dependencies between legs of the
round.  Two models:
  rule 6:  a builder works its legs in the given order without waiting (a leg whose imports are not DONE is
           written against their frozen types as hypotheses); a leg is DONE at
           max(its own finish, latest DONE of its dependencies + 5 min for the discharge);
  strict:  a leg cannot START before its dependencies are DONE (the builder idles).
It assumes that every estimate holds and that the shared lock costs nothing; it is a comparison of assignments,
not a forecast.  The two first actions (V3's outline, `k5a_scalars`) are inside the minutes of L24 and L20.
Run: python3 -I sched.py
"""

LEGS = {  # leg: (minutes, lines, dependencies inside the round), L0 is a dependency of every leg and left out
    "L0": (5, 0, []),
    "L1": (25, 190, []),                      # G0, G1, G2   R12G1Seg
    "L2": (80, 850, []),                      # G3           R12G3Quad
    "L3": (30, 250, ["L2"]),                  # C0           R12C0Cube
    "L4": (45, 400, []),                      # S1           R12S1Seg
    "L5": (80, 750, []),                      # S2           R12S2Seg
    "L6": (60, 500, []),                      # R1           R12R1Int
    "L7": (45, 400, []),                      # R2           R12R2Half
    "L8": (60, 500, []),                      # C1           R12C1Cert
    "L9": (60, 500, ["L3", "L6"]),            # C4           R12C4Even
    "L10": (30, 250, ["L8", "L9"]),           # C4b          R12C4bGrid
    "L11": (45, 400, ["L10", "L3"]),          # C5           R12C5Odd
    "L12": (45, 400, []),                     # N1a          R12N1aSin
    "L13": (40, 300, []),                     # N1b          R12N1bTab
    "L14": (75, 600, ["L10", "L3", "L12"]),   # C6           R12C6Five
    "L15": (30, 250, ["L11", "L6", "L7", "L14", "L13"]),   # C7   R12C7Pairs
    "L16": (60, 500, []),                     # K1           R12K1Count
    "L17": (65, 500, ["L2"]),                 # K2           R12K2Quad
    "L18": (60, 500, []),                     # K3           R12K3Mass
    "L19": (55, 500, []),                     # K4           R12K4Sep
    "L20": (130, 1100, []),                   # K5a          R12K5aSetup (first action k5a_scalars inside)
    "L21": (40, 300, ["L20", "L16", "L17", "L18", "L19"]),  # K5  R12K5End
    "L22": (55, 500, []),                     # V1           R12V1Shape
    "L23": (90, 850, []),                     # V2           R12V2Arc (tables only after ArcOK is confirmed)
    "L24": (120, 1000, []),                   # V3           R12V3Hit (first action: the outline, inside)
    "L25": (50, 450, ["L1"]),                 # F1, F1b      R12F1Rows
    "L26": (10, 30, ["L25", "L15", "L21", "L22", "L23", "L24"]),   # V4, tab_split, F2   R12F2NoEnd
    "L27": (30, 200, ["L25", "L15", "L21"]),  # F3           R12F3End
    "L28": (30, 250, ["L4", "L5", "L15"]),    # F4           R12F4Int
    "L29": (60, 500, ["L25", "L26"]),         # F5           R12F5Two
    "L30": (40, 300, []),                     # F6           R12F6Sum
    "L31": (20, 100, ["L29", "L27", "L28", "L30"]),   # F7   R12F7Field with R12CheckM3
}
FINAL = "L31"

SEVEN_BEFORE = {  # the owners of the first design, with L26 given to G (for comparison only)
    "A": ["L0", "L1", "L2", "L3", "L25", "L31"],
    "B": ["L4", "L5", "L22", "L28", "L30"],
    "C": ["L6", "L7", "L20"],
    "D": ["L8", "L9", "L10", "L11", "L15"],
    "E": ["L12", "L13", "L14", "L27", "L29"],
    "F": ["L16", "L17", "L18", "L19", "L21"],
    "G": ["L24", "L23", "L26"],
}

SEVEN = {  # Amendment 1: K4 (L19) from F to A, the final leg L31 from A to G; orders chosen for the hand-overs
           # (builder C: the first action k5a_scalars, then R1, K5a, R2)
    "A": ["L0", "L1", "L2", "L3", "L19", "L25"],
    "B": ["L4", "L22", "L5", "L30", "L28"],
    "C": ["L6", "L20", "L7"],      # K5a (the statement to watch) before R2; the same M3 as L6, L7, L20
    "D": ["L8", "L9", "L10", "L11", "L15"],
    "E": ["L12", "L13", "L14", "L29", "L27"],
    "F": ["L16", "L18", "L17", "L21"],
    "G": ["L24", "L23", "L26", "L31"],
}

FOUR = {
    "1": ["L0", "L1", "L2", "L3", "L8", "L9", "L10", "L11", "L25", "L15"],      # layer and grid
    "2": ["L6", "L7", "L4", "L5", "L12", "L13", "L14", "L28"],                  # reflections, segments, list
    "3": ["L20", "L16", "L18", "L17", "L19", "L21"],                            # count
    "4": ["L24", "L23", "L22", "L30", "L26", "L29", "L27", "L31"],              # cubes and assembly
}


def check(assign):
    seen = [x for legs in assign.values() for x in legs]
    assert sorted(seen) == sorted(LEGS), sorted(set(LEGS) ^ set(seen))


def topo():
    order, done = [], set()
    while len(order) < len(LEGS):
        for k, (_, _, deps) in LEGS.items():
            if k not in done and all(d in done for d in deps):
                order.append(k)
                done.add(k)
    return order


def rule6(assign):
    own = {}
    for b, legs in assign.items():
        t = 0
        for k in legs:
            t += LEGS[k][0]
            own[k] = t
    done = {}
    for k in topo():
        done[k] = max([own[k]] + [done[d] + 5 for d in LEGS[k][2]])
    return own, done


def strict(assign):
    done, free, pos = {}, {b: 0 for b in assign}, {b: 0 for b in assign}
    while len(done) < len(LEGS):
        progressed = False
        for b, legs in assign.items():
            while pos[b] < len(legs):
                k = legs[pos[b]]
                deps = LEGS[k][2]
                if not all(d in done for d in deps):
                    break
                start = max([free[b]] + [done[d] for d in deps])
                done[k] = start + LEGS[k][0]
                free[b] = done[k]
                pos[b] += 1
                progressed = True
        assert progressed, "deadlock: an order that waits on itself"
    return done


M1 = ["L0", "L1", "L2", "L3", "L4", "L5", "L6", "L7", "L8"]
M2 = ["L15", "L21", "L26"]


def report(name, assign):
    check(assign)
    own, done = rule6(assign)
    try:
        sdone = strict(assign)
    except AssertionError:
        sdone = None
    print(f"== {name}")
    for b, legs in assign.items():
        mins = sum(LEGS[k][0] for k in legs)
        lines = sum(LEGS[k][1] for k in legs)
        print(f"  {b}: {mins:4d} min {lines:5d} lines  " + " ".join(f"{k}@{done[k]}" for k in legs))
    s = f"strict: {FINAL} at {sdone[FINAL]} min ({sdone[FINAL] / 60:.1f} h)" if sdone else \
        "strict: this order deadlocks (a builder's next leg waits for a leg behind another waiting leg)"
    print(f"  rule 6: {FINAL} DONE at {done[FINAL]} min ({done[FINAL] / 60:.1f} h); " + s)
    for m, legs in (("M1", M1), ("M2", M2), ("M3", [FINAL])):
        print(f"  {m}: rule 6 {max(done[k] for k in legs)} min" +
              (f", strict {max(sdone[k] for k in legs)} min" if sdone else ""))


if __name__ == "__main__":
    tot_m = sum(v[0] for v in LEGS.values())
    tot_l = sum(v[1] for v in LEGS.values())
    free = [k for k, v in LEGS.items() if not v[2] and k != "L0"]
    print(f"{len(LEGS)} legs, {tot_m} min ({tot_m / 60:.1f} builder-hours), {tot_l} lines")
    print("no dependency on another leg (after L0):", " ".join(free), f"({len(free)} legs)")
    print("depend on L2 (G3) only:", " ".join(k for k, v in LEGS.items() if v[2] == ["L2"]))
    depth = {}
    for k in topo():
        depth[k] = LEGS[k][0] + max([depth[d] for d in LEGS[k][2]] + [0])
    path, k = [], FINAL
    while True:
        path.append(k)
        deps = LEGS[k][2]
        if not deps:
            break
        k = max(deps, key=lambda d: depth[d])
    print(f"longest dependency chain: {' <- '.join(path)} = {depth[FINAL]} min")
    print(f"lower bounds: seven builders {tot_m / 7:.0f} min, four builders {tot_m / 4:.0f} min")
    report("seven builders, owners of the first design with L26 at G (comparison)", SEVEN_BEFORE)
    report("seven builders (Amendment 1)", SEVEN)
    report("four builders (Amendment 1)", FOUR)
    # two other orders of builder C, for comparison only
    for name, order in (("C: L6, L7, L20", ["L6", "L7", "L20"]), ("C: L20, L6, L7", ["L20", "L6", "L7"])):
        alt = dict(SEVEN)
        alt["C"] = order
        report("seven builders, comparison, " + name, alt)
