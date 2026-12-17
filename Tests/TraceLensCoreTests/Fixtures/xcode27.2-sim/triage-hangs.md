============== Summary ==============
Run: 1
Trace Duration: 25.92 s
Summary of Hangs (Sorted by Hang Type Ascending)
Hang Type     Count  Min Duration  Avg Duration  Std Dev Duration  Max Duration      Range
* All *           3     337.58 ms     578.21 ms         208.80 ms     711.51 ms  373.93 ms
├─ Hang           2     685.55 ms     698.53 ms          18.36 ms     711.51 ms   25.96 ms
└─ Microhang      1     337.58 ms     337.58 ms               n/a     337.58 ms        n/a

Hangs By Duration (Sorted by Duration Descending):
==============Hang #1==============
Start Time: 00:05.899.466
Duration: 711.51 ms
Hang Type: Hang

CPU Usage of Main Thread (Sorted by Category Ascending)
Category  Avg CPU Usage  Min CPU Usage  Max CPU Usage  Std Dev CPU Usage
* All *           97.8%          10.0%         100.0%              11.2%
Run `xctrace show --input "/Users/ryansalim/Developer/TraceLens/.fixtures-raw/all-pillars.trace" --track "HitchyCart (26798)/Main Thread (0xf4499)" --summary "Summary: CPU Usage" --time-start 5899466041ns --duration 711509375ns` to see this in full.

Profile of Main Thread (Min Samples = 10, System Libraries Flattened, Sorted by Weight Descending):
|is heaviest|tree level|Weight|Self Weight|Symbol Names|
|---|---|---|---|---|
|*|1|707.00 ms	100,0%|0 s|HitchyCart (26798)|
|*|2|707.00 ms	100,0%|0 s|Main Thread (0xf4499)|
|*|3|706.00 ms	99,9%|0 s|completeTaskWithClosure(swift::AsyncContext*, swift::SwiftError*)|
|*|4|706.00 ms	99,9%|0 s|0x100ac582d (HitchyCart +0x982d) <29DA8A62-F47A-32CF-8246-85578376DB0F>|
|*|5|706.00 ms	99,9%|0 s|closure #1 in closure #1 in HitchyCartApp.body.getter|
|*|6|706.00 ms	99,9%|0 s|ScenarioRunner.runAll()|
|*|7|354.00 ms	50,1%|0 s|static PayloadFactory.makeCartPayload(itemCount:) [inlined]|
|*|8|353.00 ms	49,9%|0 s|specialized static PayloadFactory.makeCartPayload(itemCount:)|
|*|9|320.00 ms	45,3%|85.00 ms|dispatch thunk of JSONEncoder.encode<A>(_:)|
|*|10|235.00 ms	33,2%|0 s|protocol witness for Encodable.encode(to:) in conformance CartResponse|
|*|11|235.00 ms	33,2%|0 s|CartResponse.encode(to:)|
|*|12|234.00 ms	33,1%|65.00 ms|KeyedEncodingContainer.encode<A>(_:forKey:)|
|*|13|167.00 ms	23,6%|0 s|protocol witness for Encodable.encode(to:) in conformance CartItem|
|*|14|165.00 ms	23,3%|0 s|CartItem.encode(to:)|
|*|15|141.00 ms	19,9%|140.00 ms|KeyedEncodingContainer.encode<A>(_:forKey:)|
||9|11.00 ms	 1,6%|0 s|specialized Dictionary.init(dictionaryLiteral:) [inlined]|
||10|10.00 ms	 1,4%|0 s|specialized Dictionary.init(dictionaryLiteral:)|
||9|10.00 ms	 1,4%|8.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||7|342.00 ms	48,4%|0 s|CartViewModel.handlePayload(_:) [inlined]|
||8|342.00 ms	48,4%|0 s|static FeedMapper.parseCartResponse(_:) [inlined]|
||9|342.00 ms	48,4%|0 s|specialized static FeedMapper.parseCartResponse(_:)|
||10|342.00 ms	48,4%|52.00 ms|dispatch thunk of JSONDecoder.decode<A>(_:from:)|
||11|290.00 ms	41,0%|0 s|protocol witness for Decodable.init(from:) in conformance CartResponse|
||12|290.00 ms	41,0%|0 s|CartResponse.init(from:) [inlined]|
||13|290.00 ms	41,0%|0 s|specialized CartResponse.init(from:)|
||14|290.00 ms	41,0%|9.00 ms|KeyedDecodingContainer.decode<A>(_:forKey:)|
||15|281.00 ms	39,7%|1.00 ms|protocol witness for Decodable.init(from:) in conformance CartItem|
||16|280.00 ms	39,6%|0 s|CartItem.init(from:) [inlined]|
||17|278.00 ms	39,3%|0 s|specialized CartItem.init(from:)|
||18|219.00 ms	31,0%|216.00 ms|KeyedDecodingContainer.decode<A>(_:forKey:)|
||18|28.00 ms	 4,0%|28.00 ms|dispatch thunk of Decoder.container<A>(keyedBy:)|
||18|14.00 ms	 2,0%|14.00 ms|KeyedDecodingContainer.decode(_:forKey:)|
||18|12.00 ms	 1,7%|11.00 ms|KeyedDecodingContainer.decode(_:forKey:)|
||7|10.00 ms	 1,4%|3.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
Run `xctrace show --input "/Users/ryansalim/Developer/TraceLens/.fixtures-raw/all-pillars.trace" --track "HitchyCart (26798)/Main Thread (0xf4499)" --calltree "Profile" --time-start 5899466041ns --duration 711509375ns` to see this in full.

