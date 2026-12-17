|is heaviest|tree level|ID|Library Name|Weight|Self Weight|Symbol Names|
|---|---|---|---|---|---|---|
|*|1|83280:1||10.00 ms	100,0%|0 s|HitchyCart (26798)|
|*|2|83280:2||10.00 ms	100,0%|0 s|Main Thread (0xf4499)|
|*|3|83280:3|dyld|10.00 ms	100,0%|0 s|start [disassembly]|
|*|4|83280:4|dyld_sim|10.00 ms	100,0%|0 s|start_sim [disassembly]|
|*|5|83280:5|HitchyCart|10.00 ms	100,0%|0 s|main (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
|*|6|83280:6|HitchyCart|10.00 ms	100,0%|0 s|static HitchyCartApp.$main() [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
|*|7|83280:7|SwiftUI|10.00 ms	100,0%|0 s|static App.main()|
|*|8|83280:8|SwiftUI|10.00 ms	100,0%|0 s|runApp<A>(_:)|
|*|9|83280:9|SwiftUI|10.00 ms	100,0%|0 s|closure #1 in KitRendererCommon(_:)|
|*|10|83280:10|UIKitCore|10.00 ms	100,0%|0 s|UIApplicationMain|
|*|11|83280:11|GraphicsServices|10.00 ms	100,0%|0 s|GSEventRunModal|
|*|12|83280:12|CoreFoundation|10.00 ms	100,0%|0 s|_CFRunLoopRunSpecificWithOptions|
|*|13|83280:13|CoreFoundation|10.00 ms	100,0%|0 s|__CFRunLoopRun|
|*|14|83400:14|CoreFoundation|8.00 ms	80,0%|0 s|__CFRunLoopDoSources0|
|*|15|83400:15|CoreFoundation|8.00 ms	80,0%|0 s|__CFRunLoopDoSource0|
|*|16|83400:16|CoreFoundation|8.00 ms	80,0%|0 s|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE0_PERFORM_FUNCTION__|
|*|17|83400:17|UpdateCycle|8.00 ms	80,0%|0 s|UC::DriverCore::continueProcessing()|
|*|18|83400:18|UIKitCore|8.00 ms	80,0%|0 s|schedulerStepScheduledMainSectionContinue|
|*|19|83400:19|UIKitCore|8.00 ms	80,0%|0 s|_UIUpdateSequenceRunNext|
|*|20|83400:20|UIKitCore|6.00 ms	60,0%|0 s|0x1c4fcbabc (UIKitCore +0x14d4aff) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|21|83400:21|UIKitCore|6.00 ms	60,0%|0 s|0x1c4fcbf3c (UIKitCore +0x14d4fef) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|22|83400:22|SwiftUICore|6.00 ms	60,0%|0 s|static ViewGraphHostUpdate.dispatchImmediately<A>(_:)|
|*|23|83400:23|SwiftUICore|6.00 ms	60,0%|0 s|UpdateGroup.dispatchImmediately<A>(reason:_:)|
|*|24|83440:24|SwiftUICore|5.00 ms	50,0%|0 s|UpdateGroup.end()|
|*|25|83440:25|SwiftUICore|5.00 ms	50,0%|0 s|UpdateGroup.dispatchActions()|
|*|26|83440:26|SwiftUICore|5.00 ms	50,0%|0 s|dispatch #1 () in UpdateGroup.dispatchActions()|
|*|27|83440:27|SwiftUICore|5.00 ms	50,0%|0 s|UpdateGroup.Action.callAsFunction()|
|*|28|83440:28|SwiftUI|5.00 ms	50,0%|0 s|closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
|*|29|83440:29|UIKitCore|5.00 ms	50,0%|0 s|+[UIView(Animation) performWithoutAnimation:]|
|*|30|83440:30|SwiftUI|5.00 ms	50,0%|0 s|thunk for @escaping @callee_guaranteed () -> ()|
|*|31|83440:31|SwiftUI|5.00 ms	50,0%|0 s|<deduplicated_symbol>|
|*|32|83440:32|SwiftUI|5.00 ms	50,0%|0 s|partial apply for closure #1 in closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
|*|33|83440:33|SwiftUI|5.00 ms	50,0%|0 s|UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
|*|34|83440:34|UIKitCore|5.00 ms	50,0%|0 s|+[UIView(Animation) performWithoutAnimation:]|
|*|35|83440:35|SwiftUI|5.00 ms	50,0%|0 s|thunk for @escaping @callee_guaranteed () -> ()|
|*|36|83440:36|SwiftUI|5.00 ms	50,0%|0 s|<deduplicated_symbol>|
|*|37|83440:37|SwiftUI|5.00 ms	50,0%|0 s|partial apply for closure #4 in UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
|*|38|83440:38|UIKitCore|5.00 ms	50,0%|0 s|-[UIView(Hierarchy) layoutBelowIfNeeded]|
|*|39|83440:39|QuartzCore|5.00 ms	50,0%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
|*|40|83440:40|QuartzCore|5.00 ms	50,0%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
|*|41|83440:41|QuartzCore|5.00 ms	50,0%|0 s|-[CALayer layoutSublayers]|
|*|42|83440:42|UIKitCore|5.00 ms	50,0%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
|*|43|83440:43|UIKitCore|5.00 ms	50,0%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|44|83440:44|UIKitCore|5.00 ms	50,0%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|45|83440:45|SwiftUI|5.00 ms	50,0%|0 s|@objc _UIHostingView.layoutSubviews()|
|*|46|83440:46|SwiftUI|5.00 ms	50,0%|0 s|_UIHostingView.layoutSubviews()|
|*|47|83440:47|UIKitCore|5.00 ms	50,0%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|48|83440:48|SwiftUICore|5.00 ms	50,0%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
|*|49|83440:49|SwiftUICore|5.00 ms	50,0%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
|*|50|83440:50|SwiftUICore|5.00 ms	50,0%|0 s|ViewGraph.updateOutputs(at:)|
|*|51|83440:51|SwiftUICore|5.00 ms	50,0%|0 s|GraphHost.runTransaction()|
|*|52|83440:52|AttributeGraph|5.00 ms	50,0%|0 s|AG::Subgraph::update(unsigned int)|
|*|53|83440:53|AttributeGraph|5.00 ms	50,0%|0 s|AG::Graph::UpdateStack::update()|
|*|54|83440:54|SwiftUICore|4.00 ms	40,0%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
|*|55|83600:55|SwiftUICore|3.00 ms	30,0%|0 s|StaticBody.updateValue()|
|*|56|83600:56|SwiftUICore|3.00 ms	30,0%|0 s|closure #1 in StaticBody.updateValue()|
|*|57|83600:57|SwiftUICore|3.00 ms	30,0%|0 s|ViewBodyAccessor.updateBody(of:changed:)|
|*|58|83600:58|SwiftUICore|3.00 ms	30,0%|0 s|closure #1 in ViewBodyAccessor.updateBody(of:changed:)|
|*|59|83600:59|HitchyCart|3.00 ms	30,0%|0 s|protocol witness for View.body.getter in conformance CartRow|
|*|60|83600:60|HitchyCart|3.00 ms	30,0%|0 s|CartRow.body.getter [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:252)|
|*|61|83600:61|HitchyCart|3.00 ms	30,0%|0 s|static ExpensiveFormatter.checksum(for:salt:) [inlined]|
|*|62|83600:62|HitchyCart|3.00 ms	30,0%|0 s|specialized static ExpensiveFormatter.checksum(for:salt:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:269)|
|*|63|83600:63|libswiftCore.dylib|3.00 ms	30,0%|3.00 ms|String.distance(from:to:)|
||55|83440:55|SwiftUICore|1.00 ms	10,0%|0 s|ForEachChild.updateValue()|
||56|83440:56|SwiftUICore|1.00 ms	10,0%|0 s|closure #1 in ForEachChild.updateValue()|
||57|83440:57|HitchyCart|1.00 ms	10,0%|0 s|partial apply for specialized closure #1 in closure #1 in List<>.init<A, B>(_:rowContent:)|
||58|83440:58|HitchyCart|1.00 ms	10,0%|0 s|specialized closure #1 in closure #1 in List<>.init<A, B>(_:rowContent:) [inlined]|
||59|83440:59|HitchyCart|1.00 ms	10,0%|0 s|specialized closure #1 in closure #1 in List<>.init<A, B>(_:rowContent:) [inlined]|
||60|83440:60|libswiftCore.dylib|1.00 ms	10,0%|1.00 ms|swift_getKeyPathImpl|
||54|83560:54|SwiftUICore|1.00 ms	10,0%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||55|83560:55|SwiftUICore|1.00 ms	10,0%|0 s|<deduplicated_symbol>|
||56|83560:56|SwiftUICore|1.00 ms	10,0%|0 s|<deduplicated_symbol>|
||57|83560:57|SwiftUICore|1.00 ms	10,0%|0 s|LayoutEngineBox.mutateEngine<A, B>(as:do:)|
||58|83560:58|SwiftUICore|1.00 ms	10,0%|0 s|<deduplicated_symbol>|
||59|83560:59|SwiftUICore|1.00 ms	10,0%|0 s|<deduplicated_symbol>|
||60|83560:60|SwiftUICore|1.00 ms	10,0%|0 s|partial apply for specialized closure #1 in Layout.updateLayoutComputer<A>(rule:layoutContext:children:)|
||61|83560:61|SwiftUICore|1.00 ms	10,0%|0 s|specialized ViewLayoutEngine.update(layout:context:children:)|
||62|83560:62|AttributeGraph|1.00 ms	10,0%|0 s|0x1c9530164 (AttributeGraph +0x30217) <6FDAD564-B8AF-3636-AAB7-E2A639021EBB>|
||63|83560:63|AttributeGraph|1.00 ms	10,0%|0 s|AGGraphReadCachedAttribute|
||64|83560:64|AttributeGraph|1.00 ms	10,0%|0 s|(anonymous namespace)::read_cached_attribute(unsigned long, AGSwiftMetadata const*, void const*, AGSwiftMetadata const*, unsigned int, unsigned int, unsigned char&, AG::ClosureFunction<unsigned long, AGUnownedGraphContext*>)|
||65|83560:65|AttributeGraph|1.00 ms	10,0%|0 s|AG::Subgraph::cache_fetch(unsigned long, AG::swift::metadata const*, void const*, AG::ClosureFunction<unsigned long, AGUnownedGraphContext*>)|
||66|83560:66|AttributeGraph|1.00 ms	10,0%|0 s|util::UntypedTable::lookup(void*, void**) const|
||67|83560:67|AttributeGraph|1.00 ms	10,0%|0 s|AG::Subgraph::NodeCache::Item::equal(AG::Subgraph::NodeCache::Item const*, AG::Subgraph::NodeCache::Item const*)|
||68|83560:68|AttributeGraph|1.00 ms	10,0%|0 s|AGDispatchEquatable|
||69|83560:69|libswiftCore.dylib|1.00 ms	10,0%|1.00 ms|type metadata accessor for AnyKeyPath|
||24|83400:24|UIKitCore|1.00 ms	10,0%|0 s|0x1c4eb0288 (UIKitCore +0x13b929b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||25|83400:25|UIKitCore|1.00 ms	10,0%|0 s|0x1c4fcc054 (UIKitCore +0x14d507b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||26|83400:26|UIKitCore|1.00 ms	10,0%|0 s|0x1c4f1de2c (UIKitCore +0x1426e3f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||27|83400:27|SwiftUI|1.00 ms	10,0%|0 s|closure #1 in closure #1 in _UIHostingView.beginTransaction()|
||28|83400:28|SwiftUICore|1.00 ms	10,0%|0 s|ViewGraphRootValueUpdater.updateGraph<A>(body:)|
||29|83400:29|SwiftUICore|1.00 ms	10,0%|0 s|ViewGraphRootValueUpdater._updateViewGraph<A>(body:)|
||30|83400:30|SwiftUICore|1.00 ms	10,0%|0 s|<deduplicated_symbol>|
||31|83400:31|SwiftUI|1.00 ms	10,0%|0 s|<deduplicated_symbol>|
||32|83400:32|SwiftUICore|1.00 ms	10,0%|0 s|GraphHost.flushTransactions()|
||33|83400:33|AttributeGraph|1.00 ms	10,0%|0 s|AG::Subgraph::update(unsigned int)|
||34|83400:34|AttributeGraph|1.00 ms	10,0%|0 s|AG::Graph::UpdateStack::update()|
||35|83400:35|SwiftUICore|1.00 ms	10,0%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||36|83400:36|SwiftUICore|1.00 ms	10,0%|0 s|StaticBody.updateValue()|
||37|83400:37|SwiftUICore|1.00 ms	10,0%|0 s|closure #1 in StaticBody.updateValue()|
||38|83400:38|SwiftUICore|1.00 ms	10,0%|0 s|ViewBodyAccessor.updateBody(of:changed:)|
||39|83400:39|SwiftUICore|1.00 ms	10,0%|0 s|closure #1 in ViewBodyAccessor.updateBody(of:changed:)|
||40|83400:40|libswiftCore.dylib|1.00 ms	10,0%|1.00 ms|swift_getOpaqueTypeMetadataImpl(swift::MetadataRequest, void const* const*, swift::TargetOpaqueTypeDescriptor<swift::InProcess> const*, unsigned int)|
||20|83680:20|UIKitCore|2.00 ms	20,0%|0 s|__setupUpdateSequence_block_invoke_2|
||21|83680:21|UIKitCore|2.00 ms	20,0%|0 s|_UIApplicationFlushCATransaction|
||22|83680:22|QuartzCore|2.00 ms	20,0%|0 s|CA::Transaction::flush_as_runloop_observer(bool)|
||23|83680:23|QuartzCore|2.00 ms	20,0%|0 s|CA::Transaction::flush()|
||24|83680:24|QuartzCore|2.00 ms	20,0%|0 s|CA::Transaction::commit()|
||25|83680:25|QuartzCore|2.00 ms	20,0%|0 s|CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||26|83680:26|QuartzCore|2.00 ms	20,0%|0 s|CA::Layer::layout_and_display_if_needed(CA::Transaction*)|
||27|83680:27|QuartzCore|1.00 ms	10,0%|0 s|-[CALayer _display]|
||28|83680:28|QuartzCore|1.00 ms	10,0%|0 s|invocation function for block in CA::Layer::display_()|
||29|83680:29|QuartzCore|1.00 ms	10,0%|0 s|CABackingStoreUpdate_|
||30|83680:30|CoreGraphics|1.00 ms	10,0%|0 s|CGDisplayListDrawInContextDelegate|
||31|83680:31|CoreGraphics|1.00 ms	10,0%|0 s|CG::DisplayList::executeEntries(std::__1::__wrap_iter<std::__1::shared_ptr<CG::DisplayListEntry const>*>, std::__1::__wrap_iter<std::__1::shared_ptr<CG::DisplayListEntry const>*>, CGContextDelegate*, CGRenderingState*, CGGStack*, CGRect const*, __CFDictionary const*, bool)|
||32|83680:32|CoreGraphics|1.00 ms	10,0%|0 s|ripc_DrawGlyphs|
||33|83680:33|CoreGraphics|1.00 ms	10,0%|0 s|draw_glyph_bitmaps|
||34|83680:34|CoreGraphics|1.00 ms	10,0%|0 s|render_glyphs|
||35|83680:35|CoreGraphics|1.00 ms	10,0%|0 s|render_glyph_list|
||36|83680:36|CoreGraphics|1.00 ms	10,0%|0 s|RIPLayerBltGlyph|
||37|83680:37|CoreGraphics|1.00 ms	10,0%|0 s|A8_mark_inner(BltDepth* const*, BltOp const*)|
||38|83680:38|CoreGraphics|1.00 ms	10,0%|1.00 ms|A8_mark_constmask(BltDepth const*, BltOp const*, MODE)|
||27|83640:27|QuartzCore|1.00 ms	10,0%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||28|83640:28|QuartzCore|1.00 ms	10,0%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||29|83640:29|QuartzCore|1.00 ms	10,0%|0 s|-[CALayer layoutSublayers]|
||30|83640:30|UIKitCore|1.00 ms	10,0%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||31|83640:31|UIKitCore|1.00 ms	10,0%|0 s|-[UIViewController _updateContentOverlayInsetsFromParentIfNecessary]|
||32|83640:32|UIKitCore|1.00 ms	10,0%|0 s|-[UIViewController __updateContentOverlayInsetsWithOurRect:inBoundsOfAncestorViewController:viaImmediateChildOfAncestor:]|
||33|83640:33|UIKitCore|1.00 ms	10,0%|0 s|-[UINavigationController _edgeInsetsForChildViewController:insetsAreAbsolute:]|
||34|83640:34|UIKitCore|1.00 ms	10,0%|0 s|-[UINavigationController _calculateEdgeInsetsForChildViewController:insetsAreAbsolute:]|
||35|83640:35|UIKitCore|1.00 ms	10,0%|0 s|0x1c5226d0c (UIKitCore +0x172fd4b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||36|83640:36|UIKitCore|1.00 ms	10,0%|0 s|0x1c5226bc4 (UIKitCore +0x172fc4b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||37|83640:37|UIKitCore|1.00 ms	10,0%|0 s|0x1c4ede148 (UIKitCore +0x13e7767) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||38|83640:38|UIKitCore|1.00 ms	10,0%|0 s|-[UIWindow safeAreaInsets]|
||39|83640:39|UIKitCore|1.00 ms	10,0%|0 s|-[UIWindow _normalizedSafeAreaInsets]|
||40|83640:40|UIKitCore|1.00 ms	10,0%|0 s|-[UIWindow _sceneSafeAreaInsetsIncludingStatusBar:]|
||41|83640:41|UIKitCore|1.00 ms	10,0%|0 s|-[UIApplication _isStatusBarEffectivelyHiddenForContentOverlayInsetsForWindow:]|
||42|83640:42|UIKitCore|1.00 ms	10,0%|0 s|+[UIWindow(StatusBarManager) _prefersStatusBarHiddenInWindow:animationProvider:]|
||43|83640:43|UIKitCore|1.00 ms	10,0%|0 s|+[UIWindow(StatusBarManager) _preferredStatusBarVisibilityForWindow:targetOrientation:animationProvider:clientPreferredVisibility:]|
||44|83640:44|UIKitCore|1.00 ms	10,0%|0 s|-[UIViewController _effectiveStatusBarHiddenViewController]|
||45|83640:45|SwiftUI|1.00 ms	10,0%|0 s|@objc UIHostingController.childForStatusBarHidden.getter|
||46|83640:46|SwiftUI|1.00 ms	10,0%|0 s|UIHostingController._childForStatusBarHidden.getter|
||47|83640:47|SwiftUI|1.00 ms	10,0%|0 s|_UIHostingView.shouldDeferToChildViewControllerForStatusBar.getter|
||48|83640:48|SwiftUICore|1.00 ms	10,0%|1.00 ms|static Semantics.v7.getter|
||14|83280:14|CoreFoundation|2.00 ms	20,0%|0 s|__CFRunLoopDoSource1|
||15|83280:15|CoreFoundation|2.00 ms	20,0%|0 s|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE1_PERFORM_FUNCTION__|
||16|83280:16|CoreFoundation|2.00 ms	20,0%|0 s|__CFMachPortPerform|
||17|83280:17|UpdateCycle|2.00 ms	20,0%|0 s|UC::DriverCore::continueProcessing()|
||18|83280:18|UIKitCore|2.00 ms	20,0%|0 s|schedulerStepScheduledMainSectionContinue|
||19|83280:19|UIKitCore|2.00 ms	20,0%|0 s|_UIUpdateSequenceRunNext|
||20|83280:20|UIKitCore|2.00 ms	20,0%|0 s|__setupUpdateSequence_block_invoke_2|
||21|83280:21|UIKitCore|2.00 ms	20,0%|0 s|_UIApplicationFlushCATransaction|
||22|83280:22|QuartzCore|2.00 ms	20,0%|0 s|CA::Transaction::flush_as_runloop_observer(bool)|
||23|83280:23|QuartzCore|2.00 ms	20,0%|0 s|CA::Transaction::flush()|
||24|83280:24|QuartzCore|2.00 ms	20,0%|0 s|CA::Transaction::commit()|
||25|83280:25|QuartzCore|2.00 ms	20,0%|0 s|CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||26|83280:26|QuartzCore|2.00 ms	20,0%|0 s|CA::Layer::layout_and_display_if_needed(CA::Transaction*)|
||27|83280:27|QuartzCore|2.00 ms	20,0%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||28|83280:28|QuartzCore|2.00 ms	20,0%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||29|83280:29|QuartzCore|2.00 ms	20,0%|0 s|-[CALayer layoutSublayers]|
||30|83280:30|UIKitCore|2.00 ms	20,0%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||31|83280:31|UIKitCore|1.00 ms	10,0%|0 s|-[UIViewController _updateContentOverlayInsetsFromParentIfNecessary]|
||32|83280:32|UIKitCore|1.00 ms	10,0%|0 s|-[UIViewController __updateContentOverlayInsetsWithOurRect:inBoundsOfAncestorViewController:viaImmediateChildOfAncestor:]|
||33|83280:33|UIKitCore|1.00 ms	10,0%|0 s|-[UINavigationController _edgeInsetsForChildViewController:insetsAreAbsolute:]|
||34|83280:34|UIKitCore|1.00 ms	10,0%|0 s|-[UINavigationController _calculateEdgeInsetsForChildViewController:insetsAreAbsolute:]|
||35|83280:35|UIKitCore|1.00 ms	10,0%|0 s|-[UINavigationController _calculateTopLayoutInfoForViewController:]|
||36|83280:36|UIKitCore|1.00 ms	10,0%|0 s|-[UINavigationController _calculateTopViewFramesForLayoutWithViewController:contentScrollView:navBarFrame:topPaletteFrame:topLayoutType:]|
||37|83280:37|UIKitCore|1.00 ms	10,0%|0 s|-[UINavigationController _calculateTopViewFramesForExpandedLayoutWithViewController:contentScrollView:gettingNavBarFrame:topPaletteFrame:]|
||38|83280:38|UIKitCore|1.00 ms	10,0%|0 s|-[UINavigationController _navigationBarSizeForViewController:proposedHeight:allowRubberBandStretch:]|
||39|83280:39|UIKitCore|1.00 ms	10,0%|0 s|-[UINavigationBar _layoutHeightsForNavigationItem:fittingWidth:]|
||40|83280:40|UIKitCore|1.00 ms	10,0%|0 s|0x1c525e614 (UIKitCore +0x176763b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||41|83280:41|UIKitCore|1.00 ms	10,0%|0 s|0x1c525df88 (UIKitCore +0x17671ff) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||42|83280:42|UIKitCore|1.00 ms	10,0%|1.00 ms|DYLD-STUB$$objc_retain_x23|
||31|83320:31|UIKitCore|1.00 ms	10,0%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||32|83320:32|UIKitCore|1.00 ms	10,0%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||33|83320:33|SwiftUI|1.00 ms	10,0%|0 s|@objc _UIHostingView.layoutSubviews()|
||34|83320:34|SwiftUI|1.00 ms	10,0%|0 s|_UIHostingView.layoutSubviews()|
||35|83320:35|UIKitCore|1.00 ms	10,0%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||36|83320:36|SwiftUICore|1.00 ms	10,0%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||37|83320:37|SwiftUICore|1.00 ms	10,0%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||38|83320:38|SwiftUICore|1.00 ms	10,0%|0 s|ViewGraph.updateOutputs(at:)|
||39|83320:39|SwiftUICore|1.00 ms	10,0%|0 s|GraphHost.runTransaction()|
||40|83320:40|AttributeGraph|1.00 ms	10,0%|0 s|AG::Subgraph::update(unsigned int)|
||41|83320:41|AttributeGraph|1.00 ms	10,0%|0 s|AG::Graph::UpdateStack::update()|
||42|83320:42|SwiftUICore|1.00 ms	10,0%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|83320:43|SwiftUICore|1.00 ms	10,0%|0 s|UpdateEnvironment.value.getter|
||44|83320:44|SwiftUI|1.00 ms	10,0%|0 s|specialized static ListCoreCellEnvironment.makeEnvironment(modifier:environment:)|
||45|83320:45|SwiftUICore|1.00 ms	10,0%|0 s|EnvironmentValues.subscript.setter|
||46|83320:46|SwiftUICore|1.00 ms	10,0%|0 s|EnvironmentValues._set<A>(_:for:)|
||47|83320:47|SwiftUICore|1.00 ms	10,0%|0 s|__swift_instantiateGenericMetadata|
||48|83320:48|libswiftCore.dylib|1.00 ms	10,0%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||49|83320:49|libswiftCore.dylib|1.00 ms	10,0%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||50|83320:50|libswiftCore.dylib|1.00 ms	10,0%|1.00 ms|swift::MetadataCacheKey::operator==(swift::MetadataCacheKey const&) const|
