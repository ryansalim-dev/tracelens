# The user drives the flow; agents don't automate it

When a coding agent profiles an app through the `tracelens` CLI, the agent starts the recording, picks the target, flow label and preset, and stops it, but the user taps through the flow themselves and builds the app in Xcode. We rejected automated flow drivers (an XCUITest, or a launch argument that makes the app run the flow itself) for now. They would make the fix-and-verify loop hands-off, but they need test or hook code in every profiled app, and an XCUITest can't share the app launch with `xctrace --launch`. A person driving the flow works with any app today.

## Consequences

- Every recording needs the user present, so the agent skill never profiles on its own initiative.
- The agent records only on a target the user can see (their booted simulator or a connected device), and only after the user confirms it. A hidden temporary simulator can't be driven by a person.
- A person never repeats a flow exactly, so Diff compares impacted time per occurrence, with a tolerance band.