Summary of SwiftUI Long Updates: N/A

Summary of OS Signposts: N/A

Summary of System Calls of Main Thread (Duration ≥ 1.00 ms, Sorted by Duration Descending)
Call / Signature                                                           Count  Duration  Min Duration  Avg Duration  Std Dev Duration  Max Duration  CPU Time  Min CPU Time  Avg CPU Time  Std Dev CPU Time  Max CPU Time
* All *                                                                    6.630  18.38 ms        625 ns       2.77 µs          28.88 µs       1.73 ms       n/a           n/a           n/a               n/a           n/a
├─ madvise                                                                 6.586  14.57 ms        625 ns       2.21 µs          14.53 µs       1.05 ms       n/a           n/a           n/a               n/a           n/a
│  └─ madvise(addr:0x10b800000, len:1,50 MiB, advice:MADV_FREE_RESUSABLE)      1   1.05 ms       1.05 ms       1.05 ms               n/a       1.05 ms       n/a           n/a           n/a               n/a           n/a
└─ mach_vm_deallocate_trap                                                     8   3.70 ms      86.04 µs     462.67 µs         590.91 µs       1.73 ms       n/a           n/a           n/a               n/a           n/a
   └─ mach_vm_deallocate_trap                                                  8   3.70 ms      86.04 µs     462.67 µs         590.91 µs       1.73 ms       n/a           n/a           n/a               n/a           n/a
Run `xctrace show --input "/Users/ryansalim/Developer/TraceLens/.fixtures-raw/all-pillars.trace" --track "HitchyCart (26798)/Main Thread (0xf4499)" --summary "Summary: System Calls" --time-start 5899466041ns --duration 711509375ns` to see this in full.

==============Hang #2==============
Start Time: 00:08.387.239
Duration: 685.55 ms
Hang Type: Hang

CPU Usage of Main Thread (Sorted by Category Ascending)
Category  Avg CPU Usage  Min CPU Usage  Max CPU Usage  Std Dev CPU Usage
* All *            0.4%           0.0%          20.0%               2.7%
Run `xctrace show --input "/Users/ryansalim/Developer/TraceLens/.fixtures-raw/all-pillars.trace" --track "HitchyCart (26798)/Main Thread (0xf4499)" --summary "Summary: CPU Usage" --time-start 8387239083ns --duration 685549250ns` to see this in full.

Profile of Main Thread (Min Samples = 10, System Libraries Flattened, Sorted by Weight Descending):
No Data
Run `xctrace show --input "/Users/ryansalim/Developer/TraceLens/.fixtures-raw/all-pillars.trace" --track "HitchyCart (26798)/Main Thread (0xf4499)" --calltree "Profile" --time-start 8387239083ns --duration 685549250ns` to see this in full.

