# TraceLens

A macOS app and CLI that record and analyze Instruments traces of iOS apps, and turn them into findings a person or a coding agent can act on.

## Recording

**Target**:
A pairing of one destination (a booted simulator or a connected device) with one discovered app build, identified by a build id.
_Avoid_: device, destination (when the build is meant too)

**Recording**:
One `xctrace` capture of a target, from start to stop, producing a trace file.
_Avoid_: session, capture

**Flow**:
The user journey a recording exercises, named by a short label such as "checkout". Recordings with the same flow label on the same target are comparable.
_Avoid_: scenario, journey

**Preset**:
The set of pillars a recording captures, such as "CPU & Hangs" or "All 4 Pillars".

## Analysis

**Pillar**:
One area of performance TraceLens analyzes: Time Profiler, Hangs & Hitches, SwiftUI, or Swift Concurrency.
_Avoid_: category, instrument

**Result**:
The stored analysis of one trace: its verdict, findings, hotspots and incidents.
_Avoid_: report, analysis (as a noun for the stored thing)

**Finding**:
A ranked, rule-matched performance problem in a result, with an impact, an explanation and a recommendation.
_Avoid_: issue, problem, warning

**Verdict**:
The overall health of a result: Healthy, Needs Attention, or Critical.
_Avoid_: score, grade

**Scope**:
The run, process and time window a result covers. A result scoped to part of a trace belongs to the whole-trace result of that same trace.
_Avoid_: filter, range (for the whole thing)

**Caveat**:
A condition that limits how far a result can be trusted, such as a simulator recording, missing symbols or a missing track.
_Avoid_: banner, warning

**App Frame**:
A stack frame from the app's own code, as opposed to system, third-party or unsymbolicated frames.

**Source Root**:
The local repository a recorded app was built from, used to attach code snippets to findings.
_Avoid_: repo path, project root

## Hand-off to agents

**Agent Prompt**:
A self-contained instruction for a coding agent to fix one finding.

**AI Export**:
A token-budgeted, path-sanitized summary of a whole result for a coding agent.
_Avoid_: bundle, dump

**Diff**:
A comparison of two results of the same flow: which findings were fixed, are new, or changed in impact, and how the verdict moved.
_Avoid_: compare, regression report
