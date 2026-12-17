|is heaviest|tree level|ID|Library Name|Duration|Self Duration|CPU Time|Self CPU Time|Wait Time|Self Wait Time|Symbol Names|
|---|---|---|---|---|---|---|---|---|---|---|
|*|1|2048488:1||18.38 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|HitchyCart (26798)|
|*|2|2048488:2||18.38 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|Main Thread (0xf4499)|
|*|3|2047968:3|libswift_Concurrency.dylib|18.37 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|completeTaskWithClosure(swift::AsyncContext*, swift::SwiftError*)|
|*|4|2047968:4|SwiftUI|18.37 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
|*|5|2047968:5|SwiftUI|18.37 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|specialized thunk for @escaping @isolated(any) @callee_guaranteed @async () -> (@out A)|
|*|6|2047968:6|SwiftUI|18.37 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
|*|7|2047968:7|SwiftUI|18.37 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
|*|8|2047968:8|HitchyCart|18.37 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|0x100ac582d (HitchyCart +0x982d) <29DA8A62-F47A-32CF-8246-85578376DB0F>|
|*|9|2047968:9|HitchyCart|18.37 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|closure #1 in closure #1 in HitchyCartApp.body.getter (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:18)|
|*|10|2047968:10|HitchyCart|18.37 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|ScenarioRunner.runAll() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:62)|
|*|11|1359696:11|HitchyCart|13.00 ms	70,7%|–|–	 NaN%|–|–	 NaN%|–|static PayloadFactory.makeCartPayload(itemCount:) [inlined]|
|*|12|1359696:12|HitchyCart|13.00 ms	70,7%|–|–	 NaN%|–|–	 NaN%|–|specialized static PayloadFactory.makeCartPayload(itemCount:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:112)|
|*|13|1734824:13|Foundation|10.69 ms	58,2%|–|–	 NaN%|–|–	 NaN%|–|dispatch thunk of JSONEncoder.encode<A>(_:)|
|*|14|1734824:14|Foundation|10.69 ms	58,2%|–|–	 NaN%|–|–	 NaN%|–|JSONEncoder.encode<A>(_:)|
|*|15|1735032:15|libswiftCore.dylib|8.47 ms	46,1%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
|*|16|1735032:16|libswiftCore.dylib|8.47 ms	46,1%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
|*|17|1734616:17|libswiftCore.dylib|8.18 ms	44,5%|–|–	 NaN%|–|–	 NaN%|–|_DictionaryStorage.__deallocating_deinit|
|*|18|1734616:18|libswiftCore.dylib|8.18 ms	44,5%|–|–	 NaN%|–|–	 NaN%|–|_DictionaryStorage.deinit|
|*|19|1734616:19|libswiftCore.dylib|8.18 ms	44,5%|–|–	 NaN%|–|–	 NaN%|–|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
|*|20|1734616:20|libswiftCore.dylib|8.18 ms	44,5%|–|–	 NaN%|–|–	 NaN%|–|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
|*|21|1734616:21|libswiftCore.dylib|8.18 ms	44,5%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
|*|22|1734616:22|libswiftCore.dylib|8.18 ms	44,5%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
|*|23|1587872:23|libswiftCore.dylib|8.16 ms	44,4%|–|–	 NaN%|–|–	 NaN%|–|_ContiguousArrayStorage.__deallocating_deinit|
|*|24|1587872:24|libswiftCore.dylib|8.16 ms	44,4%|–|–	 NaN%|–|–	 NaN%|–|swift::swift_cvw_arrayDestroy(swift::OpaqueValue*, unsigned long, unsigned long, swift::TargetMetadata<swift::InProcess> const*)|
|*|25|1587872:25|libswiftCore.dylib|8.16 ms	44,4%|–|–	 NaN%|–|–	 NaN%|–|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
|*|26|1587872:26|libswiftCore.dylib|8.16 ms	44,4%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
|*|27|1587872:27|libswiftCore.dylib|8.16 ms	44,4%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
|*|28|1585272:28|libsystem_malloc.dylib|7.63 ms	41,5%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
|*|29|1585272:29|libsystem_kernel.dylib|7.63 ms	41,5%|7.63 ms|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||28|1587872:28|libswiftCore.dylib|533.15 µs	 2,9%|–|–	 NaN%|–|–	 NaN%|–|_DictionaryStorage.__deallocating_deinit|
||29|1587872:29|libswiftCore.dylib|533.15 µs	 2,9%|–|–	 NaN%|–|–	 NaN%|–|_DictionaryStorage.deinit|
||30|1587872:30|libswiftCore.dylib|533.15 µs	 2,9%|–|–	 NaN%|–|–	 NaN%|–|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||31|1587872:31|libswiftCore.dylib|533.15 µs	 2,9%|–|–	 NaN%|–|–	 NaN%|–|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||32|1587872:32|libswiftCore.dylib|533.15 µs	 2,9%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||33|1587872:33|libswiftCore.dylib|533.15 µs	 2,9%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||34|1587872:34|libsystem_malloc.dylib|533.15 µs	 2,9%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||35|1587872:35|libsystem_kernel.dylib|533.15 µs	 2,9%|533.15 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||23|1734616:23|libsystem_malloc.dylib|21.25 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_free_chunk|
||24|1734616:24|libsystem_kernel.dylib|21.25 µs	 0,1%|21.25 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||17|1734928:17|libsystem_malloc.dylib|283.12 µs	 1,5%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_segment_deallocate|
||18|1734928:18|libsystem_malloc.dylib|283.12 µs	 1,5%|–|–	 NaN%|–|–	 NaN%|–|mvm_deallocate_plat|
||19|1734928:19|libsystem_kernel.dylib|283.12 µs	 1,5%|283.12 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||17|1735032:17|libsystem_malloc.dylib|2.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_metapool_free|
||18|1735032:18|libsystem_kernel.dylib|2.46 µs	 0,0%|2.46 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||17|1734720:17|libsystem_malloc.dylib|1.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||18|1734720:18|libsystem_kernel.dylib|1.71 µs	 0,0%|1.71 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||15|1362920:15|Foundation|2.02 ms	11,0%|–|–	 NaN%|–|–	 NaN%|–|JSONWriter.serializeJSON(_:depth:)|
||16|1362920:16|Foundation|2.02 ms	11,0%|–|–	 NaN%|–|–	 NaN%|–|JSONWriter.serializeObject(_:depth:)|
||17|1362920:17|Foundation|2.02 ms	11,0%|–|–	 NaN%|–|–	 NaN%|–|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||18|1362920:18|Foundation|2.02 ms	11,0%|–|–	 NaN%|–|–	 NaN%|–|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||19|1362920:19|Foundation|1.05 ms	 5,7%|–|–	 NaN%|–|–	 NaN%|–|specialized Array._reserveCapacityAssumingUniqueBuffer(oldCount:)|
||20|1362920:20|Foundation|1.05 ms	 5,7%|–|–	 NaN%|–|–	 NaN%|–|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||21|1363024:21|libswiftCore.dylib|1.05 ms	 5,7%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||22|1363024:22|libswiftCore.dylib|1.05 ms	 5,7%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||23|1363024:23|libsystem_malloc.dylib|1.05 ms	 5,7%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_free_chunk|
||24|1363024:24|libsystem_kernel.dylib|1.05 ms	 5,7%|1.05 ms|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||21|1362920:21|libswiftCore.dylib|3.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||22|1362920:22|libswiftCore.dylib|3.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||23|1362920:23|libsystem_malloc.dylib|3.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_malloc_large_huge|
||24|1362920:24|libsystem_malloc.dylib|3.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||25|1362920:25|libsystem_malloc.dylib|3.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||26|1362920:26|libsystem_malloc.dylib|3.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||27|1362920:27|libsystem_kernel.dylib|3.04 µs	 0,0%|3.04 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||19|1363440:19|Foundation|402.87 µs	 2,2%|–|–	 NaN%|–|–	 NaN%|–|JSONWriter.serializeString(_:)|
||20|1363440:20|Foundation|402.87 µs	 2,2%|–|–	 NaN%|–|–	 NaN%|–|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||21|1361984:21|libswiftCore.dylib|399.29 µs	 2,2%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||22|1361984:22|libswiftCore.dylib|399.29 µs	 2,2%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||23|1361984:23|libsystem_malloc.dylib|208.79 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_chunk_free|
||24|1361984:24|libsystem_kernel.dylib|208.79 µs	 1,1%|208.79 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||23|1363544:23|libsystem_malloc.dylib|106.58 µs	 0,6%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_segment_deallocate|
||24|1363544:24|libsystem_malloc.dylib|106.58 µs	 0,6%|–|–	 NaN%|–|–	 NaN%|–|mvm_deallocate_plat|
||25|1363544:25|libsystem_kernel.dylib|106.58 µs	 0,6%|106.58 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||23|1362608:23|libsystem_malloc.dylib|76.71 µs	 0,4%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_free_chunk|
||24|1362608:24|libsystem_kernel.dylib|76.71 µs	 0,4%|76.71 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||23|1363648:23|libsystem_malloc.dylib|7.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_metapool_free|
||24|1363648:24|libsystem_kernel.dylib|7.21 µs	 0,0%|7.21 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||21|1363440:21|libswiftCore.dylib|3.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||22|1363440:22|libswiftCore.dylib|3.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||23|1363440:23|libsystem_malloc.dylib|3.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_malloc_large_huge|
||24|1363440:24|libsystem_malloc.dylib|3.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||25|1363440:25|libsystem_malloc.dylib|3.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||26|1363440:26|libsystem_malloc.dylib|3.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||27|1363440:27|libsystem_kernel.dylib|3.58 µs	 0,0%|3.58 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||19|1362296:19|Foundation|293.12 µs	 1,6%|–|–	 NaN%|–|–	 NaN%|–|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||20|1362296:20|Foundation|293.12 µs	 1,6%|–|–	 NaN%|–|–	 NaN%|–|JSONWriter.serializeString(_:)|
||21|1362192:21|Foundation|278.71 µs	 1,5%|–|–	 NaN%|–|–	 NaN%|–|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||22|1362192:22|libswiftCore.dylib|278.71 µs	 1,5%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||23|1362192:23|libswiftCore.dylib|278.71 µs	 1,5%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||24|1362192:24|libsystem_malloc.dylib|222.38 µs	 1,2%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_free_block_to_small_chunk|
||25|1362192:25|libsystem_kernel.dylib|222.38 µs	 1,2%|222.38 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||24|1362088:24|libsystem_malloc.dylib|56.33 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_chunk_free|
||25|1362088:25|libsystem_kernel.dylib|56.33 µs	 0,3%|56.33 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||21|1362296:21|Foundation|14.42 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|specialized Array.append<A>(contentsOf:)|
||22|1362296:22|Foundation|14.42 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||23|1362296:23|libswiftCore.dylib|14.42 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||24|1362296:24|libswiftCore.dylib|14.42 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||25|1362296:25|libsystem_malloc.dylib|14.42 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_free_chunk|
||26|1362296:26|libsystem_kernel.dylib|14.42 µs	 0,1%|14.42 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||19|1363128:19|Foundation|260.83 µs	 1,4%|–|–	 NaN%|–|–	 NaN%|–|specialized Array.append<A>(contentsOf:)|
||20|1363128:20|Foundation|260.83 µs	 1,4%|–|–	 NaN%|–|–	 NaN%|–|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||21|1363336:21|libswiftCore.dylib|258.88 µs	 1,4%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||22|1363336:22|libswiftCore.dylib|258.88 µs	 1,4%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||23|1363232:23|libsystem_malloc.dylib|197.67 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_segment_deallocate|
||24|1363232:24|libsystem_malloc.dylib|197.67 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|mvm_deallocate_plat|
||25|1363232:25|libsystem_kernel.dylib|197.67 µs	 1,1%|197.67 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||23|1362504:23|libsystem_malloc.dylib|33.96 µs	 0,2%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_free_chunk|
||24|1362504:24|libsystem_kernel.dylib|33.96 µs	 0,2%|33.96 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||23|1363336:23|libsystem_malloc.dylib|27.25 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|xzm_metapool_free|
||24|1363336:24|libsystem_kernel.dylib|27.25 µs	 0,1%|27.25 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||21|1363128:21|libswiftCore.dylib|1.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||22|1363128:22|libswiftCore.dylib|1.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||23|1363128:23|libsystem_malloc.dylib|1.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_malloc_large_huge|
||24|1363128:24|libsystem_malloc.dylib|1.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||25|1363128:25|libsystem_malloc.dylib|1.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||26|1363128:26|libsystem_malloc.dylib|1.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||27|1363128:27|libsystem_kernel.dylib|1.96 µs	 0,0%|1.96 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||19|1362712:19|Foundation|13.46 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|specialized Array.append<A>(contentsOf:)|
||20|1362712:20|Foundation|13.46 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||21|1362816:21|libswiftCore.dylib|10.21 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||22|1362816:22|libswiftCore.dylib|10.21 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||23|1362816:23|libsystem_malloc.dylib|10.21 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_free_chunk|
||24|1362816:24|libsystem_kernel.dylib|10.21 µs	 0,1%|10.21 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||21|1362712:21|libswiftCore.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||22|1362712:22|libswiftCore.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||23|1362712:23|libsystem_malloc.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_malloc_large_huge|
||24|1362712:24|libsystem_malloc.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||25|1362712:25|libsystem_malloc.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment_and_chunk|
||26|1362712:26|libsystem_malloc.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||27|1362712:27|libsystem_malloc.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||28|1362712:28|libsystem_kernel.dylib|3.25 µs	 0,0%|3.25 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||15|1361880:15|Foundation|201.04 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|specialized __JSONEncoder.wrapGeneric<A, B>(_:for:)|
||16|1361880:16|libswiftCore.dylib|201.04 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|dispatch thunk of Encodable.encode(to:)|
||17|1361880:17|HitchyCart|201.04 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for Encodable.encode(to:) in conformance CartResponse|
||18|1361880:18|HitchyCart|201.04 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|CartResponse.encode(to:)|
||19|1361880:19|libswiftCore.dylib|201.04 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|KeyedEncodingContainer.encode<A>(_:forKey:)|
||20|1361880:20|libswiftCore.dylib|201.04 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|_KeyedEncodingContainerBox.encode<A, B>(_:forKey:)|
||21|1361880:21|Foundation|201.04 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for KeyedEncodingContainerProtocol.encode<A>(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||22|1361880:22|Foundation|201.04 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|_JSONKeyedEncodingContainer.encode<A>(_:forKey:)|
||23|1361880:23|Foundation|201.04 µs	 1,1%|–|–	 NaN%|–|–	 NaN%|–|__JSONEncoder.wrapGeneric<A, B>(_:for:)|
||24|1360528:24|libswiftCore.dylib|153.54 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|dispatch thunk of Encodable.encode(to:)|
||25|1360528:25|libswiftCore.dylib|153.54 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for Encodable.encode(to:) in conformance <A> [A]|
||26|1360528:26|libswiftCore.dylib|153.54 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|Array<A>.encode(to:)|
||27|1360528:27|Foundation|153.54 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for UnkeyedEncodingContainer.encode<A>(_:) in conformance _JSONUnkeyedEncodingContainer|
||28|1360528:28|Foundation|153.54 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|_JSONUnkeyedEncodingContainer.encode<A>(_:)|
||29|1359800:29|Foundation|107.50 µs	 0,6%|–|–	 NaN%|–|–	 NaN%|–|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||30|1359800:30|libswiftCore.dylib|107.50 µs	 0,6%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||31|1359800:31|libswiftCore.dylib|107.50 µs	 0,6%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||32|1360112:32|libsystem_malloc.dylib|79.79 µs	 0,4%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_free_chunk|
||33|1360112:33|libsystem_kernel.dylib|79.79 µs	 0,4%|79.79 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||32|1359800:32|libsystem_malloc.dylib|27.71 µs	 0,2%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_free_block_to_small_chunk|
||33|1359800:33|libsystem_kernel.dylib|27.71 µs	 0,2%|27.71 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||29|1360528:29|Foundation|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|specialized __JSONEncoder.wrapGeneric<A, B>(_:for:)|
||30|1360528:30|libswiftCore.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|dispatch thunk of Encodable.encode(to:)|
||31|1360528:31|HitchyCart|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for Encodable.encode(to:) in conformance CartItem|
||32|1360528:32|HitchyCart|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|CartItem.encode(to:)|
||33|1360528:33|libswiftCore.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|KeyedEncodingContainer.encode<A>(_:forKey:)|
||34|1360528:34|libswiftCore.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_KeyedEncodingContainerBox.encode<A, B>(_:forKey:)|
||35|1360528:35|Foundation|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for KeyedEncodingContainerProtocol.encode<A>(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||36|1360528:36|Foundation|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_JSONKeyedEncodingContainer.encode<A>(_:forKey:)|
||37|1360528:37|Foundation|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|__JSONEncoder.wrapGeneric<A, B>(_:for:)|
||38|1360528:38|Foundation|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|__JSONEncoder.takeValue()|
||39|1360528:39|Foundation|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|JSONFuture.RefObject.values.getter|
||40|1360528:40|libswiftCore.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|static _DictionaryStorage.allocate(scale:age:seed:)|
||41|1360528:41|libswiftCore.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||42|1360528:42|libswiftCore.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||43|1360528:43|libsystem_malloc.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_malloc_tiny|
||44|1360528:44|libsystem_malloc.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_malloc_freelist_outlined|
||45|1360528:45|libsystem_malloc.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_find_and_malloc_from_freelist_chunk|
||46|1360528:46|libsystem_malloc.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||47|1360528:47|libsystem_malloc.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment_and_chunk|
||48|1360528:48|libsystem_malloc.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||49|1360528:49|libsystem_malloc.dylib|46.04 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||50|1360528:50|libsystem_kernel.dylib|46.04 µs	 0,3%|46.04 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||24|1361880:24|Foundation|47.50 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|__JSONEncoder.takeValue()|
||25|1361880:25|libswiftCore.dylib|47.50 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||26|1361880:26|libswiftCore.dylib|47.50 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||27|1361880:27|Foundation|47.50 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||28|1361880:28|libswiftCore.dylib|47.50 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||29|1361880:29|libswiftCore.dylib|47.50 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||30|1361880:30|libsystem_malloc.dylib|47.50 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_free_chunk|
||31|1361880:31|libsystem_kernel.dylib|47.50 µs	 0,3%|47.50 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||15|1734824:15|Foundation|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__DataStorage.init(bytes:length:)|
||16|1734824:16|libsystem_malloc.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_malloc_large_huge|
||17|1734824:17|libsystem_malloc.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||18|1734824:18|libsystem_malloc.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||19|1734824:19|libsystem_malloc.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||20|1734824:20|libsystem_kernel.dylib|2.58 µs	 0,0%|2.58 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||13|1887704:13|libswiftCore.dylib|2.29 ms	12,5%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||14|1887704:14|libswiftCore.dylib|2.29 ms	12,5%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||15|1736488:15|libswiftCore.dylib|2.11 ms	11,5%|–|–	 NaN%|–|–	 NaN%|–|_ContiguousArrayStorage.__deallocating_deinit|
||16|1736488:16|libswiftCore.dylib|2.11 ms	11,5%|–|–	 NaN%|–|–	 NaN%|–|swift_arrayDestroy|
||17|1736904:17|libswiftCore.dylib|1.27 ms	 6,9%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||18|1736904:18|libswiftCore.dylib|1.27 ms	 6,9%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||19|1736904:19|libsystem_malloc.dylib|1.27 ms	 6,9%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||20|1736904:20|libsystem_kernel.dylib|1.27 ms	 6,9%|1.27 ms|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||17|1736488:17|HitchyCart|839.19 µs	 4,6%|–|–	 NaN%|–|–	 NaN%|–|destroy for CartItem|
||18|1736488:18|libswiftCore.dylib|839.19 µs	 4,6%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||19|1736488:19|libswiftCore.dylib|839.19 µs	 4,6%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||20|1736488:20|libsystem_malloc.dylib|839.19 µs	 4,6%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||21|1736488:21|libsystem_kernel.dylib|839.19 µs	 4,6%|839.19 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||15|1887600:15|libsystem_malloc.dylib|156.08 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_segment_deallocate|
||16|1887600:16|libsystem_malloc.dylib|156.08 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|mvm_deallocate_plat|
||17|1887600:17|libsystem_kernel.dylib|156.08 µs	 0,8%|156.08 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||15|1358968:15|libsystem_malloc.dylib|17.21 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||16|1358968:16|libsystem_kernel.dylib|17.21 µs	 0,1%|17.21 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||15|1887704:15|libsystem_malloc.dylib|3.08 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_metapool_free|
||16|1887704:16|libsystem_kernel.dylib|3.08 µs	 0,0%|3.08 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||13|1359072:13|HitchyCart|10.04 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|specialized Dictionary.init(dictionaryLiteral:) [inlined]|
||14|1359072:14|HitchyCart|10.04 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|specialized Dictionary.init(dictionaryLiteral:)|
||15|1359072:15|HitchyCart|10.04 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|specialized _NativeDictionary.init(capacity:) [inlined]|
||16|1359072:16|libswiftCore.dylib|10.04 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|static _DictionaryStorage.allocate(scale:age:seed:)|
||17|1359072:17|libswiftCore.dylib|10.04 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||18|1359072:18|libswiftCore.dylib|10.04 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||19|1359488:19|libsystem_malloc.dylib|6.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_thread_cache_fill_and_malloc|
||20|1359488:20|libsystem_malloc.dylib|6.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_find_and_malloc_from_freelist_chunk|
||21|1359488:21|libsystem_malloc.dylib|6.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||22|1359488:22|libsystem_malloc.dylib|6.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment_and_chunk|
||23|1359488:23|libsystem_malloc.dylib|6.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||24|1359488:24|libsystem_malloc.dylib|6.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||25|1359488:25|libsystem_kernel.dylib|6.21 µs	 0,0%|6.21 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||19|1359072:19|libsystem_malloc.dylib|3.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_malloc_tiny|
||20|1359072:20|libsystem_malloc.dylib|3.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_malloc_freelist_outlined|
||21|1359072:21|libsystem_malloc.dylib|3.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_find_and_malloc_from_freelist_chunk|
||22|1359072:22|libsystem_malloc.dylib|3.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||23|1359072:23|libsystem_malloc.dylib|3.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment_and_chunk|
||24|1359072:24|libsystem_malloc.dylib|3.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||25|1359072:25|libsystem_malloc.dylib|3.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||26|1359072:26|libsystem_kernel.dylib|3.83 µs	 0,0%|3.83 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||13|1359696:13|HitchyCart|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized DefaultStringInterpolation.appendInterpolation<A>(_:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||14|1359696:14|libswiftCore.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_StringGuts.append(_:)|
||15|1359696:15|libswiftCore.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_StringGuts.prepareForAppendInPlace(totalCount:otherUTF8Count:)|
||16|1359696:16|libswiftCore.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_allocateStringStorage(codeUnitCapacity:precalculatedUTF16Count:)|
||17|1359696:17|libswiftCore.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||18|1359696:18|libswiftCore.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||19|1359696:19|libsystem_malloc.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_thread_cache_fill_and_malloc|
||20|1359696:20|libsystem_malloc.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_find_and_malloc_from_freelist_chunk|
||21|1359696:21|libsystem_malloc.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||22|1359696:22|libsystem_malloc.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment_and_chunk|
||23|1359696:23|libsystem_malloc.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||24|1359696:24|libsystem_malloc.dylib|3.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||25|1359696:25|libsystem_kernel.dylib|3.50 µs	 0,0%|3.50 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||13|1359384:13|HitchyCart|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|DefaultStringInterpolation.init(literalCapacity:interpolationCount:) [inlined]|
||14|1359384:14|HitchyCart|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|static String._createEmpty(withInitialCapacity:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||15|1359384:15|libswiftCore.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_StringGuts.grow(_:)|
||16|1359384:16|libswiftCore.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_allocateStringStorage(codeUnitCapacity:precalculatedUTF16Count:)|
||17|1359384:17|libswiftCore.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||18|1359384:18|libswiftCore.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||19|1359384:19|libsystem_malloc.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_thread_cache_fill_and_malloc|
||20|1359384:20|libsystem_malloc.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_find_and_malloc_from_freelist_chunk|
||21|1359384:21|libsystem_malloc.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||22|1359384:22|libsystem_malloc.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment_and_chunk|
||23|1359384:23|libsystem_malloc.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||24|1359384:24|libsystem_malloc.dylib|3.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||25|1359384:25|libsystem_kernel.dylib|3.38 µs	 0,0%|3.38 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||13|1358864:13|HitchyCart|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized Array.reserveCapacity(_:) [inlined]|
||14|1358864:14|HitchyCart|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized Array._reserveCapacityImpl(minimumCapacity:growForAppend:) [inlined]|
||15|1358864:15|HitchyCart|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized Array._createNewBuffer(bufferIsUnique:minimumCapacity:growForAppend:) [inlined]|
||16|1358864:16|HitchyCart|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||17|1358864:17|HitchyCart|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized _ContiguousArrayBuffer.init(_uninitializedCount:minimumCapacity:) [inlined]|
||18|1358864:18|libswiftCore.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||19|1358864:19|libswiftCore.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||20|1358864:20|libsystem_malloc.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_malloc_large_huge|
||21|1358864:21|libsystem_malloc.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||22|1358864:22|libsystem_malloc.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||23|1358864:23|libsystem_malloc.dylib|2.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||24|1358864:24|libsystem_kernel.dylib|2.58 µs	 0,0%|2.58 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||11|1889264:11|HitchyCart|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|CartViewModel.handlePayload(_:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:118)|
||12|1889264:12|HitchyCart|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|static FeedMapper.parseCartResponse(_:) [inlined]|
||13|1889264:13|HitchyCart|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|specialized static FeedMapper.parseCartResponse(_:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:126)|
||14|1889264:14|Foundation|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|dispatch thunk of JSONDecoder.decode<A>(_:from:)|
||15|1889264:15|Foundation|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|JSONDecoder.decode<A>(_:from:)|
||16|1889264:16|Foundation|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||17|1889264:17|Foundation|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|partial apply for closure #1 in static JSONDecoder.withUTF8Representation<A>(of:_:)|
||18|1889264:18|Foundation|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|closure #1 in static JSONDecoder.withUTF8Representation<A>(of:_:)|
||19|1889264:19|Foundation|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|partial apply for closure #1 in JSONDecoder._decode<A>(_:from:)|
||20|1889264:20|Foundation|2.90 ms	15,8%|–|–	 NaN%|–|–	 NaN%|–|closure #1 in JSONDecoder._decode<A>(_:from:)|
||21|1889784:21|libswiftCore.dylib|1.74 ms	 9,5%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||22|1889784:22|libswiftCore.dylib|1.74 ms	 9,5%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||23|1889784:23|Foundation|1.74 ms	 9,5%|–|–	 NaN%|–|–	 NaN%|–|JSONDecoderImpl.__deallocating_deinit|
||24|1889784:24|libswiftCore.dylib|1.74 ms	 9,5%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||25|1889784:25|libswiftCore.dylib|1.74 ms	 9,5%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||26|1889784:26|Foundation|1.74 ms	 9,5%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||27|1889784:27|Foundation|1.74 ms	 9,5%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||28|1889784:28|libswiftCore.dylib|1.74 ms	 9,5%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||29|1889784:29|libswiftCore.dylib|1.74 ms	 9,5%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||30|1889680:30|libsystem_malloc.dylib|1.73 ms	 9,4%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_segment_deallocate|
||31|1889680:31|libsystem_malloc.dylib|1.73 ms	 9,4%|–|–	 NaN%|–|–	 NaN%|–|mvm_deallocate_plat|
||32|1889680:32|libsystem_kernel.dylib|1.73 ms	 9,4%|1.73 ms|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||30|1889784:30|libsystem_malloc.dylib|7.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_metapool_free|
||31|1889784:31|libsystem_kernel.dylib|7.17 µs	 0,0%|7.17 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||21|1887912:21|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scan()|
||22|1887912:22|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanValue()|
||23|1887912:23|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanObject()|
||24|1887912:24|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanObject(withoutBraces:)|
||25|1887912:25|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner._scanObjectLoop(withoutBraces:count:done:)|
||26|1887912:26|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanValue()|
||27|1887912:27|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanArray()|
||28|1887912:28|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanObject()|
||29|1887912:29|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanObject(withoutBraces:)|
||30|1887912:30|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner._scanObjectLoop(withoutBraces:count:done:)|
||31|1887912:31|Foundation|994.58 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanValue()|
||32|1888016:32|Foundation|989.25 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanNumber()|
||33|1888016:33|Foundation|989.25 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|specialized Array.append<A>(contentsOf:)|
||34|1888016:34|Foundation|989.25 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||35|1888224:35|libswiftCore.dylib|985.25 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||36|1888224:36|libswiftCore.dylib|985.25 µs	 5,4%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||37|1888120:37|libsystem_malloc.dylib|982.12 µs	 5,3%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_segment_deallocate|
||38|1888120:38|libsystem_malloc.dylib|982.12 µs	 5,3%|–|–	 NaN%|–|–	 NaN%|–|mvm_deallocate_plat|
||39|1888120:39|libsystem_kernel.dylib|982.12 µs	 5,3%|982.12 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||37|1888224:37|libsystem_malloc.dylib|3.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_metapool_free|
||38|1888224:38|libsystem_kernel.dylib|3.12 µs	 0,0%|3.12 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||35|1888016:35|libswiftCore.dylib|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||36|1888016:36|libswiftCore.dylib|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||37|1888016:37|libsystem_malloc.dylib|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_malloc_large_huge|
||38|1888016:38|libsystem_malloc.dylib|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||39|1888016:39|libsystem_malloc.dylib|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||40|1888016:40|libsystem_malloc.dylib|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||41|1888016:41|libsystem_kernel.dylib|4.00 µs	 0,0%|4.00 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||32|1887912:32|Foundation|5.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanObject()|
||33|1887912:33|Foundation|5.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanObject(withoutBraces:)|
||34|1887912:34|Foundation|5.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner._scanObjectLoop(withoutBraces:count:done:)|
||35|1887912:35|Foundation|5.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|JSONScanner.scanString()|
||36|1887912:36|Foundation|5.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||37|1887912:37|Foundation|5.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||38|1887808:38|libswiftCore.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||39|1887808:39|libswiftCore.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||40|1887808:40|libsystem_malloc.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_malloc_large_huge|
||41|1887808:41|libsystem_malloc.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||42|1887808:42|libsystem_malloc.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||43|1887808:43|libsystem_malloc.dylib|3.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||44|1887808:44|libsystem_kernel.dylib|3.25 µs	 0,0%|3.25 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||38|1887912:38|libswiftCore.dylib|2.08 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||39|1887912:39|libswiftCore.dylib|2.08 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||40|1887912:40|libsystem_malloc.dylib|2.08 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_free_block_to_small_chunk|
||41|1887912:41|libsystem_kernel.dylib|2.08 µs	 0,0%|2.08 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||21|1889264:21|Foundation|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|partial apply for closure #1 in JSONDecoder.decode<A>(_:from:)|
||22|1889264:22|Foundation|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|specialized JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||23|1889264:23|libswiftCore.dylib|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|dispatch thunk of Decodable.init(from:)|
||24|1889264:24|HitchyCart|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for Decodable.init(from:) in conformance CartResponse|
||25|1889264:25|HitchyCart|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|CartResponse.init(from:) [inlined]|
||26|1889264:26|HitchyCart|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|specialized CartResponse.init(from:)|
||27|1889264:27|libswiftCore.dylib|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|KeyedDecodingContainer.decode<A>(_:forKey:)|
||28|1889264:28|libswiftCore.dylib|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|_KeyedDecodingContainerBox.decode<A, B>(_:forKey:)|
||29|1889264:29|Foundation|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for KeyedDecodingContainerProtocol.decode<A>(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||30|1889264:30|Foundation|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||31|1889264:31|Foundation|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|JSONDecoderImpl.KeyedContainer.decode<A>(_:forKey:)|
||32|1889264:32|Foundation|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||33|1889264:33|libswiftCore.dylib|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|dispatch thunk of Decodable.init(from:)|
||34|1889264:34|libswiftCore.dylib|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for Decodable.init(from:) in conformance <A> [A]|
||35|1889264:35|libswiftCore.dylib|160.58 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|Array<A>.init(from:)|
||36|1889056:36|libswiftCore.dylib|158.04 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|Array.append(_:)|
||37|1889056:37|libswiftCore.dylib|158.04 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|Array._reserveCapacityAssumingUniqueBuffer(oldCount:)|
||38|1889056:38|libswiftCore.dylib|158.04 µs	 0,9%|–|–	 NaN%|–|–	 NaN%|–|_ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||39|1888328:39|libswiftCore.dylib|153.33 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||40|1888328:40|libswiftCore.dylib|153.33 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||41|1889472:41|libsystem_malloc.dylib|86.04 µs	 0,5%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_segment_deallocate|
||42|1889472:42|libsystem_malloc.dylib|86.04 µs	 0,5%|–|–	 NaN%|–|–	 NaN%|–|mvm_deallocate_plat|
||43|1889472:43|libsystem_kernel.dylib|86.04 µs	 0,5%|86.04 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||41|1888744:41|libsystem_malloc.dylib|61.71 µs	 0,3%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_free_chunk|
||42|1888744:42|libsystem_kernel.dylib|61.71 µs	 0,3%|61.71 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||41|1888328:41|libsystem_malloc.dylib|3.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_free_block_to_small_chunk|
||42|1888328:42|libsystem_kernel.dylib|3.79 µs	 0,0%|3.79 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||41|1889576:41|libsystem_malloc.dylib|1.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_metapool_free|
||42|1889576:42|libsystem_kernel.dylib|1.79 µs	 0,0%|1.79 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||39|1889056:39|libswiftCore.dylib|4.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||40|1889056:40|libswiftCore.dylib|4.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||41|1889056:41|libsystem_malloc.dylib|4.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_malloc_large_huge|
||42|1889056:42|libsystem_malloc.dylib|4.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||43|1889056:43|libsystem_malloc.dylib|4.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||44|1889056:44|libsystem_malloc.dylib|4.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||45|1889056:45|libsystem_kernel.dylib|4.71 µs	 0,0%|4.71 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||36|1889264:36|Foundation|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for UnkeyedDecodingContainer.decode<A>(_:) in conformance JSONDecoderImpl.UnkeyedContainer|
||37|1889264:37|Foundation|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|JSONDecoderImpl.UnkeyedContainer.decode<A>(_:)|
||38|1889264:38|Foundation|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||39|1889264:39|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|dispatch thunk of Decodable.init(from:)|
||40|1889264:40|HitchyCart|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for Decodable.init(from:) in conformance CartItem|
||41|1889264:41|HitchyCart|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CartItem.init(from:) [inlined]|
||42|1889264:42|HitchyCart|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized CartItem.init(from:)|
||43|1889264:43|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|KeyedDecodingContainer.decode<A>(_:forKey:)|
||44|1889264:44|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_KeyedDecodingContainerBox.decode<A, B>(_:forKey:)|
||45|1889264:45|Foundation|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for KeyedDecodingContainerProtocol.decode<A>(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||46|1889264:46|Foundation|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||47|1889264:47|Foundation|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|JSONDecoderImpl.KeyedContainer.decode<A>(_:forKey:)|
||48|1889264:48|Foundation|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||49|1889264:49|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|dispatch thunk of Decodable.init(from:)|
||50|1889264:50|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|protocol witness for Decodable.init(from:) in conformance <A> [A]|
||51|1889264:51|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|Array<A>.init(from:)|
||52|1889264:52|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|Array.append(_:)|
||53|1889264:53|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|Array._reserveCapacityAssumingUniqueBuffer(oldCount:)|
||54|1889264:54|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|1889264:55|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_allocObject|
||56|1889264:56|libswiftCore.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_slowAlloc|
||57|1889264:57|libsystem_malloc.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_thread_cache_fill_and_malloc|
||58|1889264:58|libsystem_malloc.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_xzone_find_and_malloc_from_freelist_chunk|
||59|1889264:59|libsystem_malloc.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_segment_group_alloc_chunk|
||60|1889264:60|libsystem_malloc.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment_and_chunk|
||61|1889264:61|libsystem_malloc.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_alloc_segment|
||62|1889264:62|libsystem_malloc.dylib|2.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mvm_allocate_pages_plat|
||63|1889264:63|libsystem_kernel.dylib|2.54 µs	 0,0%|2.54 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_map_trap [disassembly]|
||11|2047968:11|libswiftCore.dylib|2.47 ms	13,5%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||12|2047968:12|libswiftCore.dylib|2.47 ms	13,5%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||13|1898000:13|libswiftCore.dylib|2.31 ms	12,6%|–|–	 NaN%|–|–	 NaN%|–|_ContiguousArrayStorage.__deallocating_deinit|
||14|1898000:14|libswiftCore.dylib|2.31 ms	12,6%|–|–	 NaN%|–|–	 NaN%|–|swift_arrayDestroy|
||15|1898000:15|libswiftCore.dylib|1.20 ms	 6,5%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||16|1898000:16|libswiftCore.dylib|1.20 ms	 6,5%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||17|1898000:17|libsystem_malloc.dylib|1.20 ms	 6,5%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||18|1898000:18|libsystem_kernel.dylib|1.20 ms	 6,5%|1.20 ms|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||15|1890616:15|HitchyCart|1.11 ms	 6,0%|–|–	 NaN%|–|–	 NaN%|–|destroy for CartItem|
||16|1890616:16|libswiftCore.dylib|1.11 ms	 6,0%|–|–	 NaN%|–|–	 NaN%|–|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||17|1890616:17|libswiftCore.dylib|1.11 ms	 6,0%|–|–	 NaN%|–|–	 NaN%|–|_swift_release_dealloc|
||18|1890616:18|libsystem_malloc.dylib|1.11 ms	 6,0%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||19|1890616:19|libsystem_kernel.dylib|1.11 ms	 6,0%|1.11 ms|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||13|2047864:13|libsystem_malloc.dylib|156.12 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|_xzm_segment_group_segment_deallocate|
||14|2047864:14|libsystem_malloc.dylib|156.12 µs	 0,8%|–|–	 NaN%|–|–	 NaN%|–|mvm_deallocate_plat|
||15|2047864:15|libsystem_kernel.dylib|156.12 µs	 0,8%|156.12 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||13|2047968:13|libsystem_malloc.dylib|3.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|xzm_metapool_free|
||14|2047968:14|libsystem_kernel.dylib|3.21 µs	 0,0%|3.21 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||3|2048488:3|dyld|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|start [disassembly]|
||4|2048488:4|dyld_sim|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|start_sim [disassembly]|
||5|2048488:5|HitchyCart|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|main (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||6|2048488:6|HitchyCart|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|static HitchyCartApp.$main() [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||7|2048488:7|SwiftUI|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|static App.main()|
||8|2048488:8|SwiftUI|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|runApp<A>(_:)|
||9|2048488:9|SwiftUI|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|closure #1 in KitRendererCommon(_:)|
||10|2048488:10|UIKitCore|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|UIApplicationMain|
||11|2048488:11|GraphicsServices|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|GSEventRunModal|
||12|2048488:12|CoreFoundation|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_CFRunLoopRunSpecificWithOptions|
||13|2048488:13|CoreFoundation|8.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopRun|
||14|2048072:14|CoreFoundation|4.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRUNLOOP_IS_SERVICING_THE_MAIN_DISPATCH_QUEUE__|
||15|2048072:15|libdispatch.dylib|4.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_main_queue_callback_4CF|
||16|2048072:16|libdispatch.dylib|4.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_main_queue_drain|
||17|2048072:17|libswift_Concurrency.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||18|2048072:18|libswift_Concurrency.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||19|2048072:19|libswift_Concurrency.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||20|2048072:20|libswift_Concurrency.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_task_enqueueGlobalImpl|
||21|2048072:21|libdispatch.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_root_queue_poke_slow|
||22|2048072:22|libsystem_pthread.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_pthread_workqueue_add_cooperativethreads [disassembly]|
||23|2048072:23|libsystem_kernel.dylib|3.75 µs	 0,0%|3.75 µs|–	 NaN%|–|–	 NaN%|–|__workq_kernreturn [disassembly]|
||17|2048176:17|libsystem_pthread.dylib|1.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_pthread_qos_override_end_direct [disassembly]|
||18|2048176:18|libsystem_kernel.dylib|1.21 µs	 0,0%|1.21 µs|–	 NaN%|–|–	 NaN%|–|__bsdthread_ctl [disassembly]|
||14|2048280:14|CoreFoundation|1.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopDoSources0|
||15|2048280:15|CoreFoundation|1.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopDoSource0|
||16|2048280:16|CoreFoundation|1.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE0_PERFORM_FUNCTION__|
||17|2048280:17|UpdateCycle|1.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|UC::DriverCore::continueProcessing()|
||18|2048280:18|libsystem_kernel.dylib|1.38 µs	 0,0%|1.38 µs|–	 NaN%|–|–	 NaN%|–|mk_timer_arm_leeway [disassembly]|
||14|2048384:14|libsystem_kernel.dylib|1.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_insert_member [disassembly]|
||15|2048384:15|libsystem_kernel.dylib|1.21 µs	 0,0%|1.21 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_insert_member_trap [disassembly]|
||14|1358760:14|libsystem_kernel.dylib|667 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_extract_member [disassembly]|
||15|1358760:15|libsystem_kernel.dylib|667 ns	 0,0%|667 ns|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_extract_member_trap [disassembly]|
||14|2048488:14|CoreFoundation|250 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopServiceMachPort|
||15|2048488:15|libsystem_kernel.dylib|250 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||16|2048488:16|libsystem_kernel.dylib|250 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||17|2048488:17|libsystem_kernel.dylib|250 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||18|2048488:18|libsystem_kernel.dylib|250 ns	 0,0%|250 ns|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