Summary of SwiftUI Long Updates: N/A

Summary of OS Signposts: N/A

Summary of System Calls of Main Thread (Duration ≥ 1.00 ms, Sorted by Duration Descending)
Call / Signature           Count   Duration  Min Duration  Avg Duration  Std Dev Duration  Max Duration  CPU Time  Min CPU Time  Avg CPU Time  Std Dev CPU Time  Max CPU Time
* All *                       31  682.45 ms        542 ns      22.01 ms         122.55 ms     682.31 ms       n/a           n/a           n/a               n/a           n/a
└─ semaphore_wait_trap         1  682.31 ms     682.31 ms     682.31 ms               n/a     682.31 ms       n/a           n/a           n/a               n/a           n/a
   └─ semaphore_wait_trap      1  682.31 ms     682.31 ms     682.31 ms               n/a     682.31 ms       n/a           n/a           n/a               n/a           n/a
Run `xctrace show --input "/Users/ryansalim/Developer/TraceLens/.fixtures-raw/all-pillars.trace" --track "HitchyCart (26798)/Main Thread (0xf4499)" --summary "Summary: System Calls" --time-start 8387239083ns --duration 685549250ns` to see this in full.

==============Hang #3==============
Start Time: 00:11.213.641
Duration: 337.58 ms
Hang Type: Microhang

CPU Usage of Main Thread (Sorted by Category Ascending)
Category  Avg CPU Usage  Min CPU Usage  Max CPU Usage  Std Dev CPU Usage
* All *            4.6%           0.0%          70.0%              16.0%
Run `xctrace show --input "/Users/ryansalim/Developer/TraceLens/.fixtures-raw/all-pillars.trace" --track "HitchyCart (26798)/Main Thread (0xf4499)" --summary "Summary: CPU Usage" --time-start 11213641500ns --duration 337583000ns` to see this in full.

Profile of Main Thread (Min Samples = 10, System Libraries Flattened, Sorted by Weight Descending):
|is heaviest|tree level|Weight|Self Weight|Symbol Names|
|---|---|---|---|---|
|*|1|10.00 ms	100,0%|0 s|HitchyCart (26798)|
|*|2|10.00 ms	100,0%|0 s|Main Thread (0xf4499)|
|*|3|10.00 ms	100,0%|0 s|start|
|*|4|10.00 ms	100,0%|0 s|main|
|*|5|10.00 ms	100,0%|0 s|static HitchyCartApp.$main() [inlined]|
|*|6|10.00 ms	100,0%|6.00 ms|static App.main()|
Run `xctrace show --input "/Users/ryansalim/Developer/TraceLens/.fixtures-raw/all-pillars.trace" --track "HitchyCart (26798)/Main Thread (0xf4499)" --calltree "Profile" --time-start 11213641500ns --duration 337583000ns` to see this in full.

Summary of SwiftUI Long Updates: N/A

Summary of OS Signposts: N/A

Summary of System Calls of Main Thread (Duration ≥ 1.00 ms, Sorted by Duration Descending)
Call / Signature      Count   Duration  Min Duration  Avg Duration  Std Dev Duration  Max Duration  CPU Time  Min CPU Time  Avg CPU Time  Std Dev CPU Time  Max CPU Time
* All *                  46  327.85 ms        208 ns       7.13 ms          48.30 ms     327.62 ms       n/a           n/a           n/a               n/a           n/a
└─ mach_msg2_trap        10  327.65 ms       1.04 µs      32.77 ms         103.60 ms     327.62 ms       n/a           n/a           n/a               n/a           n/a
   └─ mach_msg2_trap     10  327.65 ms       1.04 µs      32.77 ms         103.60 ms     327.62 ms       n/a           n/a           n/a               n/a           n/a
Run `xctrace show --input "/Users/ryansalim/Developer/TraceLens/.fixtures-raw/all-pillars.trace" --track "HitchyCart (26798)/Main Thread (0xf4499)" --summary "Summary: System Calls" --time-start 11213641500ns --duration 337583000ns` to see this in full.
