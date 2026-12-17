|is heaviest|tree level|ID|Library Name|Duration|Self Duration|CPU Time|Self CPU Time|Wait Time|Self Wait Time|Symbol Names|
|---|---|---|---|---|---|---|---|---|---|---|
|*|1|3369496:1||327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|HitchyCart (26798)|
|*|2|3369496:2||327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|Main Thread (0xf4499)|
|*|3|3369496:3|dyld|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|start [disassembly]|
|*|4|3369496:4|dyld_sim|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|start_sim [disassembly]|
|*|5|3369496:5|HitchyCart|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|main (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
|*|6|3369496:6|HitchyCart|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|static HitchyCartApp.$main() [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
|*|7|3369496:7|SwiftUI|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|static App.main()|
|*|8|3369496:8|SwiftUI|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|runApp<A>(_:)|
|*|9|3369496:9|SwiftUI|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|closure #1 in KitRendererCommon(_:)|
|*|10|3369496:10|UIKitCore|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|UIApplicationMain|
|*|11|3369496:11|GraphicsServices|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|GSEventRunModal|
|*|12|3369496:12|CoreFoundation|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|_CFRunLoopRunSpecificWithOptions|
|*|13|3369496:13|CoreFoundation|327.85 ms	100,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopRun|
|*|14|3369600:14|CoreFoundation|327.67 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopDoSource1|
|*|15|3369600:15|CoreFoundation|327.67 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE1_PERFORM_FUNCTION__|
|*|16|3369600:16|CoreFoundation|327.67 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|__CFMachPortPerform|
|*|17|3369600:17|UpdateCycle|327.67 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|UC::DriverCore::continueProcessing()|
|*|18|3371784:18|UIKitCore|327.66 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|schedulerStepScheduledMainSectionContinue|
|*|19|3371576:19|UIKitCore|327.66 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|_UIUpdateSequenceRunNext|
|*|20|3371576:20|UIKitCore|327.66 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|__setupUpdateSequence_block_invoke_2|
|*|21|3371576:21|UIKitCore|327.66 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|_UIApplicationFlushCATransaction|
|*|22|3371576:22|QuartzCore|327.66 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CA::Transaction::flush_as_runloop_observer(bool)|
|*|23|3371576:23|QuartzCore|327.66 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CA::Transaction::flush()|
|*|24|3371576:24|QuartzCore|327.66 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CA::Transaction::commit()|
|*|25|3371576:25|QuartzCore|327.66 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CA::Context::commit_transaction(CA::Transaction*, double, double*)|
|*|26|3370744:26|QuartzCore|327.64 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::layout_and_display_if_needed(CA::Transaction*)|
|*|27|3370744:27|QuartzCore|327.64 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|-[CALayer _display]|
|*|28|3370744:28|QuartzCore|327.64 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|invocation function for block in CA::Layer::display_()|
|*|29|3370744:29|QuartzCore|327.64 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CABackingStoreUpdate_|
|*|30|3370536:30|QuartzCore|327.63 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CABackingStorePrepareUpdates_(CABackingStore*, unsigned long, unsigned long, unsigned int, unsigned int, unsigned int, unsigned long long, CA::GenericContext*, UpdateState*)|
|*|31|3370224:31|QuartzCore|327.63 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CABackingStoreSynchronize(CABackingStore*, CA::GenericContext*, unsigned int, int)|
|*|32|3370224:32|QuartzCore|327.63 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CA::Context::synchronize(unsigned int, int, bool)|
|*|33|3370328:33|QuartzCore|327.62 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Context::wait_for_synchronize(unsigned int, unsigned int*, unsigned int*, unsigned int*, int)|
|*|34|3370328:34|libsystem_kernel.dylib|327.62 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
|*|35|3370328:35|libsystem_kernel.dylib|327.62 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
|*|36|3370328:36|libsystem_kernel.dylib|327.62 ms	99,9%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
|*|37|3370328:37|libsystem_kernel.dylib|327.62 ms	99,9%|327.62 ms|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||33|3370224:33|QuartzCore|3.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_CASSynchronize|
||34|3370224:34|libsystem_kernel.dylib|3.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||35|3370224:35|libsystem_kernel.dylib|3.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||36|3370224:36|libsystem_kernel.dylib|3.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||37|3370224:37|libsystem_kernel.dylib|3.12 µs	 0,0%|3.12 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||33|3370120:33|libsystem_kernel.dylib|1.88 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_allocate [disassembly]|
||34|3370120:34|libsystem_kernel.dylib|1.88 µs	 0,0%|1.88 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_allocate_trap [disassembly]|
||33|3370432:33|libsystem_kernel.dylib|1.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_mod_refs [disassembly]|
||34|3370432:34|libsystem_kernel.dylib|1.21 µs	 0,0%|1.21 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_mod_refs_trap [disassembly]|
||31|3370536:31|QuartzCore|7.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::new_bitmap(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int)|
||32|3370536:32|QuartzCore|7.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::new_shmem(unsigned long)|
||33|3370536:33|libsystem_kernel.dylib|7.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|vm_allocate [disassembly]|
||34|3370536:34|libsystem_kernel.dylib|7.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_vm_allocate [disassembly]|
||35|3370536:35|libsystem_kernel.dylib|7.17 µs	 0,0%|7.17 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_allocate_trap [disassembly]|
||30|3370744:30|QuartzCore|4.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CABackingStoreReleaseImages(CABackingStore*)|
||31|3370744:31|QuartzCore|4.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Image::release_data() const|
||32|3370744:32|QuartzCore|4.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Image::~Image()|
||33|3370744:33|QuartzCore|4.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::~Shmem()|
||34|3370744:34|QuartzCore|4.33 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::~Shmem()|
||35|3370848:35|libsystem_kernel.dylib|3.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_vm_deallocate [disassembly]|
||36|3370848:36|libsystem_kernel.dylib|3.75 µs	 0,0%|3.75 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||35|3370744:35|libsystem_kernel.dylib|584 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_deallocate [disassembly]|
||36|3370744:36|libsystem_kernel.dylib|584 ns	 0,0%|584 ns|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_deallocate_trap [disassembly]|
||26|3371264:26|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||27|3371264:27|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||28|3371264:28|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||29|3371264:29|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||30|3371264:30|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||31|3371264:31|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||32|3371264:32|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||33|3371264:33|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||34|3371264:34|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||35|3371264:35|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||36|3371264:36|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||37|3371264:37|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||38|3371264:38|QuartzCore|16.83 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||39|3371264:39|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||40|3371264:40|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||41|3371264:41|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||42|3371264:42|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||43|3371264:43|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||44|3371264:44|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|invocation function for block in CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||45|3371264:45|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::encode_set_object(CA::Render::Encoder*, unsigned long, unsigned int, CA::Render::Object*, unsigned int)|
||46|3371264:46|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Layer::encode(CA::Render::Encoder*) const|
||47|3371264:47|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Image::encode(CA::Render::Encoder*) const|
||48|3371264:48|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::encode(CA::Render::Encoder*) const|
||49|3371264:49|QuartzCore|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::port() const|
||50|3371264:50|libsystem_kernel.dylib|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_make_memory_entry_64 [disassembly]|
||51|3371264:51|libsystem_kernel.dylib|10.54 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||52|3371264:52|libsystem_kernel.dylib|10.54 µs	 0,0%|10.54 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||39|3371056:39|QuartzCore|6.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|invocation function for block in CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||40|3371056:40|QuartzCore|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Layer::~Layer()|
||41|3371056:41|QuartzCore|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Layer::~Layer()|
||42|3371056:42|libsystem_malloc.dylib|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_free_zone|
||43|3371056:43|libsystem_malloc.dylib|4.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||44|3371056:44|libsystem_kernel.dylib|4.00 µs	 0,0%|4.00 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||40|3371160:40|libsystem_malloc.dylib|2.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_free_zone|
||41|3371160:41|libsystem_malloc.dylib|2.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||42|3371160:42|libsystem_kernel.dylib|2.29 µs	 0,0%|2.29 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||26|3371680:26|libdispatch.dylib|4.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_async_f_slow|
||27|3371680:27|libdispatch.dylib|4.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_event_loop_poke|
||28|3371680:28|libdispatch.dylib|4.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_kq_poll|
||29|3371680:29|libsystem_kernel.dylib|4.92 µs	 0,0%|4.92 µs|–	 NaN%|–|–	 NaN%|–|kevent_id [disassembly]|
||26|3371576:26|QuartzCore|4.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Encoder::send_message(unsigned int, unsigned int, unsigned int*, unsigned long)|
||27|3371576:27|QuartzCore|4.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Message::send_message()|
||28|3371576:28|libsystem_kernel.dylib|4.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||29|3371576:29|libsystem_kernel.dylib|4.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||30|3371576:30|libsystem_kernel.dylib|4.17 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||31|3371576:31|libsystem_kernel.dylib|4.17 µs	 0,0%|4.17 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||19|3371784:19|libsystem_kernel.dylib|875 ns	 0,0%|875 ns|–	 NaN%|–|–	 NaN%|–|thread_selfcounts [disassembly]|
||18|3369600:18|UIKitCore|500 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|schedulerStepScheduledMainSectionBegin|
||19|3369600:19|libsystem_kernel.dylib|500 ns	 0,0%|500 ns|–	 NaN%|–|–	 NaN%|–|thread_selfcounts [disassembly]|
||14|3375736:14|CoreFoundation|180.50 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopDoSources0|
||15|3375736:15|CoreFoundation|180.50 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopDoSource0|
||16|3372200:16|CoreFoundation|175.20 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE0_PERFORM_FUNCTION__|
||17|3372200:17|UpdateCycle|175.20 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|UC::DriverCore::continueProcessing()|
||18|3375632:18|UIKitCore|175.00 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|schedulerStepScheduledMainSectionContinue|
||19|3373344:19|UIKitCore|174.29 µs	 0,1%|–|–	 NaN%|–|–	 NaN%|–|_UIUpdateSequenceRunNext|
||20|3373344:20|UIKitCore|132.16 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|0x1c4fcbabc (UIKitCore +0x14d4aff) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||21|3373344:21|UIKitCore|132.16 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|0x1c4fcbf3c (UIKitCore +0x14d4fef) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||22|3373344:22|SwiftUICore|132.16 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|static ViewGraphHostUpdate.dispatchImmediately<A>(_:)|
||23|3373344:23|SwiftUICore|132.16 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|UpdateGroup.dispatchImmediately<A>(reason:_:)|
||24|3374072:24|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|UpdateGroup.end()|
||25|3374072:25|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|UpdateGroup.dispatchActions()|
||26|3374072:26|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|dispatch #1 () in UpdateGroup.dispatchActions()|
||27|3374072:27|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|UpdateGroup.Action.callAsFunction()|
||28|3374072:28|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
||29|3374072:29|UIKitCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|+[UIView(Animation) performWithoutAnimation:]|
||30|3374072:30|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|thunk for @escaping @callee_guaranteed () -> ()|
||31|3374072:31|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||32|3374072:32|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|partial apply for closure #1 in closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
||33|3374072:33|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
||34|3374072:34|UIKitCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|+[UIView(Animation) performWithoutAnimation:]|
||35|3374072:35|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|thunk for @escaping @callee_guaranteed () -> ()|
||36|3374072:36|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||37|3374072:37|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|partial apply for closure #4 in UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
||38|3374072:38|UIKitCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|-[UIView(Hierarchy) layoutBelowIfNeeded]|
||39|3374072:39|QuartzCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||40|3374072:40|QuartzCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||41|3374072:41|QuartzCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|-[CALayer layoutSublayers]|
||42|3374072:42|UIKitCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||43|3374072:43|UIKitCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||44|3374072:44|UIKitCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||45|3374072:45|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|@objc _UIHostingView.layoutSubviews()|
||46|3374072:46|SwiftUI|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_UIHostingView.layoutSubviews()|
||47|3374072:47|UIKitCore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||48|3374072:48|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||49|3374072:49|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||50|3374072:50|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|ViewGraph.updateOutputs(at:)|
||51|3374072:51|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|GraphHost.runTransaction()|
||52|3374072:52|AttributeGraph|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|AG::Subgraph::update(unsigned int)|
||53|3374072:53|AttributeGraph|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|AG::Graph::UpdateStack::update()|
||54|3374072:54|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||55|3374072:55|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|ResolvedTextFilter.updateValue()|
||56|3374072:56|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|ResolvedTextHelper.resolve(_:with:sizeFitting:)|
||57|3374072:57|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|Text.resolveAttributedStringAndProperties(in:includeDefaultAttributes:options:idiom:subrangeStyles:stableDate:)|
||58|3374072:58|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|LocalizedTextStorage.resolve<A>(into:in:with:stableDate:)|
||59|3374072:59|SwiftUICore|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|LocalizedStringKey.resolve<A>(into:in:options:table:bundle:stableDate:)|
||60|3374072:60|Foundation|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|-[NSAttributedString(NSAttributedStringFormattingSPI) __initWithFormat:attributeOptions:formattingOptions:locale:context:arguments:]|
||61|3374072:61|CoreFoundation|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_CFStringCreateWithFormatAndArgumentsReturningMetadata|
||62|3374072:62|CoreFoundation|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFStringAppendFormatCore|
||63|3374072:63|CoreFoundation|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFStringFormatLocalizedNumber|
||64|3374072:64|CoreFoundation|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_CFRelease|
||65|3374072:65|CoreFoundation|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFNumberFormatterDeallocate|
||66|3374072:66|libicucore.A.dylib|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|icu::DecimalFormat::~DecimalFormat()|
||67|3374072:67|libicucore.A.dylib|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|icu::DecimalFormat::~DecimalFormat()|
||68|3374072:68|libicucore.A.dylib|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|icu::number::LocalizedNumberFormatter::~LocalizedNumberFormatter()|
||69|3374072:69|libicucore.A.dylib|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|icu::number::impl::SymbolsWrapper::~SymbolsWrapper()|
||70|3374072:70|libsystem_malloc.dylib|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||71|3374072:71|libsystem_malloc.dylib|127.79 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||72|3374072:72|libsystem_kernel.dylib|127.79 µs	 0,0%|127.79 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||24|3373344:24|UIKitCore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|0x1c4eb0288 (UIKitCore +0x13b929b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||25|3373344:25|UIKitCore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|0x1c4fcc054 (UIKitCore +0x14d507b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||26|3373344:26|UIKitCore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|0x1c4f1de2c (UIKitCore +0x1426e3f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||27|3373344:27|SwiftUI|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|closure #1 in closure #1 in _UIHostingView.beginTransaction()|
||28|3373344:28|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|ViewGraphRootValueUpdater.updateGraph<A>(body:)|
||29|3373344:29|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|ViewGraphRootValueUpdater._updateViewGraph<A>(body:)|
||30|3373344:30|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||31|3373344:31|SwiftUI|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||32|3373344:32|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|GraphHost.flushTransactions()|
||33|3373344:33|AttributeGraph|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|AG::Subgraph::update(unsigned int)|
||34|3373344:34|AttributeGraph|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|AG::Graph::UpdateStack::update()|
||35|3373344:35|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||36|3373344:36|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|ResolvedTextFilter.updateValue()|
||37|3373344:37|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|ResolvedTextHelper.resolve(_:with:sizeFitting:)|
||38|3373344:38|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|Text.resolveAttributedStringAndProperties(in:includeDefaultAttributes:options:idiom:subrangeStyles:stableDate:)|
||39|3373344:39|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|LocalizedTextStorage.resolve<A>(into:in:with:stableDate:)|
||40|3373344:40|SwiftUICore|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|LocalizedStringKey.resolve<A>(into:in:options:table:bundle:stableDate:)|
||41|3373344:41|Foundation|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|-[NSAttributedString(NSAttributedStringFormattingSPI) __initWithFormat:attributeOptions:formattingOptions:locale:context:arguments:]|
||42|3373344:42|CoreFoundation|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_CFStringCreateWithFormatAndArgumentsReturningMetadata|
||43|3373344:43|CoreFoundation|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFStringAppendFormatCore|
||44|3373344:44|CoreFoundation|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFStringFormatLocalizedNumber|
||45|3373344:45|CoreFoundation|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_CFRelease|
||46|3373344:46|CoreFoundation|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFNumberFormatterDeallocate|
||47|3373344:47|libicucore.A.dylib|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|icu::DecimalFormat::~DecimalFormat()|
||48|3373344:48|libicucore.A.dylib|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|icu::DecimalFormat::~DecimalFormat()|
||49|3373344:49|libicucore.A.dylib|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|icu::number::LocalizedNumberFormatter::~LocalizedNumberFormatter()|
||50|3373344:50|libicucore.A.dylib|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|icu::number::impl::SymbolsWrapper::~SymbolsWrapper()|
||51|3373344:51|libsystem_malloc.dylib|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||52|3373344:52|libsystem_malloc.dylib|4.38 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||53|3373344:53|libsystem_kernel.dylib|4.38 µs	 0,0%|4.38 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||20|3375424:20|UIKitCore|42.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__setupUpdateSequence_block_invoke_2|
||21|3375424:21|UIKitCore|42.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_UIApplicationFlushCATransaction|
||22|3375424:22|QuartzCore|42.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Transaction::flush_as_runloop_observer(bool)|
||23|3375424:23|QuartzCore|42.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Transaction::flush()|
||24|3375424:24|QuartzCore|42.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Transaction::commit()|
||25|3375424:25|QuartzCore|42.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||26|3375216:26|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||27|3375216:27|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||28|3375216:28|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||29|3375216:29|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||30|3375216:30|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||31|3375216:31|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||32|3375216:32|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||33|3375216:33|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||34|3375216:34|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||35|3375216:35|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||36|3375216:36|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||37|3375216:37|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||38|3375216:38|QuartzCore|17.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||39|3375216:39|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||40|3375216:40|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||41|3375216:41|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||42|3375216:42|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||43|3375216:43|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||44|3375216:44|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|invocation function for block in CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||45|3375216:45|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::encode_set_object(CA::Render::Encoder*, unsigned long, unsigned int, CA::Render::Object*, unsigned int)|
||46|3375216:46|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Layer::encode(CA::Render::Encoder*) const|
||47|3375216:47|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Image::encode(CA::Render::Encoder*) const|
||48|3375216:48|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::encode(CA::Render::Encoder*) const|
||49|3375216:49|QuartzCore|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::port() const|
||50|3375216:50|libsystem_kernel.dylib|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_make_memory_entry_64 [disassembly]|
||51|3375216:51|libsystem_kernel.dylib|10.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||52|3375216:52|libsystem_kernel.dylib|10.29 µs	 0,0%|10.29 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||39|3375112:39|QuartzCore|6.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|invocation function for block in CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||40|3375112:40|libsystem_malloc.dylib|6.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_xzm_free_zone|
||41|3375112:41|libsystem_malloc.dylib|6.92 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||42|3375112:42|libsystem_kernel.dylib|6.92 µs	 0,0%|6.92 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||26|3374904:26|QuartzCore|11.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Layer::layout_and_display_if_needed(CA::Transaction*)|
||27|3374904:27|QuartzCore|11.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|-[CALayer _display]|
||28|3374904:28|QuartzCore|11.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|invocation function for block in CA::Layer::display_()|
||29|3374904:29|QuartzCore|11.75 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CABackingStoreUpdate_|
||30|3374904:30|QuartzCore|6.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CABackingStoreReleaseImages(CABackingStore*)|
||31|3374904:31|QuartzCore|6.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Image::release_data() const|
||32|3374904:32|QuartzCore|6.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Image::~Image()|
||33|3374904:33|QuartzCore|6.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::~Shmem()|
||34|3374904:34|QuartzCore|6.12 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::~Shmem()|
||35|3375008:35|libsystem_kernel.dylib|5.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_vm_deallocate [disassembly]|
||36|3375008:36|libsystem_kernel.dylib|5.04 µs	 0,0%|5.04 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||35|3374904:35|libsystem_kernel.dylib|1.08 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_deallocate [disassembly]|
||36|3374904:36|libsystem_kernel.dylib|1.08 µs	 0,0%|1.08 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_deallocate_trap [disassembly]|
||30|3374800:30|QuartzCore|5.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CABackingStorePrepareUpdates_(CABackingStore*, unsigned long, unsigned long, unsigned int, unsigned int, unsigned int, unsigned long long, CA::GenericContext*, UpdateState*)|
||31|3374800:31|QuartzCore|5.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::new_bitmap(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int)|
||32|3374800:32|QuartzCore|5.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Shmem::new_shmem(unsigned long)|
||33|3374800:33|libsystem_kernel.dylib|5.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|vm_allocate [disassembly]|
||34|3374800:34|libsystem_kernel.dylib|5.62 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_vm_allocate [disassembly]|
||35|3374800:35|libsystem_kernel.dylib|5.62 µs	 0,0%|5.62 µs|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_vm_allocate_trap [disassembly]|
||26|3375528:26|libdispatch.dylib|8.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_async_f_slow|
||27|3375528:27|libdispatch.dylib|8.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_event_loop_poke|
||28|3375528:28|libdispatch.dylib|8.96 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_kq_poll|
||29|3375528:29|libsystem_kernel.dylib|8.96 µs	 0,0%|8.96 µs|–	 NaN%|–|–	 NaN%|–|kevent_id [disassembly]|
||26|3375424:26|QuartzCore|4.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Encoder::send_message(unsigned int, unsigned int, unsigned int*, unsigned long)|
||27|3375424:27|QuartzCore|4.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|CA::Render::Message::send_message()|
||28|3375424:28|libsystem_kernel.dylib|4.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||29|3375424:29|libsystem_kernel.dylib|4.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||30|3375424:30|libsystem_kernel.dylib|4.21 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||31|3375424:31|libsystem_kernel.dylib|4.21 µs	 0,0%|4.21 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||19|3375632:19|libsystem_kernel.dylib|708 ns	 0,0%|708 ns|–	 NaN%|–|–	 NaN%|–|thread_selfcounts [disassembly]|
||18|3372200:18|UIKitCore|208 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|schedulerStepScheduledMainSectionBegin|
||19|3372200:19|libsystem_kernel.dylib|208 ns	 0,0%|208 ns|–	 NaN%|–|–	 NaN%|–|thread_selfcounts [disassembly]|
||16|3375736:16|CoreFoundation|5.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopPerCalloutARPEnd|
||17|3375736:17|CoreFoundation|5.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_CFAutoreleasePoolPop|
||18|3375736:18|libobjc.A.dylib|5.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|objc_autoreleasePoolPop|
||19|3375736:19|libobjc.A.dylib|5.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|AutoreleasePoolPage::releaseUntil(objc_object**)|
||20|3375736:20|libsystem_malloc.dylib|5.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__xzm_xzone_free_to_freelist_chunk|
||21|3375736:21|libsystem_malloc.dylib|5.29 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|<deduplicated_symbol>|
||22|3375736:22|libsystem_kernel.dylib|5.29 µs	 0,0%|5.29 µs|–	 NaN%|–|–	 NaN%|–|madvise [disassembly]|
||14|3372096:14|CoreFoundation|1.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRUNLOOP_IS_SERVICING_THE_MAIN_DISPATCH_QUEUE__|
||15|3372096:15|libdispatch.dylib|1.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_main_queue_callback_4CF|
||16|3372096:16|libdispatch.dylib|1.50 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_main_queue_drain|
||17|3371992:17|libswift_Concurrency.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||18|3371992:18|libswift_Concurrency.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||19|3371992:19|libswift_Concurrency.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||20|3371992:20|libswift_Concurrency.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|swift_task_enqueueGlobalImpl|
||21|3371992:21|libdispatch.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_dispatch_root_queue_poke_slow|
||22|3371992:22|libsystem_pthread.dylib|1.00 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_pthread_workqueue_add_cooperativethreads [disassembly]|
||23|3371992:23|libsystem_kernel.dylib|1.00 µs	 0,0%|1.00 µs|–	 NaN%|–|–	 NaN%|–|__workq_kernreturn [disassembly]|
||17|3372096:17|libsystem_pthread.dylib|500 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|_pthread_qos_override_end_direct [disassembly]|
||18|3372096:18|libsystem_kernel.dylib|500 ns	 0,0%|500 ns|–	 NaN%|–|–	 NaN%|–|__bsdthread_ctl [disassembly]|
||14|3371888:14|CoreFoundation|1.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|__CFRunLoopServiceMachPort|
||15|3371888:15|libsystem_kernel.dylib|1.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg [disassembly]|
||16|3371888:16|libsystem_kernel.dylib|1.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg_overwrite [disassembly]|
||17|3371888:17|libsystem_kernel.dylib|1.04 µs	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_msg2_internal [disassembly]|
||18|3371888:18|libsystem_kernel.dylib|1.04 µs	 0,0%|1.04 µs|–	 NaN%|–|–	 NaN%|–|mach_msg2_trap [disassembly]|
||14|3369496:14|libsystem_kernel.dylib|375 ns	 0,0%|–|–	 NaN%|–|–	 NaN%|–|mach_port_extract_member [disassembly]|
||15|3369496:15|libsystem_kernel.dylib|375 ns	 0,0%|375 ns|–	 NaN%|–|–	 NaN%|–|_kernelrpc_mach_port_extract_member_trap [disassembly]|
