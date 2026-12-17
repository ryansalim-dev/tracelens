|is heaviest|tree level|ID|Library Name|Duration|Self Duration|CPU Time|Self CPU Time|Wait Time|Self Wait Time|Symbol Names|
|---|---|---|---|---|---|---|---|---|---|---|
|*|1|2203344:1||682.45 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|HitchyCart (26798)|
|*|2|2203344:2||682.45 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|Main Thread (0xf4499)|
|*|3|2203344:3|libswift_Concurrency.dylib|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|completeTaskWithClosure(swift::AsyncContext*, swift::SwiftError*)|
|*|4|2203344:4|SwiftUI|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
|*|5|2203344:5|SwiftUI|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|specialized thunk for @escaping @isolated(any) @callee_guaranteed @async () -> (@out A)|
|*|6|2203344:6|SwiftUI|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
|*|7|2203344:7|SwiftUI|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
|*|8|2203344:8|HitchyCart|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|0x100ac582d (HitchyCart +0x982d) <29DA8A62-F47A-32CF-8246-85578376DB0F>|
|*|9|2203344:9|HitchyCart|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|closure #1 in closure #1 in HitchyCartApp.body.getter (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:18)|
|*|10|2203344:10|HitchyCart|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|ScenarioRunner.runAll() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:72)|
|*|11|2203344:11|HitchyCart|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|static PricingClient.fetchPricesBlocking() [inlined]|
|*|12|2203344:12|HitchyCart|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|specialized static PricingClient.fetchPricesBlocking() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:153)|
|*|13|2203448:13|libdispatch.dylib|682.32 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_semaphore_wait_slow|
|*|14|2204696:14|libsystem_kernel.dylib|682.31 ms	100,0%|682.31 ms|–	 NaN%|–|–	 NaN%|–|semaphore_wait_trap [disassembly]|
||14|2203448:14|libdispatch.dylib|4.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_sema4_create_slow|
||15|2203448:15|libsystem_kernel.dylib|4.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|semaphore_create [disassembly]|
||16|2203448:16|libsystem_kernel.dylib|4.29 µs	 0,0%|4.29 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||13|2203344:13|libswiftDispatch.dylib|4.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|OS_dispatch_queue.asyncAfterUnsafe(deadline:qos:flags:execute:)|
||14|2203344:14|libswiftDispatch.dylib|4.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_swift_dispatch_after|
||15|2203344:15|libdispatch.dylib|4.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|dispatch_after|
||16|2203344:16|libdispatch.dylib|4.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_mgr_queue_push|
||17|2203344:17|libdispatch.dylib|4.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_event_loop_poke|
||18|2203344:18|libdispatch.dylib|4.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_kq_drain|
||19|2203344:19|libsystem_kernel.dylib|4.04 µs	 0,0%|4.04 µs|–	 NaN%|–|–	 NaN%|–|kevent_qos [disassembly]|
||3|2206048:3|dyld|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|start [disassembly]|
||4|2206048:4|dyld_sim|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|start_sim [disassembly]|
||5|2206048:5|HitchyCart|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|main (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||6|2206048:6|HitchyCart|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|static HitchyCartApp.$main() [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||7|2206048:7|SwiftUI|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|static App.main()|
||8|2206048:8|SwiftUI|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|runApp<A>(_:)|
||9|2206048:9|SwiftUI|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|closure #1 in KitRendererCommon(_:)|
||10|2206048:10|UIKitCore|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|UIApplicationMain|
||11|2206048:11|GraphicsServices|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|GSEventRunModal|
||12|2206048:12|CoreFoundation|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_CFRunLoopRunSpecificWithOptions|
||13|2206048:13|CoreFoundation|129.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopRun|
||14|2209480:14|CoreFoundation|108.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopDoSources0|
||15|2209480:15|CoreFoundation|108.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopDoSource0|
||16|2206152:16|CoreFoundation|106.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE0_PERFORM_FUNCTION__|
||17|2206152:17|UpdateCycle|106.58 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|UC::DriverCore::continueProcessing()|
||18|2209272:18|UIKitCore|104.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|schedulerStepScheduledMainSectionContinue|
||19|2209064:19|UIKitCore|104.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_UIUpdateSequenceRunNext|
||20|2209064:20|UIKitCore|104.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__setupUpdateSequence_block_invoke_2|
||21|2209064:21|UIKitCore|104.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_UIApplicationFlushCATransaction|
||22|2209064:22|QuartzCore|104.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Transaction::flush_as_runloop_observer(bool)|
||23|2209064:23|QuartzCore|104.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Transaction::flush()|
||24|2209064:24|QuartzCore|104.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Transaction::commit()|
||25|2209064:25|QuartzCore|104.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||26|2208336:26|QuartzCore|80.88 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::layout_and_display_if_needed(CA::Transaction*)|
||27|2208336:27|QuartzCore|80.88 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|-[CALayer _display]|
||28|2208336:28|QuartzCore|80.88 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|invocation function for block in CA::Layer::display_()|
||29|2208336:29|QuartzCore|80.88 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CABackingStoreUpdate_|
||30|2208336:30|CoreGraphics|67.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CGDisplayListDrawInContextDelegate|
||31|2208336:31|CoreGraphics|67.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CG::DisplayList::executeEntries(std::__1::__wrap_iter<std::__1::shared_ptr<CG::DisplayListEntry const>*>, std::__1::__wrap_iter<std::__1::shared_ptr<CG::DisplayListEntry const>*>, CGContextDelegate*, CGRenderingState*, CGGStack*, CGRect const*, __CFDictionary const*, bool)|
||32|2208336:32|CoreGraphics|67.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|ripc_DrawGlyphs|
||33|2208336:33|CoreGraphics|67.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|draw_glyph_bitmaps|
||34|2208336:34|CoreGraphics|67.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|render_glyphs|
||35|2208336:35|CoreGraphics|67.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CGGlyphBuilderLockBitmaps|
||36|2208336:36|CoreGraphics|67.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CGGlyphBitmapsInfillWithPathAndDilation_8(std::__1::span<CGGlyphIdentifierPathBitmap const, 18446744073709551615ul>, CGFont*, unsigned int, CGSize, CGAffineTransform const*)|
||37|2207504:37|CoreGraphics|61.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CGGlyphBitmapCreateWithPathAndDilation_8(CGPath const*, CGGlyphIdentifier, int, CGFontAutohinter*, unsigned int, CGSize, CGAffineTransform const*, CGRunner*, std::__1::span<clipper_t, 18446744073709551615ul>, std::__1::optional<unsigned long>)|
||38|2206568:38|CoreGraphics|56.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_aa_polygon_state_t::cache_render(unsigned int, unsigned char*, unsigned long)|
||39|2206568:39|libdispatch.dylib|56.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_apply_with_attr_f|
||40|2208232:40|libdispatch.dylib|44.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_apply_invoke_and_wait|
||41|2208232:41|libdispatch.dylib|44.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_once_wait|
||42|2208232:42|libdispatch.dylib|44.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_once_wait.cold.1|
||43|2208232:43|libdispatch.dylib|44.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dlock_wait|
||44|2208232:44|libsystem_kernel.dylib|44.00 µs	 0,0%|44.00 µs|–	 NaN%|–|–	 NaN%|–|__ulock_wait [disassembly]|
||40|2206568:40|libdispatch.dylib|12.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_root_queue_poke_slow|
||41|2206568:41|libsystem_pthread.dylib|12.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_pthread_workqueue_addthreads [disassembly]|
||42|2206568:42|libsystem_kernel.dylib|12.79 µs	 0,0%|12.79 µs|–	 NaN%|–|–	 NaN%|–|__workq_kernreturn [disassembly]|
||38|2207504:38|CoreGraphics|5.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_aa_polygon_state_t::~_aa_polygon_state_t()|
||39|2207504:39|libsystem_malloc.dylib|5.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||40|2207504:40|libsystem_malloc.dylib|5.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||41|2207504:41|libsystem_kernel.dylib|5.00 µs	 0,0%|5.00 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||37|2208336:37|CoreGraphics|5.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|Clipper2Lib::ClipperBase::~ClipperBase()|
||38|2208336:38|CoreGraphics|3.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|Clipper2Lib::ClipperBase::Clear()|
||39|2208336:39|libsystem_malloc.dylib|3.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||40|2208336:40|libsystem_malloc.dylib|3.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||41|2208336:41|libsystem_kernel.dylib|3.79 µs	 0,0%|3.79 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||38|2208440:38|libsystem_malloc.dylib|1.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||39|2208440:39|libsystem_malloc.dylib|1.46 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||40|2208440:40|libsystem_kernel.dylib|1.46 µs	 0,0%|1.46 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||30|2208544:30|QuartzCore|7.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CABackingStoreReleaseImages(CABackingStore*)|
||31|2208544:31|QuartzCore|7.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Image::release_data() const|
||32|2208544:32|QuartzCore|7.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Image::~Image()|
||33|2208544:33|QuartzCore|7.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::~Shmem()|
||34|2208544:34|QuartzCore|7.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::~Shmem()|
||35|2208648:35|libsystem_kernel.dylib|6.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_vm_deallocate [disassembly]|
||36|2208648:36|libsystem_kernel.dylib|6.42 µs	 0,0%|6.42 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||35|2208544:35|libsystem_kernel.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_deallocate [disassembly]|
||36|2208544:36|libsystem_kernel.dylib|1.00 µs	 0,0%|1.00 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_deallocate_trap [disassembly]|
||30|2206464:30|QuartzCore|6.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CABackingStorePrepareUpdates_(CABackingStore*, unsigned long, unsigned long, unsigned int, unsigned int, unsigned int, unsigned long long, CA::GenericContext*, UpdateState*)|
||31|2206464:31|QuartzCore|6.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::new_bitmap(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int)|
||32|2206464:32|QuartzCore|6.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::new_shmem(unsigned long)|
||33|2206464:33|libsystem_kernel.dylib|6.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|vm_allocate [disassembly]|
||34|2206464:34|libsystem_kernel.dylib|6.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_vm_allocate [disassembly]|
||35|2206464:35|libsystem_kernel.dylib|6.42 µs	 0,0%|6.42 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_allocate_trap [disassembly]|
||26|2208856:26|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||27|2208856:27|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||28|2208856:28|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||29|2208856:29|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||30|2208856:30|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||31|2208856:31|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||32|2208856:32|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||33|2208856:33|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||34|2208856:34|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||35|2208856:35|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||36|2208856:36|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||37|2208856:37|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||38|2208856:38|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||39|2208856:39|QuartzCore|12.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|invocation function for block in CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||40|2208752:40|QuartzCore|9.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::encode_set_object(CA::Render::Encoder*, unsigned long, unsigned int, CA::Render::Object*, unsigned int)|
||41|2208752:41|QuartzCore|9.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Layer::encode(CA::Render::Encoder*) const|
||42|2208752:42|QuartzCore|9.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Image::encode(CA::Render::Encoder*) const|
||43|2208752:43|QuartzCore|9.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::encode(CA::Render::Encoder*) const|
||44|2208752:44|QuartzCore|9.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::port() const|
||45|2208752:45|libsystem_kernel.dylib|9.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_make_memory_entry_64 [disassembly]|
||46|2208752:46|libsystem_kernel.dylib|9.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||47|2208752:47|libsystem_kernel.dylib|9.71 µs	 0,0%|9.71 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||40|2208856:40|libsystem_malloc.dylib|2.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_free_zone|
||41|2208856:41|libsystem_malloc.dylib|2.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||42|2208856:42|libsystem_kernel.dylib|2.42 µs	 0,0%|2.42 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||26|2208960:26|QuartzCore|7.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Encoder::send_message(unsigned int, unsigned int, unsigned int*, unsigned long)|
||27|2208960:27|QuartzCore|7.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Message::send_message()|
||28|2208960:28|libsystem_kernel.dylib|7.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||29|2208960:29|libsystem_kernel.dylib|7.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||30|2208960:30|libsystem_kernel.dylib|7.25 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||31|2208960:31|libsystem_kernel.dylib|7.25 µs	 0,0%|7.25 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||26|2209064:26|libdispatch.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|dispatch_async_f|
||27|2209064:27|libdispatch.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_event_loop_poke|
||28|2209064:28|libdispatch.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_kq_poll|
||29|2209064:29|libsystem_kernel.dylib|3.75 µs	 0,0%|3.75 µs|–	 NaN%|–|–	 NaN%|–|kevent_id [disassembly]|
||19|2209272:19|libsystem_kernel.dylib|792 ns	 0,0%|792 ns|–	 NaN%|–|–	 NaN%|–|thread_selfcounts [disassembly]|
||18|2209376:18|libsystem_kernel.dylib|1.25 µs	 0,0%|1.25 µs|–	 NaN%|–|–	 NaN%|–|mk_timer_arm_leeway [disassembly]|
||18|2206152:18|UIKitCore|542 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|schedulerStepScheduledMainSectionBegin|
||19|2206152:19|libsystem_kernel.dylib|542 ns	 0,0%|542 ns|–	 NaN%|–|–	 NaN%|–|thread_selfcounts [disassembly]|
||16|2209480:16|CoreFoundation|1.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopPerCalloutARPEnd|
||17|2209480:17|CoreFoundation|1.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_CFAutoreleasePoolPop|
||18|2209480:18|libobjc.A.dylib|1.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|objc_autoreleasePoolPop|
||19|2209480:19|libobjc.A.dylib|1.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|AutoreleasePoolPage::releaseUntil(objc_object**)|
||20|2209480:20|libsystem_malloc.dylib|1.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||21|2209480:21|libsystem_malloc.dylib|1.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||22|2209480:22|libsystem_kernel.dylib|1.92 µs	 0,0%|1.92 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||14|2206048:14|CoreFoundation|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRUNLOOP_IS_SERVICING_THE_MAIN_DISPATCH_QUEUE__|
||15|2206048:15|libdispatch.dylib|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_main_queue_callback_4CF|
||16|2206048:16|libdispatch.dylib|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_main_queue_drain|
||17|2205528:17|libswift_Concurrency.dylib|14.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||18|2205528:18|libswift_Concurrency.dylib|14.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||19|2205320:19|libswift_Concurrency.dylib|7.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||20|2205216:20|libswift_Concurrency.dylib|5.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_task_enqueueGlobal|
||21|2205216:21|libswift_Concurrency.dylib|5.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift::concurrency::trace::job_enqueue_global(swift::Job*)|
||22|2205216:22|libsystem_trace.dylib|5.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_os_signpost_emit_with_name_impl|
||23|2205216:23|libsystem_trace.dylib|5.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__os_signpost_emit_impl|
||24|2205216:24|libsystem_trace.dylib|5.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_os_log_impl_flatten_and_send|
||25|2205216:25|libdispatch.dylib|5.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|voucher_activity_trace_v_2|
||26|2205112:26|libdispatch.dylib|4.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|firehose_buffer_ring_enqueue|
||27|2205112:27|libdispatch.dylib|4.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|firehose_send_push_async|
||28|2205112:28|libsystem_kernel.dylib|4.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||29|2205112:29|libsystem_kernel.dylib|4.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||30|2205112:30|libsystem_kernel.dylib|4.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||31|2205112:31|libsystem_kernel.dylib|4.62 µs	 0,0%|4.62 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||26|2205216:26|libdispatch.dylib|1.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|firehose_buffer_tracepoint_reserve_slow|
||27|2205216:27|libdispatch.dylib|1.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|firehose_drain_notifications_once|
||28|2205216:28|libsystem_kernel.dylib|1.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||29|2205216:29|libsystem_kernel.dylib|1.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||30|2205216:30|libsystem_kernel.dylib|1.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||31|2205216:31|libsystem_kernel.dylib|1.12 µs	 0,0%|1.12 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||20|2205320:20|libswift_Concurrency.dylib|2.08 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_task_enqueueGlobalImpl|
||21|2205320:21|libdispatch.dylib|2.08 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_root_queue_poke_slow|
||22|2205320:22|libsystem_pthread.dylib|2.08 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_pthread_workqueue_add_cooperativethreads [disassembly]|
||23|2205320:23|libsystem_kernel.dylib|2.08 µs	 0,0%|2.08 µs|–	 NaN%|–|–	 NaN%|–|__workq_kernreturn [disassembly]|
||19|2205528:19|libsystem_trace.dylib|6.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_os_signpost_emit_with_name_impl|
||20|2205528:20|libsystem_trace.dylib|6.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__os_signpost_emit_impl|
||21|2205528:21|libsystem_trace.dylib|6.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_os_log_impl_flatten_and_send|
||22|2205528:22|libsystem_trace.dylib|6.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|os_log_backtrace_create_from_return_address|
||23|2205528:23|libsystem_trace.dylib|6.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|os_log_backtrace_create_from_pcs|
||24|2205528:24|libsystem_c.dylib|6.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|backtrace_image_offsets|
||25|2205528:25|dyld_sim|6.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||26|2205528:26|dyld_sim|6.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||27|2205840:27|dyld_sim|6.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||28|2205840:28|libsystem_platform.dylib|6.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_os_unfair_lock_lock_slow [disassembly]|
||29|2205840:29|libsystem_kernel.dylib|6.17 µs	 0,0%|6.17 µs|–	 NaN%|–|–	 NaN%|–|__ulock_wait2 [disassembly]|
||27|2205528:27|libsystem_platform.dylib|791 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_os_unfair_lock_unlock_slow [disassembly]|
||28|2205528:28|libsystem_kernel.dylib|791 ns	 0,0%|791 ns|–	 NaN%|–|–	 NaN%|–|__ulock_wake [disassembly]|
||17|2206048:17|libdispatch.dylib|2.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_runloop_queue_poke|
||18|2206048:18|libdispatch.dylib|2.42 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_send_wakeup_runloop_thread|
||19|2205944:19|libsystem_kernel.dylib|1.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||20|2205944:20|libsystem_kernel.dylib|1.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||21|2205944:21|libsystem_kernel.dylib|1.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||22|2205944:22|libsystem_kernel.dylib|1.71 µs	 0,0%|1.71 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||19|2206048:19|libsystem_kernel.dylib|708 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_destroy [disassembly]|
||20|2206048:20|libsystem_kernel.dylib|708 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_deallocate [disassembly]|
||21|2206048:21|libsystem_kernel.dylib|708 ns	 0,0%|708 ns|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_deallocate_trap [disassembly]|
||14|2209584:14|libsystem_kernel.dylib|1.71 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_insert_member [disassembly]|
||15|2209584:15|libsystem_kernel.dylib|1.71 µs	 0,0%|1.71 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_insert_member_trap [disassembly]|
||14|2203240:14|libsystem_kernel.dylib|1.08 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_extract_member [disassembly]|
||15|2203240:15|libsystem_kernel.dylib|1.08 µs	 0,0%|1.08 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_extract_member_trap [disassembly]|
||14|2209688:14|CoreFoundation|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopServiceMachPort|
||15|2209688:15|libsystem_kernel.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||16|2209688:16|libsystem_kernel.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||17|2209688:17|libsystem_kernel.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||18|2209688:18|libsystem_kernel.dylib|1.00 µs	 0,0%|1.00 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
