|is heaviest|tree level|ID|Library Name|Weight|Self Weight|Symbol Names|
|---|---|---|---|---|---|---|
|*|1|56840:1||707.00 ms	100,0%|0 s|HitchyCart (26798)|
|*|2|56840:2||707.00 ms	100,0%|0 s|Main Thread (0xf4499)|
|*|3|56640:3|libswift_Concurrency.dylib|706.00 ms	99,9%|0 s|completeTaskWithClosure(swift::AsyncContext*, swift::SwiftError*)|
|*|4|56640:4|SwiftUI|706.00 ms	99,9%|0 s|<deduplicated_symbol>|
|*|5|56640:5|SwiftUI|706.00 ms	99,9%|0 s|specialized thunk for @escaping @isolated(any) @callee_guaranteed @async () -> (@out A)|
|*|6|56640:6|SwiftUI|706.00 ms	99,9%|0 s|<deduplicated_symbol>|
|*|7|56640:7|SwiftUI|706.00 ms	99,9%|0 s|<deduplicated_symbol>|
|*|8|56640:8|HitchyCart|706.00 ms	99,9%|0 s|0x100ac582d (HitchyCart +0x982d) <29DA8A62-F47A-32CF-8246-85578376DB0F>|
|*|9|56640:9|HitchyCart|706.00 ms	99,9%|0 s|closure #1 in closure #1 in HitchyCartApp.body.getter (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:18)|
|*|10|56640:10|HitchyCart|706.00 ms	99,9%|0 s|ScenarioRunner.runAll() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:62)|
|*|11|28160:11|HitchyCart|354.00 ms	50,1%|0 s|static PayloadFactory.makeCartPayload(itemCount:) [inlined]|
|*|12|28520:12|HitchyCart|353.00 ms	49,9%|0 s|specialized static PayloadFactory.makeCartPayload(itemCount:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:112)|
|*|13|41920:13|Foundation|320.00 ms	45,3%|0 s|dispatch thunk of JSONEncoder.encode<A>(_:)|
|*|14|41920:14|Foundation|320.00 ms	45,3%|0 s|JSONEncoder.encode<A>(_:)|
|*|15|29120:15|Foundation|235.00 ms	33,2%|0 s|specialized __JSONEncoder.wrapGeneric<A, B>(_:for:)|
|*|16|29120:16|libswiftCore.dylib|235.00 ms	33,2%|0 s|dispatch thunk of Encodable.encode(to:)|
|*|17|29120:17|HitchyCart|235.00 ms	33,2%|0 s|protocol witness for Encodable.encode(to:) in conformance CartResponse|
|*|18|29120:18|HitchyCart|235.00 ms	33,2%|0 s|CartResponse.encode(to:)|
|*|19|31280:19|libswiftCore.dylib|234.00 ms	33,1%|0 s|KeyedEncodingContainer.encode<A>(_:forKey:)|
|*|20|31280:20|libswiftCore.dylib|234.00 ms	33,1%|0 s|_KeyedEncodingContainerBox.encode<A, B>(_:forKey:)|
|*|21|31280:21|Foundation|234.00 ms	33,1%|0 s|protocol witness for KeyedEncodingContainerProtocol.encode<A>(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
|*|22|31280:22|Foundation|234.00 ms	33,1%|0 s|_JSONKeyedEncodingContainer.encode<A>(_:forKey:)|
|*|23|31280:23|Foundation|234.00 ms	33,1%|0 s|__JSONEncoder.wrapGeneric<A, B>(_:for:)|
|*|24|31280:24|libswiftCore.dylib|213.00 ms	30,1%|0 s|dispatch thunk of Encodable.encode(to:)|
|*|25|31280:25|libswiftCore.dylib|213.00 ms	30,1%|0 s|protocol witness for Encodable.encode(to:) in conformance <A> [A]|
|*|26|31280:26|libswiftCore.dylib|213.00 ms	30,1%|1.00 ms|Array<A>.encode(to:)|
|*|27|31520:27|Foundation|201.00 ms	28,4%|0 s|protocol witness for UnkeyedEncodingContainer.encode<A>(_:) in conformance _JSONUnkeyedEncodingContainer|
|*|28|31520:28|Foundation|201.00 ms	28,4%|0 s|_JSONUnkeyedEncodingContainer.encode<A>(_:)|
|*|29|30800:29|Foundation|200.00 ms	28,3%|1.00 ms|specialized __JSONEncoder.wrapGeneric<A, B>(_:for:)|
|*|30|33800:30|libswiftCore.dylib|167.00 ms	23,6%|0 s|dispatch thunk of Encodable.encode(to:)|
|*|31|33800:31|HitchyCart|167.00 ms	23,6%|0 s|protocol witness for Encodable.encode(to:) in conformance CartItem|
|*|32|34120:32|HitchyCart|165.00 ms	23,3%|0 s|CartItem.encode(to:)|
|*|33|33240:33|libswiftCore.dylib|141.00 ms	19,9%|0 s|KeyedEncodingContainer.encode<A>(_:forKey:)|
|*|34|33240:34|libswiftCore.dylib|141.00 ms	19,9%|0 s|_KeyedEncodingContainerBox.encode<A, B>(_:forKey:)|
|*|35|33240:35|Foundation|141.00 ms	19,9%|0 s|protocol witness for KeyedEncodingContainerProtocol.encode<A>(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
|*|36|34200:36|Foundation|140.00 ms	19,8%|0 s|_JSONKeyedEncodingContainer.encode<A>(_:forKey:)|
|*|37|35520:37|Foundation|133.00 ms	18,8%|1.00 ms|__JSONEncoder.wrapGeneric<A, B>(_:for:)|
|*|38|32440:38|libswiftCore.dylib|79.00 ms	11,2%|0 s|dispatch thunk of Encodable.encode(to:)|
|*|39|32440:39|libswiftCore.dylib|79.00 ms	11,2%|0 s|protocol witness for Encodable.encode(to:) in conformance <> [A : B]|
|*|40|32440:40|libswiftCore.dylib|79.00 ms	11,2%|3.00 ms|Dictionary<>.encode(to:)|
|*|41|35960:41|libswiftCore.dylib|58.00 ms	 8,2%|1.00 ms|_KeyedEncodingContainerBox.encode<A, B>(_:forKey:)|
|*|42|33360:42|Foundation|57.00 ms	 8,1%|1.00 ms|protocol witness for KeyedEncodingContainerProtocol.encode<A>(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
|*|43|29680:43|Foundation|53.00 ms	 7,5%|0 s|_JSONKeyedEncodingContainer.encode<A>(_:forKey:)|
|*|44|32640:44|Foundation|28.00 ms	 4,0%|1.00 ms|__JSONEncoder.wrapGeneric<A, B>(_:for:)|
|*|45|32880:45|libswiftCore.dylib|6.00 ms	 0,8%|2.00 ms|swift_dynamicCast|
|*|46|37000:46|libswiftCore.dylib|4.00 ms	 0,6%|4.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||45|30160:45|Foundation|4.00 ms	 0,6%|1.00 ms|$defer #1 <A>() in __JSONEncoder.wrap<A>(_:for:)|
||46|35560:46|Foundation|2.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||47|35560:47|libswiftCore.dylib|1.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||48|35560:48|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||49|35560:49|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memset [disassembly]|
||47|30360:47|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|destroy for ClosedRange<>.Index|
||46|33200:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|destroy for ClosedRange<>.Index|
||45|34520:45|Foundation|3.00 ms	 0,4%|3.00 ms|__JSONEncoder._asDirectArrayEncodable<A>(_:)|
||45|33040:45|libswiftCore.dylib|3.00 ms	 0,4%|0 s|dispatch thunk of Encodable.encode(to:)|
||46|33040:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|protocol witness for Encodable.encode(to:) in conformance String|
||46|31480:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||46|32520:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||45|37360:45|Foundation|2.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||46|37360:46|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|swift_allocBox|
||47|33840:47|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||48|33840:48|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||45|34680:45|Foundation|2.00 ms	 0,3%|0 s|outlined assign with take of CodingKey?|
||46|34680:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|assignWithTake for ClosedRange<>.Index|
||46|30760:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::metadataimpl::FixedSizeBufferValueWitnesses<swift::metadataimpl::ValueWitnesses<swift::metadataimpl::OpaqueExistentialBox<1u>>, true, 40ul, 8ul, true>::storeEnumTagSinglePayload(swift::OpaqueValue*, unsigned int, unsigned int, swift::TargetMetadata<swift::InProcess> const*)|
||45|34040:45|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||45|35080:45|Foundation|1.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||46|35080:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain_x19|
||45|34800:45|Foundation|1.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||46|34800:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|destroy for ClosedRange<>.Index|
||45|35680:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|destroy for ClosedRange<>.Index|
||45|32040:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||45|31680:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release_x9|
||44|35840:44|libswiftCore.dylib|7.00 ms	 1,0%|2.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||45|32600:45|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||46|30640:46|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$pthread_getspecific|
||46|31080:46|libsystem_pthread.dylib|1.00 ms	 0,1%|1.00 ms|pthread_getspecific [disassembly]|
||46|32600:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_deallocObject|
||45|32360:45|libsystem_malloc.dylib|2.00 ms	 0,3%|2.00 ms|_free|
||44|31360:44|Foundation|4.00 ms	 0,6%|0 s|<deduplicated_symbol>|
||45|31360:45|libswiftCore.dylib|4.00 ms	 0,6%|1.00 ms|swift_allocBox|
||46|33640:46|libswiftCore.dylib|2.00 ms	 0,3%|0 s|swift_slowAlloc|
||47|33640:47|libsystem_malloc.dylib|2.00 ms	 0,3%|2.00 ms|_xzm_malloc_tc|
||46|34440:46|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|malloc_type_malloc|
||44|34480:44|libswiftCore.dylib|3.00 ms	 0,4%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||45|34840:45|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||46|37640:46|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||47|37640:47|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||46|34840:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::MetadataCacheEntryBase<swift::GenericCacheEntry, void const*>::awaitSatisfyingState(swift::ConcurrencyControl&, swift::MetadataRequest)|
||45|34480:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||44|31240:44|Foundation|3.00 ms	 0,4%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||45|31320:45|libswiftCore.dylib|2.00 ms	 0,3%|0 s|String.hash(into:)|
||46|31320:46|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|Hasher.combine(bytes:)|
||45|31240:45|Foundation|1.00 ms	 0,1%|1.00 ms|specialized __RawDictionaryStorage.find<A>(_:hashValue:)|
||44|36600:44|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|initializeBufferWithCopyOfBuffer for Character|
||44|31400:44|Foundation|1.00 ms	 0,1%|0 s|_JSONKeyedEncodingContainer._converted(_:)|
||45|31400:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|protocol witness for CodingKey.stringValue.getter in conformance _GenericIndexKey|
||44|31440:44|Foundation|1.00 ms	 0,1%|1.00 ms|<deduplicated_symbol>|
||44|32760:44|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$Hasher.init(_seed:)|
||44|29680:44|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_dynamicCast|
||44|35920:44|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|getEnumTagSinglePayload for _DictionaryCodingKey|
||44|35440:44|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|initializeWithCopy for _DictionaryCodingKey|
||43|30400:43|Foundation|1.00 ms	 0,1%|1.00 ms|_JSONKeyedEncodingContainer._converted(_:)|
||43|35280:43|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_isUniquelyReferenced_nonNull_native|
||43|33080:43|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|storeEnumTagSinglePayload for _DictionaryCodingKey|
||41|29520:41|Foundation|12.00 ms	 1,7%|0 s|protocol witness for Encoder.container<A>(keyedBy:) in conformance __JSONEncoder|
||42|29520:42|Foundation|12.00 ms	 1,7%|0 s|__JSONEncoder.container<A>(keyedBy:)|
||43|34360:43|libswiftCore.dylib|6.00 ms	 0,8%|2.00 ms|Dictionary._Variant.reserveCapacity(_:)|
||44|35880:44|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||45|35880:45|libswiftCore.dylib|2.00 ms	 0,3%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||46|35880:46|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|swift_allocObject|
||47|29360:47|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||48|29360:48|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_xzone_malloc_tiny|
||45|31840:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||44|29800:44|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|static _DictionaryStorage.allocate(scale:age:seed:)|
||43|34920:43|libswiftCore.dylib|2.00 ms	 0,3%|0 s|Dictionary.reserveCapacity(_:)|
||44|34920:44|libswiftCore.dylib|2.00 ms	 0,3%|0 s|__swift_instantiateGenericMetadata|
||45|34920:45|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||46|34920:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||46|30200:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||43|33680:43|libswiftCore.dylib|2.00 ms	 0,3%|0 s|KeyedEncodingContainer.init<A>(_:)|
||44|33680:44|libswiftCore.dylib|1.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||45|33680:45|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||46|33680:46|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||47|33680:47|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||44|37440:44|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||45|37440:45|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||46|37440:46|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||43|33960:43|Foundation|1.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||44|33960:44|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||45|33960:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||43|29520:43|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::_getWitnessTable(swift::TargetProtocolConformanceDescriptor<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*, void const* const*)|
||41|33520:41|libswiftCore.dylib|3.00 ms	 0,4%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||42|33520:42|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||43|36640:43|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_KeyedEncodingContainerBox.__deallocating_deinit|
||44|36640:44|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||45|35000:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||43|33520:43|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_free_tc|
||41|34880:41|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|initializeWithCopy for _GenericIndexKey|
||41|29560:41|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|specialized _DictionaryCodingKey.init(stringValue:)|
||41|32080:41|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||38|31040:38|Foundation|20.00 ms	 2,8%|0 s|__JSONEncoder.takeValue()|
||39|30040:39|libswiftCore.dylib|12.00 ms	 1,7%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||40|36520:40|libswiftCore.dylib|11.00 ms	 1,6%|0 s|_swift_release_dealloc|
||41|30960:41|Foundation|9.00 ms	 1,3%|0 s|<deduplicated_symbol>|
||42|30960:42|libswiftCore.dylib|9.00 ms	 1,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||43|30960:43|libswiftCore.dylib|9.00 ms	 1,3%|0 s|_swift_release_dealloc|
||44|31880:44|libswiftCore.dylib|8.00 ms	 1,1%|0 s|_DictionaryStorage.__deallocating_deinit|
||45|31880:45|libswiftCore.dylib|8.00 ms	 1,1%|1.00 ms|_DictionaryStorage.deinit|
||46|29760:46|libswiftCore.dylib|7.00 ms	 1,0%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||47|29760:47|libswiftCore.dylib|7.00 ms	 1,0%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||48|34320:48|libswiftCore.dylib|5.00 ms	 0,7%|5.00 ms|OUTLINED_FUNCTION_0|
||48|31160:48|Foundation|1.00 ms	 0,1%|1.00 ms|get_enum_tag_for_layout_string 10Foundation16JSONEncoderValueO|
||44|30960:44|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_deallocObject|
||41|30480:41|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|__xzm_xzone_free_to_freelist_chunk|
||41|36520:41|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_bridgeObjectRelease|
||39|31560:39|Foundation|6.00 ms	 0,8%|0 s|JSONFuture.RefObject.values.getter|
||40|31560:40|libswiftCore.dylib|6.00 ms	 0,8%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||41|31560:41|libswiftCore.dylib|6.00 ms	 0,8%|0 s|swift_allocObject|
||42|31560:42|libswiftCore.dylib|6.00 ms	 0,8%|0 s|swift_slowAlloc|
||43|31560:43|libsystem_malloc.dylib|6.00 ms	 0,8%|0 s|_xzm_xzone_malloc_tiny|
||44|31560:44|libsystem_malloc.dylib|6.00 ms	 0,8%|6.00 ms|_xzm_xzone_malloc_freelist_outlined|
||39|32400:39|Foundation|1.00 ms	 0,1%|1.00 ms|outlined copy of JSONFuture|
||39|31040:39|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRetain|
||38|30000:38|Foundation|17.00 ms	 2,4%|0 s|protocol witness for _JSONDirectArrayEncodable.nonPrettyJSONRepresentation<A>(encoder:_:) in conformance <A> [A]|
||39|33760:39|Foundation|16.00 ms	 2,3%|1.00 ms|Array<A>.nonPrettyJSONRepresentation<A>(encoder:_:)|
||40|34760:40|Foundation|11.00 ms	 1,6%|0 s|protocol witness for _JSONSimpleValueArrayElement.serializeJsonRepresentation<A>(into:encoder:_:) in conformance String|
||41|34760:41|Foundation|11.00 ms	 1,6%|2.00 ms|JSONWriter.serializeString(_:)|
||42|34720:42|Foundation|8.00 ms	 1,1%|0 s|specialized Array.append<A>(contentsOf:)|
||43|35640:43|Foundation|4.00 ms	 0,6%|0 s|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||44|37480:44|libswiftCore.dylib|3.00 ms	 0,4%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||45|35800:45|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||46|35800:46|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||47|35800:47|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_arrayDestroy|
||45|32960:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$free|
||44|35640:44|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||45|35640:45|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||43|33880:43|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||43|32920:43|Foundation|1.00 ms	 0,1%|1.00 ms|specialized UnsafeBufferPointer._copyContents(initializing:)|
||43|34720:43|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_allocObject|
||43|36960:43|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||42|34400:42|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_isUniquelyReferenced_nonNull_native|
||40|29640:40|Foundation|2.00 ms	 0,3%|0 s|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||41|29640:41|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|malloc_size|
||41|37600:41|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||42|37600:42|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||43|37600:43|libsystem_pthread.dylib|1.00 ms	 0,1%|1.00 ms|pthread_getspecific [disassembly]|
||40|31720:40|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_bridgeObjectRelease|
||40|32320:40|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRetain|
||39|30000:39|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_swift_isClassOrObjCExistentialType|
||38|29400:38|libswiftCore.dylib|6.00 ms	 0,8%|2.00 ms|swift_dynamicCast|
||39|30240:39|libswiftCore.dylib|4.00 ms	 0,6%|4.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||38|31200:38|Foundation|4.00 ms	 0,6%|3.00 ms|__JSONEncoder._asDirectArrayEncodable<A>(_:)|
||39|33120:39|Foundation|1.00 ms	 0,1%|1.00 ms|__swift_instantiateConcreteTypeFromMangledNameV2|
||38|30320:38|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||38|35720:38|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|protocol witness for Encodable.encode(to:) in conformance <> [A : B]|
||38|33720:38|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||38|30440:38|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||38|33600:38|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||37|33920:37|libswiftCore.dylib|2.00 ms	 0,3%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||38|33920:38|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||39|33400:39|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||39|33920:39|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||40|33920:40|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||41|33920:41|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memcmp [disassembly]|
||37|35360:37|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$Hasher._finalize()|
||37|34200:37|HitchyCart|1.00 ms	 0,1%|1.00 ms|protocol witness for CodingKey.stringValue.getter in conformance CartItem.CodingKeys|
||37|37040:37|Foundation|1.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||38|37040:38|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_stringCompareWithSmolCheck(_:_:expecting:)|
||37|29920:37|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_dynamicCast|
||37|36320:37|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||36|33240:36|Foundation|1.00 ms	 0,1%|1.00 ms|specialized __RawDictionaryStorage.find<A>(_:)|
||33|34640:33|libswiftCore.dylib|9.00 ms	 1,3%|0 s|KeyedEncodingContainer.encode(_:forKey:)|
||34|37520:34|libswiftCore.dylib|8.00 ms	 1,1%|0 s|_KeyedEncodingContainerBox.encode<A>(_:forKey:)|
||35|37520:35|Foundation|8.00 ms	 1,1%|0 s|protocol witness for KeyedEncodingContainerProtocol.encode(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||36|33320:36|Foundation|7.00 ms	 1,0%|2.00 ms|_JSONKeyedEncodingContainer.encode(_:forKey:)|
||37|29440:37|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|0x1c176f7ac (libswiftCore.dylib +0x1dca09) <BDBE9CA8-79E7-31D0-A51A-108717EC6254>|
||37|32720:37|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|Hasher._finalize()|
||37|36800:37|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|specialized _BinaryIntegerToASCII<A>(negative:magnitude:radix:uppercase:buffer:)|
||36|37520:36|HitchyCart|1.00 ms	 0,1%|1.00 ms|__swift_memcpy1_1|
||34|34640:34|HitchyCart|1.00 ms	 0,1%|1.00 ms|__swift_memcpy1_1|
||33|29960:33|Foundation|8.00 ms	 1,1%|0 s|protocol witness for Encoder.container<A>(keyedBy:) in conformance __JSONEncoder|
||34|29960:34|Foundation|8.00 ms	 1,1%|1.00 ms|__JSONEncoder.container<A>(keyedBy:)|
||35|34960:35|Foundation|2.00 ms	 0,3%|0 s|__swift_instantiateGenericMetadata|
||36|34960:36|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||37|36280:37|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||35|29840:35|libswiftCore.dylib|2.00 ms	 0,3%|0 s|Dictionary._Variant.reserveCapacity(_:)|
||36|29840:36|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||37|37560:37|libswiftCore.dylib|1.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||38|37560:38|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||39|37560:39|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||40|37560:40|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||41|37560:41|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memcmp [disassembly]|
||37|29840:37|libswiftCore.dylib|1.00 ms	 0,1%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||38|29840:38|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||39|29840:39|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|malloc_type_malloc|
||35|34000:35|libswiftCore.dylib|2.00 ms	 0,3%|0 s|KeyedEncodingContainer.init<A>(_:)|
||36|34000:36|libswiftCore.dylib|2.00 ms	 0,3%|0 s|swift_allocObject|
||37|32840:37|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$malloc_type_malloc|
||37|34000:37|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||38|34000:38|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||35|32200:35|libswiftCore.dylib|1.00 ms	 0,1%|0 s|Dictionary.reserveCapacity(_:)|
||36|32200:36|libswiftCore.dylib|1.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||37|32200:37|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||38|32200:38|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||33|35200:33|libswiftCore.dylib|3.00 ms	 0,4%|1.00 ms|KeyedEncodingContainer.encode(_:forKey:)|
||34|32560:34|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_KeyedEncodingContainerBox.encode<A>(_:forKey:)|
||35|32560:35|Foundation|2.00 ms	 0,3%|1.00 ms|protocol witness for KeyedEncodingContainerProtocol.encode(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||36|32480:36|Foundation|1.00 ms	 0,1%|0 s|_JSONKeyedEncodingContainer.encode(_:forKey:)|
||37|32480:37|Foundation|1.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||38|32480:38|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|String.hash(into:)|
||33|34120:33|libswiftCore.dylib|2.00 ms	 0,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||34|34120:34|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||35|34120:35|libsystem_pthread.dylib|1.00 ms	 0,1%|1.00 ms|pthread_getspecific [disassembly]|
||34|34280:34|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$free|
||33|29160:33|HitchyCart|1.00 ms	 0,1%|0 s|__swift_instantiateConcreteTypeFromMangledNameV2|
||34|29160:34|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledNameInContextImpl(char const*, unsigned long, swift::TargetContextDescriptor<swift::InProcess> const*, void const* const*)|
||35|29160:35|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledName|
||36|29160:36|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledNameImpl(swift::MetadataRequest, __swift::__runtime::llvm::StringRef, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||37|29160:37|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledNode|
||38|29160:38|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledNodeImpl(swift::MetadataRequest, swift::Demangle::__runtime::Demangler&, swift::Demangle::__runtime::Node*, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||39|29160:39|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift::Demangle::__runtime::TypeDecoder<(anonymous namespace)::DecodedMetadataBuilder>::decodeMangledType(swift::Demangle::__runtime::Node*, unsigned int, bool, bool)|
||40|29160:40|libswiftCore.dylib|1.00 ms	 0,1%|0 s|(anonymous namespace)::DecodedMetadataBuilder::createBoundGenericType(swift::TargetContextDescriptor<swift::InProcess> const*, __swift::__runtime::llvm::ArrayRef<swift::MetadataPackOrValue>, swift::MetadataPackOrValue) const|
||41|29160:41|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_gatherGenericParameters(swift::TargetContextDescriptor<swift::InProcess> const*, __swift::__runtime::llvm::ArrayRef<swift::MetadataPackOrValue>, swift::TargetMetadata<swift::InProcess> const*, __swift::__runtime::llvm::SmallVectorImpl<unsigned int>&, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, swift::Demangle::__runtime::Demangler&)|
||42|29160:42|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||43|29160:43|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||44|29160:44|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||45|29160:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||33|30680:33|HitchyCart|1.00 ms	 0,1%|0 s|outlined init with copy of [String]|
||34|30680:34|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||32|37320:32|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||32|33800:32|HitchyCart|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$KeyedEncodingContainer.encode(_:forKey:)|
||30|30560:30|Foundation|20.00 ms	 2,8%|0 s|__JSONEncoder.takeValue()|
||31|29240:31|libswiftCore.dylib|17.00 ms	 2,4%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||32|29240:32|libswiftCore.dylib|17.00 ms	 2,4%|0 s|_swift_release_dealloc|
||33|36000:33|Foundation|16.00 ms	 2,3%|0 s|<deduplicated_symbol>|
||34|36000:34|libswiftCore.dylib|16.00 ms	 2,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||35|36000:35|libswiftCore.dylib|16.00 ms	 2,3%|0 s|_swift_release_dealloc|
||36|36920:36|libswiftCore.dylib|15.00 ms	 2,1%|0 s|_DictionaryStorage.__deallocating_deinit|
||37|34080:37|libswiftCore.dylib|14.00 ms	 2,0%|0 s|_DictionaryStorage.deinit|
||38|34080:38|libswiftCore.dylib|14.00 ms	 2,0%|1.00 ms|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||39|36480:39|libswiftCore.dylib|10.00 ms	 1,4%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||40|31120:40|libswiftCore.dylib|4.00 ms	 0,6%|4.00 ms|swift_bridgeObjectRelease|
||40|33480:40|libswiftCore.dylib|3.00 ms	 0,4%|3.00 ms|OUTLINED_FUNCTION_0|
||40|35120:40|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|OUTLINED_FUNCTION_18|
||40|37080:40|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||39|30840:39|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|OUTLINED_FUNCTION_4|
||39|35600:39|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|OUTLINED_FUNCTION_9|
||39|35400:39|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|OUTLINED_FUNCTION_21|
||37|36920:37|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||36|36000:36|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_free_tc|
||33|29240:33|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_bridgeObjectRelease|
||31|30560:31|Foundation|2.00 ms	 0,3%|1.00 ms|JSONFuture.RefObject.values.getter|
||32|35040:32|libswiftCore.dylib|1.00 ms	 0,1%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||33|35040:33|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||34|35040:34|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||35|35040:35|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_xzone_malloc_tiny|
||31|30120:31|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||30|35160:30|Foundation|2.00 ms	 0,3%|2.00 ms|__JSONEncoder._asDirectArrayEncodable<A>(_:)|
||30|36200:30|Foundation|1.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||31|36200:31|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||30|36080:30|Foundation|1.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||31|36080:31|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|destroy for ClosedRange<>.Index|
||30|30080:30|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$objc_opt_self|
||30|30880:30|HitchyCart|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_bridgeObjectRetain|
||30|29600:30|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_release_x21|
||30|32680:30|HitchyCart|1.00 ms	 0,1%|1.00 ms|initializeWithCopy for CartItem|
||30|36040:30|Foundation|1.00 ms	 0,1%|1.00 ms|JSONFuture.RefObject.values.getter|
||30|36400:30|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_dynamicCast|
||31|36400:31|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||30|33440:30|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||30|36240:30|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release_x21|
||29|31520:29|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||27|29320:27|libswiftCore.dylib|11.00 ms	 1,6%|11.00 ms|swift_retain|
||24|38480:24|Foundation|21.00 ms	 3,0%|0 s|__JSONEncoder.takeValue()|
||25|38000:25|libswiftCore.dylib|16.00 ms	 2,3%|16.00 ms|swift_retain|
||25|38480:25|libswiftCore.dylib|3.00 ms	 0,4%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||26|38480:26|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||27|38480:27|Foundation|3.00 ms	 0,4%|0 s|<deduplicated_symbol>|
||28|38480:28|libswiftCore.dylib|3.00 ms	 0,4%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||29|38480:29|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||30|38480:30|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||31|38480:31|libswiftCore.dylib|3.00 ms	 0,4%|0 s|swift::swift_cvw_arrayDestroy(swift::OpaqueValue*, unsigned long, unsigned long, swift::TargetMetadata<swift::InProcess> const*)|
||32|38520:32|libswiftCore.dylib|2.00 ms	 0,3%|0 s|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||33|38520:33|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift_release|
||32|38480:32|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|OUTLINED_FUNCTION_4|
||25|38240:25|Foundation|2.00 ms	 0,3%|2.00 ms|outlined copy of JSONEncoderValue|
||19|29120:19|HitchyCart|1.00 ms	 0,1%|0 s|__swift_instantiateConcreteTypeFromMangledNameV2|
||20|29120:20|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledNameInContextImpl(char const*, unsigned long, swift::TargetContextDescriptor<swift::InProcess> const*, void const* const*)|
||21|29120:21|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledName|
||22|29120:22|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledNameImpl(swift::MetadataRequest, __swift::__runtime::llvm::StringRef, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||23|29120:23|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledNode|
||24|29120:24|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_getTypeByMangledNodeImpl(swift::MetadataRequest, swift::Demangle::__runtime::Demangler&, swift::Demangle::__runtime::Node*, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||25|29120:25|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift::Demangle::__runtime::TypeDecoder<(anonymous namespace)::DecodedMetadataBuilder>::decodeMangledType(swift::Demangle::__runtime::Node*, unsigned int, bool, bool)|
||26|29120:26|libswiftCore.dylib|1.00 ms	 0,1%|0 s|(anonymous namespace)::DecodedMetadataBuilder::createBoundGenericType(swift::TargetContextDescriptor<swift::InProcess> const*, __swift::__runtime::llvm::ArrayRef<swift::MetadataPackOrValue>, swift::MetadataPackOrValue) const|
||27|29120:27|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_gatherGenericParameters(swift::TargetContextDescriptor<swift::InProcess> const*, __swift::__runtime::llvm::ArrayRef<swift::MetadataPackOrValue>, swift::TargetMetadata<swift::InProcess> const*, __swift::__runtime::llvm::SmallVectorImpl<unsigned int>&, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, swift::Demangle::__runtime::Demangler&)|
||28|29120:28|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||29|29120:29|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||30|29120:30|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||31|29120:31|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||15|39000:15|Foundation|54.00 ms	 7,6%|0 s|JSONWriter.serializeJSON(_:depth:)|
||16|39000:16|Foundation|54.00 ms	 7,6%|0 s|JSONWriter.serializeObject(_:depth:)|
||17|40200:17|Foundation|50.00 ms	 7,1%|0 s|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||18|38680:18|Foundation|47.00 ms	 6,6%|2.00 ms|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||19|40440:19|Foundation|18.00 ms	 2,5%|12.00 ms|JSONWriter.serializeString(_:)|
||20|39920:20|Foundation|2.00 ms	 0,3%|0 s|specialized Array.append<A>(contentsOf:)|
||21|39920:21|libsystem_platform.dylib|2.00 ms	 0,3%|2.00 ms|_platform_memmove [disassembly]|
||20|39720:20|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||20|38600:20|Foundation|1.00 ms	 0,1%|0 s|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||21|38600:21|libswiftCore.dylib|1.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||22|38600:22|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||23|38600:23|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|_xzm_xzone_chunk_free|
||24|38600:24|libsystem_kernel.dylib|1.00 ms	 0,1%|1.00 ms|madvise [disassembly]|
||20|38640:20|Foundation|1.00 ms	 0,1%|1.00 ms|specialized UnsafeBufferPointer._copyContents(initializing:)|
||20|39760:20|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||19|39680:19|Foundation|12.00 ms	 1,7%|0 s|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||20|40160:20|Foundation|11.00 ms	 1,6%|7.00 ms|JSONWriter.serializeString(_:)|
||21|40080:21|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift_release|
||21|40040:21|Foundation|1.00 ms	 0,1%|0 s|specialized Array.append<A>(contentsOf:)|
||22|40040:22|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||21|39320:21|Foundation|1.00 ms	 0,1%|1.00 ms|specialized UnsafeBufferPointer._copyContents(initializing:)|
||20|39680:20|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_isUniquelyReferenced_nonNull_native|
||19|39120:19|Foundation|2.00 ms	 0,3%|2.00 ms|DYLD-STUB$$swift_isUniquelyReferenced_nonNull_native|
||19|40000:19|Foundation|2.00 ms	 0,3%|1.00 ms|specialized Array.append<A>(contentsOf:)|
||20|38760:20|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||19|38880:19|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift_bridgeObjectRetain|
||19|39640:19|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift_isUniquelyReferenced_nonNull_native|
||19|39520:19|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||19|40680:19|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_bridgeObjectRelease|
||19|40480:19|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_bridgeObjectRetain|
||19|39600:19|Foundation|1.00 ms	 0,1%|1.00 ms|specialized Array._makeUniqueAndReserveCapacityIfNotUnique()|
||19|40560:19|Foundation|1.00 ms	 0,1%|1.00 ms|specialized Array._reserveCapacityAssumingUniqueBuffer(oldCount:)|
||19|39160:19|Foundation|1.00 ms	 0,1%|0 s|specialized Array.append<A>(contentsOf:)|
||20|39160:20|Foundation|1.00 ms	 0,1%|0 s|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||21|39160:21|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_allocObject|
||19|40640:19|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||18|40200:18|Foundation|1.00 ms	 0,1%|1.00 ms|specialized Array._reserveCapacityAssumingUniqueBuffer(oldCount:)|
||18|39560:18|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||18|39800:18|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRetain|
||17|40320:17|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift_bridgeObjectRelease|
||17|39040:17|Foundation|1.00 ms	 0,1%|1.00 ms|outlined copy of JSONEncoderValue|
||17|39000:17|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRetain|
||15|40760:15|libswiftCore.dylib|28.00 ms	 4,0%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||16|40760:16|libswiftCore.dylib|28.00 ms	 4,0%|0 s|_swift_release_dealloc|
||17|40760:17|libswiftCore.dylib|28.00 ms	 4,0%|0 s|_DictionaryStorage.__deallocating_deinit|
||18|40760:18|libswiftCore.dylib|28.00 ms	 4,0%|0 s|_DictionaryStorage.deinit|
||19|40760:19|libswiftCore.dylib|28.00 ms	 4,0%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||20|40760:20|libswiftCore.dylib|28.00 ms	 4,0%|0 s|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||21|40760:21|libswiftCore.dylib|28.00 ms	 4,0%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||22|40760:22|libswiftCore.dylib|28.00 ms	 4,0%|0 s|_swift_release_dealloc|
||23|40760:23|libswiftCore.dylib|28.00 ms	 4,0%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||24|40760:24|libswiftCore.dylib|28.00 ms	 4,0%|0 s|swift::swift_cvw_arrayDestroy(swift::OpaqueValue*, unsigned long, unsigned long, swift::TargetMetadata<swift::InProcess> const*)|
||25|40760:25|libswiftCore.dylib|28.00 ms	 4,0%|0 s|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||26|40760:26|libswiftCore.dylib|28.00 ms	 4,0%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||27|40760:27|libswiftCore.dylib|28.00 ms	 4,0%|0 s|_swift_release_dealloc|
||28|40760:28|libsystem_malloc.dylib|17.00 ms	 2,4%|0 s|__xzm_xzone_free_to_freelist_chunk|
||29|40760:29|libsystem_kernel.dylib|17.00 ms	 2,4%|17.00 ms|madvise [disassembly]|
||28|41040:28|libswiftCore.dylib|11.00 ms	 1,6%|0 s|_DictionaryStorage.__deallocating_deinit|
||29|41160:29|libswiftCore.dylib|10.00 ms	 1,4%|0 s|_DictionaryStorage.deinit|
||30|40880:30|libswiftCore.dylib|9.00 ms	 1,3%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||31|41480:31|libswiftCore.dylib|7.00 ms	 1,0%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||32|41800:32|libswiftCore.dylib|6.00 ms	 0,8%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||33|41800:33|libswiftCore.dylib|5.00 ms	 0,7%|0 s|_swift_release_dealloc|
||34|41800:34|libswiftCore.dylib|5.00 ms	 0,7%|0 s|_DictionaryStorage.__deallocating_deinit|
||35|40800:35|libswiftCore.dylib|4.00 ms	 0,6%|1.00 ms|_DictionaryStorage.deinit|
||36|41680:36|libswiftCore.dylib|3.00 ms	 0,4%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||37|41120:37|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|OUTLINED_FUNCTION_0|
||37|41680:37|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||35|41800:35|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||33|41600:33|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$free|
||31|40880:31|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|OUTLINED_FUNCTION_0|
||30|41160:30|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||29|41040:29|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||15|41920:15|libsystem_platform.dylib|3.00 ms	 0,4%|3.00 ms|_platform_memmove [disassembly]|
||13|28840:13|HitchyCart|11.00 ms	 1,6%|0 s|specialized Dictionary.init(dictionaryLiteral:) [inlined]|
||14|28600:14|HitchyCart|10.00 ms	 1,4%|0 s|specialized Dictionary.init(dictionaryLiteral:)|
||15|28600:15|HitchyCart|2.00 ms	 0,3%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||16|28600:16|HitchyCart|2.00 ms	 0,3%|0 s|protocol witness for Hashable._rawHashValue(seed:) in conformance String [inlined]|
||17|28600:17|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|String.hash(into:)|
||18|28680:18|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|Hasher.combine(bytes:)|
||15|28640:15|HitchyCart|2.00 ms	 0,3%|2.00 ms|specialized __RawDictionaryStorage.find<A>(_:hashValue:)|
||15|28440:15|HitchyCart|2.00 ms	 0,3%|1.00 ms|specialized _NativeDictionary.init(capacity:) [inlined]|
||16|28920:16|libswiftCore.dylib|1.00 ms	 0,1%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||17|28920:17|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||18|28920:18|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||19|28920:19|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||15|29080:15|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_stringCompareWithSmolCheck(_:_:expecting:)|
||15|28280:15|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|Hasher._finalize()|
||15|28400:15|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|Hasher.init(_seed:)|
||15|28960:15|HitchyCart|1.00 ms	 0,1%|1.00 ms|specialized _NativeDictionary._insert(at:key:value:) [inlined]|
||14|28840:14|HitchyCart|1.00 ms	 0,1%|0 s|specialized _ContiguousArrayStorage.__deallocating_deinit [inlined]|
||15|28840:15|HitchyCart|1.00 ms	 0,1%|0 s|specialized _ContiguousArrayStorage.deinit [inlined]|
||16|28840:16|HitchyCart|1.00 ms	 0,1%|0 s|specialized UnsafeMutablePointer.deinitialize(count:) [inlined]|
||17|28840:17|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_arrayDestroy|
||18|28840:18|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||13|42240:13|libswiftCore.dylib|10.00 ms	 1,4%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||14|42240:14|libswiftCore.dylib|10.00 ms	 1,4%|0 s|_swift_release_dealloc|
||15|42240:15|libswiftCore.dylib|10.00 ms	 1,4%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||16|42240:16|libswiftCore.dylib|10.00 ms	 1,4%|0 s|swift_arrayDestroy|
||17|42120:17|libswiftCore.dylib|8.00 ms	 1,1%|2.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||18|42040:18|libswiftCore.dylib|4.00 ms	 0,6%|0 s|_swift_release_dealloc|
||19|42200:19|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|__xzm_xzone_free_to_freelist_chunk|
||20|42200:20|libsystem_kernel.dylib|1.00 ms	 0,1%|1.00 ms|madvise [disassembly]|
||19|42360:19|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_DictionaryStorage.__deallocating_deinit|
||20|42360:20|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||19|42040:19|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$_platform_bzero|
||19|42280:19|libsystem_pthread.dylib|1.00 ms	 0,1%|1.00 ms|pthread_getspecific [disassembly]|
||18|42080:18|libsystem_malloc.dylib|2.00 ms	 0,3%|2.00 ms|__xzm_xzone_free_to_freelist_chunk|
||17|42240:17|HitchyCart|2.00 ms	 0,3%|0 s|destroy for CartItem|
||18|42240:18|libswiftCore.dylib|2.00 ms	 0,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||19|42240:19|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_free|
||19|42320:19|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||20|42320:20|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_ContiguousArrayStorage.__deallocating_deinit|
||13|28320:13|HitchyCart|8.00 ms	 1,1%|1.00 ms|specialized DefaultStringInterpolation.appendInterpolation<A>(_:) [inlined]|
||14|28720:14|libswiftCore.dylib|6.00 ms	 0,8%|2.00 ms|0x1c176f7ac (libswiftCore.dylib +0x1dca09) <BDBE9CA8-79E7-31D0-A51A-108717EC6254>|
||15|29040:15|libswiftCore.dylib|4.00 ms	 0,6%|4.00 ms|specialized _BinaryIntegerToASCII<A>(negative:magnitude:radix:uppercase:buffer:)|
||14|28760:14|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|specialized _BinaryIntegerToASCII<A>(negative:magnitude:radix:uppercase:buffer:)|
||13|28880:13|HitchyCart|2.00 ms	 0,3%|0 s|specialized _allocateUninitializedArray<A>(_:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||14|28880:14|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|swift_allocObject|
||15|28240:15|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||16|28240:16|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||13|28520:13|HitchyCart|2.00 ms	 0,3%|0 s|specialized DefaultStringInterpolation.appendInterpolation<A>(_:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||14|28520:14|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_StringGuts.append(_:)|
||15|28520:15|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_StringGuts.prepareForAppendInPlace(totalCount:otherUTF8Count:)|
||14|28800:14|libswiftCore.dylib|1.00 ms	 0,1%|0 s|0x1c176f7ac (libswiftCore.dylib +0x1dca09) <BDBE9CA8-79E7-31D0-A51A-108717EC6254>|
||15|28800:15|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|specialized _BinaryIntegerToASCII<A>(negative:magnitude:radix:uppercase:buffer:)|
||12|28160:12|HitchyCart|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_bridgeObjectRelease|
||11|56400:11|HitchyCart|342.00 ms	48,4%|0 s|CartViewModel.handlePayload(_:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:118)|
||12|56400:12|HitchyCart|342.00 ms	48,4%|0 s|static FeedMapper.parseCartResponse(_:) [inlined]|
||13|56400:13|HitchyCart|342.00 ms	48,4%|0 s|specialized static FeedMapper.parseCartResponse(_:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:126)|
||14|56400:14|Foundation|342.00 ms	48,4%|0 s|dispatch thunk of JSONDecoder.decode<A>(_:from:)|
||15|56400:15|Foundation|342.00 ms	48,4%|0 s|JSONDecoder.decode<A>(_:from:)|
||16|56400:16|Foundation|342.00 ms	48,4%|0 s|<deduplicated_symbol>|
||17|56400:17|Foundation|342.00 ms	48,4%|0 s|partial apply for closure #1 in static JSONDecoder.withUTF8Representation<A>(of:_:)|
||18|56400:18|Foundation|342.00 ms	48,4%|0 s|closure #1 in static JSONDecoder.withUTF8Representation<A>(of:_:)|
||19|56400:19|Foundation|342.00 ms	48,4%|0 s|partial apply for closure #1 in JSONDecoder._decode<A>(_:from:)|
||20|56400:20|Foundation|342.00 ms	48,4%|0 s|closure #1 in JSONDecoder._decode<A>(_:from:)|
||21|49480:21|Foundation|290.00 ms	41,0%|0 s|partial apply for closure #1 in JSONDecoder.decode<A>(_:from:)|
||22|49480:22|Foundation|290.00 ms	41,0%|0 s|specialized JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||23|49480:23|libswiftCore.dylib|290.00 ms	41,0%|0 s|dispatch thunk of Decodable.init(from:)|
||24|49480:24|HitchyCart|290.00 ms	41,0%|0 s|protocol witness for Decodable.init(from:) in conformance CartResponse|
||25|49480:25|HitchyCart|290.00 ms	41,0%|0 s|CartResponse.init(from:) [inlined]|
||26|49480:26|HitchyCart|290.00 ms	41,0%|0 s|specialized CartResponse.init(from:)|
||27|49480:27|libswiftCore.dylib|290.00 ms	41,0%|0 s|KeyedDecodingContainer.decode<A>(_:forKey:)|
||28|49480:28|libswiftCore.dylib|290.00 ms	41,0%|0 s|_KeyedDecodingContainerBox.decode<A, B>(_:forKey:)|
||29|49480:29|Foundation|290.00 ms	41,0%|0 s|protocol witness for KeyedDecodingContainerProtocol.decode<A>(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||30|49480:30|Foundation|290.00 ms	41,0%|0 s|<deduplicated_symbol>|
||31|49480:31|Foundation|290.00 ms	41,0%|0 s|JSONDecoderImpl.KeyedContainer.decode<A>(_:forKey:)|
||32|49480:32|Foundation|290.00 ms	41,0%|0 s|JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||33|49480:33|libswiftCore.dylib|290.00 ms	41,0%|0 s|dispatch thunk of Decodable.init(from:)|
||34|49480:34|libswiftCore.dylib|290.00 ms	41,0%|0 s|protocol witness for Decodable.init(from:) in conformance <A> [A]|
||35|49480:35|libswiftCore.dylib|290.00 ms	41,0%|0 s|Array<A>.init(from:)|
||36|54640:36|Foundation|288.00 ms	40,7%|0 s|protocol witness for UnkeyedDecodingContainer.decode<A>(_:) in conformance JSONDecoderImpl.UnkeyedContainer|
||37|54640:37|Foundation|288.00 ms	40,7%|0 s|JSONDecoderImpl.UnkeyedContainer.decode<A>(_:)|
||38|54640:38|Foundation|288.00 ms	40,7%|0 s|specialized JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||39|51160:39|libswiftCore.dylib|280.00 ms	39,6%|0 s|dispatch thunk of Decodable.init(from:)|
||40|51160:40|HitchyCart|280.00 ms	39,6%|0 s|protocol witness for Decodable.init(from:) in conformance CartItem|
||41|51160:41|HitchyCart|280.00 ms	39,6%|0 s|CartItem.init(from:) [inlined]|
||42|51040:42|HitchyCart|278.00 ms	39,3%|0 s|specialized CartItem.init(from:)|
||43|55240:43|libswiftCore.dylib|219.00 ms	31,0%|0 s|KeyedDecodingContainer.decode<A>(_:forKey:)|
||44|44560:44|libswiftCore.dylib|218.00 ms	30,8%|0 s|_KeyedDecodingContainerBox.decode<A, B>(_:forKey:)|
||45|48800:45|Foundation|214.00 ms	30,3%|0 s|protocol witness for KeyedDecodingContainerProtocol.decode<A>(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||46|48800:46|Foundation|214.00 ms	30,3%|0 s|<deduplicated_symbol>|
||47|54800:47|Foundation|209.00 ms	29,6%|0 s|JSONDecoderImpl.KeyedContainer.decode<A>(_:forKey:)|
||48|55200:48|Foundation|198.00 ms	28,0%|1.00 ms|JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||49|50120:49|libswiftCore.dylib|195.00 ms	27,6%|1.00 ms|dispatch thunk of Decodable.init(from:)|
||50|56240:50|libswiftCore.dylib|138.00 ms	19,5%|0 s|protocol witness for Decodable.init(from:) in conformance <> [A : B]|
||51|56000:51|libswiftCore.dylib|137.00 ms	19,4%|0 s|Dictionary<>.init(from:)|
||52|51920:52|libswiftCore.dylib|38.00 ms	 5,4%|0 s|_KeyedDecodingContainerBox.allKeys.getter|
||53|47960:53|Foundation|18.00 ms	 2,5%|3.00 ms|JSONDecoderImpl.KeyedContainer.allKeys.getter|
||54|46440:54|Foundation|7.00 ms	 1,0%|0 s|Array._createNewBuffer(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|52840:55|Foundation|6.00 ms	 0,8%|0 s|_ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||56|52840:56|libswiftCore.dylib|5.00 ms	 0,7%|0 s|_ContiguousArrayBuffer.init(_uninitializedCount:minimumCapacity:)|
||57|45840:57|libswiftCore.dylib|3.00 ms	 0,4%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||58|53280:58|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||58|45840:58|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||59|45840:59|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||60|45840:60|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||61|45840:61|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memcmp [disassembly]|
||57|50720:57|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|malloc_size|
||57|52840:57|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||58|52840:58|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||59|52840:59|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||56|52000:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||55|46440:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_ArrayBuffer.capacity.getter|
||54|50000:54|libswiftCore.dylib|6.00 ms	 0,8%|2.00 ms|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||55|51280:55|libswiftCore.dylib|4.00 ms	 0,6%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||56|53560:56|libswiftCore.dylib|3.00 ms	 0,4%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||57|53560:57|libswiftCore.dylib|3.00 ms	 0,4%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||58|48720:58|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|std::__1::pair<swift::HashMapElementWrapper<swift::GenericCacheEntry>*, unsigned int> swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::find<swift::MetadataCacheKey>(swift::MetadataCacheKey const&, swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::IndexStorage, unsigned long, swift::HashMapElementWrapper<swift::GenericCacheEntry>*)|
||59|47240:59|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::MetadataCacheKey::operator==(swift::MetadataCacheKey const&) const|
||56|51280:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||54|56080:54|Foundation|1.00 ms	 0,1%|0 s|_ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|56080:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_arrayInitWithCopy|
||54|53080:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|specialized _DictionaryCodingKey.init(stringValue:)|
||53|48520:53|libswiftCore.dylib|11.00 ms	 1,6%|0 s|specialized _arrayForceCast<A, B>(_:)|
||54|46240:54|libswiftCore.dylib|9.00 ms	 1,3%|0 s|swift_dynamicCast|
||55|46240:55|libswiftCore.dylib|9.00 ms	 1,3%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||56|46240:56|libswiftCore.dylib|9.00 ms	 1,3%|1.00 ms|tryCastToConstrainedOpaqueExistential(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||57|53920:57|libswiftCore.dylib|6.00 ms	 0,8%|0 s|_conformsToProtocols(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetExistentialTypeMetadata<swift::InProcess> const*, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||58|50440:58|libswiftCore.dylib|5.00 ms	 0,7%|0 s|swift::_conformsToProtocolInContext(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||59|50440:59|libswiftCore.dylib|5.00 ms	 0,7%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||60|50440:60|libswiftCore.dylib|5.00 ms	 0,7%|0 s|swift_conformsToProtocolWithExecutionContext|
||61|50440:61|libswiftCore.dylib|4.00 ms	 0,6%|1.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||62|52360:62|dyld_sim|2.00 ms	 0,3%|0 s|dyld4::APIs::_dyld_find_protocol_conformance(void const*, void const*, void const*) const [disassembly]|
||63|52360:63|dyld_sim|2.00 ms	 0,3%|0 s|<deduplicated_symbol> [disassembly]|
||64|52360:64|dyld_sim|1.00 ms	 0,1%|1.00 ms|<deduplicated_symbol> [disassembly]|
||64|44880:64|dyld_sim|1.00 ms	 0,1%|0 s|<deduplicated_symbol> [disassembly]|
||65|44880:65|dyld_sim|1.00 ms	 0,1%|1.00 ms|objc::lookup8(unsigned char const*, unsigned long, unsigned long long) [disassembly]|
||62|51760:62|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||61|47080:61|libdyld.dylib|1.00 ms	 0,1%|1.00 ms|_dyld_find_protocol_conformance|
||58|53920:58|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_isInConformanceExecutionContext|
||57|47360:57|libswiftCore.dylib|2.00 ms	 0,3%|0 s|swift::TargetMetadata<swift::InProcess>::allocateBoxForExistentialIn(swift::TargetValueBuffer<swift::InProcess>*) const|
||58|47360:58|libswiftCore.dylib|2.00 ms	 0,3%|0 s|swift_allocBox|
||59|47360:59|libswiftCore.dylib|2.00 ms	 0,3%|0 s|swift_slowAlloc|
||60|47360:60|libsystem_malloc.dylib|2.00 ms	 0,3%|2.00 ms|_xzm_malloc_tc|
||54|45200:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|Array._checkSubscript(_:wasNativeTypeChecked:)|
||54|48520:54|libswiftCore.dylib|1.00 ms	 0,1%|0 s|specialized ContiguousArray._createNewBuffer(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|48520:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|specialized _ContiguousArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||53|55520:53|libswiftCore.dylib|4.00 ms	 0,6%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||54|55720:54|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||55|47600:55|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|_ContiguousArrayStorage.__deallocating_deinit|
||56|49960:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_arrayDestroy|
||55|55720:55|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$pthread_getspecific|
||53|49520:53|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||54|55440:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||53|51920:53|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_swift_isClassOrObjCExistentialType|
||53|46320:53|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|protocol witness for CodingKey.init(stringValue:) in conformance _DictionaryCodingKey|
||53|50760:53|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||54|50760:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||52|52880:52|libswiftCore.dylib|34.00 ms	 4,8%|1.00 ms|_KeyedDecodingContainerBox.decode<A, B>(_:forKey:)|
||53|52160:53|Foundation|23.00 ms	 3,3%|1.00 ms|protocol witness for KeyedDecodingContainerProtocol.decode<A>(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||54|49080:54|Foundation|22.00 ms	 3,1%|0 s|<deduplicated_symbol>|
||55|47840:55|Foundation|20.00 ms	 2,8%|0 s|JSONDecoderImpl.KeyedContainer.decode<A>(_:forKey:)|
||56|46480:56|Foundation|13.00 ms	 1,8%|1.00 ms|JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||57|47280:57|libswiftCore.dylib|5.00 ms	 0,7%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||58|44800:58|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||59|44800:59|Foundation|3.00 ms	 0,4%|0 s|__swift__destructor|
||60|44800:60|libswiftCore.dylib|3.00 ms	 0,4%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||61|44800:61|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||62|47640:62|libsystem_malloc.dylib|2.00 ms	 0,3%|2.00 ms|_xzm_free_tc|
||62|44800:62|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_deallocObject|
||58|48760:58|Foundation|1.00 ms	 0,1%|1.00 ms|__swift__destructor|
||58|47280:58|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$free|
||57|51720:57|libswiftCore.dylib|5.00 ms	 0,7%|0 s|dispatch thunk of Decodable.init(from:)|
||58|55960:58|libswiftCore.dylib|4.00 ms	 0,6%|0 s|protocol witness for Decodable.init(from:) in conformance String|
||59|55960:59|Foundation|4.00 ms	 0,6%|0 s|protocol witness for SingleValueDecodingContainer.decode(_:) in conformance JSONDecoderImpl|
||60|54280:60|Foundation|3.00 ms	 0,4%|0 s|specialized JSONDecoderImpl.decode(_:)|
||61|48840:61|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$os_unfair_lock_lock|
||61|55160:61|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|os_unfair_lock_unlock [disassembly]|
||61|54280:61|Foundation|1.00 ms	 0,1%|1.00 ms|specialized JSONDecoderImpl.unwrapString<A>(from:for:_:)|
||60|55960:60|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_release_x26|
||58|51720:58|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|__swift_destroy_boxed_opaque_existential_1Tm|
||57|49560:57|Foundation|1.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||58|49560:58|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocBox|
||59|49560:59|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||60|49560:60|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||57|50640:57|Foundation|1.00 ms	 0,1%|1.00 ms|type metadata accessor for JSONDecoderImpl|
||56|44960:56|Foundation|4.00 ms	 0,6%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||57|54400:57|libswiftCore.dylib|2.00 ms	 0,3%|0 s|String.hash(into:)|
||58|54400:58|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|Hasher.combine(bytes:)|
||57|55640:57|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|Hasher.combine(bytes:)|
||57|44960:57|Foundation|1.00 ms	 0,1%|1.00 ms|specialized __RawDictionaryStorage.find<A>(_:hashValue:)|
||56|47480:56|Foundation|1.00 ms	 0,1%|1.00 ms|<deduplicated_symbol>|
||56|47840:56|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$String.hash(into:)|
||56|54200:56|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_isUniquelyReferenced_nonNull_native|
||55|49080:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|<deduplicated_symbol>|
||55|49120:55|Foundation|1.00 ms	 0,1%|1.00 ms|specialized __RawDictionaryStorage.find<A>(_:)|
||53|54720:53|libswiftCore.dylib|6.00 ms	 0,8%|3.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||54|53760:54|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|void multiPayloadEnumFN<&handleRefCountsInitWithCopy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*, unsigned char*)|
||54|54960:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||53|48600:53|libswiftCore.dylib|2.00 ms	 0,3%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||54|48600:54|Foundation|2.00 ms	 0,3%|2.00 ms|get_enum_tag_for_layout_string 10Foundation15_CodingPathNodeO|
||53|48880:53|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRetain|
||53|50360:53|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||52|44480:52|Foundation|18.00 ms	 2,5%|0 s|protocol witness for Decoder.container<A>(keyedBy:) in conformance JSONDecoderImpl|
||53|44480:53|Foundation|18.00 ms	 2,5%|0 s|JSONDecoderImpl.container<A>(keyedBy:)|
||54|54240:54|Foundation|13.00 ms	 1,8%|0 s|static JSONDecoderImpl.KeyedContainer.stringify(objectRegion:using:codingPathNode:keyDecodingStrategy:)|
||55|50800:55|libswiftCore.dylib|4.00 ms	 0,6%|1.00 ms|Dictionary._Variant.reserveCapacity(_:)|
||56|52800:56|libswiftCore.dylib|2.00 ms	 0,3%|0 s|__swift_instantiateGenericMetadata|
||57|52800:57|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||58|45520:58|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||59|45520:59|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||60|45520:60|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::MetadataCacheKey::operator==(swift::MetadataCacheKey const&) const|
||56|53040:56|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||57|53040:57|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|static _DictionaryStorage.allocate(scale:age:seed:)|
||55|51480:55|Foundation|4.00 ms	 0,6%|4.00 ms|JSONMap.loadValue(at:)|
||55|54080:55|Foundation|3.00 ms	 0,4%|0 s|specialized JSONDecoderImpl.unwrapString<A>(from:for:_:)|
||56|54080:56|libswiftCore.dylib|3.00 ms	 0,4%|0 s|static String._tryFromUTF8(_:)|
||57|54080:57|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|specialized static String._uncheckedFromUTF8(_:isASCII:precalculatedUTF16Count:)|
||57|49160:57|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_allASCII(_:)|
||55|44720:55|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$Hasher.init(_seed:)|
||55|54240:55|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|os_unfair_lock_lock [disassembly]|
||54|55080:54|Foundation|2.00 ms	 0,3%|0 s|__swift_instantiateGenericMetadata|
||55|55080:55|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||56|47160:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||54|45640:54|Foundation|1.00 ms	 0,1%|1.00 ms|JSONMap.loadValue(at:)|
||54|44480:54|libswiftCore.dylib|1.00 ms	 0,1%|0 s|KeyedDecodingContainer.init<A>(_:)|
||55|44480:55|libswiftCore.dylib|1.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||56|44480:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||54|52200:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain_x28|
||52|51000:52|libswiftCore.dylib|17.00 ms	 2,4%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||53|45440:53|libswiftCore.dylib|14.00 ms	 2,0%|0 s|_swift_release_dealloc|
||54|52520:54|libswiftCore.dylib|7.00 ms	 1,0%|0 s|_KeyedDecodingContainerBox.__deallocating_deinit|
||55|45160:55|libswiftCore.dylib|6.00 ms	 0,8%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||56|45160:56|libswiftCore.dylib|6.00 ms	 0,8%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||57|50080:57|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||58|50080:58|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_DictionaryStorage.__deallocating_deinit|
||59|50080:59|libswiftCore.dylib|3.00 ms	 0,4%|3.00 ms|_DictionaryStorage.deinit|
||57|54320:57|libsystem_malloc.dylib|2.00 ms	 0,3%|2.00 ms|_free|
||55|52520:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||54|45120:54|libswiftCore.dylib|5.00 ms	 0,7%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||55|49200:55|libswiftCore.dylib|4.00 ms	 0,6%|0 s|swift_arrayDestroy|
||56|49200:56|libswiftCore.dylib|4.00 ms	 0,6%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||57|51320:57|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||58|46600:58|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memset [disassembly]|
||58|51320:58|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$pthread_getspecific|
||58|50880:58|libsystem_pthread.dylib|1.00 ms	 0,1%|1.00 ms|pthread_getspecific [disassembly]|
||57|49200:57|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_free|
||55|45120:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::metadataimpl::ValueWitnesses<swift::metadataimpl::OpaqueExistentialBox<1u>>::destroy(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||54|45440:54|libsystem_pthread.dylib|1.00 ms	 0,1%|1.00 ms|pthread_getspecific [disassembly]|
||54|45880:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_arrayDestroy|
||53|45080:53|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_free|
||53|52760:53|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_deallocClassInstance|
||52|49280:52|libswiftCore.dylib|12.00 ms	 1,7%|1.00 ms|_NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||53|56040:53|libswiftCore.dylib|6.00 ms	 0,8%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||54|56040:54|libswiftCore.dylib|6.00 ms	 0,8%|0 s|swift_allocObject|
||55|56040:55|libswiftCore.dylib|6.00 ms	 0,8%|0 s|swift_slowAlloc|
||56|44840:56|libsystem_malloc.dylib|3.00 ms	 0,4%|3.00 ms|_xzm_xzone_thread_cache_fill_and_malloc|
||56|56040:56|libsystem_malloc.dylib|2.00 ms	 0,3%|2.00 ms|_xzm_malloc_tc|
||56|53480:56|libsystem_pthread.dylib|1.00 ms	 0,1%|1.00 ms|pthread_getspecific [disassembly]|
||53|47800:53|libswiftCore.dylib|2.00 ms	 0,3%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||54|47800:54|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||55|48680:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||55|47800:55|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||56|47800:56|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||57|47800:57|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::HashMapElementWrapper<swift::GenericCacheEntry>*, unsigned int> swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::find<swift::MetadataCacheKey>(swift::MetadataCacheKey const&, swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::IndexStorage, unsigned long, swift::HashMapElementWrapper<swift::GenericCacheEntry>*)|
||53|44600:53|libswiftCore.dylib|2.00 ms	 0,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||54|44600:54|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_release_dealloc|
||55|44600:55|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_free_tc|
||55|44920:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_deallocObject|
||53|50160:53|libswiftCore.dylib|1.00 ms	 0,1%|0 s|protocol witness for Hashable._rawHashValue(seed:) in conformance Character|
||54|50160:54|libswiftCore.dylib|1.00 ms	 0,1%|0 s|String.hash(into:)|
||55|50160:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|Hasher.combine(bytes:)|
||52|52640:52|libswiftCore.dylib|6.00 ms	 0,8%|1.00 ms|specialized _arrayForceCast<A, B>(_:)|
||53|47040:53|libswiftCore.dylib|3.00 ms	 0,4%|0 s|specialized ContiguousArray._createNewBuffer(bufferIsUnique:minimumCapacity:growForAppend:)|
||54|47040:54|libswiftCore.dylib|3.00 ms	 0,4%|0 s|specialized _ContiguousArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|53960:55|libobjc.A.dylib|2.00 ms	 0,3%|2.00 ms|DYLD-STUB$$objc_msgSend|
||55|47040:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|specialized UnsafeMutablePointer.initialize(from:count:)|
||53|46800:53|libswiftCore.dylib|1.00 ms	 0,1%|0 s|outlined init with copy of CodingKey|
||54|46800:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain_x19|
||53|52120:53|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_dynamicCast|
||54|52120:54|libswiftCore.dylib|1.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||55|52120:55|libswiftCore.dylib|1.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||56|52120:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|initializeWithCopy for _DictionaryCodingKey|
||52|49040:52|libswiftCore.dylib|3.00 ms	 0,4%|0 s|__RawDictionaryStorage.find<A>(_:)|
||53|49040:53|libswiftCore.dylib|3.00 ms	 0,4%|3.00 ms|Hasher._finalize()|
||52|55920:52|libswiftCore.dylib|2.00 ms	 0,3%|0 s|__swift_instantiateGenericMetadata|
||53|55920:53|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||54|55920:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||54|45040:54|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||55|45040:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||52|55480:52|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|swift_dynamicCast|
||53|55400:53|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||52|50680:52|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|__RawDictionaryStorage.find<A>(_:hashValue:)|
||52|53800:52|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|protocol witness for Hashable._rawHashValue(seed:) in conformance Character|
||52|50560:52|Foundation|1.00 ms	 0,1%|1.00 ms|protocol witness for KeyedDecodingContainerProtocol.codingPath.getter in conformance JSONDecoderImpl.KeyedContainer<A>|
||52|51080:52|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_cvw_initWithCopy|
||52|56000:52|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||51|56240:51|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||50|48160:50|libswiftCore.dylib|55.00 ms	 7,8%|0 s|protocol witness for Decodable.init(from:) in conformance <A> [A]|
||51|48160:51|libswiftCore.dylib|55.00 ms	 7,8%|1.00 ms|Array<A>.init(from:)|
||52|54360:52|Foundation|28.00 ms	 4,0%|0 s|protocol witness for UnkeyedDecodingContainer.decode<A>(_:) in conformance JSONDecoderImpl.UnkeyedContainer|
||53|54360:53|Foundation|28.00 ms	 4,0%|0 s|JSONDecoderImpl.UnkeyedContainer.decode<A>(_:)|
||54|53160:54|Foundation|22.00 ms	 3,1%|2.00 ms|specialized JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||55|51120:55|libswiftCore.dylib|8.00 ms	 1,1%|0 s|dispatch thunk of Decodable.init(from:)|
||56|53720:56|libswiftCore.dylib|6.00 ms	 0,8%|1.00 ms|protocol witness for Decodable.init(from:) in conformance String|
||57|52960:57|Foundation|5.00 ms	 0,7%|0 s|protocol witness for SingleValueDecodingContainer.decode(_:) in conformance JSONDecoderImpl|
||58|52320:58|Foundation|4.00 ms	 0,6%|0 s|specialized JSONDecoderImpl.decode(_:)|
||59|52320:59|Foundation|4.00 ms	 0,6%|0 s|specialized JSONDecoderImpl.unwrapString<A>(from:for:_:)|
||60|45360:60|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|specialized static String._uncheckedFromUTF8(_:isASCII:precalculatedUTF16Count:)|
||60|52320:60|libswiftCore.dylib|2.00 ms	 0,3%|0 s|static String._tryFromUTF8(_:)|
||61|52320:61|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|_allASCII(_:)|
||58|52960:58|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain_x26|
||56|51120:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|__swift_destroy_boxed_opaque_existential_1Tm|
||56|47680:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||55|47920:55|libswiftCore.dylib|6.00 ms	 0,8%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||56|54760:56|libswiftCore.dylib|4.00 ms	 0,6%|0 s|_swift_release_dealloc|
||57|50960:57|Foundation|3.00 ms	 0,4%|1.00 ms|__swift__destructor|
||58|50280:58|libswiftCore.dylib|2.00 ms	 0,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||59|50280:59|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_release_dealloc|
||60|50280:60|Foundation|1.00 ms	 0,1%|1.00 ms|__swift_exist.box.addr_destructor.35|
||60|49760:60|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memset [disassembly]|
||57|54760:57|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_free_tc|
||56|53680:56|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_free|
||55|46200:55|libswiftCore.dylib|5.00 ms	 0,7%|0 s|swift_allocObject|
||56|54440:56|libswiftCore.dylib|4.00 ms	 0,6%|0 s|swift_slowAlloc|
||57|45320:57|libsystem_malloc.dylib|2.00 ms	 0,3%|2.00 ms|_xzm_malloc_tc|
||57|54440:57|libsystem_pthread.dylib|2.00 ms	 0,3%|2.00 ms|pthread_getspecific [disassembly]|
||56|46200:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$malloc_type_malloc|
||55|49600:55|libobjc.A.dylib|1.00 ms	 0,1%|1.00 ms|objc_opt_self|
||54|54360:54|Foundation|1.00 ms	 0,1%|1.00 ms|0x1c09cb080 (Foundation +0x511089) <CDDBF2AA-AEE1-3CE4-852F-304E1A7037FE>|
||54|48640:54|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_isUniquelyReferenced_nonNull_native|
||54|48320:54|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_release_x22|
||54|48280:54|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_retain_x22|
||54|50400:54|Foundation|1.00 ms	 0,1%|1.00 ms|JSONMap.loadValue(at:)|
||54|48240:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain_x26|
||52|47880:52|libswiftCore.dylib|21.00 ms	 3,0%|0 s|Array.append(_:)|
||53|45400:53|libswiftCore.dylib|12.00 ms	 1,7%|0 s|Array._reserveCapacityAssumingUniqueBuffer(oldCount:)|
||54|45240:54|libswiftCore.dylib|11.00 ms	 1,6%|0 s|_ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|45240:55|libswiftCore.dylib|5.00 ms	 0,7%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||56|55040:56|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||57|46040:57|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_free_tc|
||57|55040:57|libsystem_pthread.dylib|1.00 ms	 0,1%|1.00 ms|pthread_getspecific [disassembly]|
||57|54000:57|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_deallocObject|
||56|52560:56|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$free|
||55|46840:55|libswiftCore.dylib|3.00 ms	 0,4%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||56|46840:56|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||57|54680:57|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||57|46840:57|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||58|46840:58|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||59|46840:59|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memcmp [disassembly]|
||55|55000:55|libswiftCore.dylib|2.00 ms	 0,3%|0 s|swift_allocObject|
||56|55000:56|libswiftCore.dylib|2.00 ms	 0,3%|0 s|swift_slowAlloc|
||57|51680:57|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_xzone_thread_cache_fill_and_malloc|
||57|55000:57|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$pthread_getspecific|
||55|48920:55|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|malloc_size|
||56|48920:56|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|xzm_malloc_zone_size|
||54|45400:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||53|53600:53|libswiftCore.dylib|6.00 ms	 0,8%|2.00 ms|Array._makeUniqueAndReserveCapacityIfNotUnique()|
||54|51640:54|libswiftCore.dylib|4.00 ms	 0,6%|0 s|_ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|51640:55|libswiftCore.dylib|2.00 ms	 0,3%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||56|51640:56|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||57|51640:57|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||58|52720:58|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||59|52720:59|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::HashMapElementWrapper<swift::GenericCacheEntry>*, unsigned int> swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::find<swift::MetadataCacheKey>(swift::MetadataCacheKey const&, swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::IndexStorage, unsigned long, swift::HashMapElementWrapper<swift::GenericCacheEntry>*)|
||55|50480:55|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_ArrayBuffer._copyContents(subRange:initializing:)|
||55|50920:55|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|malloc_size|
||56|50920:56|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|xzm_malloc_zone_size|
||53|46160:53|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift_isUniquelyReferenced_nonNull_native|
||53|47880:53|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_ArrayBuffer.count.getter|
||52|55800:52|libswiftCore.dylib|4.00 ms	 0,6%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||53|55800:53|libswiftCore.dylib|4.00 ms	 0,6%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||54|55800:54|libswiftCore.dylib|3.00 ms	 0,4%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||55|54120:55|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift::MetadataCacheKey::operator==(swift::MetadataCacheKey const&) const|
||54|50320:54|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||52|56320:52|Foundation|1.00 ms	 0,1%|0 s|protocol witness for Decoder.unkeyedContainer() in conformance JSONDecoderImpl|
||53|56320:53|Foundation|1.00 ms	 0,1%|0 s|JSONDecoderImpl.unkeyedContainer()|
||54|56320:54|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||55|56320:55|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||56|56320:56|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||50|48080:50|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|Dictionary<>.init(from:)|
||49|49920:49|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||50|52680:50|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||51|52680:51|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_free_tc|
||48|55840:48|libswiftCore.dylib|4.00 ms	 0,6%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||49|55840:49|libswiftCore.dylib|4.00 ms	 0,6%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||50|49360:50|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||50|49880:50|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||51|49880:51|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::MetadataCacheEntryBase<swift::GenericCacheEntry, void const*>::awaitSatisfyingState(swift::ConcurrencyControl&, swift::MetadataRequest)|
||50|52040:50|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::MetadataCacheEntryBase<swift::GenericCacheEntry, void const*>::awaitSatisfyingState(swift::ConcurrencyControl&, swift::MetadataRequest)|
||48|49000:48|Foundation|1.00 ms	 0,1%|1.00 ms|<deduplicated_symbol>|
||48|52400:48|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||48|54800:48|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_isUniquelyReferenced_nonNull_native|
||48|49800:48|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_retain_x8|
||48|53240:48|Foundation|1.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||49|53240:49|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_stringCompareWithSmolCheck(_:_:expecting:)|
||48|53880:48|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_isUniquelyReferenced_nonNull_native|
||48|46760:48|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release_x22|
||47|46280:47|HitchyCart|2.00 ms	 0,3%|1.00 ms|protocol witness for CodingKey.stringValue.getter in conformance CartItem.CodingKeys|
||48|50200:48|HitchyCart|1.00 ms	 0,1%|1.00 ms|CartItem.CodingKeys.stringValue.getter [inlined]|
||47|45800:47|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$type metadata accessor for Optional|
||47|53520:47|Foundation|1.00 ms	 0,1%|1.00 ms|JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||47|48800:47|HitchyCart|1.00 ms	 0,1%|1.00 ms|storeEnumTagSinglePayload for CartItem.CodingKeys|
||45|45760:45|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||46|51600:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsInitWithCopy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*, unsigned char*)|
||45|44560:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||45|46680:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||44|55240:44|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||43|48360:43|libswiftCore.dylib|28.00 ms	 4,0%|0 s|dispatch thunk of Decoder.container<A>(keyedBy:)|
||44|48360:44|Foundation|28.00 ms	 4,0%|0 s|protocol witness for Decoder.container<A>(keyedBy:) in conformance JSONDecoderImpl|
||45|48360:45|Foundation|28.00 ms	 4,0%|0 s|JSONDecoderImpl.container<A>(keyedBy:)|
||46|47760:46|Foundation|23.00 ms	 3,3%|0 s|static JSONDecoderImpl.KeyedContainer.stringify(objectRegion:using:codingPathNode:keyDecodingStrategy:)|
||47|54600:47|libswiftCore.dylib|6.00 ms	 0,8%|0 s|Dictionary._Variant.reserveCapacity(_:)|
||48|44440:48|libswiftCore.dylib|4.00 ms	 0,6%|0 s|_NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||49|48480:49|libswiftCore.dylib|1.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||50|48480:50|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||51|48480:51|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||49|54480:49|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|specialized static Hasher._hash(seed:_:)|
||49|48560:49|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|static _DictionaryStorage.allocate(capacity:)|
||49|44440:49|libswiftCore.dylib|1.00 ms	 0,1%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||50|44440:50|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||51|44440:51|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||52|44440:52|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|_xzm_xzone_malloc_tiny|
||53|44440:53|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|_xzm_xzone_malloc_freelist_outlined|
||54|44440:54|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|_xzm_xzone_find_and_malloc_from_freelist_chunk|
||55|44440:55|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_chunk_list_push|
||48|54600:48|libswiftCore.dylib|2.00 ms	 0,3%|0 s|__swift_instantiateGenericMetadata|
||49|54600:49|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||50|54600:50|libswiftCore.dylib|2.00 ms	 0,3%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||51|54600:51|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||52|48120:52|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::HashMapElementWrapper<swift::GenericCacheEntry>*, unsigned int> swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::find<swift::MetadataCacheKey>(swift::MetadataCacheKey const&, swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::IndexStorage, unsigned long, swift::HashMapElementWrapper<swift::GenericCacheEntry>*)|
||47|55600:47|Foundation|6.00 ms	 0,8%|6.00 ms|JSONMap.loadValue(at:)|
||47|47400:47|Foundation|3.00 ms	 0,4%|1.00 ms|specialized JSONDecoderImpl.unwrapString<A>(from:for:_:)|
||48|45960:48|libswiftCore.dylib|2.00 ms	 0,3%|0 s|static String._tryFromUTF8(_:)|
||49|45960:49|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|specialized static String._uncheckedFromUTF8(_:isASCII:precalculatedUTF16Count:)|
||47|53640:47|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|Hasher._finalize()|
||47|56280:47|Foundation|2.00 ms	 0,3%|1.00 ms|specialized __RawDictionaryStorage.find<A>(_:)|
||48|56120:48|libswiftCore.dylib|1.00 ms	 0,1%|0 s|String.hash(into:)|
||49|56120:49|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|Hasher.combine(bytes:)|
||47|46720:47|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift_retain_x28|
||47|47760:47|libswiftCore.dylib|1.00 ms	 0,1%|0 s|Dictionary.reserveCapacity(_:)|
||48|47760:48|libswiftCore.dylib|1.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||49|47760:49|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||47|46520:47|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_retain_x28|
||46|46920:46|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|swift::_getWitnessTable(swift::TargetProtocolConformanceDescriptor<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*, void const* const*)|
||47|53320:47|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|<deduplicated_symbol>|
||46|48360:46|Foundation|1.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||47|48360:47|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||46|46000:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|<deduplicated_symbol>|
||46|54920:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release_x28|
||43|50240:43|libswiftCore.dylib|14.00 ms	 2,0%|0 s|KeyedDecodingContainer.decode(_:forKey:)|
||44|50240:44|libswiftCore.dylib|14.00 ms	 2,0%|1.00 ms|_KeyedDecodingContainerBox.decode<A>(_:forKey:)|
||45|50520:45|Foundation|10.00 ms	 1,4%|0 s|protocol witness for KeyedDecodingContainerProtocol.decode(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||46|50520:46|Foundation|10.00 ms	 1,4%|0 s|<deduplicated_symbol>|
||47|50520:47|Foundation|10.00 ms	 1,4%|2.00 ms|<deduplicated_symbol>|
||48|50600:48|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||49|56200:49|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||50|56200:50|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||48|54880:48|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$Hasher.init(_seed:)|
||48|53440:48|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$os_unfair_lock_unlock|
||48|44640:48|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|Hasher._finalize()|
||48|47200:48|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|os_unfair_lock_lock [disassembly]|
||48|48960:48|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|os_unfair_lock_unlock [disassembly]|
||48|51880:48|Foundation|1.00 ms	 0,1%|0 s|specialized JSONDecoderImpl.unwrapFixedWidthInteger<A, B>(from:as:for:_:)|
||49|51880:49|Foundation|1.00 ms	 0,1%|1.00 ms|specialized closure #1 in JSONDecoderImpl.unwrapFixedWidthInteger<A, B>(from:as:for:_:)|
||45|54520:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|OUTLINED_FUNCTION_4|
||45|55760:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||45|52920:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||43|52240:43|libswiftCore.dylib|12.00 ms	 1,7%|0 s|KeyedDecodingContainer.decode(_:forKey:)|
||44|45480:44|libswiftCore.dylib|11.00 ms	 1,6%|0 s|_KeyedDecodingContainerBox.decode<A>(_:forKey:)|
||45|46080:45|Foundation|6.00 ms	 0,8%|0 s|protocol witness for KeyedDecodingContainerProtocol.decode(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||46|50040:46|Foundation|5.00 ms	 0,7%|0 s|<deduplicated_symbol>|
||47|47320:47|Foundation|4.00 ms	 0,6%|0 s|JSONDecoderImpl.KeyedContainer.decode(_:forKey:)|
||48|47320:48|Foundation|3.00 ms	 0,4%|1.00 ms|JSONDecoderImpl.unwrapString<A>(from:for:_:)|
||49|55360:49|libswiftCore.dylib|2.00 ms	 0,3%|0 s|static String._tryFromUTF8(_:)|
||50|55280:50|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||50|55360:50|libswiftCore.dylib|1.00 ms	 0,1%|0 s|specialized static String._uncheckedFromUTF8(_:isASCII:precalculatedUTF16Count:)|
||51|55360:51|libswiftCore.dylib|1.00 ms	 0,1%|0 s|specialized static __StringStorage.create(codeUnitCapacity:countAndFlags:precalculatedUTF16Count:)|
||52|55360:52|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_allocateStringStorage(codeUnitCapacity:precalculatedUTF16Count:)|
||53|55360:53|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_allocObject|
||54|55360:54|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_slowAlloc|
||55|55360:55|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_malloc_tc|
||48|54560:48|Foundation|1.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||49|54560:49|Foundation|1.00 ms	 0,1%|1.00 ms|specialized __RawDictionaryStorage.find<A>(_:hashValue:)|
||47|50040:47|HitchyCart|1.00 ms	 0,1%|0 s|protocol witness for CodingKey.stringValue.getter in conformance CartItem.CodingKeys|
||48|50040:48|HitchyCart|1.00 ms	 0,1%|1.00 ms|CartItem.CodingKeys.stringValue.getter [inlined]|
||46|46080:46|Foundation|1.00 ms	 0,1%|1.00 ms|JSONDecoderImpl.KeyedContainer.decode(_:forKey:)|
||45|49440:45|libswiftCore.dylib|2.00 ms	 0,3%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||46|54160:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||46|49440:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||45|54840:45|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||46|50840:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsInitWithCopy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*, unsigned char*)|
||45|45480:45|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||44|52240:44|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_getAssociatedTypeWitness|
||43|48000:43|libswiftCore.dylib|3.00 ms	 0,4%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||44|48000:44|libswiftCore.dylib|3.00 ms	 0,4%|0 s|_swift_release_dealloc|
||45|48000:45|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_KeyedDecodingContainerBox.__deallocating_deinit|
||46|45000:46|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||46|48000:46|libswiftCore.dylib|1.00 ms	 0,1%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||47|48000:47|libswiftCore.dylib|1.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||48|48000:48|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||49|48000:49|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_free_tc|
||45|48440:45|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|_xzm_free_tc|
||43|49840:43|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRetain|
||43|51040:43|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_retain|
||42|51160:42|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||42|45280:42|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|KeyedDecodingContainer.decode(_:forKey:)|
||39|49240:39|libswiftCore.dylib|4.00 ms	 0,6%|0 s|swift_allocObject|
||40|49240:40|libswiftCore.dylib|4.00 ms	 0,6%|0 s|swift_slowAlloc|
||41|55320:41|libsystem_malloc.dylib|3.00 ms	 0,4%|3.00 ms|_xzm_malloc_tc|
||41|49240:41|libsystem_pthread.dylib|1.00 ms	 0,1%|1.00 ms|pthread_getspecific [disassembly]|
||39|53000:39|libswiftCore.dylib|3.00 ms	 0,4%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||40|53840:40|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||41|53840:41|Foundation|1.00 ms	 0,1%|0 s|__swift__destructor|
||42|53840:42|libswiftCore.dylib|1.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||43|53840:43|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||44|53840:44|Foundation|1.00 ms	 0,1%|1.00 ms|__swift_exist.box.addr_destructor.35|
||40|55120:40|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$free|
||39|54640:39|HitchyCart|1.00 ms	 0,1%|1.00 ms|protocol witness for Decodable.init(from:) in conformance CartItem|
||36|49480:36|libswiftCore.dylib|1.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||37|49480:37|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||38|49480:38|libswiftCore.dylib|1.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||39|49480:39|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift::MetadataCacheKey::operator==(swift::MetadataCacheKey const&) const|
||36|55880:36|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_swift_isClassOrObjCExistentialType|
||21|43760:21|Foundation|51.00 ms	 7,2%|0 s|JSONScanner.scan()|
||22|43760:22|Foundation|51.00 ms	 7,2%|0 s|JSONScanner.scanValue()|
||23|43760:23|Foundation|51.00 ms	 7,2%|0 s|JSONScanner.scanObject()|
||24|43760:24|Foundation|51.00 ms	 7,2%|0 s|JSONScanner.scanObject(withoutBraces:)|
||25|43760:25|Foundation|51.00 ms	 7,2%|0 s|JSONScanner._scanObjectLoop(withoutBraces:count:done:)|
||26|43760:26|Foundation|51.00 ms	 7,2%|0 s|JSONScanner.scanValue()|
||27|43760:27|Foundation|51.00 ms	 7,2%|0 s|JSONScanner.scanArray()|
||28|42400:28|Foundation|50.00 ms	 7,1%|0 s|JSONScanner.scanObject()|
||29|42400:29|Foundation|50.00 ms	 7,1%|0 s|JSONScanner.scanObject(withoutBraces:)|
||30|42760:30|Foundation|47.00 ms	 6,6%|1.00 ms|JSONScanner._scanObjectLoop(withoutBraces:count:done:)|
||31|43000:31|Foundation|36.00 ms	 5,1%|0 s|JSONScanner.scanValue()|
||32|42960:32|Foundation|11.00 ms	 1,6%|0 s|JSONScanner.scanNumber()|
||33|42800:33|Foundation|9.00 ms	 1,3%|0 s|specialized Array.append<A>(contentsOf:)|
||34|44160:34|libsystem_platform.dylib|6.00 ms	 0,8%|6.00 ms|_platform_memmove [disassembly]|
||34|42800:34|libswiftCore.dylib|2.00 ms	 0,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||35|42800:35|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|_swift_release_dealloc|
||36|44320:36|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_deallocObject|
||34|44200:34|Foundation|1.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||35|44200:35|libswiftCore.dylib|1.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||36|44200:36|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||37|44200:37|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|_xzm_segment_group_segment_deallocate|
||38|44200:38|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|mvm_deallocate_plat|
||39|44200:39|libsystem_kernel.dylib|1.00 ms	 0,1%|1.00 ms|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||33|42960:33|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$memcpy|
||33|43200:33|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_isUniquelyReferenced_nonNull_native|
||32|43120:32|Foundation|11.00 ms	 1,6%|0 s|JSONScanner.scanObject()|
||33|43120:33|Foundation|10.00 ms	 1,4%|0 s|JSONScanner.scanObject(withoutBraces:)|
||34|42520:34|Foundation|9.00 ms	 1,3%|0 s|JSONScanner._scanObjectLoop(withoutBraces:count:done:)|
||35|42520:35|Foundation|6.00 ms	 0,8%|1.00 ms|JSONScanner.scanValue()|
||36|42560:36|Foundation|5.00 ms	 0,7%|1.00 ms|JSONScanner.scanString()|
||37|43440:37|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||37|43680:37|Foundation|1.00 ms	 0,1%|0 s|JSONScanner.DocumentReader.skipUTF8StringTillNextUnescapedQuote(isSimple:)|
||38|43680:38|Foundation|1.00 ms	 0,1%|1.00 ms|JSONScanner.DocumentReader.skipUTF8StringTillQuoteOrBackslashOrInvalidCharacter()|
||37|42920:37|Foundation|1.00 ms	 0,1%|1.00 ms|specialized Array.append<A>(contentsOf:)|
||35|42880:35|Foundation|3.00 ms	 0,4%|0 s|JSONScanner.scanString()|
||36|42880:36|Foundation|2.00 ms	 0,3%|2.00 ms|specialized Array.append<A>(contentsOf:)|
||36|43880:36|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||34|43120:34|Foundation|1.00 ms	 0,1%|1.00 ms|JSONScanner.scanValue()|
||33|43640:33|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$swift_isUniquelyReferenced_nonNull_native|
||32|43160:32|Foundation|9.00 ms	 1,3%|0 s|JSONScanner.scanArray()|
||33|43520:33|Foundation|7.00 ms	 1,0%|1.00 ms|JSONScanner.scanString()|
||34|43560:34|Foundation|3.00 ms	 0,4%|0 s|specialized Array.append<A>(contentsOf:)|
||35|43560:35|libswiftCore.dylib|3.00 ms	 0,4%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||36|42720:36|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||37|42720:37|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_deallocObject|
||36|43720:36|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_deallocObject|
||34|43400:34|Foundation|2.00 ms	 0,3%|0 s|JSONScanner.DocumentReader.skipUTF8StringTillNextUnescapedQuote(isSimple:)|
||35|43400:35|Foundation|2.00 ms	 0,3%|2.00 ms|JSONScanner.DocumentReader.skipUTF8StringTillQuoteOrBackslashOrInvalidCharacter()|
||34|42600:34|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||33|42840:33|Foundation|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$memcpy|
||33|43160:33|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_bridgeObjectRelease|
||32|43000:32|Foundation|5.00 ms	 0,7%|0 s|JSONScanner.scanString()|
||33|44240:33|Foundation|3.00 ms	 0,4%|0 s|JSONScanner.DocumentReader.skipUTF8StringTillNextUnescapedQuote(isSimple:)|
||34|44240:34|Foundation|3.00 ms	 0,4%|3.00 ms|JSONScanner.DocumentReader.skipUTF8StringTillQuoteOrBackslashOrInvalidCharacter()|
||33|43000:33|libsystem_platform.dylib|2.00 ms	 0,3%|2.00 ms|_platform_memmove [disassembly]|
||31|43080:31|Foundation|10.00 ms	 1,4%|0 s|JSONScanner.scanString()|
||32|43040:32|Foundation|7.00 ms	 1,0%|1.00 ms|specialized Array.append<A>(contentsOf:)|
||33|42640:33|libswiftCore.dylib|5.00 ms	 0,7%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||34|43240:34|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_release_dealloc|
||35|43240:35|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift_deallocClassInstance|
||34|43920:34|libswiftCore.dylib|2.00 ms	 0,3%|2.00 ms|swift_deallocObject|
||33|44280:33|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_swift_release_dealloc|
||32|44360:32|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||32|43080:32|Foundation|1.00 ms	 0,1%|0 s|JSONScanner.DocumentReader.skipUTF8StringTillNextUnescapedQuote(isSimple:)|
||33|43080:33|Foundation|1.00 ms	 0,1%|1.00 ms|JSONScanner.DocumentReader.skipUTF8StringTillQuoteOrBackslashOrInvalidCharacter()|
||32|43320:32|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_release|
||30|43360:30|libsystem_platform.dylib|1.00 ms	 0,1%|1.00 ms|_platform_memmove [disassembly]|
||30|43800:30|Foundation|1.00 ms	 0,1%|1.00 ms|<deduplicated_symbol>|
||30|42400:30|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_isUniquelyReferenced_nonNull_native|
||28|43760:28|Foundation|1.00 ms	 0,1%|1.00 ms|JSONScanner.scanObject(withoutBraces:)|
||21|56400:21|libswiftCore.dylib|1.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||22|56400:22|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||23|56400:23|Foundation|1.00 ms	 0,1%|0 s|JSONDecoderImpl.__deallocating_deinit|
||24|56400:24|libswiftCore.dylib|1.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||25|56400:25|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||26|56400:26|Foundation|1.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||27|56400:27|Foundation|1.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||28|56400:28|libswiftCore.dylib|1.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||29|56400:29|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_swift_release_dealloc|
||30|56400:30|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|_xzm_segment_group_segment_deallocate|
||31|56400:31|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|mvm_deallocate_plat|
||32|56400:32|libsystem_kernel.dylib|1.00 ms	 0,1%|1.00 ms|_kernelrpc_mach_vm_deallocate_trap [disassembly]|
||11|56640:11|libswiftCore.dylib|10.00 ms	 1,4%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||12|56640:12|libswiftCore.dylib|10.00 ms	 1,4%|0 s|_swift_release_dealloc|
||13|56640:13|libswiftCore.dylib|10.00 ms	 1,4%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||14|56640:14|libswiftCore.dylib|10.00 ms	 1,4%|0 s|swift_arrayDestroy|
||15|56520:15|HitchyCart|7.00 ms	 1,0%|1.00 ms|destroy for CartItem|
||16|56440:16|libswiftCore.dylib|6.00 ms	 0,8%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||17|56560:17|libswiftCore.dylib|4.00 ms	 0,6%|0 s|_swift_release_dealloc|
||18|56800:18|libswiftCore.dylib|2.00 ms	 0,3%|1.00 ms|_ContiguousArrayStorage.__deallocating_deinit|
||19|56600:19|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|swift_arrayDestroy|
||18|56560:18|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|__xzm_xzone_free_to_freelist_chunk|
||19|56560:19|libsystem_kernel.dylib|1.00 ms	 0,1%|1.00 ms|madvise [disassembly]|
||18|56760:18|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$_platform_bzero|
||17|56680:17|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|DYLD-STUB$$free|
||15|56640:15|libswiftCore.dylib|3.00 ms	 0,4%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||16|56480:16|libswiftCore.dylib|2.00 ms	 0,3%|0 s|_swift_release_dealloc|
||17|56720:17|libsystem_malloc.dylib|1.00 ms	 0,1%|0 s|__xzm_xzone_free_to_freelist_chunk|
||18|56720:18|libsystem_kernel.dylib|1.00 ms	 0,1%|1.00 ms|madvise [disassembly]|
||17|56480:17|libswiftCore.dylib|1.00 ms	 0,1%|0 s|_DictionaryStorage.__deallocating_deinit|
||18|56480:18|libswiftCore.dylib|1.00 ms	 0,1%|1.00 ms|_DictionaryStorage.deinit|
||16|56640:16|libsystem_malloc.dylib|1.00 ms	 0,1%|1.00 ms|__xzm_xzone_free_to_freelist_chunk|
||3|56840:3|dyld|1.00 ms	 0,1%|0 s|start [disassembly]|
||4|56840:4|dyld_sim|1.00 ms	 0,1%|0 s|start_sim [disassembly]|
||5|56840:5|HitchyCart|1.00 ms	 0,1%|0 s|main (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||6|56840:6|HitchyCart|1.00 ms	 0,1%|0 s|static HitchyCartApp.$main() [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||7|56840:7|SwiftUI|1.00 ms	 0,1%|0 s|static App.main()|
||8|56840:8|SwiftUI|1.00 ms	 0,1%|0 s|runApp<A>(_:)|
||9|56840:9|SwiftUI|1.00 ms	 0,1%|0 s|closure #1 in KitRendererCommon(_:)|
||10|56840:10|UIKitCore|1.00 ms	 0,1%|0 s|UIApplicationMain|
||11|56840:11|GraphicsServices|1.00 ms	 0,1%|0 s|GSEventRunModal|
||12|56840:12|CoreFoundation|1.00 ms	 0,1%|0 s|_CFRunLoopRunSpecificWithOptions|
||13|56840:13|CoreFoundation|1.00 ms	 0,1%|0 s|__CFRunLoopRun|
||14|56840:14|CoreFoundation|1.00 ms	 0,1%|0 s|__CFRunLoopDoSources0|
||15|56840:15|CoreFoundation|1.00 ms	 0,1%|0 s|__CFRunLoopDoSource0|
||16|56840:16|CoreFoundation|1.00 ms	 0,1%|0 s|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE0_PERFORM_FUNCTION__|
||17|56840:17|UpdateCycle|1.00 ms	 0,1%|0 s|UC::DriverCore::continueProcessing()|
||18|56840:18|QuartzCore|1.00 ms	 0,1%|1.00 ms|+[CATransaction(CATransactionPrivate) currentState]|
