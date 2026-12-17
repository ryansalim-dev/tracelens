|is heaviest|tree level|ID|Library Name|Weight|Self Weight|Symbol Names|
|---|---|---|---|---|---|---|
|*|1|63240:1||3.00 ms	100,0%|0 s|HitchyCart (26798)|
|*|2|63240:2||3.00 ms	100,0%|0 s|Main Thread (0xf4499)|
|*|3|63240:3|dyld|3.00 ms	100,0%|0 s|start [disassembly]|
|*|4|63240:4|dyld_sim|3.00 ms	100,0%|0 s|start_sim [disassembly]|
|*|5|63240:5|HitchyCart|3.00 ms	100,0%|0 s|main (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
|*|6|63240:6|HitchyCart|3.00 ms	100,0%|0 s|static HitchyCartApp.$main() [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
|*|7|63240:7|SwiftUI|3.00 ms	100,0%|0 s|static App.main()|
|*|8|63240:8|SwiftUI|3.00 ms	100,0%|0 s|runApp<A>(_:)|
|*|9|63240:9|SwiftUI|3.00 ms	100,0%|0 s|closure #1 in KitRendererCommon(_:)|
|*|10|63240:10|UIKitCore|3.00 ms	100,0%|0 s|UIApplicationMain|
|*|11|63240:11|GraphicsServices|3.00 ms	100,0%|0 s|GSEventRunModal|
|*|12|63240:12|CoreFoundation|3.00 ms	100,0%|0 s|_CFRunLoopRunSpecificWithOptions|
|*|13|63240:13|CoreFoundation|3.00 ms	100,0%|0 s|__CFRunLoopRun|
|*|14|63240:14|CoreFoundation|3.00 ms	100,0%|0 s|__CFRunLoopDoSources0|
|*|15|63240:15|CoreFoundation|3.00 ms	100,0%|0 s|__CFRunLoopDoSource0|
|*|16|63240:16|CoreFoundation|3.00 ms	100,0%|0 s|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE0_PERFORM_FUNCTION__|
|*|17|63240:17|UpdateCycle|3.00 ms	100,0%|0 s|UC::DriverCore::continueProcessing()|
|*|18|63240:18|UIKitCore|3.00 ms	100,0%|0 s|schedulerStepScheduledMainSectionContinue|
|*|19|63240:19|UIKitCore|3.00 ms	100,0%|0 s|_UIUpdateSequenceRunNext|
|*|20|63160:20|UIKitCore|2.00 ms	66,7%|0 s|0x1c4fcbabc (UIKitCore +0x14d4aff) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|21|63160:21|UIKitCore|2.00 ms	66,7%|0 s|0x1c4fcbf3c (UIKitCore +0x14d4fef) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|22|63160:22|SwiftUICore|2.00 ms	66,7%|0 s|static ViewGraphHostUpdate.dispatchImmediately<A>(_:)|
|*|23|63160:23|SwiftUICore|2.00 ms	66,7%|0 s|UpdateGroup.dispatchImmediately<A>(reason:_:)|
|*|24|63160:24|UIKitCore|1.00 ms	33,3%|0 s|0x1c4eb0288 (UIKitCore +0x13b929b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|25|63160:25|UIKitCore|1.00 ms	33,3%|0 s|0x1c4fcc054 (UIKitCore +0x14d507b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|26|63160:26|UIKitCore|1.00 ms	33,3%|0 s|0x1c4f1de2c (UIKitCore +0x1426e3f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|27|63160:27|SwiftUI|1.00 ms	33,3%|0 s|closure #1 in closure #1 in _UIHostingView.beginTransaction()|
|*|28|63160:28|SwiftUICore|1.00 ms	33,3%|0 s|ViewGraphRootValueUpdater.updateGraph<A>(body:)|
|*|29|63160:29|SwiftUICore|1.00 ms	33,3%|0 s|ViewGraphRootValueUpdater._updateViewGraph<A>(body:)|
|*|30|63160:30|SwiftUICore|1.00 ms	33,3%|0 s|<deduplicated_symbol>|
|*|31|63160:31|SwiftUI|1.00 ms	33,3%|0 s|<deduplicated_symbol>|
|*|32|63160:32|SwiftUICore|1.00 ms	33,3%|0 s|GraphHost.flushTransactions()|
|*|33|63160:33|SwiftUICore|1.00 ms	33,3%|0 s|ObservationGraphMutation.apply()|
|*|34|63160:34|AttributeGraph|1.00 ms	33,3%|1.00 ms|AG::Graph::propagate_dirty(AG::AttributeID)|
||24|63200:24|SwiftUICore|1.00 ms	33,3%|0 s|UpdateGroup.end()|
||25|63200:25|SwiftUICore|1.00 ms	33,3%|0 s|UpdateGroup.dispatchActions()|
||26|63200:26|SwiftUICore|1.00 ms	33,3%|0 s|dispatch #1 () in UpdateGroup.dispatchActions()|
||27|63200:27|SwiftUICore|1.00 ms	33,3%|0 s|UpdateGroup.Action.callAsFunction()|
||28|63200:28|SwiftUI|1.00 ms	33,3%|0 s|closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
||29|63200:29|UIKitCore|1.00 ms	33,3%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||30|63200:30|SwiftUI|1.00 ms	33,3%|0 s|thunk for @escaping @callee_guaranteed () -> ()|
||31|63200:31|SwiftUI|1.00 ms	33,3%|0 s|<deduplicated_symbol>|
||32|63200:32|SwiftUI|1.00 ms	33,3%|0 s|partial apply for closure #1 in closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
||33|63200:33|SwiftUI|1.00 ms	33,3%|0 s|UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
||34|63200:34|UIKitCore|1.00 ms	33,3%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||35|63200:35|SwiftUI|1.00 ms	33,3%|0 s|thunk for @escaping @callee_guaranteed () -> ()|
||36|63200:36|SwiftUI|1.00 ms	33,3%|0 s|<deduplicated_symbol>|
||37|63200:37|SwiftUI|1.00 ms	33,3%|0 s|partial apply for closure #4 in UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
||38|63200:38|UIKitCore|1.00 ms	33,3%|0 s|-[UIView(Hierarchy) layoutBelowIfNeeded]|
||39|63200:39|QuartzCore|1.00 ms	33,3%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||40|63200:40|QuartzCore|1.00 ms	33,3%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||41|63200:41|QuartzCore|1.00 ms	33,3%|0 s|-[CALayer layoutSublayers]|
||42|63200:42|UIKitCore|1.00 ms	33,3%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||43|63200:43|UIKitCore|1.00 ms	33,3%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||44|63200:44|UIKitCore|1.00 ms	33,3%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||45|63200:45|SwiftUI|1.00 ms	33,3%|0 s|@objc _UIHostingView.layoutSubviews()|
||46|63200:46|SwiftUI|1.00 ms	33,3%|0 s|_UIHostingView.layoutSubviews()|
||47|63200:47|UIKitCore|1.00 ms	33,3%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||48|63200:48|SwiftUICore|1.00 ms	33,3%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||49|63200:49|SwiftUICore|1.00 ms	33,3%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||50|63200:50|SwiftUICore|1.00 ms	33,3%|0 s|ViewGraph.updateOutputs(at:)|
||51|63200:51|SwiftUICore|1.00 ms	33,3%|0 s|static ViewGraphFeatureBuffer._VTable.needsUpdate(elt:graph:)|
||52|63200:52|SwiftUI|1.00 ms	33,3%|0 s|ViewGraphBridgePropertiesFeature.needsUpdate(graph:)|
||53|63200:53|SwiftUI|1.00 ms	33,3%|0 s|_UIHostingView.as<A>(_:)|
||54|63200:54|libswiftCore.dylib|1.00 ms	33,3%|1.00 ms|swift_getObjectType|
||20|63240:20|UIKitCore|1.00 ms	33,3%|0 s|__setupUpdateSequence_block_invoke_2|
||21|63240:21|UIKitCore|1.00 ms	33,3%|0 s|_UIApplicationFlushCATransaction|
||22|63240:22|QuartzCore|1.00 ms	33,3%|0 s|CA::Transaction::flush_as_runloop_observer(bool)|
||23|63240:23|QuartzCore|1.00 ms	33,3%|0 s|CA::Transaction::flush()|
||24|63240:24|QuartzCore|1.00 ms	33,3%|0 s|CA::Transaction::commit()|
||25|63240:25|QuartzCore|1.00 ms	33,3%|0 s|CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||26|63240:26|QuartzCore|1.00 ms	33,3%|0 s|CA::Layer::layout_and_display_if_needed(CA::Transaction*)|
||27|63240:27|QuartzCore|1.00 ms	33,3%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||28|63240:28|QuartzCore|1.00 ms	33,3%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||29|63240:29|QuartzCore|1.00 ms	33,3%|0 s|-[CALayer layoutSublayers]|
||30|63240:30|UIKitCore|1.00 ms	33,3%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||31|63240:31|UIKitCore|1.00 ms	33,3%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||32|63240:32|UIKitCore|1.00 ms	33,3%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||33|63240:33|SwiftUI|1.00 ms	33,3%|0 s|@objc _UIHostingView.layoutSubviews()|
||34|63240:34|SwiftUI|1.00 ms	33,3%|0 s|_UIHostingView.layoutSubviews()|
||35|63240:35|UIKitCore|1.00 ms	33,3%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||36|63240:36|SwiftUICore|1.00 ms	33,3%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||37|63240:37|SwiftUICore|1.00 ms	33,3%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||38|63240:38|SwiftUICore|1.00 ms	33,3%|0 s|ViewGraph.updateOutputs(at:)|
||39|63240:39|SwiftUICore|1.00 ms	33,3%|0 s|GraphHost.runTransaction()|
||40|63240:40|AttributeGraph|1.00 ms	33,3%|0 s|AG::Subgraph::update(unsigned int)|
||41|63240:41|AttributeGraph|1.00 ms	33,3%|0 s|AG::Graph::UpdateStack::update()|
||42|63240:42|SwiftUICore|1.00 ms	33,3%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|63240:43|SwiftUICore|1.00 ms	33,3%|0 s|ResolvedTextFilter.updateValue()|
||44|63240:44|SwiftUICore|1.00 ms	33,3%|0 s|TrackerData.hasDifferentUsedValues(_:)|
||45|63240:45|SwiftUICore|1.00 ms	33,3%|0 s|Dictionary<>.compareValues(to:)|
||46|63240:46|SwiftUICore|1.00 ms	33,3%|0 s|TrackedValue.hasMatchingValue(in:)|
||47|63240:47|SwiftUICore|1.00 ms	33,3%|0 s|<deduplicated_symbol>|
||48|63240:48|SwiftUICore|1.00 ms	33,3%|0 s|protocol witness for static EnvironmentKey._valuesEqual(_:_:) in conformance LocaleKey|
||49|63240:49|Foundation|1.00 ms	33,3%|0 s|specialized static Locale.== infix(_:_:)|
||50|63240:50|Foundation|1.00 ms	33,3%|0 s|<deduplicated_symbol>|
||51|63240:51|libswiftCore.dylib|1.00 ms	33,3%|0 s|initializeWithCopy for ClosedRange<>.Index|
||52|63240:52|libswiftCore.dylib|1.00 ms	33,3%|1.00 ms|DYLD-STUB$$memcpy|
