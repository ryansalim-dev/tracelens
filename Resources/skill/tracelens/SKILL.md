---
name: tracelens
description: Profile iOS app runtime performance (jank, hangs, or verifying a performance fix). Trigger only when the user raises runtime performance.
---

Coordinate the `tracelens` CLI in a user-driven record, fix, and verify loop. The user drives every Flow on a Target they can see and rebuilds the app in Xcode themselves.

## Guardrails

- **User-initiated only**: profile only when the user asks about runtime performance, never on your own initiative.
- **Confirm before recording**: propose the Target, Flow label, and Preset and wait for the user's OK before running `tracelens record`. Record only on a Target the user can see (their booted simulator or connected device).
- **Physical devices require explicit consent**: ask the user before recording on a physical device, and pass `--allow-device` only after they agree.

## The loop

Run these steps in order, waiting at each user gate before moving on.

### 1. Discover Targets and get confirmation

Run `tracelens targets` (or `tracelens status` if a Recording may already be running).

- Pick a visible Target, note any Debug-build or missing-dSYM Caveat, propose the **Target** (build id), **Flow** label (a short name such as `checkout` reused across before/after Recordings), and **Preset**, and wait for the user's OK.
- If the user already has a `.trace` file, import it with `tracelens analyze <file.trace>` and inspect it with `tracelens show <id>`.

### 2. Record while the user drives the Flow

Start the Recording once confirmed:

```
tracelens record --target <build-id> --flow <label> [--preset <preset>] [--time-limit <duration>] [--attach] [--allow-device]
```

- Wait for `record` to report that tracing is live, then tell the user to drive the Flow now and let you know when they're done (or press Stop in the TraceLens app).
- Wait until the user says they are done or stopped the Recording.

### 3. Stop and inspect the Result

Run `tracelens stop` to stop and analyze the Recording (or collect the Result if the user stopped it in the app or the time limit elapsed).

- Run `tracelens show <id>` (or `tracelens show --latest`) for the Verdict and ranked Findings.
- Run `tracelens list` to find earlier Results with their Flow, Target, Verdict, and binary id.

### 4. Pull the Agent Prompt and fix

Pull the authoritative fix guidance for the Finding you are addressing:

```
tracelens prompt <id> --finding <N> [--repo <path>]
```

- Pass `--repo <path>` if Source Root detection from the git repo misses.
- Use `tracelens export <id> [--detail <tier>]` when you need a whole-Result AI Export rather than one Finding.
- Apply the fix in the app's source code.

### 5. Rebuild, re-record, and verify with Diff

1. Ask the user to rebuild the app in Xcode and wait for them to confirm the build succeeded.
2. Confirm they are ready, then run `tracelens record` with the **same Target, Flow label, and Preset** as the baseline.
3. Let the user drive the same Flow, then run `tracelens stop`.
4. Compare against the baseline with `tracelens diff --previous <id>` (or `tracelens diff <before> <after>`).
5. Report how the Verdict and Findings moved. If Diff reports both Results came from the same binary, ask the user to rebuild in Xcode and re-record.

## Reading Results and Caveats

- **Verdict**: `Healthy`, `Needs Attention`, or `Critical`.
- **Pillars**: `Time Profiler`, `Hangs & Hitches`, `SwiftUI`, and `Swift Concurrency`.
- **App Frames vs system and third-party frames**: start fixes from the triggering **App Frame** (the app's own code) rather than framework frames around it. Use `sourceSearchTerms` from `tracelens show <id> --json` to locate call sites.
- **Simulator Caveat**: simulator Recordings omit `Hitches` and `SwiftUI`. Treat those Pillars as unmeasured on a simulator; suggest a physical device when they matter.
- **Debug-build Caveat**: Debug builds distort CPU and hang timings. Surface this Caveat and prefer a Release build for numbers you compare.
- **Diff tolerance**: because a person never drives a Flow identically twice, Diff compares impacted time per occurrence with a ±25% tolerance band. Treat Target, Flow, Preset, or build-configuration mismatches as Caveats on fairness.
- **CLI reference**: every command accepts `--json` and `--help` (or `tracelens --help`) for exact flags, presets, and exit codes.
