# Instrument Tracks

## Time Profiler
- [calltree] Profile (schema: time-profile)
- [summary] Summary: CPU Usage (schema: SystemCPUUsage)

## Points of Interest
- [summary] Summary: Regions of Interest (schema: OSSignpostIntervals)
  - focus: [list] List: Regions of Interest (schema: OSSignpostIntervals)
- [summary] Summary: Points of Interest (schema: PointsOfInterestEvents)
  - focus: [list] List: Points of Interest (schema: PointsOfInterestEvents)
- [summary] Summary: Regions Metadata Statistics (schema: os-signpost-arg)
- [list] List: Regions of Interest (schema: OSSignpostIntervals)
- [list] List: Points of Interest (schema: PointsOfInterestEvents)

## Thermal State
- [list] Thermal States (schema: device-thermal-state-intervals)

## Hangs
- [summary] Summary: Hangs (schema: potential-hangs)
  - focus: [list] Hangs (schema: potential-hangs)
- [list] Hangs (schema: potential-hangs)

## System Call Trace
- [summary] By System Call (schema: syscall)
  - focus: [list] System Calls (schema: syscall)
- [calltree] Profile: System Calls (schema: syscall)
- [summary] By Thread (schema: syscall)
  - focus: [list] System Calls (schema: syscall)

## Swift Tasks
- [summary] Summary: Task States (schema: SwiftTaskStateTable)
  - focus: [list] Task States (schema: SwiftTaskStateTable)
- [summary] Summary: Task Lifetime (schema: SwiftTaskLifetime)
  - focus: [list] Task Lifetime (schema: SwiftTaskLifetime)
- [calltree] Task Creation Calltree (schema: SwiftTaskCreationEvent)
- [graph] Task Forest (schema: SwiftTaskRelationship)

## Swift Actors
- [summary] Summary: Actor Lifetime (schema: SwiftActorLifetime)
- [list] Actor Execution (schema: SwiftTaskStateTable)

# Details for dynamic tracks
## Swift Tasks/Swift Task
- [summary] Summary: Task States (schema: SwiftTaskCollectionlessStateTable)
  - focus: [list] Task States (schema: SwiftTaskCollectionlessStateTable)

## Swift Tasks/Swift Task Collection
- [summary] Summary: Task States (schema: SwiftTaskStateTable)
  - focus: [list] Task States (schema: SwiftTaskStateTable)
- [calltree] Time Profile (schema: SwiftConcurrecyTimeProfilerSamples)
- [list] Time Profile Samples (schema: SwiftConcurrecyTimeProfilerSamples)

## Swift Tasks/Swift Task Collection/Swift Task
- [summary] Summary: Task States (schema: SwiftTaskCollectionStateTable)
  - focus: [list] Task States (schema: SwiftTaskCollectionStateTable)

## Swift Actors/Swift Actor
- [summary] Summary: Enqueued Tasks (schema: SwiftTaskStateTable)
  - focus: [list] Enqueued Tasks (schema: SwiftTaskStateTable)
- [summary] Summary: Running Tasks (schema: SwiftTaskStateTable)
  - focus: [list] Running Tasks (schema: SwiftTaskStateTable)
- [calltree] Time Profile (schema: SwiftConcurrecyTimeProfilerSamples)
- [list] Time Profile Samples (schema: SwiftConcurrecyTimeProfilerSamples)

## CPU
- [calltree] Profile (schema: time-profile)

## Process
- [calltree] Profile (schema: time-profile)
- [calltree] Profile: System Calls (schema: syscall)
- [summary] Summary: Hangs (schema: potential-hangs)
  - focus: [list] Hangs (schema: potential-hangs)
- [list] Hangs (schema: potential-hangs)
- [summary] Summary: CPU Usage (schema: ProcessCPUUsage)
- [list] Hang Risks (schema: hang-risks)

## Process/Thread
- [calltree] Profile (schema: time-profile)
- [list] Task Execution Intervals (schema: SwiftTaskStateTable)
- [summary] Summary: System Calls (schema: syscall)
  - focus: [list] System Calls (schema: syscall)
- [list] System Calls (schema: syscall)
- [summary] Summary: CPU Usage (schema: ThreadCPUUsage)
- [calltree] Profile: System Calls (schema: syscall)
