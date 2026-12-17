|is heaviest|tree level|ID|Library Name|Weight|Self Weight|Symbol Names|
|---|---|---|---|---|---|---|
|*|1|26800:1||3.53 s	100,0%|0 s|HitchyCart (26798)|
|*|2|124920:2||2.95 s	83,4%|0 s|Main Thread (0xf4499)|
|*|3|11920:3|dyld|1.98 s	55,9%|0 s|start [disassembly]|
|*|4|11920:4|dyld_sim|1.68 s	47,5%|0 s|start_sim [disassembly]|
|*|5|11920:5|HitchyCart|1.68 s	47,5%|0 s|main (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
|*|6|11920:6|HitchyCart|1.68 s	47,5%|0 s|static HitchyCartApp.$main() [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
|*|7|11920:7|SwiftUI|1.68 s	47,5%|0 s|static App.main()|
|*|8|11920:8|SwiftUI|1.68 s	47,5%|0 s|runApp<A>(_:)|
|*|9|13160:9|SwiftUI|1.66 s	47,0%|0 s|closure #1 in KitRendererCommon(_:)|
|*|10|13160:10|UIKitCore|1.66 s	47,0%|0 s|UIApplicationMain|
|*|11|126680:11|GraphicsServices|1.64 s	46,4%|0 s|GSEventRunModal|
|*|12|126680:12|CoreFoundation|1.64 s	46,4%|0 s|_CFRunLoopRunSpecificWithOptions|
|*|13|126680:13|CoreFoundation|1.64 s	46,4%|1.00 ms|__CFRunLoopRun|
|*|14|107480:14|CoreFoundation|1.02 s	28,9%|0 s|__CFRunLoopDoObservers|
|*|15|107480:15|CoreFoundation|1.02 s	28,8%|0 s|__CFRUNLOOP_IS_CALLING_OUT_TO_AN_OBSERVER_CALLBACK_FUNCTION__|
|*|16|107480:16|SwiftUICore|1.02 s	28,8%|0 s|@objc closure #1 in static NSRunLoop.addObserver(_:)|
|*|17|75160:17|SwiftUICore|1.01 s	28,6%|0 s|specialized static NSRunLoop.flushObservers()|
|*|18|108600:18|SwiftUICore|829.00 ms	23,5%|0 s|UpdateGroup.end()|
|*|19|108600:19|SwiftUICore|829.00 ms	23,5%|0 s|UpdateGroup.dispatchActions()|
|*|20|108600:20|SwiftUICore|829.00 ms	23,5%|0 s|dispatch #1 () in UpdateGroup.dispatchActions()|
|*|21|108600:21|SwiftUICore|829.00 ms	23,5%|0 s|UpdateGroup.Action.callAsFunction()|
|*|22|108600:22|SwiftUI|829.00 ms	23,5%|0 s|closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
|*|23|108600:23|UIKitCore|829.00 ms	23,5%|0 s|+[UIView(Animation) performWithoutAnimation:]|
|*|24|108600:24|SwiftUI|829.00 ms	23,5%|0 s|thunk for @escaping @callee_guaranteed () -> ()|
|*|25|108600:25|SwiftUI|829.00 ms	23,5%|0 s|<deduplicated_symbol>|
|*|26|108600:26|SwiftUI|829.00 ms	23,5%|0 s|partial apply for closure #1 in closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
|*|27|108600:27|SwiftUI|829.00 ms	23,5%|0 s|UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
|*|28|108600:28|UIKitCore|828.00 ms	23,4%|0 s|+[UIView(Animation) performWithoutAnimation:]|
|*|29|108600:29|SwiftUI|827.00 ms	23,4%|0 s|thunk for @escaping @callee_guaranteed () -> ()|
|*|30|108600:30|SwiftUI|827.00 ms	23,4%|0 s|<deduplicated_symbol>|
|*|31|108600:31|SwiftUI|827.00 ms	23,4%|0 s|partial apply for closure #4 in UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
|*|32|108600:32|UIKitCore|770.00 ms	21,8%|0 s|-[UIView(Hierarchy) layoutBelowIfNeeded]|
|*|33|108600:33|QuartzCore|769.00 ms	21,8%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
|*|34|108600:34|QuartzCore|769.00 ms	21,8%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
|*|35|108600:35|QuartzCore|768.00 ms	21,7%|0 s|-[CALayer layoutSublayers]|
|*|36|108600:36|UIKitCore|764.00 ms	21,6%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
|*|37|108600:37|UIKitCore|762.00 ms	21,6%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|38|108600:38|UIKitCore|762.00 ms	21,6%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|39|108600:39|SwiftUI|762.00 ms	21,6%|0 s|@objc _UIHostingView.layoutSubviews()|
|*|40|108600:40|SwiftUI|762.00 ms	21,6%|0 s|_UIHostingView.layoutSubviews()|
|*|41|108600:41|UIKitCore|762.00 ms	21,6%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|42|108600:42|SwiftUICore|761.00 ms	21,5%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
|*|43|108600:43|SwiftUICore|761.00 ms	21,5%|1.00 ms|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
|*|44|110560:44|SwiftUICore|723.00 ms	20,5%|1.00 ms|ViewGraph.updateOutputs(at:)|
|*|45|104400:45|SwiftUICore|708.00 ms	20,0%|0 s|GraphHost.runTransaction()|
|*|46|104400:46|AttributeGraph|708.00 ms	20,0%|0 s|AG::Subgraph::update(unsigned int)|
|*|47|104400:47|AttributeGraph|705.00 ms	19,9%|7.00 ms|AG::Graph::UpdateStack::update()|
|*|48|96600:48|SwiftUICore|284.00 ms	 8,0%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
|*|49|96600:49|SwiftUICore|284.00 ms	 8,0%|0 s|ResolvedTextFilter.updateValue()|
|*|50|105280:50|SwiftUICore|262.00 ms	 7,4%|0 s|ResolvedTextHelper.resolve(_:with:sizeFitting:)|
|*|51|86560:51|SwiftUICore|239.00 ms	 6,8%|1.00 ms|Text.resolveAttributedStringAndProperties(in:includeDefaultAttributes:options:idiom:subrangeStyles:stableDate:)|
|*|52|77200:52|SwiftUICore|220.00 ms	 6,2%|0 s|LocalizedTextStorage.resolve<A>(into:in:with:stableDate:)|
|*|53|77200:53|SwiftUICore|218.00 ms	 6,2%|0 s|LocalizedStringKey.resolve<A>(into:in:options:table:bundle:stableDate:)|
|*|54|106160:54|SwiftUICore|129.00 ms	 3,7%|0 s|specialized LocalizedStringKey.resolveArguments<A>(from:into:in:options:isUniqueSizeVariant:stableDate:)|
|*|55|106160:55|SwiftUICore|128.00 ms	 3,6%|0 s|Text.Resolved.append(_:in:with:isUniqueSizeVariant:)|
|*|56|106160:56|Foundation|127.00 ms	 3,6%|0 s|-[NSAttributedString enumerateAttributesInRange:options:usingBlock:]|
|*|57|106160:57|SwiftUICore|125.00 ms	 3,5%|0 s|thunk for @escaping @callee_guaranteed (@guaranteed [NSAttributedStringKey : Any], @unowned _NSRange, @unowned UnsafeMutablePointer<ObjCBool>) -> ()|
|*|58|109480:58|SwiftUICore|121.00 ms	 3,4%|0 s|<deduplicated_symbol>|
|*|59|109480:59|SwiftUICore|121.00 ms	 3,4%|0 s|partial apply for closure #1 in Text.Resolved.append(_:in:with:isUniqueSizeVariant:)|
|*|60|109480:60|SwiftUICore|121.00 ms	 3,4%|0 s|closure #1 in Text.Resolved.append(_:in:with:isUniqueSizeVariant:)|
|*|61|102760:61|SwiftUICore|93.00 ms	 2,6%|0 s|Text.Style.nsAttributes(content:environment:includeDefaultAttributes:with:properties:)|
|*|62|124120:62|SwiftUICore|58.00 ms	 1,6%|0 s|Text.Style.TextStyleColor.resolve(in:with:properties:includeDefaultAttributes:)|
|*|63|124120:63|SwiftUICore|58.00 ms	 1,6%|0 s|ColorBox.apply(color:to:)|
|*|64|124120:64|SwiftUICore|58.00 ms	 1,6%|0 s|specialized ColorProvider._apply(color:to:)|
|*|65|124120:65|SwiftUICore|56.00 ms	 1,6%|0 s|specialized PlatformColorProvider.resolveHDR(in:)|
|*|66|102360:66|SwiftUI|51.00 ms	 1,4%|0 s|static UIKitPlatformColorDefinition.resolvedHDRColor(_:environment:)|
|*|67|73440:67|UIKitCore|37.00 ms	 1,0%|0 s|0x1c4f649e8 (UIKitCore +0x146daeb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|68|73440:68|UIKitCore|37.00 ms	 1,0%|0 s|-[UITraitCollection traitCollectionByModifyingTraits:]|
|*|69|73440:69|UIKitCore|36.00 ms	 1,0%|0 s|-[UITraitCollection _traitCollectionByModifyingTraitsCopyOnWrite:]|
|*|70|73440:70|UIKitCore|36.00 ms	 1,0%|0 s|0x1c4ea7e88 (UIKitCore +0x13b0eaf) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|71|73440:71|UIKitCore|36.00 ms	 1,0%|0 s|0x1c4ea7e68 (UIKitCore +0x13b0e7b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|72|73440:72|UIKitCore|36.00 ms	 1,0%|0 s|0x1c4ea81a4 (UIKitCore +0x13b11fb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|73|89520:73|UIKitCore|34.00 ms	 1,0%|0 s|0x1c4f67248 (UIKitCore +0x1470287) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|74|107920:74|UIKitCore|25.00 ms	 0,7%|0 s|0x1c4f67324 (UIKitCore +0x1470c3b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
|*|75|108960:75|SwiftUICore|9.00 ms	 0,3%|0 s|<deduplicated_symbol>|
|*|76|118760:76|SwiftUICore|4.00 ms	 0,1%|0 s|specialized TrackerData.value<A>(in:for:)|
|*|77|118760:77|SwiftUICore|2.00 ms	 0,1%|2.00 ms|find(_:key:filter:)|
||76|108960:76|SwiftUICore|2.00 ms	 0,1%|0 s|specialized TrackerData.value<A>(in:for:)|
||75|107920:75|SwiftUICore|2.00 ms	 0,1%|0 s|EnvironmentValues.subscript.getter|
||74|89520:74|UIKitCore|6.00 ms	 0,2%|1.00 ms|0x1c4f6cb10 (UIKitCore +0x1475d13) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||75|117400:75|DesignLibrary|2.00 ms	 0,1%|0 s|0x1cadec924 (DesignLibrary +0x19494b) <4B411554-75C4-308A-AAB9-E71B98DBDD38>|
||76|117400:76|SwiftUICore|2.00 ms	 0,1%|0 s|EnvironmentValues.subscript.getter|
||77|117400:77|SwiftUICore|2.00 ms	 0,1%|0 s|EnvironmentValues.getValue<A>(for:)|
||73|73440:73|UIKitCore|2.00 ms	 0,1%|0 s|-[UITraitCollection _setObject:forTraitToken:]|
||67|92240:67|SwiftUICore|7.00 ms	 0,2%|0 s|Color.ResolvedHDR.init(platformColor:)|
||68|92240:68|SwiftUICore|7.00 ms	 0,2%|0 s|specialized Color.Resolved.init(platformColor:)|
||69|92240:69|UIKitCore|7.00 ms	 0,2%|0 s|-[UICGColor getRed:green:blue:alpha:]|
||70|92240:70|UIKitServices|3.00 ms	 0,1%|0 s|UISCreateCachedColorTransform|
||71|92240:71|libcache.dylib|2.00 ms	 0,1%|0 s|cache_get_and_retain|
||67|102360:67|UIKitCore|6.00 ms	 0,2%|0 s|0x1c4ea8074 (UIKitCore +0x13b113f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||68|102360:68|UIKitCore|6.00 ms	 0,2%|0 s|-[UITraitCollection traitCollectionByModifyingTraits:]|
||69|102360:69|UIKitCore|6.00 ms	 0,2%|0 s|-[UITraitCollection _traitCollectionByModifyingTraitsCopyOnWrite:]|
||70|99640:70|UIKitCore|4.00 ms	 0,1%|0 s|0x1c4ea7e88 (UIKitCore +0x13b0eaf) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||71|99640:71|UIKitCore|4.00 ms	 0,1%|0 s|0x1c4eb0288 (UIKitCore +0x13b929b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||72|99640:72|UIKitCore|4.00 ms	 0,1%|0 s|0x1c4ea81a4 (UIKitCore +0x13b11fb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||70|102360:70|UIKitCore|2.00 ms	 0,1%|0 s|__54-[UITraitCollection traitCollectionByModifyingTraits:]_block_invoke|
||71|102360:71|UIKitCore|2.00 ms	 0,1%|0 s|__66-[UITraitCollection _traitCollectionByModifyingTraitsCopyOnWrite:]_block_invoke_2|
||66|124120:66|libobjc.A.dylib|3.00 ms	 0,1%|0 s|objc_autoreleasePoolPop|
||67|124120:67|libobjc.A.dylib|3.00 ms	 0,1%|0 s|AutoreleasePoolPage::releaseUntil(objc_object**)|
||68|124120:68|UIKitCore|3.00 ms	 0,1%|0 s|-[UITraitCollection dealloc]|
||69|124120:69|libobjc.A.dylib|3.00 ms	 0,1%|0 s|_objc_rootDealloc|
||70|124120:70|libobjc.A.dylib|3.00 ms	 0,1%|0 s|objc_destructInstance_nonnull_realized(objc_object*)|
||71|124120:71|libobjc.A.dylib|3.00 ms	 0,1%|0 s|object_cxxDestructFromClass(objc_object*, objc_class*)|
||72|124120:72|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4ead564 (UIKitCore +0x13b6590) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||73|124120:73|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||74|95720:74|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||75|95720:75|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_DictionaryStorage.__deallocating_deinit|
||76|95720:76|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|_DictionaryStorage.deinit|
||62|120720:62|SwiftUICore|12.00 ms	 0,3%|0 s|Text.ResolvedProperties.Paragraph.style(environment:alignment:writingDirection:lineHeight:)|
||63|120720:63|SwiftUICore|8.00 ms	 0,2%|0 s|ParagraphStyleResolutionContext.init(_:)|
||64|120720:64|SwiftUICore|7.00 ms	 0,2%|0 s|specialized EnvironmentValues.subscript.getter|
||65|120720:65|UIKitCore|6.00 ms	 0,2%|0 s|0x1c515369c (UIKitCore +0x165c743) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||66|120720:66|SwiftUICore|5.00 ms	 0,1%|0 s|EnvironmentValues.getValue<A>(for:)|
||67|120720:67|SwiftUICore|5.00 ms	 0,1%|0 s|PropertyList.Tracker.valueWithSecondaryLookup<A>(_:secondaryLookupHandler:)|
||68|120720:68|SwiftUICore|5.00 ms	 0,1%|0 s|TrackerData.valueWithSecondaryLookup<A>(in:secondaryLookupHandler:)|
||69|120720:69|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in PropertyList.valueAndIDWithSecondaryLookup<A>(for:)|
||70|120720:70|SwiftUICore|4.00 ms	 0,1%|1.00 ms|findValueWithSecondaryLookup<A>(_:secondaryLookupHandler:filter:secondaryFilter:)|
||71|85800:71|SwiftUICore|3.00 ms	 0,1%|0 s|static EnvironmentPropertyKeyLookup.lookup(in:)|
||72|85800:72|UIKitCore|3.00 ms	 0,1%|0 s|0x1c51539a8 (UIKitCore +0x165cb33) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||73|85800:73|UIKitCore|3.00 ms	 0,1%|0 s|0x1c5153d38 (UIKitCore +0x165cdc3) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||74|85800:74|SwiftUI|3.00 ms	 0,1%|0 s|protocol witness for static UITraitBridgedEnvironmentKey.read(from:) in conformance Text.AlignmentStrategy.EnvironmentKey|
||75|85800:75|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4ea23ec (UIKitCore +0x13ab44f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||76|85800:76|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_dynamicCast|
||77|85800:77|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||62|81840:62|SwiftUICore|8.00 ms	 0,2%|0 s|specialized _NativeDictionary.setValue(_:forKey:isUnique:)|
||63|100080:63|SwiftUICore|4.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||63|81840:63|SwiftUICore|2.00 ms	 0,1%|0 s|specialized _NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||64|81840:64|libswiftCore.dylib|2.00 ms	 0,1%|0 s|static _DictionaryStorage.resize(original:capacity:move:)|
||65|81840:65|libswiftCore.dylib|2.00 ms	 0,1%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||66|81840:66|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_allocObject|
||62|102760:62|SwiftUICore|4.00 ms	 0,1%|0 s|specialized ObjectCache.subscript.getter|
||63|102760:63|SwiftUICore|3.00 ms	 0,1%|0 s|Font.FontCache.Key.hashValue.getter|
||64|102760:64|SwiftUICore|2.00 ms	 0,1%|0 s|FontBox.hash(into:)|
||65|102760:65|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for Hashable.hash(into:) in conformance Font.PlatformFontProvider|
||62|104000:62|SwiftUICore|2.00 ms	 0,1%|0 s|specialized EnvironmentValues.subscript.getter|
||63|104000:63|SwiftUICore|2.00 ms	 0,1%|0 s|specialized TrackerData.derivedValue<A>(in:for:)|
||64|104000:64|SwiftUICore|2.00 ms	 0,1%|0 s|specialized static DerivedEnvironmentPropertyKey.value(in:tracker:)|
||65|104000:65|SwiftUICore|2.00 ms	 0,1%|0 s|static EnvironmentValues.FontContextKey.value(in:)|
||62|80920:62|SwiftUICore|2.00 ms	 0,1%|0 s|TypesettingLanguage.resolve(with:locale:)|
||63|80920:63|Foundation|2.00 ms	 0,1%|0 s|Locale.Language.minimalIdentifier.getter|
||64|80920:64|libicucore.A.dylib|2.00 ms	 0,1%|0 s|uloc_addLikelySubtags|
||65|80920:65|libicucore.A.dylib|2.00 ms	 0,1%|0 s|ulocimp_addLikelySubtags(char const*, icu::ByteSink&, UErrorCode&)|
||66|80920:66|libicucore.A.dylib|2.00 ms	 0,1%|0 s|0x1d140d20c (libicucore.A.dylib +0x23483) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||67|80920:67|libicucore.A.dylib|2.00 ms	 0,1%|0 s|0x1d140e328 (libicucore.A.dylib +0x2472b) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||68|80920:68|libicucore.A.dylib|2.00 ms	 0,1%|0 s|0x1d140e9b0 (libicucore.A.dylib +0x24a0b) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||61|91480:61|SwiftUICore|10.00 ms	 0,3%|0 s|Dictionary<>.transferAttributedStringStyles(to:)|
||62|126480:62|Foundation|3.00 ms	 0,1%|0 s|Locale.Language.init(identifier:)|
||63|126480:63|Foundation|2.00 ms	 0,1%|0 s|outlined destroy of Locale.Language.Components|
||62|91480:62|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_dynamicCast|
||63|91480:63|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||64|91480:64|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||61|109480:61|SwiftUICore|9.00 ms	 0,3%|0 s|Text.Resolved.append(_:with:in:)|
||62|109480:62|Foundation|7.00 ms	 0,2%|0 s|-[NSConcreteMutableAttributedString initWithString:attributes:]|
||63|109480:63|UIFoundation|6.00 ms	 0,2%|0 s|+[NSAttributeDictionary newWithDictionary:]|
||64|109480:64|Foundation|6.00 ms	 0,2%|0 s|-[NSConcreteHashTable getItem:]|
||65|109480:65|Foundation|5.00 ms	 0,1%|0 s|hashProbe|
||66|105600:66|UIFoundation|3.00 ms	 0,1%|0 s|-[NSAttributeDictionary isEqualToDictionary:]|
||67|105600:67|UIFoundation|3.00 ms	 0,1%|0 s|-[UICTFont isEqual:]|
||68|105600:68|CoreText|3.00 ms	 0,1%|0 s|TCFBase<TFont>::ClassEqual(void const*, void const*)|
||69|105600:69|CoreText|3.00 ms	 0,1%|0 s|TFont::operator==(TFont const&) const|
||70|105600:70|CoreText|2.00 ms	 0,1%|0 s|TFont::CompareExtras(TFont const&) const|
||71|105600:71|CoreFoundation|2.00 ms	 0,1%|0 s|CFEqual|
||72|105600:72|CoreFoundation|2.00 ms	 0,1%|0 s|-[NSDictionary isEqualToDictionary:]|
||66|109480:66|UIFoundation|2.00 ms	 0,1%|0 s|attributeDictionaryHash|
||61|116280:61|SwiftUICore|2.00 ms	 0,1%|0 s|specialized _NativeDictionary.merge<A, B>(_:isUnique:uniquingKeysWith:)|
||61|121000:61|SwiftUICore|2.00 ms	 0,1%|1.00 ms|specialized TrackerData.derivedValue<A>(in:for:)|
||58|106160:58|Foundation|4.00 ms	 0,1%|0 s|static Dictionary._unconditionallyBridgeFromObjectiveC(_:)|
||59|106160:59|Foundation|3.00 ms	 0,1%|0 s|_NativeDictionary.init(_unsafeUninitializedCapacity:allowingDuplicates:initializingWith:)|
||60|106160:60|Foundation|2.00 ms	 0,1%|0 s|partial apply for closure #2 in static Dictionary._forceBridgeFromObjectiveC(_:result:)|
||61|106160:61|Foundation|2.00 ms	 0,1%|0 s|closure #2 in static Dictionary._forceBridgeFromObjectiveC(_:result:)|
||62|106160:62|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_dynamicCast|
||63|106160:63|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||64|106160:64|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||54|90360:54|Foundation|71.00 ms	 2,0%|1.00 ms|-[NSAttributedString(NSAttributedStringFormattingSPI) __initWithFormat:attributeOptions:formattingOptions:locale:context:arguments:]|
||55|112480:55|CoreFoundation|57.00 ms	 1,6%|0 s|_CFStringCreateWithFormatAndArgumentsReturningMetadata|
||56|112480:56|CoreFoundation|55.00 ms	 1,6%|1.00 ms|__CFStringAppendFormatCore|
||57|81880:57|CoreFoundation|47.00 ms	 1,3%|0 s|__CFStringFormatLocalizedNumber|
||58|111080:58|CoreFoundation|22.00 ms	 0,6%|0 s|_CFRelease|
||59|111080:59|CoreFoundation|22.00 ms	 0,6%|0 s|__CFNumberFormatterDeallocate|
||60|111080:60|libicucore.A.dylib|22.00 ms	 0,6%|0 s|icu::DecimalFormat::~DecimalFormat()|
||61|111080:61|libicucore.A.dylib|21.00 ms	 0,6%|0 s|icu::DecimalFormat::~DecimalFormat()|
||62|111080:62|libicucore.A.dylib|20.00 ms	 0,6%|0 s|icu::number::LocalizedNumberFormatter::~LocalizedNumberFormatter()|
||63|111080:63|libicucore.A.dylib|20.00 ms	 0,6%|0 s|icu::number::impl::SymbolsWrapper::~SymbolsWrapper()|
||64|111080:64|libsystem_malloc.dylib|20.00 ms	 0,6%|0 s|__xzm_xzone_free_to_freelist_chunk|
||65|111080:65|libsystem_malloc.dylib|20.00 ms	 0,6%|0 s|<deduplicated_symbol>|
||66|111080:66|libsystem_kernel.dylib|20.00 ms	 0,6%|20.00 ms|madvise [disassembly]|
||58|125600:58|CoreFoundation|15.00 ms	 0,4%|0 s|CFNumberFormatterCreateCopyWithICUFormat|
||59|125600:59|libicucore.A.dylib|13.00 ms	 0,4%|0 s|unum_clone|
||60|125600:60|libicucore.A.dylib|13.00 ms	 0,4%|0 s|icu::DecimalFormat::clone() const|
||61|125600:61|libicucore.A.dylib|13.00 ms	 0,4%|0 s|icu::DecimalFormat::DecimalFormat(icu::DecimalFormat const&)|
||62|96040:62|libicucore.A.dylib|10.00 ms	 0,3%|0 s|icu::DecimalFormat::touch(UErrorCode&)|
||63|96040:63|libicucore.A.dylib|9.00 ms	 0,3%|0 s|0x1d1573ea4 (libicucore.A.dylib +0x189f7b) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||64|111840:64|libicucore.A.dylib|6.00 ms	 0,2%|0 s|icu::number::NumberFormatterSettings<icu::number::UnlocalizedNumberFormatter>::macros(icu::number::impl::MacroProps const&) const &|
||65|111840:65|libicucore.A.dylib|5.00 ms	 0,1%|0 s|icu::number::impl::SymbolsWrapper::operator=(icu::number::impl::SymbolsWrapper const&)|
||66|111840:66|libicucore.A.dylib|5.00 ms	 0,1%|1.00 ms|icu::number::impl::SymbolsWrapper::doCopyFrom(icu::number::impl::SymbolsWrapper const&)|
||67|117440:67|libsystem_malloc.dylib|3.00 ms	 0,1%|0 s|_xzm_xzone_malloc_tiny|
||68|117440:68|libsystem_malloc.dylib|3.00 ms	 0,1%|3.00 ms|_xzm_xzone_malloc_freelist_outlined|
||64|96040:64|libicucore.A.dylib|2.00 ms	 0,1%|0 s|0x1d15734d4 (libicucore.A.dylib +0x18968b) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||62|125600:62|libicucore.A.dylib|2.00 ms	 0,1%|0 s|0x1d1510e6c (libicucore.A.dylib +0x1270b3) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||58|81880:58|CoreFoundation|9.00 ms	 0,3%|0 s|CFNumberFormatterCreateStringWithValue|
||59|81880:59|libicucore.A.dylib|9.00 ms	 0,3%|0 s|unum_formatDecimal|
||60|81880:60|libicucore.A.dylib|8.00 ms	 0,2%|0 s|icu::NumberFormat::format(icu::Formattable const&, icu::UnicodeString&, icu::FieldPosition&, UErrorCode&) const|
||61|81880:61|libicucore.A.dylib|7.00 ms	 0,2%|0 s|icu::DecimalFormat::format(icu::number::impl::DecimalQuantity const&, icu::UnicodeString&, icu::FieldPosition&, UErrorCode&) const|
||62|81880:62|libicucore.A.dylib|6.00 ms	 0,2%|0 s|icu::number::LocalizedNumberFormatter::formatImpl(icu::number::impl::UFormattedNumberData*, UErrorCode&) const|
||63|81880:63|libicucore.A.dylib|6.00 ms	 0,2%|0 s|0x1d156a604 (libicucore.A.dylib +0x180677) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||64|81880:64|libicucore.A.dylib|5.00 ms	 0,1%|1.00 ms|0x1d156ae98 (libicucore.A.dylib +0x181347) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||65|76280:65|libicucore.A.dylib|3.00 ms	 0,1%|0 s|0x1d15839b4 (libicucore.A.dylib +0x199adb) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||66|76280:66|libicucore.A.dylib|3.00 ms	 0,1%|0 s|ures_openWithCountryFallback|
||67|76280:67|libicucore.A.dylib|2.00 ms	 0,1%|0 s|ulocimp_setRegionToSupplementalRegion|
||57|92840:57|CoreFoundation|2.00 ms	 0,1%|0 s|_CFStringFormatAppendMetadata|
||55|94960:55|Foundation|2.00 ms	 0,1%|0 s|-[NSConcreteMutableAttributedString initWithString:]|
||55|107280:55|Foundation|2.00 ms	 0,1%|0 s|-[NSMutableAttributedString addAttributes:range:]|
||54|85520:54|Foundation|5.00 ms	 0,1%|0 s|Locale._bridgeToObjectiveC()|
||55|85520:55|Foundation|5.00 ms	 0,1%|0 s|protocol witness for _LocaleProtocol.bridgeToNSLocale() in conformance _LocaleICU|
||56|85520:56|Foundation|5.00 ms	 0,1%|0 s|LocaleCache.State.fixedNSLocale(_:)|
||57|85520:57|Foundation|4.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||58|85520:58|Foundation|3.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:hashValue:)|
||54|77200:54|SwiftUICore|3.00 ms	 0,1%|0 s|_LocalizeAttributedString|
||52|96640:52|SwiftUICore|5.00 ms	 0,1%|0 s|specialized EnvironmentValues.subscript.getter|
||53|96640:53|UIKitCore|5.00 ms	 0,1%|0 s|0x1c515369c (UIKitCore +0x165c743) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||54|96640:54|SwiftUICore|5.00 ms	 0,1%|0 s|EnvironmentValues.getValue<A>(for:)|
||55|96640:55|SwiftUICore|5.00 ms	 0,1%|0 s|PropertyList.Tracker.valueWithSecondaryLookup<A>(_:secondaryLookupHandler:)|
||56|96640:56|SwiftUICore|4.00 ms	 0,1%|0 s|TrackerData.valueWithSecondaryLookup<A>(in:secondaryLookupHandler:)|
||57|96640:57|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in PropertyList.valueAndIDWithSecondaryLookup<A>(for:)|
||58|96640:58|SwiftUICore|3.00 ms	 0,1%|0 s|findValueWithSecondaryLookup<A>(_:secondaryLookupHandler:filter:secondaryFilter:)|
||59|96640:59|SwiftUICore|3.00 ms	 0,1%|0 s|static EnvironmentPropertyKeyLookup.lookup(in:)|
||60|96640:60|UIKitCore|3.00 ms	 0,1%|0 s|0x1c51539a8 (UIKitCore +0x165cb33) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||61|96640:61|UIKitCore|3.00 ms	 0,1%|0 s|0x1c5153d38 (UIKitCore +0x165cdc3) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||62|96640:62|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f69134 (UIKitCore +0x14721fb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||63|96640:63|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f63f8c (UIKitCore +0x146d12b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||52|118160:52|Foundation|4.00 ms	 0,1%|0 s|-[NSMutableAttributedString removeAttribute:range:]|
||53|124360:53|UIFoundation|2.00 ms	 0,1%|0 s|-[NSAttributeDictionary mutableCopyWithZone:]|
||53|118160:53|Foundation|2.00 ms	 0,1%|0 s|-[NSConcreteMutableAttributedString setAttributes:range:]|
||54|118160:54|UIFoundation|2.00 ms	 0,1%|0 s|+[NSAttributeDictionary newWithDictionary:]|
||55|118160:55|Foundation|2.00 ms	 0,1%|0 s|-[NSConcreteHashTable getItem:]|
||56|118160:56|Foundation|2.00 ms	 0,1%|0 s|hashProbe|
||52|99400:52|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||53|99400:53|SwiftUICore|2.00 ms	 0,1%|1.00 ms|initializeWithCopy for Text.Style|
||51|107760:51|SwiftUICore|8.00 ms	 0,2%|0 s|specialized EnvironmentValues.subscript.getter|
||52|107760:52|SwiftUICore|8.00 ms	 0,2%|0 s|specialized TrackerData.derivedValue<A>(in:for:)|
||53|107760:53|SwiftUICore|8.00 ms	 0,2%|0 s|specialized static DerivedEnvironmentPropertyKey.value(in:tracker:)|
||54|107760:54|SwiftUICore|8.00 ms	 0,2%|0 s|TextLayoutProperties.init(from:)|
||55|107760:55|SwiftUICore|2.00 ms	 0,1%|0 s|specialized TrackerData.value<A>(in:for:)|
||51|99960:51|SwiftUICore|5.00 ms	 0,1%|0 s|TrackerData.reset()|
||52|99960:52|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|_swift_pod_destroy|
||51|81320:51|SwiftUICore|2.00 ms	 0,1%|0 s|ColorBox.apply(color:to:)|
||51|105280:51|SwiftUICore|2.00 ms	 0,1%|0 s|Text.ResolvedProperties.Fonts.maxMetrics(for:)|
||52|105280:52|SwiftUICore|2.00 ms	 0,1%|0 s|NSAttributedStringContainCharacters|
||53|105280:53|Foundation|2.00 ms	 0,1%|0 s|-[NSString rangeOfCharacterFromSet:options:range:]|
||54|105280:54|CoreFoundation|2.00 ms	 0,1%|0 s|CFStringFindCharacterFromSet|
||55|105280:55|Foundation|2.00 ms	 0,1%|0 s|@objc _NSSwiftCharacterSet._fillInlineBuffer(_:)|
||50|100160:50|SwiftUICore|17.00 ms	 0,5%|0 s|TrackerData.hasDifferentUsedValues(_:)|
||51|100160:51|SwiftUICore|17.00 ms	 0,5%|2.00 ms|Dictionary<>.compareValues(to:)|
||52|88080:52|SwiftUICore|9.00 ms	 0,3%|0 s|TrackedSecondaryLookupValue.hasMatchingValue(in:)|
||53|88080:53|SwiftUICore|9.00 ms	 0,3%|0 s|PropertyList.valueWithSecondaryLookup<A>(_:)|
||54|88080:54|SwiftUICore|9.00 ms	 0,3%|0 s|closure #1 in PropertyList.valueAndIDWithSecondaryLookup<A>(for:)|
||55|88080:55|SwiftUICore|8.00 ms	 0,2%|0 s|findValueWithSecondaryLookup<A>(_:secondaryLookupHandler:filter:secondaryFilter:)|
||56|88080:56|SwiftUICore|7.00 ms	 0,2%|0 s|static EnvironmentPropertyKeyLookup.lookup(in:)|
||57|88080:57|UIKitCore|7.00 ms	 0,2%|0 s|0x1c51539a8 (UIKitCore +0x165cb33) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||58|88080:58|UIKitCore|6.00 ms	 0,2%|0 s|0x1c5153d38 (UIKitCore +0x165cdc3) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||59|88080:59|UIKitCore|5.00 ms	 0,1%|0 s|0x1c4f69134 (UIKitCore +0x14721fb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||60|88080:60|UIKitCore|5.00 ms	 0,1%|0 s|0x1c4f63f8c (UIKitCore +0x146d12b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||61|88080:61|UIKitCore|2.00 ms	 0,1%|0 s|-[UITraitCollection _objectForTraitToken:]|
||52|100960:52|SwiftUICore|3.00 ms	 0,1%|0 s|TrackedValue.hasMatchingValue(in:)|
||52|122880:52|SwiftUICore|2.00 ms	 0,1%|0 s|TrackedDerivedValue.hasMatchingValue(in:)|
||53|122880:53|SwiftUICore|2.00 ms	 0,1%|0 s|static DerivedEnvironmentPropertyKey.value(in:tracker:)|
||54|122880:54|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static DerivedEnvironmentKey.value(in:) in conformance TextLayoutProperties.Key|
||55|122880:55|SwiftUICore|2.00 ms	 0,1%|0 s|TextLayoutProperties.init(from:)|
||56|122880:56|SwiftUICore|2.00 ms	 0,1%|2.00 ms|EnvironmentValues.truncationMode.getter|
||50|96600:50|SwiftUICore|2.00 ms	 0,1%|0 s|ResolvedTextHelper.NextUpdate.time()|
||48|94800:48|SwiftUICore|282.00 ms	 8,0%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|99280:49|SwiftUICore|263.00 ms	 7,4%|0 s|StaticBody.updateValue()|
||50|99280:50|SwiftUICore|262.00 ms	 7,4%|0 s|closure #1 in StaticBody.updateValue()|
||51|99280:51|SwiftUICore|262.00 ms	 7,4%|0 s|ViewBodyAccessor.updateBody(of:changed:)|
||52|99280:52|SwiftUICore|260.00 ms	 7,4%|0 s|closure #1 in ViewBodyAccessor.updateBody(of:changed:)|
||53|102880:53|HitchyCart|256.00 ms	 7,2%|0 s|protocol witness for View.body.getter in conformance CartRow|
||54|102880:54|HitchyCart|256.00 ms	 7,2%|0 s|CartRow.body.getter [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:252)|
||55|116040:55|HitchyCart|251.00 ms	 7,1%|0 s|static ExpensiveFormatter.checksum(for:salt:) [inlined]|
||56|116040:56|HitchyCart|249.00 ms	 7,0%|3.00 ms|specialized static ExpensiveFormatter.checksum(for:salt:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:269)|
||57|125800:57|libswiftCore.dylib|209.00 ms	 5,9%|201.00 ms|String.distance(from:to:)|
||58|108520:58|libswiftCore.dylib|8.00 ms	 0,2%|8.00 ms|_StringGuts.validateInclusiveCharacterIndex_5_7(_:)|
||57|99120:57|libswiftCore.dylib|14.00 ms	 0,4%|2.00 ms|Character.hashValue.getter|
||58|92360:58|libswiftCore.dylib|9.00 ms	 0,3%|2.00 ms|String.hash(into:)|
||59|107120:59|libswiftCore.dylib|7.00 ms	 0,2%|7.00 ms|Hasher.combine(bytes:)|
||58|116560:58|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|Hasher._combine(_:)|
||57|95680:57|libswiftCore.dylib|11.00 ms	 0,3%|11.00 ms|Hasher._finalize()|
||57|81360:57|libswiftCore.dylib|6.00 ms	 0,2%|6.00 ms|_StringGuts.validateInclusiveCharacterIndex_5_7(_:)|
||57|122120:57|HitchyCart|3.00 ms	 0,1%|3.00 ms|DYLD-STUB$$String.hashValue.getter|
||57|97360:57|HitchyCart|2.00 ms	 0,1%|2.00 ms|DYLD-STUB$$String.count.getter|
||55|102880:55|HitchyCart|5.00 ms	 0,1%|0 s|specialized HStack.init(alignment:spacing:content:) [inlined]|
||56|102880:56|HitchyCart|5.00 ms	 0,1%|0 s|specialized _VariadicView.Tree.init(_:content:) [inlined]|
||57|102880:57|HitchyCart|5.00 ms	 0,1%|0 s|specialized closure #1 in HStack.init(alignment:spacing:content:) [inlined]|
||58|102880:58|HitchyCart|4.00 ms	 0,1%|0 s|closure #1 in CartRow.body.getter|
||53|99280:53|AttributeGraph|3.00 ms	 0,1%|0 s|AGGraphSetOutputValue|
||49|94800:49|SwiftUICore|10.00 ms	 0,3%|0 s|DynamicBody.updateValue()|
||50|94800:50|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in DynamicBody.updateValue()|
||51|78000:51|SwiftUICore|7.00 ms	 0,2%|0 s|ModifierBodyAccessor.updateBody(of:changed:)|
||52|78000:52|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in ModifierBodyAccessor.updateBody(of:changed:)|
||53|78000:53|SwiftUI|5.00 ms	 0,1%|0 s|protocol witness for ViewModifier.body(content:) in conformance CollectionViewCellModifier|
||54|78000:54|SwiftUICore|5.00 ms	 0,1%|0 s|StaticIf<>.init<A>(in:then:else:)|
||55|78000:55|SwiftUI|4.00 ms	 0,1%|0 s|closure #1 in CollectionViewCellModifier.body(content:)|
||56|78000:56|SwiftUI|4.00 ms	 0,1%|0 s|CollectionViewCellModifier.resolvedBody(content:isInSidebar:)|
||57|78000:57|SwiftUI|2.00 ms	 0,1%|0 s|closure #1 in CollectionViewCellModifier.resolvedBody(content:isInSidebar:)|
||58|78000:58|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_getOpaqueTypeMetadataImpl(swift::MetadataRequest, void const* const*, swift::TargetOpaqueTypeDescriptor<swift::InProcess> const*, unsigned int)|
||59|78000:59|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_getTypeByMangledName|
||60|78000:60|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_getTypeByMangledNameImpl(swift::MetadataRequest, __swift::__runtime::llvm::StringRef, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||51|94800:51|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in closure #1 in DynamicBody.updateValue()|
||52|94800:52|SwiftUICore|3.00 ms	 0,1%|0 s|_DynamicPropertyBuffer.update(container:phase:)|
||53|94800:53|SwiftUICore|3.00 ms	 0,1%|0 s|static BoxVTable.update(elt:property:phase:)|
||54|94800:54|SwiftUICore|3.00 ms	 0,1%|0 s|EnvironmentBox.update(property:phase:)|
||55|94800:55|libswiftCore.dylib|2.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||56|94800:56|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||57|94800:57|libswiftCore.dylib|2.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||58|94800:58|libswiftCore.dylib|2.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||59|94800:59|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift::MetadataCacheKey::operator==(swift::MetadataCacheKey const&) const|
||49|94000:49|SwiftUICore|9.00 ms	 0,3%|0 s|ForEachChild.updateValue()|
||50|110760:50|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in ForEachChild.updateValue()|
||51|110760:51|HitchyCart|4.00 ms	 0,1%|1.00 ms|partial apply for specialized closure #1 in closure #1 in List<>.init<A, B>(_:rowContent:)|
||52|78400:52|HitchyCart|3.00 ms	 0,1%|0 s|specialized closure #1 in closure #1 in List<>.init<A, B>(_:rowContent:) [inlined]|
||53|78400:53|HitchyCart|3.00 ms	 0,1%|0 s|specialized closure #1 in closure #1 in List<>.init<A, B>(_:rowContent:) [inlined]|
||54|78400:54|HitchyCart|2.00 ms	 0,1%|0 s|partial apply for closure #1 in closure #1 in closure #1 in CartScreen.body.getter|
||55|78400:55|HitchyCart|2.00 ms	 0,1%|0 s|closure #1 in closure #1 in closure #1 in CartScreen.body.getter [inlined]|
||50|94000:50|SwiftUICore|4.00 ms	 0,1%|0 s|ObservationCenter.invalidate(_:with:onChangeIn:)|
||48|74520:48|SwiftUICore|51.00 ms	 1,4%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|74520:49|SwiftUICore|51.00 ms	 1,4%|0 s|<deduplicated_symbol>|
||50|74520:50|SwiftUICore|51.00 ms	 1,4%|0 s|<deduplicated_symbol>|
||51|74520:51|SwiftUICore|51.00 ms	 1,4%|0 s|LayoutEngineBox.mutateEngine<A, B>(as:do:)|
||52|74520:52|SwiftUICore|51.00 ms	 1,4%|0 s|<deduplicated_symbol>|
||53|74520:53|SwiftUICore|51.00 ms	 1,4%|0 s|<deduplicated_symbol>|
||54|74520:54|SwiftUICore|51.00 ms	 1,4%|0 s|partial apply for specialized closure #1 in Layout.updateLayoutComputer<A>(rule:layoutContext:children:)|
||55|74520:55|SwiftUICore|50.00 ms	 1,4%|1.00 ms|specialized ViewLayoutEngine.update(layout:context:children:)|
||56|110520:56|SwiftUICore|47.00 ms	 1,3%|0 s|specialized HVStack.updateCache(_:subviews:)|
||57|110520:57|SwiftUICore|45.00 ms	 1,3%|1.00 ms|StackLayout.makeChildren()|
||58|87920:58|SwiftUICore|41.00 ms	 1,2%|1.00 ms|<deduplicated_symbol>|
||59|95200:59|SwiftUICore|39.00 ms	 1,1%|0 s|protocol witness for LayoutEngine.spacing() in conformance StyledTextLayoutEngine|
||60|95200:60|SwiftUICore|39.00 ms	 1,1%|0 s|ResolvedStyledText.StringDrawing.spacing()|
||61|95200:61|SwiftUICore|35.00 ms	 1,0%|0 s|NSAttributedString.MetricsCache.metrics(requestedSize:layoutMargins:wantsNumberOfLineFragments:context:)|
||62|95200:62|UIFoundation|32.00 ms	 0,9%|0 s|-[NSAttributedString(NSExtendedStringDrawing) boundingRectWithSize:options:context:]|
||63|95200:63|UIFoundation|32.00 ms	 0,9%|0 s|__NSStringDrawingEngine|
||64|95200:64|UIFoundation|27.00 ms	 0,8%|0 s|-[NSCoreTypesetter _stringDrawingCoreTextEngineWithOriginalString:rect:padding:graphicsContext:forceClipping:attributes:stringDrawingOptions:drawingContext:stringDrawingInterface:]|
||65|95200:65|UIFoundation|23.00 ms	 0,7%|0 s|__NSCoreTypesetterCreateBaseLineFromAttributedString|
||66|95200:66|CoreText|23.00 ms	 0,7%|0 s|CTLineCreateWithAttributedString|
||67|95200:67|CoreText|22.00 ms	 0,6%|0 s|TTypesetterAttrString::TTypesetterAttrString(__CFAttributedString const*, __CFDictionary const*, bool)|
||68|75600:68|CoreText|18.00 ms	 0,5%|0 s|TTypesetterAttrString::Initialize(__CFAttributedString const*, bool)|
||69|81280:69|CoreText|12.00 ms	 0,3%|0 s|TTypesetter::FinishEncoding(std::__1::tuple<TLine const*, TCharStream const*, void const* (*)(__CTRun const*, __CFString const*, void*), void*, std::__1::shared_ptr<TBidiLevelsProvider>*, unsigned int, unsigned char, bool, long*> const&, TRunGlue&, signed char*)|
||70|81280:70|CoreText|12.00 ms	 0,3%|0 s|TShapingEngine::ShapeGlyphs(TRunGlue&, TCharStream const&)|
||71|102680:71|CoreText|8.00 ms	 0,2%|0 s|TRunGlue::UpdateAdvancesIfNeeded()|
||72|102680:72|CoreText|7.00 ms	 0,2%|0 s|TStorageRange::UpdateAdvances(TFont const&, std::__1::optional<unsigned int>)|
||73|102680:73|CoreText|7.00 ms	 0,2%|0 s|TFont::GetAdvancesForGlyphs(unsigned short const*, double*, AdvanceStride, long, CTFontOrientation, std::__1::optional<unsigned int>, CGAffineTransform const*) const|
||74|102680:74|CoreText|6.00 ms	 0,2%|0 s|TFont::GetAdvancesForGlyphsWithStyleFromCG(unsigned int, unsigned short const*, double*, AdvanceStride, long, CGAffineTransform const&, bool, double, bool) const|
||75|102680:75|libFontParser.dylib|6.00 ms	 0,2%|0 s|FPFontGetGlyphIdealAdvanceWidths|
||76|102680:76|libFontParser.dylib|6.00 ms	 0,2%|0 s|TFPFont::GetGlyphIdealAdvanceWidths(unsigned short const*, double*, unsigned long) const|
||77|102680:77|libFontParser.dylib|4.00 ms	 0,1%|0 s|THVARTable::GetDelta(unsigned int, DeltaSetIndexMap const*, std::__1::span<double const, 18446744073709551615ul>) const|
||78|102680:78|libFontParser.dylib|4.00 ms	 0,1%|4.00 ms|ItemVariationStore::ValueForDeltaSet(unsigned short, unsigned short, std::__1::variant<std::__1::span<short const, 18446744073709551615ul>, std::__1::span<double const, 18446744073709551615ul>>) const|
||71|81280:71|CoreText|4.00 ms	 0,1%|0 s|TOpenTypeMorph::ShapeGlyphs(SyncState&)|
||72|81280:72|CoreText|2.00 ms	 0,1%|1.00 ms|void OTL::GlyphLookups::SetLookupInRange<false>(std::__1::pair<unsigned short, unsigned short>, CFRange, bool)|
||69|97160:69|CoreText|3.00 ms	 0,1%|0 s|IsLanguageIdentifierSuitableForKnownUrduSequences(__CFString const*)|
||70|97160:70|CoreText|2.00 ms	 0,1%|1.00 ms|LanguageIdentifierByNormalizing(__CFString const*, LanguageIdentifierNormalizationUsage)|
||69|75600:69|CoreText|2.00 ms	 0,1%|0 s|TTypesetter::FinishLayout(std::__1::tuple<TLine const*, TCharStream const*, void const* (*)(__CTRun const*, __CFString const*, void*), void*, std::__1::shared_ptr<TBidiLevelsProvider>*, unsigned int, unsigned char, bool, long*> const&, TRunGlue&, signed char, SyncState)|
||70|75600:70|CoreText|2.00 ms	 0,1%|0 s|TKerningEngine::PositionGlyphs(TRunGlue&, TCharStream const&, signed char)|
||71|75600:71|CoreText|2.00 ms	 0,1%|1.00 ms|TOpenTypePositioningEngine::PositionRuns(SyncState&, KerningStatus&)|
||68|95200:68|CoreText|4.00 ms	 0,1%|0 s|TCharStreamCFAttrString::TCharStreamCFAttrString(__CFAttributedString const*)|
||69|95200:69|Foundation|2.00 ms	 0,1%|0 s|-[NSConcreteAttributedString initWithAttributedString:]|
||48|81800:48|SwiftUICore|31.00 ms	 0,9%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|94360:49|SwiftUICore|22.00 ms	 0,6%|0 s|TextChildQuery.value.getter|
||50|94360:50|SwiftUICore|20.00 ms	 0,6%|0 s|AccessibilityStyledTextContentView.body.getter|
||51|94360:51|SwiftUI|20.00 ms	 0,6%|0 s|protocol witness for static TextAccessibilityProvider.makeView(content:text:resolved:) in conformance SwiftUITextAccessibilityProvider|
||52|94360:52|SwiftUI|16.00 ms	 0,5%|0 s|specialized AccessibilityStaticTextModifier.body(content:)|
||53|100000:53|SwiftUICore|3.00 ms	 0,1%|0 s|AccessibilityNullableOptionSet.init(adding:)|
||54|100000:54|libswiftCore.dylib|2.00 ms	 0,1%|0 s|SetAlgebra.init<A>(_:)|
||55|100000:55|libswiftCore.dylib|2.00 ms	 0,1%|0 s|protocol witness for IteratorProtocol.next() in conformance IndexingIterator<A>|
||53|94360:53|SwiftUICore|2.00 ms	 0,1%|0 s|AccessibilityProperties.init(reserving:)|
||54|94360:54|SwiftUICore|2.00 ms	 0,1%|0 s|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|94360:55|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_allocObject|
||53|79400:53|SwiftUICore|2.00 ms	 0,1%|0 s|AccessibilityProperties.label.setter|
||54|79400:54|SwiftUICore|2.00 ms	 0,1%|0 s|specialized AccessibilityProperties.setValue<A>(_:of:at:)|
||53|98760:53|SwiftUI|2.00 ms	 0,1%|0 s|specialized ModifiedContent<>.accessibilityAddTraits(_:)|
||49|81800:49|SwiftUICore|4.00 ms	 0,1%|0 s|UpdateEnvironment.value.getter|
||50|81800:50|SwiftUI|2.00 ms	 0,1%|0 s|specialized static ListCoreCellEnvironment.makeEnvironment(modifier:environment:)|
||51|81800:51|SwiftUICore|2.00 ms	 0,1%|0 s|EnvironmentValues.subscript.setter|
||52|81800:52|SwiftUICore|2.00 ms	 0,1%|0 s|EnvironmentValues._set<A>(_:for:)|
||53|81800:53|SwiftUICore|2.00 ms	 0,1%|0 s|specialized PropertyList.subscript.setter|
||54|81800:54|SwiftUICore|2.00 ms	 0,1%|0 s|PropertyList.prependValue<A>(_:for:)|
||55|81800:55|SwiftUICore|2.00 ms	 0,1%|0 s|PropertyList.Element.set<A>(_:for:)|
||56|81800:56|SwiftUICore|2.00 ms	 0,1%|0 s|PropertyStorage.append(key:value:valueSize:valueAlignMask:)|
||57|81800:57|SwiftUICore|2.00 ms	 0,1%|0 s|PropertyStorage.copyBuffer(capacity:movingValues:)|
||49|119680:49|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphSetOutputValue|
||48|98320:48|SwiftUICore|15.00 ms	 0,4%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|98320:49|SwiftUICore|15.00 ms	 0,4%|0 s|RootGeometry.value.getter|
||50|98320:50|SwiftUICore|14.00 ms	 0,4%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||51|98320:51|SwiftUICore|14.00 ms	 0,4%|0 s|0x1c73779b4 (SwiftUICore +0x6649bf) <4A10E251-95CD-3049-8179-FD55272D2F95>|
||52|98320:52|SwiftUICore|14.00 ms	 0,4%|0 s|UnaryLayoutEngine.sizeThatFits(_:)|
||53|98320:53|SwiftUICore|14.00 ms	 0,4%|0 s|protocol witness for UnaryLayout.sizeThatFits(in:context:child:) in conformance _FlexFrameLayout|
||54|98320:54|SwiftUICore|13.00 ms	 0,4%|0 s|_FlexFrameLayout.sizeThatFits(in:context:child:)|
||55|98320:55|SwiftUICore|13.00 ms	 0,4%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||56|98320:56|SwiftUICore|13.00 ms	 0,4%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||57|98320:57|SwiftUICore|13.00 ms	 0,4%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||58|98320:58|SwiftUICore|13.00 ms	 0,4%|0 s|<deduplicated_symbol>|
||59|98320:59|SwiftUICore|13.00 ms	 0,4%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||60|98320:60|SwiftUICore|13.00 ms	 0,4%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||61|98320:61|SwiftUICore|13.00 ms	 0,4%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||62|98320:62|SwiftUICore|13.00 ms	 0,4%|0 s|StackLayout.UnmanagedImplementation.resize(_:proposal:proxy:)|
||63|98320:63|SwiftUICore|12.00 ms	 0,3%|0 s|LayoutProxy.dimensions(in:)|
||64|98320:64|SwiftUICore|12.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||65|98320:65|SwiftUICore|12.00 ms	 0,3%|0 s|0x1c73779b4 (SwiftUICore +0x6649bf) <4A10E251-95CD-3049-8179-FD55272D2F95>|
||66|98320:66|SwiftUICore|11.00 ms	 0,3%|1.00 ms|UnaryLayoutEngine.sizeThatFits(_:)|
||67|94560:67|SwiftUICore|10.00 ms	 0,3%|0 s|protocol witness for UnaryLayout.sizeThatFits(in:context:child:) in conformance _PaddingLayout|
||68|94560:68|SwiftUICore|10.00 ms	 0,3%|0 s|_PaddingLayout.sizeThatFits(in:context:child:)|
||69|94560:69|SwiftUICore|10.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||70|94560:70|SwiftUICore|10.00 ms	 0,3%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||71|94560:71|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||72|94560:72|SwiftUICore|10.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||73|94560:73|SwiftUICore|10.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||74|94560:74|SwiftUICore|10.00 ms	 0,3%|1.00 ms|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||75|97720:75|SwiftUICore|9.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||76|97720:76|SwiftUICore|5.00 ms	 0,1%|1.00 ms|StackLayout.UnmanagedImplementation.prioritize(_:proposedSize:)|
||77|96200:77|SwiftUICore|4.00 ms	 0,1%|0 s|LayoutEngineBox.lengthThatFits(_:in:)|
||78|96200:78|SwiftUICore|4.00 ms	 0,1%|0 s|LayoutEngine.lengthThatFits(_:in:)|
||79|96200:79|SwiftUICore|4.00 ms	 0,1%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||80|96200:80|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||81|96200:81|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||82|96200:82|SwiftUICore|4.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||83|96200:83|SwiftUICore|4.00 ms	 0,1%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||84|96200:84|SwiftUICore|4.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||76|77960:76|SwiftUICore|3.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.resize(_:proposal:proxy:)|
||77|77960:77|SwiftUICore|2.00 ms	 0,1%|0 s|ViewDimensions.subscript.getter|
||78|77960:78|SwiftUICore|2.00 ms	 0,1%|0 s|LayoutEngineBox.explicitAlignment(_:at:)|
||79|77960:79|SwiftUICore|2.00 ms	 0,1%|0 s|ViewLayoutEngine.explicitAlignment(_:at:)|
||80|77960:80|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in ViewLayoutEngine.explicitAlignment(_:at:)|
||48|78560:48|SwiftUICore|10.00 ms	 0,3%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|78560:49|SwiftUICore|10.00 ms	 0,3%|0 s|LayoutEngineBox.childGeometries(at:origin:)|
||50|78560:50|SwiftUICore|10.00 ms	 0,3%|0 s|ViewLayoutEngine.childGeometries(at:origin:)|
||51|121280:51|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in ViewLayoutEngine.childGeometries(at:origin:)|
||52|121280:52|SwiftUICore|5.00 ms	 0,1%|1.00 ms|<deduplicated_symbol>|
||53|104040:53|SwiftUICore|4.00 ms	 0,1%|2.00 ms|StackLayout.UnmanagedImplementation.commitPlacements(in:proposedSize:)|
||51|78560:51|SwiftUICore|4.00 ms	 0,1%|0 s|specialized Array.init(repeating:count:)|
||52|78560:52|SwiftUICore|2.00 ms	 0,1%|2.00 ms|initializeWithCopy for ViewGeometry|
||48|76760:48|SwiftUICore|5.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|76760:49|AttributeGraph|4.00 ms	 0,1%|0 s|AGGraphSetOutputValue|
||50|76760:50|AttributeGraph|2.00 ms	 0,1%|2.00 ms|AG::LayoutDescriptor::compare_bytes(void const*, void const*, unsigned long, unsigned long*)|
||48|121600:48|SwiftUICore|5.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|121600:49|SwiftUICore|5.00 ms	 0,1%|1.00 ms|specialized InterpolatedDisplayList.updateValue()|
||48|98240:48|SwiftUICore|3.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|98240:49|SwiftUICore|2.00 ms	 0,1%|0 s|specialized UnaryChildGeometry.value.getter|
||50|98240:50|SwiftUICore|2.00 ms	 0,1%|0 s|LayoutEngineBox.childPlacement(at:)|
||51|98240:51|SwiftUICore|2.00 ms	 0,1%|0 s|UnaryLayoutEngine.childPlacement(at:)|
||52|98240:52|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for UnaryLayout.placement(of:in:) in conformance _FlexFrameLayout|
||53|98240:53|SwiftUICore|2.00 ms	 0,1%|0 s|_FlexFrameLayout.placement(of:in:)|
||54|98240:54|SwiftUICore|2.00 ms	 0,1%|0 s|ViewDimensions.subscript.getter|
||55|98240:55|SwiftUICore|2.00 ms	 0,1%|0 s|LayoutEngineBox.explicitAlignment(_:at:)|
||56|98240:56|SwiftUICore|2.00 ms	 0,1%|0 s|ViewLayoutEngine.explicitAlignment(_:at:)|
||57|98240:57|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in ViewLayoutEngine.explicitAlignment(_:at:)|
||58|98240:58|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in closure #1 in ViewLayoutEngine.explicitAlignment(_:at:)|
||59|98240:59|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for Layout.explicitAlignment(of:in:proposal:subviews:cache:) in conformance _HStackLayout|
||60|98240:60|SwiftUICore|2.00 ms	 0,1%|0 s|StackLayout.explicitAlignment(_:in:proposal:)|
||61|98240:61|SwiftUICore|2.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.explicitAlignment(_:at:)|
||62|98240:62|SwiftUICore|2.00 ms	 0,1%|0 s|LayoutEngineBox.explicitAlignment(_:at:)|
||63|98240:63|SwiftUICore|2.00 ms	 0,1%|0 s|UnaryLayoutEngine.explicitAlignment(_:at:)|
||64|98240:64|SwiftUICore|2.00 ms	 0,1%|0 s|LayoutEngineBox.explicitAlignment(_:at:)|
||65|98240:65|SwiftUICore|2.00 ms	 0,1%|0 s|ViewLayoutEngine.explicitAlignment(_:at:)|
||66|98240:66|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in ViewLayoutEngine.explicitAlignment(_:at:)|
||67|98240:67|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in closure #1 in ViewLayoutEngine.explicitAlignment(_:at:)|
||68|98240:68|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for Layout.explicitAlignment(of:in:proposal:subviews:cache:) in conformance _HStackLayout|
||69|98240:69|SwiftUICore|2.00 ms	 0,1%|0 s|StackLayout.explicitAlignment(_:in:proposal:)|
||70|98240:70|SwiftUICore|2.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.explicitAlignment(_:at:)|
||48|93360:48|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::push_slow(AG::data::ptr<AG::Node>, AG::Node&, bool, bool)|
||49|93360:49|AttributeGraph|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||48|84640:48|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||48|77040:48|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|77040:49|SwiftUICore|2.00 ms	 0,1%|0 s|specialized ShapeStyledDisplayList.updateValue()|
||48|93520:48|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|93520:49|SwiftUICore|2.00 ms	 0,1%|0 s|specialized ShapeStyleResolver.updateValue()|
||50|93520:50|SwiftUICore|2.00 ms	 0,1%|0 s|TrackerData.hasDifferentUsedValues(_:)|
||51|93520:51|SwiftUICore|2.00 ms	 0,1%|0 s|Dictionary<>.compareValues(to:)|
||52|93520:52|SwiftUICore|2.00 ms	 0,1%|0 s|TrackedValue.hasMatchingValue(in:)|
||53|93520:53|SwiftUICore|2.00 ms	 0,1%|0 s|PropertyList.subscript.getter|
||45|90040:45|SwiftUICore|6.00 ms	 0,2%|0 s|specialized ViewGraphGeometryObservers.needsUpdate(graph:)|
||46|90040:46|SwiftUICore|6.00 ms	 0,2%|0 s|specialized static ViewGraph.sizeThatFits(_:layoutComputer:insets:)|
||47|90040:47|SwiftUICore|6.00 ms	 0,2%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||48|90040:48|SwiftUICore|6.00 ms	 0,2%|0 s|0x1c73779b4 (SwiftUICore +0x6649bf) <4A10E251-95CD-3049-8179-FD55272D2F95>|
||49|90040:49|SwiftUICore|6.00 ms	 0,2%|0 s|UnaryLayoutEngine.sizeThatFits(_:)|
||50|90040:50|SwiftUICore|6.00 ms	 0,2%|0 s|protocol witness for UnaryLayout.sizeThatFits(in:context:child:) in conformance _FlexFrameLayout|
||51|90040:51|SwiftUICore|6.00 ms	 0,2%|0 s|_FlexFrameLayout.sizeThatFits(in:context:child:)|
||52|90040:52|SwiftUICore|6.00 ms	 0,2%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||53|90040:53|SwiftUICore|6.00 ms	 0,2%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||54|90040:54|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||55|90040:55|SwiftUICore|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||56|90040:56|SwiftUICore|6.00 ms	 0,2%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||57|90040:57|SwiftUICore|6.00 ms	 0,2%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||58|90040:58|SwiftUICore|6.00 ms	 0,2%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||59|90040:59|SwiftUICore|6.00 ms	 0,2%|0 s|StackLayout.UnmanagedImplementation.resize(_:proposal:proxy:)|
||60|90040:60|SwiftUICore|5.00 ms	 0,1%|0 s|ViewDimensions.subscript.getter|
||61|90040:61|SwiftUICore|5.00 ms	 0,1%|0 s|LayoutEngineBox.explicitAlignment(_:at:)|
||62|90040:62|SwiftUICore|5.00 ms	 0,1%|0 s|UnaryLayoutEngine.explicitAlignment(_:at:)|
||63|107960:63|SwiftUICore|3.00 ms	 0,1%|0 s|LayoutEngineBox.explicitAlignment(_:at:)|
||64|107960:64|SwiftUICore|3.00 ms	 0,1%|0 s|ViewLayoutEngine.explicitAlignment(_:at:)|
||65|107960:65|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ViewLayoutEngine.explicitAlignment(_:at:)|
||66|107960:66|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in closure #1 in ViewLayoutEngine.explicitAlignment(_:at:)|
||67|107960:67|SwiftUICore|3.00 ms	 0,1%|0 s|protocol witness for Layout.explicitAlignment(of:in:proposal:subviews:cache:) in conformance _HStackLayout|
||68|107960:68|SwiftUICore|3.00 ms	 0,1%|0 s|StackLayout.explicitAlignment(_:in:proposal:)|
||69|107960:69|SwiftUICore|3.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.explicitAlignment(_:at:)|
||70|107960:70|SwiftUICore|3.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||71|107960:71|SwiftUICore|3.00 ms	 0,1%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||72|107960:72|SwiftUICore|3.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||73|107960:73|SwiftUICore|3.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.prioritize(_:proposedSize:)|
||74|107960:74|SwiftUICore|3.00 ms	 0,1%|0 s|LayoutEngineBox.lengthThatFits(_:in:)|
||75|107960:75|SwiftUICore|3.00 ms	 0,1%|0 s|LayoutEngine.lengthThatFits(_:in:)|
||76|107960:76|SwiftUICore|3.00 ms	 0,1%|1.00 ms|ViewLayoutEngine.sizeThatFits(_:)|
||77|80040:77|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||78|80040:78|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||63|90040:63|SwiftUICore|2.00 ms	 0,1%|0 s|UnaryLayoutEngine.childPlacement(at:)|
||64|90040:64|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for UnaryLayout.placement(of:in:) in conformance _PaddingLayout|
||45|108880:45|SwiftUICore|5.00 ms	 0,1%|0 s|static ViewGraphFeatureBuffer._VTable.needsUpdate(elt:graph:)|
||45|78120:45|SwiftUICore|2.00 ms	 0,1%|0 s|ViewGraph.beginNextUpdate(at:)|
||46|78120:46|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::value_set(AG::data::ptr<AG::Node>, AGSwiftMetadata const*, void const*)|
||44|89800:44|SwiftUICore|34.00 ms	 1,0%|0 s|protocol witness for ViewGraphRenderHost.renderDisplayList(_:asynchronously:time:nextTime:targetTimestamp:version:maxVersion:) in conformance ViewGraph|
||45|89800:45|SwiftUICore|34.00 ms	 1,0%|0 s|ViewGraph.renderDisplayList(_:asynchronously:time:nextTime:targetTimestamp:version:maxVersion:)|
||46|108320:46|UIKitCore|30.00 ms	 0,8%|0 s|0x1c4fb1450 (UIKitCore +0x14ba633) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||47|108320:47|SwiftUICore|30.00 ms	 0,8%|0 s|closure #1 in renderOnMainThread #1 () in ViewGraph.renderDisplayList(_:asynchronously:time:nextTime:targetTimestamp:version:maxVersion:)|
||48|108320:48|SwiftUICore|28.00 ms	 0,8%|0 s|DisplayList.ViewUpdater.render(rootView:from:time:version:maxVersion:environment:)|
||49|89960:49|SwiftUICore|24.00 ms	 0,7%|0 s|DisplayList.ViewUpdater.update(container:from:parentState:)|
||50|89960:50|SwiftUICore|22.00 ms	 0,6%|0 s|DisplayList.ViewUpdater.updateInheritedView(container:from:parentState:)|
||51|89960:51|SwiftUICore|19.00 ms	 0,5%|0 s|DisplayList.ViewUpdater.update(container:from:parentState:)|
||52|89960:52|SwiftUICore|19.00 ms	 0,5%|0 s|DisplayList.ViewUpdater.updateInheritedView(container:from:parentState:)|
||53|89960:53|SwiftUICore|19.00 ms	 0,5%|0 s|DisplayList.ViewUpdater.updateItemView(container:from:localState:)|
||54|89960:54|SwiftUICore|19.00 ms	 0,5%|1.00 ms|DisplayList.ViewUpdater.ViewCache.update(item:platform:state:tag:in:)|
||55|97440:55|SwiftUICore|15.00 ms	 0,4%|0 s|DisplayList.ViewUpdater.Platform.updateItemView(_:index:item:state:)|
||56|124640:56|SwiftUICore|8.00 ms	 0,2%|0 s|protocol witness for PlatformDrawable.update(content:required:) in conformance CGDrawingLayer|
||57|124640:57|libswiftCore.dylib|8.00 ms	 0,2%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||58|124640:58|libswiftCore.dylib|8.00 ms	 0,2%|0 s|_swift_release_dealloc|
||59|124640:59|SwiftUICore|8.00 ms	 0,2%|0 s|__swift_closure_destructor.21|
||60|124640:60|libswiftCore.dylib|8.00 ms	 0,2%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||61|124640:61|libswiftCore.dylib|7.00 ms	 0,2%|0 s|_swift_release_dealloc|
||62|124640:62|SwiftUICore|7.00 ms	 0,2%|0 s|ResolvedStyledText.StringDrawing.__deallocating_deinit|
||63|124640:63|SwiftUICore|7.00 ms	 0,2%|0 s|ResolvedStyledText.StringDrawing.deinit|
||64|124640:64|UIFoundation|6.00 ms	 0,2%|0 s|-[_NSCoreTypesetterLayoutCache dealloc]|
||65|124640:65|CoreFoundation|6.00 ms	 0,2%|0 s|_CFRelease|
||66|124640:66|CoreText|6.00 ms	 0,2%|0 s|TLine::~TLine()|
||67|124640:67|CoreFoundation|4.00 ms	 0,1%|1.00 ms|_CFRelease|
||56|97440:56|SwiftUICore|4.00 ms	 0,1%|0 s|DisplayList.ViewUpdater.Platform.updateState(_:item:size:state:)|
||57|97440:57|SwiftUICore|4.00 ms	 0,1%|0 s|DisplayList.ViewUpdater.Platform.updateGeometry(_:item:size:state:clipRectChanged:)|
||58|76160:58|QuartzCore|2.00 ms	 0,1%|0 s|-[CALayer setBounds:]|
||58|97440:58|SwiftUICore|2.00 ms	 0,1%|0 s|CoreViewSetGeometry|
||59|97440:59|QuartzCore|2.00 ms	 0,1%|0 s|-[CALayer setPosition:]|
||55|87120:55|SwiftUICore|2.00 ms	 0,1%|0 s|outlined init with copy of DisplayList.ViewUpdater.ViewInfo|
||49|108320:49|QuartzCore|3.00 ms	 0,1%|0 s|CA::Layer::set_bit(unsigned int, unsigned int, unsigned int, bool, void (CA::Layer::*)(CA::Transaction*))|
||50|108320:50|QuartzCore|2.00 ms	 0,1%|0 s|CA::Layer::begin_change(CA::Transaction*, unsigned int, objc_object*, objc_object*&)|
||51|108320:51|QuartzCore|2.00 ms	 0,1%|0 s|-[CALayer actionForKey:]|
||52|108320:52|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView(UIKitManual) actionForLayer:forKey:]|
||46|89800:46|SwiftUI|2.00 ms	 0,1%|0 s|_UIHostingView.as<A>(_:)|
||32|106240:32|SwiftUI|55.00 ms	 1,6%|0 s|UICollectionViewListCoordinatorBase.updateListContents(_:)|
||33|111680:33|SwiftUI|45.00 ms	 1,3%|0 s|ListCoreDataSource.visitContent<A>(atRow:visitor:)|
||34|89560:34|SwiftUI|34.00 ms	 1,0%|0 s|ListCoreDataSource.visitRowAt<A>(_:visitor:)|
||35|117480:35|SwiftUI|25.00 ms	 0,7%|0 s|Optional.map<A, B>(_:)|
||36|117480:36|SwiftUI|25.00 ms	 0,7%|0 s|partial apply for closure #1 in ListCoreDataSource.visitRowAt<A>(_:visitor:)|
||37|117480:37|SwiftUI|25.00 ms	 0,7%|0 s|partial apply for closure #1 in ListCoreDataSource.visitRowAt<A>(_:visitor:)|
||38|117480:38|SwiftUI|23.00 ms	 0,7%|0 s|closure #1 in UICollectionViewListCoordinatorBase.updateListContents(_:)|
||39|117480:39|SwiftUI|23.00 ms	 0,7%|0 s|ShadowListDataSource.configureCell(_:transaction:context:)|
||40|117480:40|SwiftUI|21.00 ms	 0,6%|0 s|CollectionViewListDataSource.configureCell(_:transaction:context:)|
||41|118040:41|SwiftUI|7.00 ms	 0,2%|0 s|specialized PlatformListCell<>.defaultConfigureContent(_:transaction:)|
||42|118040:42|SwiftUICore|6.00 ms	 0,2%|0 s|ViewGraphRootValueUpdater.invalidateProperties(_:mayDeferUpdate:)|
||43|118040:43|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in ViewGraphRootValueUpdater.invalidateProperties(_:mayDeferUpdate:)|
||44|118040:44|SwiftUI|3.00 ms	 0,1%|0 s|_UIHostingView.requestUpdate(after:)|
||45|118040:45|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4fab44c (UIKitCore +0x14b459f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||46|118040:46|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4fab704 (UIKitCore +0x14b47bb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||41|103480:41|SwiftUI|6.00 ms	 0,2%|0 s|specialized PlatformListViewBase<>.defaultConfigureBackground(_:traits:transaction:)|
||42|103480:42|SwiftUI|6.00 ms	 0,2%|0 s|specialized ListCollectionViewCellBase.backgroundHost.setter|
||43|103480:43|SwiftUI|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||44|103480:44|UIKitCore|3.00 ms	 0,1%|0 s|0x1c5415cb8 (UIKitCore +0x191eccf) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||45|103480:45|UIKitCore|2.00 ms	 0,1%|0 s|-[UICollectionViewCell backgroundConfiguration]|
||46|103480:46|UIKitCore|2.00 ms	 0,1%|0 s|-[_UISystemBackgroundView configuration]|
||47|103480:47|UIKitCore|2.00 ms	 0,1%|0 s|-[UIBackgroundConfiguration copyWithZone:]|
||44|80120:44|SwiftUI|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||45|80120:45|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||41|117480:41|SwiftUI|5.00 ms	 0,1%|0 s|ListCollectionViewCellBase.configureAccessories<A>(context:)|
||42|117480:42|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4ef6330 (UIKitCore +0x13ff407) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||35|89560:35|SwiftUI|9.00 ms	 0,3%|0 s|ShadowListDataSource.contextForItem(index:)|
||36|89560:36|SwiftUI|8.00 ms	 0,2%|0 s|CollectionViewListDataSource.contextForItem(index:)|
||37|89560:37|SwiftUI|8.00 ms	 0,2%|0 s|ListSectionInfo.visitRow<A>(index:visitor:)|
||38|89560:38|SwiftUI|8.00 ms	 0,2%|1.00 ms|ListSectionInfo.visitContent<A>(list:start:transform:visitor:)|
||39|85560:39|SwiftUICore|7.00 ms	 0,2%|0 s|_ViewList_SublistTransform.withTemporaryTransform<A>(do:)|
||40|85560:40|SwiftUI|7.00 ms	 0,2%|0 s|closure #1 in ListSectionInfo.visitContent<A>(list:start:transform:visitor:)|
||41|85560:41|SwiftUICore|7.00 ms	 0,2%|0 s|ViewList.applySublists(from:list:transform:to:)|
||42|85560:42|SwiftUICore|7.00 ms	 0,2%|0 s|ModifiedViewList.applyNodes(from:style:list:transform:to:)|
||43|85560:43|SwiftUICore|7.00 ms	 0,2%|0 s|ModifiedViewList.applyNodes(from:style:list:transform:to:)|
||44|85560:44|SwiftUICore|7.00 ms	 0,2%|0 s|ModifiedViewList.applyNodes(from:style:list:transform:to:)|
||45|85560:45|SwiftUICore|7.00 ms	 0,2%|0 s|ModifiedViewList.applyNodes(from:style:list:transform:to:)|
||46|85560:46|SwiftUICore|7.00 ms	 0,2%|0 s|protocol witness for ViewList.applyNodes(from:style:list:transform:to:) in conformance ForEachList<A, B, C>|
||47|85560:47|SwiftUICore|7.00 ms	 0,2%|0 s|specialized ForEachList.applyNodes(from:style:list:transform:to:)|
||48|85560:48|SwiftUICore|7.00 ms	 0,2%|0 s|ForEachState.forEachItem(from:style:do:)|
||49|85560:49|SwiftUICore|7.00 ms	 0,2%|0 s|closure #1 in ForEachState.applyNodes(from:style:list:transform:to:)|
||50|85560:50|SwiftUICore|6.00 ms	 0,2%|0 s|BaseViewList.applyNodes(from:style:list:transform:to:)|
||51|85560:51|SwiftUICore|5.00 ms	 0,1%|0 s|partial apply for closure #1 in ViewList.applySublists(from:style:list:transform:to:)|
||52|85560:52|SwiftUICore|5.00 ms	 0,1%|0 s|_ViewList_Node.applySublists(from:style:transform:to:)|
||53|85560:53|SwiftUI|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in ListSectionInfo.visitContent<A>(list:start:transform:visitor:)|
||54|85560:54|SwiftUI|4.00 ms	 0,1%|0 s|protocol witness for ViewListVisitor.visit(view:traits:) in conformance ListContentVisitor<A>|
||55|85560:55|SwiftUI|3.00 ms	 0,1%|0 s|ListContentVisitor.visit(view:traits:)|
||56|85560:56|SwiftUI|2.00 ms	 0,1%|0 s|_RowVisitationContext.init(index:view:traits:explicitSelectionValue:hasMultipleSelection:deleteControlVisibility:reorderControlVisibility:)|
||34|111680:34|SwiftUI|10.00 ms	 0,3%|0 s|ListDiffable.rowIndex(at:)|
||35|80400:35|SwiftUI|5.00 ms	 0,1%|0 s|ListDiffable.sectionIndex(atOffset:)|
||36|80400:36|SwiftUI|3.00 ms	 0,1%|0 s|ShadowListUpdateRecorder.sectionIDs.getter|
||37|80400:37|SwiftUI|3.00 ms	 0,1%|0 s|ShadowSectionCollection.init(_:)|
||38|80400:38|SwiftUICore|2.00 ms	 0,1%|0 s|ConcatenatedCollection.startIndex.getter|
||35|76880:35|SwiftUICore|3.00 ms	 0,1%|0 s|Collection.index(atOffset:)|
||36|76880:36|libswiftCore.dylib|3.00 ms	 0,1%|0 s|BidirectionalCollection.index(_:offsetBy:)|
||37|76880:37|SwiftUI|3.00 ms	 0,1%|0 s|protocol witness for Collection.formIndex(after:) in conformance ShadowRowCollection<A>|
||38|76880:38|SwiftUI|3.00 ms	 0,1%|0 s|ShadowRowCollection.index(after:)|
||39|76880:39|SwiftUI|2.00 ms	 0,1%|0 s|ShadowRowCollection.endIndex.getter|
||40|76880:40|SwiftUI|2.00 ms	 0,1%|0 s|ShadowListUpdateRecorder.finalIndex(_:)|
||35|111680:35|SwiftUI|2.00 ms	 0,1%|0 s|ShadowListUpdateRecorder.rowIDs(forSectionAt:)|
||36|111680:36|SwiftUICore|2.00 ms	 0,1%|2.00 ms|<deduplicated_symbol>|
||33|106240:33|SwiftUI|5.00 ms	 0,1%|0 s|UICollectionViewListCoordinatorBase.mirrorSelection(collectionView:indexPath:)|
||34|106240:34|UIKitCore|2.00 ms	 0,1%|0 s|-[UICollectionView cellForItemAtIndexPath:]|
||18|75160:18|SwiftUICore|183.00 ms	 5,2%|0 s|<deduplicated_symbol>|
||19|75160:19|SwiftUI|183.00 ms	 5,2%|0 s|closure #1 in closure #1 in _UIHostingView.beginTransaction()|
||20|75160:20|SwiftUICore|183.00 ms	 5,2%|0 s|ViewGraphRootValueUpdater.updateGraph<A>(body:)|
||21|75160:21|SwiftUICore|183.00 ms	 5,2%|0 s|ViewGraphRootValueUpdater._updateViewGraph<A>(body:)|
||22|75160:22|SwiftUICore|183.00 ms	 5,2%|0 s|<deduplicated_symbol>|
||23|75160:23|SwiftUI|183.00 ms	 5,2%|0 s|<deduplicated_symbol>|
||24|75160:24|SwiftUICore|183.00 ms	 5,2%|0 s|GraphHost.flushTransactions()|
||25|110120:25|AttributeGraph|155.00 ms	 4,4%|0 s|AG::Subgraph::update(unsigned int)|
||26|106680:26|AttributeGraph|152.00 ms	 4,3%|1.00 ms|AG::Graph::UpdateStack::update()|
||27|115960:27|SwiftUICore|57.00 ms	 1,6%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||28|115960:28|SwiftUICore|57.00 ms	 1,6%|0 s|ResolvedTextFilter.updateValue()|
||29|101880:29|SwiftUICore|55.00 ms	 1,6%|0 s|ResolvedTextHelper.resolve(_:with:sizeFitting:)|
||30|97600:30|SwiftUICore|46.00 ms	 1,3%|0 s|Text.resolveAttributedStringAndProperties(in:includeDefaultAttributes:options:idiom:subrangeStyles:stableDate:)|
||31|94520:31|SwiftUICore|40.00 ms	 1,1%|0 s|LocalizedTextStorage.resolve<A>(into:in:with:stableDate:)|
||32|94520:32|SwiftUICore|40.00 ms	 1,1%|0 s|LocalizedStringKey.resolve<A>(into:in:options:table:bundle:stableDate:)|
||33|90480:33|SwiftUICore|18.00 ms	 0,5%|0 s|specialized LocalizedStringKey.resolveArguments<A>(from:into:in:options:isUniqueSizeVariant:stableDate:)|
||34|90480:34|SwiftUICore|18.00 ms	 0,5%|0 s|Text.Resolved.append(_:in:with:isUniqueSizeVariant:)|
||35|90480:35|Foundation|18.00 ms	 0,5%|0 s|-[NSAttributedString enumerateAttributesInRange:options:usingBlock:]|
||36|90480:36|SwiftUICore|18.00 ms	 0,5%|0 s|thunk for @escaping @callee_guaranteed (@guaranteed [NSAttributedStringKey : Any], @unowned _NSRange, @unowned UnsafeMutablePointer<ObjCBool>) -> ()|
||37|90480:37|SwiftUICore|17.00 ms	 0,5%|0 s|<deduplicated_symbol>|
||38|90480:38|SwiftUICore|17.00 ms	 0,5%|0 s|partial apply for closure #1 in Text.Resolved.append(_:in:with:isUniqueSizeVariant:)|
||39|90480:39|SwiftUICore|16.00 ms	 0,5%|0 s|closure #1 in Text.Resolved.append(_:in:with:isUniqueSizeVariant:)|
||40|108160:40|SwiftUICore|10.00 ms	 0,3%|0 s|Text.Style.nsAttributes(content:environment:includeDefaultAttributes:with:properties:)|
||41|108160:41|SwiftUICore|4.00 ms	 0,1%|0 s|Text.ResolvedProperties.Paragraph.style(environment:alignment:writingDirection:lineHeight:)|
||42|108160:42|SwiftUICore|2.00 ms	 0,1%|0 s|ParagraphStyleResolutionContext.init(_:)|
||43|108160:43|SwiftUICore|2.00 ms	 0,1%|0 s|specialized EnvironmentValues.subscript.getter|
||44|108160:44|UIKitCore|2.00 ms	 0,1%|0 s|0x1c515369c (UIKitCore +0x165c743) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||45|108160:45|SwiftUICore|2.00 ms	 0,1%|0 s|EnvironmentValues.getValue<A>(for:)|
||46|108160:46|SwiftUICore|2.00 ms	 0,1%|0 s|PropertyList.Tracker.valueWithSecondaryLookup<A>(_:secondaryLookupHandler:)|
||47|108160:47|SwiftUICore|2.00 ms	 0,1%|0 s|TrackerData.valueWithSecondaryLookup<A>(in:secondaryLookupHandler:)|
||48|108160:48|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in PropertyList.valueAndIDWithSecondaryLookup<A>(for:)|
||41|79320:41|SwiftUICore|3.00 ms	 0,1%|0 s|TypesettingLanguage.resolve(with:locale:)|
||42|79320:42|Foundation|3.00 ms	 0,1%|0 s|Locale.Language.minimalIdentifier.getter|
||43|79320:43|libicucore.A.dylib|2.00 ms	 0,1%|0 s|uloc_addLikelySubtags|
||44|79320:44|libicucore.A.dylib|2.00 ms	 0,1%|0 s|ulocimp_addLikelySubtags(char const*, icu::ByteSink&, UErrorCode&)|
||40|90480:40|SwiftUICore|2.00 ms	 0,1%|0 s|Dictionary<>.transferAttributedStringStyles(to:)|
||40|103840:40|SwiftUICore|2.00 ms	 0,1%|0 s|Text.Resolved.append(_:with:in:)|
||41|103840:41|Foundation|2.00 ms	 0,1%|0 s|-[NSConcreteMutableAttributedString initWithString:attributes:]|
||33|124560:33|Foundation|16.00 ms	 0,5%|0 s|-[NSAttributedString(NSAttributedStringFormattingSPI) __initWithFormat:attributeOptions:formattingOptions:locale:context:arguments:]|
||34|111280:34|CoreFoundation|11.00 ms	 0,3%|0 s|_CFStringCreateWithFormatAndArgumentsReturningMetadata|
||35|111280:35|CoreFoundation|11.00 ms	 0,3%|0 s|__CFStringAppendFormatCore|
||36|111280:36|CoreFoundation|10.00 ms	 0,3%|0 s|__CFStringFormatLocalizedNumber|
||37|74760:37|CoreFoundation|4.00 ms	 0,1%|0 s|CFNumberFormatterCreateCopyWithICUFormat|
||38|74760:38|libicucore.A.dylib|4.00 ms	 0,1%|0 s|unum_clone|
||39|74760:39|libicucore.A.dylib|4.00 ms	 0,1%|0 s|icu::DecimalFormat::clone() const|
||40|74760:40|libicucore.A.dylib|4.00 ms	 0,1%|0 s|icu::DecimalFormat::DecimalFormat(icu::DecimalFormat const&)|
||41|74760:41|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::DecimalFormat::touch(UErrorCode&)|
||42|74760:42|libicucore.A.dylib|2.00 ms	 0,1%|0 s|0x1d1573ea4 (libicucore.A.dylib +0x189f7b) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||43|74760:43|libicucore.A.dylib|2.00 ms	 0,1%|1.00 ms|0x1d15734d4 (libicucore.A.dylib +0x18968b) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||37|111280:37|CoreFoundation|3.00 ms	 0,1%|0 s|_CFRelease|
||38|111280:38|CoreFoundation|3.00 ms	 0,1%|0 s|__CFNumberFormatterDeallocate|
||39|111280:39|libicucore.A.dylib|3.00 ms	 0,1%|0 s|icu::DecimalFormat::~DecimalFormat()|
||40|111280:40|libicucore.A.dylib|3.00 ms	 0,1%|0 s|icu::DecimalFormat::~DecimalFormat()|
||41|111280:41|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::number::LocalizedNumberFormatter::~LocalizedNumberFormatter()|
||42|111280:42|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::number::impl::SymbolsWrapper::~SymbolsWrapper()|
||43|111280:43|libsystem_malloc.dylib|2.00 ms	 0,1%|0 s|__xzm_xzone_free_to_freelist_chunk|
||44|111280:44|libsystem_malloc.dylib|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||45|111280:45|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|madvise [disassembly]|
||37|122040:37|CoreFoundation|3.00 ms	 0,1%|0 s|CFNumberFormatterCreateStringWithValue|
||38|122040:38|CoreFoundation|2.00 ms	 0,1%|1.00 ms|_CFBigNumToCString|
||34|124560:34|Foundation|3.00 ms	 0,1%|0 s|-[NSConcreteMutableAttributedString initWithString:]|
||35|124560:35|libobjcMsgSend.dylib|2.00 ms	 0,1%|2.00 ms|objc_msgSend|
||33|96120:33|Foundation|2.00 ms	 0,1%|0 s|Locale._bridgeToObjectiveC()|
||34|96120:34|Foundation|2.00 ms	 0,1%|0 s|protocol witness for _LocaleProtocol.bridgeToNSLocale() in conformance _LocaleICU|
||35|96120:35|Foundation|2.00 ms	 0,1%|0 s|LocaleCache.State.fixedNSLocale(_:)|
||36|96120:36|Foundation|2.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||37|96120:37|Foundation|2.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:hashValue:)|
||33|94520:33|SwiftUICore|2.00 ms	 0,1%|0 s|specialized LocalizedStringKey.getArgumentsForInflection(for:in:idiom:with:including:)|
||34|94520:34|SwiftUICore|2.00 ms	 0,1%|1.00 ms|LocalizedStringKey.FormatArgument.resolve(in:idiom:)|
||31|97600:31|SwiftUICore|4.00 ms	 0,1%|0 s|specialized EnvironmentValues.subscript.getter|
||32|97600:32|UIKitCore|4.00 ms	 0,1%|0 s|0x1c515369c (UIKitCore +0x165c743) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||33|97600:33|SwiftUICore|4.00 ms	 0,1%|0 s|EnvironmentValues.getValue<A>(for:)|
||34|97600:34|SwiftUICore|4.00 ms	 0,1%|0 s|PropertyList.Tracker.valueWithSecondaryLookup<A>(_:secondaryLookupHandler:)|
||35|97600:35|SwiftUICore|4.00 ms	 0,1%|0 s|TrackerData.valueWithSecondaryLookup<A>(in:secondaryLookupHandler:)|
||36|97600:36|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in PropertyList.valueAndIDWithSecondaryLookup<A>(for:)|
||37|97600:37|SwiftUICore|4.00 ms	 0,1%|0 s|findValueWithSecondaryLookup<A>(_:secondaryLookupHandler:filter:secondaryFilter:)|
||38|97600:38|SwiftUICore|4.00 ms	 0,1%|0 s|static EnvironmentPropertyKeyLookup.lookup(in:)|
||39|97600:39|UIKitCore|4.00 ms	 0,1%|1.00 ms|0x1c51539a8 (UIKitCore +0x165cb33) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||30|93920:30|SwiftUICore|5.00 ms	 0,1%|0 s|specialized EnvironmentValues.subscript.getter|
||31|93920:31|SwiftUICore|5.00 ms	 0,1%|0 s|specialized TrackerData.derivedValue<A>(in:for:)|
||32|93920:32|SwiftUICore|4.00 ms	 0,1%|0 s|specialized static DerivedEnvironmentPropertyKey.value(in:tracker:)|
||33|93920:33|SwiftUICore|3.00 ms	 0,1%|0 s|TextLayoutProperties.init(from:)|
||30|101880:30|SwiftUICore|3.00 ms	 0,1%|0 s|TrackerData.reset()|
||31|101880:31|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|_NativeDictionary.removeAll(isUnique:)|
||29|115960:29|SwiftUICore|2.00 ms	 0,1%|0 s|LocalizedTextStorage.isEqual(to:)|
||27|97840:27|SwiftUI|33.00 ms	 0,9%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||28|97840:28|SwiftUI|31.00 ms	 0,9%|0 s|UpdateCollectionViewListCoordinator.updateValue()|
||29|97840:29|SwiftUI|21.00 ms	 0,6%|0 s|UICollectionViewListCoordinator.update(_:to:transaction:performDiff:)|
||30|97840:30|SwiftUI|20.00 ms	 0,6%|0 s|UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
||31|97840:31|SwiftUI|17.00 ms	 0,5%|0 s|ListCoreBatchUpdates.formUpdates<A>(from:to:)|
||32|97840:32|SwiftUI|15.00 ms	 0,4%|0 s|ListBatchUpdates.formUpdates<A>(from:to:)|
||33|73320:33|SwiftUI|11.00 ms	 0,3%|1.00 ms|ListBatchUpdates.computeRemovesAndInserts<A>(from:to:)|
||34|73960:34|SwiftUI|5.00 ms	 0,1%|0 s|specialized ListBatchUpdates.computeRowRemovesAndInserts<A>(from:sourceSection:to:targetSection:)|
||35|73960:35|SwiftUICore|5.00 ms	 0,1%|0 s|changedInsertsRemovesAndMoves(from:to:)|
||36|73960:36|SwiftUICore|5.00 ms	 0,1%|0 s|specialized HeterogeneousIndexLookupTable.init(_:)|
||37|73960:37|SwiftUICore|4.00 ms	 0,1%|1.00 ms|specialized Dictionary.compactMapValues<A>(_:)|
||38|91920:38|SwiftUICore|2.00 ms	 0,1%|0 s|static HomogeneousCollection.makeHomogenousIndexLookupTable(from:)|
||39|91920:39|CollectionsInternal|2.00 ms	 0,1%|0 s|0x1d130019c (CollectionsInternal +0x32333) <9A218349-0239-3883-A549-63D0B67F3855>|
||40|91920:40|CollectionsInternal|2.00 ms	 0,1%|0 s|0x1d136d400 (CollectionsInternal +0x9f6eb) <9A218349-0239-3883-A549-63D0B67F3855>|
||34|80880:34|SwiftUICore|3.00 ms	 0,1%|0 s|CollectionChanges.formChanges<A, B>(from:to:)|
||35|80880:35|SwiftUICore|3.00 ms	 0,1%|0 s|CollectionChanges.changedOffsets<A, B>(from:to:limit:)|
||36|80880:36|SwiftUICore|3.00 ms	 0,1%|0 s|Collection.withContiguousStorage<A>(_:)|
||37|80880:37|libswiftCore.dylib|2.00 ms	 0,1%|0 s|Array.init<A>(_:)|
||38|80880:38|libswiftCore.dylib|2.00 ms	 0,1%|0 s|Collection._copyToContiguousArray()|
||39|80880:39|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_copyCollectionToContiguousArray<A>(_:)|
||40|80880:40|libswiftCore.dylib|2.00 ms	 0,1%|0 s|Sequence._copySequenceContents(initializing:)|
||41|80880:41|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for Sequence.makeIterator() in conformance CountingIndexCollection<A>|
||33|97840:33|libswiftCore.dylib|3.00 ms	 0,1%|0 s|Array.removeAll(keepingCapacity:)|
||32|83000:32|SwiftUI|2.00 ms	 0,1%|0 s|ListCoreBatchUpdates.formResult<A>(_:)|
||29|100480:29|SwiftUICore|5.00 ms	 0,1%|0 s|specialized static SectionAccumulator.processUnsectionedContent(list:contentSubgraph:accumulationStrategy:)|
||30|100480:30|SwiftUICore|4.00 ms	 0,1%|0 s|static SectionAccumulator.Item.implicitSentinel(_:contentSubgraph:accumulationStrategy:)|
||31|100480:31|SwiftUICore|4.00 ms	 0,1%|0 s|HeterogeneousViewIDs.init(_:)|
||32|86720:32|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||33|86720:33|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||34|86720:34|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||35|86720:35|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||36|86720:36|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for ViewList.appendViewIDs(into:) in conformance ForEachList<A, B, C>|
||37|86720:37|SwiftUICore|2.00 ms	 0,1%|0 s|ForEachList.appendViewIDs(into:)|
||38|86720:38|SwiftUICore|2.00 ms	 0,1%|0 s|ForEachState.appendViewIDs<A>(into:viewList:)|
||39|86720:39|SwiftUICore|2.00 ms	 0,1%|0 s|ForEachState.appendViewIDsForSingleChildView(into:explicitIDKeyPath:)|
||32|100480:32|SwiftUICore|2.00 ms	 0,1%|0 s|specialized append #1 <A>(buffer:) in HeterogeneousViewIDsAccumulator.finalize()|
||27|99880:27|SwiftUICore|28.00 ms	 0,8%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||28|108480:28|SwiftUICore|15.00 ms	 0,4%|0 s|StaticBody.updateValue()|
||29|108480:29|SwiftUICore|13.00 ms	 0,4%|0 s|closure #1 in StaticBody.updateValue()|
||30|108480:30|SwiftUICore|12.00 ms	 0,3%|0 s|ViewBodyAccessor.updateBody(of:changed:)|
||31|108480:31|SwiftUICore|11.00 ms	 0,3%|0 s|closure #1 in ViewBodyAccessor.updateBody(of:changed:)|
||32|108480:32|HitchyCart|5.00 ms	 0,1%|0 s|protocol witness for View.body.getter in conformance CartScreen|
||33|108480:33|HitchyCart|5.00 ms	 0,1%|0 s|CartScreen.body.getter [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:224)|
||34|108480:34|SwiftUI|5.00 ms	 0,1%|0 s|NavigationStack.init<>(root:)|
||35|108480:35|HitchyCart|5.00 ms	 0,1%|0 s|closure #1 in CartScreen.body.getter (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:225)|
||36|108480:36|HitchyCart|5.00 ms	 0,1%|0 s|specialized VStack.init(alignment:spacing:content:) [inlined]|
||37|108480:37|HitchyCart|5.00 ms	 0,1%|0 s|specialized _VariadicView.Tree.init(_:content:) [inlined]|
||38|108480:38|HitchyCart|5.00 ms	 0,1%|0 s|specialized closure #1 in VStack.init(alignment:spacing:content:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/<stdin>:0)|
||39|108480:39|HitchyCart|5.00 ms	 0,1%|0 s|closure #1 in closure #1 in CartScreen.body.getter (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:228)|
||40|108480:40|HitchyCart|4.00 ms	 0,1%|0 s|specialized List<>.init<A, B>(_:rowContent:) [inlined]|
||41|108480:41|SwiftUI|4.00 ms	 0,1%|0 s|List<>.init(content:)|
||42|108480:42|HitchyCart|4.00 ms	 0,1%|0 s|specialized closure #1 in List<>.init<A, B>(_:rowContent:)|
||43|108480:43|HitchyCart|4.00 ms	 0,1%|0 s|specialized closure #1 in List<>.init<A, B>(_:rowContent:) [inlined]|
||44|108480:44|HitchyCart|4.00 ms	 0,1%|0 s|specialized ForEach<>.init(_:content:) [inlined]|
||45|108480:45|SwiftUICore|4.00 ms	 0,1%|0 s|static ForEach<>.create(_:content:)|
||46|108480:46|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_swift_getKeyPath(pattern:arguments:)|
||47|108480:47|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_getKeyPathClassAndInstanceSizeFromPattern(_:_:)|
||48|108480:48|libswiftCore.dylib|3.00 ms	 0,1%|0 s|specialized _walkKeyPathPattern<A>(_:walker:)|
||49|108480:49|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_resolveKeyPathGenericArgReference(_:genericEnvironment:arguments:)|
||50|108480:50|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_getTypeByMangledNameInEnvironment|
||51|108480:51|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_getTypeByMangledName|
||52|108480:52|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_getTypeByMangledNameImpl(swift::MetadataRequest, __swift::__runtime::llvm::StringRef, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||53|108480:53|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift::Demangle::__runtime::Demangler::demangleType(__swift::__runtime::llvm::StringRef, std::__1::function<swift::Demangle::__runtime::Node* (swift::Demangle::__runtime::SymbolicReferenceKind, swift::Demangle::__runtime::Directness, int, void const*)>)|
||32|94200:32|SwiftUI|3.00 ms	 0,1%|0 s|NavigationStackStyledCore.NavigationStackRepresentableRoot.body.getter|
||29|102280:29|SwiftUICore|2.00 ms	 0,1%|0 s|ObservationCenter.invalidate(_:with:onChangeIn:)|
||28|95160:28|SwiftUICore|10.00 ms	 0,3%|0 s|DynamicBody.updateValue()|
||29|95160:29|SwiftUICore|10.00 ms	 0,3%|1.00 ms|closure #1 in DynamicBody.updateValue()|
||30|74480:30|SwiftUICore|7.00 ms	 0,2%|0 s|ViewBodyAccessor.updateBody(of:changed:)|
||31|74480:31|SwiftUICore|7.00 ms	 0,2%|0 s|closure #1 in ViewBodyAccessor.updateBody(of:changed:)|
||32|74480:32|SwiftUI|7.00 ms	 0,2%|1.00 ms|List.body.getter|
||33|76400:33|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_getOpaqueTypeMetadataImpl(swift::MetadataRequest, void const* const*, swift::TargetOpaqueTypeDescriptor<swift::InProcess> const*, unsigned int)|
||34|76400:34|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_getTypeByMangledName|
||35|76400:35|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_getTypeByMangledNameImpl(swift::MetadataRequest, __swift::__runtime::llvm::StringRef, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||36|76400:36|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_getTypeByMangledNode|
||37|76400:37|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_getTypeByMangledNodeImpl(swift::MetadataRequest, swift::Demangle::__runtime::Demangler&, swift::Demangle::__runtime::Node*, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||38|76400:38|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::Demangle::__runtime::TypeDecoder<(anonymous namespace)::DecodedMetadataBuilder>::decodeMangledType(swift::Demangle::__runtime::Node*, unsigned int, bool, bool)|
||39|76400:39|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::Demangle::__runtime::TypeDecoder<(anonymous namespace)::DecodedMetadataBuilder>::decodeGenericArgs(swift::Demangle::__runtime::Node*, unsigned int, __swift::__runtime::llvm::SmallVectorImpl<swift::MetadataPackOrValue>&)|
||40|76400:40|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::Demangle::__runtime::TypeDecoder<(anonymous namespace)::DecodedMetadataBuilder>::decodeMangledType(swift::Demangle::__runtime::Node*, unsigned int, bool, bool)|
||41|76400:41|libswiftCore.dylib|2.00 ms	 0,1%|0 s|(anonymous namespace)::DecodedMetadataBuilder::createBoundGenericType(swift::TargetContextDescriptor<swift::InProcess> const*, __swift::__runtime::llvm::ArrayRef<swift::MetadataPackOrValue>, swift::MetadataPackOrValue) const|
||30|114720:30|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in closure #1 in DynamicBody.updateValue()|
||31|114720:31|SwiftUICore|2.00 ms	 0,1%|0 s|_DynamicPropertyBuffer.update(container:phase:)|
||32|114720:32|SwiftUICore|2.00 ms	 0,1%|0 s|static EnumVTable.update(elt:property:phase:)|
||33|114720:33|AttributeGraph|2.00 ms	 0,1%|0 s|AGTypeApplyMutableEnumData|
||34|114720:34|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in static EnumVTable.update(elt:property:phase:)|
||35|114720:35|SwiftUICore|2.00 ms	 0,1%|0 s|_DynamicPropertyBuffer.update(container:phase:)|
||36|114720:36|SwiftUICore|2.00 ms	 0,1%|0 s|static BoxVTable.update(elt:property:phase:)|
||37|114720:37|SwiftUICore|2.00 ms	 0,1%|0 s|StatePropertyBox.update(property:phase:)|
||38|114720:38|SwiftUICore|2.00 ms	 0,1%|0 s|StoredLocationBase.updateValue(whileReading:)|
||28|99880:28|SwiftUI|3.00 ms	 0,1%|0 s|NavigationStackStyledCore.Child.updateValue()|
||29|99880:29|SwiftUI|2.00 ms	 0,1%|0 s|$defer #1 <A>() in NavigationStackStyledCore.Child.updateValue()|
||27|100800:27|SwiftUICore|14.00 ms	 0,4%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||28|77360:28|SwiftUICore|5.00 ms	 0,1%|0 s|protocol witness for Rule.value.getter in conformance ForEachState<A, B, C>.Info.Init|
||29|77360:29|SwiftUICore|5.00 ms	 0,1%|0 s|ForEachState.Info.Init.value.getter|
||30|77360:30|SwiftUICore|5.00 ms	 0,1%|0 s|ForEachState.update(view:flags:)|
||31|77360:31|SwiftUICore|2.00 ms	 0,1%|0 s|assignWithTake for ForEachState.LazyEdits|
||32|77360:32|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||33|77360:33|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||28|113720:28|SwiftUICore|5.00 ms	 0,1%|0 s|TextChildQuery.value.getter|
||29|113720:29|SwiftUICore|5.00 ms	 0,1%|0 s|AccessibilityStyledTextContentView.body.getter|
||30|113720:30|SwiftUI|5.00 ms	 0,1%|0 s|protocol witness for static TextAccessibilityProvider.makeView(content:text:resolved:) in conformance SwiftUITextAccessibilityProvider|
||31|113720:31|SwiftUI|4.00 ms	 0,1%|0 s|specialized AccessibilityStaticTextModifier.body(content:)|
||32|113720:32|SwiftUI|3.00 ms	 0,1%|0 s|specialized ModifiedContent<>.accessibilityAddTraits(_:)|
||33|113720:33|SwiftUI|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||34|113720:34|SwiftUI|2.00 ms	 0,1%|2.00 ms|<deduplicated_symbol>|
||28|81760:28|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||28|100800:28|SwiftUI|2.00 ms	 0,1%|0 s|NavigationStackReader.AppliedBody.value.getter|
||29|100800:29|SwiftUI|2.00 ms	 0,1%|0 s|View.processNavigationDestinations<A>(authority:processor:)|
||27|77920:27|SwiftUICore|11.00 ms	 0,3%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||28|77920:28|SwiftUICore|10.00 ms	 0,3%|0 s|RootGeometry.value.getter|
||29|77920:29|SwiftUICore|10.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||30|77920:30|SwiftUICore|10.00 ms	 0,3%|0 s|0x1c73779b4 (SwiftUICore +0x6649bf) <4A10E251-95CD-3049-8179-FD55272D2F95>|
||31|77920:31|SwiftUICore|9.00 ms	 0,3%|0 s|UnaryLayoutEngine.sizeThatFits(_:)|
||32|77920:32|SwiftUICore|9.00 ms	 0,3%|0 s|protocol witness for UnaryLayout.sizeThatFits(in:context:child:) in conformance _FlexFrameLayout|
||33|77920:33|SwiftUICore|9.00 ms	 0,3%|0 s|_FlexFrameLayout.sizeThatFits(in:context:child:)|
||34|77920:34|SwiftUICore|9.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||35|77920:35|SwiftUICore|9.00 ms	 0,3%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||36|77920:36|SwiftUICore|9.00 ms	 0,3%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||37|77920:37|SwiftUICore|9.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||38|77920:38|SwiftUICore|9.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||39|77920:39|SwiftUICore|9.00 ms	 0,3%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||40|77920:40|SwiftUICore|9.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||41|77920:41|SwiftUICore|9.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.resize(_:proposal:proxy:)|
||42|77920:42|SwiftUICore|9.00 ms	 0,3%|0 s|LayoutProxy.dimensions(in:)|
||43|77920:43|SwiftUICore|9.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||44|77920:44|SwiftUICore|9.00 ms	 0,3%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||45|77920:45|SwiftUICore|9.00 ms	 0,3%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||46|77920:46|SwiftUICore|9.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||47|77920:47|SwiftUICore|9.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||48|77920:48|SwiftUICore|9.00 ms	 0,3%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||49|77920:49|SwiftUICore|9.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||50|77920:50|SwiftUICore|9.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.prioritize(_:proposedSize:)|
||51|77920:51|SwiftUICore|9.00 ms	 0,3%|0 s|LayoutEngineBox.lengthThatFits(_:in:)|
||52|77920:52|SwiftUICore|9.00 ms	 0,3%|0 s|LayoutEngine.lengthThatFits(_:in:)|
||53|77920:53|SwiftUICore|9.00 ms	 0,3%|0 s|0x1c73779b4 (SwiftUICore +0x6649bf) <4A10E251-95CD-3049-8179-FD55272D2F95>|
||54|77920:54|SwiftUICore|9.00 ms	 0,3%|0 s|UnaryLayoutEngine.sizeThatFits(_:)|
||55|77920:55|SwiftUICore|9.00 ms	 0,3%|0 s|protocol witness for UnaryLayout.sizeThatFits(in:context:child:) in conformance _PaddingLayout|
||56|77920:56|SwiftUICore|9.00 ms	 0,3%|0 s|_PaddingLayout.sizeThatFits(in:context:child:)|
||57|77920:57|SwiftUICore|9.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||58|77920:58|SwiftUICore|9.00 ms	 0,3%|0 s|StyledTextLayoutEngine.sizeThatFits(_:)|
||59|77920:59|SwiftUICore|9.00 ms	 0,3%|0 s|ResolvedStyledText.StringDrawing.sizeThatFits(_:)|
||60|77920:60|SwiftUICore|9.00 ms	 0,3%|0 s|NSAttributedString.MetricsCache.metrics(requestedSize:layoutMargins:wantsNumberOfLineFragments:context:)|
||61|77920:61|UIFoundation|9.00 ms	 0,3%|0 s|-[NSAttributedString(NSExtendedStringDrawing) boundingRectWithSize:options:context:]|
||62|77920:62|UIFoundation|7.00 ms	 0,2%|0 s|__NSStringDrawingEngine|
||63|77920:63|UIFoundation|6.00 ms	 0,2%|0 s|-[NSCoreTypesetter _stringDrawingCoreTextEngineWithOriginalString:rect:padding:graphicsContext:forceClipping:attributes:stringDrawingOptions:drawingContext:stringDrawingInterface:]|
||64|77920:64|UIFoundation|5.00 ms	 0,1%|0 s|__NSCoreTypesetterCreateBaseLineFromAttributedString|
||65|77920:65|CoreText|5.00 ms	 0,1%|0 s|CTLineCreateWithAttributedString|
||66|77920:66|CoreText|4.00 ms	 0,1%|0 s|TTypesetterAttrString::TTypesetterAttrString(__CFAttributedString const*, __CFDictionary const*, bool)|
||67|77920:67|CoreText|4.00 ms	 0,1%|0 s|TTypesetterAttrString::Initialize(__CFAttributedString const*, bool)|
||26|110120:26|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::call_update()|
||27|110120:27|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::Context::call_update()|
||28|110120:28|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in GraphHost.init(updateGroup:data:)|
||29|110120:29|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.updateGraph<A>(body:)|
||30|110120:30|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater._updateViewGraph<A>(body:)|
||31|110120:31|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.updateGraph()|
||32|110120:32|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ViewGraphRootValueUpdater.updateGraph()|
||33|110120:33|SwiftUI|3.00 ms	 0,1%|0 s|_UIHostingView.updateRootView()|
||34|110120:34|SwiftUICore|2.00 ms	 0,1%|0 s|ViewGraph.setRootView<A>(_:)|
||35|110120:35|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::value_set(AG::data::ptr<AG::Node>, AGSwiftMetadata const*, void const*)|
||36|110120:36|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::value_set_internal(AG::data::ptr<AG::Node>, AG::Node&, void const*, AGSwiftMetadata const*)|
||37|110120:37|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||38|110120:38|SwiftUICore|2.00 ms	 0,1%|1.00 ms|assignWithCopy for _ViewList_View|
||25|104200:25|SwiftUICore|23.00 ms	 0,7%|0 s|ObservationGraphMutation.apply()|
||26|104200:26|AttributeGraph|21.00 ms	 0,6%|3.00 ms|AG::Graph::propagate_dirty(AG::AttributeID)|
||27|122400:27|AttributeGraph|18.00 ms	 0,5%|0 s|AG::Graph::Context::call_invalidation(AG::AttributeID)|
||28|122400:28|SwiftUICore|18.00 ms	 0,5%|0 s|closure #2 in GraphHost.init(updateGroup:data:)|
||29|89000:29|SwiftUICore|16.00 ms	 0,5%|0 s|GraphHost.graphInvalidation(from:)|
||30|125640:30|SwiftUICore|13.00 ms	 0,4%|0 s|ViewGraphRootValueUpdater.graphDidChange()|
||31|120480:31|SwiftUI|8.00 ms	 0,2%|0 s|_UIHostingView.requestUpdate(after:)|
||32|120480:32|UIKitCore|5.00 ms	 0,1%|0 s|0x1c4fab44c (UIKitCore +0x14b459f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||33|120480:33|UIKitCore|4.00 ms	 0,1%|0 s|0x1c4fab704 (UIKitCore +0x14b47bb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||34|120480:34|UIKitCore|4.00 ms	 0,1%|0 s|0x1c4fb0f20 (UIKitCore +0x14b9f57) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||35|120480:35|libobjc.A.dylib|4.00 ms	 0,1%|2.00 ms|objc_retainAutoreleaseReturnValue|
||31|125640:31|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.isRendering.getter|
||32|125640:32|SwiftUI|2.00 ms	 0,1%|0 s|_UIHostingView.as<A>(_:)|
||31|103560:31|SwiftUI|2.00 ms	 0,1%|0 s|_UIHostingView.as<A>(_:)|
||30|89000:30|SwiftUICore|2.00 ms	 0,1%|0 s|ViewGraph.graphDelegate.getter|
||29|122400:29|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_weakLoadStrong|
||25|75160:25|SwiftUICore|2.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.graphDidChange()|
||26|75160:26|SwiftUI|2.00 ms	 0,1%|0 s|_UIHostingView.requestUpdate(after:)|
||27|75160:27|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4fab44c (UIKitCore +0x14b459f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||17|107480:17|libobjc.A.dylib|6.00 ms	 0,2%|0 s|objc_autoreleasePoolPop|
||18|107480:18|libobjc.A.dylib|6.00 ms	 0,2%|0 s|AutoreleasePoolPage::releaseUntil(objc_object**)|
||19|107480:19|libsystem_malloc.dylib|5.00 ms	 0,1%|0 s|__xzm_xzone_free_to_freelist_chunk|
||20|107480:20|libsystem_malloc.dylib|5.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||21|107480:21|libsystem_kernel.dylib|5.00 ms	 0,1%|5.00 ms|madvise [disassembly]|
||14|77320:14|CoreFoundation|214.00 ms	 6,1%|0 s|__CFRunLoopDoSource1|
||15|77320:15|CoreFoundation|213.00 ms	 6,0%|0 s|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE1_PERFORM_FUNCTION__|
||16|77320:16|CoreFoundation|213.00 ms	 6,0%|0 s|__CFMachPortPerform|
||17|77320:17|UpdateCycle|212.00 ms	 6,0%|0 s|UC::DriverCore::continueProcessing()|
||18|77320:18|UIKitCore|212.00 ms	 6,0%|0 s|schedulerStepScheduledMainSectionContinue|
||19|77320:19|UIKitCore|210.00 ms	 5,9%|0 s|_UIUpdateSequenceRunNext|
||20|77320:20|UIKitCore|209.00 ms	 5,9%|0 s|__setupUpdateSequence_block_invoke_2|
||21|77320:21|UIKitCore|209.00 ms	 5,9%|0 s|_UIApplicationFlushCATransaction|
||22|77320:22|QuartzCore|209.00 ms	 5,9%|0 s|CA::Transaction::flush_as_runloop_observer(bool)|
||23|77320:23|QuartzCore|209.00 ms	 5,9%|0 s|CA::Transaction::flush()|
||24|77320:24|QuartzCore|209.00 ms	 5,9%|0 s|CA::Transaction::commit()|
||25|77320:25|QuartzCore|209.00 ms	 5,9%|0 s|CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||26|81200:26|QuartzCore|200.00 ms	 5,7%|0 s|CA::Layer::layout_and_display_if_needed(CA::Transaction*)|
||27|102920:27|QuartzCore|150.00 ms	 4,2%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||28|102920:28|QuartzCore|149.00 ms	 4,2%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||29|102920:29|QuartzCore|148.00 ms	 4,2%|0 s|-[CALayer layoutSublayers]|
||30|102920:30|UIKitCore|147.00 ms	 4,2%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||31|57360:31|UIKitCore|116.00 ms	 3,3%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||32|57360:32|UIKitCore|116.00 ms	 3,3%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||33|95560:33|SwiftUI|83.00 ms	 2,3%|0 s|@objc _UIHostingView.layoutSubviews()|
||34|95560:34|SwiftUI|83.00 ms	 2,3%|0 s|_UIHostingView.layoutSubviews()|
||35|95560:35|UIKitCore|83.00 ms	 2,3%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||36|95560:36|SwiftUICore|82.00 ms	 2,3%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||37|95560:37|SwiftUICore|80.00 ms	 2,3%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||38|96440:38|SwiftUICore|54.00 ms	 1,5%|0 s|ViewGraph.updateOutputs(at:)|
||39|85320:39|SwiftUICore|36.00 ms	 1,0%|0 s|GraphHost.runTransaction()|
||40|85320:40|AttributeGraph|36.00 ms	 1,0%|0 s|AG::Subgraph::update(unsigned int)|
||41|85320:41|AttributeGraph|31.00 ms	 0,9%|3.00 ms|AG::Graph::UpdateStack::update()|
||42|111720:42|SwiftUICore|19.00 ms	 0,5%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|111720:43|SwiftUICore|19.00 ms	 0,5%|0 s|ResolvedTextFilter.updateValue()|
||44|111720:44|SwiftUICore|19.00 ms	 0,5%|0 s|TrackerData.hasDifferentUsedValues(_:)|
||45|111720:45|SwiftUICore|17.00 ms	 0,5%|0 s|Dictionary<>.compareValues(to:)|
||46|73520:46|SwiftUICore|7.00 ms	 0,2%|0 s|TrackedSecondaryLookupValue.hasMatchingValue(in:)|
||47|73520:47|SwiftUICore|7.00 ms	 0,2%|0 s|PropertyList.valueWithSecondaryLookup<A>(_:)|
||48|73520:48|SwiftUICore|7.00 ms	 0,2%|0 s|closure #1 in PropertyList.valueAndIDWithSecondaryLookup<A>(for:)|
||49|73520:49|SwiftUICore|7.00 ms	 0,2%|1.00 ms|findValueWithSecondaryLookup<A>(_:secondaryLookupHandler:filter:secondaryFilter:)|
||50|104520:50|SwiftUICore|6.00 ms	 0,2%|0 s|static EnvironmentPropertyKeyLookup.lookup(in:)|
||51|104520:51|UIKitCore|5.00 ms	 0,1%|0 s|0x1c51539a8 (UIKitCore +0x165cb33) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||52|104520:52|UIKitCore|5.00 ms	 0,1%|0 s|0x1c5153d38 (UIKitCore +0x165cdc3) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||53|104520:53|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f69134 (UIKitCore +0x14721fb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||54|104520:54|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4f63f8c (UIKitCore +0x146d12b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||46|106280:46|SwiftUICore|5.00 ms	 0,1%|0 s|TrackedValue.hasMatchingValue(in:)|
||47|93560:47|SwiftUICore|3.00 ms	 0,1%|0 s|PropertyList.subscript.getter|
||48|93560:48|SwiftUICore|2.00 ms	 0,1%|2.00 ms|closure #6 in find(_:key:filter:)|
||47|106280:47|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||46|111720:46|SwiftUICore|2.00 ms	 0,1%|1.00 ms|specialized TrackedDefaultValue.hasMatchingValue(in:)|
||46|106640:46|SwiftUICore|2.00 ms	 0,1%|0 s|TrackedDerivedValue.hasMatchingValue(in:)|
||42|75000:42|SwiftUICore|3.00 ms	 0,1%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|75000:43|SwiftUICore|3.00 ms	 0,1%|0 s|DynamicBody.updateValue()|
||44|75000:44|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in DynamicBody.updateValue()|
||45|75000:45|SwiftUICore|3.00 ms	 0,1%|0 s|ModifierBodyAccessor.updateBody(of:changed:)|
||46|75000:46|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ModifierBodyAccessor.updateBody(of:changed:)|
||47|75000:47|SwiftUI|2.00 ms	 0,1%|0 s|protocol witness for ViewModifier.body(content:) in conformance CollectionViewCellModifier|
||48|75000:48|SwiftUICore|2.00 ms	 0,1%|0 s|StaticIf<>.init<A>(in:then:else:)|
||42|108400:42|SwiftUICore|2.00 ms	 0,1%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|108400:43|SwiftUICore|2.00 ms	 0,1%|0 s|UpdateEnvironment.value.getter|
||42|27040:42|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|27040:43|SwiftUICore|2.00 ms	 0,1%|0 s|PropertyList.merge(_:)|
||41|116400:41|AttributeGraph|4.00 ms	 0,1%|0 s|AG::Graph::call_update()|
||42|116400:42|AttributeGraph|4.00 ms	 0,1%|0 s|AG::Graph::Context::call_update()|
||43|116400:43|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in GraphHost.init(updateGroup:data:)|
||44|116400:44|SwiftUICore|4.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.updateGraph<A>(body:)|
||45|116400:45|SwiftUICore|4.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater._updateViewGraph<A>(body:)|
||46|116400:46|SwiftUICore|4.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.updateGraph()|
||47|116400:47|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in ViewGraphRootValueUpdater.updateGraph()|
||48|116400:48|SwiftUI|3.00 ms	 0,1%|0 s|_UIHostingView.updateRootView()|
||49|116400:49|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraph.setRootView<A>(_:)|
||50|116400:50|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::value_set(AG::data::ptr<AG::Node>, AGSwiftMetadata const*, void const*)|
||51|116400:51|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::value_set_internal(AG::data::ptr<AG::Node>, AG::Node&, void const*, AGSwiftMetadata const*)|
||52|116400:52|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||39|119720:39|SwiftUICore|14.00 ms	 0,4%|0 s|specialized update #1 () in ViewGraph.updateOutputs(async:)|
||40|119720:40|SwiftUI|14.00 ms	 0,4%|0 s|_UIHostingView.preferencesDidChange()|
||41|119720:41|SwiftUI|10.00 ms	 0,3%|0 s|UIHostingController.preferencesDidChange(_:)|
||42|119720:42|SwiftUI|8.00 ms	 0,2%|0 s|BarAppearanceBridge.preferencesDidChange<A>(_:hostingController:)|
||43|119720:43|SwiftUI|8.00 ms	 0,2%|0 s|BarAppearanceBridge.preferencesDidChange(_:updateContext:)|
||44|119720:44|SwiftUI|6.00 ms	 0,2%|0 s|closure #1 in BarAppearanceBridge.updateNavigationBar(updating:preferences:)|
||45|119720:45|SwiftUI|2.00 ms	 0,1%|1.00 ms|UINavigationController.managesWindowToolbar()|
||39|96440:39|SwiftUICore|2.00 ms	 0,1%|0 s|static ViewGraphFeatureBuffer._VTable.needsUpdate(elt:graph:)|
||38|89640:38|SwiftUICore|22.00 ms	 0,6%|0 s|protocol witness for ViewGraphRenderHost.renderDisplayList(_:asynchronously:time:nextTime:targetTimestamp:version:maxVersion:) in conformance ViewGraph|
||39|89640:39|SwiftUICore|21.00 ms	 0,6%|0 s|ViewGraph.renderDisplayList(_:asynchronously:time:nextTime:targetTimestamp:version:maxVersion:)|
||40|89640:40|UIKitCore|19.00 ms	 0,5%|0 s|0x1c4fb1450 (UIKitCore +0x14ba633) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||41|117760:41|UIKitCore|12.00 ms	 0,3%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||42|117760:42|UIKitCore|12.00 ms	 0,3%|0 s|0x1c4f1de4c (UIKitCore +0x1426e5f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||43|117760:43|UIKitCore|11.00 ms	 0,3%|0 s|0x1c4f1de2c (UIKitCore +0x1426e3f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||44|117760:44|UIKitCore|11.00 ms	 0,3%|0 s|0x1c4fb16bc (UIKitCore +0x14ba70b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||45|117760:45|SwiftUICore|11.00 ms	 0,3%|0 s|closure #1 in renderOnMainThread #1 () in ViewGraph.renderDisplayList(_:asynchronously:time:nextTime:targetTimestamp:version:maxVersion:)|
||46|117760:46|SwiftUICore|11.00 ms	 0,3%|1.00 ms|DisplayList.ViewUpdater.render(rootView:from:time:version:maxVersion:environment:)|
||47|114960:47|SwiftUICore|9.00 ms	 0,3%|0 s|DisplayList.ViewUpdater.update(container:from:parentState:)|
||48|114960:48|SwiftUICore|9.00 ms	 0,3%|0 s|DisplayList.ViewUpdater.updateInheritedView(container:from:parentState:)|
||49|114960:49|SwiftUICore|8.00 ms	 0,2%|0 s|DisplayList.ViewUpdater.update(container:from:parentState:)|
||50|114960:50|SwiftUICore|8.00 ms	 0,2%|0 s|DisplayList.ViewUpdater.updateInheritedView(container:from:parentState:)|
||51|114960:51|SwiftUICore|7.00 ms	 0,2%|0 s|DisplayList.ViewUpdater.updateItemView(container:from:localState:)|
||52|114960:52|SwiftUICore|7.00 ms	 0,2%|0 s|DisplayList.ViewUpdater.ViewCache.update(item:platform:state:tag:in:)|
||53|114960:53|SwiftUICore|6.00 ms	 0,2%|1.00 ms|DisplayList.ViewUpdater.Platform.updateItemView(_:index:item:state:)|
||54|73800:54|SwiftUICore|5.00 ms	 0,1%|0 s|DisplayList.ViewUpdater.Platform.updateShapeView(_:state:size:path:paint:style:contentsChanged:)|
||55|73800:55|SwiftUICore|5.00 ms	 0,1%|0 s|_AnyResolvedPaint.visit<A>(_:)|
||56|73800:56|SwiftUICore|4.00 ms	 0,1%|0 s|ShapeLayerHelper.visitPaint<A>(_:)|
||41|101120:41|SwiftUI|4.00 ms	 0,1%|0 s|_UIHostingView.shouldDisableUIKitAnimations.getter|
||41|89640:41|libsystem_blocks.dylib|2.00 ms	 0,1%|2.00 ms|_Block_release|
||38|95560:38|AttributeGraph|3.00 ms	 0,1%|0 s|AGGraphGetWeakValue|
||39|95560:39|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::value_ref(AG::AttributeID, unsigned int, AGSwiftMetadata const*, unsigned char&)|
||40|95560:40|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||41|95560:41|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||33|57360:33|SwiftUI|32.00 ms	 0,9%|0 s|@objc UpdateCoalescingCollectionView.layoutSubviews()|
||34|57360:34|SwiftUI|32.00 ms	 0,9%|0 s|UpdateCoalescingCollectionView.layoutSubviews()|
||35|57360:35|UIKitCore|32.00 ms	 0,9%|0 s|-[UICollectionView layoutSubviews]|
||36|57360:36|UIKitCore|32.00 ms	 0,9%|0 s|-[UICollectionView _updateVisibleCellsNow:]|
||37|57360:37|UIKitCore|30.00 ms	 0,8%|0 s|-[UICollectionView _createVisibleViewsForAttributes:fadeForBoundsChange:notifyLayoutForVisibleCellsPass:]|
||38|57360:38|UIKitCore|29.00 ms	 0,8%|0 s|-[UICollectionView _createVisibleViewsForSingleCategoryAttributes:limitCreation:fadeForBoundsChange:]|
||39|57360:39|UIKitCore|28.00 ms	 0,8%|0 s|-[UICollectionView _createPreparedCellForItemAtIndexPath:withLayoutAttributes:applyAttributes:isFocused:notify:]|
||40|57360:40|UIKitCore|28.00 ms	 0,8%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||41|57720:41|UIKitCore|20.00 ms	 0,6%|0 s|-[UICollectionView _checkForPreferredAttributesInView:originalAttributes:]|
||42|57120:42|UIKitCore|18.00 ms	 0,5%|0 s|-[UICollectionViewListCell _preferredLayoutAttributesFittingAttributes:isAnimatingExistingView:]|
||43|57120:43|UIKitCore|17.00 ms	 0,5%|0 s|-[UICollectionReusableView _preferredLayoutAttributesFittingAttributes:isAnimatingExistingView:]|
||44|57120:44|SwiftUI|17.00 ms	 0,5%|0 s|@objc ListCollectionViewCellBase.preferredLayoutAttributesFitting(_:)|
||45|57120:45|SwiftUI|17.00 ms	 0,5%|0 s|ListCollectionViewCellBase.preferredLayoutAttributesFitting(_:)|
||46|57120:46|SwiftUI|17.00 ms	 0,5%|0 s|PlatformListViewBase<>.hostPreferredLayoutAttributes(fitting:insets:)|
||47|57120:47|SwiftUI|17.00 ms	 0,5%|0 s|PlatformListViewBase<>.hostSizeThatFits(width:)|
||48|57120:48|SwiftUICore|17.00 ms	 0,5%|0 s|ViewGraphRootValueUpdater._sizeThatFits(_:)|
||49|57120:49|SwiftUICore|17.00 ms	 0,5%|0 s|ViewGraphRootValueUpdater._updateViewGraph<A>(body:)|
||50|57200:50|SwiftUICore|15.00 ms	 0,4%|0 s|closure #1 in ViewGraphRootValueUpdater._sizeThatFits(_:)|
||51|58160:51|SwiftUICore|10.00 ms	 0,3%|0 s|specialized static ViewGraph.sizeThatFits(_:layoutComputer:insets:)|
||52|58160:52|SwiftUICore|10.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||53|58160:53|SwiftUICore|10.00 ms	 0,3%|0 s|0x1c73779b4 (SwiftUICore +0x6649bf) <4A10E251-95CD-3049-8179-FD55272D2F95>|
||54|58160:54|SwiftUICore|10.00 ms	 0,3%|0 s|UnaryLayoutEngine.sizeThatFits(_:)|
||55|58160:55|SwiftUICore|10.00 ms	 0,3%|0 s|protocol witness for UnaryLayout.sizeThatFits(in:context:child:) in conformance _FlexFrameLayout|
||56|58160:56|SwiftUICore|10.00 ms	 0,3%|0 s|_FlexFrameLayout.sizeThatFits(in:context:child:)|
||57|58160:57|SwiftUICore|10.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||58|58160:58|SwiftUICore|10.00 ms	 0,3%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||59|58160:59|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||60|58160:60|SwiftUICore|10.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||61|58160:61|SwiftUICore|10.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||62|58160:62|SwiftUICore|10.00 ms	 0,3%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||63|58160:63|SwiftUICore|10.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||64|58160:64|SwiftUICore|10.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.resize(_:proposal:proxy:)|
||65|58160:65|SwiftUICore|9.00 ms	 0,3%|0 s|LayoutProxy.dimensions(in:)|
||66|58160:66|SwiftUICore|9.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||67|58160:67|SwiftUICore|9.00 ms	 0,3%|0 s|0x1c73779b4 (SwiftUICore +0x6649bf) <4A10E251-95CD-3049-8179-FD55272D2F95>|
||68|58160:68|SwiftUICore|9.00 ms	 0,3%|0 s|UnaryLayoutEngine.sizeThatFits(_:)|
||69|58160:69|SwiftUICore|9.00 ms	 0,3%|0 s|protocol witness for UnaryLayout.sizeThatFits(in:context:child:) in conformance _PaddingLayout|
||70|58160:70|SwiftUICore|9.00 ms	 0,3%|0 s|_PaddingLayout.sizeThatFits(in:context:child:)|
||71|58160:71|AttributeGraph|9.00 ms	 0,3%|0 s|AGGraphGetInputValue|
||72|58160:72|AttributeGraph|9.00 ms	 0,3%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||73|58160:73|AttributeGraph|8.00 ms	 0,2%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||74|58160:74|AttributeGraph|8.00 ms	 0,2%|0 s|AG::Graph::UpdateStack::update()|
||75|58160:75|SwiftUICore|8.00 ms	 0,2%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||76|58160:76|SwiftUICore|7.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||77|58160:77|SwiftUICore|7.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||78|58160:78|SwiftUICore|7.00 ms	 0,2%|0 s|specialized ViewLayoutEngine.init(layout:context:children:)|
||79|58160:79|SwiftUICore|7.00 ms	 0,2%|0 s|StackLayout.makeChildren()|
||80|58160:80|AttributeGraph|6.00 ms	 0,2%|0 s|AGGraphGetInputValue|
||81|58160:81|AttributeGraph|6.00 ms	 0,2%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||82|58160:82|AttributeGraph|6.00 ms	 0,2%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||83|58160:83|AttributeGraph|6.00 ms	 0,2%|0 s|AG::Graph::UpdateStack::update()|
||84|57880:84|SwiftUICore|4.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||85|57880:85|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||86|57880:86|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||87|57880:87|SwiftUICore|4.00 ms	 0,1%|0 s|specialized ViewLayoutEngine.init(layout:context:children:)|
||88|57880:88|SwiftUICore|4.00 ms	 0,1%|0 s|StackLayout.makeChildren()|
||89|57880:89|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||90|57880:90|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for LayoutEngine.spacing() in conformance StyledTextLayoutEngine|
||91|57880:91|SwiftUICore|2.00 ms	 0,1%|0 s|ResolvedStyledText.StringDrawing.spacing()|
||92|57880:92|SwiftUICore|2.00 ms	 0,1%|0 s|NSAttributedString.MetricsCache.metrics(requestedSize:layoutMargins:wantsNumberOfLineFragments:context:)|
||93|57880:93|UIFoundation|2.00 ms	 0,1%|0 s|-[NSAttributedString(NSExtendedStringDrawing) boundingRectWithSize:options:context:]|
||94|57880:94|UIFoundation|2.00 ms	 0,1%|0 s|__NSStringDrawingEngine|
||95|57880:95|UIFoundation|2.00 ms	 0,1%|0 s|-[NSCoreTypesetter _stringDrawingCoreTextEngineWithOriginalString:rect:padding:graphicsContext:forceClipping:attributes:stringDrawingOptions:drawingContext:stringDrawingInterface:]|
||96|57880:96|UIFoundation|2.00 ms	 0,1%|0 s|__NSCoreTypesetterCreateBaseLineFromAttributedString|
||97|57880:97|CoreText|2.00 ms	 0,1%|0 s|CTLineCreateWithAttributedString|
||98|57880:98|CoreText|2.00 ms	 0,1%|0 s|TTypesetterAttrString::TTypesetterAttrString(__CFAttributedString const*, __CFDictionary const*, bool)|
||99|57880:99|CoreText|2.00 ms	 0,1%|0 s|TTypesetterAttrString::Initialize(__CFAttributedString const*, bool)|
||89|57280:89|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetInputValue|
||90|57280:90|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||91|57280:91|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||92|57280:92|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||93|57280:93|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||94|57280:94|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||95|57280:95|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||96|57280:96|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||97|57280:97|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||98|57280:98|SwiftUICore|2.00 ms	 0,1%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||99|57280:99|SwiftUICore|2.00 ms	 0,1%|0 s|TextChildQuery.value.getter|
||100|57280:100|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||101|57280:101|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||102|57280:102|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||103|57280:103|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||104|57280:104|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||105|57280:105|SwiftUICore|2.00 ms	 0,1%|0 s|ResolvedTextFilter.updateValue()|
||106|57280:106|SwiftUICore|2.00 ms	 0,1%|0 s|ResolvedTextHelper.resolve(_:with:sizeFitting:)|
||84|58160:84|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||85|58160:85|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||86|58160:86|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||87|58160:87|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||88|58160:88|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||89|58160:89|SwiftUICore|2.00 ms	 0,1%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||90|58160:90|SwiftUICore|2.00 ms	 0,1%|0 s|TextChildQuery.value.getter|
||91|58160:91|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||92|58160:92|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||93|58160:93|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||94|58160:94|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||95|58160:95|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||96|58160:96|SwiftUICore|2.00 ms	 0,1%|0 s|ResolvedTextFilter.updateValue()|
||97|58160:97|SwiftUICore|2.00 ms	 0,1%|0 s|ResolvedTextHelper.resolve(_:with:sizeFitting:)|
||98|58160:98|SwiftUICore|2.00 ms	 0,1%|0 s|Text.resolveAttributedStringAndProperties(in:includeDefaultAttributes:options:idiom:subrangeStyles:stableDate:)|
||99|58160:99|SwiftUICore|2.00 ms	 0,1%|0 s|LocalizedTextStorage.resolve<A>(into:in:with:stableDate:)|
||100|58160:100|SwiftUICore|2.00 ms	 0,1%|0 s|LocalizedStringKey.resolve<A>(into:in:options:table:bundle:stableDate:)|
||51|57200:51|SwiftUICore|5.00 ms	 0,1%|0 s|ViewGraph.layoutComputer.getter|
||52|57200:52|SwiftUICore|3.00 ms	 0,1%|0 s|GraphHost.instantiateIfNeeded()|
||53|57200:53|SwiftUICore|3.00 ms	 0,1%|0 s|GraphHost.instantiate()|
||54|57200:54|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraph.instantiateOutputs()|
||55|57200:55|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ViewGraph.instantiateOutputs()|
||56|57200:56|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||57|57200:57|SwiftUICore|3.00 ms	 0,1%|0 s|specialized closure #1 in closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||58|57200:58|SwiftUICore|3.00 ms	 0,1%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||59|57200:59|SwiftUICore|3.00 ms	 0,1%|0 s|static ViewModifier._makeView(modifier:inputs:body:)|
||60|57200:60|SwiftUICore|3.00 ms	 0,1%|0 s|static ViewModifier.makeView(modifier:inputs:body:)|
||61|57200:61|SwiftUICore|2.00 ms	 0,1%|0 s|static DynamicPropertyCache.fields(of:for:)|
||62|57200:62|AttributeGraph|2.00 ms	 0,1%|0 s|AGTypeApplyFields2|
||63|57200:63|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||64|57200:64|AttributeGraph|2.00 ms	 0,1%|0 s|AGTypeApplyFields2::Visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||65|57200:65|SwiftUICore|2.00 ms	 0,1%|0 s|partial apply for closure #2 in static DynamicPropertyCache.fields(of:for:)|
||66|57200:66|SwiftUICore|2.00 ms	 0,1%|0 s|closure #4 in static DynamicPropertyCache.fields(of:for:)|
||67|57200:67|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocol2|
||68|57200:68|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||52|58040:52|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetWeakValue|
||53|58040:53|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::value_ref(AG::AttributeID, unsigned int, AGSwiftMetadata const*, unsigned char&)|
||54|58040:54|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||55|58040:55|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||56|58040:56|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||57|58040:57|SwiftUICore|2.00 ms	 0,1%|0 s|specialized UnaryLayoutComputer.updateValue()|
||58|58040:58|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||59|58040:59|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||60|58040:60|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||61|58040:61|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||62|58040:62|SwiftUICore|2.00 ms	 0,1%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||63|58040:63|SwiftUICore|2.00 ms	 0,1%|0 s|DynamicBody.updateValue()|
||64|58040:64|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in DynamicBody.updateValue()|
||65|58040:65|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in closure #1 in DynamicBody.updateValue()|
||66|58040:66|SwiftUICore|2.00 ms	 0,1%|0 s|_DynamicPropertyBuffer.update(container:phase:)|
||67|58040:67|SwiftUICore|2.00 ms	 0,1%|0 s|static BoxVTable.update(elt:property:phase:)|
||68|58040:68|SwiftUICore|2.00 ms	 0,1%|0 s|EnvironmentBox.update(property:phase:)|
||69|58040:69|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||70|58040:70|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||71|58040:71|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||72|58040:72|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||73|58040:73|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||74|58040:74|SwiftUICore|2.00 ms	 0,1%|0 s|specialized PropertyList.subscript.setter|
||50|57120:50|SwiftUICore|2.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.updateGraph()|
||51|57120:51|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in ViewGraphRootValueUpdater.updateGraph()|
||52|57120:52|SwiftUI|2.00 ms	 0,1%|0 s|_UIHostingView.updateEnvironment()|
||53|57120:53|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4fab948 (UIKitCore +0x14b4bff) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||42|57720:42|UIKitCore|2.00 ms	 0,1%|0 s|-[UICollectionViewCompositionalLayout _postProcessPreferredAttributes:forView:]|
||43|57720:43|UIKitCore|2.00 ms	 0,1%|0 s|-[_UICollectionViewLayoutInteractionStateModule performPreferredAttributesProcessingBlock:withLayoutAttributes:forView:]|
||44|57720:44|UIKitCore|2.00 ms	 0,1%|0 s|__79-[UICollectionViewCompositionalLayout _postProcessPreferredAttributes:forView:]_block_invoke|
||45|57720:45|UIKitCore|2.00 ms	 0,1%|0 s|-[_UICollectionViewListLayoutSection _transformPreferredLayoutAttributes:interactionState:]|
||46|57720:46|UIKitCore|2.00 ms	 0,1%|0 s|0x1c52c9864 (UIKitCore +0x17d28d7) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||47|57720:47|UIKitCore|2.00 ms	 0,1%|0 s|0x1c52c97d0 (UIKitCore +0x17d282f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||48|57720:48|SwiftUI|2.00 ms	 0,1%|0 s|closure #1 in UICollectionViewListCoordinator.listConfiguration(offset:environment:)|
||49|57720:49|SwiftUI|2.00 ms	 0,1%|0 s|UICollectionViewListCoordinator.separatorConfiguration(indexPath:uikitConfig:)|
||50|57720:50|SwiftUI|2.00 ms	 0,1%|0 s|ListCoreDataSource.separatorConfiguration(forRowAt:)|
||51|57720:51|SwiftUI|2.00 ms	 0,1%|0 s|ShadowListDataSource.separatorConfiguration(forRowAt:)|
||52|57720:52|SwiftUI|2.00 ms	 0,1%|0 s|CollectionViewListDataSource.separatorConfiguration(forRowAt:)|
||53|57720:53|SwiftUI|2.00 ms	 0,1%|0 s|specialized ListSectionInfo.visitRow<A>(index:visitor:)|
||41|57360:41|UIKitCore|8.00 ms	 0,2%|0 s|__112-[UICollectionView _createPreparedCellForItemAtIndexPath:withLayoutAttributes:applyAttributes:isFocused:notify:]_block_invoke.411|
||42|57360:42|SwiftUI|8.00 ms	 0,2%|0 s|@objc UICollectionViewListCoordinatorBase.collectionView(_:cellForItemAt:)|
||43|57360:43|SwiftUI|8.00 ms	 0,2%|0 s|UICollectionViewListCoordinatorBase.collectionView(_:cellForItemAt:)|
||44|57360:44|SwiftUI|8.00 ms	 0,2%|0 s|ListCoreDataSource.visitContent<A>(atRow:visitor:)|
||45|57360:45|SwiftUI|8.00 ms	 0,2%|0 s|ListCoreDataSource.visitRowAt<A>(_:visitor:)|
||46|57360:46|SwiftUI|8.00 ms	 0,2%|0 s|Optional.flatMap<A, B>(_:)|
||47|57360:47|SwiftUI|8.00 ms	 0,2%|0 s|partial apply for closure #1 in ListCoreDataSource.visitRowAt<A>(_:visitor:)|
||48|57360:48|SwiftUI|8.00 ms	 0,2%|0 s|closure #1 in UICollectionViewListCoordinatorBase.collectionView(_:cellForItemAt:)|
||49|57360:49|UIKitCore|4.00 ms	 0,1%|0 s|-[UICollectionView dequeueReusableCellWithReuseIdentifier:forIndexPath:]|
||50|57360:50|UIKitCore|4.00 ms	 0,1%|0 s|-[UICollectionView _dequeueReusableViewOfKind:withIdentifier:forIndexPath:viewCategory:]|
||51|57360:51|UIKitCore|4.00 ms	 0,1%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||52|57360:52|UIKitCore|3.00 ms	 0,1%|0 s|__88-[UICollectionView _dequeueReusableViewOfKind:withIdentifier:forIndexPath:viewCategory:]_block_invoke|
||53|57360:53|SwiftUI|3.00 ms	 0,1%|0 s|@objc ListCollectionViewCell.init(frame:)|
||54|57360:54|SwiftUI|3.00 ms	 0,1%|0 s|@objc ListCollectionViewCellBase.init(frame:)|
||55|57360:55|SwiftUI|3.00 ms	 0,1%|0 s|ListCollectionViewCellBase.init(frame:)|
||56|57360:56|SwiftUI|3.00 ms	 0,1%|0 s|@objc AnyListCollectionViewCell.init(frame:)|
||57|57360:57|UIKitCore|3.00 ms	 0,1%|0 s|-[UICollectionViewListCell initWithFrame:]|
||58|57360:58|UIKitCore|2.00 ms	 0,1%|0 s|-[UICollectionViewCell initWithFrame:]|
||49|57760:49|SwiftUI|4.00 ms	 0,1%|0 s|ShadowListDataSource.configureCell(_:transaction:context:)|
||50|57760:50|SwiftUI|4.00 ms	 0,1%|0 s|CollectionViewListDataSource.configureCell(_:transaction:context:)|
||51|57760:51|SwiftUI|3.00 ms	 0,1%|0 s|specialized PlatformListCell<>.defaultConfigureContent(_:transaction:)|
||52|57760:52|SwiftUI|2.00 ms	 0,1%|0 s|specialized _UIHostingView.init(rootView:)|
||53|57760:53|SwiftUI|2.00 ms	 0,1%|0 s|specialized _UIHostingView.init(rootView:)|
||37|58240:37|UIKitCore|2.00 ms	 0,1%|0 s|-[UICollectionView _updateVisibleCellsNow:]|
||38|58240:38|UIKitCore|2.00 ms	 0,1%|0 s|-[UICollectionView _processViewSpecificInvalidationsForVisibleViews]|
||39|58240:39|UIKitCore|2.00 ms	 0,1%|0 s|-[UICollectionView _checkForPreferredAttributesInView:originalAttributes:]|
||31|102920:31|UIKitCore|25.00 ms	 0,7%|0 s|-[UIViewController _updateContentOverlayInsetsFromParentIfNecessary]|
||32|102920:32|UIKitCore|24.00 ms	 0,7%|0 s|-[UIViewController __updateContentOverlayInsetsWithOurRect:inBoundsOfAncestorViewController:viaImmediateChildOfAncestor:]|
||33|102920:33|UIKitCore|24.00 ms	 0,7%|0 s|-[UINavigationController _edgeInsetsForChildViewController:insetsAreAbsolute:]|
||34|102920:34|UIKitCore|24.00 ms	 0,7%|0 s|-[UINavigationController _calculateEdgeInsetsForChildViewController:insetsAreAbsolute:]|
||35|102920:35|UIKitCore|11.00 ms	 0,3%|0 s|-[UINavigationController _calculateTopLayoutInfoForViewController:]|
||36|126600:36|UIKitCore|6.00 ms	 0,2%|0 s|-[UINavigationController _calculateTopViewFramesForLayoutWithViewController:contentScrollView:navBarFrame:topPaletteFrame:topLayoutType:]|
||37|126600:37|UIKitCore|6.00 ms	 0,2%|0 s|-[UINavigationController _calculateTopViewFramesForExpandedLayoutWithViewController:contentScrollView:gettingNavBarFrame:topPaletteFrame:]|
||38|126600:38|UIKitCore|6.00 ms	 0,2%|0 s|-[UINavigationController _navigationBarSizeForViewController:proposedHeight:allowRubberBandStretch:]|
||39|126600:39|UIKitCore|5.00 ms	 0,1%|0 s|-[UINavigationBar _layoutHeightsForNavigationItem:fittingWidth:]|
||40|126600:40|UIKitCore|5.00 ms	 0,1%|0 s|0x1c525e614 (UIKitCore +0x176763b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||41|126600:41|UIKitCore|5.00 ms	 0,1%|0 s|0x1c525df88 (UIKitCore +0x17671ff) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||42|126600:42|UIKitCore|3.00 ms	 0,1%|0 s|0x1c5252680 (UIKitCore +0x175bdfb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||43|126600:43|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationController _shouldDisplaySearchBarInlineForEffectiveSearchControllerGivenTopNavigationItem:traitCollection:]|
||44|126600:44|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationItem _hasIntegratedSearchBarInNavigationBar]|
||45|126600:45|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationItem _canRevealSearchBarPlacementAccurately]|
||46|126600:46|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationBar _effectiveSearchControllerForNavigationItem:]|
||36|81160:36|UIKitCore|2.00 ms	 0,1%|0 s|_insetCoordinatableContentScrollViewForEdgePotentiallyIgnoringSearch|
||37|81160:37|UIKitCore|2.00 ms	 0,1%|0 s|-[UIViewController _contentOrObservableScrollViewForEdge:]|
||36|102920:36|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationController _shouldNavigationBarInsetViewController:orOverlayContent:]|
||37|102920:37|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationController _isNavigationBarEffectivelyVisible]|
||38|102920:38|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationController _isNavigationBarVisible]|
||35|87160:35|UIKitCore|11.00 ms	 0,3%|0 s|0x1c5226d0c (UIKitCore +0x172fd4b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||36|87160:36|UIKitCore|11.00 ms	 0,3%|0 s|0x1c5226bc4 (UIKitCore +0x172fc4b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||37|87160:37|UIKitCore|10.00 ms	 0,3%|0 s|0x1c4ede148 (UIKitCore +0x13e7767) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||38|107800:38|UIKitCore|8.00 ms	 0,2%|0 s|-[UIWindow safeAreaInsets]|
||39|107800:39|UIKitCore|8.00 ms	 0,2%|0 s|-[UIWindow _normalizedSafeAreaInsets]|
||40|99800:40|UIKitCore|5.00 ms	 0,1%|0 s|-[UIWindow _sceneSafeAreaInsetsIncludingStatusBar:]|
||41|99800:41|UIKitCore|2.00 ms	 0,1%|0 s|-[UIApplication _isStatusBarEffectivelyHiddenForContentOverlayInsetsForWindow:]|
||42|99800:42|UIKitCore|2.00 ms	 0,1%|0 s|+[UIWindow(StatusBarManager) _prefersStatusBarHiddenInWindow:animationProvider:]|
||43|99800:43|UIKitCore|2.00 ms	 0,1%|0 s|+[UIWindow(StatusBarManager) _preferredStatusBarVisibilityForWindow:targetOrientation:animationProvider:clientPreferredVisibility:]|
||41|79760:41|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene _safeAreaInsetsForInterfaceOrientation:statusBarHidden:]|
||40|107800:40|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindow _sceneReferenceBounds]|
||41|107800:41|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene _referenceBounds]|
||42|107800:42|FrontBoardServices|2.00 ms	 0,1%|0 s|-[FBSSceneSettingsCore frame]|
||38|87160:38|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView convertRect:fromCoordinateSpace:]|
||39|87160:39|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindow convertRect:fromCoordinateSpace:]|
||27|81200:27|QuartzCore|48.00 ms	 1,4%|0 s|-[CALayer _display]|
||28|81200:28|QuartzCore|47.00 ms	 1,3%|0 s|invocation function for block in CA::Layer::display_()|
||29|81200:29|QuartzCore|47.00 ms	 1,3%|0 s|CABackingStoreUpdate_|
||30|82120:30|SwiftUICore|19.00 ms	 0,5%|0 s|@objc CGDrawingLayer.draw(in:)|
||31|82120:31|SwiftUICore|19.00 ms	 0,5%|0 s|PlatformDrawableContent.draw(in:size:contentsScale:state:)|
||32|82120:32|SwiftUICore|18.00 ms	 0,5%|0 s|closure #1 in DisplayList.ViewUpdater.Platform.updateItemView(_:index:item:state:)|
||33|82120:33|SwiftUICore|16.00 ms	 0,5%|0 s|ResolvedStyledText.StringDrawing.draw(in:with:applyingMarginOffsets:containsResolvable:context:renderer:)|
||34|82120:34|UIFoundation|11.00 ms	 0,3%|0 s|-[NSAttributedString(NSExtendedStringDrawing) drawWithRect:options:context:]|
||35|82120:35|UIFoundation|11.00 ms	 0,3%|0 s|__NSStringDrawingEngine|
||36|82120:36|UIFoundation|9.00 ms	 0,3%|0 s|-[NSCoreTypesetter _stringDrawingCoreTextEngineWithOriginalString:rect:padding:graphicsContext:forceClipping:attributes:stringDrawingOptions:drawingContext:stringDrawingInterface:]|
||37|126640:37|UIFoundation|4.00 ms	 0,1%|0 s|__NSCoreTypesetterRenderLineAndAttachments|
||38|126640:38|UIFoundation|4.00 ms	 0,1%|0 s|_NSCoreTypesetterRenderLine|
||39|126640:39|CoreText|4.00 ms	 0,1%|0 s|TLine::DrawGlyphs(CGContext*) const|
||40|126640:40|CoreText|4.00 ms	 0,1%|0 s|TRun::DrawGlyphs(CGContext*, CFRange) const|
||41|126640:41|CoreText|4.00 ms	 0,1%|0 s|CTFontDrawGlyphsWithAdvancesInternal|
||42|126640:42|CoreText|3.00 ms	 0,1%|1.00 ms|EnumerateOverlappingGlyphs(CGContext*, TFont const&, unsigned short const*, long, int, void (CFRange, bool) block_pointer)|
||43|105160:43|CoreGraphics|2.00 ms	 0,1%|1.00 ms|CGContextShowGlyphsWithAdvances|
||37|82120:37|CoreText|2.00 ms	 0,1%|0 s|CTLineGetPenOffsetForFlush|
||38|82120:38|CoreText|2.00 ms	 0,1%|0 s|TLine::GetRightHangersGlyphCountAndWidth(unsigned long const*) const|
||39|82120:39|CoreText|2.00 ms	 0,1%|1.00 ms|TRun::GetRightHangersGlyphCountAndWidth(long, unsigned long, TCharStream const&, int) const|
||30|58720:30|CoreGraphics|12.00 ms	 0,3%|0 s|CGDisplayListDrawInContextDelegate|
||31|58720:31|CoreGraphics|11.00 ms	 0,3%|0 s|CG::DisplayList::executeEntries(std::__1::__wrap_iter<std::__1::shared_ptr<CG::DisplayListEntry const>*>, std::__1::__wrap_iter<std::__1::shared_ptr<CG::DisplayListEntry const>*>, CGContextDelegate*, CGRenderingState*, CGGStack*, CGRect const*, __CFDictionary const*, bool)|
||32|58720:32|CoreGraphics|10.00 ms	 0,3%|0 s|ripc_DrawGlyphs|
||33|58720:33|CoreGraphics|8.00 ms	 0,2%|0 s|draw_glyph_bitmaps|
||34|58720:34|CoreGraphics|8.00 ms	 0,2%|0 s|render_glyphs|
||35|58720:35|CoreGraphics|4.00 ms	 0,1%|0 s|CGGlyphBuilderLockBitmaps|
||36|58720:36|CoreGraphics|3.00 ms	 0,1%|0 s|CGGlyphBitmapsInfillWithPathAndDilation_8(std::__1::span<CGGlyphIdentifierPathBitmap const, 18446744073709551615ul>, CGFont*, unsigned int, CGSize, CGAffineTransform const*)|
||35|125880:35|CoreGraphics|4.00 ms	 0,1%|0 s|render_glyph_list|
||36|125880:36|CoreGraphics|4.00 ms	 0,1%|0 s|RIPLayerBltGlyph|
||37|125880:37|CoreGraphics|4.00 ms	 0,1%|0 s|A8_mark_inner(BltDepth* const*, BltOp const*)|
||38|125880:38|CoreGraphics|4.00 ms	 0,1%|4.00 ms|A8_mark_constmask(BltDepth const*, BltOp const*, MODE)|
||30|92440:30|QuartzCore|6.00 ms	 0,2%|0 s|CACGContextEvaluator::CACGContextEvaluator(unsigned long, unsigned long, CGColorSpace*)|
||31|92440:31|CoreGraphics|3.00 ms	 0,1%|1.00 ms|CGContextCreateWithDelegateAndInfo|
||32|121760:32|CoreGraphics|2.00 ms	 0,1%|0 s|CGTypeCreateInstance|
||33|121760:33|CoreFoundation|2.00 ms	 0,1%|1.00 ms|_CFRuntimeCreateInstance|
||31|94160:31|CoreGraphics|3.00 ms	 0,1%|0 s|CGDisplayListContextCreate|
||30|81200:30|QuartzCore|4.00 ms	 0,1%|1.00 ms|CABackingStorePrepareUpdates_(CABackingStore*, unsigned long, unsigned long, unsigned int, unsigned int, unsigned int, unsigned long long, CA::GenericContext*, UpdateState*)|
||31|116440:31|QuartzCore|2.00 ms	 0,1%|0 s|CABackingStoreSynchronize(CABackingStore*, CA::GenericContext*, unsigned int, int)|
||32|116440:32|QuartzCore|2.00 ms	 0,1%|0 s|CA::Context::synchronize(unsigned int, int, bool)|
||30|74400:30|CoreFoundation|2.00 ms	 0,1%|1.00 ms|_CFRelease|
||26|77320:26|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||27|77320:27|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||28|77320:28|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||29|77320:29|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||30|77320:30|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||31|77320:31|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||32|77320:32|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||33|77320:33|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||34|77320:34|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||35|77320:35|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||36|77320:36|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||37|77320:37|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||38|77320:38|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||39|124840:39|QuartzCore|5.00 ms	 0,1%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||40|124840:40|QuartzCore|5.00 ms	 0,1%|1.00 ms|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||41|84240:41|QuartzCore|3.00 ms	 0,1%|0 s|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||42|84240:42|QuartzCore|3.00 ms	 0,1%|1.00 ms|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||43|73840:43|QuartzCore|2.00 ms	 0,1%|1.00 ms|CA::Layer::commit_if_needed(CA::Transaction*, void (CA::Layer*, unsigned int, unsigned int) block_pointer)|
||39|77320:39|QuartzCore|4.00 ms	 0,1%|0 s|invocation function for block in CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||14|73000:14|CoreFoundation|160.00 ms	 4,5%|0 s|__CFRunLoopDoSources0|
||15|73000:15|CoreFoundation|160.00 ms	 4,5%|0 s|__CFRunLoopDoSource0|
||16|73000:16|CoreFoundation|160.00 ms	 4,5%|0 s|__CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE0_PERFORM_FUNCTION__|
||17|26520:17|BoardServices|88.00 ms	 2,5%|0 s|BSServiceMainRunLoopSourceHandler|
||18|26520:18|BoardServices|88.00 ms	 2,5%|0 s|__BSSERVICEMAINRUNLOOPQUEUE_IS_CALLING_OUT_TO_A_BLOCK__|
||19|26520:19|libdispatch.dylib|88.00 ms	 2,5%|0 s|_dispatch_block_invoke_direct|
||20|26520:20|libdispatch.dylib|87.00 ms	 2,5%|0 s|_dispatch_client_callout|
||21|26520:21|FrontBoardServices|86.00 ms	 2,4%|0 s|-[FBSWorkspace _calloutQueue_executeCalloutFromSource:withBlock:]|
||22|20680:22|FrontBoardServices|78.00 ms	 2,2%|0 s|__92-[FBSWorkspaceScenesClient createSceneWithIdentity:parameters:transitionContext:completion:]_block_invoke_2|
||23|20680:23|FrontBoardServices|78.00 ms	 2,2%|0 s|-[FBSWorkspaceScenesClient _callOutQueue_sendDidCreateForScene:transitionContext:completion:]|
||24|20680:24|FrontBoardServices|78.00 ms	 2,2%|0 s|-[FBSWorkspace _calloutQueue_executeCalloutFromSource:withBlock:]|
||25|20680:25|FrontBoardServices|78.00 ms	 2,2%|0 s|__93-[FBSWorkspaceScenesClient _callOutQueue_sendDidCreateForScene:transitionContext:completion:]_block_invoke.282|
||26|20680:26|FrontBoardServices|78.00 ms	 2,2%|0 s|-[FBSScene _callOutQueue_didCreateWithTransitionContext:alternativeCreationCallout:completion:]|
||27|20680:27|FrontBoardServices|78.00 ms	 2,2%|0 s|-[FBSScene _callOutQueue_maybeCoalesceClientSettingsUpdates:]|
||28|20680:28|FrontBoardServices|78.00 ms	 2,2%|0 s|__95-[FBSScene _callOutQueue_didCreateWithTransitionContext:alternativeCreationCallout:completion:]_block_invoke|
||29|20400:29|UIKitCore|70.00 ms	 2,0%|0 s|-[UIApplicationSceneClientAgent scene:didInitializeWithEvent:completion:]|
||30|20400:30|UIKitCore|70.00 ms	 2,0%|0 s|-[UIApplication workspace:didCreateScene:withTransitionContext:completion:]|
||31|17640:31|UIKitCore|66.00 ms	 1,9%|0 s|-[UIApplication _connectUISceneFromFBSScene:transitionContext:]|
||32|17800:32|UIKitCore|61.00 ms	 1,7%|0 s|+[UIScene _sceneForFBSScene:create:withSession:connectionOptions:]|
||33|20160:33|SwiftUI|34.00 ms	 1,0%|0 s|@objc AppSceneDelegate.scene(_:willConnectTo:options:)|
||34|20160:34|SwiftUI|34.00 ms	 1,0%|0 s|AppSceneDelegate.scene(_:willConnectTo:options:)|
||35|18760:35|SwiftUI|18.00 ms	 0,5%|0 s|specialized AppSceneDelegate.makeSceneHostWindow(restorationSceneItemID:restorationData:connectionOptions:urlContexts:role:windowScene:delegate:)|
||36|19360:36|SwiftUI|9.00 ms	 0,3%|0 s|makeTypedHostAndWindow #1 <A>(view:) in AppSceneDelegate.makeSceneHostWindow(restorationSceneItemID:restorationData:connectionOptions:urlContexts:role:windowScene:delegate:)|
||37|19360:37|SwiftUI|6.00 ms	 0,2%|0 s|specialized UIHostingController.__allocating_init(rootView:)|
||38|19360:38|SwiftUI|6.00 ms	 0,2%|0 s|specialized UIHostingController.init(rootView:)|
||39|19360:39|SwiftUI|6.00 ms	 0,2%|0 s|specialized _UIHostingView.__allocating_init(rootView:)|
||40|19360:40|SwiftUI|6.00 ms	 0,2%|0 s|specialized _UIHostingView.init(rootView:)|
||41|19360:41|UIKitCore|3.00 ms	 0,1%|0 s|-[UIView initWithFrame:]|
||42|19360:42|UIKitCore|3.00 ms	 0,1%|0 s|UIViewCommonInitWithFrame|
||43|19360:43|UIKitCore|2.00 ms	 0,1%|0 s|_UIViewPreLayoutEnabled|
||44|19360:44|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_once_callout|
||45|19360:45|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||46|19360:46|UIKitCore|2.00 ms	 0,1%|0 s|___UIViewPreLayoutEnabled_block_invoke|
||47|19360:47|libsystem_featureflags.dylib|2.00 ms	 0,1%|0 s|_os_feature_enabled_SLOWPATH|
||48|19360:48|libsystem_featureflags.dylib|2.00 ms	 0,1%|0 s|_os_feature_enabled_load|
||49|19360:49|libsystem_kernel.dylib|2.00 ms	 0,1%|0 s|open [disassembly]|
||50|19360:50|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__open [disassembly]|
||37|19520:37|UIKitCore|3.00 ms	 0,1%|0 s|-[UIWindow initWithWindowScene:]|
||38|19520:38|UIKitCore|3.00 ms	 0,1%|0 s|-[UIWindow _initWithFrame:debugName:windowScene:]|
||39|19520:39|UIKitCore|3.00 ms	 0,1%|0 s|-[UIWindow _commonInitDebugName:uiScene:]|
||40|19520:40|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView(Dragging) addInteraction:]|
||41|19520:41|UIKitCore|2.00 ms	 0,1%|0 s|_setInteractionView|
||42|19520:42|UIKitCore|2.00 ms	 0,1%|0 s|0x1c527cdf8 (UIKitCore +0x1785e5b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||43|19520:43|UIKitCore|2.00 ms	 0,1%|0 s|0x1c527d844 (UIKitCore +0x1786907) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||44|19520:44|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_print_unlocked<A, B>(_:_:)|
||45|19520:45|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_dynamicCast|
||46|19520:46|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||47|19520:47|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCastToConstrainedOpaqueExistential(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||48|19520:48|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_conformsToProtocols(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetExistentialTypeMetadata<swift::InProcess> const*, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||49|19520:49|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocolInContext(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||50|19520:50|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||51|19520:51|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||52|19520:52|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||36|18760:36|SwiftUI|9.00 ms	 0,3%|0 s|SceneList.Item.identifyingDescription.getter|
||37|18760:37|libswiftCore.dylib|9.00 ms	 0,3%|0 s|_print_unlocked<A, B>(_:_:)|
||38|18960:38|libswiftCore.dylib|7.00 ms	 0,2%|0 s|_adHocPrint_unlocked<A, B>(_:_:_:isDebugPrint:)|
||39|18960:39|libswiftCore.dylib|6.00 ms	 0,2%|0 s|_debugPrint_unlocked<A, B>(_:_:)|
||40|19120:40|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_adHocPrint_unlocked<A, B>(_:_:_:isDebugPrint:)|
||41|19120:41|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_debugPrint_unlocked<A, B>(_:_:)|
||42|19120:42|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_dynamicCast|
||43|19120:43|libswiftCore.dylib|4.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||44|19120:44|libswiftCore.dylib|4.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||45|19120:45|libswiftCore.dylib|3.00 ms	 0,1%|0 s|tryCastToConstrainedOpaqueExistential(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||46|19120:46|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_conformsToProtocols(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetExistentialTypeMetadata<swift::InProcess> const*, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||47|19120:47|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocolInContext(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||48|19120:48|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||49|19120:49|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||50|19120:50|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||40|18960:40|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_dynamicCast|
||41|18960:41|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||42|18960:42|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||43|18960:43|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCastToConstrainedOpaqueExistential(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||44|18960:44|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_conformsToProtocols(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetExistentialTypeMetadata<swift::InProcess> const*, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||45|18960:45|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocolInContext(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||46|18960:46|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||47|18960:47|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||48|18960:48|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||38|18760:38|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_dynamicCast|
||39|18760:39|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||40|18760:40|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCastToConstrainedOpaqueExistential(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||41|18760:41|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_conformsToProtocols(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetExistentialTypeMetadata<swift::InProcess> const*, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||42|18760:42|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocolInContext(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||43|18760:43|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||44|18760:44|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||45|18760:45|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||35|19760:35|UIKitCore|13.00 ms	 0,4%|0 s|-[UIWindow _mainQueue_makeKeyAndVisible]|
||36|19760:36|UIKitCore|13.00 ms	 0,4%|0 s|-[UIWindow _setHidden:forced:]|
||37|19760:37|UIKitCore|13.00 ms	 0,4%|0 s|-[UIWindow _updateLayerOrderingAndSetLayerHidden:actionBlock:]|
||38|19880:38|UIKitCore|8.00 ms	 0,2%|0 s|-[UIWindow addRootViewControllerViewIfPossible]|
||39|19880:39|UIKitCore|6.00 ms	 0,2%|0 s|-[UIPresentationController _presentWithAnimationController:inWindow:interactionController:animated:handoffData:]|
||40|19880:40|UIKitCore|6.00 ms	 0,2%|0 s|-[UIPresentationController runTransitionForCurrentStateAnimated:handoffData:]|
||41|19880:41|UIKitCore|6.00 ms	 0,2%|0 s|+[UIPresentationController _scheduleTransition:]|
||42|19880:42|UIKitCore|6.00 ms	 0,2%|0 s|__77-[UIPresentationController runTransitionForCurrentStateAnimated:handoffData:]_block_invoke_3|
||43|19920:43|UIKitCore|4.00 ms	 0,1%|0 s|_UIViewControllerTransitioningRunCustomTransitionWithRequest|
||44|19920:44|UIKitCore|4.00 ms	 0,1%|0 s|+[UIView(Animation) _setAlongsideAnimations:toRunByEndOfBlock:animated:]|
||45|19920:45|UIKitCore|4.00 ms	 0,1%|0 s|___UIViewControllerTransitioningRunCustomTransitionWithRequest_block_invoke_2|
||46|19920:46|UIKitCore|4.00 ms	 0,1%|0 s|+[UIKeyboardSceneDelegate _pinInputViewsForKeyboardSceneDelegate:onBehalfOfResponder:duringBlock:]|
||47|19920:47|UIKitCore|4.00 ms	 0,1%|0 s|___UIViewControllerTransitioningRunCustomTransitionWithRequest_block_invoke_3|
||48|19920:48|UIKitCore|4.00 ms	 0,1%|0 s|-[UIViewControllerBuiltinTransitionViewAnimator animateTransition:]|
||49|19920:49|UIKitCore|4.00 ms	 0,1%|0 s|-[UIView(Internal) _addSubview:positioned:relativeTo:]|
||50|19920:50|UIKitCore|4.00 ms	 0,1%|0 s|-[UIView _postMovedFromSuperview:]|
||51|19920:51|UIKitCore|4.00 ms	 0,1%|0 s|__45-[UIView(Hierarchy) _postMovedFromSuperview:]_block_invoke|
||52|19920:52|UIKitCore|4.00 ms	 0,1%|0 s|-[UIView(Internal) _didMoveFromWindow:toWindow:]|
||53|19920:53|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView _updateTraitsIfNeededWithBehavior:]|
||54|19920:54|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView _updateTraitCollectionAndProcessChangesWithBehavior:previousCollection:]|
||55|19920:55|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView _processChangesFromOldTraits:toCurrentTraits:withBehavior:]|
||56|19920:56|UIKitCore|2.00 ms	 0,1%|0 s|_UICreateTraitCollectionChangeDescription|
||57|19920:57|UIKitCore|2.00 ms	 0,1%|0 s|-[UITraitCollection _createTraitTokenSetForChangesFromTraitCollection:]|
||58|19920:58|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4f526b0 (UIKitCore +0x145b6e7) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||59|19920:59|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4f52450 (UIKitCore +0x145b63b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||60|19920:60|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4f56074 (UIKitCore +0x145f1a7) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||53|20040:53|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView(Internal) _didMoveFromWindow:toWindow:]|
||54|20040:54|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView _updateTraitsIfNeededWithBehavior:]|
||55|20040:55|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView _updateTraitCollectionAndProcessChangesWithBehavior:previousCollection:]|
||56|20040:56|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView _processChangesFromOldTraits:toCurrentTraits:withBehavior:]|
||57|20040:57|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView _wrappedProcessTraitChanges:withBehavior:]|
||58|20040:58|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView _traitCollectionDidChangeInternal:]|
||59|20040:59|SwiftUI|2.00 ms	 0,1%|0 s|@objc _UIHostingView.traitCollectionDidChange(_:)|
||60|20040:60|SwiftUI|2.00 ms	 0,1%|0 s|_UIHostingView.traitCollectionDidChange(_:)|
||61|20040:61|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4fb2718 (UIKitCore +0x14bb8fb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||62|20040:62|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_once_callout|
||63|20040:63|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||64|20040:64|UIKitCore|2.00 ms	 0,1%|0 s|0x1c4fb232c (UIKitCore +0x14bb38b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||65|20040:65|Foundation|2.00 ms	 0,1%|0 s|-[NSUserDefaults(NSUserDefaults) objectForKey:]|
||66|20040:66|CoreFoundation|2.00 ms	 0,1%|0 s|_CFPreferencesCopyAppValueWithContainerAndConfiguration|
||67|20040:67|CoreFoundation|2.00 ms	 0,1%|0 s|-[_CFXPreferences copyAppValueForKey:identifier:container:configurationURL:]|
||68|20040:68|CoreFoundation|2.00 ms	 0,1%|0 s|-[_CFXPreferences withSearchListForIdentifier:container:cloudConfigurationURL:perform:]|
||69|20040:69|CoreFoundation|2.00 ms	 0,1%|0 s|normalizeQuintuplet|
||70|20040:70|CoreFoundation|2.00 ms	 0,1%|0 s|__108-[_CFXPreferences(SearchListAdditions) withSearchListForIdentifier:container:cloudConfigurationURL:perform:]_block_invoke|
||71|20040:71|CoreFoundation|2.00 ms	 0,1%|0 s|__76-[_CFXPreferences copyAppValueForKey:identifier:container:configurationURL:]_block_invoke|
||72|20040:72|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSource copyValueForKey:]|
||73|20040:73|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_copyValueForKey:]|
||74|20040:74|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_getDictionary:]|
||75|20040:75|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_generationCountFromListOfSources:count:]|
||76|20040:76|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource createRequestNewContentMessageForDaemon:]|
||77|20040:77|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsPlistSource createRequestNewContentMessageForDaemon:]|
||78|20040:78|CoreFoundation|2.00 ms	 0,1%|0 s|__62-[CFPrefsPlistSource createRequestNewContentMessageForDaemon:]_block_invoke|
||79|20040:79|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsPlistSource createSynchronizeMessage]|
||80|20040:80|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsPlistSource createSynchronizeMessage].cold.2|
||81|20040:81|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsPlistSource _isSharedInTheiOSSimulator]|
||43|19880:43|UIKitCore|2.00 ms	 0,1%|0 s|__80-[UIPresentationController _initViewHierarchyForPresentationSuperview:inWindow:]_block_invoke|
||38|19760:38|UIKitCore|4.00 ms	 0,1%|0 s|-[UIWindowScene _windowUpdatedVisibility:]|
||39|19760:39|UIKitCore|4.00 ms	 0,1%|0 s|-[_UIContextBinder attachBindable:]|
||40|19760:40|UIKitCore|4.00 ms	 0,1%|0 s|-[_UIContextBinder _contextForBindable:]|
||41|19760:41|UIKitCore|4.00 ms	 0,1%|0 s|+[_UIContextBinder createContextForBindable:withSubstrate:]|
||42|19760:42|UIKitCore|4.00 ms	 0,1%|0 s|__UIKIT_IS_REQUESTING_A_CACONTEXT_FROM_COREANIMATION|
||43|19760:43|QuartzCore|4.00 ms	 0,1%|0 s|+[CAContext remoteContextWithOptions:]|
||44|19760:44|QuartzCore|4.00 ms	 0,1%|0 s|-[CAContext initRemoteWithOptions:]|
||45|19760:45|QuartzCore|3.00 ms	 0,1%|0 s|CA::Context::connect_remote()|
||46|19760:46|QuartzCore|2.00 ms	 0,1%|0 s|CA::Context::connect_remote(unsigned int)|
||47|19760:47|QuartzCore|2.00 ms	 0,1%|0 s|ir_rendering_allowed(__CFDictionary const*)|
||48|19760:48|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_once_callout|
||49|19760:49|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||50|19760:50|QuartzCore|2.00 ms	 0,1%|0 s|invocation function for block in ir_rendering_allowed(__CFDictionary const*)|
||51|19760:51|CoreFoundation|2.00 ms	 0,1%|0 s|_CFPreferencesCopyAppValueWithContainerAndConfiguration|
||52|19760:52|CoreFoundation|2.00 ms	 0,1%|0 s|-[_CFXPreferences copyAppValueForKey:identifier:container:configurationURL:]|
||53|19760:53|CoreFoundation|2.00 ms	 0,1%|0 s|-[_CFXPreferences withSearchListForIdentifier:container:cloudConfigurationURL:perform:]|
||54|19760:54|CoreFoundation|2.00 ms	 0,1%|0 s|normalizeQuintuplet|
||55|19760:55|CoreFoundation|2.00 ms	 0,1%|0 s|__108-[_CFXPreferences(SearchListAdditions) withSearchListForIdentifier:container:cloudConfigurationURL:perform:]_block_invoke|
||56|19760:56|CoreFoundation|2.00 ms	 0,1%|0 s|__76-[_CFXPreferences copyAppValueForKey:identifier:container:configurationURL:]_block_invoke|
||57|19760:57|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSource copyValueForKey:]|
||58|19760:58|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_copyValueForKey:]|
||59|19760:59|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_getDictionary:]|
||35|20160:35|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindow _makeKeyWindowIgnoringOldKeyWindow:transferringScenes:]|
||36|20160:36|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene _pushKeyWindow:ignoringOldKeyWindow:]|
||37|20160:37|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene _evaluateSceneKeyWindowForWindowMadeKey:consideringVisibility:findingNewKeyWindowIfNeeded:ignoringOldKeyWindow:forReason:]|
||33|18120:33|CoreFoundation|15.00 ms	 0,4%|0 s|-[__NSDictionaryM enumerateKeysAndObjectsWithOptions:usingBlock:]|
||34|18120:34|CoreFoundation|15.00 ms	 0,4%|0 s|__NSDICTIONARY_IS_CALLING_OUT_TO_A_BLOCK__|
||35|18120:35|UIKitCore|15.00 ms	 0,4%|0 s|__66+[UIScene _sceneForFBSScene:create:withSession:connectionOptions:]_block_invoke_3|
||36|18120:36|UIKitCore|12.00 ms	 0,3%|0 s|-[UIWindowScene _registerSceneComponent:forKey:]|
||37|18120:37|UIKitCore|8.00 ms	 0,2%|0 s|0x1c511dc70 (UIKitCore +0x1626cab) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||38|18120:38|UIKitCore|8.00 ms	 0,2%|0 s|+[_UIIntelligentAssistantAvailability sharedAvailability]|
||39|18120:39|libdispatch.dylib|8.00 ms	 0,2%|0 s|_dispatch_once_callout|
||40|18120:40|libdispatch.dylib|8.00 ms	 0,2%|0 s|_dispatch_client_callout|
||41|18120:41|UIKitCore|8.00 ms	 0,2%|0 s|__57+[_UIIntelligentAssistantAvailability sharedAvailability]_block_invoke|
||42|18120:42|UIKitCore|8.00 ms	 0,2%|0 s|-[_UIIntelligentAssistantAvailability init]|
||43|18120:43|UIKitCore|8.00 ms	 0,2%|0 s|-[_UIIntelligentAssistantAvailability _computeAvailable]|
||44|18120:44|GenerativeModels|7.00 ms	 0,2%|0 s|0x1c675e9ac (GenerativeModels +0x4c9b7) <1953D7B3-AEE9-391A-8E20-8CD0400244E3>|
||45|18120:45|GenerativeModels|7.00 ms	 0,2%|0 s|0x1c6757560 (GenerativeModels +0x4558f) <1953D7B3-AEE9-391A-8E20-8CD0400244E3>|
||46|18120:46|GenerativeModels|7.00 ms	 0,2%|0 s|0x1c6755ec0 (GenerativeModels +0x44003) <1953D7B3-AEE9-391A-8E20-8CD0400244E3>|
||47|18120:47|GenerativeModels|7.00 ms	 0,2%|0 s|0x1c6756678 (GenerativeModels +0x448db) <1953D7B3-AEE9-391A-8E20-8CD0400244E3>|
||48|18120:48|libswiftCore.dylib|3.00 ms	 0,1%|0 s|String.init<A>(describing:)|
||49|18120:49|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_dynamicCast|
||50|18120:50|libswiftCore.dylib|3.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||51|18120:51|libswiftCore.dylib|3.00 ms	 0,1%|0 s|tryCastToConstrainedOpaqueExistential(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||52|18120:52|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_conformsToProtocols(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetExistentialTypeMetadata<swift::InProcess> const*, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||53|18120:53|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocolInContext(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||54|18120:54|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||55|18120:55|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||56|18120:56|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||48|18200:48|libswiftCore.dylib|2.00 ms	 0,1%|0 s|Array.description.getter|
||49|18200:49|libswiftCore.dylib|2.00 ms	 0,1%|0 s|specialized _debugPrint<A>(_:separator:terminator:to:)|
||50|18200:50|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_debugPrint_unlocked<A, B>(_:_:)|
||51|18200:51|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_dynamicCast|
||52|18200:52|libswiftCore.dylib|2.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||37|18280:37|UIKitCore|3.00 ms	 0,1%|0 s|-[UIWindowScene _componentDidUpdateTraitOverrides:]|
||38|18280:38|UIKitCore|3.00 ms	 0,1%|0 s|-[UIWindowScene _updateSceneTraitsAndPushTraitsToScreen:callParentWillTransitionToTraitCollection:]|
||39|18280:39|UIKitCore|2.00 ms	 0,1%|0 s|-[UIScene _updateSceneTraitsAndPushTraitsToScreen:callParentWillTransitionToTraitCollection:]|
||40|18280:40|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl|
||41|18280:41|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log|
||42|18280:42|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||43|18280:43|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_stream|
||44|18280:44|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_activity_stream_reflect|
||33|18600:33|UIKitCore|5.00 ms	 0,1%|0 s|-[UIScene _initializeSceneComponents]|
||34|18600:34|UIKitCore|5.00 ms	 0,1%|0 s|__UISceneAccessClassComponentArray|
||35|18600:35|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_sync_invoke_and_complete|
||36|18600:36|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_client_callout|
||37|18600:37|UIKitCore|5.00 ms	 0,1%|0 s|__37-[UIScene _initializeSceneComponents]_block_invoke|
||38|18600:38|UIKitCore|5.00 ms	 0,1%|0 s|-[UIKeyboardSceneDelegate initWithScene:]|
||39|18600:39|UIKitCore|5.00 ms	 0,1%|0 s|-[_UIKeyboardFocusAssistant _configureEventDeliveryPolicyObserver]|
||40|18600:40|UIKitCore|3.00 ms	 0,1%|0 s|-[_UIKeyboardFocusAssistant _handleObserverDeliveryPolicyDidChange]|
||41|18600:41|BaseBoard|3.00 ms	 0,1%|0 s|BSDispatchMain|
||42|18600:42|UIKitCore|3.00 ms	 0,1%|0 s|__67-[_UIKeyboardFocusAssistant _handleObserverDeliveryPolicyDidChange]_block_invoke|
||43|18600:43|UIKitCore|3.00 ms	 0,1%|0 s|-[UIKeyboardSceneDelegate keyboardFocusChanged:]|
||44|18600:44|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIRemoteKeyboards prepareToMoveKeyboard:withIAV:isIAVRelevant:showing:notifyRemote:forScene:]|
||45|18600:45|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIRemoteKeyboards _usesInvisibleKeyboardBehindWTUI]|
||46|18600:46|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIRemoteKeyboards _isWritingToolsHandlingKeyboardTracking]|
||47|18600:47|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_once_callout|
||48|18600:48|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||49|18600:49|UIKitCore|2.00 ms	 0,1%|0 s|__61-[_UIRemoteKeyboards _isWritingToolsHandlingKeyboardTracking]_block_invoke|
||33|18680:33|Foundation|3.00 ms	 0,1%|0 s|-[NSNotificationCenter postNotificationName:object:userInfo:]|
||34|18680:34|CoreFoundation|3.00 ms	 0,1%|0 s|_CFXNotificationPost|
||35|18680:35|CoreFoundation|3.00 ms	 0,1%|0 s|_CFXRegistrationPost|
||36|18680:36|CoreFoundation|3.00 ms	 0,1%|0 s|___CFXRegistrationPost_block_invoke|
||37|18680:37|CoreFoundation|3.00 ms	 0,1%|0 s|__CFNOTIFICATIONCENTER_IS_CALLING_OUT_TO_AN_OBSERVER__|
||38|18680:38|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIWindowSceneTraitOverrideHandle _handleUISceneRealizationNotification:]|
||39|18680:39|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIWindowSceneTraitOverrideHandle _setupProviderForUIWindowScene:]|
||40|18680:40|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene _registerSceneComponent:forKey:]|
||41|18680:41|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene _componentDidUpdateTraitOverrides:]|
||42|18680:42|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene _updateSceneTraitsAndPushTraitsToScreen:callParentWillTransitionToTraitCollection:]|
||33|17800:33|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene initWithSession:connectionOptions:]|
||34|17800:34|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene _computeMetrics:withTransitionContext:]|
||35|17800:35|UIKitCore|2.00 ms	 0,1%|0 s|-[UIWindowScene _computeTraitCollectionAndCoordinateSpaceForcingDelegateCallback:withAction:]|
||32|17640:32|UIKitCore|2.00 ms	 0,1%|0 s|-[UIApplication(SessionAndConfigurationInternal) _openSessionForPersistentIdentifier:]|
||33|17640:33|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_once_callout|
||34|17640:34|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||35|17640:35|UIKitCore|2.00 ms	 0,1%|0 s|___UIApplicationSceneSessionSet_block_invoke|
||36|17640:36|UIKitCore|2.00 ms	 0,1%|0 s|+[_UISceneUserActivityManager _knownSceneSessionMap]|
||37|17640:37|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_lane_barrier_sync_invoke_and_complete|
||38|17640:38|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||39|17640:39|UIKitCore|2.00 ms	 0,1%|0 s|__52+[_UISceneUserActivityManager _knownSceneSessionMap]_block_invoke|
||40|17640:40|UIKitCore|2.00 ms	 0,1%|0 s|_queue_ensureExistenceOfKnownSceneSessionMap|
||41|17640:41|Foundation|2.00 ms	 0,1%|0 s|+[NSData(NSData) dataWithContentsOfURL:options:error:]|
||42|17640:42|Foundation|2.00 ms	 0,1%|0 s|-[NSData(NSData) initWithContentsOfFile:options:maxLength:error:]|
||43|17640:43|Foundation|2.00 ms	 0,1%|0 s|@objc static NSData._readBytes(fromPath:maxLength:bytes:length:didMap:options:reportProgress:)|
||44|17640:44|Foundation|2.00 ms	 0,1%|0 s|specialized static NSData._readBytes(fromPath:maxLength:bytes:length:didMap:options:reportProgress:)|
||45|17640:45|Foundation|2.00 ms	 0,1%|0 s|specialized readBytesFromFile<A>(path:reportProgress:maxLength:options:attributesToRead:attributes:)|
||32|17720:32|SwiftUI|2.00 ms	 0,1%|0 s|@objc AppDelegate.application(_:configurationForConnecting:options:)|
||33|17720:33|SwiftUI|2.00 ms	 0,1%|0 s|specialized AppDelegate.application(_:configurationForConnecting:options:)|
||34|17720:34|SwiftUICore|2.00 ms	 0,1%|0 s|UpdateGroup.ensure<A>(_:)|
||35|17720:35|SwiftUI|2.00 ms	 0,1%|0 s|partial apply for closure #1 in closure #1 in AppDelegate.application(_:configurationForConnecting:options:)|
||36|17720:36|SwiftUI|2.00 ms	 0,1%|0 s|closure #1 in closure #1 in AppDelegate.application(_:configurationForConnecting:options:)|
||37|17720:37|SwiftUI|2.00 ms	 0,1%|0 s|AppGraph.sceneList(namespace:flush:)|
||38|17720:38|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||39|17720:39|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::value_ref(AG::AttributeID, unsigned int, AGSwiftMetadata const*, unsigned char&)|
||40|17720:40|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||41|17720:41|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||42|17720:42|SwiftUI|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|17720:43|SwiftUI|2.00 ms	 0,1%|0 s|WriteSceneList.updateValue()|
||44|17720:44|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||45|17720:45|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||46|17720:46|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||47|17720:47|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||48|17720:48|SwiftUI|2.00 ms	 0,1%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|17720:49|SwiftUI|2.00 ms	 0,1%|0 s|WindowSceneList.MakeList.updateValue()|
||50|17720:50|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||51|17720:51|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||52|17720:52|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||53|17720:53|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||31|20400:31|UIKitCore|4.00 ms	 0,1%|0 s|-[UIScene scene:didUpdateWithDiff:transitionContext:completion:]|
||32|20400:32|UIKitCore|4.00 ms	 0,1%|0 s|-[UIScene _emitSceneSettingsUpdateResponseForCompletion:afterSceneUpdateWork:]|
||33|20400:33|UIKitCore|4.00 ms	 0,1%|1.00 ms|__64-[UIScene scene:didUpdateWithDiff:transitionContext:completion:]_block_invoke.237|
||34|20320:34|UIKitCore|3.00 ms	 0,1%|0 s|-[_UIWindowSceneFBSSceneTransitionContextDrivenLifecycleSettingsDiffAction _performActionsForUIScene:withUpdatedFBSScene:settingsDiff:fromSettings:transitionContext:lifecycleActionType:]|
||35|20320:35|UIKitCore|3.00 ms	 0,1%|0 s|_UISceneSettingsDiffActionPerformChangesWithTransitionContextAndCompletion|
||36|20320:36|UIKitCore|3.00 ms	 0,1%|0 s|+[BSAnimationSettings(UIKit) tryAnimatingWithSettings:fromCurrentState:actions:completion:]|
||37|20320:37|UIKitCore|3.00 ms	 0,1%|0 s|__186-[_UIWindowSceneFBSSceneTransitionContextDrivenLifecycleSettingsDiffAction _performActionsForUIScene:withUpdatedFBSScene:settingsDiff:fromSettings:transitionContext:lifecycleActionType:]_block_invoke|
||38|20320:38|UIKitCore|2.00 ms	 0,1%|0 s|___UISceneLifecycleSettingsUpdateBlockWithSceneAndTransitionContext_block_invoke|
||39|20320:39|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIWindowSceneFBSSceneLifecycleMonitor transitionToTargetState:fromState:withTransitionContext:preparations:]|
||40|20320:40|UIKitCore|2.00 ms	 0,1%|0 s|___UISceneLifecycleSettingsUpdateBlockWithSceneAndTransitionContext_block_invoke_2|
||41|20320:41|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIHDRUsageCoordinatorSceneComponent _invalidateTraitOverrides]|
||29|20680:29|FrontBoardServices|7.00 ms	 0,2%|0 s|-[FBSSceneObserver scene:didUpdateSettings:]|
||30|20680:30|UIKitCore|3.00 ms	 0,1%|0 s|-[_UISceneLayoutPreferencesController scene:didUpdateSettings:]|
||31|20680:31|FrontBoardServices|3.00 ms	 0,1%|0 s|FBSSettingForSelector|
||32|20680:32|FrontBoardServices|3.00 ms	 0,1%|0 s|FBSSettingForLegacySelector|
||33|20680:33|FrontBoardServices|3.00 ms	 0,1%|0 s|FBSIngestSubclassProperties|
||34|20680:34|FrontBoardServices|3.00 ms	 0,1%|0 s|__FBSIngestSubclassProperties_block_invoke|
||35|20680:35|FrontBoardServices|3.00 ms	 0,1%|0 s|_ingestPropertiesFromSettingsSubclass|
||22|26520:22|FrontBoardServices|8.00 ms	 0,2%|0 s|__94-[FBSWorkspaceScenesClient _queue_updateScene:withSettings:diff:transitionContext:completion:]_block_invoke_2|
||23|26520:23|FrontBoardServices|8.00 ms	 0,2%|0 s|__94-[FBSWorkspaceScenesClient _queue_updateScene:withSettings:diff:transitionContext:completion:]_block_invoke_2.cold.1|
||24|26520:24|FrontBoardServices|8.00 ms	 0,2%|0 s|-[FBSScene updater:didUpdateSettings:withDiff:transitionContext:completion:]|
||25|26520:25|FrontBoardServices|8.00 ms	 0,2%|0 s|-[FBSScene _callOutQueue_maybeCoalesceClientSettingsUpdates:]|
||26|26520:26|FrontBoardServices|8.00 ms	 0,2%|0 s|__76-[FBSScene updater:didUpdateSettings:withDiff:transitionContext:completion:]_block_invoke.111|
||27|26520:27|UIKitCore|5.00 ms	 0,1%|0 s|-[UIApplicationSceneClientAgent scene:handleEvent:withCompletion:]|
||28|26520:28|UIKitCore|5.00 ms	 0,1%|0 s|-[UIScene scene:didUpdateWithDiff:transitionContext:completion:]|
||29|26520:29|UIKitCore|5.00 ms	 0,1%|0 s|-[UIScene _emitSceneSettingsUpdateResponseForCompletion:afterSceneUpdateWork:]|
||30|26520:30|UIKitCore|5.00 ms	 0,1%|0 s|__64-[UIScene scene:didUpdateWithDiff:transitionContext:completion:]_block_invoke.237|
||31|26520:31|UIKitCore|3.00 ms	 0,1%|0 s|-[_UIWindowSceneFBSSceneTransitionContextDrivenLifecycleSettingsDiffAction _performActionsForUIScene:withUpdatedFBSScene:settingsDiff:fromSettings:transitionContext:lifecycleActionType:]|
||32|26520:32|UIKitCore|3.00 ms	 0,1%|0 s|_UISceneSettingsDiffActionPerformChangesWithTransitionContextAndCompletion|
||33|26520:33|UIKitCore|3.00 ms	 0,1%|0 s|+[BSAnimationSettings(UIKit) tryAnimatingWithSettings:fromCurrentState:actions:completion:]|
||34|26520:34|UIKitCore|3.00 ms	 0,1%|0 s|__186-[_UIWindowSceneFBSSceneTransitionContextDrivenLifecycleSettingsDiffAction _performActionsForUIScene:withUpdatedFBSScene:settingsDiff:fromSettings:transitionContext:lifecycleActionType:]_block_invoke|
||35|26520:35|UIKitCore|2.00 ms	 0,1%|0 s|-[_UISceneLifecycleMultiplexer uiScene:transitionedFromState:withTransitionContext:]|
||36|26520:36|UIKitCore|2.00 ms	 0,1%|0 s|-[_UISceneLifecycleMultiplexer _evalTransitionToSettings:fromSettings:forceExit:withTransitionStore:]|
||37|26520:37|UIKitCore|2.00 ms	 0,1%|0 s|-[_UISceneLifecycleMultiplexer _performBlock:withApplicationOfDeactivationReasons:fromReasons:]|
||38|26520:38|UIKitCore|2.00 ms	 0,1%|0 s|__101-[_UISceneLifecycleMultiplexer _evalTransitionToSettings:fromSettings:forceExit:withTransitionStore:]_block_invoke|
||39|26520:39|UIKitCore|2.00 ms	 0,1%|0 s|_UIScenePerformActionsWithLifecycleActionMask|
||40|26520:40|UIKitCore|2.00 ms	 0,1%|0 s|__101-[_UISceneLifecycleMultiplexer _evalTransitionToSettings:fromSettings:forceExit:withTransitionStore:]_block_invoke_2|
||41|26520:41|Foundation|2.00 ms	 0,1%|0 s|-[NSNotificationCenter postNotificationName:object:userInfo:]|
||42|26520:42|CoreFoundation|2.00 ms	 0,1%|0 s|_CFXNotificationPost|
||43|26520:43|CoreFoundation|2.00 ms	 0,1%|0 s|_CFXRegistrationPost|
||44|26520:44|CoreFoundation|2.00 ms	 0,1%|0 s|___CFXRegistrationPost_block_invoke|
||45|26520:45|CoreFoundation|2.00 ms	 0,1%|0 s|__CFNOTIFICATIONCENTER_IS_CALLING_OUT_TO_AN_OBSERVER__|
||46|26520:46|UIKitCore|2.00 ms	 0,1%|0 s|-[UIViewController _updateLayoutForStatusBarAndInterfaceOrientation]|
||17|73000:17|UpdateCycle|72.00 ms	 2,0%|0 s|UC::DriverCore::continueProcessing()|
||18|73000:18|UIKitCore|70.00 ms	 2,0%|0 s|schedulerStepScheduledMainSectionContinue|
||19|73000:19|UIKitCore|68.00 ms	 1,9%|0 s|_UIUpdateSequenceRunNext|
||20|73240:20|UIKitCore|49.00 ms	 1,4%|0 s|__setupUpdateSequence_block_invoke_2|
||21|73240:21|UIKitCore|49.00 ms	 1,4%|0 s|_UIApplicationFlushCATransaction|
||22|16040:22|UIKitCore|39.00 ms	 1,1%|0 s|_cleanUpAfterCAFlushAndRunDeferredBlocks|
||23|16040:23|UIKitCore|39.00 ms	 1,1%|0 s|_runAfterCACommitDeferredBlocks|
||24|16040:24|UIKitCore|39.00 ms	 1,1%|0 s|-[_UIAfterCACommitQueue flush]|
||25|16040:25|UIKitCore|39.00 ms	 1,1%|0 s|-[_UIAfterCACommitBlock run]|
||26|16040:26|UIKitCore|39.00 ms	 1,1%|0 s|-[UIApplication _immediatelyUpdateSerializableKeyCommands]|
||27|16040:27|UIKitCore|37.00 ms	 1,0%|0 s|-[UIResponder _enumerateKeyboardShortcutsInChainWithOptions:usingBlock:]|
||28|16040:28|UIKitCore|37.00 ms	 1,0%|0 s|-[UIMainMenuSystem _keyCommands]|
||29|16040:29|UIKitCore|37.00 ms	 1,0%|0 s|-[UIMainMenuSystem _automaticallyRebuildIfNeeded]|
||30|16040:30|UIKitCore|37.00 ms	 1,0%|0 s|-[UIMenuSystem _newBuilderFromResponderChain:atLocation:inCoordinateSpace:]|
||31|17320:31|UIKitCore|16.00 ms	 0,5%|0 s|-[UIMainMenuSystem _buildMenuWithBuilder:fromResponderChain:atLocation:inCoordinateSpace:]|
||32|17320:32|UIKitCore|16.00 ms	 0,5%|0 s|-[UIMenuSystem _buildMenuWithBuilder:fromResponderChain:atLocation:inCoordinateSpace:]|
||33|17320:33|SwiftUI|16.00 ms	 0,5%|0 s|@objc AppDelegate.buildMenu(with:)|
||34|17320:34|SwiftUI|15.00 ms	 0,4%|0 s|AppDelegate.buildMenu(with:)|
||35|17320:35|SwiftUI|15.00 ms	 0,4%|0 s|UIKitMainMenuController.buildMenu(with:)|
||36|17080:36|SwiftUI|10.00 ms	 0,3%|0 s|_ResolvedCommands.mainMenuItems(env:)|
||37|17080:37|SwiftUICore|7.00 ms	 0,2%|0 s|Text.resolveString(in:with:idiom:stableDate:)|
||38|17080:38|SwiftUICore|7.00 ms	 0,2%|0 s|LocalizedTextStorage.resolve<A>(into:in:with:stableDate:)|
||39|17080:39|SwiftUICore|7.00 ms	 0,2%|0 s|LocalizedStringKey.resolve<A>(into:in:options:table:bundle:stableDate:)|
||40|17080:40|SwiftUICore|7.00 ms	 0,2%|0 s|_LocalizeAttributedString|
||41|17080:41|Foundation|7.00 ms	 0,2%|0 s|-[NSBundle localizedAttributedStringForKey:value:table:localization:]|
||42|16920:42|CoreFoundation|3.00 ms	 0,1%|0 s|_CFBundleCopyLocalizedStringForLocalizationTableURLAndMarkdownOption|
||43|16920:43|CoreFoundation|3.00 ms	 0,1%|0 s|_copyStringTable|
||44|16920:44|CoreFoundation|2.00 ms	 0,1%|0 s|_CFBundleGetStringsSources|
||42|17080:42|Foundation|3.00 ms	 0,1%|0 s|_NSStringCreateByParsingMarkdownAndOptionallyInflecting|
||43|17080:43|Foundation|3.00 ms	 0,1%|0 s|-[NSAttributedString(_NSAttributedStringFromMarkdown) initWithMarkdownString:options:baseURL:error:]|
||44|17080:44|Foundation|3.00 ms	 0,1%|0 s|newAttributedStringFromMarkdown|
||45|17080:45|Foundation|3.00 ms	 0,1%|0 s|_NSAttributedStringFromMarkdownWithCreator|
||36|17320:36|SwiftUI|4.00 ms	 0,1%|0 s|MainMenuItemCoordinator.updateIfNeeded()|
||37|17320:37|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||38|17320:38|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||39|17320:39|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraph.updateOutputs(at:)|
||40|17320:40|SwiftUICore|2.00 ms	 0,1%|0 s|GraphHost.runTransaction()|
||41|17320:41|SwiftUICore|2.00 ms	 0,1%|0 s|GraphHost.instantiateIfNeeded()|
||42|17320:42|SwiftUICore|2.00 ms	 0,1%|0 s|GraphHost.instantiate()|
||43|17320:43|SwiftUICore|2.00 ms	 0,1%|0 s|ViewGraph.instantiateOutputs()|
||44|17320:44|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in ViewGraph.instantiateOutputs()|
||45|17320:45|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||46|17320:46|SwiftUICore|2.00 ms	 0,1%|0 s|specialized closure #1 in closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||47|17320:47|SwiftUICore|2.00 ms	 0,1%|0 s|static View._makeView(view:inputs:)|
||48|17320:48|SwiftUICore|2.00 ms	 0,1%|0 s|static View.makeView(view:inputs:)|
||31|16040:31|UIKitCore|13.00 ms	 0,4%|0 s|-[UIMainMenuSystem _defaultRootMenuChildren]|
||32|16120:32|UIKitCore|10.00 ms	 0,3%|0 s|+[UICommand(DefaultCommands) _defaultCommandForAction:]|
||33|16120:33|UIKitCore|10.00 ms	 0,3%|0 s|-[_UIDefaultCommands defaultCommandForAction:wantsCopy:]|
||34|16120:34|UIKitCore|9.00 ms	 0,3%|0 s|-[_UIDefaultCommands fixedDefaultCommands]|
||35|16280:35|UIKitCore|4.00 ms	 0,1%|0 s|0x1c52d85f8 (UIKitCore +0x17e161f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||36|16280:36|UIFoundation|4.00 ms	 0,1%|0 s|-[UIFontDescriptor fontDescriptorWithSymbolicTraits:mask:]|
||37|16280:37|CoreText|4.00 ms	 0,1%|0 s|CTFontDescriptorCreateCopyWithSymbolicTraits|
||38|16280:38|CoreText|3.00 ms	 0,1%|0 s|TDescriptor::InitBaseFont(unsigned long, double)|
||39|16280:39|CoreText|3.00 ms	 0,1%|0 s|TDescriptor::CreateMatchingDescriptorInternal(__CFSet const*, unsigned long) const|
||40|16280:40|CoreText|3.00 ms	 0,1%|0 s|TDescriptorSource::TDescriptorSource()|
||41|16280:41|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_once_callout|
||42|16280:42|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||43|16280:43|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_once_callout|
||44|16280:44|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||45|16280:45|CoreText|3.00 ms	 0,1%|0 s|EnsureGSFontInitialized()::$_0::__invoke(void*)|
||46|16280:46|CoreGraphics|3.00 ms	 0,1%|0 s|CGFontCreateWithFontName|
||47|16280:47|CoreGraphics|3.00 ms	 0,1%|0 s|initialize_font_database_once|
||48|16280:48|libGSFont.dylib|3.00 ms	 0,1%|0 s|Initialize|
||49|16280:49|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_once_callout|
||50|16280:50|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||51|16280:51|libGSFont.dylib|3.00 ms	 0,1%|0 s|__Initialize_block_invoke|
||52|16280:52|libGSFont.dylib|2.00 ms	 0,1%|0 s|FixFontPathsForSimulator|
||35|16120:35|UIKitCore|3.00 ms	 0,1%|0 s|_UINSLocalizedStringWithDefaultValue|
||36|16120:36|Foundation|3.00 ms	 0,1%|0 s|-[NSBundle localizedStringForKey:value:table:]|
||37|16120:37|CoreFoundation|3.00 ms	 0,1%|0 s|CFBundleCopyLocalizedStringForLocalization|
||38|16120:38|CoreFoundation|3.00 ms	 0,1%|0 s|_CFBundleCopyLocalizedStringForLocalizationTableURLAndMarkdownOption|
||39|16120:39|CoreFoundation|3.00 ms	 0,1%|0 s|_copyStringTable|
||35|16440:35|UIKitCore|2.00 ms	 0,1%|0 s|0x1c52d8668 (UIKitCore +0x17e168f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||36|16440:36|UIFoundation|2.00 ms	 0,1%|0 s|-[UIFontDescriptor fontDescriptorWithSymbolicTraits:mask:]|
||37|16440:37|CoreText|2.00 ms	 0,1%|0 s|CTFontDescriptorCreateCopyWithSymbolicTraits|
||32|16040:32|UIKitCore|3.00 ms	 0,1%|0 s|-[UIApplication _supportsOpenMainMenuCommands]|
||33|16040:33|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_once_callout|
||34|16040:34|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||35|16040:35|UIKitCore|3.00 ms	 0,1%|0 s|__46-[UIApplication _supportsOpenMainMenuCommands]_block_invoke|
||36|16040:36|CoreServices|3.00 ms	 0,1%|0 s|+[LSBundleRecord bundleRecordForCurrentProcess]|
||37|16040:37|CoreServices|3.00 ms	 0,1%|0 s|+[LSBundleRecord _bundleRecordForAuditToken:checkNSBundleMainBundle:error:]|
||38|16040:38|CoreServices|2.00 ms	 0,1%|0 s|+[LSBundleRecord _getBundleRecordFinderForNode:]::$_1::__invoke(LaunchServices::Database::Context&, FSNode*, NSError* __autoreleasing*)|
||39|16040:39|CoreServices|2.00 ms	 0,1%|0 s|LaunchServices::Database::Context::_get(_LSDServiceDomain*, unsigned long)|
||40|16040:40|CoreServices|2.00 ms	 0,1%|0 s|_LSContextInitCommon(LSContext*, _LSDServiceDomain*, unsigned long, NSError* __autoreleasing*)|
||31|16560:31|UIKitCore|7.00 ms	 0,2%|0 s|0x1c50e8710 (UIKitCore +0x15f174b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||32|16560:32|UIKitCore|6.00 ms	 0,2%|0 s|0x1c50f11e0 (UIKitCore +0x15fa2bb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||33|16560:33|libswiftCore.dylib|6.00 ms	 0,2%|0 s|_print_unlocked<A, B>(_:_:)|
||34|16560:34|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_dynamicCast|
||35|16560:35|libswiftCore.dylib|3.00 ms	 0,1%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||36|16560:36|libswiftCore.dylib|3.00 ms	 0,1%|0 s|tryCastToConstrainedOpaqueExistential(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||37|16560:37|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_conformsToProtocols(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetExistentialTypeMetadata<swift::InProcess> const*, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||38|16560:38|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocolInContext(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||39|16560:39|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||40|16560:40|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||41|16560:41|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||34|16720:34|libswiftCore.dylib|2.00 ms	 0,1%|0 s|Mirror.init(reflecting:)|
||22|73240:22|QuartzCore|10.00 ms	 0,3%|0 s|CA::Transaction::flush_as_runloop_observer(bool)|
||23|73240:23|QuartzCore|10.00 ms	 0,3%|0 s|CA::Transaction::flush()|
||24|73240:24|QuartzCore|10.00 ms	 0,3%|0 s|CA::Transaction::commit()|
||25|73240:25|QuartzCore|10.00 ms	 0,3%|0 s|CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||26|73240:26|QuartzCore|9.00 ms	 0,3%|0 s|CA::Layer::layout_and_display_if_needed(CA::Transaction*)|
||27|72760:27|QuartzCore|7.00 ms	 0,2%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||28|72760:28|QuartzCore|7.00 ms	 0,2%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||29|72760:29|QuartzCore|7.00 ms	 0,2%|0 s|-[CALayer layoutSublayers]|
||30|72760:30|UIKitCore|7.00 ms	 0,2%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||31|72760:31|UIKitCore|3.00 ms	 0,1%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||32|72760:32|UIKitCore|3.00 ms	 0,1%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||33|72760:33|SwiftUI|3.00 ms	 0,1%|0 s|@objc _UIHostingView.layoutSubviews()|
||34|72760:34|SwiftUI|3.00 ms	 0,1%|0 s|_UIHostingView.layoutSubviews()|
||35|72760:35|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||36|72760:36|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||37|72760:37|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||38|72760:38|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraph.updateOutputs(at:)|
||39|72760:39|SwiftUICore|3.00 ms	 0,1%|0 s|GraphHost.runTransaction()|
||40|72760:40|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Subgraph::update(unsigned int)|
||41|72760:41|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||42|72760:42|SwiftUICore|3.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|72760:43|SwiftUICore|3.00 ms	 0,1%|0 s|ResolvedTextFilter.updateValue()|
||44|72760:44|SwiftUICore|3.00 ms	 0,1%|0 s|TrackerData.hasDifferentUsedValues(_:)|
||45|72760:45|SwiftUICore|3.00 ms	 0,1%|1.00 ms|Dictionary<>.compareValues(to:)|
||31|73200:31|UIKitCore|2.00 ms	 0,1%|0 s|-[UIViewController _updateContentOverlayInsetsFromParentIfNecessary]|
||32|73200:32|UIKitCore|2.00 ms	 0,1%|0 s|-[UIViewController __updateContentOverlayInsetsWithOurRect:inBoundsOfAncestorViewController:viaImmediateChildOfAncestor:]|
||33|73200:33|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationController _edgeInsetsForChildViewController:insetsAreAbsolute:]|
||34|73200:34|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationController _calculateEdgeInsetsForChildViewController:insetsAreAbsolute:]|
||27|73240:27|QuartzCore|2.00 ms	 0,1%|0 s|-[CALayer _display]|
||28|73240:28|QuartzCore|2.00 ms	 0,1%|0 s|invocation function for block in CA::Layer::display_()|
||29|73240:29|QuartzCore|2.00 ms	 0,1%|0 s|CABackingStoreUpdate_|
||20|73000:20|UIKitCore|18.00 ms	 0,5%|0 s|0x1c4fcbabc (UIKitCore +0x14d4aff) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||21|73000:21|UIKitCore|18.00 ms	 0,5%|0 s|0x1c4fcbf3c (UIKitCore +0x14d4fef) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||22|73000:22|SwiftUICore|18.00 ms	 0,5%|0 s|static ViewGraphHostUpdate.dispatchImmediately<A>(_:)|
||23|73000:23|SwiftUICore|18.00 ms	 0,5%|0 s|UpdateGroup.dispatchImmediately<A>(reason:_:)|
||24|126880:24|SwiftUICore|12.00 ms	 0,3%|0 s|UpdateGroup.end()|
||25|126880:25|SwiftUICore|12.00 ms	 0,3%|0 s|UpdateGroup.dispatchActions()|
||26|126880:26|SwiftUICore|12.00 ms	 0,3%|0 s|dispatch #1 () in UpdateGroup.dispatchActions()|
||27|126880:27|SwiftUICore|12.00 ms	 0,3%|0 s|UpdateGroup.Action.callAsFunction()|
||28|126880:28|SwiftUI|12.00 ms	 0,3%|0 s|closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
||29|126880:29|UIKitCore|12.00 ms	 0,3%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||30|126880:30|SwiftUI|12.00 ms	 0,3%|0 s|thunk for @escaping @callee_guaranteed () -> ()|
||31|126880:31|SwiftUI|12.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||32|126880:32|SwiftUI|12.00 ms	 0,3%|0 s|partial apply for closure #1 in closure #2 in UICollectionViewListCoordinatorBase.update(_:to:transaction:performDiff:)|
||33|126880:33|SwiftUI|12.00 ms	 0,3%|0 s|UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
||34|126880:34|UIKitCore|12.00 ms	 0,3%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||35|126880:35|SwiftUI|12.00 ms	 0,3%|0 s|thunk for @escaping @callee_guaranteed () -> ()|
||36|126880:36|SwiftUI|12.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||37|126880:37|SwiftUI|12.00 ms	 0,3%|0 s|partial apply for closure #4 in UICollectionViewListCoordinatorBase.performUpdates(collectionView:shouldSetEditing:)|
||38|73160:38|UIKitCore|10.00 ms	 0,3%|0 s|-[UIView(Hierarchy) layoutBelowIfNeeded]|
||39|73160:39|QuartzCore|10.00 ms	 0,3%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||40|73160:40|QuartzCore|10.00 ms	 0,3%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||41|73160:41|QuartzCore|10.00 ms	 0,3%|0 s|-[CALayer layoutSublayers]|
||42|73160:42|UIKitCore|10.00 ms	 0,3%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||43|73160:43|UIKitCore|10.00 ms	 0,3%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||44|73160:44|UIKitCore|10.00 ms	 0,3%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||45|73160:45|SwiftUI|10.00 ms	 0,3%|0 s|@objc _UIHostingView.layoutSubviews()|
||46|73160:46|SwiftUI|10.00 ms	 0,3%|0 s|_UIHostingView.layoutSubviews()|
||47|73160:47|UIKitCore|10.00 ms	 0,3%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||48|73160:48|SwiftUICore|10.00 ms	 0,3%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||49|73160:49|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||50|73160:50|SwiftUICore|10.00 ms	 0,3%|0 s|ViewGraph.updateOutputs(at:)|
||51|73160:51|SwiftUICore|9.00 ms	 0,3%|0 s|GraphHost.runTransaction()|
||52|73160:52|AttributeGraph|9.00 ms	 0,3%|0 s|AG::Subgraph::update(unsigned int)|
||53|73160:53|AttributeGraph|9.00 ms	 0,3%|0 s|AG::Graph::UpdateStack::update()|
||54|73160:54|SwiftUICore|8.00 ms	 0,2%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||55|73160:55|SwiftUICore|7.00 ms	 0,2%|0 s|StaticBody.updateValue()|
||56|73160:56|SwiftUICore|7.00 ms	 0,2%|0 s|closure #1 in StaticBody.updateValue()|
||57|73160:57|SwiftUICore|7.00 ms	 0,2%|0 s|ViewBodyAccessor.updateBody(of:changed:)|
||58|73160:58|SwiftUICore|7.00 ms	 0,2%|0 s|closure #1 in ViewBodyAccessor.updateBody(of:changed:)|
||59|73160:59|HitchyCart|7.00 ms	 0,2%|0 s|protocol witness for View.body.getter in conformance CartRow|
||60|73160:60|HitchyCart|7.00 ms	 0,2%|0 s|CartRow.body.getter [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:252)|
||61|73160:61|HitchyCart|7.00 ms	 0,2%|0 s|static ExpensiveFormatter.checksum(for:salt:) [inlined]|
||62|73160:62|HitchyCart|7.00 ms	 0,2%|0 s|specialized static ExpensiveFormatter.checksum(for:salt:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:269)|
||63|73160:63|libswiftCore.dylib|7.00 ms	 0,2%|7.00 ms|String.distance(from:to:)|
||38|126880:38|SwiftUI|2.00 ms	 0,1%|0 s|UICollectionViewListCoordinatorBase.updateListContents(_:)|
||39|126880:39|SwiftUI|2.00 ms	 0,1%|0 s|ListCoreDataSource.visitContent<A>(atRow:visitor:)|
||24|73000:24|UIKitCore|6.00 ms	 0,2%|0 s|0x1c4eb0288 (UIKitCore +0x13b929b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||25|73000:25|UIKitCore|6.00 ms	 0,2%|0 s|0x1c4fcc054 (UIKitCore +0x14d507b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||26|73000:26|UIKitCore|6.00 ms	 0,2%|0 s|0x1c4f1de2c (UIKitCore +0x1426e3f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||27|73000:27|SwiftUI|6.00 ms	 0,2%|0 s|closure #1 in closure #1 in _UIHostingView.beginTransaction()|
||28|73000:28|SwiftUICore|6.00 ms	 0,2%|0 s|ViewGraphRootValueUpdater.updateGraph<A>(body:)|
||29|73000:29|SwiftUICore|6.00 ms	 0,2%|0 s|ViewGraphRootValueUpdater._updateViewGraph<A>(body:)|
||30|73000:30|SwiftUICore|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||31|73000:31|SwiftUI|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||32|73000:32|SwiftUICore|6.00 ms	 0,2%|0 s|GraphHost.flushTransactions()|
||33|73000:33|AttributeGraph|5.00 ms	 0,1%|0 s|AG::Subgraph::update(unsigned int)|
||34|73000:34|AttributeGraph|5.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||35|73000:35|SwiftUICore|2.00 ms	 0,1%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||14|26000:14|CoreFoundation|128.00 ms	 3,6%|0 s|__CFRunLoopDoBlocks|
||15|26000:15|CoreFoundation|128.00 ms	 3,6%|0 s|__CFRUNLOOP_IS_CALLING_OUT_TO_A_BLOCK__|
||16|25800:16|UIKitCore|125.00 ms	 3,5%|0 s|__34-[UIApplication _firstCommitBlock]_block_invoke_2|
||17|25800:17|QuartzCore|125.00 ms	 3,5%|0 s|CA::Transaction::flush()|
||18|25800:18|QuartzCore|125.00 ms	 3,5%|0 s|CA::Transaction::commit()|
||19|25800:19|QuartzCore|125.00 ms	 3,5%|0 s|CA::Context::commit_transaction(CA::Transaction*, double, double*)|
||20|25800:20|QuartzCore|123.00 ms	 3,5%|0 s|CA::Layer::layout_and_display_if_needed(CA::Transaction*)|
||21|24800:21|QuartzCore|119.00 ms	 3,4%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||22|24800:22|QuartzCore|119.00 ms	 3,4%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||23|24840:23|QuartzCore|117.00 ms	 3,3%|0 s|-[CALayer layoutSublayers]|
||24|24840:24|UIKitCore|116.00 ms	 3,3%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||25|25240:25|UIKitCore|114.00 ms	 3,2%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||26|25240:26|UIKitCore|114.00 ms	 3,2%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||27|21120:27|SwiftUI|102.00 ms	 2,9%|0 s|@objc _UIHostingView.layoutSubviews()|
||28|21120:28|SwiftUI|102.00 ms	 2,9%|0 s|_UIHostingView.layoutSubviews()|
||29|21120:29|UIKitCore|102.00 ms	 2,9%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||30|21120:30|SwiftUICore|102.00 ms	 2,9%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||31|21120:31|SwiftUICore|102.00 ms	 2,9%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||32|23840:32|SwiftUICore|69.00 ms	 2,0%|1.00 ms|ViewGraph.updateOutputs(at:)|
||33|21280:33|SwiftUICore|65.00 ms	 1,8%|0 s|GraphHost.runTransaction()|
||34|21840:34|AttributeGraph|50.00 ms	 1,4%|0 s|AG::Subgraph::update(unsigned int)|
||35|21840:35|AttributeGraph|50.00 ms	 1,4%|0 s|AG::Graph::UpdateStack::update()|
||36|22760:36|SwiftUICore|45.00 ms	 1,3%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||37|22760:37|SwiftUICore|45.00 ms	 1,3%|0 s|AnimatableFrameAttribute.updateValue()|
||38|22760:38|AttributeGraph|45.00 ms	 1,3%|0 s|AGGraphGetValue|
||39|22760:39|AttributeGraph|45.00 ms	 1,3%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||40|22760:40|AttributeGraph|45.00 ms	 1,3%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||41|22760:41|AttributeGraph|45.00 ms	 1,3%|0 s|AG::Graph::UpdateStack::update()|
||42|22760:42|SwiftUICore|23.00 ms	 0,7%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|22760:43|SwiftUICore|23.00 ms	 0,7%|0 s|specialized UnaryPositionAwareChildGeometry.value.getter|
||44|22760:44|AttributeGraph|23.00 ms	 0,7%|0 s|AGGraphGetValue|
||45|22760:45|AttributeGraph|23.00 ms	 0,7%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||46|22760:46|AttributeGraph|23.00 ms	 0,7%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||47|22760:47|AttributeGraph|23.00 ms	 0,7%|0 s|AG::Graph::UpdateStack::update()|
||48|22760:48|SwiftUICore|23.00 ms	 0,7%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||49|22760:49|SwiftUICore|23.00 ms	 0,7%|0 s|RootGeometry.value.getter|
||50|22760:50|SwiftUICore|23.00 ms	 0,7%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||51|22760:51|SwiftUICore|23.00 ms	 0,7%|0 s|0x1c73779b4 (SwiftUICore +0x6649bf) <4A10E251-95CD-3049-8179-FD55272D2F95>|
||52|22760:52|SwiftUICore|23.00 ms	 0,7%|0 s|UnaryLayoutEngine.sizeThatFits(_:)|
||53|22760:53|SwiftUICore|23.00 ms	 0,7%|0 s|<deduplicated_symbol>|
||54|22760:54|AttributeGraph|23.00 ms	 0,7%|0 s|AGGraphGetInputValue|
||55|22760:55|AttributeGraph|23.00 ms	 0,7%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||56|22760:56|AttributeGraph|23.00 ms	 0,7%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||57|22760:57|AttributeGraph|23.00 ms	 0,7%|0 s|AG::Graph::UpdateStack::update()|
||58|22760:58|SwiftUICore|23.00 ms	 0,7%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||59|22760:59|SwiftUICore|23.00 ms	 0,7%|0 s|InvalidatableLeafLayoutComputer.updateValue()|
||60|22760:60|AttributeGraph|23.00 ms	 0,7%|0 s|AGGraphGetValue|
||61|22760:61|AttributeGraph|23.00 ms	 0,7%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||62|22760:62|AttributeGraph|23.00 ms	 0,7%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||63|22760:63|AttributeGraph|23.00 ms	 0,7%|0 s|AG::Graph::UpdateStack::update()|
||64|22760:64|SwiftUICore|23.00 ms	 0,7%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||65|22760:65|SwiftUICore|23.00 ms	 0,7%|0 s|closure #1 in PlatformViewChild.updateValue()|
||66|22760:66|SwiftUICore|22.00 ms	 0,6%|0 s|closure #1 in closure #6 in closure #1 in PlatformViewChild.updateValue()|
||67|22760:67|SwiftUICore|22.00 ms	 0,6%|0 s|RepresentableContextValues.asCurrent<A>(do:)|
||68|22760:68|SwiftUICore|22.00 ms	 0,6%|0 s|partial apply for closure #2 in closure #1 in closure #6 in closure #1 in PlatformViewChild.updateValue()|
||69|22760:69|SwiftUICore|22.00 ms	 0,6%|0 s|closure #2 in closure #1 in closure #6 in closure #1 in PlatformViewChild.updateValue()|
||70|22760:70|SwiftUICore|22.00 ms	 0,6%|0 s|closure #1 in closure #2 in closure #1 in closure #6 in closure #1 in PlatformViewChild.updateValue()|
||71|22080:71|SwiftUI|19.00 ms	 0,5%|0 s|protocol witness for CoreViewRepresentable.makeViewProvider(context:) in conformance PlatformViewControllerRepresentableAdaptor<A>|
||72|22080:72|SwiftUI|19.00 ms	 0,5%|0 s|PlatformViewControllerRepresentableAdaptor.makeViewProvider(context:)|
||73|22080:73|SwiftUI|19.00 ms	 0,5%|0 s|NavigationStackRepresentable.makeUIViewController(context:)|
||74|22480:74|SwiftUI|13.00 ms	 0,4%|0 s|specialized UIHostingController.prepareNavigationBar(in:navigationController:isRoot:)|
||75|22480:75|SwiftUI|13.00 ms	 0,4%|0 s|specialized UIHostingController.promoteTitle(in:)|
||76|22480:76|SwiftUICore|12.00 ms	 0,3%|0 s|ViewGraphRootValueUpdater._preferenceValue<A>(_:)|
||77|22480:77|SwiftUICore|12.00 ms	 0,3%|0 s|ViewGraphRootValueUpdater._updateViewGraph<A>(body:)|
||78|22480:78|SwiftUICore|11.00 ms	 0,3%|0 s|partial apply for closure #1 in ViewGraphRootValueUpdater._preferenceValue<A>(_:)|
||79|22480:79|SwiftUICore|11.00 ms	 0,3%|0 s|GraphHost.preferenceValue<A>(_:)|
||80|22480:80|AttributeGraph|11.00 ms	 0,3%|0 s|AGGraphGetWeakValue|
||81|22480:81|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::value_ref(AG::AttributeID, unsigned int, AGSwiftMetadata const*, unsigned char&)|
||82|22480:82|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||83|22480:83|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::UpdateStack::update()|
||84|22480:84|SwiftUICore|11.00 ms	 0,3%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||85|22480:85|SwiftUICore|11.00 ms	 0,3%|0 s|PairPreferenceCombiner.value.getter|
||86|22480:86|AttributeGraph|11.00 ms	 0,3%|0 s|AGGraphGetValue|
||87|22480:87|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||88|22480:88|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||89|22480:89|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::UpdateStack::update()|
||90|22480:90|SwiftUICore|11.00 ms	 0,3%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||91|22480:91|SwiftUICore|11.00 ms	 0,3%|0 s|DynamicPreferenceCombiner.value.getter|
||92|22480:92|SwiftUICore|11.00 ms	 0,3%|0 s|DynamicPreferenceCombiner.info.getter|
||93|22480:93|AttributeGraph|11.00 ms	 0,3%|0 s|AGGraphGetValue|
||94|22480:94|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||95|22480:95|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||96|22480:96|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::UpdateStack::update()|
||97|22480:97|SwiftUICore|11.00 ms	 0,3%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||98|22480:98|SwiftUICore|11.00 ms	 0,3%|0 s|specialized DynamicContainerInfo.updateValue()|
||99|22480:99|SwiftUICore|11.00 ms	 0,3%|0 s|specialized DynamicContainerInfo.updateItems(disableTransitions:dirtyFlags:hasDepth:)|
||100|22480:100|AttributeGraph|11.00 ms	 0,3%|0 s|AGGraphGetValue|
||101|22480:101|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||102|22480:102|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||103|22480:103|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::UpdateStack::update()|
||104|22480:104|SwiftUICore|11.00 ms	 0,3%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||105|22480:105|SwiftUICore|11.00 ms	 0,3%|0 s|DynamicViewList.updateValue()|
||106|22480:106|AttributeGraph|11.00 ms	 0,3%|0 s|AGGraphGetValue|
||107|22480:107|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||108|22480:108|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||109|22480:109|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::UpdateStack::update()|
||110|22480:110|SwiftUICore|11.00 ms	 0,3%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||111|22480:111|SwiftUICore|11.00 ms	 0,3%|0 s|SecondaryChild.value.getter|
||112|22480:112|SwiftUICore|11.00 ms	 0,3%|0 s|closure #1 in SecondaryChild.value.getter|
||113|22480:113|SwiftUICore|11.00 ms	 0,3%|0 s|Attribute.syncMainIfReferences<A>(do:)|
||114|22480:114|SwiftUICore|11.00 ms	 0,3%|0 s|static AGAttribute.syncMainIfReferences<A>(flags:disqualifyAttribute:do:)|
||115|22480:115|SwiftUICore|11.00 ms	 0,3%|0 s|closure #1 in static AGAttribute.syncMainIfReferences<A>(flags:disqualifyAttribute:do:)|
||116|22480:116|SwiftUICore|11.00 ms	 0,3%|0 s|partial apply for closure #1 in Attribute.syncMainIfReferences<A>(do:)|
||117|22480:117|SwiftUICore|11.00 ms	 0,3%|0 s|closure #1 in closure #1 in SecondaryChild.value.getter|
||118|22480:118|SwiftUICore|11.00 ms	 0,3%|0 s|SecondaryChild.preferenceValue.getter|
||119|22480:119|AttributeGraph|11.00 ms	 0,3%|0 s|AGGraphGetValue|
||120|22480:120|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||121|22480:121|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||122|22480:122|AttributeGraph|11.00 ms	 0,3%|0 s|AG::Graph::UpdateStack::update()|
||123|22480:123|SwiftUICore|11.00 ms	 0,3%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||124|22480:124|SwiftUICore|11.00 ms	 0,3%|0 s|DynamicPreferenceCombiner.value.getter|
||125|22480:125|AttributeGraph|10.00 ms	 0,3%|0 s|AGGraphGetValue|
||126|22480:126|AttributeGraph|10.00 ms	 0,3%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||127|22480:127|AttributeGraph|10.00 ms	 0,3%|0 s|AG::Graph::resolve_offset(AG::AttributeID, AGSwiftMetadata const*, unsigned int) const|
||128|22480:128|AttributeGraph|10.00 ms	 0,3%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||129|22480:129|AttributeGraph|10.00 ms	 0,3%|0 s|AG::Graph::UpdateStack::update()|
||130|22480:130|SwiftUICore|10.00 ms	 0,3%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||131|22480:131|SwiftUICore|10.00 ms	 0,3%|0 s|PlaceholderInfo.updateValue()|
||132|22480:132|SwiftUICore|10.00 ms	 0,3%|0 s|PlaceholderInfo.makeItem(placeholder:seed:)|
||133|22480:133|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in PlaceholderInfo.makeItem(placeholder:seed:)|
||134|22480:134|SwiftUICore|10.00 ms	 0,3%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||135|22480:135|SwiftUICore|10.00 ms	 0,3%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||136|22480:136|SwiftUICore|10.00 ms	 0,3%|0 s|UnaryElements.makeElements(from:inputs:body:)|
||137|22480:137|SwiftUICore|10.00 ms	 0,3%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||138|22480:138|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||139|22480:139|SwiftUICore|10.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||140|22480:140|SwiftUICore|10.00 ms	 0,3%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||141|22480:141|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||142|22480:142|SwiftUICore|10.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||143|22480:143|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in closure #1 in _ViewList_Elements.makeOneElement(at:inputs:body:)|
||144|22480:144|SwiftUICore|10.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||145|22480:145|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in closure #1 in PlaceholderInfo.makeItem(placeholder:seed:)|
||146|22480:146|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||147|22480:147|SwiftUICore|10.00 ms	 0,3%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||148|22480:148|SwiftUICore|10.00 ms	 0,3%|0 s|static _PreferenceTransformModifier._makeView(modifier:inputs:body:)|
||149|22480:149|SwiftUICore|10.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||150|22480:150|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||151|22480:151|SwiftUICore|10.00 ms	 0,3%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||152|22480:152|SwiftUI|10.00 ms	 0,3%|0 s|static TransactionalPreferenceTransformModifier._makeView(modifier:inputs:body:)|
||153|22480:153|SwiftUICore|10.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||154|22480:154|SwiftUICore|10.00 ms	 0,3%|0 s|closure #1 in UnaryElements.makeElements(from:inputs:body:)|
||155|22480:155|SwiftUICore|10.00 ms	 0,3%|0 s|protocol witness for UnaryViewGenerator.makeView(inputs:) in conformance TypedUnaryViewGenerator|
||156|22480:156|SwiftUICore|10.00 ms	 0,3%|0 s|project #1 <A>(_:) in TypedUnaryViewGenerator.makeView(inputs:)|
||157|22480:157|SwiftUICore|10.00 ms	 0,3%|0 s|static VStack._makeView(view:inputs:)|
||158|22480:158|SwiftUICore|10.00 ms	 0,3%|0 s|static _VariadicView.Tree<>._makeView(view:inputs:)|
||159|22480:159|SwiftUICore|10.00 ms	 0,3%|0 s|protocol witness for static _VariadicView_ViewRoot._makeView(root:inputs:body:) in conformance _VStackLayout|
||160|22480:160|SwiftUICore|10.00 ms	 0,3%|0 s|specialized static Layout.makeLayoutView(root:inputs:body:)|
||161|22480:161|SwiftUICore|6.00 ms	 0,2%|0 s|closure #2 in static _VariadicView.Tree<>._makeView(view:inputs:)|
||162|22480:162|SwiftUICore|6.00 ms	 0,2%|0 s|static TupleView._makeViewList(view:inputs:)|
||163|22480:163|SwiftUICore|5.00 ms	 0,1%|0 s|TypeConformance<>.visitType<A>(visitor:)|
||164|22480:164|SwiftUICore|5.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||165|22480:165|SwiftUICore|5.00 ms	 0,1%|0 s|static View._makeViewList(view:inputs:)|
||166|22480:166|SwiftUICore|5.00 ms	 0,1%|0 s|static View.makeViewList(view:inputs:)|
||167|22320:167|SwiftUICore|3.00 ms	 0,1%|0 s|static DynamicPropertyCache.fields(of:for:)|
||168|22320:168|AttributeGraph|3.00 ms	 0,1%|0 s|AGTypeApplyFields2|
||169|22320:169|AttributeGraph|3.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||170|22320:170|AttributeGraph|3.00 ms	 0,1%|0 s|AGTypeApplyFields2::Visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||171|22320:171|SwiftUICore|3.00 ms	 0,1%|0 s|partial apply for closure #2 in static DynamicPropertyCache.fields(of:for:)|
||172|22320:172|SwiftUICore|3.00 ms	 0,1%|0 s|closure #4 in static DynamicPropertyCache.fields(of:for:)|
||173|22320:173|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocol2|
||174|22320:174|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||167|22480:167|SwiftUICore|2.00 ms	 0,1%|0 s|static ResettableLazyLayoutRoot._makeViewList(view:inputs:)|
||168|22480:168|SwiftUICore|2.00 ms	 0,1%|0 s|static StaticIf<>._makeViewList(view:inputs:)|
||169|22480:169|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||170|22480:170|SwiftUICore|2.00 ms	 0,1%|0 s|static ViewModifier<>._makeViewList(modifier:inputs:body:)|
||171|22480:171|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||172|22480:172|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||173|22480:173|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance LazyContainerModifier|
||174|22480:174|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||175|22480:175|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||176|22480:176|SwiftUICore|2.00 ms	 0,1%|0 s|static ViewModifier<>._makeViewList(modifier:inputs:body:)|
||177|22480:177|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||178|22480:178|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||179|22480:179|SwiftUICore|2.00 ms	 0,1%|0 s|static ViewModifier<>._makeViewList(modifier:inputs:body:)|
||180|22480:180|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||181|22480:181|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||182|22480:182|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance ScrollPhaseStateConfigurationModifier|
||183|22480:183|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||184|22480:184|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||185|22480:185|SwiftUICore|2.00 ms	 0,1%|0 s|static MultiViewModifier._makeViewList(modifier:inputs:body:)|
||186|22480:186|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||187|22480:187|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||188|22480:188|SwiftUICore|2.00 ms	 0,1%|0 s|static ViewModifier<>._makeViewList(modifier:inputs:body:)|
||189|22480:189|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||190|22480:190|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||191|22480:191|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||192|22480:192|SwiftUICore|2.00 ms	 0,1%|0 s|static StaticIf<>._makeViewList(modifier:inputs:body:)|
||193|22480:193|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||194|22480:194|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||195|22480:195|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||196|22480:196|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||197|22480:197|SwiftUICore|2.00 ms	 0,1%|0 s|static StaticIf<>._makeViewList(modifier:inputs:body:)|
||198|22480:198|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||199|22480:199|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||200|22480:200|SwiftUI|2.00 ms	 0,1%|0 s|static ResolvedList._makeViewList(view:inputs:)|
||201|22480:201|SwiftUI|2.00 ms	 0,1%|0 s|static ResolvedList.makeViewList<A>(view:style:inputs:)|
||202|22480:202|SwiftUI|2.00 ms	 0,1%|0 s|static DefaultListStyle._makeView<A>(value:inputs:)|
||203|22480:203|SwiftUICore|2.00 ms	 0,1%|0 s|static View.makeDebuggableViewList(view:inputs:)|
||204|22480:204|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||205|22480:205|SwiftUICore|2.00 ms	 0,1%|0 s|static ViewModifier<>._makeViewList(modifier:inputs:body:)|
||206|22480:206|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||207|22480:207|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||208|22480:208|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||209|22480:209|SwiftUICore|2.00 ms	 0,1%|0 s|static StaticIf<>._makeViewList(modifier:inputs:body:)|
||210|22480:210|SwiftUICore|2.00 ms	 0,1%|0 s|static ViewModifier<>._makeViewList(modifier:inputs:body:)|
||211|22480:211|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||212|22480:212|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||213|22480:213|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||214|22480:214|SwiftUICore|2.00 ms	 0,1%|0 s|static StaticIf<>._makeViewList(modifier:inputs:body:)|
||215|22480:215|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||216|22480:216|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||217|22480:217|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||218|22480:218|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||219|22480:219|SwiftUICore|2.00 ms	 0,1%|0 s|static StaticIf<>._makeViewList(modifier:inputs:body:)|
||220|22480:220|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||221|22480:221|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||222|22480:222|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||223|22480:223|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||224|22480:224|SwiftUICore|2.00 ms	 0,1%|0 s|static StaticIf<>._makeViewList(modifier:inputs:body:)|
||225|22480:225|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||226|22480:226|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||227|22480:227|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||228|22480:228|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||229|22480:229|SwiftUICore|2.00 ms	 0,1%|0 s|static StaticIf<>._makeViewList(modifier:inputs:body:)|
||230|22480:230|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||231|22480:231|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||232|22480:232|SwiftUICore|2.00 ms	 0,1%|0 s|static View._makeViewList(view:inputs:)|
||233|22480:233|SwiftUICore|2.00 ms	 0,1%|0 s|static View.makeViewList(view:inputs:)|
||161|22560:161|SwiftUICore|4.00 ms	 0,1%|0 s|specialized static Layout.makeStaticView(root:inputs:properties:dynamicProperties:list:)|
||162|22560:162|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance MergedElements|
||163|22560:163|SwiftUICore|4.00 ms	 0,1%|0 s|MergedElements.makeElements(from:inputs:body:)|
||164|22560:164|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||165|22560:165|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||166|22560:166|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||167|22560:167|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||168|22560:168|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||169|22560:169|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||170|22560:170|SwiftUICore|4.00 ms	 0,1%|0 s|UnaryElements.makeElements(from:inputs:body:)|
||171|22560:171|SwiftUICore|4.00 ms	 0,1%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||172|22560:172|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||173|22560:173|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||174|22560:174|SwiftUICore|4.00 ms	 0,1%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||175|22560:175|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||176|22560:176|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||177|22560:177|SwiftUICore|4.00 ms	 0,1%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||178|22560:178|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||179|22560:179|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||180|22560:180|SwiftUICore|4.00 ms	 0,1%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||181|22560:181|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||182|22560:182|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||183|22560:183|SwiftUICore|4.00 ms	 0,1%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||184|22560:184|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||185|22560:185|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||186|22560:186|SwiftUICore|4.00 ms	 0,1%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||187|22560:187|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||188|22560:188|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||189|22560:189|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in _ViewList_Elements.makeAllElements(inputs:body:)|
||190|22560:190|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||191|22560:191|SwiftUICore|4.00 ms	 0,1%|0 s|closure #2 in static Layout.makeStaticView(root:inputs:properties:dynamicProperties:list:)|
||192|22560:192|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||193|22560:193|SwiftUICore|4.00 ms	 0,1%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||194|22560:194|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeView(modifier:inputs:body:) in conformance LazyContainerModifier|
||195|22560:195|SwiftUICore|4.00 ms	 0,1%|0 s|specialized static ViewInputsModifier._makeView(modifier:inputs:body:)|
||196|22560:196|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||197|22560:197|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||198|22560:198|SwiftUICore|4.00 ms	 0,1%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||199|22560:199|SwiftUICore|4.00 ms	 0,1%|0 s|static ScrollPhaseStateConfigurationModifier._makeView(modifier:inputs:body:)|
||200|22560:200|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||201|22560:201|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||202|22560:202|SwiftUICore|4.00 ms	 0,1%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||203|22560:203|SwiftUI|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||204|22560:204|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||205|22560:205|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||206|22560:206|SwiftUICore|4.00 ms	 0,1%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||207|22560:207|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeView(modifier:inputs:body:) in conformance LazyContainerModifier|
||208|22560:208|SwiftUICore|4.00 ms	 0,1%|0 s|specialized static ViewInputsModifier._makeView(modifier:inputs:body:)|
||209|22560:209|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||210|22560:210|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||211|22560:211|SwiftUICore|4.00 ms	 0,1%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||212|22560:212|SwiftUICore|4.00 ms	 0,1%|0 s|static ScrollPhaseStateConfigurationModifier._makeView(modifier:inputs:body:)|
||213|22560:213|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||214|22560:214|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||215|22560:215|SwiftUICore|4.00 ms	 0,1%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||216|22560:216|SwiftUI|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||217|22560:217|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||218|22560:218|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in UnaryElements.makeElements(from:inputs:body:)|
||219|22560:219|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for UnaryViewGenerator.makeView(inputs:) in conformance TypedUnaryViewGenerator|
||220|22560:220|SwiftUICore|4.00 ms	 0,1%|0 s|project #1 <A>(_:) in TypedUnaryViewGenerator.makeView(inputs:)|
||221|22560:221|SwiftUI|4.00 ms	 0,1%|0 s|static CollectionViewListRoot._makeView(view:inputs:)|
||222|22560:222|SwiftUI|3.00 ms	 0,1%|0 s|static CollectionViewListUtilities.makeOutputs<A, B>(inputs:coordinator:coordinatorKind:scrollGeometry:)|
||223|22560:223|SwiftUICore|3.00 ms	 0,1%|0 s|static View.makeDebuggableView(view:inputs:)|
||224|22560:224|SwiftUICore|3.00 ms	 0,1%|0 s|static CoreViewRepresentable._makeView(view:inputs:)|
||225|22560:225|SwiftUICore|3.00 ms	 0,1%|0 s|static CoreViewRepresentable.dynamicProperties.getter|
||226|22560:226|SwiftUICore|3.00 ms	 0,1%|0 s|static DynamicPropertyCache.fields(of:for:)|
||227|22560:227|AttributeGraph|3.00 ms	 0,1%|0 s|AGTypeApplyFields2|
||228|22560:228|AttributeGraph|3.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||229|22560:229|AttributeGraph|3.00 ms	 0,1%|0 s|AGTypeApplyFields2::Visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||230|22560:230|SwiftUICore|3.00 ms	 0,1%|0 s|partial apply for closure #2 in static DynamicPropertyCache.fields(of:for:)|
||231|22560:231|SwiftUICore|3.00 ms	 0,1%|0 s|closure #4 in static DynamicPropertyCache.fields(of:for:)|
||232|22560:232|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocol2|
||233|22560:233|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||74|22080:74|SwiftUI|5.00 ms	 0,1%|0 s|specialized UIKitNavigationController.init(rootViewController:isSecure:)|
||75|22080:75|UIKitCore|5.00 ms	 0,1%|0 s|-[UINavigationController _navigationBarHiddenByDefault:]|
||76|22080:76|SwiftUI|5.00 ms	 0,1%|0 s|@objc UIKitNavigationBar.init(frame:)|
||77|22080:77|UIKitCore|5.00 ms	 0,1%|0 s|-[UINavigationBar initWithFrame:]|
||78|22080:78|UIKitCore|4.00 ms	 0,1%|0 s|+[UINavigationBar _visualProviderForNavigationBar:]|
||79|22080:79|UIKitCore|4.00 ms	 0,1%|0 s|0x1c5250510 (UIKitCore +0x1759527) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||80|22080:80|UIKitCore|4.00 ms	 0,1%|0 s|0x1c524fd68 (UIKitCore +0x17590af) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||81|22080:81|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f714f4 (UIKitCore +0x147aa6f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||82|22080:82|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView(Dragging) addInteraction:]|
||83|22080:83|UIKitCore|2.00 ms	 0,1%|0 s|_setInteractionView|
||84|22080:84|UIKitCore|2.00 ms	 0,1%|0 s|-[UIEditMenuInteraction didMoveToView:]|
||85|22080:85|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView(Dragging) addInteraction:]|
||86|22080:86|UIKitCore|2.00 ms	 0,1%|0 s|_setInteractionView|
||87|22080:87|UIKitCore|2.00 ms	 0,1%|0 s|-[UIContextMenuInteraction didMoveToView:]|
||88|22080:88|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView(Dragging) addInteraction:]|
||89|22080:89|UIKitCore|2.00 ms	 0,1%|0 s|_setInteractionView|
||90|22080:90|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIClickPresentationInteraction didMoveToView:]|
||91|22080:91|UIKitCore|2.00 ms	 0,1%|0 s|_UIContextMenuGetPlatformMetrics|
||92|22080:92|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIContextMenuPlatformMetrics_Glass init]|
||93|22080:93|UIKitCore|2.00 ms	 0,1%|0 s|-[_UIContextMenuPlatformMetrics init]|
||94|22080:94|UIFoundation|2.00 ms	 0,1%|0 s|__UIFontForTextStyle|
||71|22760:71|SwiftUI|3.00 ms	 0,1%|0 s|UIKitPlatformViewHost.__allocating_init(_:host:environment:viewPhase:)|
||72|22760:72|SwiftUI|3.00 ms	 0,1%|0 s|specialized UIKitPlatformViewHost.init(_:host:environment:viewPhase:)|
||73|22760:73|UIKitCore|3.00 ms	 0,1%|0 s|0x1c51626e0 (UIKitCore +0x166b70f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||74|22760:74|UIKitCore|3.00 ms	 0,1%|0 s|0x1c5167368 (UIKitCore +0x16707d7) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||75|22760:75|UIKitCore|3.00 ms	 0,1%|0 s|0x1c516510c (UIKitCore +0x166e307) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||76|22760:76|UIKitCore|3.00 ms	 0,1%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||77|22760:77|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f1de4c (UIKitCore +0x1426e5f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||78|22760:78|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f1de2c (UIKitCore +0x1426e3f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||79|22760:79|UIKitCore|3.00 ms	 0,1%|0 s|0x1c5165364 (UIKitCore +0x166e4bb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||80|22760:80|UIKitCore|3.00 ms	 0,1%|0 s|0x1c5162320 (UIKitCore +0x166b353) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||81|22760:81|SwiftUI|3.00 ms	 0,1%|0 s|protocol witness for static CoreViewRepresentable.platformView(for:) in conformance PlatformViewControllerRepresentableAdaptor<A>|
||82|22760:82|SwiftUI|3.00 ms	 0,1%|0 s|static PlatformViewRepresentable<>.platformView(for:)|
||83|22760:83|UIKitCore|3.00 ms	 0,1%|0 s|-[UIViewController view]|
||84|22760:84|UIKitCore|3.00 ms	 0,1%|0 s|-[UIViewController loadViewIfRequired]|
||85|22760:85|UIKitCore|3.00 ms	 0,1%|0 s|-[UINavigationController loadView]|
||86|22760:86|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationController _setupVisualStyle]|
||87|22760:87|UIKitCore|2.00 ms	 0,1%|0 s|-[_UINavigationControllerVisualStyleFactory styleForNavigationController:]|
||88|22760:88|UIKitCore|2.00 ms	 0,1%|0 s|-[_UINavigationControllerDefaultVisualStyleProvider styleForNavigationController:]|
||89|22760:89|UIKitCore|2.00 ms	 0,1%|0 s|-[_UINavigationControllerVisualStyleIOS initWithNavigationController:]|
||90|22760:90|UIKitCore|2.00 ms	 0,1%|0 s|-[_UINavigationInteractiveTransition initWithViewController:animator:]|
||42|22920:42|SwiftUICore|22.00 ms	 0,6%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||43|22920:43|AttributeGraph|22.00 ms	 0,6%|0 s|AGGraphGetValue|
||44|22920:44|AttributeGraph|22.00 ms	 0,6%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||45|22920:45|AttributeGraph|22.00 ms	 0,6%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||46|22920:46|AttributeGraph|22.00 ms	 0,6%|0 s|AG::Graph::UpdateStack::update()|
||47|22920:47|SwiftUICore|22.00 ms	 0,6%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||48|22920:48|AttributeGraph|22.00 ms	 0,6%|0 s|AGGraphGetValue|
||49|22920:49|AttributeGraph|22.00 ms	 0,6%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||50|22920:50|AttributeGraph|22.00 ms	 0,6%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||51|22920:51|AttributeGraph|22.00 ms	 0,6%|0 s|AG::Graph::UpdateStack::update()|
||52|23240:52|SwiftUICore|13.00 ms	 0,4%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||53|23240:53|SwiftUICore|13.00 ms	 0,4%|0 s|DynamicLayoutViewChildGeometry.updateValue()|
||54|23240:54|AttributeGraph|13.00 ms	 0,4%|0 s|AGGraphGetValue|
||55|23240:55|AttributeGraph|13.00 ms	 0,4%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||56|23240:56|AttributeGraph|13.00 ms	 0,4%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||57|23240:57|AttributeGraph|13.00 ms	 0,4%|0 s|AG::Graph::UpdateStack::update()|
||58|23240:58|SwiftUICore|13.00 ms	 0,4%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||59|23240:59|AttributeGraph|13.00 ms	 0,4%|0 s|AGGraphGetValue|
||60|23240:60|AttributeGraph|13.00 ms	 0,4%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||61|23240:61|AttributeGraph|13.00 ms	 0,4%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||62|23240:62|AttributeGraph|13.00 ms	 0,4%|0 s|AG::Graph::UpdateStack::update()|
||63|23240:63|SwiftUICore|13.00 ms	 0,4%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||64|23240:64|SwiftUICore|13.00 ms	 0,4%|0 s|specialized UnaryChildGeometry.value.getter|
||65|23720:65|SwiftUICore|11.00 ms	 0,3%|0 s|LayoutEngineBox.childPlacement(at:)|
||66|23720:66|SwiftUICore|11.00 ms	 0,3%|0 s|UnaryLayoutEngine.childPlacement(at:)|
||67|23720:67|SwiftUICore|11.00 ms	 0,3%|0 s|protocol witness for UnaryLayout.placement(of:in:) in conformance _FlexFrameLayout|
||68|23720:68|SwiftUICore|11.00 ms	 0,3%|0 s|_FlexFrameLayout.placement(of:in:)|
||69|23720:69|SwiftUICore|11.00 ms	 0,3%|0 s|LayoutProxy.dimensions(in:)|
||70|23720:70|SwiftUICore|11.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||71|23720:71|SwiftUICore|11.00 ms	 0,3%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||72|23720:72|SwiftUICore|11.00 ms	 0,3%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||73|23720:73|SwiftUICore|11.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||74|23720:74|SwiftUICore|11.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||75|23720:75|SwiftUICore|11.00 ms	 0,3%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||76|23720:76|SwiftUICore|11.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||77|23720:77|SwiftUICore|11.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.resize(_:proposal:proxy:)|
||78|23720:78|SwiftUICore|11.00 ms	 0,3%|0 s|LayoutProxy.dimensions(in:)|
||79|23720:79|SwiftUICore|11.00 ms	 0,3%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||80|23720:80|SwiftUICore|11.00 ms	 0,3%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||81|23720:81|SwiftUICore|11.00 ms	 0,3%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||82|23720:82|SwiftUICore|11.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||83|23720:83|SwiftUICore|11.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||84|23720:84|SwiftUICore|11.00 ms	 0,3%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||85|23720:85|SwiftUICore|11.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.sizeChildrenGenerallyWithConcreteMajorProposal(in:minorProposalForChild:)|
||86|23720:86|SwiftUICore|11.00 ms	 0,3%|0 s|StackLayout.UnmanagedImplementation.prioritize(_:proposedSize:)|
||87|23720:87|SwiftUICore|11.00 ms	 0,3%|0 s|LayoutEngineBox.lengthThatFits(_:in:)|
||88|23720:88|SwiftUICore|10.00 ms	 0,3%|0 s|StyledTextLayoutEngine.lengthThatFits(_:in:)|
||89|23720:89|SwiftUICore|10.00 ms	 0,3%|0 s|StyledTextLayoutEngine.sizeThatFits(_:)|
||90|23720:90|SwiftUICore|10.00 ms	 0,3%|0 s|ResolvedStyledText.StringDrawing.sizeThatFits(_:)|
||91|23720:91|SwiftUICore|10.00 ms	 0,3%|0 s|NSAttributedString.MetricsCache.metrics(requestedSize:layoutMargins:wantsNumberOfLineFragments:context:)|
||92|23720:92|UIFoundation|10.00 ms	 0,3%|0 s|-[NSAttributedString(NSExtendedStringDrawing) boundingRectWithSize:options:context:]|
||93|23720:93|UIFoundation|10.00 ms	 0,3%|0 s|__NSStringDrawingEngine|
||94|23720:94|UIFoundation|10.00 ms	 0,3%|0 s|-[NSCoreTypesetter _stringDrawingCoreTextEngineWithOriginalString:rect:padding:graphicsContext:forceClipping:attributes:stringDrawingOptions:drawingContext:stringDrawingInterface:]|
||95|23480:95|UIFoundation|7.00 ms	 0,2%|0 s|__NSCoreTypesetterCreateBaseLineFromAttributedString|
||96|23480:96|CoreText|7.00 ms	 0,2%|0 s|CTLineCreateWithAttributedString|
||97|23480:97|CoreText|5.00 ms	 0,1%|0 s|TTypesetterAttrString::TTypesetterAttrString(__CFAttributedString const*, __CFDictionary const*, bool)|
||98|23480:98|CoreText|5.00 ms	 0,1%|0 s|TTypesetterAttrString::Initialize(__CFAttributedString const*, bool)|
||99|23400:99|CoreText|3.00 ms	 0,1%|0 s|IsLanguageIdentifierSuitableForKnownUrduSequences(__CFString const*)|
||100|23400:100|CoreText|3.00 ms	 0,1%|0 s|ShouldCheckForKnownUrduSequences()|
||101|23400:101|libsystem_featureflags.dylib|2.00 ms	 0,1%|0 s|_os_feature_enabled_SLOWPATH|
||102|23400:102|libsystem_featureflags.dylib|2.00 ms	 0,1%|0 s|_os_feature_enabled_load|
||103|23400:103|libsystem_kernel.dylib|2.00 ms	 0,1%|0 s|open [disassembly]|
||104|23400:104|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__open [disassembly]|
||99|23480:99|CoreText|2.00 ms	 0,1%|0 s|TGlyphEncoder::EncodeChars(CFRange, TAttributes const&, TGlyphEncoder::Fallbacks)|
||100|23480:100|CoreText|2.00 ms	 0,1%|0 s|TASCIIEncoder::Encode(bool)|
||97|23560:97|CoreText|2.00 ms	 0,1%|0 s|ExternalizeLine(TCFRef<CTLine*>&&)|
||98|23560:98|CoreText|2.00 ms	 0,1%|0 s|TLine::AssociateWithRuns()|
||99|23560:99|libsystem_featureflags.dylib|2.00 ms	 0,1%|0 s|_os_feature_enabled_SLOWPATH|
||100|23560:100|libsystem_featureflags.dylib|2.00 ms	 0,1%|0 s|_os_feature_enabled_load|
||95|23720:95|UIFoundation|2.00 ms	 0,1%|0 s|-[NSCoreTypesetter _createLineRefForParentLineRef:range:availableWidth:offset:paragraphArbitrator:lineBreakMode:hyphenated:forcedClusterBreak:]|
||96|23720:96|UIFoundation|2.00 ms	 0,1%|0 s|-[NSParagraphArbitrator _firstFitLineBreakContextBeforeIndex:lineFragmentWidth:range:]|
||65|23240:65|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphGetValue|
||66|23240:66|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||67|23240:67|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||68|23240:68|AttributeGraph|2.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||69|23240:69|SwiftUICore|2.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||70|23240:70|SwiftUICore|2.00 ms	 0,1%|0 s|RootGeometry.value.getter|
||71|23240:71|SwiftUICore|2.00 ms	 0,1%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||72|23240:72|SwiftUICore|2.00 ms	 0,1%|0 s|0x1c73779b4 (SwiftUICore +0x6649bf) <4A10E251-95CD-3049-8179-FD55272D2F95>|
||73|23240:73|SwiftUICore|2.00 ms	 0,1%|0 s|UnaryLayoutEngine.sizeThatFits(_:)|
||74|23240:74|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for UnaryLayout.sizeThatFits(in:context:child:) in conformance _FlexFrameLayout|
||75|23240:75|SwiftUICore|2.00 ms	 0,1%|0 s|_FlexFrameLayout.sizeThatFits(in:context:child:)|
||76|23240:76|SwiftUICore|2.00 ms	 0,1%|0 s|LayoutEngineBox.sizeThatFits(_:)|
||77|23240:77|SwiftUICore|2.00 ms	 0,1%|0 s|ViewLayoutEngine.sizeThatFits(_:)|
||78|23240:78|SwiftUICore|2.00 ms	 0,1%|0 s|closure #1 in ViewLayoutEngine.sizeThatFits(_:)|
||79|23240:79|SwiftUICore|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||80|23240:80|SwiftUICore|2.00 ms	 0,1%|0 s|StackLayout.UnmanagedImplementation.placeChildren(in:)|
||81|23240:81|SwiftUICore|2.00 ms	 0,1%|0 s|specialized StackLayout.UnmanagedImplementation.placeChildren1(in:minorProposalForChild:)|
||52|22920:52|SwiftUICore|9.00 ms	 0,3%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||53|22920:53|SwiftUICore|9.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||54|22920:54|SwiftUICore|9.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||55|22920:55|SwiftUICore|9.00 ms	 0,3%|0 s|specialized ViewLayoutEngine.init(layout:context:children:)|
||56|22920:56|SwiftUICore|9.00 ms	 0,3%|0 s|StackLayout.makeChildren()|
||57|22920:57|AttributeGraph|9.00 ms	 0,3%|0 s|AGGraphGetInputValue|
||58|22920:58|AttributeGraph|9.00 ms	 0,3%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||59|22920:59|AttributeGraph|9.00 ms	 0,3%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||60|22920:60|AttributeGraph|9.00 ms	 0,3%|0 s|AG::Graph::UpdateStack::update()|
||61|23080:61|SwiftUICore|6.00 ms	 0,2%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||62|23080:62|SwiftUICore|6.00 ms	 0,2%|0 s|InvalidatableLeafLayoutComputer.updateValue()|
||63|23080:63|AttributeGraph|6.00 ms	 0,2%|0 s|AGGraphGetValue|
||64|23080:64|AttributeGraph|6.00 ms	 0,2%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||65|23080:65|AttributeGraph|6.00 ms	 0,2%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||66|23080:66|AttributeGraph|6.00 ms	 0,2%|0 s|AG::Graph::UpdateStack::update()|
||67|23080:67|SwiftUICore|6.00 ms	 0,2%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||68|23080:68|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in PlatformViewChild.updateValue()|
||69|23080:69|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #6 in closure #1 in PlatformViewChild.updateValue()|
||70|23080:70|SwiftUICore|4.00 ms	 0,1%|0 s|RepresentableContextValues.asCurrent<A>(do:)|
||71|23080:71|SwiftUICore|4.00 ms	 0,1%|0 s|partial apply for closure #2 in closure #1 in closure #6 in closure #1 in PlatformViewChild.updateValue()|
||72|23080:72|SwiftUICore|4.00 ms	 0,1%|0 s|closure #2 in closure #1 in closure #6 in closure #1 in PlatformViewChild.updateValue()|
||73|23080:73|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in closure #2 in closure #1 in closure #6 in closure #1 in PlatformViewChild.updateValue()|
||74|23080:74|SwiftUI|3.00 ms	 0,1%|0 s|protocol witness for CoreViewRepresentable.makeViewProvider(context:) in conformance ListRepresentable<A, B>|
||75|23080:75|SwiftUI|3.00 ms	 0,1%|0 s|ListRepresentable.makeViewProvider(context:)|
||76|23080:76|SwiftUI|2.00 ms	 0,1%|0 s|UICollectionViewListCoordinator.createCollectionView(_:)|
||77|23080:77|SwiftUI|2.00 ms	 0,1%|0 s|@objc UpdateCoalescingCollectionView.init(frame:collectionViewLayout:)|
||78|23080:78|SwiftUI|2.00 ms	 0,1%|0 s|specialized UpdateCoalescingCollectionView.init(frame:collectionViewLayout:)|
||79|23080:79|UIKitCore|2.00 ms	 0,1%|0 s|-[UICollectionView initWithFrame:collectionViewLayout:]|
||61|22920:61|SwiftUICore|3.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||62|22920:62|AttributeGraph|3.00 ms	 0,1%|0 s|AGGraphGetValue|
||63|22920:63|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||64|22920:64|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||65|22920:65|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||66|22920:66|SwiftUICore|3.00 ms	 0,1%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||67|22920:67|SwiftUICore|3.00 ms	 0,1%|0 s|TextChildQuery.value.getter|
||68|22920:68|AttributeGraph|3.00 ms	 0,1%|0 s|AGGraphGetValue|
||69|22920:69|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||70|22920:70|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||71|22920:71|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||72|22920:72|SwiftUICore|3.00 ms	 0,1%|0 s|specialized implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||73|22920:73|SwiftUICore|3.00 ms	 0,1%|0 s|ResolvedTextFilter.updateValue()|
||74|22920:74|SwiftUICore|3.00 ms	 0,1%|0 s|ResolvedTextHelper.resolve(_:with:sizeFitting:)|
||75|22920:75|SwiftUICore|3.00 ms	 0,1%|0 s|Text.resolveAttributedStringAndProperties(in:includeDefaultAttributes:options:idiom:subrangeStyles:stableDate:)|
||76|22920:76|SwiftUICore|3.00 ms	 0,1%|0 s|specialized Text.Resolved.append<A>(_:in:with:isUniqueSizeVariant:)|
||77|22920:77|SwiftUICore|2.00 ms	 0,1%|0 s|Text.Style.nsAttributes(content:environment:includeDefaultAttributes:with:properties:)|
||78|22920:78|SwiftUICore|2.00 ms	 0,1%|0 s|Text.Style.TextStyleColor.resolve(in:with:properties:includeDefaultAttributes:)|
||79|22920:79|SwiftUICore|2.00 ms	 0,1%|0 s|ColorBox.apply(color:to:)|
||80|22920:80|SwiftUICore|2.00 ms	 0,1%|0 s|SystemColorType.apply(color:to:)|
||81|22920:81|SwiftUICore|2.00 ms	 0,1%|0 s|specialized SystemColorsStyle._apply(to:)|
||82|22920:82|SwiftUICore|2.00 ms	 0,1%|0 s|specialized ColorProvider.resolveHDR(in:)|
||83|22920:83|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static SystemColorDefinition.value(for:environment:) in conformance CoreUIDefaultSystemColorDefinition|
||84|22920:84|SwiftUICore|2.00 ms	 0,1%|0 s|specialized static CoreUIDefaultSystemColorDefinition.value(for:environment:)|
||85|22920:85|SwiftUICore|2.00 ms	 0,1%|0 s|CUIDesignLibraryCacheKey.fetch()|
||36|21840:36|SwiftUI|4.00 ms	 0,1%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||37|21840:37|SwiftUI|4.00 ms	 0,1%|0 s|PositionedNavigationDestinationProcessor.PollingRule.updateValue()|
||38|21840:38|SwiftUI|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||39|21840:39|AttributeGraph|4.00 ms	 0,1%|0 s|AGGraphGetWeakValue|
||40|21840:40|AttributeGraph|4.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||41|21840:41|AttributeGraph|4.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||42|21840:42|AttributeGraph|4.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||43|21840:43|SwiftUICore|4.00 ms	 0,1%|0 s|implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||44|21840:44|SwiftUI|4.00 ms	 0,1%|0 s|NavigationStackReader.AppliedBody.value.getter|
||45|21840:45|AttributeGraph|3.00 ms	 0,1%|0 s|AGGraphGetValue|
||46|21840:46|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::input_value_ref_slow(AG::data::ptr<AG::Node>, AG::AttributeID, unsigned int, unsigned int, AGSwiftMetadata const*, unsigned char&, long)|
||47|21840:47|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::update_attribute(AG::data::ptr<AG::Node>, unsigned int)|
||48|21840:48|AttributeGraph|3.00 ms	 0,1%|0 s|AG::Graph::UpdateStack::update()|
||49|21840:49|SwiftUICore|3.00 ms	 0,1%|0 s|partial apply for implicit closure #1 in closure #1 in closure #1 in Attribute.init<A>(_:)|
||50|21840:50|SwiftUICore|3.00 ms	 0,1%|0 s|DynamicBody.updateValue()|
||51|21840:51|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in DynamicBody.updateValue()|
||52|21840:52|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in closure #1 in DynamicBody.updateValue()|
||53|21840:53|SwiftUICore|3.00 ms	 0,1%|0 s|_DynamicPropertyBuffer.update(container:phase:)|
||54|21840:54|SwiftUICore|3.00 ms	 0,1%|0 s|static BoxVTable.update(elt:property:phase:)|
||55|21840:55|SwiftUICore|3.00 ms	 0,1%|0 s|StateObject.Box.update(property:phase:)|
||56|21840:56|SwiftUICore|3.00 ms	 0,1%|0 s|_DynamicPropertyBuffer.update(container:phase:)|
||57|21840:57|SwiftUICore|3.00 ms	 0,1%|0 s|static BoxVTable.update(elt:property:phase:)|
||58|21840:58|SwiftUICore|3.00 ms	 0,1%|0 s|ObservedObjectPropertyBox.update(property:phase:)|
||59|21840:59|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ObservedObjectPropertyBox.update(property:phase:)|
||60|21840:60|SwiftUI|3.00 ms	 0,1%|0 s|protocol witness for ObservableObject.objectWillChange.getter in conformance NavigationStateHost|
||61|21840:61|Combine|3.00 ms	 0,1%|0 s|ObservableObject<>.objectWillChange.getter|
||62|21840:62|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_forEachField(of:options:body:)|
||63|21840:63|Combine|3.00 ms	 0,1%|0 s|partial apply for closure #1 in ObservableObject<>.objectWillChange.getter|
||64|21840:64|Combine|3.00 ms	 0,1%|0 s|ObservableObject<>.applyFields(_:_:type:)|
||65|21840:65|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocol2|
||66|21840:66|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||34|21280:34|SwiftUICore|15.00 ms	 0,4%|0 s|GraphHost.instantiateIfNeeded()|
||35|21280:35|SwiftUICore|15.00 ms	 0,4%|0 s|GraphHost.instantiate()|
||36|21280:36|SwiftUICore|15.00 ms	 0,4%|0 s|ViewGraph.instantiateOutputs()|
||37|21280:37|SwiftUICore|15.00 ms	 0,4%|0 s|closure #1 in ViewGraph.instantiateOutputs()|
||38|21280:38|SwiftUICore|14.00 ms	 0,4%|0 s|closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||39|21280:39|SwiftUICore|14.00 ms	 0,4%|0 s|specialized closure #1 in closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||40|21280:40|SwiftUICore|14.00 ms	 0,4%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||41|21280:41|SwiftUICore|14.00 ms	 0,4%|0 s|static ViewModifier._makeView(modifier:inputs:body:)|
||42|21280:42|SwiftUICore|14.00 ms	 0,4%|0 s|static ViewModifier.makeView(modifier:inputs:body:)|
||43|21720:43|SwiftUICore|10.00 ms	 0,3%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||44|21720:44|SwiftUICore|10.00 ms	 0,3%|0 s|static ViewInputsModifier._makeView(modifier:inputs:body:)|
||45|21720:45|SwiftUICore|10.00 ms	 0,3%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||46|21720:46|SwiftUICore|10.00 ms	 0,3%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||47|21720:47|SwiftUICore|10.00 ms	 0,3%|0 s|static ViewModifier<>._makeView(modifier:inputs:body:)|
||48|21720:48|SwiftUICore|10.00 ms	 0,3%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||49|21720:49|SwiftUICore|10.00 ms	 0,3%|0 s|static _ViewModifier_Content._makeView(view:inputs:)|
||50|21720:50|SwiftUICore|10.00 ms	 0,3%|0 s|static ViewModifierContentProvider.providerMakeView(view:inputs:)|
||51|21720:51|SwiftUICore|10.00 ms	 0,3%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||52|21720:52|SwiftUICore|10.00 ms	 0,3%|0 s|static View._makeView(view:inputs:)|
||53|21720:53|SwiftUICore|10.00 ms	 0,3%|0 s|static View.makeView(view:inputs:)|
||54|21720:54|SwiftUICore|9.00 ms	 0,3%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||55|21720:55|SwiftUI|9.00 ms	 0,3%|0 s|protocol witness for static ViewModifier._makeView(modifier:inputs:body:) in conformance _TaskModifier2|
||56|21720:56|SwiftUICore|9.00 ms	 0,3%|0 s|static ViewModifier.makeDebuggableView(modifier:inputs:body:)|
||57|21720:57|SwiftUICore|9.00 ms	 0,3%|0 s|static ViewModifier._makeView(modifier:inputs:body:)|
||58|21720:58|SwiftUICore|9.00 ms	 0,3%|0 s|static ViewModifier.makeView(modifier:inputs:body:)|
||59|21720:59|SwiftUICore|9.00 ms	 0,3%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||60|21720:60|SwiftUICore|9.00 ms	 0,3%|0 s|static _AppearanceActionModifier._makeView(modifier:inputs:body:)|
||61|21720:61|SwiftUICore|9.00 ms	 0,3%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||62|21720:62|SwiftUICore|9.00 ms	 0,3%|0 s|static _ViewModifier_Content._makeView(view:inputs:)|
||63|21720:63|SwiftUICore|9.00 ms	 0,3%|0 s|static ViewModifierContentProvider.providerMakeView(view:inputs:)|
||64|21720:64|SwiftUICore|9.00 ms	 0,3%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||65|21720:65|SwiftUICore|9.00 ms	 0,3%|0 s|static View._makeView(view:inputs:)|
||66|21720:66|SwiftUICore|9.00 ms	 0,3%|0 s|static View.makeView(view:inputs:)|
||67|21720:67|SwiftUICore|7.00 ms	 0,2%|0 s|static View._makeView(view:inputs:)|
||68|21720:68|SwiftUICore|7.00 ms	 0,2%|0 s|static View.makeView(view:inputs:)|
||69|21720:69|SwiftUICore|6.00 ms	 0,2%|0 s|static _UnaryViewAdaptor._makeView(view:inputs:)|
||70|21720:70|SwiftUICore|6.00 ms	 0,2%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||71|21720:71|SwiftUICore|6.00 ms	 0,2%|0 s|static ViewModifier._makeView(modifier:inputs:body:)|
||72|21720:72|SwiftUICore|6.00 ms	 0,2%|0 s|static ViewModifier.makeView(modifier:inputs:body:)|
||73|21720:73|SwiftUICore|6.00 ms	 0,2%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||74|21720:74|SwiftUICore|6.00 ms	 0,2%|0 s|protocol witness for static ViewModifier._makeView(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||75|21720:75|SwiftUICore|6.00 ms	 0,2%|0 s|static StaticIf<>._makeView(modifier:inputs:body:)|
||76|21720:76|SwiftUICore|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||77|21720:77|SwiftUICore|6.00 ms	 0,2%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||78|21720:78|SwiftUICore|6.00 ms	 0,2%|0 s|static StaticIf<>._makeView(view:inputs:)|
||79|21720:79|SwiftUICore|6.00 ms	 0,2%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||80|21720:80|SwiftUI|6.00 ms	 0,2%|0 s|static IsSearchImplementedModifier._makeView(modifier:inputs:body:)|
||81|21720:81|SwiftUICore|6.00 ms	 0,2%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||82|21720:82|SwiftUICore|6.00 ms	 0,2%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||83|21720:83|SwiftUICore|6.00 ms	 0,2%|0 s|static ViewModifier<>._makeView(modifier:inputs:body:)|
||84|21720:84|SwiftUICore|6.00 ms	 0,2%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||85|21720:85|SwiftUICore|6.00 ms	 0,2%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||86|21720:86|SwiftUICore|6.00 ms	 0,2%|0 s|static ViewModifier<>._makeView(modifier:inputs:body:)|
||87|21720:87|SwiftUICore|6.00 ms	 0,2%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||88|21720:88|SwiftUICore|6.00 ms	 0,2%|0 s|static _ViewModifier_Content._makeView(view:inputs:)|
||89|21720:89|SwiftUICore|6.00 ms	 0,2%|0 s|static ViewModifierContentProvider.providerMakeView(view:inputs:)|
||90|21720:90|SwiftUICore|6.00 ms	 0,2%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||91|21720:91|SwiftUI|6.00 ms	 0,2%|1.00 ms|static NavigationStackReader._makeView(view:inputs:)|
||92|21640:92|SwiftUICore|5.00 ms	 0,1%|0 s|static View.makeDebuggableView(view:inputs:)|
||93|21640:93|SwiftUICore|5.00 ms	 0,1%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||94|21640:94|SwiftUICore|5.00 ms	 0,1%|0 s|static _PreferenceTransformModifier._makeView(modifier:inputs:body:)|
||95|21640:95|SwiftUICore|5.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||96|21640:96|SwiftUICore|5.00 ms	 0,1%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||97|21640:97|SwiftUI|5.00 ms	 0,1%|0 s|static PositionedNavigationDestinationProcessor._makeView(modifier:inputs:body:)|
||98|21640:98|SwiftUICore|5.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||99|21640:99|SwiftUI|5.00 ms	 0,1%|0 s|static NavigationStackStyledCore._makeView(view:inputs:)|
||100|21640:100|SwiftUICore|5.00 ms	 0,1%|0 s|static View.makeDebuggableView(view:inputs:)|
||101|21640:101|SwiftUICore|5.00 ms	 0,1%|0 s|static View._makeView(view:inputs:)|
||102|21640:102|SwiftUICore|5.00 ms	 0,1%|0 s|static View.makeView(view:inputs:)|
||103|21600:103|SwiftUICore|3.00 ms	 0,1%|0 s|static DynamicPropertyCache.fields(of:for:)|
||104|21600:104|AttributeGraph|3.00 ms	 0,1%|0 s|AGTypeApplyFields2|
||105|21600:105|AttributeGraph|3.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||106|21600:106|AttributeGraph|3.00 ms	 0,1%|0 s|AGTypeApplyFields2::Visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||107|21600:107|SwiftUICore|3.00 ms	 0,1%|0 s|partial apply for closure #2 in static DynamicPropertyCache.fields(of:for:)|
||108|21600:108|SwiftUICore|3.00 ms	 0,1%|0 s|closure #4 in static DynamicPropertyCache.fields(of:for:)|
||109|21600:109|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocol2|
||110|21600:110|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||103|21640:103|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||104|21640:104|SwiftUICore|2.00 ms	 0,1%|0 s|static _PreferenceWritingModifier._makeView(modifier:inputs:body:)|
||105|21640:105|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||106|21640:106|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||107|21640:107|SwiftUICore|2.00 ms	 0,1%|0 s|static ViewModifier<>._makeView(modifier:inputs:body:)|
||108|21640:108|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||109|21640:109|SwiftUICore|2.00 ms	 0,1%|0 s|static StyleableView._makeView(view:inputs:)|
||110|21640:110|SwiftUICore|2.00 ms	 0,1%|0 s|static StyleableView._makeView(view:inputs:)|
||111|21640:111|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||112|21640:112|SwiftUICore|2.00 ms	 0,1%|0 s|static StyleModifier._makeView(modifier:inputs:body:)|
||113|21640:113|SwiftUICore|2.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||114|21640:114|SwiftUICore|2.00 ms	 0,1%|0 s|static StyleableView._makeView(view:inputs:)|
||115|21640:115|SwiftUICore|2.00 ms	 0,1%|0 s|static StyleModifierType.makeView<A>(view:modifier:inputs:)|
||116|21640:116|SwiftUI|2.00 ms	 0,1%|0 s|static NavigationStackCore._makeView(view:inputs:)|
||117|21640:117|SwiftUICore|2.00 ms	 0,1%|0 s|static View.makeDebuggableView(view:inputs:)|
||118|21640:118|SwiftUICore|2.00 ms	 0,1%|0 s|static _VariadicView.Tree<>._makeView(view:inputs:)|
||119|21640:119|SwiftUICore|2.00 ms	 0,1%|0 s|static _VariadicView_ViewRoot._makeView(root:inputs:body:)|
||120|21640:120|SwiftUICore|2.00 ms	 0,1%|0 s|static _VariadicView_ViewRoot.makeView(root:inputs:body:)|
||43|21280:43|SwiftUICore|4.00 ms	 0,1%|0 s|static DynamicPropertyCache.fields(of:for:)|
||44|21280:44|AttributeGraph|4.00 ms	 0,1%|0 s|AGTypeApplyFields2|
||45|21280:45|AttributeGraph|4.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||46|21280:46|AttributeGraph|4.00 ms	 0,1%|0 s|AGTypeApplyFields2::Visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||47|21280:47|SwiftUICore|4.00 ms	 0,1%|0 s|partial apply for closure #2 in static DynamicPropertyCache.fields(of:for:)|
||48|21280:48|SwiftUICore|4.00 ms	 0,1%|0 s|closure #4 in static DynamicPropertyCache.fields(of:for:)|
||49|21280:49|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_conformsToProtocol2|
||50|21280:50|libswiftCore.dylib|4.00 ms	 0,1%|4.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||33|25360:33|SwiftUICore|3.00 ms	 0,1%|0 s|specialized update #1 () in ViewGraph.updateOutputs(async:)|
||34|25360:34|SwiftUI|3.00 ms	 0,1%|0 s|_UIHostingView.preferencesDidChange()|
||35|25360:35|SwiftUI|3.00 ms	 0,1%|0 s|UIHostingController.preferencesDidChange(_:)|
||36|25360:36|SwiftUI|2.00 ms	 0,1%|0 s|ToolbarBridge.preferencesDidChange<A>(_:hostingController:)|
||32|24280:32|SwiftUICore|20.00 ms	 0,6%|0 s|protocol witness for ViewGraphRenderHost.renderDisplayList(_:asynchronously:time:nextTime:targetTimestamp:version:maxVersion:) in conformance ViewGraph|
||33|24280:33|SwiftUICore|20.00 ms	 0,6%|0 s|ViewGraph.renderDisplayList(_:asynchronously:time:nextTime:targetTimestamp:version:maxVersion:)|
||34|24280:34|UIKitCore|20.00 ms	 0,6%|0 s|0x1c4fb1450 (UIKitCore +0x14ba633) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||35|24280:35|UIKitCore|20.00 ms	 0,6%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||36|24280:36|UIKitCore|20.00 ms	 0,6%|0 s|0x1c4f1de4c (UIKitCore +0x1426e5f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||37|24280:37|UIKitCore|20.00 ms	 0,6%|0 s|0x1c4f1de2c (UIKitCore +0x1426e3f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||38|24280:38|UIKitCore|20.00 ms	 0,6%|0 s|0x1c4fb16bc (UIKitCore +0x14ba70b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||39|24280:39|SwiftUICore|20.00 ms	 0,6%|0 s|closure #1 in renderOnMainThread #1 () in ViewGraph.renderDisplayList(_:asynchronously:time:nextTime:targetTimestamp:version:maxVersion:)|
||40|24280:40|SwiftUICore|20.00 ms	 0,6%|0 s|DisplayList.ViewUpdater.render(rootView:from:time:version:maxVersion:environment:)|
||41|24280:41|SwiftUICore|20.00 ms	 0,6%|0 s|DisplayList.ViewUpdater.update(container:from:parentState:)|
||42|24280:42|SwiftUICore|20.00 ms	 0,6%|0 s|DisplayList.ViewUpdater.updateInheritedView(container:from:parentState:)|
||43|24280:43|SwiftUICore|17.00 ms	 0,5%|0 s|DisplayList.ViewUpdater.updateItemView(container:from:localState:)|
||44|24280:44|SwiftUI|17.00 ms	 0,5%|0 s|@objc _UIHostingView.swiftui_insertManagedSubview(_:at:)|
||45|24280:45|SwiftUI|17.00 ms	 0,5%|0 s|_UIHostingView.swiftui_insertManagedSubview(_:at:)|
||46|24280:46|UIKitCore|17.00 ms	 0,5%|0 s|-[UIView(Internal) _addSubview:positioned:relativeTo:]|
||47|24280:47|UIKitCore|17.00 ms	 0,5%|0 s|-[UIView _postMovedFromSuperview:]|
||48|24280:48|UIKitCore|17.00 ms	 0,5%|0 s|__45-[UIView(Hierarchy) _postMovedFromSuperview:]_block_invoke|
||49|24280:49|UIKitCore|17.00 ms	 0,5%|0 s|-[UIView(Internal) _didMoveFromWindow:toWindow:]|
||50|24280:50|UIKitCore|17.00 ms	 0,5%|0 s|0x1c5163870 (UIKitCore +0x166c88f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||51|24280:51|UIKitCore|17.00 ms	 0,5%|0 s|0x1c51635dc (UIKitCore +0x166c72f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||52|24280:52|UIKitCore|17.00 ms	 0,5%|0 s|0x1c5162404 (UIKitCore +0x166b437) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||53|24280:53|UIKitCore|17.00 ms	 0,5%|0 s|0x1c516244c (UIKitCore +0x166b49b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||54|24280:54|UIKitCore|17.00 ms	 0,5%|0 s|-[_UIConstraintBasedLayoutHostingView setHostedView:]|
||55|24280:55|UIKitCore|17.00 ms	 0,5%|0 s|+[UIView(Animation) performWithoutAnimation:]|
||56|24280:56|UIKitCore|17.00 ms	 0,5%|0 s|-[UIView(Internal) _addSubview:positioned:relativeTo:]|
||57|24280:57|UIKitCore|15.00 ms	 0,4%|0 s|-[UIView _postMovedFromSuperview:]|
||58|24280:58|UIKitCore|15.00 ms	 0,4%|0 s|__45-[UIView(Hierarchy) _postMovedFromSuperview:]_block_invoke|
||59|24280:59|UIKitCore|15.00 ms	 0,4%|0 s|-[UIView(Internal) _didMoveFromWindow:toWindow:]|
||60|24280:60|UIKitCore|15.00 ms	 0,4%|0 s|-[UINavigationController viewDidMoveToWindow:shouldAppearOrDisappear:]|
||61|24280:61|UIKitCore|15.00 ms	 0,4%|0 s|-[UIViewController viewDidMoveToWindow:shouldAppearOrDisappear:]|
||62|24280:62|UIKitCore|15.00 ms	 0,4%|0 s|-[UINavigationController _updateBarsForCurrentInterfaceOrientationAndForceBarLayout:]|
||63|24280:63|UIKitCore|14.00 ms	 0,4%|0 s|-[UINavigationController _positionNavigationBarHidden:edge:]|
||64|24280:64|UIKitCore|13.00 ms	 0,4%|0 s|-[UINavigationController _positionNavigationBarHidden:edge:initialOffset:]|
||65|24280:65|UIKitCore|12.00 ms	 0,3%|0 s|-[UIView(Hierarchy) layoutBelowIfNeeded]|
||66|24280:66|QuartzCore|12.00 ms	 0,3%|0 s|CA::Layer::update_if_needed_(CA::Transaction*, CA::LayerUpdateReason)|
||67|24280:67|QuartzCore|12.00 ms	 0,3%|0 s|CA::Layer::perform_update_(CA::Layer*, CALayer*, unsigned int, CA::LayerUpdateReason, CA::Transaction*)|
||68|24280:68|QuartzCore|12.00 ms	 0,3%|0 s|-[CALayer layoutSublayers]|
||69|24280:69|UIKitCore|5.00 ms	 0,1%|0 s|-[UINavigationBar layoutSublayersOfLayer:]|
||70|24280:70|UIKitCore|5.00 ms	 0,1%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||71|24280:71|UIKitCore|5.00 ms	 0,1%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||72|24280:72|UIKitCore|5.00 ms	 0,1%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||73|24280:73|UIKitCore|5.00 ms	 0,1%|0 s|-[UINavigationBar layoutSubviews]|
||74|24280:74|UIKitCore|4.00 ms	 0,1%|0 s|0x1c5257c9c (UIKitCore +0x1760cbb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||75|24280:75|UIKitCore|4.00 ms	 0,1%|0 s|0x1c5255dec (UIKitCore +0x175f22f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||76|24280:76|UIKitCore|3.00 ms	 0,1%|0 s|0x1c52658c4 (UIKitCore +0x176f77f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||69|24600:69|UIKitCore|4.00 ms	 0,1%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||70|24600:70|UIKitCore|4.00 ms	 0,1%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||71|24600:71|UIKitCore|4.00 ms	 0,1%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||72|24600:72|UIKitCore|4.00 ms	 0,1%|0 s|0x1c4ed8604 (UIKitCore +0x13e1623) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||73|24600:73|UIKitCore|4.00 ms	 0,1%|0 s|0x1c4ed85a0 (UIKitCore +0x13e15ef) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||74|24600:74|UIKitCore|4.00 ms	 0,1%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||75|24600:75|SwiftUICore|4.00 ms	 0,1%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||76|24600:76|SwiftUICore|4.00 ms	 0,1%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||77|24600:77|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraph.updateOutputs(at:)|
||78|24600:78|SwiftUICore|3.00 ms	 0,1%|0 s|GraphHost.runTransaction()|
||79|24600:79|SwiftUICore|3.00 ms	 0,1%|0 s|GraphHost.instantiateIfNeeded()|
||80|24600:80|SwiftUICore|3.00 ms	 0,1%|0 s|GraphHost.instantiate()|
||81|24600:81|SwiftUICore|3.00 ms	 0,1%|0 s|ViewGraph.instantiateOutputs()|
||82|24600:82|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ViewGraph.instantiateOutputs()|
||83|24600:83|SwiftUICore|3.00 ms	 0,1%|0 s|closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||84|24600:84|SwiftUICore|3.00 ms	 0,1%|0 s|specialized closure #1 in closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||85|24600:85|SwiftUICore|3.00 ms	 0,1%|0 s|static View._makeView(view:inputs:)|
||86|24600:86|SwiftUICore|3.00 ms	 0,1%|0 s|static View.makeView(view:inputs:)|
||87|24600:87|SwiftUICore|3.00 ms	 0,1%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||88|24600:88|SwiftUICore|3.00 ms	 0,1%|0 s|static ViewModifier<>._makeView(modifier:inputs:body:)|
||89|24600:89|SwiftUICore|3.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||90|24600:90|SwiftUICore|3.00 ms	 0,1%|0 s|static View._makeView(view:inputs:)|
||91|24600:91|SwiftUICore|3.00 ms	 0,1%|0 s|static View.makeView(view:inputs:)|
||92|24600:92|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||93|24600:93|SwiftUICore|2.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeView(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||94|24600:94|SwiftUICore|2.00 ms	 0,1%|0 s|static StaticIf<>._makeView(modifier:inputs:body:)|
||95|24600:95|SwiftUICore|2.00 ms	 0,1%|0 s|static GlassEffectContainerModifier._makeView(modifier:inputs:body:)|
||96|24600:96|SwiftUICore|2.00 ms	 0,1%|0 s|static ContainerStorageView._makeView(view:inputs:)|
||97|24600:97|SwiftUICore|2.00 ms	 0,1%|0 s|specialized static View.makeView(view:inputs:)|
||69|24440:69|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f79190 (UIKitCore +0x14821db) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||70|24440:70|UIKitCore|3.00 ms	 0,1%|0 s|-[UIView(CALayerDelegate) layoutSublayersOfLayer:]|
||71|24440:71|UIKitCore|3.00 ms	 0,1%|0 s|0x1c52eee10 (UIKitCore +0x17f7e2f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||72|24440:72|UIKitCore|3.00 ms	 0,1%|0 s|0x1c52ee960 (UIKitCore +0x17f7afb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||73|24440:73|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f7c048 (UIKitCore +0x1485067) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||74|24440:74|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f7bca0 (UIKitCore +0x1484f53) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||75|24440:75|UIKitCore|3.00 ms	 0,1%|0 s|+[UITraitCollection _performWithFallbackEnvironment:block:]|
||76|24440:76|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f1de4c (UIKitCore +0x1426e5f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||77|24440:77|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f1de2c (UIKitCore +0x1426e3f) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||78|24440:78|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f831c0 (UIKitCore +0x148c1e7) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||79|24440:79|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4f792c4 (UIKitCore +0x1483c7b) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||43|25640:43|SwiftUICore|3.00 ms	 0,1%|0 s|DisplayList.ViewUpdater.update(container:from:parentState:)|
||44|25640:44|SwiftUICore|3.00 ms	 0,1%|0 s|DisplayList.ViewUpdater.updateInheritedView(container:from:parentState:)|
||45|25640:45|SwiftUICore|3.00 ms	 0,1%|0 s|DisplayList.ViewUpdater.updateItemView(container:from:localState:)|
||46|25640:46|SwiftUI|2.00 ms	 0,1%|0 s|@objc _UIHostingView.swiftui_insertManagedSubview(_:at:)|
||47|25640:47|SwiftUI|2.00 ms	 0,1%|0 s|_UIHostingView.swiftui_insertManagedSubview(_:at:)|
||48|25640:48|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView(Internal) _addSubview:positioned:relativeTo:]|
||49|25640:49|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView _postMovedFromSuperview:]|
||50|25640:50|UIKitCore|2.00 ms	 0,1%|0 s|__45-[UIView(Hierarchy) _postMovedFromSuperview:]_block_invoke|
||51|25640:51|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView(Internal) _didMoveFromWindow:toWindow:]|
||52|25640:52|UIKitCore|2.00 ms	 0,1%|0 s|-[UICollectionView _didMoveFromWindow:toWindow:]|
||53|25640:53|UIKitCore|2.00 ms	 0,1%|0 s|-[UIScrollView _didMoveFromWindow:toWindow:]|
||32|23920:32|SwiftUICore|6.00 ms	 0,2%|0 s|UpdateGroup.dispatchActions()|
||33|23920:33|SwiftUICore|6.00 ms	 0,2%|0 s|dispatch #1 () in UpdateGroup.dispatchActions()|
||34|23920:34|SwiftUICore|6.00 ms	 0,2%|0 s|UpdateGroup.Action.callAsFunction()|
||35|23920:35|SwiftUICore|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||36|23920:36|SwiftUICore|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||37|23920:37|SwiftUI|3.00 ms	 0,1%|0 s|closure #1 in _TaskModifier2.InnerModifier.body(content:)|
||38|23920:38|SwiftUI|3.00 ms	 0,1%|0 s|specialized static Task<>.immediate(name:priority:executorPreference:operation:)|
||39|23920:39|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift_task_create_commonImpl(unsigned long, swift::TaskOptionRecord*, swift::TargetMetadata<swift::InProcess> const*, void (swift::AsyncContext* swift_async_context) swiftasynccall*, void*, unsigned long)|
||40|23920:40|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::task_create(swift::AsyncTask*, swift::AsyncTask*, swift::TaskGroup*, swift::AsyncLet*, unsigned char, bool, bool, bool, bool, bool, bool, char const*)|
||41|23920:41|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_once_callout|
||42|23920:42|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||43|23920:43|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::setupLogs(void*)|
||44|23920:44|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_create|
||45|23920:45|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_preferences_refresh|
||46|23920:46|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_preferences_load|
||47|23920:47|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_trace_read_plist_at|
||48|23920:48|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_trace_read_file_at|
||49|23920:49|libsystem_kernel.dylib|2.00 ms	 0,1%|0 s|openat [disassembly]|
||50|23920:50|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__openat [disassembly]|
||32|21120:32|SwiftUICore|6.00 ms	 0,2%|0 s|ViewGraphRootValueUpdater.updateGraph()|
||33|21120:33|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in ViewGraphRootValueUpdater.updateGraph()|
||34|21120:34|SwiftUI|6.00 ms	 0,2%|0 s|_UIHostingView.updateEnvironment()|
||35|21120:35|UIKitCore|6.00 ms	 0,2%|0 s|0x1c4fab948 (UIKitCore +0x14b4bff) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||36|21120:36|SwiftUI|5.00 ms	 0,1%|0 s|_UIHostingView.baseDidUpdateEnvironment(_:)|
||37|21120:37|SwiftUI|3.00 ms	 0,1%|0 s|specialized PencilEventsBridge.updateEnvironment(_:)|
||38|21120:38|UIKitCore|3.00 ms	 0,1%|0 s|+[_UIPencilPreferences preferredTapAction]|
||39|21120:39|UIKitCore|3.00 ms	 0,1%|0 s|+[_UIPencilPreferences sharedPreferences]|
||40|21120:40|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_once_callout|
||41|21120:41|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||42|21120:42|UIKitCore|3.00 ms	 0,1%|0 s|__41+[_UIPencilPreferences sharedPreferences]_block_invoke|
||43|21120:43|UIKitCore|3.00 ms	 0,1%|0 s|-[_UIPencilPreferences init]|
||44|21120:44|Foundation|3.00 ms	 0,1%|0 s|-[NSObject(NSKeyValueObserverRegistration) addObserver:forKeyPath:options:context:]|
||45|21120:45|Foundation|3.00 ms	 0,1%|0 s|-[NSObject(NSKeyValueObserverRegistration) _addObserver:forProperty:options:context:]|
||46|21120:46|Foundation|3.00 ms	 0,1%|0 s|_NSKeyValueReplaceObservationInfoForObject|
||47|21120:47|CoreFoundation|3.00 ms	 0,1%|0 s|_CFPrefsRegisterUserDefaultsInstanceWithCloudConfigurationURL|
||48|21120:48|CoreFoundation|3.00 ms	 0,1%|0 s|-[_CFXPreferences registerUserDefaultsInstance:configurationURL:]|
||49|21120:49|CoreFoundation|3.00 ms	 0,1%|0 s|-[_CFXPreferences withSearchListForIdentifier:container:cloudConfigurationURL:perform:]|
||50|21120:50|CoreFoundation|3.00 ms	 0,1%|0 s|normalizeQuintuplet|
||51|21120:51|CoreFoundation|3.00 ms	 0,1%|0 s|__108-[_CFXPreferences(SearchListAdditions) withSearchListForIdentifier:container:cloudConfigurationURL:perform:]_block_invoke|
||52|21120:52|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource addPreferencesObserver:]|
||53|21120:53|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_setObservingContents:]|
||54|21120:54|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsPlistSource alreadylocked_createObserverUpdateMessageWithOperation:forRole:]|
||55|21120:55|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsPlistSource createSynchronizeMessage]|
||56|21120:56|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsPlistSource createSynchronizeMessage].cold.2|
||57|21120:57|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsPlistSource _isSharedInTheiOSSimulator]|
||58|21120:58|CoreFoundation|3.00 ms	 0,1%|0 s|hasSharedPreferenceEntitlementForDomain|
||59|21120:59|libxpc.dylib|3.00 ms	 0,1%|0 s|xpc_copy_entitlement_for_self|
||60|21120:60|libxpc.dylib|3.00 ms	 0,1%|0 s|_xpc_copy_entitlements|
||61|21120:61|libxpc.dylib|3.00 ms	 0,1%|0 s|_xpc_copy_entitlements_data|
||62|21120:62|libsystem_sim_kernel.dylib|3.00 ms	 0,1%|0 s|csops_internal|
||63|21120:63|libsystem_sim_kernel.dylib|3.00 ms	 0,1%|0 s|_sim_load_entitlements_blob|
||64|21120:64|libsystem_kernel.dylib|2.00 ms	 0,1%|0 s|open [disassembly]|
||65|21120:65|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__open [disassembly]|
||27|25240:27|UIKitCore|9.00 ms	 0,3%|0 s|0x1c4ed8604 (UIKitCore +0x13e1623) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||28|25240:28|UIKitCore|9.00 ms	 0,3%|0 s|0x1c4ed85a0 (UIKitCore +0x13e15ef) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||29|25240:29|UIKitCore|9.00 ms	 0,3%|0 s|0x1c4faaac4 (UIKitCore +0x14b3c07) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||30|25240:30|SwiftUICore|9.00 ms	 0,3%|0 s|ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||31|25240:31|SwiftUICore|9.00 ms	 0,3%|0 s|closure #1 in ViewGraphRootValueUpdater.render(interval:updateDisplayList:targetTimestamp:)|
||32|25240:32|SwiftUICore|9.00 ms	 0,3%|0 s|ViewGraph.updateOutputs(at:)|
||33|25240:33|SwiftUICore|9.00 ms	 0,3%|0 s|GraphHost.runTransaction()|
||34|25240:34|SwiftUICore|8.00 ms	 0,2%|0 s|GraphHost.instantiateIfNeeded()|
||35|25240:35|SwiftUICore|8.00 ms	 0,2%|0 s|GraphHost.instantiate()|
||36|25240:36|SwiftUICore|8.00 ms	 0,2%|0 s|ViewGraph.instantiateOutputs()|
||37|25240:37|SwiftUICore|8.00 ms	 0,2%|0 s|closure #1 in ViewGraph.instantiateOutputs()|
||38|25240:38|SwiftUICore|8.00 ms	 0,2%|0 s|closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||39|25240:39|SwiftUICore|8.00 ms	 0,2%|0 s|specialized closure #1 in closure #1 in ViewGraph.init<A>(updateGroup:rootViewType:requestedOutputs:)|
||40|25240:40|SwiftUICore|8.00 ms	 0,2%|0 s|static View._makeView(view:inputs:)|
||41|25240:41|SwiftUICore|8.00 ms	 0,2%|0 s|static View.makeView(view:inputs:)|
||42|25240:42|SwiftUICore|7.00 ms	 0,2%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||43|25240:43|SwiftUICore|7.00 ms	 0,2%|0 s|static ViewModifier<>._makeView(modifier:inputs:body:)|
||44|25240:44|SwiftUICore|7.00 ms	 0,2%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||45|25240:45|SwiftUICore|7.00 ms	 0,2%|0 s|static View._makeView(view:inputs:)|
||46|25240:46|SwiftUICore|7.00 ms	 0,2%|0 s|static View.makeView(view:inputs:)|
||47|25240:47|SwiftUICore|6.00 ms	 0,2%|0 s|static ModifiedContent<>._makeView(view:inputs:)|
||48|25240:48|SwiftUICore|6.00 ms	 0,2%|0 s|static ViewModifier<>._makeView(modifier:inputs:body:)|
||49|25240:49|SwiftUICore|6.00 ms	 0,2%|0 s|closure #2 in static ModifiedContent<>._makeView(view:inputs:)|
||50|25240:50|SwiftUICore|6.00 ms	 0,2%|0 s|static View._makeView(view:inputs:)|
||51|25240:51|SwiftUICore|6.00 ms	 0,2%|0 s|static View.makeView(view:inputs:)|
||52|25240:52|SwiftUICore|6.00 ms	 0,2%|0 s|static GeometryReader._makeView(view:inputs:)|
||53|25240:53|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in static GeometryReader._makeView(view:inputs:)|
||54|25240:54|SwiftUICore|6.00 ms	 0,2%|0 s|static _VariadicView.Tree<>._makeView(view:inputs:)|
||55|25240:55|SwiftUICore|6.00 ms	 0,2%|0 s|static _LayoutRoot._makeView(root:inputs:body:)|
||56|25240:56|SwiftUICore|6.00 ms	 0,2%|0 s|protocol witness for static Layout._makeLayoutView(root:inputs:body:) in conformance GeometryReaderLayout|
||57|25240:57|SwiftUICore|6.00 ms	 0,2%|0 s|specialized static Layout.makeLayoutView(root:inputs:body:)|
||58|25240:58|SwiftUICore|6.00 ms	 0,2%|0 s|specialized static Layout.makeStaticView(root:inputs:properties:dynamicProperties:list:)|
||59|25240:59|SwiftUICore|6.00 ms	 0,2%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||60|25240:60|SwiftUICore|6.00 ms	 0,2%|0 s|protocol witness for _ViewList_Elements.makeElements(from:inputs:body:) in conformance ModifiedElements|
||61|25240:61|SwiftUICore|6.00 ms	 0,2%|0 s|UnaryElements.makeElements(from:inputs:body:)|
||62|25240:62|SwiftUICore|6.00 ms	 0,2%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||63|25240:63|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||64|25240:64|SwiftUICore|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||65|25240:65|SwiftUICore|6.00 ms	 0,2%|0 s|partial apply for closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||66|25240:66|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||67|25240:67|SwiftUICore|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||68|25240:68|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in closure #1 in _ViewList_Elements.makeAllElements(inputs:body:)|
||69|25240:69|SwiftUICore|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||70|25240:70|SwiftUICore|6.00 ms	 0,2%|0 s|closure #2 in static Layout.makeStaticView(root:inputs:properties:dynamicProperties:list:)|
||71|25240:71|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||72|25240:72|SwiftUICore|6.00 ms	 0,2%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||73|25240:73|SwiftUICore|6.00 ms	 0,2%|0 s|protocol witness for static ViewModifier._makeView(modifier:inputs:body:) in conformance _SafeAreaRegionsIgnoringLayout|
||74|25240:74|SwiftUICore|6.00 ms	 0,2%|0 s|specialized static UnaryLayout<>.makeViewImpl(modifier:inputs:body:)|
||75|25240:75|SwiftUICore|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||76|25240:76|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||77|25240:77|SwiftUICore|6.00 ms	 0,2%|0 s|specialized project #1 <A>(_:) in closure #1 in closure #1 in closure #1 in ModifiedElements.makeElements(from:inputs:body:)|
||78|25240:78|SwiftUICore|6.00 ms	 0,2%|0 s|protocol witness for static ViewModifier._makeView(modifier:inputs:body:) in conformance _SafeAreaRegionsIgnoringLayout|
||79|25240:79|SwiftUICore|6.00 ms	 0,2%|0 s|specialized static UnaryLayout<>.makeViewImpl(modifier:inputs:body:)|
||80|25240:80|SwiftUICore|6.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||81|25240:81|SwiftUICore|6.00 ms	 0,2%|0 s|closure #1 in UnaryElements.makeElements(from:inputs:body:)|
||82|25240:82|SwiftUICore|6.00 ms	 0,2%|0 s|protocol witness for UnaryViewGenerator.makeView(inputs:) in conformance TypedUnaryViewGenerator|
||83|25240:83|SwiftUICore|6.00 ms	 0,2%|0 s|project #1 <A>(_:) in TypedUnaryViewGenerator.makeView(inputs:)|
||84|25240:84|SwiftUICore|6.00 ms	 0,2%|0 s|static VStack._makeView(view:inputs:)|
||85|25240:85|SwiftUICore|6.00 ms	 0,2%|0 s|static _VariadicView.Tree<>._makeView(view:inputs:)|
||86|25240:86|SwiftUICore|6.00 ms	 0,2%|0 s|protocol witness for static _VariadicView_ViewRoot._makeView(root:inputs:body:) in conformance _VStackLayout|
||87|25240:87|SwiftUICore|6.00 ms	 0,2%|0 s|specialized static Layout.makeLayoutView(root:inputs:body:)|
||88|25240:88|SwiftUICore|5.00 ms	 0,1%|0 s|closure #2 in static _VariadicView.Tree<>._makeView(view:inputs:)|
||89|25240:89|SwiftUICore|5.00 ms	 0,1%|0 s|static TupleContent<each A>._makeViewList(view:inputs:)|
||90|25240:90|SwiftUICore|5.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||91|25240:91|SwiftUICore|5.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||92|25240:92|SwiftUICore|5.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance _OpacityEffect|
||93|25240:93|SwiftUICore|5.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||94|25240:94|SwiftUICore|5.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||95|25240:95|SwiftUICore|5.00 ms	 0,1%|0 s|static ViewModifier._makeViewList(modifier:inputs:body:)|
||96|25240:96|SwiftUICore|5.00 ms	 0,1%|0 s|static ViewModifier.makeViewList(modifier:inputs:body:)|
||97|25240:97|SwiftUICore|4.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||98|25240:98|SwiftUICore|4.00 ms	 0,1%|0 s|static _AppearanceActionModifier._makeViewList(modifier:inputs:body:)|
||99|25240:99|SwiftUICore|4.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||100|25240:100|SwiftUICore|4.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||101|25240:101|SwiftUICore|4.00 ms	 0,1%|0 s|static _ValueActionModifier2._makeViewList(modifier:inputs:body:)|
||102|25240:102|SwiftUICore|4.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||103|25240:103|SwiftUICore|4.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||104|25240:104|SwiftUICore|4.00 ms	 0,1%|0 s|static ViewModifier<>._makeViewList(modifier:inputs:body:)|
||105|25240:105|SwiftUICore|4.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||106|25240:106|SwiftUICore|4.00 ms	 0,1%|0 s|static _ViewModifier_Content._makeViewList(view:inputs:)|
||107|25240:107|SwiftUICore|4.00 ms	 0,1%|0 s|static ViewModifierContentProvider.providerMakeViewList(view:inputs:)|
||108|25240:108|SwiftUICore|4.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||109|25240:109|SwiftUICore|4.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||110|25240:110|SwiftUICore|4.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance <> StaticIf<A, B, C>|
||111|25240:111|SwiftUICore|4.00 ms	 0,1%|0 s|static StaticIf<>._makeViewList(modifier:inputs:body:)|
||112|25240:112|SwiftUICore|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||113|25240:113|SwiftUICore|4.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||114|25240:114|SwiftUICore|4.00 ms	 0,1%|0 s|static View._makeViewList(view:inputs:)|
||115|25240:115|SwiftUICore|4.00 ms	 0,1%|0 s|static View.makeViewList(view:inputs:)|
||116|25240:116|SwiftUICore|3.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||117|25240:117|SwiftUICore|3.00 ms	 0,1%|0 s|protocol witness for static ViewModifier._makeViewList(modifier:inputs:body:) in conformance _FlexFrameLayout|
||118|25240:118|SwiftUICore|3.00 ms	 0,1%|0 s|closure #2 in static ModifiedContent<>._makeViewList(view:inputs:)|
||119|25240:119|SwiftUICore|3.00 ms	 0,1%|0 s|static View._makeViewList(view:inputs:)|
||120|25240:120|SwiftUICore|3.00 ms	 0,1%|0 s|static View.makeViewList(view:inputs:)|
||121|25240:121|SwiftUICore|2.00 ms	 0,1%|0 s|static View._makeViewList(view:inputs:)|
||122|25240:122|SwiftUICore|2.00 ms	 0,1%|0 s|static View.makeViewList(view:inputs:)|
||123|25240:123|SwiftUICore|2.00 ms	 0,1%|0 s|static ModifiedContent<>._makeViewList(view:inputs:)|
||124|25240:124|SwiftUICore|2.00 ms	 0,1%|0 s|static ViewModifier<>._makeViewList(modifier:inputs:body:)|
||25|24840:25|UIKitCore|2.00 ms	 0,1%|0 s|-[UIViewController __viewIsAppearing:skipWindowCheck:]|
||26|24840:26|UIKitCore|2.00 ms	 0,1%|0 s|-[UINavigationController viewIsAppearing:]|
||23|24800:23|QuartzCore|2.00 ms	 0,1%|0 s|-[CALayer _performPreLayoutUpdate]|
||24|24800:24|UIKitCore|2.00 ms	 0,1%|0 s|-[UIView(CALayerDelegate) _performPreLayoutUpdateOfLayer:]|
||21|25800:21|QuartzCore|4.00 ms	 0,1%|0 s|-[CALayer _display]|
||22|25800:22|QuartzCore|2.00 ms	 0,1%|0 s|invocation function for block in CA::Layer::display_()|
||23|25800:23|QuartzCore|2.00 ms	 0,1%|0 s|CABackingStoreUpdate_|
||24|25800:24|CoreGraphics|2.00 ms	 0,1%|0 s|CGDisplayListDrawInContextDelegate|
||25|25800:25|CoreGraphics|2.00 ms	 0,1%|0 s|CG::DisplayList::executeEntries(std::__1::__wrap_iter<std::__1::shared_ptr<CG::DisplayListEntry const>*>, std::__1::__wrap_iter<std::__1::shared_ptr<CG::DisplayListEntry const>*>, CGContextDelegate*, CGRenderingState*, CGGStack*, CGRect const*, __CFDictionary const*, bool)|
||26|25800:26|CoreGraphics|2.00 ms	 0,1%|0 s|ripc_DrawGlyphs|
||27|25800:27|CoreGraphics|2.00 ms	 0,1%|0 s|draw_glyph_bitmaps|
||28|25800:28|CoreGraphics|2.00 ms	 0,1%|0 s|render_glyphs|
||29|25800:29|CoreGraphics|2.00 ms	 0,1%|0 s|CGGlyphBuilderLockBitmaps|
||16|26000:16|UIKitCore|3.00 ms	 0,1%|0 s|_cleanUpAfterCAFlushAndRunDeferredBlocks|
||17|26000:17|UIKitCore|3.00 ms	 0,1%|0 s|_runAfterCACommitDeferredBlocks|
||18|26000:18|UIKitCore|3.00 ms	 0,1%|0 s|-[_UIAfterCACommitQueue flush]|
||19|26000:19|UIKitCore|3.00 ms	 0,1%|0 s|-[_UIAfterCACommitBlock run]|
||14|27440:14|CoreFoundation|100.00 ms	 2,8%|0 s|__CFRUNLOOP_IS_SERVICING_THE_MAIN_DISPATCH_QUEUE__|
||15|27440:15|libdispatch.dylib|100.00 ms	 2,8%|0 s|_dispatch_main_queue_callback_4CF|
||16|27440:16|libdispatch.dylib|100.00 ms	 2,8%|0 s|_dispatch_main_queue_drain|
||17|72360:17|libswift_Concurrency.dylib|89.00 ms	 2,5%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||18|72360:18|libswift_Concurrency.dylib|89.00 ms	 2,5%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||19|72360:19|libobjc.A.dylib|52.00 ms	 1,5%|0 s|objc_autoreleasePoolPop|
||20|72360:20|libobjc.A.dylib|52.00 ms	 1,5%|0 s|AutoreleasePoolPage::releaseUntil(objc_object**)|
||21|72360:21|Foundation|52.00 ms	 1,5%|0 s|-[NSSimpleRegularExpressionCheckingResult dealloc]|
||22|71200:22|Foundation|50.00 ms	 1,4%|0 s|-[NSRegularExpression dealloc]|
||23|71200:23|libicucore.A.dylib|49.00 ms	 1,4%|0 s|uregex_close|
||24|71200:24|libicucore.A.dylib|48.00 ms	 1,4%|1.00 ms|0x1d160f5e8 (libicucore.A.dylib +0x22562f) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||25|72080:25|libicucore.A.dylib|36.00 ms	 1,0%|0 s|icu::RegexPattern::~RegexPattern()|
||26|72080:26|libicucore.A.dylib|35.00 ms	 1,0%|0 s|icu::RegexPattern::zap()|
||27|71520:27|libicucore.A.dylib|26.00 ms	 0,7%|6.00 ms|icu::UnicodeSet::~UnicodeSet()|
||28|72200:28|libsystem_malloc.dylib|13.00 ms	 0,4%|1.00 ms|__xzm_xzone_free_to_freelist_chunk|
||29|71080:29|libsystem_malloc.dylib|12.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||30|71080:30|libsystem_kernel.dylib|12.00 ms	 0,3%|12.00 ms|madvise [disassembly]|
||28|70720:28|libsystem_malloc.dylib|6.00 ms	 0,2%|0 s|_xzm_free_tc|
||29|70720:29|libsystem_platform.dylib|6.00 ms	 0,2%|6.00 ms|_platform_memset [disassembly]|
||27|70880:27|libsystem_malloc.dylib|4.00 ms	 0,1%|0 s|__xzm_xzone_free_to_freelist_chunk|
||28|70880:28|libsystem_malloc.dylib|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||29|70880:29|libsystem_kernel.dylib|4.00 ms	 0,1%|4.00 ms|madvise [disassembly]|
||27|72080:27|libsystem_malloc.dylib|2.00 ms	 0,1%|1.00 ms|_xzm_free_tc|
||25|71720:25|libicucore.A.dylib|6.00 ms	 0,2%|0 s|icu::RegexMatcher::~RegexMatcher()|
||26|72120:26|libicucore.A.dylib|3.00 ms	 0,1%|0 s|utext_close|
||27|72120:27|libsystem_malloc.dylib|3.00 ms	 0,1%|1.00 ms|__xzm_xzone_free_to_freelist_chunk|
||28|72520:28|libsystem_malloc.dylib|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||29|72520:29|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|madvise [disassembly]|
||26|71720:26|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UVector64::~UVector64()|
||27|71720:27|libsystem_malloc.dylib|2.00 ms	 0,1%|0 s|__xzm_xzone_free_to_freelist_chunk|
||28|71720:28|libsystem_malloc.dylib|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||29|71720:29|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|madvise [disassembly]|
||25|71240:25|libsystem_malloc.dylib|5.00 ms	 0,1%|0 s|__xzm_xzone_free_to_freelist_chunk|
||26|71240:26|libsystem_malloc.dylib|5.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||27|71240:27|libsystem_kernel.dylib|5.00 ms	 0,1%|5.00 ms|madvise [disassembly]|
||22|72360:22|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|__xzm_xzone_free_to_freelist_chunk|
||19|126400:19|libswift_Concurrency.dylib|14.00 ms	 0,4%|0 s|swift::AsyncTask::flagAsRunning()|
||20|126400:20|libswift_Concurrency.dylib|14.00 ms	 0,4%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||21|126400:21|libswift_Concurrency.dylib|14.00 ms	 0,4%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||22|126400:22|libsystem_trace.dylib|14.00 ms	 0,4%|0 s|_os_signpost_emit_with_name_impl|
||23|126400:23|libsystem_trace.dylib|14.00 ms	 0,4%|0 s|__os_signpost_emit_impl|
||24|126400:24|libsystem_trace.dylib|14.00 ms	 0,4%|0 s|_os_log_impl_flatten_and_send|
||25|126400:25|libsystem_trace.dylib|14.00 ms	 0,4%|0 s|os_log_backtrace_create_from_return_address|
||26|126400:26|libsystem_trace.dylib|13.00 ms	 0,4%|1.00 ms|os_log_backtrace_create_from_pcs|
||27|110720:27|libsystem_c.dylib|12.00 ms	 0,3%|0 s|backtrace_image_offsets|
||28|110720:28|dyld_sim|12.00 ms	 0,3%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||29|110720:29|dyld_sim|12.00 ms	 0,3%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||30|110720:30|dyld_sim|12.00 ms	 0,3%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||31|110720:31|dyld_sim|11.00 ms	 0,3%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||32|110720:32|dyld_sim|11.00 ms	 0,3%|2.00 ms|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||33|93600:33|dyld_sim|7.00 ms	 0,2%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||34|93600:34|dyld_sim|6.00 ms	 0,2%|3.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||35|91640:35|dyld_sim|3.00 ms	 0,1%|1.00 ms|invocation function for block in mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||36|93040:36|dyld_sim|2.00 ms	 0,1%|2.00 ms|<deduplicated_symbol> [disassembly]|
||33|93880:33|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::preferredLoadAddress() const [disassembly]|
||19|98120:19|libswift_Concurrency.dylib|10.00 ms	 0,3%|0 s|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||20|103200:20|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::concurrency::trace::task_flags_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool)|
||21|103200:21|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||22|103200:22|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||23|103200:23|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||24|103200:24|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||25|103200:25|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||26|103200:26|libsystem_c.dylib|4.00 ms	 0,1%|0 s|backtrace_image_offsets|
||27|103200:27|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||28|103200:28|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||29|103200:29|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||30|103200:30|dyld_sim|4.00 ms	 0,1%|1.00 ms|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||31|125160:31|dyld_sim|3.00 ms	 0,1%|1.00 ms|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||32|82520:32|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||33|82520:33|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||34|82520:34|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||35|82520:35|dyld_sim|2.00 ms	 0,1%|2.00 ms|<deduplicated_symbol> [disassembly]|
||20|98120:20|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift_task_enqueueGlobal|
||21|98120:21|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::concurrency::trace::job_enqueue_global(swift::Job*)|
||22|98120:22|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||23|98120:23|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||24|98120:24|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||25|98120:25|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||26|98120:26|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||27|98120:27|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||28|98120:28|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||29|98120:29|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||30|98120:30|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||31|98120:31|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||32|98120:32|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||33|98120:33|dyld_sim|3.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||34|98120:34|dyld_sim|2.00 ms	 0,1%|2.00 ms|invocation function for block in mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||20|100440:20|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::addStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<bool (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||21|100440:21|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||22|100440:22|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||23|100440:23|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||24|100440:24|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||25|100440:25|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||26|100440:26|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||27|100440:27|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||28|100440:28|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||19|112600:19|libsystem_trace.dylib|8.00 ms	 0,2%|0 s|_os_signpost_emit_with_name_impl|
||20|112600:20|libsystem_trace.dylib|8.00 ms	 0,2%|0 s|__os_signpost_emit_impl|
||21|112600:21|libsystem_trace.dylib|8.00 ms	 0,2%|0 s|_os_log_impl_flatten_and_send|
||22|112600:22|libsystem_trace.dylib|8.00 ms	 0,2%|0 s|os_log_backtrace_create_from_return_address|
||23|112600:23|libsystem_trace.dylib|8.00 ms	 0,2%|0 s|os_log_backtrace_create_from_pcs|
||24|112600:24|libsystem_c.dylib|8.00 ms	 0,2%|0 s|backtrace_image_offsets|
||25|112600:25|dyld_sim|8.00 ms	 0,2%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||26|112600:26|dyld_sim|7.00 ms	 0,2%|1.00 ms|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||27|90760:27|dyld_sim|6.00 ms	 0,2%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||28|90760:28|dyld_sim|5.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||29|90760:29|dyld_sim|5.00 ms	 0,1%|1.00 ms|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||30|114200:30|dyld_sim|3.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||31|114200:31|dyld_sim|3.00 ms	 0,1%|1.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||32|80520:32|dyld_sim|2.00 ms	 0,1%|1.00 ms|invocation function for block in mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||19|91880:19|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::concurrency::trace::job_run_begin(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||20|91880:20|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||21|91880:21|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||22|91880:22|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||23|91880:23|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||24|91880:24|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||25|91880:25|libsystem_c.dylib|5.00 ms	 0,1%|0 s|backtrace_image_offsets|
||26|91880:26|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||27|91880:27|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||28|91880:28|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||29|91880:29|dyld_sim|5.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||30|91880:30|dyld_sim|5.00 ms	 0,1%|2.00 ms|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||31|73280:31|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||32|73280:32|dyld_sim|2.00 ms	 0,1%|1.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||17|26120:17|libdispatch.dylib|8.00 ms	 0,2%|0 s|<deduplicated_symbol>|
||18|26120:18|libdispatch.dylib|8.00 ms	 0,2%|0 s|_dispatch_client_callout|
||19|26120:19|libdispatch.dylib|7.00 ms	 0,2%|0 s|_dispatch_call_block_and_release|
||20|26120:20|SwiftUI|5.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||21|26120:21|SwiftUI|5.00 ms	 0,1%|0 s|closure #6 in AppSceneDelegate.scene(_:willConnectTo:options:)|
||22|26120:22|UIKitCore|5.00 ms	 0,1%|0 s|-[UIApplication _saveRestorationUserActivityStateForScene:]|
||23|26120:23|UIKitCore|5.00 ms	 0,1%|0 s|+[_UISceneUserActivityManager _saveRestorationStateForScene:]|
||24|26120:24|UIKitCore|5.00 ms	 0,1%|0 s|-[_UISceneUserActivityManager _saveSceneRestorationState]|
||25|26120:25|SwiftUI|3.00 ms	 0,1%|0 s|@objc AppSceneDelegate.stateRestorationActivity(for:)|
||26|26120:26|SwiftUI|3.00 ms	 0,1%|0 s|specialized AppSceneDelegate.stateRestorationActivity(for:)|
||17|27440:17|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_source_invoke|
||18|27440:18|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_continuation_pop|
||19|27440:19|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||20|27440:20|libapp_launch_measurement.dylib|2.00 ms	 0,1%|0 s|__alm_execute_when_main_queue_idle_with_condition_block_invoke|
||21|27440:21|libapp_launch_measurement.dylib|2.00 ms	 0,1%|0 s|__alm_app_did_present_with_metrics_payload_block_invoke_2|
||14|84520:14|CoreFoundation|10.00 ms	 0,3%|2.00 ms|__CFRunLoopServiceMachPort|
||15|58840:15|libsystem_kernel.dylib|6.00 ms	 0,2%|0 s|mach_msg [disassembly]|
||16|58840:16|libsystem_kernel.dylib|6.00 ms	 0,2%|0 s|mach_msg_overwrite [disassembly]|
||17|58840:17|libsystem_kernel.dylib|6.00 ms	 0,2%|0 s|mach_msg2_internal [disassembly]|
||18|58840:18|libsystem_kernel.dylib|6.00 ms	 0,2%|6.00 ms|mach_msg2_trap [disassembly]|
||15|96400:15|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|voucher_mach_msg_revert [disassembly]|
||14|126760:14|libdispatch.dylib|3.00 ms	 0,1%|3.00 ms|voucher_mach_msg_revert|
||11|13160:11|UIKitCore|13.00 ms	 0,4%|0 s|_UIApplicationMainPreparations|
||12|13160:12|UIKitCore|4.00 ms	 0,1%|0 s|UIApplicationInstantiateSingleton|
||13|13160:13|SwiftUI|4.00 ms	 0,1%|0 s|@objc SwiftUIApplication.init()|
||14|13160:14|UIKitCore|4.00 ms	 0,1%|0 s|-[UIApplication init]|
||15|13160:15|UIKitCore|2.00 ms	 0,1%|0 s|-[UIGestureEnvironment init]|
||16|13160:16|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_once_callout|
||17|13160:17|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||18|13160:18|UIKitCore|2.00 ms	 0,1%|0 s|___UIIsGesturesFrameworkEnabled_block_invoke|
||12|13840:12|FrontBoardServices|3.00 ms	 0,1%|0 s|FBSWorkspaceInitialize|
||13|13840:13|FrontBoardServices|3.00 ms	 0,1%|0 s|-[FBSWorkspace _initWithCoupler:options:]|
||14|13840:14|FrontBoardServices|3.00 ms	 0,1%|0 s|-[FBSWorkspace _registerSourceEndpoint:]|
||15|13840:15|FrontBoardServices|3.00 ms	 0,1%|0 s|-[FBSWorkspace _scenesClientForEndpoint:]|
||16|13840:16|BoardServices|3.00 ms	 0,1%|0 s|-[BSServiceDispatchQueue performAsyncAndWait:]|
||17|13840:17|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_async_and_wait_f|
||18|13840:18|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_async_and_wait_recurse|
||19|13840:19|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_async_and_wait_invoke_and_complete_recurse|
||20|13840:20|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||21|13840:21|FrontBoardServices|3.00 ms	 0,1%|0 s|__41-[FBSWorkspace _scenesClientForEndpoint:]_block_invoke|
||22|13840:22|FrontBoardServices|3.00 ms	 0,1%|0 s|-[FBSWorkspace _queue_scenesClientForEndpoint:creatingIfNecessary:]|
||23|13840:23|FrontBoardServices|2.00 ms	 0,1%|0 s|-[FBSWorkspaceScenesClient initWithEndpoint:queue:calloutQueue:workspace:]|
||24|13840:24|BoardServices|2.00 ms	 0,1%|0 s|-[BSServiceConnection _config:]|
||25|13840:25|FrontBoardServices|2.00 ms	 0,1%|0 s|__74-[FBSWorkspaceScenesClient initWithEndpoint:queue:calloutQueue:workspace:]_block_invoke_2|
||26|13840:26|FrontBoardServices|2.00 ms	 0,1%|0 s|+[FBSWorkspaceServiceSpecification _interfaceWithInversion:]|
||27|13840:27|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_once_callout|
||28|13840:28|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||29|13840:29|FrontBoardServices|2.00 ms	 0,1%|0 s|__60+[FBSWorkspaceServiceSpecification _interfaceWithInversion:]_block_invoke|
||30|13840:30|BaseBoard|2.00 ms	 0,1%|0 s|+[BSObjCProtocol protocolForProtocol:]|
||31|13840:31|BaseBoard|2.00 ms	 0,1%|0 s|+[BSObjCProtocol protocolForProtocol:interpreter:]|
||32|13840:32|BaseBoard|2.00 ms	 0,1%|0 s|+[BSObjCProtocol _gatherMethodMetadataForRequired:onProtocol:toMethods:andErrors:]|
||33|13840:33|BaseBoard|2.00 ms	 0,1%|0 s|+[BSObjCMethod methodWithSelector:typeEncoding:outParsingError:]|
||34|13840:34|BaseBoard|2.00 ms	 0,1%|0 s|+[BSObjCValue valueForArgumentAtIndex:inSignature:]|
||12|14160:12|UIKitCore|2.00 ms	 0,1%|0 s|+[UIKeyboardSceneDelegate automaticKeyboardArbiterClient]|
||11|15760:11|UIKitCore|9.00 ms	 0,3%|0 s|-[UIApplication _run]|
||12|15760:12|UIKitCore|6.00 ms	 0,2%|0 s|-[UIApplication _compellApplicationLaunchToCompleteUnconditionally]|
||13|15760:13|UIKitCore|6.00 ms	 0,2%|0 s|-[_UISceneLifecycleMultiplexer completeApplicationLaunchWithFBSScene:transitionContext:]|
||14|15760:14|UIKitCore|5.00 ms	 0,1%|0 s|-[UIApplication _runWithMainScene:transitionContext:completion:]|
||15|15760:15|libobjcMsgSend.dylib|2.00 ms	 0,1%|0 s|_objc_msgSend_uncached|
||16|15760:16|libobjc.A.dylib|2.00 ms	 0,1%|0 s|objc_lookUpImpOrForward|
||17|15760:17|libobjc.A.dylib|2.00 ms	 0,1%|0 s|initializeAndMaybeRelock(objc_class*, objc_object*, locker_mixin<lockdebug::lock_mixin<objc_lock_base_t>>&, bool)|
||18|15760:18|libobjc.A.dylib|2.00 ms	 0,1%|0 s|initializeNonMetaClass|
||19|15760:19|libobjc.A.dylib|2.00 ms	 0,1%|0 s|CALLING_SOME_+initialize_METHOD|
||20|15760:20|UIKitCore|2.00 ms	 0,1%|0 s|+[UIScreen initialize]|
||15|15920:15|UIKitCore|2.00 ms	 0,1%|0 s|-[UIApplication _callInitializationDelegatesWithActions:forScene:payload:fromOriginatingProcess:]|
||9|12320:9|SwiftUICore|9.00 ms	 0,3%|0 s|UpdateGroup.dispatchImmediately<A>(reason:_:)|
||10|12320:10|SwiftUI|9.00 ms	 0,3%|0 s|closure #1 in runApp<A>(_:)|
||11|12320:11|SwiftUICore|9.00 ms	 0,3%|0 s|GraphHost.instantiate()|
||12|12320:12|SwiftUI|9.00 ms	 0,3%|0 s|AppGraph.instantiateOutputs()|
||13|12320:13|SwiftUI|9.00 ms	 0,3%|0 s|closure #1 in AppGraph.instantiateOutputs()|
||14|12320:14|SwiftUI|9.00 ms	 0,3%|0 s|closure #1 in AppGraph.init<A>(app:)|
||15|12320:15|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift_getAssociatedTypeWitnessSlowImpl(swift::MetadataRequest, swift::TargetWitnessTable<swift::InProcess>*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolRequirement<swift::InProcess> const*, swift::TargetProtocolRequirement<swift::InProcess> const*)|
||16|12320:16|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift_getTypeByMangledName|
||17|12320:17|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift_getTypeByMangledNameImpl(swift::MetadataRequest, __swift::__runtime::llvm::StringRef, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||18|12320:18|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift_getTypeByMangledNode|
||19|12320:19|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift_getTypeByMangledNodeImpl(swift::MetadataRequest, swift::Demangle::__runtime::Demangler&, swift::Demangle::__runtime::Node*, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||20|12320:20|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift::Demangle::__runtime::TypeDecoder<(anonymous namespace)::DecodedMetadataBuilder>::decodeMangledType(swift::Demangle::__runtime::Node*, unsigned int, bool, bool)|
||21|12320:21|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift::Demangle::__runtime::TypeDecoder<(anonymous namespace)::DecodedMetadataBuilder>::decodeGenericArgs(swift::Demangle::__runtime::Node*, unsigned int, __swift::__runtime::llvm::SmallVectorImpl<swift::MetadataPackOrValue>&)|
||22|12320:22|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift::Demangle::__runtime::TypeDecoder<(anonymous namespace)::DecodedMetadataBuilder>::decodeMangledType(swift::Demangle::__runtime::Node*, unsigned int, bool, bool)|
||23|12320:23|libswiftCore.dylib|5.00 ms	 0,1%|0 s|(anonymous namespace)::DecodedMetadataBuilder::resolveOpaqueType(swift::Demangle::__runtime::Node*, __swift::__runtime::llvm::ArrayRef<__swift::__runtime::llvm::ArrayRef<swift::MetadataPackOrValue>>, unsigned int)|
||24|12320:24|libswiftCore.dylib|5.00 ms	 0,1%|0 s|_gatherGenericParameters(swift::TargetContextDescriptor<swift::InProcess> const*, __swift::__runtime::llvm::ArrayRef<swift::MetadataPackOrValue>, swift::TargetMetadata<swift::InProcess> const*, __swift::__runtime::llvm::SmallVectorImpl<unsigned int>&, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, swift::Demangle::__runtime::Demangler&)|
||25|12320:25|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||26|12320:26|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||27|12320:27|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContextSlow(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, swift::ConformanceExecutionContext*, std::__1::atomic<unsigned long>&, unsigned long, swift::TargetWitnessTable<swift::InProcess> const* (*)(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, swift::ConformanceExecutionContext*))|
||28|12320:28|libswiftCore.dylib|4.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||15|12520:15|SwiftUI|3.00 ms	 0,1%|0 s|static Scene._makeScene(scene:inputs:)|
||16|12520:16|SwiftUICore|3.00 ms	 0,1%|0 s|static DynamicPropertyCache.fields(of:for:)|
||17|12520:17|AttributeGraph|3.00 ms	 0,1%|0 s|AGTypeApplyFields2|
||18|12520:18|AttributeGraph|3.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||19|12520:19|AttributeGraph|3.00 ms	 0,1%|0 s|AGTypeApplyFields2::Visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||20|12520:20|SwiftUICore|3.00 ms	 0,1%|0 s|partial apply for closure #2 in static DynamicPropertyCache.fields(of:for:)|
||21|12520:21|SwiftUICore|3.00 ms	 0,1%|0 s|closure #4 in static DynamicPropertyCache.fields(of:for:)|
||22|12520:22|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocol2|
||23|12520:23|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||9|11920:9|SwiftUICore|8.00 ms	 0,2%|0 s|static UpdateGroup.main.getter|
||10|11920:10|libdispatch.dylib|8.00 ms	 0,2%|0 s|_dispatch_once_callout|
||11|11920:11|libdispatch.dylib|8.00 ms	 0,2%|0 s|_dispatch_client_callout|
||12|11920:12|SwiftUICore|8.00 ms	 0,2%|0 s|one-time initialization function for main|
||13|11920:13|SwiftUICore|8.00 ms	 0,2%|0 s|specialized static GraphHost.initializeSharedGraph(_:updateGroup:)|
||14|11920:14|SwiftUICore|8.00 ms	 0,2%|0 s|overrideLazyState2Equality()|
||15|11920:15|Foundation|8.00 ms	 0,2%|0 s|-[NSUserDefaults(NSUserDefaults) objectForKey:]|
||16|11920:16|CoreFoundation|8.00 ms	 0,2%|0 s|_CFPreferencesCopyAppValueWithContainerAndConfiguration|
||17|11920:17|CoreFoundation|8.00 ms	 0,2%|0 s|-[_CFXPreferences copyAppValueForKey:identifier:container:configurationURL:]|
||18|11920:18|CoreFoundation|8.00 ms	 0,2%|0 s|-[_CFXPreferences withSearchListForIdentifier:container:cloudConfigurationURL:perform:]|
||19|11920:19|CoreFoundation|8.00 ms	 0,2%|0 s|normalizeQuintuplet|
||20|12080:20|CoreFoundation|4.00 ms	 0,1%|0 s|__108-[_CFXPreferences(SearchListAdditions) withSearchListForIdentifier:container:cloudConfigurationURL:perform:]_block_invoke|
||21|12080:21|CoreFoundation|3.00 ms	 0,1%|0 s|__76-[_CFXPreferences copyAppValueForKey:identifier:container:configurationURL:]_block_invoke|
||22|12080:22|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsSource copyValueForKey:]|
||23|12080:23|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_copyValueForKey:]|
||24|12080:24|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_getDictionary:]|
||25|12080:25|CoreFoundation|3.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_generationCountFromListOfSources:count:]|
||26|12080:26|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource createRequestNewContentMessageForDaemon:]|
||27|12080:27|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsPlistSource createRequestNewContentMessageForDaemon:]|
||28|12080:28|CoreFoundation|2.00 ms	 0,1%|0 s|__62-[CFPrefsPlistSource createRequestNewContentMessageForDaemon:]_block_invoke|
||29|12080:29|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsPlistSource createSynchronizeMessage]|
||30|12080:30|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsPlistSource createSynchronizeMessage].cold.2|
||31|12080:31|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsPlistSource _isSharedInTheiOSSimulator]|
||32|12080:32|CoreFoundation|2.00 ms	 0,1%|0 s|hasSharedPreferenceEntitlementForDomain|
||33|12080:33|libxpc.dylib|2.00 ms	 0,1%|0 s|xpc_copy_entitlement_for_self|
||34|12080:34|libxpc.dylib|2.00 ms	 0,1%|0 s|_xpc_copy_entitlements|
||35|12080:35|libxpc.dylib|2.00 ms	 0,1%|0 s|_xpc_copy_entitlements_data|
||36|12080:36|libsystem_sim_kernel.dylib|2.00 ms	 0,1%|0 s|csops_internal|
||20|11920:20|CoreFoundation|4.00 ms	 0,1%|0 s|_CFPrefsGetCacheStringForBundleID|
||21|11920:21|CoreFoundation|3.00 ms	 0,1%|0 s|CFBundleGetMainBundle|
||4|10960:4|dyld|297.00 ms	 8,4%|0 s|dyld4::start(dyld4::KernelArgs*, void*, void*, unsigned long long)::$_1::operator()() const [disassembly]|
||5|10960:5|dyld|297.00 ms	 8,4%|0 s|dyld4::prepare(dyld4::APIs&, mach_o::UnsafeHeader const*) [disassembly]|
||6|10960:6|dyld|297.00 ms	 8,4%|0 s|dyld4::prepareSim(dyld4::RuntimeState&, char const*) [disassembly]|
||7|10960:7|dyld_sim|297.00 ms	 8,4%|0 s|_dyld_sim_prepare [disassembly]|
||8|10960:8|dyld_sim|296.00 ms	 8,4%|0 s|dyld4::prepare(dyld4::APIs&, mach_o::UnsafeHeader const*) [disassembly]|
||9|80:9|dyld_sim|269.00 ms	 7,6%|0 s|0x100bc82ff [disassembly]|
||10|7480:10|dyld_sim|262.00 ms	 7,4%|0 s|0x100bc82ff [disassembly]|
||11|10440:11|dyld_sim|256.00 ms	 7,2%|0 s|0x100bc82ff [disassembly]|
||12|10440:12|dyld_sim|247.00 ms	 7,0%|0 s|0x100bc82ff [disassembly]|
||13|1760:13|dyld_sim|231.00 ms	 6,5%|0 s|0x100bc82ff [disassembly]|
||14|1760:14|dyld_sim|200.00 ms	 5,7%|0 s|0x100bc82ff [disassembly]|
||15|1760:15|dyld_sim|187.00 ms	 5,3%|0 s|0x100bc82ff [disassembly]|
||16|1760:16|dyld_sim|177.00 ms	 5,0%|0 s|0x100bc82ff [disassembly]|
||17|1760:17|dyld_sim|169.00 ms	 4,8%|0 s|0x100bc82ff [disassembly]|
||18|840:18|dyld_sim|166.00 ms	 4,7%|0 s|0x100bc82ff [disassembly]|
||19|1080:19|dyld_sim|163.00 ms	 4,6%|0 s|0x100bc82ff [disassembly]|
||20|240:20|dyld_sim|161.00 ms	 4,6%|0 s|0x100bc82ff [disassembly]|
||21|1280:21|dyld_sim|153.00 ms	 4,3%|0 s|0x100bc82ff [disassembly]|
||22|480:22|dyld_sim|145.00 ms	 4,1%|0 s|0x100bc82ff [disassembly]|
||23|2280:23|dyld_sim|135.00 ms	 3,8%|0 s|0x100bc82ff [disassembly]|
||24|2560:24|dyld_sim|128.00 ms	 3,6%|0 s|0x100bc82ff [disassembly]|
||25|3120:25|dyld_sim|109.00 ms	 3,1%|0 s|0x100bc82ff [disassembly]|
||26|6960:26|dyld_sim|85.00 ms	 2,4%|0 s|0x100bc82ff [disassembly]|
||27|2680:27|dyld_sim|66.00 ms	 1,9%|0 s|0x100bc82ff [disassembly]|
||28|2680:28|dyld_sim|40.00 ms	 1,1%|0 s|0x100bc82ff [disassembly]|
||29|3720:29|dyld_sim|20.00 ms	 0,6%|0 s|0x100bc82ff [disassembly]|
||30|5200:30|dyld_sim|14.00 ms	 0,4%|0 s|0x100bc82ff [disassembly]|
||31|5040:31|dyld_sim|8.00 ms	 0,2%|0 s|0x100bc8293 [disassembly]|
||32|5040:32|dyld_sim|8.00 ms	 0,2%|0 s|0x100be1b6f [disassembly]|
||33|5040:33|dyld_sim|8.00 ms	 0,2%|0 s|0x100be0323 [disassembly]|
||34|5040:34|dyld_sim|8.00 ms	 0,2%|0 s|0x100be4c5f [disassembly]|
||35|5000:35|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc84b7 [disassembly]|
||36|5000:36|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||37|5000:37|dyld_sim|4.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||38|5000:38|dyld_sim|4.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||39|5000:39|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||35|5040:35|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||36|5040:36|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||37|5040:37|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||38|5040:38|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||39|5040:39|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||40|5040:40|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||31|5200:31|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc82ff [disassembly]|
||32|5200:32|dyld_sim|4.00 ms	 0,1%|0 s|0x100bc8293 [disassembly]|
||33|5200:33|dyld_sim|4.00 ms	 0,1%|0 s|0x100be1b6f [disassembly]|
||34|5200:34|dyld_sim|4.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||35|5200:35|dyld_sim|4.00 ms	 0,1%|0 s|0x100be4c5f [disassembly]|
||36|5200:36|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||37|5200:37|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||38|5200:38|dyld_sim|3.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||39|5200:39|dyld_sim|2.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||32|3640:32|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc82ff [disassembly]|
||33|3640:33|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc8293 [disassembly]|
||34|3640:34|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1b6f [disassembly]|
||35|3640:35|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||36|3640:36|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4c5f [disassembly]|
||37|3640:37|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||38|3640:38|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||39|3640:39|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||40|3640:40|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||30|3720:30|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc8293 [disassembly]|
||31|3720:31|dyld_sim|6.00 ms	 0,2%|0 s|0x100be1b6f [disassembly]|
||32|3720:32|dyld_sim|6.00 ms	 0,2%|0 s|0x100be0323 [disassembly]|
||33|3720:33|dyld_sim|6.00 ms	 0,2%|0 s|0x100be4c5f [disassembly]|
||34|4960:34|dyld_sim|4.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||35|4960:35|dyld_sim|4.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||36|4960:36|dyld_sim|4.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||37|5080:37|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||38|5080:38|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||39|5080:39|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||37|4960:37|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||38|4960:38|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||39|4960:39|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||34|3720:34|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||29|2680:29|dyld_sim|20.00 ms	 0,6%|0 s|0x100bc8293 [disassembly]|
||30|2680:30|dyld_sim|20.00 ms	 0,6%|0 s|0x100be1b6f [disassembly]|
||31|2680:31|dyld_sim|20.00 ms	 0,6%|0 s|0x100be0323 [disassembly]|
||32|2680:32|dyld_sim|20.00 ms	 0,6%|0 s|0x100be4c5f [disassembly]|
||33|4880:33|dyld_sim|15.00 ms	 0,4%|0 s|0x100bc84b7 [disassembly]|
||34|3040:34|dyld_sim|8.00 ms	 0,2%|0 s|0x100bc737b [disassembly]|
||35|3040:35|dyld_sim|8.00 ms	 0,2%|0 s|0x100be6eeb [disassembly]|
||36|3040:36|dyld_sim|8.00 ms	 0,2%|0 s|0x100be3ef7 [disassembly]|
||37|3000:37|dyld_sim|3.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||38|3000:38|dyld_sim|3.00 ms	 0,1%|0 s|0x100be5f5b [disassembly]|
||39|3000:39|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be16fd [disassembly]|
||37|3040:37|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be0331 [disassembly]|
||34|4880:34|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc7383 [disassembly]|
||35|4880:35|dyld_sim|5.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||36|4880:36|dyld_sim|5.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||37|4880:37|dyld_sim|4.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||38|4880:38|dyld_sim|4.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||39|4880:39|dyld_sim|4.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||40|4880:40|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be4851 [disassembly]|
||40|5400:40|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be4861 [disassembly]|
||33|2680:33|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||34|2680:34|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||35|2680:35|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||36|2680:36|dyld_sim|3.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||37|2680:37|dyld_sim|3.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||38|2680:38|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||39|2680:39|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||40|2680:40|dyld_sim|3.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||41|2680:41|dyld_sim|3.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||36|2920:36|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||37|2920:37|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||38|2920:38|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||28|2960:28|dyld_sim|26.00 ms	 0,7%|0 s|0x100bc8293 [disassembly]|
||29|2960:29|dyld_sim|26.00 ms	 0,7%|0 s|0x100be1b6f [disassembly]|
||30|2960:30|dyld_sim|26.00 ms	 0,7%|0 s|0x100be0323 [disassembly]|
||31|2960:31|dyld_sim|26.00 ms	 0,7%|0 s|0x100be4c5f [disassembly]|
||32|2960:32|dyld_sim|16.00 ms	 0,5%|0 s|0x100bc84b7 [disassembly]|
||33|6160:33|dyld_sim|13.00 ms	 0,4%|0 s|0x100bc737b [disassembly]|
||34|6160:34|dyld_sim|13.00 ms	 0,4%|0 s|0x100be6eeb [disassembly]|
||35|6160:35|dyld_sim|13.00 ms	 0,4%|0 s|0x100be3ef7 [disassembly]|
||36|3760:36|dyld_sim|6.00 ms	 0,2%|0 s|0x100be0323 [disassembly]|
||37|3760:37|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be5f35 [disassembly]|
||36|6160:36|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be02c9 [disassembly]|
||33|2960:33|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||34|2960:34|dyld_sim|3.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||35|2960:35|dyld_sim|3.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||36|2960:36|dyld_sim|3.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||37|2960:37|dyld_sim|3.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||38|2960:38|dyld_sim|3.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||32|1000:32|dyld_sim|10.00 ms	 0,3%|0 s|0x100bc8607 [disassembly]|
||33|1000:33|dyld_sim|10.00 ms	 0,3%|0 s|0x100bcc3a3 [disassembly]|
||34|1000:34|dyld_sim|10.00 ms	 0,3%|0 s|0x100bcbc5f [disassembly]|
||35|1000:35|dyld_sim|8.00 ms	 0,2%|0 s|0x100bbe4ef [disassembly]|
||36|1000:36|dyld_sim|8.00 ms	 0,2%|0 s|0x100bcbfdf [disassembly]|
||37|1000:37|dyld_sim|8.00 ms	 0,2%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||38|3280:38|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||39|3280:39|dyld_sim|3.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||40|3280:40|dyld_sim|3.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||38|1000:38|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc7363 [disassembly]|
||27|6960:27|dyld_sim|19.00 ms	 0,5%|0 s|0x100bc8293 [disassembly]|
||28|6960:28|dyld_sim|19.00 ms	 0,5%|0 s|0x100be1b6f [disassembly]|
||29|6960:29|dyld_sim|19.00 ms	 0,5%|0 s|0x100be0323 [disassembly]|
||30|6960:30|dyld_sim|19.00 ms	 0,5%|0 s|0x100be4c5f [disassembly]|
||31|6960:31|dyld_sim|14.00 ms	 0,4%|0 s|0x100bc84b7 [disassembly]|
||32|2840:32|dyld_sim|7.00 ms	 0,2%|0 s|0x100bc737b [disassembly]|
||33|2840:33|dyld_sim|7.00 ms	 0,2%|0 s|0x100be6eeb [disassembly]|
||34|2840:34|dyld_sim|7.00 ms	 0,2%|0 s|0x100be3ef7 [disassembly]|
||35|2840:35|dyld_sim|4.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||36|2840:36|dyld_sim|3.00 ms	 0,1%|0 s|0x100be5f5b [disassembly]|
||32|6960:32|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc7383 [disassembly]|
||33|6960:33|dyld_sim|6.00 ms	 0,2%|0 s|0x100be1d5f [disassembly]|
||34|6960:34|dyld_sim|6.00 ms	 0,2%|0 s|0x100be4783 [disassembly]|
||35|6960:35|dyld_sim|5.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||36|6960:36|dyld_sim|5.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||37|6960:37|dyld_sim|5.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||38|6960:38|dyld_sim|3.00 ms	 0,1%|3.00 ms|0x100be48b9 [disassembly]|
||31|3880:31|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||32|3880:32|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||33|3880:33|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||34|3880:34|dyld_sim|4.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||35|3880:35|dyld_sim|4.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||36|3880:36|dyld_sim|4.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||37|3880:37|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||38|3880:38|dyld_sim|2.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||39|3880:39|dyld_sim|2.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||26|3120:26|dyld_sim|24.00 ms	 0,7%|0 s|0x100bc8293 [disassembly]|
||27|3120:27|dyld_sim|24.00 ms	 0,7%|0 s|0x100be1b6f [disassembly]|
||28|3120:28|dyld_sim|24.00 ms	 0,7%|0 s|0x100be0323 [disassembly]|
||29|3120:29|dyld_sim|24.00 ms	 0,7%|0 s|0x100be4c5f [disassembly]|
||30|3120:30|dyld_sim|12.00 ms	 0,3%|0 s|0x100bc84b7 [disassembly]|
||31|3120:31|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc737b [disassembly]|
||32|3120:32|dyld_sim|6.00 ms	 0,2%|0 s|0x100be6eeb [disassembly]|
||33|3120:33|dyld_sim|6.00 ms	 0,2%|0 s|0x100be3ef7 [disassembly]|
||34|3840:34|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be0311 [disassembly]|
||34|3120:34|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||31|4400:31|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc7383 [disassembly]|
||32|4400:32|dyld_sim|6.00 ms	 0,2%|0 s|0x100be1d5f [disassembly]|
||33|4400:33|dyld_sim|6.00 ms	 0,2%|0 s|0x100be4783 [disassembly]|
||34|4400:34|dyld_sim|4.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||35|4400:35|dyld_sim|3.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||36|4400:36|dyld_sim|3.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||37|4400:37|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be4861 [disassembly]|
||30|2640:30|dyld_sim|12.00 ms	 0,3%|0 s|0x100bc8607 [disassembly]|
||31|2640:31|dyld_sim|12.00 ms	 0,3%|0 s|0x100bcc3a3 [disassembly]|
||32|2640:32|dyld_sim|12.00 ms	 0,3%|0 s|0x100bcbc5f [disassembly]|
||33|4520:33|dyld_sim|8.00 ms	 0,2%|0 s|0x100bbe4ef [disassembly]|
||34|4520:34|dyld_sim|8.00 ms	 0,2%|0 s|0x100bcbfdf [disassembly]|
||35|4520:35|dyld_sim|8.00 ms	 0,2%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||36|4560:36|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||37|4560:37|dyld_sim|2.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||38|4560:38|dyld_sim|2.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||36|4520:36|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7363 [disassembly]|
||33|2640:33|dyld_sim|4.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||34|2640:34|dyld_sim|4.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||35|2640:35|dyld_sim|4.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||25|2560:25|dyld_sim|19.00 ms	 0,5%|0 s|0x100bc8293 [disassembly]|
||26|2560:26|dyld_sim|19.00 ms	 0,5%|0 s|0x100be1b6f [disassembly]|
||27|2560:27|dyld_sim|19.00 ms	 0,5%|0 s|0x100be0323 [disassembly]|
||28|2560:28|dyld_sim|19.00 ms	 0,5%|0 s|0x100be4c5f [disassembly]|
||29|2560:29|dyld_sim|11.00 ms	 0,3%|0 s|0x100bc8607 [disassembly]|
||30|2560:30|dyld_sim|11.00 ms	 0,3%|0 s|0x100bcc3a3 [disassembly]|
||31|2560:31|dyld_sim|11.00 ms	 0,3%|0 s|0x100bcbc5f [disassembly]|
||32|1560:32|dyld_sim|6.00 ms	 0,2%|0 s|0x100bbe4ef [disassembly]|
||33|1560:33|dyld_sim|6.00 ms	 0,2%|0 s|0x100bcbfdf [disassembly]|
||34|1560:34|dyld_sim|6.00 ms	 0,2%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||35|1560:35|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc7363 [disassembly]|
||36|1560:36|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100bd7761 [disassembly]|
||32|2560:32|dyld_sim|5.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||33|2560:33|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||34|2560:34|dyld_sim|5.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||35|2560:35|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||36|2560:36|dyld_sim|3.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||37|2560:37|dyld_sim|3.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||29|3080:29|dyld_sim|8.00 ms	 0,2%|0 s|0x100bc84b7 [disassembly]|
||30|1520:30|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||31|1520:31|dyld_sim|3.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||32|1520:32|dyld_sim|3.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||30|3080:30|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||31|3080:31|dyld_sim|3.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||32|3080:32|dyld_sim|3.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||33|3080:33|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||34|3080:34|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||35|3080:35|dyld_sim|2.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||24|2280:24|dyld_sim|7.00 ms	 0,2%|0 s|0x100bc8293 [disassembly]|
||25|2280:25|dyld_sim|7.00 ms	 0,2%|0 s|0x100be1b6f [disassembly]|
||26|2280:26|dyld_sim|7.00 ms	 0,2%|0 s|0x100be0323 [disassembly]|
||27|2280:27|dyld_sim|7.00 ms	 0,2%|0 s|0x100be4c5f [disassembly]|
||28|2280:28|dyld_sim|4.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||29|2280:29|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||30|2280:30|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||31|2280:31|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||32|2280:32|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||33|2280:33|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||34|2280:34|dyld_sim|2.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||35|2280:35|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be4851 [disassembly]|
||28|1480:28|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||29|1480:29|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||30|1480:30|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||31|1480:31|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||32|1480:32|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||33|1480:33|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||23|480:23|dyld_sim|10.00 ms	 0,3%|0 s|0x100bc8293 [disassembly]|
||24|480:24|dyld_sim|10.00 ms	 0,3%|0 s|0x100be1b6f [disassembly]|
||25|480:25|dyld_sim|10.00 ms	 0,3%|0 s|0x100be0323 [disassembly]|
||26|480:26|dyld_sim|10.00 ms	 0,3%|0 s|0x100be4c5f [disassembly]|
||27|480:27|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||28|2400:28|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||29|2400:29|dyld_sim|3.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||30|2400:30|dyld_sim|3.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||31|2400:31|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||32|2400:32|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||33|2400:33|dyld_sim|2.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||28|480:28|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||29|480:29|dyld_sim|2.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||30|480:30|dyld_sim|2.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||27|880:27|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||28|880:28|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||29|880:29|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||30|920:30|dyld_sim|3.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||31|920:31|dyld_sim|3.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||32|920:32|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||33|920:33|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||34|920:34|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||35|920:35|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||36|920:36|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||37|920:37|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||38|920:38|dyld_sim|2.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||30|880:30|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||31|880:31|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||32|880:32|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||33|880:33|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||34|880:34|dyld_sim|2.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||35|880:35|dyld_sim|2.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||22|1280:22|dyld_sim|7.00 ms	 0,2%|0 s|0x100bc8293 [disassembly]|
||23|1280:23|dyld_sim|7.00 ms	 0,2%|0 s|0x100be1b6f [disassembly]|
||24|1280:24|dyld_sim|7.00 ms	 0,2%|0 s|0x100be0323 [disassembly]|
||25|1280:25|dyld_sim|7.00 ms	 0,2%|0 s|0x100be4c5f [disassembly]|
||26|1280:26|dyld_sim|4.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||27|1280:27|dyld_sim|4.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||28|1280:28|dyld_sim|4.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||29|1280:29|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||30|1280:30|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||31|1280:31|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||29|2160:29|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||30|2160:30|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||31|2160:31|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||26|2080:26|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||21|240:21|dyld_sim|8.00 ms	 0,2%|0 s|0x100bc8293 [disassembly]|
||22|240:22|dyld_sim|8.00 ms	 0,2%|0 s|0x100be1b6f [disassembly]|
||23|240:23|dyld_sim|8.00 ms	 0,2%|0 s|0x100be0323 [disassembly]|
||24|240:24|dyld_sim|8.00 ms	 0,2%|0 s|0x100be4c5f [disassembly]|
||25|1320:25|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc84b7 [disassembly]|
||26|1120:26|dyld_sim|4.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||27|1120:27|dyld_sim|4.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||28|1120:28|dyld_sim|4.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||26|1320:26|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||27|1320:27|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||28|1320:28|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||29|1320:29|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||25|240:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||26|240:26|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||27|240:27|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||28|240:28|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||29|240:29|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||30|240:30|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||20|1080:20|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc8293 [disassembly]|
||21|1080:21|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1b6f [disassembly]|
||22|1080:22|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||23|1080:23|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4c5f [disassembly]|
||19|840:19|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc8293 [disassembly]|
||20|840:20|dyld_sim|3.00 ms	 0,1%|0 s|0x100be1b6f [disassembly]|
||21|840:21|dyld_sim|3.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||22|840:22|dyld_sim|3.00 ms	 0,1%|0 s|0x100be4c5f [disassembly]|
||23|840:23|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||24|840:24|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||25|840:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||18|1760:18|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc8293 [disassembly]|
||19|1760:19|dyld_sim|3.00 ms	 0,1%|0 s|0x100be1b6f [disassembly]|
||20|1760:20|dyld_sim|3.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||21|1760:21|dyld_sim|3.00 ms	 0,1%|0 s|0x100be4c5f [disassembly]|
||22|1760:22|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||17|760:17|dyld_sim|8.00 ms	 0,2%|0 s|0x100bc8293 [disassembly]|
||18|760:18|dyld_sim|8.00 ms	 0,2%|0 s|0x100be1b6f [disassembly]|
||19|760:19|dyld_sim|8.00 ms	 0,2%|0 s|0x100be0323 [disassembly]|
||20|760:20|dyld_sim|8.00 ms	 0,2%|0 s|0x100be4c5f [disassembly]|
||21|8720:21|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||22|800:22|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||23|800:23|dyld_sim|3.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||24|800:24|dyld_sim|3.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||25|800:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||26|800:26|dyld_sim|2.00 ms	 0,1%|0 s|0x100be5f5b [disassembly]|
||22|8720:22|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||23|8720:23|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||24|8720:24|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||25|8720:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||26|8720:26|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||21|760:21|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||22|760:22|dyld_sim|3.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||23|760:23|dyld_sim|3.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||24|760:24|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||25|760:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||26|760:26|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||16|640:16|dyld_sim|10.00 ms	 0,3%|0 s|0x100bc8293 [disassembly]|
||17|640:17|dyld_sim|10.00 ms	 0,3%|0 s|0x100be1b6f [disassembly]|
||18|640:18|dyld_sim|10.00 ms	 0,3%|0 s|0x100be0323 [disassembly]|
||19|640:19|dyld_sim|10.00 ms	 0,3%|0 s|0x100be4c5f [disassembly]|
||20|10400:20|dyld_sim|7.00 ms	 0,2%|0 s|0x100bc84b7 [disassembly]|
||21|8320:21|dyld_sim|4.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||22|8320:22|dyld_sim|4.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||23|8320:23|dyld_sim|3.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||24|8320:24|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||25|8320:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100be5f5b [disassembly]|
||21|10400:21|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||22|10400:22|dyld_sim|3.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||23|10400:23|dyld_sim|3.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||24|10400:24|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||25|10400:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||26|10400:26|dyld_sim|2.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||20|640:20|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||21|640:21|dyld_sim|3.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||22|640:22|dyld_sim|3.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||23|640:23|dyld_sim|3.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||24|640:24|dyld_sim|3.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||25|640:25|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||15|10200:15|dyld_sim|13.00 ms	 0,4%|0 s|0x100bc8293 [disassembly]|
||16|10200:16|dyld_sim|13.00 ms	 0,4%|0 s|0x100be1b6f [disassembly]|
||17|10200:17|dyld_sim|13.00 ms	 0,4%|0 s|0x100be0323 [disassembly]|
||18|10200:18|dyld_sim|13.00 ms	 0,4%|0 s|0x100be4c5f [disassembly]|
||19|10160:19|dyld_sim|8.00 ms	 0,2%|0 s|0x100bc84b7 [disassembly]|
||20|8800:20|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||21|8800:21|dyld_sim|5.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||22|8800:22|dyld_sim|5.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||23|8800:23|dyld_sim|3.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||24|8800:24|dyld_sim|3.00 ms	 0,1%|0 s|0x100be5f5b [disassembly]|
||25|8800:25|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be1705 [disassembly]|
||20|10160:20|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||21|10160:21|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||22|10160:22|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||23|10160:23|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||24|10160:24|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||25|10160:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||19|10200:19|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||20|10200:20|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||21|10200:21|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||22|10200:22|dyld_sim|5.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||23|10200:23|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||24|10200:24|dyld_sim|5.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||14|7960:14|dyld_sim|30.00 ms	 0,8%|0 s|0x100bc8293 [disassembly]|
||15|7960:15|dyld_sim|30.00 ms	 0,8%|0 s|0x100be1b6f [disassembly]|
||16|7960:16|dyld_sim|30.00 ms	 0,8%|0 s|0x100be0323 [disassembly]|
||17|7960:17|dyld_sim|30.00 ms	 0,8%|0 s|0x100be4c5f [disassembly]|
||18|7960:18|dyld_sim|15.00 ms	 0,4%|0 s|0x100bc84b7 [disassembly]|
||19|10560:19|dyld_sim|7.00 ms	 0,2%|0 s|0x100bc737b [disassembly]|
||20|10560:20|dyld_sim|4.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||21|10560:21|dyld_sim|4.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||19|7960:19|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc7383 [disassembly]|
||20|7960:20|dyld_sim|5.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||21|7960:21|dyld_sim|5.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||22|7960:22|dyld_sim|5.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||23|7960:23|dyld_sim|5.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||24|7960:24|dyld_sim|4.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||25|7960:25|dyld_sim|3.00 ms	 0,1%|3.00 ms|0x100be4861 [disassembly]|
||18|10520:18|dyld_sim|15.00 ms	 0,4%|0 s|0x100bc8607 [disassembly]|
||19|10520:19|dyld_sim|15.00 ms	 0,4%|0 s|0x100bcc3a3 [disassembly]|
||20|10520:20|dyld_sim|15.00 ms	 0,4%|0 s|0x100bcbc5f [disassembly]|
||21|10520:21|dyld_sim|9.00 ms	 0,3%|0 s|0x100bbe284 [disassembly]|
||22|10520:22|dyld_sim|9.00 ms	 0,3%|0 s|0x100bcbfdf [disassembly]|
||23|10520:23|dyld_sim|9.00 ms	 0,3%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||24|8080:24|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||25|8080:25|dyld_sim|5.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||26|8080:26|dyld_sim|5.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||27|8080:27|dyld_sim|5.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||28|8080:28|dyld_sim|4.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||29|8080:29|dyld_sim|4.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||24|10520:24|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||25|10520:25|dyld_sim|3.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||26|10520:26|dyld_sim|3.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||21|7800:21|dyld_sim|6.00 ms	 0,2%|0 s|0x100bbe4ef [disassembly]|
||22|7800:22|dyld_sim|6.00 ms	 0,2%|0 s|0x100bcbfdf [disassembly]|
||23|7800:23|dyld_sim|6.00 ms	 0,2%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||24|10480:24|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc7363 [disassembly]|
||25|10480:25|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100bd7755 [disassembly]|
||24|7800:24|dyld_sim|2.00 ms	 0,1%|0 s|0x100baa25b [disassembly]|
||25|7800:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100baa307 [disassembly]|
||26|7800:26|dyld|2.00 ms	 0,1%|0 s|vm_allocate [disassembly]|
||27|7800:27|dyld|2.00 ms	 0,1%|2.00 ms|_kernelrpc_mach_vm_allocate_trap [disassembly]|
||13|10440:13|dyld_sim|16.00 ms	 0,5%|0 s|0x100bc8293 [disassembly]|
||14|10440:14|dyld_sim|16.00 ms	 0,5%|0 s|0x100be1b6f [disassembly]|
||15|10440:15|dyld_sim|16.00 ms	 0,5%|0 s|0x100be0323 [disassembly]|
||16|10440:16|dyld_sim|16.00 ms	 0,5%|0 s|0x100be4c5f [disassembly]|
||17|10680:17|dyld_sim|10.00 ms	 0,3%|0 s|0x100bc84b7 [disassembly]|
||18|10760:18|dyld_sim|4.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||19|10760:19|dyld_sim|4.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||20|10760:20|dyld_sim|4.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||21|10760:21|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be03c9 [disassembly]|
||18|10680:18|dyld_sim|4.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||19|10680:19|dyld_sim|4.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||20|10680:20|dyld_sim|3.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||21|10680:21|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||22|10680:22|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||17|10440:17|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc8607 [disassembly]|
||18|10440:18|dyld_sim|6.00 ms	 0,2%|0 s|0x100bcc3a3 [disassembly]|
||19|10440:19|dyld_sim|6.00 ms	 0,2%|0 s|0x100bcbc5f [disassembly]|
||20|10000:20|dyld_sim|4.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||21|10000:21|dyld_sim|4.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||22|10000:22|dyld_sim|4.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||23|10000:23|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||24|10000:24|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||25|10000:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||20|10440:20|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||21|10440:21|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||22|10440:22|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||12|7560:12|dyld_sim|9.00 ms	 0,3%|0 s|0x100bc8293 [disassembly]|
||13|7560:13|dyld_sim|9.00 ms	 0,3%|0 s|0x100be1b6f [disassembly]|
||14|7560:14|dyld_sim|9.00 ms	 0,3%|0 s|0x100be0323 [disassembly]|
||15|7560:15|dyld_sim|9.00 ms	 0,3%|0 s|0x100be4c5f [disassembly]|
||16|9840:16|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc8607 [disassembly]|
||17|9840:17|dyld_sim|6.00 ms	 0,2%|0 s|0x100bcc3a3 [disassembly]|
||18|9840:18|dyld_sim|6.00 ms	 0,2%|0 s|0x100bcbc5f [disassembly]|
||19|9880:19|dyld_sim|4.00 ms	 0,1%|0 s|0x100bbe284 [disassembly]|
||20|9880:20|dyld_sim|4.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||21|9880:21|dyld_sim|4.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||22|9880:22|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||23|9880:23|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||24|9880:24|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||25|9880:25|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||26|9880:26|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||19|9840:19|dyld_sim|2.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||20|9840:20|dyld_sim|2.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||21|9840:21|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||16|7560:16|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||17|7560:17|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||18|7560:18|dyld_sim|2.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||19|7560:19|dyld_sim|2.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||20|7560:20|dyld_sim|2.00 ms	 0,1%|2.00 ms|0x100be0321 [disassembly]|
||11|7480:11|dyld_sim|6.00 ms	 0,2%|0 s|0x100bc8293 [disassembly]|
||12|7480:12|dyld_sim|6.00 ms	 0,2%|0 s|0x100be1b6f [disassembly]|
||13|7480:13|dyld_sim|6.00 ms	 0,2%|0 s|0x100be0323 [disassembly]|
||14|7480:14|dyld_sim|6.00 ms	 0,2%|0 s|0x100be4c5f [disassembly]|
||15|7480:15|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||16|7520:16|dyld_sim|3.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||17|7520:17|dyld_sim|3.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||18|7520:18|dyld_sim|3.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||16|7480:16|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||17|7480:17|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||18|7480:18|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||19|7480:19|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||20|7480:20|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4adf [disassembly]|
||21|7480:21|dyld_sim|2.00 ms	 0,1%|0 s|0x100be087f [disassembly]|
||10|80:10|dyld_sim|7.00 ms	 0,2%|0 s|0x100bc8293 [disassembly]|
||11|80:11|dyld_sim|7.00 ms	 0,2%|0 s|0x100be1b6f [disassembly]|
||12|80:12|dyld_sim|7.00 ms	 0,2%|0 s|0x100be0323 [disassembly]|
||13|80:13|dyld_sim|7.00 ms	 0,2%|0 s|0x100be4c5f [disassembly]|
||14|80:14|dyld_sim|5.00 ms	 0,1%|0 s|0x100bc8607 [disassembly]|
||15|80:15|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcc3a3 [disassembly]|
||16|80:16|dyld_sim|5.00 ms	 0,1%|0 s|0x100bcbc5f [disassembly]|
||17|80:17|dyld_sim|4.00 ms	 0,1%|0 s|0x100bbe4ef [disassembly]|
||18|80:18|dyld_sim|4.00 ms	 0,1%|0 s|0x100bcbfdf [disassembly]|
||19|80:19|dyld_sim|4.00 ms	 0,1%|0 s|invocation function for block in dyld4::Loader::getLoader(Diagnostics&, dyld4::RuntimeState&, char const*, dyld4::Loader::LoadOptions const&, bool) [disassembly]|
||20|80:20|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc737b [disassembly]|
||21|80:21|dyld_sim|2.00 ms	 0,1%|0 s|0x100be6eeb [disassembly]|
||22|80:22|dyld_sim|2.00 ms	 0,1%|0 s|0x100be3ef7 [disassembly]|
||23|80:23|dyld_sim|2.00 ms	 0,1%|0 s|0x100be0323 [disassembly]|
||14|7320:14|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc84b7 [disassembly]|
||15|7320:15|dyld_sim|2.00 ms	 0,1%|0 s|0x100bc7383 [disassembly]|
||16|7320:16|dyld_sim|2.00 ms	 0,1%|0 s|0x100be1d5f [disassembly]|
||17|7320:17|dyld_sim|2.00 ms	 0,1%|0 s|0x100be4783 [disassembly]|
||9|11560:9|dyld_sim|15.00 ms	 0,4%|0 s|dyld4::APIs::runAllInitializersForMain() [disassembly]|
||10|11480:10|dyld_sim|13.00 ms	 0,4%|0 s|dyld4::JustInTimeLoader::runInitializers(dyld4::RuntimeState&) const [disassembly]|
||11|11480:11|dyld_sim|13.00 ms	 0,4%|0 s|dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const [disassembly]|
||12|11480:12|dyld_sim|13.00 ms	 0,4%|0 s|mach_o::Image::forEachInitializer(void (unsigned int) block_pointer) const [disassembly]|
||13|11480:13|dyld_sim|13.00 ms	 0,4%|0 s|0x100be3e3f [disassembly]|
||14|11480:14|dyld_sim|13.00 ms	 0,4%|0 s|0x100be0323 [disassembly]|
||15|11480:15|dyld_sim|13.00 ms	 0,4%|0 s|0x100be603b [disassembly]|
||16|11480:16|dyld_sim|13.00 ms	 0,4%|0 s|0x100be17f3 [disassembly]|
||17|11480:17|dyld_sim|13.00 ms	 0,4%|0 s|invocation function for block in mach_o::Image::forEachInitializer(void (unsigned int) block_pointer) const [disassembly]|
||18|11480:18|dyld_sim|13.00 ms	 0,4%|0 s|invocation function for block in dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const::$_0::operator()() const [disassembly]|
||19|11480:19|libSystem.B.dylib|13.00 ms	 0,4%|0 s|libSystem_initializer|
||20|11280:20|libdispatch.dylib|9.00 ms	 0,3%|0 s|libdispatch_init|
||21|11280:21|libdispatch.dylib|9.00 ms	 0,3%|0 s|_os_object_init|
||22|11280:22|libobjc.A.dylib|9.00 ms	 0,3%|0 s|_objc_init|
||23|11280:23|libdyld.dylib|9.00 ms	 0,3%|0 s|_dyld_objc_register_callbacks|
||24|11280:24|dyld_sim|9.00 ms	 0,3%|0 s|dyld4::RuntimeState::setObjCNotifiers(dyld4::ReadOnlyCallback<void (*)(char const*, mach_header const*)>, dyld4::ReadOnlyCallback<void (*)(mach_header const*, void*, mach_header const*, void const*)>, dyld4::ReadOnlyCallback<void (*)(_dyld_objc_notify_mapped_info const*)>, dyld4::ReadOnlyCallback<void (*)(unsigned int, _dyld_objc_notify_mapped_info const*, void (unsigned int) block_pointer)>) [disassembly]|
||25|11280:25|dyld_sim|9.00 ms	 0,3%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||26|11280:26|dyld_sim|9.00 ms	 0,3%|0 s|invocation function for block in dyld4::RuntimeState::setObjCNotifiers(dyld4::ReadOnlyCallback<void (*)(char const*, mach_header const*)>, dyld4::ReadOnlyCallback<void (*)(mach_header const*, void*, mach_header const*, void const*)>, dyld4::ReadOnlyCallback<void (*)(_dyld_objc_notify_mapped_info const*)>, dyld4::ReadOnlyCallback<void (*)(unsigned int, _dyld_objc_notify_mapped_info const*, void (unsigned int) block_pointer)>)::$_0::operator()() const [disassembly]|
||27|11280:27|libobjc.A.dylib|9.00 ms	 0,3%|0 s|map_images|
||28|11280:28|libobjc.A.dylib|9.00 ms	 0,3%|0 s|map_images_nolock|
||29|11280:29|libobjc.A.dylib|5.00 ms	 0,1%|5.00 ms|readClass(objc_class*, bool, bool)|
||29|11400:29|libobjc.A.dylib|3.00 ms	 0,1%|0 s|header_info::classlist(unsigned long*) const|
||30|11400:30|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_lookup_section_info(mach_header const*, _dyld_section_location_info_s*, _dyld_section_location_kind) [disassembly]|
||31|11400:31|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_lookup_section_info(mach_header const*, _dyld_section_location_info_s*, _dyld_section_location_kind) [disassembly]|
||32|11400:32|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::parseSectionLocations(mach_o::UnsafeHeader const*, dyld4::SectionLocations&) [disassembly]|
||33|11400:33|dyld_sim|3.00 ms	 0,1%|0 s|0x100bf0253 [disassembly]|
||34|11400:34|dyld_sim|3.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||35|11400:35|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in mach_o::UnsafeHeader::forEachSection(void (mach_o::UnsafeHeader::SectionInfo const&, bool&) block_pointer) const [disassembly]|
||36|11400:36|dyld_sim|2.00 ms	 0,1%|2.00 ms|<deduplicated_symbol> [disassembly]|
||20|11480:20|libxpc.dylib|3.00 ms	 0,1%|0 s|_libxpc_initializer|
||10|11560:10|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeState::notifyObjCInit(dyld4::Loader const*) [disassembly]|
||11|11560:11|libobjc.A.dylib|2.00 ms	 0,1%|0 s|load_images|
||12|11560:12|libobjc.A.dylib|2.00 ms	 0,1%|0 s|loadAllCategoriesIfNeeded|
||13|11560:13|libobjc.A.dylib|2.00 ms	 0,1%|0 s|load_categories_nolock(header_info*)|
||9|11720:9|dyld_sim|6.00 ms	 0,2%|0 s|dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const [disassembly]|
||10|11720:10|dyld_sim|6.00 ms	 0,2%|0 s|dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, lsl::Vector<dyld4::Loader const*>&, lsl::Vector<dyld4::Loader const*>&) const [disassembly]|
||11|11720:11|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, lsl::Vector<dyld4::Loader const*>&, lsl::Vector<dyld4::Loader const*>&) const [disassembly]|
||12|11680:12|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, lsl::Vector<dyld4::Loader const*>&, lsl::Vector<dyld4::Loader const*>&) const [disassembly]|
||13|11680:13|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, lsl::Vector<dyld4::Loader const*>&, lsl::Vector<dyld4::Loader const*>&) const [disassembly]|
||14|11680:14|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, lsl::Vector<dyld4::Loader const*>&, lsl::Vector<dyld4::Loader const*>&) const [disassembly]|
||12|11720:12|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeState::notifyObjCInit(dyld4::Loader const*) [disassembly]|
||13|11720:13|libobjc.A.dylib|2.00 ms	 0,1%|0 s|load_images|
||14|11720:14|Foundation|2.00 ms	 0,1%|0 s|_NSInitializePlatform|
||9|10960:9|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeState::notifyDebuggerLoad(std::__1::span<dyld4::Loader const*, 18446744073709551615ul> const&) [disassembly]|
||10|10960:10|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::ExternallyViewableState::addImages(lsl::Allocator&, lsl::Allocator&, std::__1::span<dyld4::ExternallyViewableState::ImageInfo, 18446744073709551615ul> const&) [disassembly]|
||11|10960:11|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::ExternallyViewableState::triggerNotifications(dyld_image_mode, unsigned int, dyld_image_info const*) [disassembly]|
||12|10960:12|dyld|2.00 ms	 0,1%|0 s|dyld4::ExternallyViewableState::notifyMonitorOfImageListChangesSim(bool, unsigned int, mach_header const**, char const**) [disassembly]|
||13|10960:13|dyld|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::ExternallyViewableState::notifyMonitorOfImageListChangesSim(bool, unsigned int, mach_header const**, char const**) [disassembly]|
||3|124920:3|libswift_Concurrency.dylib|970.00 ms	27,4%|0 s|completeTaskWithClosure(swift::AsyncContext*, swift::SwiftError*)|
||4|124920:4|SwiftUI|970.00 ms	27,4%|0 s|<deduplicated_symbol>|
||5|124920:5|SwiftUI|970.00 ms	27,4%|0 s|specialized thunk for @escaping @isolated(any) @callee_guaranteed @async () -> (@out A)|
||6|124920:6|SwiftUI|970.00 ms	27,4%|0 s|<deduplicated_symbol>|
||7|124920:7|SwiftUI|970.00 ms	27,4%|0 s|<deduplicated_symbol>|
||8|124920:8|HitchyCart|970.00 ms	27,4%|0 s|0x100ac582d (HitchyCart +0x982d) <29DA8A62-F47A-32CF-8246-85578376DB0F>|
||9|124920:9|HitchyCart|970.00 ms	27,4%|0 s|closure #1 in closure #1 in HitchyCartApp.body.getter (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:18)|
||10|56480:10|HitchyCart|706.00 ms	20,0%|0 s|ScenarioRunner.runAll() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:62)|
||11|28320:11|HitchyCart|354.00 ms	10,0%|0 s|static PayloadFactory.makeCartPayload(itemCount:) [inlined]|
||12|28320:12|HitchyCart|353.00 ms	10,0%|0 s|specialized static PayloadFactory.makeCartPayload(itemCount:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:112)|
||13|41880:13|Foundation|320.00 ms	 9,1%|0 s|dispatch thunk of JSONEncoder.encode<A>(_:)|
||14|41880:14|Foundation|320.00 ms	 9,1%|0 s|JSONEncoder.encode<A>(_:)|
||15|31280:15|Foundation|235.00 ms	 6,6%|0 s|specialized __JSONEncoder.wrapGeneric<A, B>(_:for:)|
||16|31280:16|libswiftCore.dylib|235.00 ms	 6,6%|0 s|dispatch thunk of Encodable.encode(to:)|
||17|31280:17|HitchyCart|235.00 ms	 6,6%|0 s|protocol witness for Encodable.encode(to:) in conformance CartResponse|
||18|31280:18|HitchyCart|235.00 ms	 6,6%|0 s|CartResponse.encode(to:)|
||19|31280:19|libswiftCore.dylib|234.00 ms	 6,6%|0 s|KeyedEncodingContainer.encode<A>(_:forKey:)|
||20|31280:20|libswiftCore.dylib|234.00 ms	 6,6%|0 s|_KeyedEncodingContainerBox.encode<A, B>(_:forKey:)|
||21|31280:21|Foundation|234.00 ms	 6,6%|0 s|protocol witness for KeyedEncodingContainerProtocol.encode<A>(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||22|31280:22|Foundation|234.00 ms	 6,6%|0 s|_JSONKeyedEncodingContainer.encode<A>(_:forKey:)|
||23|31280:23|Foundation|234.00 ms	 6,6%|0 s|__JSONEncoder.wrapGeneric<A, B>(_:for:)|
||24|31280:24|libswiftCore.dylib|213.00 ms	 6,0%|0 s|dispatch thunk of Encodable.encode(to:)|
||25|31280:25|libswiftCore.dylib|213.00 ms	 6,0%|0 s|protocol witness for Encodable.encode(to:) in conformance <A> [A]|
||26|31280:26|libswiftCore.dylib|213.00 ms	 6,0%|1.00 ms|Array<A>.encode(to:)|
||27|30800:27|Foundation|201.00 ms	 5,7%|0 s|protocol witness for UnkeyedEncodingContainer.encode<A>(_:) in conformance _JSONUnkeyedEncodingContainer|
||28|30800:28|Foundation|201.00 ms	 5,7%|0 s|_JSONUnkeyedEncodingContainer.encode<A>(_:)|
||29|30800:29|Foundation|200.00 ms	 5,7%|1.00 ms|specialized __JSONEncoder.wrapGeneric<A, B>(_:for:)|
||30|35200:30|libswiftCore.dylib|167.00 ms	 4,7%|0 s|dispatch thunk of Encodable.encode(to:)|
||31|35200:31|HitchyCart|167.00 ms	 4,7%|0 s|protocol witness for Encodable.encode(to:) in conformance CartItem|
||32|35200:32|HitchyCart|165.00 ms	 4,7%|0 s|CartItem.encode(to:)|
||33|33400:33|libswiftCore.dylib|141.00 ms	 4,0%|0 s|KeyedEncodingContainer.encode<A>(_:forKey:)|
||34|33400:34|libswiftCore.dylib|141.00 ms	 4,0%|0 s|_KeyedEncodingContainerBox.encode<A, B>(_:forKey:)|
||35|33400:35|Foundation|141.00 ms	 4,0%|0 s|protocol witness for KeyedEncodingContainerProtocol.encode<A>(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||36|33400:36|Foundation|140.00 ms	 4,0%|0 s|_JSONKeyedEncodingContainer.encode<A>(_:forKey:)|
||37|35520:37|Foundation|133.00 ms	 3,8%|1.00 ms|__JSONEncoder.wrapGeneric<A, B>(_:for:)|
||38|32440:38|libswiftCore.dylib|79.00 ms	 2,2%|0 s|dispatch thunk of Encodable.encode(to:)|
||39|32440:39|libswiftCore.dylib|79.00 ms	 2,2%|0 s|protocol witness for Encodable.encode(to:) in conformance <> [A : B]|
||40|32440:40|libswiftCore.dylib|79.00 ms	 2,2%|3.00 ms|Dictionary<>.encode(to:)|
||41|35960:41|libswiftCore.dylib|58.00 ms	 1,6%|1.00 ms|_KeyedEncodingContainerBox.encode<A, B>(_:forKey:)|
||42|33360:42|Foundation|57.00 ms	 1,6%|1.00 ms|protocol witness for KeyedEncodingContainerProtocol.encode<A>(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||43|36600:43|Foundation|53.00 ms	 1,5%|0 s|_JSONKeyedEncodingContainer.encode<A>(_:forKey:)|
||44|32640:44|Foundation|28.00 ms	 0,8%|1.00 ms|__JSONEncoder.wrapGeneric<A, B>(_:for:)|
||45|32880:45|libswiftCore.dylib|6.00 ms	 0,2%|2.00 ms|swift_dynamicCast|
||46|31920:46|libswiftCore.dylib|4.00 ms	 0,1%|4.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||45|30160:45|Foundation|4.00 ms	 0,1%|1.00 ms|$defer #1 <A>() in __JSONEncoder.wrap<A>(_:for:)|
||46|35560:46|Foundation|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||45|29880:45|Foundation|3.00 ms	 0,1%|3.00 ms|__JSONEncoder._asDirectArrayEncodable<A>(_:)|
||45|32520:45|libswiftCore.dylib|3.00 ms	 0,1%|0 s|dispatch thunk of Encodable.encode(to:)|
||45|37360:45|Foundation|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||46|37360:46|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift_allocBox|
||45|34680:45|Foundation|2.00 ms	 0,1%|0 s|outlined assign with take of CodingKey?|
||45|34040:45|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||44|35840:44|libswiftCore.dylib|7.00 ms	 0,2%|2.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||45|30640:45|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||45|32360:45|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|_free|
||44|31360:44|Foundation|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||45|31360:45|libswiftCore.dylib|4.00 ms	 0,1%|1.00 ms|swift_allocBox|
||46|33640:46|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_slowAlloc|
||47|33640:47|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|_xzm_malloc_tc|
||44|34840:44|libswiftCore.dylib|3.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||45|34840:45|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||44|31320:44|Foundation|3.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||45|31320:45|libswiftCore.dylib|2.00 ms	 0,1%|0 s|String.hash(into:)|
||46|31320:46|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|Hasher.combine(bytes:)|
||44|36600:44|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|initializeBufferWithCopyOfBuffer for Character|
||41|34920:41|Foundation|12.00 ms	 0,3%|0 s|protocol witness for Encoder.container<A>(keyedBy:) in conformance __JSONEncoder|
||42|34920:42|Foundation|12.00 ms	 0,3%|0 s|__JSONEncoder.container<A>(keyedBy:)|
||43|29280:43|libswiftCore.dylib|6.00 ms	 0,2%|2.00 ms|Dictionary._Variant.reserveCapacity(_:)|
||44|35880:44|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||45|35880:45|libswiftCore.dylib|2.00 ms	 0,1%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||46|35880:46|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift_allocObject|
||43|34920:43|libswiftCore.dylib|2.00 ms	 0,1%|0 s|Dictionary.reserveCapacity(_:)|
||44|34920:44|libswiftCore.dylib|2.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||45|34920:45|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||43|33680:43|libswiftCore.dylib|2.00 ms	 0,1%|0 s|KeyedEncodingContainer.init<A>(_:)|
||41|36640:41|libswiftCore.dylib|3.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||42|36640:42|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||43|36640:43|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_KeyedEncodingContainerBox.__deallocating_deinit|
||44|36640:44|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||38|30040:38|Foundation|20.00 ms	 0,6%|0 s|__JSONEncoder.takeValue()|
||39|30040:39|libswiftCore.dylib|12.00 ms	 0,3%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||40|31880:40|libswiftCore.dylib|11.00 ms	 0,3%|0 s|_swift_release_dealloc|
||41|31880:41|Foundation|9.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||42|31880:42|libswiftCore.dylib|9.00 ms	 0,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||43|31880:43|libswiftCore.dylib|9.00 ms	 0,3%|0 s|_swift_release_dealloc|
||44|31880:44|libswiftCore.dylib|8.00 ms	 0,2%|0 s|_DictionaryStorage.__deallocating_deinit|
||45|31880:45|libswiftCore.dylib|8.00 ms	 0,2%|1.00 ms|_DictionaryStorage.deinit|
||46|29760:46|libswiftCore.dylib|7.00 ms	 0,2%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||47|29760:47|libswiftCore.dylib|7.00 ms	 0,2%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||48|34320:48|libswiftCore.dylib|5.00 ms	 0,1%|5.00 ms|OUTLINED_FUNCTION_0|
||39|36720:39|Foundation|6.00 ms	 0,2%|0 s|JSONFuture.RefObject.values.getter|
||40|36720:40|libswiftCore.dylib|6.00 ms	 0,2%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||41|36720:41|libswiftCore.dylib|6.00 ms	 0,2%|0 s|swift_allocObject|
||42|36720:42|libswiftCore.dylib|6.00 ms	 0,2%|0 s|swift_slowAlloc|
||43|36720:43|libsystem_malloc.dylib|6.00 ms	 0,2%|0 s|_xzm_xzone_malloc_tiny|
||44|36720:44|libsystem_malloc.dylib|6.00 ms	 0,2%|6.00 ms|_xzm_xzone_malloc_freelist_outlined|
||38|33760:38|Foundation|17.00 ms	 0,5%|0 s|protocol witness for _JSONDirectArrayEncodable.nonPrettyJSONRepresentation<A>(encoder:_:) in conformance <A> [A]|
||39|33760:39|Foundation|16.00 ms	 0,5%|1.00 ms|Array<A>.nonPrettyJSONRepresentation<A>(encoder:_:)|
||40|34760:40|Foundation|11.00 ms	 0,3%|0 s|protocol witness for _JSONSimpleValueArrayElement.serializeJsonRepresentation<A>(into:encoder:_:) in conformance String|
||41|34760:41|Foundation|11.00 ms	 0,3%|2.00 ms|JSONWriter.serializeString(_:)|
||42|37480:42|Foundation|8.00 ms	 0,2%|0 s|specialized Array.append<A>(contentsOf:)|
||43|37480:43|Foundation|4.00 ms	 0,1%|0 s|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||44|37480:44|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||40|29640:40|Foundation|2.00 ms	 0,1%|0 s|specialized _ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||38|29400:38|libswiftCore.dylib|6.00 ms	 0,2%|2.00 ms|swift_dynamicCast|
||39|30600:39|libswiftCore.dylib|4.00 ms	 0,1%|4.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||38|31200:38|Foundation|4.00 ms	 0,1%|3.00 ms|__JSONEncoder._asDirectArrayEncodable<A>(_:)|
||38|31000:38|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||37|33400:37|libswiftCore.dylib|2.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||38|33400:38|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||33|34600:33|libswiftCore.dylib|9.00 ms	 0,3%|0 s|KeyedEncodingContainer.encode(_:forKey:)|
||34|34600:34|libswiftCore.dylib|8.00 ms	 0,2%|0 s|_KeyedEncodingContainerBox.encode<A>(_:forKey:)|
||35|34600:35|Foundation|8.00 ms	 0,2%|0 s|protocol witness for KeyedEncodingContainerProtocol.encode(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||36|34600:36|Foundation|7.00 ms	 0,2%|2.00 ms|_JSONKeyedEncodingContainer.encode(_:forKey:)|
||37|29440:37|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|0x1c176f7ac (libswiftCore.dylib +0x1dca09) <BDBE9CA8-79E7-31D0-A51A-108717EC6254>|
||37|29200:37|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|Hasher._finalize()|
||33|29960:33|Foundation|8.00 ms	 0,2%|0 s|protocol witness for Encoder.container<A>(keyedBy:) in conformance __JSONEncoder|
||34|29960:34|Foundation|8.00 ms	 0,2%|1.00 ms|__JSONEncoder.container<A>(keyedBy:)|
||35|34960:35|Foundation|2.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||36|34960:36|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||35|29840:35|libswiftCore.dylib|2.00 ms	 0,1%|0 s|Dictionary._Variant.reserveCapacity(_:)|
||36|29840:36|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||35|34000:35|libswiftCore.dylib|2.00 ms	 0,1%|0 s|KeyedEncodingContainer.init<A>(_:)|
||36|34000:36|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_allocObject|
||33|35200:33|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|KeyedEncodingContainer.encode(_:forKey:)|
||34|32560:34|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_KeyedEncodingContainerBox.encode<A>(_:forKey:)|
||35|32560:35|Foundation|2.00 ms	 0,1%|1.00 ms|protocol witness for KeyedEncodingContainerProtocol.encode(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||33|34120:33|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||30|30560:30|Foundation|20.00 ms	 0,6%|0 s|__JSONEncoder.takeValue()|
||31|34080:31|libswiftCore.dylib|17.00 ms	 0,5%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||32|34080:32|libswiftCore.dylib|17.00 ms	 0,5%|0 s|_swift_release_dealloc|
||33|34080:33|Foundation|16.00 ms	 0,5%|0 s|<deduplicated_symbol>|
||34|34080:34|libswiftCore.dylib|16.00 ms	 0,5%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||35|34080:35|libswiftCore.dylib|16.00 ms	 0,5%|0 s|_swift_release_dealloc|
||36|34080:36|libswiftCore.dylib|15.00 ms	 0,4%|0 s|_DictionaryStorage.__deallocating_deinit|
||37|34080:37|libswiftCore.dylib|14.00 ms	 0,4%|0 s|_DictionaryStorage.deinit|
||38|34080:38|libswiftCore.dylib|14.00 ms	 0,4%|1.00 ms|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||39|36480:39|libswiftCore.dylib|10.00 ms	 0,3%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||40|31120:40|libswiftCore.dylib|4.00 ms	 0,1%|4.00 ms|swift_bridgeObjectRelease|
||40|33480:40|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|OUTLINED_FUNCTION_0|
||31|30560:31|Foundation|2.00 ms	 0,1%|1.00 ms|JSONFuture.RefObject.values.getter|
||30|35160:30|Foundation|2.00 ms	 0,1%|2.00 ms|__JSONEncoder._asDirectArrayEncodable<A>(_:)|
||27|37280:27|libswiftCore.dylib|11.00 ms	 0,3%|11.00 ms|swift_retain|
||24|38520:24|Foundation|21.00 ms	 0,6%|0 s|__JSONEncoder.takeValue()|
||25|37920:25|libswiftCore.dylib|16.00 ms	 0,5%|16.00 ms|swift_retain|
||25|38520:25|libswiftCore.dylib|3.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||26|38520:26|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||27|38520:27|Foundation|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||28|38520:28|libswiftCore.dylib|3.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||29|38520:29|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||30|38520:30|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||31|38520:31|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::swift_cvw_arrayDestroy(swift::OpaqueValue*, unsigned long, unsigned long, swift::TargetMetadata<swift::InProcess> const*)|
||32|38520:32|libswiftCore.dylib|2.00 ms	 0,1%|0 s|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||33|38520:33|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_release|
||25|37840:25|Foundation|2.00 ms	 0,1%|2.00 ms|outlined copy of JSONEncoderValue|
||15|40320:15|Foundation|54.00 ms	 1,5%|0 s|JSONWriter.serializeJSON(_:depth:)|
||16|40320:16|Foundation|54.00 ms	 1,5%|0 s|JSONWriter.serializeObject(_:depth:)|
||17|39240:17|Foundation|50.00 ms	 1,4%|0 s|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||18|39240:18|Foundation|47.00 ms	 1,3%|2.00 ms|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||19|40440:19|Foundation|18.00 ms	 0,5%|12.00 ms|JSONWriter.serializeString(_:)|
||20|39920:20|Foundation|2.00 ms	 0,1%|0 s|specialized Array.append<A>(contentsOf:)|
||21|39920:21|libsystem_platform.dylib|2.00 ms	 0,1%|2.00 ms|_platform_memmove [disassembly]|
||19|40160:19|Foundation|12.00 ms	 0,3%|0 s|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||20|40160:20|Foundation|11.00 ms	 0,3%|7.00 ms|JSONWriter.serializeString(_:)|
||21|40080:21|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_release|
||19|40720:19|Foundation|2.00 ms	 0,1%|2.00 ms|DYLD-STUB$$swift_isUniquelyReferenced_nonNull_native|
||19|40000:19|Foundation|2.00 ms	 0,1%|1.00 ms|specialized Array.append<A>(contentsOf:)|
||19|40120:19|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_bridgeObjectRetain|
||19|39640:19|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_isUniquelyReferenced_nonNull_native|
||17|40320:17|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_bridgeObjectRelease|
||15|40960:15|libswiftCore.dylib|28.00 ms	 0,8%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||16|40960:16|libswiftCore.dylib|28.00 ms	 0,8%|0 s|_swift_release_dealloc|
||17|40960:17|libswiftCore.dylib|28.00 ms	 0,8%|0 s|_DictionaryStorage.__deallocating_deinit|
||18|40960:18|libswiftCore.dylib|28.00 ms	 0,8%|0 s|_DictionaryStorage.deinit|
||19|40960:19|libswiftCore.dylib|28.00 ms	 0,8%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||20|40960:20|libswiftCore.dylib|28.00 ms	 0,8%|0 s|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||21|40960:21|libswiftCore.dylib|28.00 ms	 0,8%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||22|40960:22|libswiftCore.dylib|28.00 ms	 0,8%|0 s|_swift_release_dealloc|
||23|40960:23|libswiftCore.dylib|28.00 ms	 0,8%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||24|40960:24|libswiftCore.dylib|28.00 ms	 0,8%|0 s|swift::swift_cvw_arrayDestroy(swift::OpaqueValue*, unsigned long, unsigned long, swift::TargetMetadata<swift::InProcess> const*)|
||25|40960:25|libswiftCore.dylib|28.00 ms	 0,8%|0 s|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||26|40960:26|libswiftCore.dylib|28.00 ms	 0,8%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||27|40960:27|libswiftCore.dylib|28.00 ms	 0,8%|0 s|_swift_release_dealloc|
||28|40960:28|libsystem_malloc.dylib|17.00 ms	 0,5%|0 s|__xzm_xzone_free_to_freelist_chunk|
||29|40960:29|libsystem_kernel.dylib|17.00 ms	 0,5%|17.00 ms|madvise [disassembly]|
||28|40880:28|libswiftCore.dylib|11.00 ms	 0,3%|0 s|_DictionaryStorage.__deallocating_deinit|
||29|40880:29|libswiftCore.dylib|10.00 ms	 0,3%|0 s|_DictionaryStorage.deinit|
||30|40880:30|libswiftCore.dylib|9.00 ms	 0,3%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||31|41480:31|libswiftCore.dylib|7.00 ms	 0,2%|1.00 ms|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||32|40800:32|libswiftCore.dylib|6.00 ms	 0,2%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||33|40800:33|libswiftCore.dylib|5.00 ms	 0,1%|0 s|_swift_release_dealloc|
||34|40800:34|libswiftCore.dylib|5.00 ms	 0,1%|0 s|_DictionaryStorage.__deallocating_deinit|
||35|40800:35|libswiftCore.dylib|4.00 ms	 0,1%|1.00 ms|_DictionaryStorage.deinit|
||36|41120:36|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||37|41120:37|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|OUTLINED_FUNCTION_0|
||31|40880:31|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|OUTLINED_FUNCTION_0|
||15|41880:15|libsystem_platform.dylib|3.00 ms	 0,1%|3.00 ms|_platform_memmove [disassembly]|
||13|28640:13|HitchyCart|11.00 ms	 0,3%|0 s|specialized Dictionary.init(dictionaryLiteral:) [inlined]|
||14|28640:14|HitchyCart|10.00 ms	 0,3%|0 s|specialized Dictionary.init(dictionaryLiteral:)|
||15|28600:15|HitchyCart|2.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||16|28600:16|HitchyCart|2.00 ms	 0,1%|0 s|protocol witness for Hashable._rawHashValue(seed:) in conformance String [inlined]|
||17|28600:17|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|String.hash(into:)|
||15|28640:15|HitchyCart|2.00 ms	 0,1%|2.00 ms|specialized __RawDictionaryStorage.find<A>(_:hashValue:)|
||15|28440:15|HitchyCart|2.00 ms	 0,1%|1.00 ms|specialized _NativeDictionary.init(capacity:) [inlined]|
||13|42120:13|libswiftCore.dylib|10.00 ms	 0,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||14|42120:14|libswiftCore.dylib|10.00 ms	 0,3%|0 s|_swift_release_dealloc|
||15|42120:15|libswiftCore.dylib|10.00 ms	 0,3%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||16|42120:16|libswiftCore.dylib|10.00 ms	 0,3%|0 s|swift_arrayDestroy|
||17|42120:17|libswiftCore.dylib|8.00 ms	 0,2%|2.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||18|42040:18|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_swift_release_dealloc|
||18|42080:18|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|__xzm_xzone_free_to_freelist_chunk|
||17|42240:17|HitchyCart|2.00 ms	 0,1%|0 s|destroy for CartItem|
||18|42240:18|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||13|28320:13|HitchyCart|8.00 ms	 0,2%|1.00 ms|specialized DefaultStringInterpolation.appendInterpolation<A>(_:) [inlined]|
||14|28560:14|libswiftCore.dylib|6.00 ms	 0,2%|2.00 ms|0x1c176f7ac (libswiftCore.dylib +0x1dca09) <BDBE9CA8-79E7-31D0-A51A-108717EC6254>|
||15|28480:15|libswiftCore.dylib|4.00 ms	 0,1%|4.00 ms|specialized _BinaryIntegerToASCII<A>(negative:magnitude:radix:uppercase:buffer:)|
||13|28880:13|HitchyCart|2.00 ms	 0,1%|0 s|specialized _allocateUninitializedArray<A>(_:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||14|28880:14|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift_allocObject|
||13|28520:13|HitchyCart|2.00 ms	 0,1%|0 s|specialized DefaultStringInterpolation.appendInterpolation<A>(_:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:0)|
||11|42760:11|HitchyCart|342.00 ms	 9,7%|0 s|CartViewModel.handlePayload(_:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:118)|
||12|42760:12|HitchyCart|342.00 ms	 9,7%|0 s|static FeedMapper.parseCartResponse(_:) [inlined]|
||13|42760:13|HitchyCart|342.00 ms	 9,7%|0 s|specialized static FeedMapper.parseCartResponse(_:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:126)|
||14|42760:14|Foundation|342.00 ms	 9,7%|0 s|dispatch thunk of JSONDecoder.decode<A>(_:from:)|
||15|42760:15|Foundation|342.00 ms	 9,7%|0 s|JSONDecoder.decode<A>(_:from:)|
||16|42760:16|Foundation|342.00 ms	 9,7%|0 s|<deduplicated_symbol>|
||17|42760:17|Foundation|342.00 ms	 9,7%|0 s|partial apply for closure #1 in static JSONDecoder.withUTF8Representation<A>(of:_:)|
||18|42760:18|Foundation|342.00 ms	 9,7%|0 s|closure #1 in static JSONDecoder.withUTF8Representation<A>(of:_:)|
||19|42760:19|Foundation|342.00 ms	 9,7%|0 s|partial apply for closure #1 in JSONDecoder._decode<A>(_:from:)|
||20|42760:20|Foundation|342.00 ms	 9,7%|0 s|closure #1 in JSONDecoder._decode<A>(_:from:)|
||21|55320:21|Foundation|290.00 ms	 8,2%|0 s|partial apply for closure #1 in JSONDecoder.decode<A>(_:from:)|
||22|55320:22|Foundation|290.00 ms	 8,2%|0 s|specialized JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||23|55320:23|libswiftCore.dylib|290.00 ms	 8,2%|0 s|dispatch thunk of Decodable.init(from:)|
||24|55320:24|HitchyCart|290.00 ms	 8,2%|0 s|protocol witness for Decodable.init(from:) in conformance CartResponse|
||25|55320:25|HitchyCart|290.00 ms	 8,2%|0 s|CartResponse.init(from:) [inlined]|
||26|55320:26|HitchyCart|290.00 ms	 8,2%|0 s|specialized CartResponse.init(from:)|
||27|55320:27|libswiftCore.dylib|290.00 ms	 8,2%|0 s|KeyedDecodingContainer.decode<A>(_:forKey:)|
||28|55320:28|libswiftCore.dylib|290.00 ms	 8,2%|0 s|_KeyedDecodingContainerBox.decode<A, B>(_:forKey:)|
||29|55320:29|Foundation|290.00 ms	 8,2%|0 s|protocol witness for KeyedDecodingContainerProtocol.decode<A>(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||30|55320:30|Foundation|290.00 ms	 8,2%|0 s|<deduplicated_symbol>|
||31|55320:31|Foundation|290.00 ms	 8,2%|0 s|JSONDecoderImpl.KeyedContainer.decode<A>(_:forKey:)|
||32|55320:32|Foundation|290.00 ms	 8,2%|0 s|JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||33|55320:33|libswiftCore.dylib|290.00 ms	 8,2%|0 s|dispatch thunk of Decodable.init(from:)|
||34|55320:34|libswiftCore.dylib|290.00 ms	 8,2%|0 s|protocol witness for Decodable.init(from:) in conformance <A> [A]|
||35|55320:35|libswiftCore.dylib|290.00 ms	 8,2%|0 s|Array<A>.init(from:)|
||36|55320:36|Foundation|288.00 ms	 8,1%|0 s|protocol witness for UnkeyedDecodingContainer.decode<A>(_:) in conformance JSONDecoderImpl.UnkeyedContainer|
||37|55320:37|Foundation|288.00 ms	 8,1%|0 s|JSONDecoderImpl.UnkeyedContainer.decode<A>(_:)|
||38|55320:38|Foundation|288.00 ms	 8,1%|0 s|specialized JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||39|49440:39|libswiftCore.dylib|280.00 ms	 7,9%|0 s|dispatch thunk of Decodable.init(from:)|
||40|49440:40|HitchyCart|280.00 ms	 7,9%|0 s|protocol witness for Decodable.init(from:) in conformance CartItem|
||41|49440:41|HitchyCart|280.00 ms	 7,9%|0 s|CartItem.init(from:) [inlined]|
||42|49440:42|HitchyCart|278.00 ms	 7,9%|0 s|specialized CartItem.init(from:)|
||43|45760:43|libswiftCore.dylib|219.00 ms	 6,2%|0 s|KeyedDecodingContainer.decode<A>(_:forKey:)|
||44|45760:44|libswiftCore.dylib|218.00 ms	 6,2%|0 s|_KeyedDecodingContainerBox.decode<A, B>(_:forKey:)|
||45|46280:45|Foundation|214.00 ms	 6,1%|0 s|protocol witness for KeyedDecodingContainerProtocol.decode<A>(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||46|46280:46|Foundation|214.00 ms	 6,1%|0 s|<deduplicated_symbol>|
||47|55840:47|Foundation|209.00 ms	 5,9%|0 s|JSONDecoderImpl.KeyedContainer.decode<A>(_:forKey:)|
||48|55200:48|Foundation|198.00 ms	 5,6%|1.00 ms|JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||49|50120:49|libswiftCore.dylib|195.00 ms	 5,5%|1.00 ms|dispatch thunk of Decodable.init(from:)|
||50|49040:50|libswiftCore.dylib|138.00 ms	 3,9%|0 s|protocol witness for Decodable.init(from:) in conformance <> [A : B]|
||51|49040:51|libswiftCore.dylib|137.00 ms	 3,9%|0 s|Dictionary<>.init(from:)|
||52|46240:52|libswiftCore.dylib|38.00 ms	 1,1%|0 s|_KeyedDecodingContainerBox.allKeys.getter|
||53|47960:53|Foundation|18.00 ms	 0,5%|3.00 ms|JSONDecoderImpl.KeyedContainer.allKeys.getter|
||54|53280:54|Foundation|7.00 ms	 0,2%|0 s|Array._createNewBuffer(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|53280:55|Foundation|6.00 ms	 0,2%|0 s|_ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||56|53280:56|libswiftCore.dylib|5.00 ms	 0,1%|0 s|_ContiguousArrayBuffer.init(_uninitializedCount:minimumCapacity:)|
||57|53280:57|libswiftCore.dylib|3.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||58|53280:58|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||54|50000:54|libswiftCore.dylib|6.00 ms	 0,2%|2.00 ms|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||55|53560:55|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||56|53560:56|libswiftCore.dylib|3.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||57|53560:57|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||58|48720:58|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::HashMapElementWrapper<swift::GenericCacheEntry>*, unsigned int> swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::find<swift::MetadataCacheKey>(swift::MetadataCacheKey const&, swift::ConcurrentReadableHashMap<swift::HashMapElementWrapper<swift::GenericCacheEntry>, swift::Mutex>::IndexStorage, unsigned long, swift::HashMapElementWrapper<swift::GenericCacheEntry>*)|
||53|46240:53|libswiftCore.dylib|11.00 ms	 0,3%|0 s|specialized _arrayForceCast<A, B>(_:)|
||54|46240:54|libswiftCore.dylib|9.00 ms	 0,3%|0 s|swift_dynamicCast|
||55|46240:55|libswiftCore.dylib|9.00 ms	 0,3%|0 s|tryCast(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||56|46240:56|libswiftCore.dylib|9.00 ms	 0,3%|1.00 ms|tryCastToConstrainedOpaqueExistential(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*&, swift::TargetMetadata<swift::InProcess> const*&, bool, bool, bool)|
||57|50440:57|libswiftCore.dylib|6.00 ms	 0,2%|0 s|_conformsToProtocols(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetExistentialTypeMetadata<swift::InProcess> const*, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||58|50440:58|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift::_conformsToProtocolInContext(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, bool)|
||59|50440:59|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||60|50440:60|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||61|50440:61|libswiftCore.dylib|4.00 ms	 0,1%|1.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||62|44880:62|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_find_protocol_conformance(void const*, void const*, void const*) const [disassembly]|
||63|44880:63|dyld_sim|2.00 ms	 0,1%|0 s|<deduplicated_symbol> [disassembly]|
||57|47360:57|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetMetadata<swift::InProcess>::allocateBoxForExistentialIn(swift::TargetValueBuffer<swift::InProcess>*) const|
||58|47360:58|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_allocBox|
||59|47360:59|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_slowAlloc|
||60|47360:60|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|_xzm_malloc_tc|
||53|55520:53|libswiftCore.dylib|4.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||54|47600:54|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||55|47600:55|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|_ContiguousArrayStorage.__deallocating_deinit|
||53|49520:53|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||52|52880:52|libswiftCore.dylib|34.00 ms	 1,0%|1.00 ms|_KeyedDecodingContainerBox.decode<A, B>(_:forKey:)|
||53|52160:53|Foundation|23.00 ms	 0,7%|1.00 ms|protocol witness for KeyedDecodingContainerProtocol.decode<A>(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||54|54400:54|Foundation|22.00 ms	 0,6%|0 s|<deduplicated_symbol>|
||55|54400:55|Foundation|20.00 ms	 0,6%|0 s|JSONDecoderImpl.KeyedContainer.decode<A>(_:forKey:)|
||56|46480:56|Foundation|13.00 ms	 0,4%|1.00 ms|JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||57|47640:57|libswiftCore.dylib|5.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||58|47640:58|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||59|47640:59|Foundation|3.00 ms	 0,1%|0 s|__swift__destructor|
||60|47640:60|libswiftCore.dylib|3.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||61|47640:61|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||62|47640:62|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|_xzm_free_tc|
||57|55160:57|libswiftCore.dylib|5.00 ms	 0,1%|0 s|dispatch thunk of Decodable.init(from:)|
||58|55160:58|libswiftCore.dylib|4.00 ms	 0,1%|0 s|protocol witness for Decodable.init(from:) in conformance String|
||59|55160:59|Foundation|4.00 ms	 0,1%|0 s|protocol witness for SingleValueDecodingContainer.decode(_:) in conformance JSONDecoderImpl|
||60|55160:60|Foundation|3.00 ms	 0,1%|0 s|specialized JSONDecoderImpl.decode(_:)|
||56|54400:56|Foundation|4.00 ms	 0,1%|0 s|specialized __RawDictionaryStorage.find<A>(_:)|
||57|54400:57|libswiftCore.dylib|2.00 ms	 0,1%|0 s|String.hash(into:)|
||58|54400:58|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|Hasher.combine(bytes:)|
||53|54720:53|libswiftCore.dylib|6.00 ms	 0,2%|3.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||54|53760:54|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|void multiPayloadEnumFN<&handleRefCountsInitWithCopy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*, unsigned char*)|
||53|48600:53|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||54|48600:54|Foundation|2.00 ms	 0,1%|2.00 ms|get_enum_tag_for_layout_string 10Foundation15_CodingPathNodeO|
||52|55080:52|Foundation|18.00 ms	 0,5%|0 s|protocol witness for Decoder.container<A>(keyedBy:) in conformance JSONDecoderImpl|
||53|55080:53|Foundation|18.00 ms	 0,5%|0 s|JSONDecoderImpl.container<A>(keyedBy:)|
||54|50800:54|Foundation|13.00 ms	 0,4%|0 s|static JSONDecoderImpl.KeyedContainer.stringify(objectRegion:using:codingPathNode:keyDecodingStrategy:)|
||55|50800:55|libswiftCore.dylib|4.00 ms	 0,1%|1.00 ms|Dictionary._Variant.reserveCapacity(_:)|
||56|52800:56|libswiftCore.dylib|2.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||57|52800:57|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||55|51800:55|Foundation|4.00 ms	 0,1%|4.00 ms|JSONMap.loadValue(at:)|
||55|54080:55|Foundation|3.00 ms	 0,1%|0 s|specialized JSONDecoderImpl.unwrapString<A>(from:for:_:)|
||56|54080:56|libswiftCore.dylib|3.00 ms	 0,1%|0 s|static String._tryFromUTF8(_:)|
||57|54080:57|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|specialized static String._uncheckedFromUTF8(_:isASCII:precalculatedUTF16Count:)|
||54|55080:54|Foundation|2.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||55|55080:55|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||52|51000:52|libswiftCore.dylib|17.00 ms	 0,5%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||53|51320:53|libswiftCore.dylib|14.00 ms	 0,4%|0 s|_swift_release_dealloc|
||54|45160:54|libswiftCore.dylib|7.00 ms	 0,2%|0 s|_KeyedDecodingContainerBox.__deallocating_deinit|
||55|45160:55|libswiftCore.dylib|6.00 ms	 0,2%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||56|45160:56|libswiftCore.dylib|6.00 ms	 0,2%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||57|50080:57|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||58|50080:58|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_DictionaryStorage.__deallocating_deinit|
||59|50080:59|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|_DictionaryStorage.deinit|
||57|54320:57|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|_free|
||54|51320:54|libswiftCore.dylib|5.00 ms	 0,1%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||55|51320:55|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_arrayDestroy|
||56|51320:56|libswiftCore.dylib|4.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||57|51320:57|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||52|49280:52|libswiftCore.dylib|12.00 ms	 0,3%|1.00 ms|_NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||53|56040:53|libswiftCore.dylib|6.00 ms	 0,2%|0 s|static _DictionaryStorage.allocate(scale:age:seed:)|
||54|56040:54|libswiftCore.dylib|6.00 ms	 0,2%|0 s|swift_allocObject|
||55|56040:55|libswiftCore.dylib|6.00 ms	 0,2%|0 s|swift_slowAlloc|
||56|44840:56|libsystem_malloc.dylib|3.00 ms	 0,1%|3.00 ms|_xzm_xzone_thread_cache_fill_and_malloc|
||56|56040:56|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|_xzm_malloc_tc|
||53|47800:53|libswiftCore.dylib|2.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||54|47800:54|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||53|44600:53|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||54|44600:54|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||52|52640:52|libswiftCore.dylib|6.00 ms	 0,2%|1.00 ms|specialized _arrayForceCast<A, B>(_:)|
||53|53960:53|libswiftCore.dylib|3.00 ms	 0,1%|0 s|specialized ContiguousArray._createNewBuffer(bufferIsUnique:minimumCapacity:growForAppend:)|
||54|53960:54|libswiftCore.dylib|3.00 ms	 0,1%|0 s|specialized _ContiguousArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|53960:55|libobjc.A.dylib|2.00 ms	 0,1%|2.00 ms|DYLD-STUB$$objc_msgSend|
||52|49040:52|libswiftCore.dylib|3.00 ms	 0,1%|0 s|__RawDictionaryStorage.find<A>(_:)|
||53|49040:53|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|Hasher._finalize()|
||52|55920:52|libswiftCore.dylib|2.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||53|55920:53|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||52|55480:52|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift_dynamicCast|
||50|48160:50|libswiftCore.dylib|55.00 ms	 1,6%|0 s|protocol witness for Decodable.init(from:) in conformance <A> [A]|
||51|48160:51|libswiftCore.dylib|55.00 ms	 1,6%|1.00 ms|Array<A>.init(from:)|
||52|49680:52|Foundation|28.00 ms	 0,8%|0 s|protocol witness for UnkeyedDecodingContainer.decode<A>(_:) in conformance JSONDecoderImpl.UnkeyedContainer|
||53|49680:53|Foundation|28.00 ms	 0,8%|0 s|JSONDecoderImpl.UnkeyedContainer.decode<A>(_:)|
||54|49680:54|Foundation|22.00 ms	 0,6%|2.00 ms|specialized JSONDecoderImpl.unwrap<A, B>(_:as:for:_:)|
||55|53720:55|libswiftCore.dylib|8.00 ms	 0,2%|0 s|dispatch thunk of Decodable.init(from:)|
||56|53720:56|libswiftCore.dylib|6.00 ms	 0,2%|1.00 ms|protocol witness for Decodable.init(from:) in conformance String|
||57|52320:57|Foundation|5.00 ms	 0,1%|0 s|protocol witness for SingleValueDecodingContainer.decode(_:) in conformance JSONDecoderImpl|
||58|52320:58|Foundation|4.00 ms	 0,1%|0 s|specialized JSONDecoderImpl.decode(_:)|
||59|52320:59|Foundation|4.00 ms	 0,1%|0 s|specialized JSONDecoderImpl.unwrapString<A>(from:for:_:)|
||60|45360:60|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|specialized static String._uncheckedFromUTF8(_:isASCII:precalculatedUTF16Count:)|
||60|52320:60|libswiftCore.dylib|2.00 ms	 0,1%|0 s|static String._tryFromUTF8(_:)|
||61|52320:61|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|_allASCII(_:)|
||55|47920:55|libswiftCore.dylib|6.00 ms	 0,2%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||56|50960:56|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_swift_release_dealloc|
||57|50960:57|Foundation|3.00 ms	 0,1%|1.00 ms|__swift__destructor|
||58|49760:58|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||59|49760:59|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||55|54440:55|libswiftCore.dylib|5.00 ms	 0,1%|0 s|swift_allocObject|
||56|54440:56|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_slowAlloc|
||57|52280:57|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|_xzm_malloc_tc|
||57|54440:57|libsystem_pthread.dylib|2.00 ms	 0,1%|2.00 ms|pthread_getspecific [disassembly]|
||52|46160:52|libswiftCore.dylib|21.00 ms	 0,6%|0 s|Array.append(_:)|
||53|51680:53|libswiftCore.dylib|12.00 ms	 0,3%|0 s|Array._reserveCapacityAssumingUniqueBuffer(oldCount:)|
||54|51680:54|libswiftCore.dylib|11.00 ms	 0,3%|0 s|_ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|45240:55|libswiftCore.dylib|5.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||56|54000:56|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||55|54680:55|libswiftCore.dylib|3.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||56|54680:56|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||57|54680:57|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|getCache(swift::TargetTypeContextDescriptor<swift::InProcess> const&)|
||55|51680:55|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_allocObject|
||56|51680:56|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_slowAlloc|
||53|53600:53|libswiftCore.dylib|6.00 ms	 0,2%|2.00 ms|Array._makeUniqueAndReserveCapacityIfNotUnique()|
||54|51640:54|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_ArrayBuffer._consumeAndCreateNew(bufferIsUnique:minimumCapacity:growForAppend:)|
||55|51640:55|libswiftCore.dylib|2.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||56|51640:56|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||57|51640:57|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||53|46160:53|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_isUniquelyReferenced_nonNull_native|
||52|55800:52|libswiftCore.dylib|4.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||53|55800:53|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||54|55800:54|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||55|54120:55|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift::MetadataCacheKey::operator==(swift::MetadataCacheKey const&) const|
||49|49920:49|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||48|55840:48|libswiftCore.dylib|4.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||49|55840:49|libswiftCore.dylib|4.00 ms	 0,1%|1.00 ms|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||47|46280:47|HitchyCart|2.00 ms	 0,1%|1.00 ms|protocol witness for CodingKey.stringValue.getter in conformance CartItem.CodingKeys|
||45|45760:45|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||43|46920:43|libswiftCore.dylib|28.00 ms	 0,8%|0 s|dispatch thunk of Decoder.container<A>(keyedBy:)|
||44|46920:44|Foundation|28.00 ms	 0,8%|0 s|protocol witness for Decoder.container<A>(keyedBy:) in conformance JSONDecoderImpl|
||45|46920:45|Foundation|28.00 ms	 0,8%|0 s|JSONDecoderImpl.container<A>(keyedBy:)|
||46|53640:46|Foundation|23.00 ms	 0,7%|0 s|static JSONDecoderImpl.KeyedContainer.stringify(objectRegion:using:codingPathNode:keyDecodingStrategy:)|
||47|54600:47|libswiftCore.dylib|6.00 ms	 0,2%|0 s|Dictionary._Variant.reserveCapacity(_:)|
||48|54480:48|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_NativeDictionary._copyOrMoveAndResize(capacity:moveElements:)|
||48|54600:48|libswiftCore.dylib|2.00 ms	 0,1%|0 s|__swift_instantiateGenericMetadata|
||49|54600:49|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_getGenericMetadata(swift::MetadataRequest, void const* const*, swift::TargetTypeContextDescriptor<swift::InProcess> const*)|
||50|54600:50|libswiftCore.dylib|2.00 ms	 0,1%|0 s|std::__1::pair<swift::GenericCacheEntry*, swift::MetadataResponse> swift::LockingConcurrentMap<swift::GenericCacheEntry, swift::LockingConcurrentMapStorage<swift::GenericCacheEntry, (unsigned short)14>>::getOrInsert<swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||51|54600:51|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|std::__1::pair<swift::GenericCacheEntry*, bool> swift::StableAddressConcurrentReadableHashMap<swift::GenericCacheEntry, swift::TaggedMetadataAllocator<(unsigned short)14>, swift::Mutex>::getOrInsert<swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&>(swift::MetadataCacheKey, swift::MetadataWaitQueue::Worker&, swift::MetadataRequest&, swift::TargetTypeContextDescriptor<swift::InProcess> const*&, void const* const*&)|
||47|55600:47|Foundation|6.00 ms	 0,2%|6.00 ms|JSONMap.loadValue(at:)|
||47|47400:47|Foundation|3.00 ms	 0,1%|1.00 ms|specialized JSONDecoderImpl.unwrapString<A>(from:for:_:)|
||48|54040:48|libswiftCore.dylib|2.00 ms	 0,1%|0 s|static String._tryFromUTF8(_:)|
||49|54040:49|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|specialized static String._uncheckedFromUTF8(_:isASCII:precalculatedUTF16Count:)|
||47|53640:47|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|Hasher._finalize()|
||47|56280:47|Foundation|2.00 ms	 0,1%|1.00 ms|specialized __RawDictionaryStorage.find<A>(_:)|
||47|46720:47|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_retain_x28|
||46|46920:46|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift::_getWitnessTable(swift::TargetProtocolConformanceDescriptor<swift::InProcess> const*, swift::TargetMetadata<swift::InProcess> const*, void const* const*)|
||43|50240:43|libswiftCore.dylib|14.00 ms	 0,4%|0 s|KeyedDecodingContainer.decode(_:forKey:)|
||44|50240:44|libswiftCore.dylib|14.00 ms	 0,4%|1.00 ms|_KeyedDecodingContainerBox.decode<A>(_:forKey:)|
||45|50520:45|Foundation|10.00 ms	 0,3%|0 s|protocol witness for KeyedDecodingContainerProtocol.decode(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||46|50520:46|Foundation|10.00 ms	 0,3%|0 s|<deduplicated_symbol>|
||47|50520:47|Foundation|10.00 ms	 0,3%|2.00 ms|<deduplicated_symbol>|
||48|50600:48|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||43|49440:43|libswiftCore.dylib|12.00 ms	 0,3%|0 s|KeyedDecodingContainer.decode(_:forKey:)|
||44|49440:44|libswiftCore.dylib|11.00 ms	 0,3%|0 s|_KeyedDecodingContainerBox.decode<A>(_:forKey:)|
||45|47320:45|Foundation|6.00 ms	 0,2%|0 s|protocol witness for KeyedDecodingContainerProtocol.decode(_:forKey:) in conformance JSONDecoderImpl.KeyedContainer<A>|
||46|47320:46|Foundation|5.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||47|47320:47|Foundation|4.00 ms	 0,1%|0 s|JSONDecoderImpl.KeyedContainer.decode(_:forKey:)|
||48|47320:48|Foundation|3.00 ms	 0,1%|1.00 ms|JSONDecoderImpl.unwrapString<A>(from:for:_:)|
||49|55360:49|libswiftCore.dylib|2.00 ms	 0,1%|0 s|static String._tryFromUTF8(_:)|
||45|49440:45|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||45|54840:45|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|swift_cvw_initWithCopyImpl(swift::OpaqueValue*, swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||43|48000:43|libswiftCore.dylib|3.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||44|48000:44|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||45|48000:45|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_KeyedDecodingContainerBox.__deallocating_deinit|
||39|55320:39|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_allocObject|
||40|55320:40|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_slowAlloc|
||41|55320:41|libsystem_malloc.dylib|3.00 ms	 0,1%|3.00 ms|_xzm_malloc_tc|
||39|53000:39|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||21|42760:21|Foundation|51.00 ms	 1,4%|0 s|JSONScanner.scan()|
||22|42760:22|Foundation|51.00 ms	 1,4%|0 s|JSONScanner.scanValue()|
||23|42760:23|Foundation|51.00 ms	 1,4%|0 s|JSONScanner.scanObject()|
||24|42760:24|Foundation|51.00 ms	 1,4%|0 s|JSONScanner.scanObject(withoutBraces:)|
||25|42760:25|Foundation|51.00 ms	 1,4%|0 s|JSONScanner._scanObjectLoop(withoutBraces:count:done:)|
||26|42760:26|Foundation|51.00 ms	 1,4%|0 s|JSONScanner.scanValue()|
||27|42760:27|Foundation|51.00 ms	 1,4%|0 s|JSONScanner.scanArray()|
||28|42760:28|Foundation|50.00 ms	 1,4%|0 s|JSONScanner.scanObject()|
||29|42760:29|Foundation|50.00 ms	 1,4%|0 s|JSONScanner.scanObject(withoutBraces:)|
||30|42760:30|Foundation|47.00 ms	 1,3%|1.00 ms|JSONScanner._scanObjectLoop(withoutBraces:count:done:)|
||31|43520:31|Foundation|36.00 ms	 1,0%|0 s|JSONScanner.scanValue()|
||32|42800:32|Foundation|11.00 ms	 0,3%|0 s|JSONScanner.scanNumber()|
||33|42800:33|Foundation|9.00 ms	 0,3%|0 s|specialized Array.append<A>(contentsOf:)|
||34|44160:34|libsystem_platform.dylib|6.00 ms	 0,2%|6.00 ms|_platform_memmove [disassembly]|
||34|42800:34|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||35|42800:35|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|_swift_release_dealloc|
||32|42520:32|Foundation|11.00 ms	 0,3%|0 s|JSONScanner.scanObject()|
||33|42520:33|Foundation|10.00 ms	 0,3%|0 s|JSONScanner.scanObject(withoutBraces:)|
||34|42520:34|Foundation|9.00 ms	 0,3%|0 s|JSONScanner._scanObjectLoop(withoutBraces:count:done:)|
||35|42520:35|Foundation|6.00 ms	 0,2%|1.00 ms|JSONScanner.scanValue()|
||36|42560:36|Foundation|5.00 ms	 0,1%|1.00 ms|JSONScanner.scanString()|
||37|43440:37|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||35|42880:35|Foundation|3.00 ms	 0,1%|0 s|JSONScanner.scanString()|
||36|42880:36|Foundation|2.00 ms	 0,1%|2.00 ms|specialized Array.append<A>(contentsOf:)|
||32|43520:32|Foundation|9.00 ms	 0,3%|0 s|JSONScanner.scanArray()|
||33|43520:33|Foundation|7.00 ms	 0,2%|1.00 ms|JSONScanner.scanString()|
||34|43560:34|Foundation|3.00 ms	 0,1%|0 s|specialized Array.append<A>(contentsOf:)|
||35|43560:35|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||34|43400:34|Foundation|2.00 ms	 0,1%|0 s|JSONScanner.DocumentReader.skipUTF8StringTillNextUnescapedQuote(isSimple:)|
||35|43400:35|Foundation|2.00 ms	 0,1%|2.00 ms|JSONScanner.DocumentReader.skipUTF8StringTillQuoteOrBackslashOrInvalidCharacter()|
||32|43000:32|Foundation|5.00 ms	 0,1%|0 s|JSONScanner.scanString()|
||33|44240:33|Foundation|3.00 ms	 0,1%|0 s|JSONScanner.DocumentReader.skipUTF8StringTillNextUnescapedQuote(isSimple:)|
||34|44240:34|Foundation|3.00 ms	 0,1%|3.00 ms|JSONScanner.DocumentReader.skipUTF8StringTillQuoteOrBackslashOrInvalidCharacter()|
||33|43000:33|libsystem_platform.dylib|2.00 ms	 0,1%|2.00 ms|_platform_memmove [disassembly]|
||31|43040:31|Foundation|10.00 ms	 0,3%|0 s|JSONScanner.scanString()|
||32|43040:32|Foundation|7.00 ms	 0,2%|1.00 ms|specialized Array.append<A>(contentsOf:)|
||33|42640:33|libswiftCore.dylib|5.00 ms	 0,1%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||34|43240:34|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||35|43240:35|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_deallocClassInstance|
||34|43920:34|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_deallocObject|
||11|56480:11|libswiftCore.dylib|10.00 ms	 0,3%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||12|56480:12|libswiftCore.dylib|10.00 ms	 0,3%|0 s|_swift_release_dealloc|
||13|56480:13|libswiftCore.dylib|10.00 ms	 0,3%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||14|56480:14|libswiftCore.dylib|10.00 ms	 0,3%|0 s|swift_arrayDestroy|
||15|56520:15|HitchyCart|7.00 ms	 0,2%|1.00 ms|destroy for CartItem|
||16|56440:16|libswiftCore.dylib|6.00 ms	 0,2%|1.00 ms|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||17|56800:17|libswiftCore.dylib|4.00 ms	 0,1%|0 s|_swift_release_dealloc|
||18|56800:18|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|_ContiguousArrayStorage.__deallocating_deinit|
||15|56480:15|libswiftCore.dylib|3.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||16|56480:16|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||10|67880:10|HitchyCart|171.00 ms	 4,8%|0 s|ScenarioRunner.runAll() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:77)|
||11|67880:11|HitchyCart|171.00 ms	 4,8%|0 s|static PromoValidator.validateAll(count:) [inlined]|
||12|67880:12|HitchyCart|169.00 ms	 4,8%|0 s|specialized static PromoValidator.validateAll(count:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:164)|
||13|66720:13|HitchyCart|141.00 ms	 4,0%|0 s|NSRegularExpression.__allocating_init(pattern:options:) [inlined] (/Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator27.2.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRegularExpression.h:397)|
||14|66720:14|HitchyCart|141.00 ms	 4,0%|0 s|@nonobjc NSRegularExpression.init(pattern:options:) [inlined]|
||15|66720:15|Foundation|139.00 ms	 3,9%|0 s|-[NSRegularExpression initWithPattern:options:error:]|
||16|66720:16|libicucore.A.dylib|139.00 ms	 3,9%|0 s|uregex_open|
||17|65720:17|libicucore.A.dylib|134.00 ms	 3,8%|0 s|icu::RegexPattern::compile(UText*, unsigned int, UParseError&, UErrorCode&)|
||18|67120:18|libicucore.A.dylib|126.00 ms	 3,6%|32.00 ms|icu::RegexCompile::compile(UText*, UParseError&, UErrorCode&)|
||19|65640:19|libicucore.A.dylib|38.00 ms	 1,1%|3.00 ms|icu::RegexCompile::doParseActions(int)|
||20|69720:20|libicucore.A.dylib|20.00 ms	 0,6%|0 s|icu::RegexCompile::compileSet(icu::UnicodeSet*)|
||21|69720:21|libicucore.A.dylib|20.00 ms	 0,6%|0 s|icu::UnicodeSet::freeze()|
||22|63960:22|libsystem_malloc.dylib|13.00 ms	 0,4%|0 s|_xzm_xzone_malloc_tiny|
||23|63960:23|libsystem_malloc.dylib|13.00 ms	 0,4%|11.00 ms|_xzm_xzone_malloc_freelist_outlined|
||24|70440:24|libsystem_malloc.dylib|2.00 ms	 0,1%|1.00 ms|_xzm_xzone_find_and_malloc_from_freelist_chunk|
||22|69720:22|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|_free|
||22|66480:22|libicucore.A.dylib|2.00 ms	 0,1%|1.00 ms|0x1d13ea8c0 (libicucore.A.dylib +0x9eb) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||22|67520:22|libicucore.A.dylib|2.00 ms	 0,1%|2.00 ms|0x1d13eaa08 (libicucore.A.dylib +0xa09) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||20|68240:20|libicucore.A.dylib|3.00 ms	 0,1%|2.00 ms|icu::UnicodeSet::add(int, int)|
||20|67000:20|libicucore.A.dylib|3.00 ms	 0,1%|1.00 ms|icu::UnicodeString::append(int)|
||21|68760:21|libicucore.A.dylib|2.00 ms	 0,1%|2.00 ms|icu::UnicodeString::doAppend(char16_t const*, int, int)|
||20|67360:20|libsystem_malloc.dylib|2.00 ms	 0,1%|2.00 ms|_xzm_xzone_thread_cache_fill_and_malloc|
||20|66120:20|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::RegexCompile::appendOp(int)|
||21|66120:21|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UVector64::expandCapacity(int, UErrorCode&)|
||22|66120:22|libsystem_malloc.dylib|2.00 ms	 0,1%|0 s|malloc_type_realloc|
||23|66120:23|libsystem_malloc.dylib|2.00 ms	 0,1%|0 s|xzm_malloc_zone_malloc_type_realloc|
||20|66400:20|libicucore.A.dylib|2.00 ms	 0,1%|1.00 ms|icu::RegexCompile::fixLiterals(signed char)|
||19|65360:19|libicucore.A.dylib|27.00 ms	 0,8%|8.00 ms|icu::RegexCompile::matchStartType()|
||20|70160:20|libicucore.A.dylib|11.00 ms	 0,3%|11.00 ms|icu::UnicodeSet::contains(int) const|
||20|66080:20|libicucore.A.dylib|7.00 ms	 0,2%|7.00 ms|icu::UnicodeSet::findCodePoint(int) const|
||19|67920:19|libicucore.A.dylib|13.00 ms	 0,4%|13.00 ms|icu::UnicodeSet::contains(int) const|
||19|65280:19|libicucore.A.dylib|5.00 ms	 0,1%|5.00 ms|0x1d13eafcc (libicucore.A.dylib +0x1081) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||19|70240:19|libicucore.A.dylib|2.00 ms	 0,1%|2.00 ms|icu::UVector32::setElementAt(int, int)|
||19|69200:19|libicucore.A.dylib|2.00 ms	 0,1%|0 s|utext_clone|
||20|69200:20|libicucore.A.dylib|2.00 ms	 0,1%|0 s|0x1d14ba5c8 (libicucore.A.dylib +0xd05ec) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||21|69200:21|libicucore.A.dylib|2.00 ms	 0,1%|1.00 ms|0x1d14b945c (libicucore.A.dylib +0xcf497) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||18|65720:18|libicucore.A.dylib|4.00 ms	 0,1%|4.00 ms|0x1d13eafcc (libicucore.A.dylib +0x1081) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||18|63680:18|libicucore.A.dylib|3.00 ms	 0,1%|0 s|icu::RegexCompile::RegexCompile(icu::RegexPattern*, UErrorCode&)|
||19|63680:19|libicucore.A.dylib|2.00 ms	 0,1%|0 s|0x1d15af96c (libicucore.A.dylib +0x1c59eb) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||20|63680:20|libicucore.A.dylib|2.00 ms	 0,1%|0 s|0x1d15af3e4 (libicucore.A.dylib +0x1c561f) <8BA348D5-B6FA-3B5F-878A-7066ED8D41E3>|
||21|63680:21|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UnicodeSet::applyPattern(icu::UnicodeString const&, UErrorCode&)|
||22|63680:22|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UnicodeSet::applyPatternIgnoreSpace(icu::UnicodeString const&, icu::ParsePosition&, icu::SymbolTable const*, UErrorCode&)|
||23|63680:23|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UnicodeSet::applyPattern(icu::RuleCharacterIterator&, icu::SymbolTable const*, icu::UnicodeString&, unsigned int, icu::UnicodeSet& (icu::UnicodeSet::*)(int), int, UErrorCode&)|
||24|63680:24|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UnicodeSet::applyPropertyPattern(icu::RuleCharacterIterator&, icu::UnicodeString&, UErrorCode&)|
||25|63680:25|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UnicodeSet::applyPropertyPattern(icu::UnicodeString const&, icu::ParsePosition&, UErrorCode&)|
||26|63680:26|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UnicodeSet::applyPropertyAlias(icu::UnicodeString const&, icu::UnicodeString const&, UErrorCode&)|
||27|63680:27|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UnicodeSet::applyIntPropertyValue(UProperty, int, UErrorCode&)|
||17|66720:17|libicucore.A.dylib|5.00 ms	 0,1%|0 s|icu::RegexPattern::matcher(UErrorCode&) const|
||18|66720:18|libicucore.A.dylib|4.00 ms	 0,1%|0 s|icu::RegexMatcher::RegexMatcher(icu::RegexPattern const*)|
||19|66720:19|libicucore.A.dylib|3.00 ms	 0,1%|1.00 ms|icu::RegexMatcher::init2(UText*, UErrorCode&)|
||13|67880:13|Foundation|23.00 ms	 0,7%|0 s|-[NSRegularExpression(NSMatching) firstMatchInString:options:range:]|
||14|68040:14|Foundation|19.00 ms	 0,5%|1.00 ms|-[NSRegularExpression(NSMatching) enumerateMatchesInString:options:range:usingBlock:]|
||15|66000:15|libicucore.A.dylib|14.00 ms	 0,4%|0 s|icu::RegexMatcher::find(UErrorCode&)|
||16|66000:16|libicucore.A.dylib|14.00 ms	 0,4%|7.00 ms|icu::RegexMatcher::MatchAt(long long, signed char, UErrorCode&)|
||17|67200:17|libicucore.A.dylib|5.00 ms	 0,1%|0 s|icu::UVector64::expandCapacity(int, UErrorCode&)|
||18|67200:18|libsystem_malloc.dylib|5.00 ms	 0,1%|0 s|malloc_type_realloc|
||19|67200:19|libsystem_malloc.dylib|4.00 ms	 0,1%|0 s|xzm_malloc_zone_malloc_type_realloc|
||17|69640:17|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::RegexMatcher::resetStack()|
||18|69640:18|libicucore.A.dylib|2.00 ms	 0,1%|0 s|icu::UVector64::expandCapacity(int, UErrorCode&)|
||19|69640:19|libsystem_malloc.dylib|2.00 ms	 0,1%|0 s|malloc_type_realloc|
||15|67960:15|libicucore.A.dylib|3.00 ms	 0,1%|0 s|uregex_setText|
||16|67960:16|libicucore.A.dylib|3.00 ms	 0,1%|2.00 ms|icu::RegexMatcher::reset(UText*)|
||14|67880:14|libobjc.A.dylib|2.00 ms	 0,1%|2.00 ms|objc_release_x25|
||13|63880:13|Foundation|3.00 ms	 0,1%|0 s|_NSRange.init<A, B>(_:in:)|
||14|63880:14|libswiftCore.dylib|2.00 ms	 0,1%|0 s|protocol witness for RangeExpression.relative<A>(to:) in conformance PartialRangeFrom<A>|
||15|63880:15|libswiftCore.dylib|2.00 ms	 0,1%|0 s|__swift_instantiateCanonicalPrespecializedGenericMetadata|
||10|61640:10|HitchyCart|80.00 ms	 2,3%|0 s|ScenarioRunner.runAll() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:67)|
||11|61640:11|HitchyCart|79.00 ms	 2,2%|0 s|static CartPersistence.saveSnapshotSynchronously(_:repetitions:) [inlined]|
||12|61640:12|HitchyCart|79.00 ms	 2,2%|0 s|specialized static CartPersistence.saveSnapshotSynchronously(_:repetitions:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:138)|
||13|60760:13|Foundation|45.00 ms	 1,3%|0 s|Data.write(to:options:)|
||14|60240:14|Foundation|37.00 ms	 1,0%|0 s|specialized writeToFileAux<A>(path:buffer:options:attributes:reportProgress:)|
||15|61880:15|libsystem_kernel.dylib|21.00 ms	 0,6%|21.00 ms|__renameat [disassembly]|
||15|60400:15|Foundation|11.00 ms	 0,3%|0 s|specialized createProtectedTemporaryFile<A>(destDirfd:destinationPath:inPath:options:permissions:variant:)|
||16|60400:16|Foundation|11.00 ms	 0,3%|0 s|specialized createTemporaryFile<A>(destDirfd:destinationPath:inPath:options:permissions:variant:)|
||17|60400:17|Foundation|11.00 ms	 0,3%|0 s|protocol witness for _URLProtocol.withUnsafeFileSystemRepresentation<A>(_:) in conformance _BridgedURL|
||18|60400:18|Foundation|11.00 ms	 0,3%|0 s|_BridgedURL.withUnsafeFileSystemRepresentation<A>(_:)|
||19|61160:19|Foundation|9.00 ms	 0,3%|0 s|partial apply for closure #1 in createTemporaryFile<A>(destDirfd:destinationPath:inPath:options:permissions:variant:)|
||20|61160:20|Foundation|9.00 ms	 0,3%|0 s|closure #1 in createTemporaryFile<A>(destDirfd:destinationPath:inPath:options:permissions:variant:)|
||21|61960:21|Foundation|6.00 ms	 0,2%|0 s|_NSOpenAtFileDescriptor_Protected|
||22|61960:22|libsystem_kernel.dylib|6.00 ms	 0,2%|6.00 ms|__openat [disassembly]|
||21|61160:21|libsystem_sandbox.dylib|3.00 ms	 0,1%|0 s|_amkrtemp|
||22|61160:22|libsystem_c.dylib|3.00 ms	 0,1%|0 s|mktemp|
||23|61160:23|libsystem_c.dylib|3.00 ms	 0,1%|0 s|find_temp_path|
||24|61160:24|libsystem_kernel.dylib|3.00 ms	 0,1%|3.00 ms|fstatat [disassembly]|
||19|60400:19|Foundation|2.00 ms	 0,1%|0 s|-[NSURL(NSURL) fileSystemRepresentation]|
||15|60240:15|libswiftDarwin.dylib|4.00 ms	 0,1%|0 s|_fcntl_overlay_open|
||16|60240:16|libsystem_kernel.dylib|4.00 ms	 0,1%|4.00 ms|__open [disassembly]|
||14|60760:14|libsystem_kernel.dylib|4.00 ms	 0,1%|4.00 ms|fsync [disassembly]|
||14|62120:14|libsystem_kernel.dylib|4.00 ms	 0,1%|4.00 ms|write [disassembly]|
||13|60000:13|Foundation|20.00 ms	 0,6%|0 s|dispatch thunk of JSONEncoder.encode<A>(_:)|
||14|60000:14|Foundation|20.00 ms	 0,6%|0 s|JSONEncoder.encode<A>(_:)|
||15|59480:15|Foundation|14.00 ms	 0,4%|0 s|specialized __JSONEncoder.wrapGeneric<A, B>(_:for:)|
||16|59480:16|libswiftCore.dylib|14.00 ms	 0,4%|0 s|dispatch thunk of Encodable.encode(to:)|
||17|59480:17|libswiftCore.dylib|14.00 ms	 0,4%|0 s|protocol witness for Encodable.encode(to:) in conformance <A> [A]|
||18|59480:18|libswiftCore.dylib|14.00 ms	 0,4%|0 s|Array<A>.encode(to:)|
||19|59480:19|Foundation|14.00 ms	 0,4%|0 s|protocol witness for UnkeyedEncodingContainer.encode<A>(_:) in conformance _JSONUnkeyedEncodingContainer|
||20|59480:20|Foundation|14.00 ms	 0,4%|0 s|_JSONUnkeyedEncodingContainer.encode<A>(_:)|
||21|59480:21|Foundation|14.00 ms	 0,4%|0 s|specialized __JSONEncoder.wrapGeneric<A, B>(_:for:)|
||22|59480:22|libswiftCore.dylib|12.00 ms	 0,3%|0 s|dispatch thunk of Encodable.encode(to:)|
||23|59480:23|HitchyCart|12.00 ms	 0,3%|0 s|protocol witness for Encodable.encode(to:) in conformance CartItem|
||24|59480:24|HitchyCart|12.00 ms	 0,3%|0 s|CartItem.encode(to:)|
||25|59280:25|libswiftCore.dylib|7.00 ms	 0,2%|0 s|KeyedEncodingContainer.encode<A>(_:forKey:)|
||26|59280:26|libswiftCore.dylib|7.00 ms	 0,2%|0 s|_KeyedEncodingContainerBox.encode<A, B>(_:forKey:)|
||27|59280:27|Foundation|7.00 ms	 0,2%|0 s|protocol witness for KeyedEncodingContainerProtocol.encode<A>(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||28|59280:28|Foundation|7.00 ms	 0,2%|0 s|_JSONKeyedEncodingContainer.encode<A>(_:forKey:)|
||29|59280:29|Foundation|6.00 ms	 0,2%|0 s|__JSONEncoder.wrapGeneric<A, B>(_:for:)|
||30|59280:30|libswiftCore.dylib|3.00 ms	 0,1%|0 s|dispatch thunk of Encodable.encode(to:)|
||31|59280:31|libswiftCore.dylib|3.00 ms	 0,1%|0 s|protocol witness for Encodable.encode(to:) in conformance <> [A : B]|
||32|59280:32|libswiftCore.dylib|3.00 ms	 0,1%|0 s|Dictionary<>.encode(to:)|
||25|59480:25|libswiftCore.dylib|3.00 ms	 0,1%|0 s|KeyedEncodingContainer.encode(_:forKey:)|
||26|59480:26|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|_KeyedEncodingContainerBox.encode<A>(_:forKey:)|
||27|59440:27|Foundation|2.00 ms	 0,1%|0 s|protocol witness for KeyedEncodingContainerProtocol.encode(_:forKey:) in conformance _JSONKeyedEncodingContainer<A>|
||15|59840:15|Foundation|4.00 ms	 0,1%|0 s|JSONWriter.serializeJSON(_:depth:)|
||16|59840:16|Foundation|4.00 ms	 0,1%|0 s|JSONWriter.serializeArray(_:depth:)|
||17|59840:17|Foundation|4.00 ms	 0,1%|0 s|JSONWriter.serializeObject(_:depth:)|
||18|59840:18|Foundation|4.00 ms	 0,1%|0 s|specialized serializeObjectElement #1 (key:value:depth:) in JSONWriter.serializeObject(_:depth:)|
||19|59840:19|Foundation|3.00 ms	 0,1%|2.00 ms|JSONWriter.serializeString(_:)|
||15|60000:15|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||16|60000:16|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||17|60000:17|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_ContiguousArrayStorage.__deallocating_deinit|
||18|60000:18|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::swift_cvw_arrayDestroy(swift::OpaqueValue*, unsigned long, unsigned long, swift::TargetMetadata<swift::InProcess> const*)|
||19|60000:19|libswiftCore.dylib|2.00 ms	 0,1%|0 s|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||20|60000:20|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||21|60000:21|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||22|60000:22|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_DictionaryStorage.__deallocating_deinit|
||23|60000:23|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_DictionaryStorage.deinit|
||24|60000:24|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_cvw_destroyImpl(swift::OpaqueValue*, swift::TargetMetadata<swift::InProcess> const*)|
||25|60000:25|libswiftCore.dylib|2.00 ms	 0,1%|0 s|void multiPayloadEnumFN<&handleRefCountsDestroy(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)>(swift::TargetMetadata<swift::InProcess> const*, swift::LayoutStringReader1&, unsigned long&, unsigned char*)|
||26|60000:26|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||13|61720:13|Foundation|10.00 ms	 0,3%|0 s|Data.init(contentsOf:options:)|
||14|61720:14|Foundation|10.00 ms	 0,3%|0 s|specialized readDataFromFile<A>(path:reportProgress:maxLength:options:)|
||15|61720:15|libsystem_kernel.dylib|5.00 ms	 0,1%|5.00 ms|read [disassembly]|
||15|62280:15|Foundation|4.00 ms	 0,1%|0 s|specialized readBytesFromFile<A>(path:reportProgress:maxLength:options:attributesToRead:attributes:)|
||16|62280:16|Foundation|4.00 ms	 0,1%|0 s|protocol witness for _URLProtocol.withUnsafeFileSystemRepresentation<A>(_:) in conformance _BridgedURL|
||17|62280:17|Foundation|4.00 ms	 0,1%|0 s|_BridgedURL.withUnsafeFileSystemRepresentation<A>(_:)|
||18|62280:18|Foundation|4.00 ms	 0,1%|0 s|closure #1 in readBytesFromFile<A>(path:reportProgress:maxLength:options:attributesToRead:attributes:)|
||19|62280:19|libswiftDarwin.dylib|4.00 ms	 0,1%|0 s|_fcntl_overlay_open|
||20|62280:20|libsystem_kernel.dylib|4.00 ms	 0,1%|4.00 ms|__open [disassembly]|
||13|60800:13|Foundation|2.00 ms	 0,1%|0 s|-[NSUserDefaults(NSUserDefaults) setObject:forKey:]|
||14|60800:14|CoreFoundation|2.00 ms	 0,1%|0 s|_CFPreferencesSetAppValueWithContainerAndConfiguration|
||15|60800:15|CoreFoundation|2.00 ms	 0,1%|0 s|-[_CFXPreferences setValue:forKey:appIdentifier:container:configurationURL:]|
||16|60800:16|CoreFoundation|2.00 ms	 0,1%|0 s|-[_CFXPreferences withSearchListForIdentifier:container:cloudConfigurationURL:perform:]|
||17|60800:17|CoreFoundation|2.00 ms	 0,1%|0 s|normalizeQuintuplet|
||18|60800:18|CoreFoundation|2.00 ms	 0,1%|0 s|__108-[_CFXPreferences(SearchListAdditions) withSearchListForIdentifier:container:cloudConfigurationURL:perform:]_block_invoke|
||19|60800:19|CoreFoundation|2.00 ms	 0,1%|0 s|__76-[_CFXPreferences setValue:forKey:appIdentifier:container:configurationURL:]_block_invoke|
||20|60800:20|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSource setValue:forKey:from:]|
||21|60800:21|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSource setValues:forKeys:count:copyValues:removeValuesForKeys:count:from:]|
||22|60800:22|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_setPrecopiedValues:forKeys:count:from:]|
||13|61640:13|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||14|61640:14|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||15|61640:15|Foundation|2.00 ms	 0,1%|0 s|__DataStorage.__deallocating_deinit|
||10|124920:10|HitchyCart|11.00 ms	 0,3%|0 s|ScenarioRunner.runAll() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:83)|
||11|124920:11|HitchyCart|11.00 ms	 0,3%|0 s|CartStore.tick.modify [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/@__swiftmacro_10HitchyCart0B5StoreC4tick18ObservationTrackedfMa_.swift:21)|
||12|124920:12|libswiftObservation.dylib|10.00 ms	 0,3%|0 s|specialized ObservationRegistrar.willSet<A, B>(_:keyPath:)|
||13|124920:13|libswiftObservation.dylib|10.00 ms	 0,3%|0 s|specialized ObservationRegistrar.Context.willSet<A, B>(_:keyPath:)|
||14|124920:14|libswiftObservation.dylib|9.00 ms	 0,3%|0 s|partial apply for thunk for @escaping @callee_guaranteed @Sendable (@guaranteed AnyKeyPath) -> ()|
||15|124920:15|libswiftObservation.dylib|9.00 ms	 0,3%|0 s|partial apply for closure #2 in closure #1 in static ObservationTracking._installTracking(options:_:willSet:didSet:deinit:)|
||16|124920:16|SwiftUICore|9.00 ms	 0,3%|0 s|closure #2 in ObservationCenter.invalidate(_:with:onChangeIn:)|
||17|124920:17|SwiftUICore|7.00 ms	 0,2%|0 s|specialized GraphHost.asyncTransaction<A>(_:id:mutation:style:mayDeferUpdate:)|
||18|124920:18|SwiftUI|6.00 ms	 0,2%|0 s|_UIHostingView.beginTransaction()|
||19|124920:19|SwiftUICore|5.00 ms	 0,1%|0 s|onMainThread(do:)|
||20|124920:20|SwiftUI|4.00 ms	 0,1%|0 s|closure #1 in _UIHostingView.beginTransaction()|
||21|124920:21|UIKitCore|3.00 ms	 0,1%|0 s|0x1c4fab704 (UIKitCore +0x14b47bb) <DCD2FE69-E811-31F4-A724-F7F1A047154C>|
||17|97280:17|AttributeGraph|2.00 ms	 0,1%|0 s|AGGraphRetainWeakContext|
||18|97280:18|AttributeGraph|2.00 ms	 0,1%|0 s|AG::data::table::with_zone(AG::data::ptr<AG::data::page>, unsigned int, void const*, void (*)(AG::data::zone&, void const*)) const|
||19|97280:19|AttributeGraph|2.00 ms	 0,1%|0 s|void AG::data::table::with_zone<void, AGGraphRetainWeakContext::$_0>(AG::data::ptr<void>, unsigned int, AGGraphRetainWeakContext::$_0 const&) const::'lambda'(AG::data::zone&, void const*)::__invoke(AG::data::zone&, void const*)|
||2|47520:2||248.00 ms	 7,0%|0 s|HitchyCart (0xf45af)|
||3|47520:3|libsystem_pthread.dylib|247.00 ms	 7,0%|0 s|start_wqthread [disassembly]|
||4|47520:4|libsystem_pthread.dylib|247.00 ms	 7,0%|0 s|_pthread_wqthread [disassembly]|
||5|47520:5|libdispatch.dylib|242.00 ms	 6,8%|0 s|_dispatch_worker_thread2|
||6|47520:6|libdispatch.dylib|242.00 ms	 6,8%|0 s|_dispatch_root_queue_drain|
||7|47520:7|libdispatch.dylib|241.00 ms	 6,8%|0 s|<deduplicated_symbol>|
||8|47520:8|libdispatch.dylib|241.00 ms	 6,8%|0 s|_dispatch_client_callout|
||9|47520:9|AttributeGraph|241.00 ms	 6,8%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::drain_queue(void*)|
||10|47520:10|AttributeGraph|240.00 ms	 6,8%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||11|135680:11|AttributeGraph|166.00 ms	 4,7%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||12|136960:12|AttributeGraph|163.00 ms	 4,6%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||13|136960:13|AttributeGraph|163.00 ms	 4,6%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||14|28080:14|AttributeGraph|161.00 ms	 4,6%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||15|27920:15|AttributeGraph|159.00 ms	 4,5%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||16|27920:16|AttributeGraph|159.00 ms	 4,5%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||17|137760:17|AttributeGraph|115.00 ms	 3,3%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||18|59080:18|AttributeGraph|111.00 ms	 3,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||19|59080:19|AttributeGraph|110.00 ms	 3,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||20|59080:20|AttributeGraph|110.00 ms	 3,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||21|59080:21|AttributeGraph|110.00 ms	 3,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||22|59080:22|AttributeGraph|110.00 ms	 3,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||23|138880:23|AttributeGraph|86.00 ms	 2,4%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||24|138880:24|AttributeGraph|86.00 ms	 2,4%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||25|135960:25|AttributeGraph|84.00 ms	 2,4%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||26|135960:26|AttributeGraph|84.00 ms	 2,4%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||27|135960:27|AttributeGraph|84.00 ms	 2,4%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||28|135960:28|AttributeGraph|84.00 ms	 2,4%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||29|135960:29|AttributeGraph|65.00 ms	 1,8%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||30|140960:30|AttributeGraph|63.00 ms	 1,8%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||31|140960:31|AttributeGraph|63.00 ms	 1,8%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||32|140960:32|AttributeGraph|63.00 ms	 1,8%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||33|140960:33|AttributeGraph|63.00 ms	 1,8%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||34|140960:34|AttributeGraph|63.00 ms	 1,8%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||35|134960:35|AttributeGraph|56.00 ms	 1,6%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||36|134960:36|AttributeGraph|56.00 ms	 1,6%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||37|134960:37|AttributeGraph|55.00 ms	 1,6%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||38|134960:38|AttributeGraph|55.00 ms	 1,6%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||39|134960:39|AttributeGraph|55.00 ms	 1,6%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||40|134960:40|AttributeGraph|55.00 ms	 1,6%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||41|136560:41|AttributeGraph|51.00 ms	 1,4%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||42|136560:42|AttributeGraph|51.00 ms	 1,4%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||43|136560:43|AttributeGraph|51.00 ms	 1,4%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||44|136560:44|AttributeGraph|51.00 ms	 1,4%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||45|136560:45|AttributeGraph|51.00 ms	 1,4%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||46|136560:46|AttributeGraph|51.00 ms	 1,4%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||47|123640:47|AttributeGraph|47.00 ms	 1,3%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||48|123640:48|AttributeGraph|40.00 ms	 1,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||49|123640:49|AttributeGraph|40.00 ms	 1,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||50|123640:50|AttributeGraph|40.00 ms	 1,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||51|123640:51|AttributeGraph|40.00 ms	 1,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||52|123640:52|AttributeGraph|40.00 ms	 1,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||53|137120:53|AttributeGraph|35.00 ms	 1,0%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||54|137120:54|AttributeGraph|34.00 ms	 1,0%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||55|137120:55|AttributeGraph|34.00 ms	 1,0%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||56|137120:56|AttributeGraph|34.00 ms	 1,0%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||57|137120:57|AttributeGraph|34.00 ms	 1,0%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||58|137120:58|AttributeGraph|34.00 ms	 1,0%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||59|132560:59|AttributeGraph|31.00 ms	 0,9%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||60|75640:60|AttributeGraph|29.00 ms	 0,8%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||61|75640:61|AttributeGraph|29.00 ms	 0,8%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||62|75640:62|AttributeGraph|29.00 ms	 0,8%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||63|75640:63|AttributeGraph|29.00 ms	 0,8%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||64|75640:64|AttributeGraph|29.00 ms	 0,8%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||65|137240:65|AttributeGraph|27.00 ms	 0,8%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||66|136360:66|AttributeGraph|25.00 ms	 0,7%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||67|136360:67|AttributeGraph|25.00 ms	 0,7%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||68|136360:68|AttributeGraph|25.00 ms	 0,7%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||69|136360:69|AttributeGraph|25.00 ms	 0,7%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||70|136360:70|AttributeGraph|25.00 ms	 0,7%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||71|136360:71|AttributeGraph|24.00 ms	 0,7%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||72|83120:72|AttributeGraph|19.00 ms	 0,5%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||73|83120:73|AttributeGraph|19.00 ms	 0,5%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||74|83120:74|AttributeGraph|19.00 ms	 0,5%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||75|83120:75|AttributeGraph|19.00 ms	 0,5%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||76|88520:76|AttributeGraph|16.00 ms	 0,5%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||77|88520:77|AttributeGraph|16.00 ms	 0,5%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||78|88520:78|AttributeGraph|16.00 ms	 0,5%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||79|88520:79|AttributeGraph|16.00 ms	 0,5%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||80|88520:80|AttributeGraph|16.00 ms	 0,5%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||81|88520:81|AttributeGraph|16.00 ms	 0,5%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||82|88520:82|AttributeGraph|16.00 ms	 0,5%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||83|88520:83|AttributeGraph|16.00 ms	 0,5%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||84|88520:84|AttributeGraph|16.00 ms	 0,5%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||85|88520:85|AttributeGraph|16.00 ms	 0,5%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||86|88520:86|AttributeGraph|16.00 ms	 0,5%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||87|88520:87|AttributeGraph|16.00 ms	 0,5%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||88|88520:88|AttributeGraph|16.00 ms	 0,5%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||89|88520:89|AttributeGraph|16.00 ms	 0,5%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||90|88520:90|AttributeGraph|16.00 ms	 0,5%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||91|88520:91|AttributeGraph|16.00 ms	 0,5%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||92|88520:92|AttributeGraph|16.00 ms	 0,5%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||93|88520:93|AttributeGraph|16.00 ms	 0,5%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||94|88800:94|AttributeGraph|14.00 ms	 0,4%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||95|88800:95|AttributeGraph|14.00 ms	 0,4%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||96|88800:96|AttributeGraph|14.00 ms	 0,4%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||97|88800:97|AttributeGraph|14.00 ms	 0,4%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||98|88800:98|AttributeGraph|14.00 ms	 0,4%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||99|88800:99|AttributeGraph|14.00 ms	 0,4%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||100|94240:100|AttributeGraph|10.00 ms	 0,3%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||101|94240:101|AttributeGraph|10.00 ms	 0,3%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||102|94240:102|AttributeGraph|10.00 ms	 0,3%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||103|94240:103|AttributeGraph|10.00 ms	 0,3%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||104|94240:104|AttributeGraph|10.00 ms	 0,3%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||105|94240:105|AttributeGraph|10.00 ms	 0,3%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||106|94240:106|AttributeGraph|9.00 ms	 0,3%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||107|94240:107|AttributeGraph|9.00 ms	 0,3%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||108|94240:108|AttributeGraph|9.00 ms	 0,3%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||109|94240:109|AttributeGraph|9.00 ms	 0,3%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||110|94240:110|AttributeGraph|9.00 ms	 0,3%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||111|94240:111|AttributeGraph|9.00 ms	 0,3%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||112|93440:112|AttributeGraph|6.00 ms	 0,2%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||113|93440:113|libswiftCore.dylib|6.00 ms	 0,2%|0 s|swift_conformsToProtocol|
||114|93440:114|libswiftCore.dylib|6.00 ms	 0,2%|5.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||112|94240:112|AttributeGraph|3.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||113|94240:113|AttributeGraph|3.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||114|94240:114|AttributeGraph|3.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||115|94240:115|AttributeGraph|3.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||116|94240:116|AttributeGraph|3.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||117|94240:117|AttributeGraph|3.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||118|94240:118|AttributeGraph|3.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||119|94240:119|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||120|94240:120|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||100|88800:100|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||101|88800:101|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||102|88800:102|libswiftCore.dylib|4.00 ms	 0,1%|4.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||94|88520:94|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||95|88520:95|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||96|88520:96|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||76|83120:76|AttributeGraph|3.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||77|83120:77|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||78|83120:78|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||79|83120:79|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||80|83120:80|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||81|83120:81|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||82|83120:82|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||83|83120:83|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||84|83120:84|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||85|83120:85|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||86|83120:86|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||87|83120:87|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||88|83120:88|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||89|83120:89|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||90|83120:90|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||91|83120:91|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||92|83120:92|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||93|83120:93|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||72|136360:72|AttributeGraph|5.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||73|136360:73|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||74|136360:74|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||75|136360:75|AttributeGraph|5.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||76|136360:76|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||77|136360:77|AttributeGraph|4.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||78|136360:78|AttributeGraph|4.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||79|136360:79|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||80|136360:80|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||81|136360:81|AttributeGraph|4.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||82|136360:82|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||83|136360:83|AttributeGraph|4.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||84|136360:84|AttributeGraph|4.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||85|136360:85|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||86|136360:86|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||87|136360:87|AttributeGraph|4.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||88|136360:88|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||89|136320:89|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||90|136320:90|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||91|136320:91|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||89|136360:89|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||90|136360:90|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||91|136360:91|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||92|136360:92|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||93|136360:93|AttributeGraph|2.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||94|136360:94|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||66|137240:66|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||67|137240:67|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||68|137240:68|AttributeGraph|2.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||69|137240:69|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||70|137240:70|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||71|137240:71|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||72|137240:72|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||73|137240:73|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||74|137240:74|AttributeGraph|2.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||75|137240:75|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||65|75640:65|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||66|75640:66|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||67|75640:67|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||60|132560:60|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_case(AG::swift::metadata const*, AG::swift::field_record const&, unsigned int)|
||61|132560:61|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||62|132560:62|AttributeGraph|2.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||63|132560:63|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||64|132560:64|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||65|132560:65|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||59|137120:59|AttributeGraph|3.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||60|137120:60|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||61|137120:61|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||62|136440:62|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||63|136440:63|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||64|136440:64|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||65|136440:65|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||66|136440:66|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||67|136440:67|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||68|136440:68|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||69|136440:69|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||70|136440:70|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||71|136440:71|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||72|136440:72|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||73|136440:73|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||74|136440:74|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||75|136440:75|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||76|136440:76|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||77|136440:77|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||78|136440:78|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||79|136440:79|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||80|136440:80|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||81|136440:81|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||82|136440:82|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||83|136440:83|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||84|136440:84|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||85|136440:85|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||86|136440:86|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||87|136440:87|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||88|136440:88|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||89|136440:89|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||90|136440:90|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||91|136440:91|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||53|123640:53|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||54|123640:54|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||55|123640:55|libswiftCore.dylib|4.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||56|135200:56|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||57|135200:57|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||58|135200:58|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||59|135200:59|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||60|135200:60|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||48|63320:48|AttributeGraph|7.00 ms	 0,2%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||49|63320:49|AttributeGraph|7.00 ms	 0,2%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||50|63320:50|AttributeGraph|7.00 ms	 0,2%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||51|63320:51|AttributeGraph|7.00 ms	 0,2%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||52|63400:52|AttributeGraph|5.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||53|63400:53|AttributeGraph|5.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||54|63400:54|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||55|63400:55|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||56|63400:56|AttributeGraph|5.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||57|63400:57|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||58|63400:58|AttributeGraph|5.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||59|63400:59|AttributeGraph|5.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||60|63400:60|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||61|63400:61|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||62|63400:62|AttributeGraph|5.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||63|63400:63|AttributeGraph|5.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||64|63400:64|AttributeGraph|4.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||65|63400:65|AttributeGraph|4.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||66|63400:66|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||67|63400:67|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||68|63400:68|AttributeGraph|4.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||69|63400:69|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||70|63400:70|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||71|63400:71|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||72|63400:72|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||70|63520:70|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||71|63520:71|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||72|63520:72|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||73|63520:73|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||74|63520:74|AttributeGraph|2.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||75|63520:75|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||76|63520:76|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||77|63520:77|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||78|63520:78|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||52|63320:52|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||53|63320:53|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||54|63320:54|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||55|63320:55|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||56|63320:56|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||57|63320:57|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||58|63320:58|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||59|63320:59|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||60|63320:60|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||61|63320:61|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||62|63320:62|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||63|63320:63|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||64|63320:64|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||65|63320:65|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||66|63320:66|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||67|63320:67|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||68|63320:68|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||69|63320:69|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||47|136560:47|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||48|136560:48|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||49|136560:49|libswiftCore.dylib|4.00 ms	 0,1%|4.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||41|134960:41|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||42|134960:42|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||43|134960:43|libswiftCore.dylib|4.00 ms	 0,1%|4.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||35|140960:35|AttributeGraph|7.00 ms	 0,2%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||36|140960:36|libswiftCore.dylib|7.00 ms	 0,2%|0 s|swift_conformsToProtocol|
||37|140960:37|libswiftCore.dylib|7.00 ms	 0,2%|5.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||38|136640:38|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||39|136640:39|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||40|136640:40|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||41|136640:41|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||42|136640:42|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||30|135960:30|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||31|135960:31|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||32|135960:32|AttributeGraph|2.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||33|135960:33|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||34|135960:34|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||35|135960:35|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||36|135960:36|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||37|135960:37|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||38|135960:38|AttributeGraph|2.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||39|135960:39|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||29|27800:29|AttributeGraph|19.00 ms	 0,5%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||30|27800:30|libswiftCore.dylib|19.00 ms	 0,5%|0 s|swift_conformsToProtocol|
||31|27800:31|libswiftCore.dylib|19.00 ms	 0,5%|13.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||32|138120:32|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||33|138120:33|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||34|138120:34|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||35|138120:35|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||36|138120:36|libswiftCore.dylib|3.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||25|138880:25|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata::mangled_type_name_ref(char const*, bool, AG::swift::metadata::ref_kind*) const|
||26|138880:26|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_getTypeByMangledNameInContextImpl(char const*, unsigned long, swift::TargetContextDescriptor<swift::InProcess> const*, void const* const*)|
||27|138880:27|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_getTypeByMangledName|
||28|138880:28|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_getTypeByMangledNameImpl(swift::MetadataRequest, __swift::__runtime::llvm::StringRef, void const* const*, std::__1::function<void const* (unsigned int, unsigned int)>, std::__1::function<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>)|
||23|59080:23|AttributeGraph|24.00 ms	 0,7%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||24|59080:24|libswiftCore.dylib|23.00 ms	 0,7%|0 s|swift_conformsToProtocol|
||25|140880:25|libswiftCore.dylib|21.00 ms	 0,6%|16.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||26|52480:26|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||27|52480:27|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||28|52480:28|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||29|52480:29|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||30|52480:30|libswiftCore.dylib|4.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||25|59080:25|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|getSuperclassForMaybeIncompleteMetadata(swift::TargetMetadata<swift::InProcess> const*, std::__1::optional<swift::MetadataState>, bool)|
||18|137760:18|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_case(AG::swift::metadata const*, AG::swift::field_record const&, unsigned int)|
||19|137760:19|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||20|137760:20|AttributeGraph|4.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||21|137760:21|AttributeGraph|4.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||22|137760:22|AttributeGraph|3.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||23|137760:23|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||24|137760:24|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||25|71840:25|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||26|71840:26|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||27|71840:27|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||28|71840:28|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||29|71840:29|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||30|71840:30|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||31|71840:31|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||32|71840:32|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||33|71840:33|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||34|71840:34|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||17|27920:17|AttributeGraph|44.00 ms	 1,2%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||18|17240:18|libswiftCore.dylib|37.00 ms	 1,0%|0 s|swift_conformsToProtocol|
||19|17240:19|libswiftCore.dylib|37.00 ms	 1,0%|24.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||20|139080:20|libswiftCore.dylib|11.00 ms	 0,3%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||21|139080:21|libswiftCore.dylib|11.00 ms	 0,3%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||22|139080:22|libswiftCore.dylib|11.00 ms	 0,3%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||23|139080:23|libswiftCore.dylib|11.00 ms	 0,3%|0 s|swift_conformsToProtocolWithExecutionContext|
||24|139080:24|libswiftCore.dylib|10.00 ms	 0,3%|4.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||25|75560:25|libswiftCore.dylib|4.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||26|75560:26|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||27|75560:27|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||28|75560:28|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||29|75560:29|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||30|75560:30|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||31|75560:31|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||32|75560:32|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||33|75560:33|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||34|75560:34|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||35|75560:35|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||36|75560:36|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||37|75560:37|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||38|75560:38|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||39|75560:39|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||40|75560:40|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||41|75560:41|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||42|75560:42|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||43|75560:43|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||44|75560:44|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||45|75560:45|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||46|75560:46|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||47|75560:47|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||48|75560:48|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||49|75560:49|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||18|27920:18|AttributeGraph|7.00 ms	 0,2%|0 s|AG::swift::metadata::equatable() const|
||19|27920:19|libswiftCore.dylib|7.00 ms	 0,2%|0 s|swift_conformsToProtocol|
||20|27920:20|libswiftCore.dylib|7.00 ms	 0,2%|6.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||15|28080:15|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||16|28080:16|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||14|136960:14|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata::visit(AG::swift::metadata_visitor&) const|
||15|136960:15|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata_visitor::visit_field(AG::swift::metadata const*, AG::swift::field_record const&, unsigned long, unsigned long)|
||16|136960:16|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_element(AG::swift::metadata const*, AG::swift::metadata::ref_kind, unsigned long, unsigned long)|
||17|136960:17|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||18|136960:18|AttributeGraph|2.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||19|136960:19|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::make_layout(AG::swift::metadata const*, AGComparisonMode, AG::LayoutDescriptor::HeapMode)|
||12|135680:12|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::visit_case(AG::swift::metadata const*, AG::swift::field_record const&, unsigned int)|
||13|135680:13|AttributeGraph|2.00 ms	 0,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||14|135680:14|AttributeGraph|2.00 ms	 0,1%|0 s|AG::(anonymous namespace)::TypeDescriptorCache::fetch(AG::swift::metadata const*, unsigned int, AG::LayoutDescriptor::HeapMode, int)|
||11|47520:11|AttributeGraph|73.00 ms	 2,1%|0 s|AG::LayoutDescriptor::Builder::should_visit_fields(AG::swift::metadata const*, bool)|
||12|139880:12|libswiftCore.dylib|71.00 ms	 2,0%|0 s|swift_conformsToProtocol|
||13|27600:13|libswiftCore.dylib|66.00 ms	 1,9%|30.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||14|139720:14|libswiftCore.dylib|34.00 ms	 1,0%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||15|139720:15|libswiftCore.dylib|34.00 ms	 1,0%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||16|139720:16|libswiftCore.dylib|34.00 ms	 1,0%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||17|139720:17|libswiftCore.dylib|34.00 ms	 1,0%|0 s|swift_conformsToProtocolWithExecutionContext|
||18|139720:18|libswiftCore.dylib|34.00 ms	 1,0%|26.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||19|137400:19|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::TargetProtocolConformanceDescriptor<swift::InProcess>::getWitnessTable(swift::TargetMetadata<swift::InProcess> const*, swift::ConformanceExecutionContext&) const|
||20|137400:20|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_checkGenericRequirements(__swift::__runtime::llvm::ArrayRef<swift::GenericParamDescriptor>, __swift::__runtime::llvm::ArrayRef<swift::TargetGenericRequirementDescriptor<swift::InProcess>>, __swift::__runtime::llvm::SmallVectorImpl<void const*>&, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<void const* (unsigned int, unsigned int)>, __swift::__runtime::llvm::function_ref<swift::TargetWitnessTable<swift::InProcess> const* (swift::TargetMetadata<swift::InProcess> const*, unsigned int)>, swift::ConformanceExecutionContext*)|
||21|137400:21|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift::_conformsToProtocol(swift::OpaqueValue const*, swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptorRef<swift::InProcess>, swift::TargetWitnessTable<swift::InProcess> const**, swift::ConformanceExecutionContext*)|
||22|137400:22|libswiftCore.dylib|3.00 ms	 0,1%|0 s|swift_conformsToProtocolWithExecutionContext|
||23|137400:23|libswiftCore.dylib|3.00 ms	 0,1%|1.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||19|27560:19|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|getContextDescriptor(swift::TargetMetadata<swift::InProcess> const*)|
||19|139000:19|libswiftCore.dylib|2.00 ms	 0,1%|1.00 ms|getSuperclassForMaybeIncompleteMetadata(swift::TargetMetadata<swift::InProcess> const*, std::__1::optional<swift::MetadataState>, bool)|
||13|139200:13|libswiftCore.dylib|3.00 ms	 0,1%|3.00 ms|swift::equalContexts(swift::TargetContextDescriptor<swift::InProcess> const*, swift::TargetContextDescriptor<swift::InProcess> const*)|
||13|139880:13|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|getSuperclassForMaybeIncompleteMetadata(swift::TargetMetadata<swift::InProcess> const*, std::__1::optional<swift::MetadataState>, bool)|
||12|47520:12|AttributeGraph|2.00 ms	 0,1%|0 s|AG::swift::metadata::equatable() const|
||13|47520:13|libswiftCore.dylib|2.00 ms	 0,1%|0 s|swift_conformsToProtocol|
||14|47520:14|libswiftCore.dylib|2.00 ms	 0,1%|2.00 ms|swift_conformsToProtocolMaybeInstantiateSuperclasses(swift::TargetMetadata<swift::InProcess> const*, swift::TargetProtocolDescriptor<swift::InProcess> const*, bool)|
||5|141160:5|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_workloop_worker_thread|
||6|141160:6|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_root_queue_drain_deferred_wlh|
||7|141160:7|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_lane_invoke|
||8|141160:8|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_lane_serial_drain|
||9|141160:9|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_client_callout|
||10|141160:10|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||11|141160:11|CoreFoundation|4.00 ms	 0,1%|0 s|__65-[_CFXPreferences _setupNewDaemonConnection:invalidationHandler:]_block_invoke_2|
||12|141160:12|CoreFoundation|3.00 ms	 0,1%|0 s|-[_CFXPreferences updateSearchListsForIdentifier:]|
||13|141160:13|CoreFoundation|3.00 ms	 0,1%|0 s|-[__NSFrozenDictionaryM __apply:context:]|
||14|141160:14|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource handleChangeNotificationForDomainIdentifier:isRemote:]|
||15|141160:15|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource generationCount]|
||16|141160:16|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource generationCount].cold.1|
||17|141160:17|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_getDictionary:]|
||18|141160:18|CoreFoundation|2.00 ms	 0,1%|0 s|-[CFPrefsSearchListSource alreadylocked_generationCountFromListOfSources:count:]|
||2|120840:2||99.00 ms	 2,8%|0 s|HitchyCart (0xf45aa)|
||3|125920:3|libswift_Concurrency.dylib|73.00 ms	 2,1%|0 s|completeTaskWithClosure(swift::AsyncContext*, swift::SwiftError*)|
||4|129280:4|SwiftUI|71.00 ms	 2,0%|0 s|<deduplicated_symbol>|
||5|129280:5|SwiftUI|71.00 ms	 2,0%|0 s|specialized thunk for @escaping @isolated(any) @callee_guaranteed @async () -> (@out A)|
||6|129280:6|SwiftUI|71.00 ms	 2,0%|0 s|<deduplicated_symbol>|
||7|129280:7|SwiftUI|71.00 ms	 2,0%|0 s|<deduplicated_symbol>|
||8|129280:8|HitchyCart|71.00 ms	 2,0%|0 s|0x100ac582d (HitchyCart +0x982d) <29DA8A62-F47A-32CF-8246-85578376DB0F>|
||9|129280:9|HitchyCart|71.00 ms	 2,0%|0 s|closure #1 in closure #1 in HitchyCartApp.body.getter (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:18)|
||10|129280:10|HitchyCart|68.00 ms	 1,9%|0 s|ScenarioRunner.runAll() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:90)|
||11|131320:11|HitchyCart|46.00 ms	 1,3%|0 s|specialized static ConcurrencyScenarios.run() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:199)|
||12|131320:12|HitchyCart|45.00 ms	 1,3%|0 s|specialized static Task<>.detached(name:priority:operation:) [inlined] (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/<stdin>:0)|
||13|131320:13|libswift_Concurrency.dylib|45.00 ms	 1,3%|0 s|swift_task_create_commonImpl(unsigned long, swift::TaskOptionRecord*, swift::TargetMetadata<swift::InProcess> const*, void (swift::AsyncContext* swift_async_context) swiftasynccall*, void*, unsigned long)|
||14|130040:14|libswift_Concurrency.dylib|32.00 ms	 0,9%|0 s|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||15|130400:15|libswift_Concurrency.dylib|12.00 ms	 0,3%|0 s|swift::concurrency::trace::task_flags_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool)|
||16|130400:16|libsystem_trace.dylib|12.00 ms	 0,3%|0 s|_os_signpost_emit_with_name_impl|
||17|130400:17|libsystem_trace.dylib|12.00 ms	 0,3%|0 s|__os_signpost_emit_impl|
||18|130400:18|libsystem_trace.dylib|12.00 ms	 0,3%|0 s|_os_log_impl_flatten_and_send|
||19|130400:19|libsystem_trace.dylib|11.00 ms	 0,3%|0 s|os_log_backtrace_create_from_return_address|
||20|130400:20|libsystem_trace.dylib|11.00 ms	 0,3%|0 s|os_log_backtrace_create_from_pcs|
||21|130400:21|libsystem_c.dylib|11.00 ms	 0,3%|0 s|backtrace_image_offsets|
||22|130400:22|dyld_sim|10.00 ms	 0,3%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||23|130480:23|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||24|130480:24|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||25|130480:25|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||26|130480:26|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||27|130480:27|dyld_sim|3.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||28|130480:28|dyld_sim|3.00 ms	 0,1%|3.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||25|129720:25|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__ulock_wait2 [disassembly]|
||23|130400:23|dyld_sim|4.00 ms	 0,1%|0 s|bzero [disassembly]|
||24|130400:24|dyld_sim|4.00 ms	 0,1%|4.00 ms|_platform_memmove [disassembly]|
||15|129560:15|libswift_Concurrency.dylib|11.00 ms	 0,3%|0 s|swift_task_enqueueGlobal|
||16|129560:16|libswift_Concurrency.dylib|11.00 ms	 0,3%|0 s|swift::concurrency::trace::job_enqueue_global(swift::Job*)|
||17|129560:17|libsystem_trace.dylib|11.00 ms	 0,3%|0 s|_os_signpost_emit_with_name_impl|
||18|129560:18|libsystem_trace.dylib|11.00 ms	 0,3%|0 s|__os_signpost_emit_impl|
||19|129560:19|libsystem_trace.dylib|11.00 ms	 0,3%|0 s|_os_log_impl_flatten_and_send|
||20|130760:20|libsystem_trace.dylib|9.00 ms	 0,3%|0 s|os_log_backtrace_create_from_return_address|
||21|130760:21|libsystem_trace.dylib|9.00 ms	 0,3%|0 s|os_log_backtrace_create_from_pcs|
||22|130760:22|libsystem_c.dylib|9.00 ms	 0,3%|0 s|backtrace_image_offsets|
||23|130760:23|dyld_sim|9.00 ms	 0,3%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||24|130760:24|dyld_sim|8.00 ms	 0,2%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||25|130760:25|dyld_sim|7.00 ms	 0,2%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||26|130760:26|dyld_sim|5.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||27|130760:27|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||28|130760:28|dyld_sim|4.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||29|130760:29|dyld_sim|4.00 ms	 0,1%|2.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||20|129560:20|libdispatch.dylib|2.00 ms	 0,1%|0 s|voucher_activity_trace_v_2|
||21|129560:21|libdispatch.dylib|2.00 ms	 0,1%|0 s|firehose_buffer_ring_enqueue|
||22|129560:22|libdispatch.dylib|2.00 ms	 0,1%|0 s|firehose_send_push_async|
||23|129560:23|libsystem_kernel.dylib|2.00 ms	 0,1%|0 s|mach_msg_destroy [disassembly]|
||24|129560:24|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|_kernelrpc_mach_port_deallocate_trap [disassembly]|
||15|130040:15|libswift_Concurrency.dylib|9.00 ms	 0,3%|0 s|swift::addStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<bool (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||16|130040:16|libswift_Concurrency.dylib|9.00 ms	 0,3%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||17|130040:17|libsystem_trace.dylib|9.00 ms	 0,3%|0 s|_os_signpost_emit_with_name_impl|
||18|130040:18|libsystem_trace.dylib|9.00 ms	 0,3%|0 s|__os_signpost_emit_impl|
||19|130040:19|libsystem_trace.dylib|8.00 ms	 0,2%|0 s|_os_log_impl_flatten_and_send|
||20|130040:20|libsystem_trace.dylib|7.00 ms	 0,2%|0 s|os_log_backtrace_create_from_return_address|
||21|130040:21|libsystem_trace.dylib|6.00 ms	 0,2%|0 s|os_log_backtrace_create_from_pcs|
||22|130040:22|libsystem_c.dylib|6.00 ms	 0,2%|0 s|backtrace_image_offsets|
||23|130040:23|dyld_sim|6.00 ms	 0,2%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||24|130040:24|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||25|130040:25|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||26|130040:26|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||27|130040:27|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||14|131320:14|libswift_Concurrency.dylib|13.00 ms	 0,4%|0 s|swift::concurrency::trace::task_create(swift::AsyncTask*, swift::AsyncTask*, swift::TaskGroup*, swift::AsyncLet*, unsigned char, bool, bool, bool, bool, bool, bool, char const*)|
||15|131320:15|libsystem_trace.dylib|13.00 ms	 0,4%|0 s|_os_signpost_emit_with_name_impl|
||16|131320:16|libsystem_trace.dylib|13.00 ms	 0,4%|0 s|__os_signpost_emit_impl|
||17|131320:17|libsystem_trace.dylib|13.00 ms	 0,4%|0 s|_os_log_impl_flatten_and_send|
||18|130560:18|libsystem_trace.dylib|8.00 ms	 0,2%|0 s|os_log_backtrace_create_from_return_address|
||19|130560:19|libsystem_trace.dylib|8.00 ms	 0,2%|0 s|os_log_backtrace_create_from_pcs|
||20|130560:20|libsystem_c.dylib|8.00 ms	 0,2%|0 s|backtrace_image_offsets|
||21|130560:21|dyld_sim|8.00 ms	 0,2%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||22|130560:22|dyld_sim|8.00 ms	 0,2%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||23|130560:23|dyld_sim|7.00 ms	 0,2%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||24|130560:24|dyld_sim|7.00 ms	 0,2%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||25|130560:25|dyld_sim|7.00 ms	 0,2%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||26|130560:26|dyld_sim|4.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||27|130680:27|dyld_sim|2.00 ms	 0,1%|2.00 ms|invocation function for block in mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||27|130560:27|dyld_sim|2.00 ms	 0,1%|1.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||26|130800:26|dyld_sim|3.00 ms	 0,1%|1.00 ms|mach_o::UnsafeHeader::preferredLoadAddress() const [disassembly]|
||27|131080:27|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||28|131080:28|dyld_sim|2.00 ms	 0,1%|2.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||18|131320:18|libdispatch.dylib|3.00 ms	 0,1%|0 s|voucher_activity_trace_v_2|
||19|131320:19|libdispatch.dylib|3.00 ms	 0,1%|0 s|firehose_buffer_tracepoint_reserve_slow|
||20|131320:20|libdispatch.dylib|2.00 ms	 0,1%|0 s|firehose_drain_notifications_once|
||21|131320:21|libsystem_kernel.dylib|2.00 ms	 0,1%|0 s|mach_msg [disassembly]|
||22|131320:22|libsystem_kernel.dylib|2.00 ms	 0,1%|0 s|mach_msg_overwrite [disassembly]|
||23|131320:23|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|mach_msg2_trap [disassembly]|
||18|130000:18|libsystem_trace.dylib|2.00 ms	 0,1%|2.00 ms|os_log_backtrace_serialize_to_blob|
||11|129280:11|HitchyCart|22.00 ms	 0,6%|0 s|specialized static ConcurrencyScenarios.run() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:191)|
||12|128120:12|libswift_Concurrency.dylib|19.00 ms	 0,5%|0 s|withTaskGroup<A, B>(of:returning:isolation:body:)|
||13|128120:13|HitchyCart|19.00 ms	 0,5%|0 s|<deduplicated_symbol>|
||14|128120:14|HitchyCart|19.00 ms	 0,5%|0 s|closure #1 in static ConcurrencyScenarios.run() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:193)|
||15|128120:15|libswift_Concurrency.dylib|19.00 ms	 0,5%|0 s|swift_task_create_commonImpl(unsigned long, swift::TaskOptionRecord*, swift::TargetMetadata<swift::InProcess> const*, void (swift::AsyncContext* swift_async_context) swiftasynccall*, void*, unsigned long)|
||16|129080:16|libswift_Concurrency.dylib|14.00 ms	 0,4%|0 s|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||17|129080:17|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::addStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<bool (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||18|129080:18|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||19|129080:19|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||20|129080:20|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||21|129080:21|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||22|129080:22|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||23|129080:23|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||24|129080:24|libsystem_c.dylib|5.00 ms	 0,1%|0 s|backtrace_image_offsets|
||25|129080:25|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||26|129080:26|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||27|129080:27|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||28|129080:28|libsystem_kernel.dylib|4.00 ms	 0,1%|4.00 ms|__ulock_wait2 [disassembly]|
||17|127080:17|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift_task_enqueueGlobal|
||18|127080:18|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::concurrency::trace::job_enqueue_global(swift::Job*)|
||19|127080:19|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||20|127080:20|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||21|127080:21|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||22|127080:22|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||23|127080:23|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||24|127080:24|libsystem_c.dylib|4.00 ms	 0,1%|0 s|backtrace_image_offsets|
||25|127080:25|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||26|127080:26|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||27|127080:27|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||28|127080:28|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||29|127080:29|dyld_sim|2.00 ms	 0,1%|1.00 ms|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||17|127680:17|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::concurrency::trace::task_flags_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool)|
||18|127680:18|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||19|127680:19|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||20|127680:20|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||21|127680:21|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||22|127680:22|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||23|127680:23|libsystem_c.dylib|4.00 ms	 0,1%|0 s|backtrace_image_offsets|
||24|127680:24|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||25|127680:25|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||26|127680:26|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||27|127680:27|libsystem_kernel.dylib|3.00 ms	 0,1%|3.00 ms|__ulock_wait2 [disassembly]|
||16|128120:16|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::concurrency::trace::task_create(swift::AsyncTask*, swift::AsyncTask*, swift::TaskGroup*, swift::AsyncLet*, unsigned char, bool, bool, bool, bool, bool, bool, char const*)|
||17|128120:17|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||18|128120:18|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||19|128120:19|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||20|128120:20|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||21|128120:21|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||22|128120:22|libsystem_c.dylib|5.00 ms	 0,1%|0 s|backtrace_image_offsets|
||23|128120:23|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||24|128120:24|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||25|128120:25|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||26|128120:26|libsystem_kernel.dylib|3.00 ms	 0,1%|3.00 ms|__ulock_wait2 [disassembly]|
||12|129280:12|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|withTaskGroup<A, B>(of:returning:isolation:body:)|
||13|129280:13|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|TaskGroup.awaitAllRemainingTasks()|
||14|129280:14|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift_taskGroup_wait_next_throwingImpl(swift::OpaqueValue*, swift::AsyncContext*, swift::TaskGroup*, void (swift::AsyncContext* swift_async_context, void* swift_context) swiftasynccall*, swift::AsyncContext*)|
||15|129280:15|libswiftCore.dylib|3.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||16|129280:16|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||17|129280:17|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|destroyTask(swift::HeapObject*)|
||18|129280:18|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::AsyncTask::~AsyncTask()|
||19|129280:19|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||20|129280:20|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||21|129280:21|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||22|129280:22|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||23|129280:23|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||24|129280:24|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||25|129280:25|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||26|129280:26|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||27|129280:27|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||28|129280:28|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||29|129280:29|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||10|117080:10|HitchyCart|3.00 ms	 0,1%|0 s|ScenarioRunner.runAll() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:53)|
||11|117080:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||12|117080:12|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||13|117080:13|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|specialized static Task<>._sleep<A>(until:tolerance:clock:)|
||14|117080:14|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||15|117080:15|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|specialized closure #1 in static Task<>._sleep<A>(until:tolerance:clock:)|
||16|117080:16|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|specialized closure #1 in closure #1 in static Task<>._sleep<A>(until:tolerance:clock:)|
||17|117080:17|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift_dispatchEnqueueWithDeadline|
||18|117080:18|libdispatch.dylib|2.00 ms	 0,1%|0 s|dispatch_after_f|
||19|117080:19|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_mgr_queue_push|
||20|117080:20|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_event_loop_poke|
||21|117080:21|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_kq_drain|
||22|117080:22|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|kevent_qos [disassembly]|
||4|125920:4|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||5|125920:5|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|specialized closure #1 in closure #1 in closure #1 in static Task<>._sleep<A>(until:tolerance:clock:)|
||6|125920:6|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift_continuation_throwingResumeImpl(swift::AsyncTask*)|
||7|125920:7|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||3|87800:3|libsystem_pthread.dylib|22.00 ms	 0,6%|0 s|start_wqthread [disassembly]|
||4|87800:4|libsystem_pthread.dylib|22.00 ms	 0,6%|0 s|_pthread_wqthread [disassembly]|
||5|87800:5|libdispatch.dylib|20.00 ms	 0,6%|0 s|_dispatch_worker_thread2|
||6|87800:6|libdispatch.dylib|20.00 ms	 0,6%|0 s|_dispatch_root_queue_drain|
||7|87800:7|libswift_Concurrency.dylib|9.00 ms	 0,3%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|87800:8|libswift_Concurrency.dylib|9.00 ms	 0,3%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|87800:9|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|87800:10|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|87800:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|87800:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|87800:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|87800:14|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||15|87800:15|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||16|87800:16|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||17|87800:17|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||18|87800:18|dyld_sim|3.00 ms	 0,1%|1.00 ms|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||19|120160:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||9|134120:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::job_run_begin(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||10|134120:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||11|134120:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||12|134120:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||13|134120:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||14|134120:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||15|134120:15|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||16|134120:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||7|63040:7|libdispatch.dylib|8.00 ms	 0,2%|0 s|_dispatch_queue_override_invoke|
||8|63040:8|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_source_invoke|
||9|63040:9|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_continuation_pop|
||10|63040:10|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_client_callout|
||11|63040:11|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||12|63040:12|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||13|63040:13|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||14|63040:14|libswift_Concurrency.dylib|2.00 ms	 0,1%|1.00 ms|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||8|15360:8|libdispatch.dylib|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||9|15360:9|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||10|15360:10|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||11|15360:11|FrontBoardServices|3.00 ms	 0,1%|0 s|__31+[FBSSceneExtension initialize]_block_invoke|
||12|15360:12|FrontBoardServices|3.00 ms	 0,1%|0 s|+[FBSSceneExtension _frameworkNameLoadingIfNeeded:]|
||13|15360:13|Foundation|2.00 ms	 0,1%|0 s|+[NSBundle bundleForClass:]|
||7|13120:7|libdispatch.dylib|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||8|13120:8|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||9|13120:9|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||10|13120:10|ImageIO|3.00 ms	 0,1%|0 s|__CGInitializeImageIO_block_invoke_2|
||11|13120:11|ImageIO|3.00 ms	 0,1%|0 s|IIOIsOOPEnabled|
||12|13120:12|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_once_callout|
||13|13120:13|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||14|13120:14|ImageIO|3.00 ms	 0,1%|0 s|__IIOIsOOPEnabled_block_invoke|
||15|13120:15|libsystem_featureflags.dylib|2.00 ms	 0,1%|0 s|_os_feature_enabled_SLOWPATH|
||16|13120:16|libsystem_featureflags.dylib|2.00 ms	 0,1%|0 s|_os_feature_enabled_load|
||3|120840:3|libsystem_pthread.dylib|4.00 ms	 0,1%|0 s|qos_class_main [disassembly]|
||4|120840:4|libsystem_pthread.dylib|4.00 ms	 0,1%|4.00 ms|start_wqthread [disassembly]|
||2|95600:2||45.00 ms	 1,3%|0 s|HitchyCart (0xf45b4)|
||3|96360:3|libsystem_pthread.dylib|35.00 ms	 1,0%|0 s|start_wqthread [disassembly]|
||4|96360:4|libsystem_pthread.dylib|35.00 ms	 1,0%|0 s|_pthread_wqthread [disassembly]|
||5|127960:5|libdispatch.dylib|23.00 ms	 0,7%|0 s|_dispatch_worker_thread2|
||6|127960:6|libdispatch.dylib|23.00 ms	 0,7%|0 s|_dispatch_root_queue_drain|
||7|127960:7|libswift_Concurrency.dylib|15.00 ms	 0,4%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|127960:8|libswift_Concurrency.dylib|15.00 ms	 0,4%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|101240:9|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|101240:10|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|101240:11|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|101240:12|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|101240:13|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|101240:14|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||15|101240:15|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||16|101240:16|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||17|101240:17|libsystem_c.dylib|4.00 ms	 0,1%|0 s|backtrace_image_offsets|
||18|101240:18|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||19|101240:19|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||20|129160:20|libsystem_platform.dylib|2.00 ms	 0,1%|0 s|_os_unfair_lock_unlock_slow [disassembly]|
||21|129160:21|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__ulock_wake [disassembly]|
||20|101240:20|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||21|101240:21|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||22|101240:22|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||23|101240:23|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||24|101240:24|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||25|101240:25|dyld_sim|2.00 ms	 0,1%|2.00 ms|invocation function for block in mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||9|119840:9|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||10|119840:10|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||11|119840:11|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||12|119840:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||13|119840:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||14|119840:14|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||15|119840:15|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||16|119840:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||17|119840:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||18|119840:18|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||19|119840:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||20|119840:20|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||21|119840:21|dyld_sim|2.00 ms	 0,1%|1.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||9|131560:9|libswiftCore.dylib|3.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||10|131560:10|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||11|131560:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|destroyTask(swift::HeapObject*)|
||12|131560:12|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::AsyncTask::~AsyncTask()|
||13|131560:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||14|131560:14|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||15|131560:15|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||16|131560:16|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||17|131560:17|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||18|131560:18|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||19|131560:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||20|131560:20|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||9|127960:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||9|127320:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::job_run_begin(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||10|127320:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||11|127320:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||12|127320:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||13|127320:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||14|127320:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||15|127320:15|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||16|127320:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||17|127320:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||7|15480:7|libdispatch.dylib|8.00 ms	 0,2%|0 s|_dispatch_queue_override_invoke|
||8|104600:8|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_source_invoke|
||9|104600:9|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_continuation_pop|
||10|104600:10|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_client_callout|
||11|104600:11|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||12|104600:12|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||13|89240:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||14|89240:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||15|89240:15|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||16|89240:16|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||17|89240:17|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||18|89240:18|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||19|89240:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||20|89240:20|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||21|89240:21|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||22|89240:22|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||23|89240:23|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||24|89240:24|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||25|89240:25|dyld_sim|2.00 ms	 0,1%|1.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||13|104600:13|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||14|104600:14|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||15|104600:15|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|destroyTask(swift::HeapObject*)|
||16|104600:16|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::~AsyncTask()|
||17|104600:17|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||18|104600:18|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||19|104600:19|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||20|104600:20|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||21|104600:21|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||22|104600:22|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||23|104600:23|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||24|104600:24|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||25|104600:25|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||26|104600:26|dyld_sim|2.00 ms	 0,1%|1.00 ms|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||8|15480:8|libdispatch.dylib|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||9|15480:9|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||10|15480:10|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||11|15480:11|FrontBoardServices|3.00 ms	 0,1%|0 s|__31+[FBSSceneExtension initialize]_block_invoke|
||12|15480:12|FrontBoardServices|3.00 ms	 0,1%|0 s|+[FBSSceneExtension _frameworkNameLoadingIfNeeded:]|
||13|15480:13|Foundation|3.00 ms	 0,1%|0 s|+[NSBundle bundleForClass:]|
||14|15480:14|Foundation|2.00 ms	 0,1%|0 s|_NSFrameworkPathFromLibraryPath|
||5|14560:5|libdispatch.dylib|9.00 ms	 0,3%|0 s|_dispatch_workloop_worker_thread|
||6|14560:6|libdispatch.dylib|9.00 ms	 0,3%|0 s|_dispatch_root_queue_drain_deferred_wlh|
||7|14560:7|libdispatch.dylib|9.00 ms	 0,3%|0 s|_dispatch_lane_invoke|
||8|14560:8|libdispatch.dylib|9.00 ms	 0,3%|0 s|_dispatch_lane_serial_drain|
||9|14560:9|libdispatch.dylib|9.00 ms	 0,3%|0 s|_dispatch_client_callout|
||10|14560:10|libdispatch.dylib|9.00 ms	 0,3%|0 s|_dispatch_call_block_and_release|
||11|14560:11|BoardServices|8.00 ms	 0,2%|0 s|-[BSXPCServiceConnection _connection_handleMessage:fromPeer:withHandoff:]|
||12|14560:12|BoardServices|8.00 ms	 0,2%|0 s|-[BSXPCServiceConnectionEventHandler connection:handleMessage:]|
||13|14560:13|BoardServices|8.00 ms	 0,2%|0 s|BSXPCServiceConnectionExecuteCallOut|
||14|14560:14|BoardServices|8.00 ms	 0,2%|0 s|__63-[BSXPCServiceConnectionEventHandler connection:handleMessage:]_block_invoke|
||15|14560:15|BoardServices|8.00 ms	 0,2%|0 s|+[BSXPCServiceConnectionProxy invokeMethod:onTarget:withMessage:forConnection:completion:]|
||16|14560:16|BoardServices|5.00 ms	 0,1%|0 s|+[BSXPCServiceConnectionProxy decodeArguments:outArgs:fromMessage:forConnection:]|
||17|14560:17|BaseBoard|5.00 ms	 0,1%|0 s|_BSXPCDecodeObjectForKey|
||18|14560:18|BaseBoard|5.00 ms	 0,1%|0 s|_BSXPCDecodeObjectFromContext|
||19|14560:19|FrontBoardServices|4.00 ms	 0,1%|0 s|-[FBSSceneParameters initWithXPCDictionary:]|
||20|14560:20|FrontBoardServices|2.00 ms	 0,1%|0 s|-[FBSSceneParameters initWithSpecification:]|
||16|20640:16|BackBoardServices|2.00 ms	 0,1%|0 s|-[BKSHIDEventObserver didUpdateDeferringChains:withReply:]|
||5|96360:5|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_kevent_worker_thread|
||6|96360:6|libdispatch.dylib|2.00 ms	 0,1%|1.00 ms|_dispatch_event_loop_drain_timers|
||3|112640:3|libsystem_pthread.dylib|7.00 ms	 0,2%|0 s|qos_class_main [disassembly]|
||4|112640:4|libsystem_pthread.dylib|7.00 ms	 0,2%|7.00 ms|start_wqthread [disassembly]|
||3|95600:3|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|completeTaskWithClosure(swift::AsyncContext*, swift::SwiftError*)|
||4|95600:4|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||5|95600:5|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|specialized closure #1 in closure #1 in closure #1 in static Task<>._sleep<A>(until:tolerance:clock:)|
||6|95600:6|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift_continuation_throwingResumeImpl(swift::AsyncTask*)|
||7|95600:7|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||2|95120:2||26.00 ms	 0,7%|0 s|HitchyCart (0xf45ae)|
||3|104560:3|libsystem_pthread.dylib|22.00 ms	 0,6%|0 s|start_wqthread [disassembly]|
||4|104560:4|libsystem_pthread.dylib|22.00 ms	 0,6%|0 s|_pthread_wqthread [disassembly]|
||5|104560:5|libdispatch.dylib|20.00 ms	 0,6%|0 s|_dispatch_worker_thread2|
||6|104560:6|libdispatch.dylib|20.00 ms	 0,6%|0 s|_dispatch_root_queue_drain|
||7|104560:7|libswift_Concurrency.dylib|14.00 ms	 0,4%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|104560:8|libswift_Concurrency.dylib|13.00 ms	 0,4%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|127120:9|libswift_Concurrency.dylib|8.00 ms	 0,2%|0 s|(anonymous namespace)::ProcessOutOfLineJob::process(swift::Job*)|
||10|127600:10|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||11|127600:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||12|127600:12|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||13|127600:13|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||14|127600:14|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||15|127600:15|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||16|127600:16|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||17|127600:17|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||18|127600:18|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||19|127600:19|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||20|127600:20|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||21|127600:21|dyld_sim|3.00 ms	 0,1%|1.00 ms|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||22|127480:22|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||23|127480:23|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||24|127480:24|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||25|127480:25|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||26|127480:26|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||27|127480:27|dyld_sim|2.00 ms	 0,1%|2.00 ms|invocation function for block in mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||10|128200:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||11|128200:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||12|128200:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||13|128200:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||14|128200:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||15|128200:15|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||16|128200:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||17|128200:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||18|128200:18|libsystem_platform.dylib|2.00 ms	 0,1%|0 s|_os_unfair_lock_unlock_slow [disassembly]|
||19|128200:19|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__ulock_wake [disassembly]|
||10|127120:10|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::actor_dequeue(swift::HeapObject*, swift::Job*)|
||11|127120:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||12|127120:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||13|127120:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||14|127120:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||15|127120:15|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||16|127120:16|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||17|127120:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||18|127120:18|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||19|127120:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||20|127120:20|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||21|127120:21|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||22|127120:22|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||23|127120:23|dyld_sim|2.00 ms	 0,1%|1.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||9|104560:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|104560:10|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|104560:11|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|104560:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|104560:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|104560:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||7|15520:7|libdispatch.dylib|6.00 ms	 0,2%|0 s|_dispatch_queue_override_invoke|
||8|101840:8|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_source_invoke|
||9|101840:9|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_continuation_pop|
||10|101840:10|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||11|101840:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||12|101840:12|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||13|101840:13|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||14|101840:14|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||15|101840:15|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||16|101840:16|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||17|101840:17|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||8|15520:8|libdispatch.dylib|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||9|15520:9|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||10|15520:10|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||11|15520:11|FrontBoardServices|3.00 ms	 0,1%|0 s|__31+[FBSSceneExtension initialize]_block_invoke|
||12|15520:12|FrontBoardServices|3.00 ms	 0,1%|0 s|+[FBSSceneExtension _frameworkNameLoadingIfNeeded:]|
||13|15520:13|Foundation|3.00 ms	 0,1%|0 s|+[NSBundle bundleForClass:]|
||14|15520:14|Foundation|3.00 ms	 0,1%|0 s|_NSFrameworkPathFromLibraryPath|
||15|15520:15|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|access [disassembly]|
||3|95120:3|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|completeTaskWithClosure(swift::AsyncContext*, swift::SwiftError*)|
||4|95120:4|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||5|95120:5|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|specialized closure #1 in closure #1 in closure #1 in static Task<>._sleep<A>(until:tolerance:clock:)|
||6|95120:6|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift_continuation_throwingResumeImpl(swift::AsyncTask*)|
||7|95120:7|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||2|13680:2||25.00 ms	 0,7%|0 s|HitchyCart (0xf45ac)|
||3|13680:3|libsystem_pthread.dylib|24.00 ms	 0,7%|0 s|start_wqthread [disassembly]|
||4|13680:4|libsystem_pthread.dylib|24.00 ms	 0,7%|0 s|_pthread_wqthread [disassembly]|
||5|13680:5|libdispatch.dylib|24.00 ms	 0,7%|0 s|_dispatch_worker_thread2|
||6|13680:6|libdispatch.dylib|24.00 ms	 0,7%|0 s|_dispatch_root_queue_drain|
||7|134200:7|libswift_Concurrency.dylib|16.00 ms	 0,5%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|134200:8|libswift_Concurrency.dylib|16.00 ms	 0,5%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|132000:9|libswiftCore.dylib|8.00 ms	 0,2%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||10|132000:10|libswiftCore.dylib|8.00 ms	 0,2%|0 s|_swift_release_dealloc|
||11|132000:11|libswift_Concurrency.dylib|8.00 ms	 0,2%|0 s|destroyTask(swift::HeapObject*)|
||12|132000:12|libswift_Concurrency.dylib|8.00 ms	 0,2%|0 s|swift::AsyncTask::~AsyncTask()|
||13|132000:13|libsystem_trace.dylib|7.00 ms	 0,2%|0 s|_os_signpost_emit_with_name_impl|
||14|132000:14|libsystem_trace.dylib|7.00 ms	 0,2%|0 s|__os_signpost_emit_impl|
||15|132000:15|libsystem_trace.dylib|7.00 ms	 0,2%|0 s|_os_log_impl_flatten_and_send|
||16|132000:16|libsystem_trace.dylib|7.00 ms	 0,2%|0 s|os_log_backtrace_create_from_return_address|
||17|132000:17|libsystem_trace.dylib|7.00 ms	 0,2%|0 s|os_log_backtrace_create_from_pcs|
||18|132000:18|libsystem_c.dylib|7.00 ms	 0,2%|0 s|backtrace_image_offsets|
||19|132000:19|dyld_sim|7.00 ms	 0,2%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||20|132000:20|dyld_sim|6.00 ms	 0,2%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||21|132000:21|dyld_sim|5.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||22|132000:22|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||23|132000:23|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||24|132000:24|dyld_sim|3.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||25|132000:25|dyld_sim|3.00 ms	 0,1%|2.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||22|133160:22|libsystem_platform.dylib|2.00 ms	 0,1%|0 s|_os_unfair_lock_lock_slow [disassembly]|
||23|133160:23|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__ulock_wait2 [disassembly]|
||9|134200:9|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||10|134200:10|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||11|134200:11|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||12|134200:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||13|134200:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||14|134200:14|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||15|134200:15|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||16|134200:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||17|134200:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||18|134200:18|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||19|134200:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||20|134200:20|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::preferredLoadAddress() const [disassembly]|
||21|134200:21|dyld_sim|2.00 ms	 0,1%|1.00 ms|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||9|132640:9|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|132640:10|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|132640:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|132640:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|132640:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|132640:14|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||15|132640:15|libdispatch.dylib|2.00 ms	 0,1%|0 s|voucher_activity_trace_v_2|
||16|132640:16|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dlock_wait|
||17|132640:17|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__ulock_wait [disassembly]|
||9|133720:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::job_run_begin(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||10|133720:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||11|133720:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||12|133720:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||13|133720:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||14|133720:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||15|133720:15|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||16|133720:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||17|133720:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||18|133720:18|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||19|133720:19|libsystem_platform.dylib|2.00 ms	 0,1%|0 s|_os_unfair_lock_lock_slow [disassembly]|
||20|133720:20|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__ulock_wait2 [disassembly]|
||7|13400:7|libdispatch.dylib|5.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||8|13400:8|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_client_callout|
||9|13400:9|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||10|13400:10|UIKitCore|5.00 ms	 0,1%|0 s|__70-[_UIApplicationConfigurationLoader startPreloadInitializationContext]_block_invoke|
||11|13400:11|UIKitCore|5.00 ms	 0,1%|0 s|-[_UIApplicationConfigurationLoader _loadInitializationContext]|
||12|13400:12|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_once_callout|
||13|13400:13|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_client_callout|
||14|13400:14|UIKitCore|5.00 ms	 0,1%|0 s|__63-[_UIApplicationConfigurationLoader _loadInitializationContext]_block_invoke|
||15|13400:15|UIKitCore|5.00 ms	 0,1%|0 s|__UIAPPLICATION_IS_LOADING_INITIALIZATION_INFO_FROM_THE_SYSTEM__|
||16|13400:16|UIKitCore|5.00 ms	 0,1%|0 s|__63-[_UIApplicationConfigurationLoader _loadInitializationContext]_block_invoke_2|
||17|13400:17|UIKitServices|4.00 ms	 0,1%|0 s|-[UISApplicationSupportClient applicationInitializationContextWithParameters:]|
||18|13400:18|UIKitServices|4.00 ms	 0,1%|0 s|-[UISApplicationSupportClient _remoteTarget]|
||19|13400:19|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_lane_barrier_sync_invoke_and_complete|
||20|13400:20|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_client_callout|
||21|13400:21|UIKitServices|4.00 ms	 0,1%|0 s|__44-[UISApplicationSupportClient _remoteTarget]_block_invoke|
||22|13400:22|BoardServices|3.00 ms	 0,1%|0 s|-[BSXPCServiceConnection remoteTargetWithAssertionAttributes:enforcingLaunchConstraints:]|
||23|13400:23|BoardServices|3.00 ms	 0,1%|0 s|-[BSXPCServiceConnectionEventHandler remoteTargetWithHandshake:assertionAttributes:]|
||24|13400:24|BoardServices|3.00 ms	 0,1%|0 s|+[BSXPCServiceConnectionProxy proxyForConnection:handshake:withProtocol:activationGeneration:activeXPCConnection:xpcConnectionTargetQueue:replyQueue:replyCalloutContext:replyCalloutContextSetupBlock:replyCalloutContextTeardownBlock:target:attributes:assertionProvider:]|
||25|13400:25|BaseBoard|3.00 ms	 0,1%|0 s|BSObjCClassCreate|
||26|13400:26|BoardServices|2.00 ms	 0,1%|0 s|__269+[BSXPCServiceConnectionProxy proxyForConnection:handshake:withProtocol:activationGeneration:activeXPCConnection:xpcConnectionTargetQueue:replyQueue:replyCalloutContext:replyCalloutContextSetupBlock:replyCalloutContextTeardownBlock:target:attributes:assertionProvider:]_block_invoke|
||27|13400:27|libobjc.A.dylib|2.00 ms	 0,1%|0 s|imp_implementationWithBlock|
||28|13400:28|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::dlopen_from(char const*, int, void*) [disassembly]|
||29|13400:29|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::dlopen_from(char const*, int, void*)::$_0::operator()() const [disassembly]|
||30|13400:30|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::dlopen_from(char const*, int, void*)::$_0::operator()() const::'lambda'()::operator()() const [disassembly]|
||31|13400:31|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeState::notifyDebuggerLoad(std::__1::span<dyld4::Loader const*, 18446744073709551615ul> const&) [disassembly]|
||32|13400:32|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::ExternallyViewableState::addImages(lsl::Allocator&, lsl::Allocator&, std::__1::span<dyld4::ExternallyViewableState::ImageInfo, 18446744073709551615ul> const&) [disassembly]|
||33|13400:33|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::ExternallyViewableState::triggerNotifications(dyld_image_mode, unsigned int, dyld_image_info const*) [disassembly]|
||34|13400:34|dyld|2.00 ms	 0,1%|0 s|dyld4::ExternallyViewableState::notifyMonitorOfImageListChangesSim(bool, unsigned int, mach_header const**, char const**) [disassembly]|
||35|13400:35|dyld|2.00 ms	 0,1%|1.00 ms|invocation function for block in dyld4::ExternallyViewableState::notifyMonitorOfImageListChangesSim(bool, unsigned int, mach_header const**, char const**) [disassembly]|
||7|13680:7|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_queue_override_invoke|
||8|13680:8|libdispatch.dylib|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||9|13680:9|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||10|13680:10|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||11|13680:11|FrontBoardServices|3.00 ms	 0,1%|0 s|__31+[FBSSceneExtension initialize]_block_invoke|
||12|13680:12|FrontBoardServices|3.00 ms	 0,1%|0 s|+[FBSSceneExtension _frameworkNameLoadingIfNeeded:]|
||13|13680:13|Foundation|2.00 ms	 0,1%|0 s|+[NSBundle bundleForClass:]|
||2|14680:2||24.00 ms	 0,7%|0 s|HitchyCart (0xf45ab)|
||3|14680:3|libsystem_pthread.dylib|24.00 ms	 0,7%|0 s|start_wqthread [disassembly]|
||4|14680:4|libsystem_pthread.dylib|24.00 ms	 0,7%|0 s|_pthread_wqthread [disassembly]|
||5|14680:5|libdispatch.dylib|23.00 ms	 0,7%|0 s|_dispatch_worker_thread2|
||6|14680:6|libdispatch.dylib|23.00 ms	 0,7%|0 s|_dispatch_root_queue_drain|
||7|14680:7|libdispatch.dylib|23.00 ms	 0,7%|0 s|<deduplicated_symbol>|
||8|14680:8|libdispatch.dylib|23.00 ms	 0,7%|0 s|_dispatch_client_callout|
||9|14680:9|libdispatch.dylib|23.00 ms	 0,7%|0 s|_dispatch_call_block_and_release|
||10|14680:10|UIKitCore|23.00 ms	 0,7%|0 s|___UIApplicationMainPreparations_block_invoke|
||11|14320:11|FrontBoardServices|12.00 ms	 0,3%|0 s|+[FBSSceneSpecification specification]|
||12|14320:12|FrontBoardServices|12.00 ms	 0,3%|0 s|-[FBSSceneSpecification init]|
||13|14320:13|FrontBoardServices|12.00 ms	 0,3%|0 s|FBSGetDefaultExtensions|
||14|14320:14|FrontBoardServices|12.00 ms	 0,3%|0 s|_lock_getDefaultExtensions|
||15|14320:15|FrontBoardServices|10.00 ms	 0,3%|0 s|_lock_getDefaultExtensions|
||16|14320:16|UIKitCore|10.00 ms	 0,3%|0 s|-[UIApplicationSceneSpecification defaultExtensions]|
||17|14320:17|libobjcMsgSend.dylib|10.00 ms	 0,3%|0 s|_objc_msgSend_uncached|
||18|14320:18|libobjc.A.dylib|10.00 ms	 0,3%|0 s|objc_lookUpImpOrForward|
||19|14320:19|libobjc.A.dylib|10.00 ms	 0,3%|0 s|initializeAndMaybeRelock(objc_class*, objc_object*, locker_mixin<lockdebug::lock_mixin<objc_lock_base_t>>&, bool)|
||20|14320:20|libobjc.A.dylib|10.00 ms	 0,3%|0 s|initializeNonMetaClass|
||21|14320:21|libobjc.A.dylib|10.00 ms	 0,3%|0 s|CALLING_SOME_+initialize_METHOD|
||22|14320:22|FrontBoardServices|10.00 ms	 0,3%|0 s|+[FBSSceneExtension initialize]|
||23|14320:23|FrontBoardServices|10.00 ms	 0,3%|0 s|FBSRealizeSettingsExtension|
||24|14320:24|FrontBoardServices|10.00 ms	 0,3%|0 s|_realizeSettingsExtension|
||25|14320:25|FrontBoardServices|4.00 ms	 0,1%|0 s|+[FBSSettingsExtension BSObjCProtocol]|
||26|14320:26|BaseBoard|4.00 ms	 0,1%|0 s|+[BSObjCProtocol protocolForProtocol:]|
||27|14320:27|BaseBoard|4.00 ms	 0,1%|0 s|+[BSObjCProtocol protocolForProtocol:interpreter:]|
||28|14320:28|BaseBoard|3.00 ms	 0,1%|0 s|+[BSObjCProtocol _gatherPropertyMetadataForProtocol:required:]|
||15|14440:15|UIKitCore|2.00 ms	 0,1%|0 s|-[_UISceneHostingSceneSpecification defaultExtensions]|
||16|14440:16|libobjcMsgSend.dylib|2.00 ms	 0,1%|0 s|_objc_msgSend_uncached|
||17|14440:17|libobjc.A.dylib|2.00 ms	 0,1%|0 s|objc_lookUpImpOrForward|
||18|14440:18|libobjc.A.dylib|2.00 ms	 0,1%|0 s|initializeAndMaybeRelock(objc_class*, objc_object*, locker_mixin<lockdebug::lock_mixin<objc_lock_base_t>>&, bool)|
||19|14440:19|libobjc.A.dylib|2.00 ms	 0,1%|0 s|initializeNonMetaClass|
||20|14440:20|libobjc.A.dylib|2.00 ms	 0,1%|0 s|CALLING_SOME_+initialize_METHOD|
||21|14440:21|FrontBoardServices|2.00 ms	 0,1%|0 s|+[FBSSceneExtension initialize]|
||11|13080:11|UIKitCore|3.00 ms	 0,1%|0 s|_UIApplicationStartLaunchBackgroundTask|
||12|13080:12|UIKitCore|3.00 ms	 0,1%|0 s|_doAddBackgroundTask|
||13|13080:13|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_lane_barrier_sync_invoke_and_complete|
||14|13080:14|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||15|13080:15|UIKitCore|3.00 ms	 0,1%|0 s|___doAddBackgroundTask_block_invoke|
||11|14960:11|TextInput|3.00 ms	 0,1%|0 s|-[NSString(TIExtras) _containsEmoji]|
||12|14960:12|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_once_callout|
||13|14960:13|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||14|14960:14|TextInput|3.00 ms	 0,1%|0 s|____TIEmojiCharacterSet_block_invoke|
||15|14960:15|SoftLinking|2.00 ms	 0,1%|0 s|_sl_dlopen|
||16|14960:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::dlopen_from(char const*, int, void*) [disassembly]|
||17|14960:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::dlopen_from(char const*, int, void*)::$_0::operator()() const [disassembly]|
||18|14960:18|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::dlopen_from(char const*, int, void*)::$_0::operator()() const::'lambda'()::operator()() const [disassembly]|
||11|14680:11|CoreMaterial|2.00 ms	 0,1%|0 s|MTVisualStylingCreateDictionaryRepresentation|
||12|14680:12|CoreMaterial|2.00 ms	 0,1%|0 s|MTSharedVisualStyleSetForRecipeAndCategory|
||13|14680:13|CoreMaterial|2.00 ms	 0,1%|0 s|_RecipeNameForCoreMaterialRecipe|
||14|14680:14|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_once_callout|
||15|14680:15|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||16|14680:16|CoreMaterial|2.00 ms	 0,1%|0 s|___LoadCoreMaterialRecipeNames_block_invoke|
||2|133320:2||23.00 ms	 0,7%|0 s|HitchyCart (0xf45b3)|
||3|133320:3|libsystem_pthread.dylib|21.00 ms	 0,6%|0 s|start_wqthread [disassembly]|
||4|133320:4|libsystem_pthread.dylib|21.00 ms	 0,6%|0 s|_pthread_wqthread [disassembly]|
||5|133320:5|libdispatch.dylib|21.00 ms	 0,6%|0 s|_dispatch_worker_thread2|
||6|133320:6|libdispatch.dylib|21.00 ms	 0,6%|0 s|_dispatch_root_queue_drain|
||7|133320:7|libswift_Concurrency.dylib|16.00 ms	 0,5%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|133320:8|libswift_Concurrency.dylib|16.00 ms	 0,5%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|127560:9|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::concurrency::trace::job_run_begin(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||10|127560:10|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||11|127560:11|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||12|127560:12|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||13|127560:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||14|127560:14|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||15|127560:15|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||16|127560:16|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||17|127560:17|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||18|127560:18|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||19|127560:19|libsystem_platform.dylib|2.00 ms	 0,1%|0 s|_os_unfair_lock_lock_slow [disassembly]|
||20|127560:20|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__ulock_wait2 [disassembly]|
||9|128400:9|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|(anonymous namespace)::ProcessOutOfLineJob::process(swift::Job*)|
||10|128400:10|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||11|128400:11|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||12|128400:12|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||13|128400:13|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||14|128400:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||15|128400:15|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||16|128400:16|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||9|131760:9|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|131760:10|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|131760:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|131760:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|131760:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|131760:14|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||15|131760:15|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||16|131760:16|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||17|131760:17|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||18|131760:18|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||19|131760:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||20|131760:20|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||21|131760:21|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||22|131760:22|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||9|133320:9|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||10|133320:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||11|133320:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||12|133320:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||13|133320:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||14|133320:14|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||15|133320:15|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||16|133320:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||17|133320:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||9|132200:9|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||10|132200:10|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||11|132200:11|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|destroyTask(swift::HeapObject*)|
||12|132200:12|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::~AsyncTask()|
||13|132200:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||14|132200:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||15|132200:15|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||9|129040:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsAndEnqueueOnExecutor(swift::SerialExecutorRef)|
||7|15280:7|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_queue_override_invoke|
||8|15280:8|libdispatch.dylib|4.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||9|15280:9|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_client_callout|
||10|15280:10|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||11|15280:11|FrontBoardServices|4.00 ms	 0,1%|0 s|__31+[FBSSceneExtension initialize]_block_invoke|
||12|15280:12|FrontBoardServices|4.00 ms	 0,1%|1.00 ms|+[FBSSceneExtension _frameworkNameLoadingIfNeeded:]|
||13|15840:13|Foundation|2.00 ms	 0,1%|0 s|+[NSBundle bundleForClass:]|
||2|128920:2||13.00 ms	 0,4%|0 s|HitchyCart (0xf499a)|
||3|131720:3|libsystem_pthread.dylib|10.00 ms	 0,3%|0 s|start_wqthread [disassembly]|
||4|131720:4|libsystem_pthread.dylib|10.00 ms	 0,3%|0 s|_pthread_wqthread [disassembly]|
||5|131720:5|libdispatch.dylib|10.00 ms	 0,3%|0 s|_dispatch_worker_thread2|
||6|131720:6|libdispatch.dylib|10.00 ms	 0,3%|0 s|_dispatch_root_queue_drain|
||7|131720:7|libswift_Concurrency.dylib|10.00 ms	 0,3%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|131720:8|libswift_Concurrency.dylib|9.00 ms	 0,3%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|131720:9|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||10|131720:10|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||11|131720:11|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||12|131720:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||13|131720:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||14|131720:14|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||15|131720:15|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||16|131720:16|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||17|131720:17|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||18|131720:18|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||19|131720:19|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||20|131720:20|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||21|131720:21|dyld_sim|2.00 ms	 0,1%|2.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||9|132080:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|132080:10|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|132080:11|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|132080:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|132080:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|132080:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||3|128920:3|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|completeTaskWithClosure(swift::AsyncContext*, swift::SwiftError*)|
||4|128920:4|HitchyCart|3.00 ms	 0,1%|0 s|0x100ac582d (HitchyCart +0x982d) <29DA8A62-F47A-32CF-8246-85578376DB0F>|
||5|128920:5|HitchyCart|3.00 ms	 0,1%|0 s|specialized thunk for @escaping @isolated(any) @callee_guaranteed @async () -> (@out A)|
||6|128920:6|HitchyCart|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||7|128920:7|HitchyCart|2.00 ms	 0,1%|0 s|closure #1 in closure #1 in static ConcurrencyScenarios.run() (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/Sources/HitchyCartApp.swift:193)|
||8|128920:8|HitchyCart|2.00 ms	 0,1%|2.00 ms|InventoryLedger.record(_:) (/Users/ryansalim/Developer/TraceLens/Samples/HitchyCart/<stdin>:0)|
||2|134560:2||13.00 ms	 0,4%|0 s|HitchyCart (0xf499b)|
||3|134560:3|libsystem_pthread.dylib|13.00 ms	 0,4%|0 s|start_wqthread [disassembly]|
||4|134560:4|libsystem_pthread.dylib|13.00 ms	 0,4%|0 s|_pthread_wqthread [disassembly]|
||5|134560:5|libdispatch.dylib|13.00 ms	 0,4%|0 s|_dispatch_worker_thread2|
||6|134560:6|libdispatch.dylib|13.00 ms	 0,4%|0 s|_dispatch_root_queue_drain|
||7|134560:7|libswift_Concurrency.dylib|13.00 ms	 0,4%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|134560:8|libswift_Concurrency.dylib|13.00 ms	 0,4%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|133240:9|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||10|133240:10|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||11|133240:11|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||12|133240:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||13|133240:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||14|133240:14|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||15|133240:15|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||16|133240:16|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||17|133240:17|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||18|133240:18|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||19|133240:19|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||20|133240:20|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||9|134560:9|libswiftCore.dylib|3.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||10|134560:10|libswiftCore.dylib|3.00 ms	 0,1%|0 s|_swift_release_dealloc|
||11|134560:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|destroyTask(swift::HeapObject*)|
||12|134560:12|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::~AsyncTask()|
||9|133120:9|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|133120:10|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|133120:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|133120:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|133120:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|133120:14|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||15|133120:15|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||16|133120:16|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||17|133120:17|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||18|133120:18|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||19|133120:19|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||20|133120:20|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||21|133120:21|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||22|133120:22|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||23|133120:23|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||9|133360:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::job_run_begin(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||10|133360:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||11|133360:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||12|133360:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||13|133360:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||14|133360:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||15|133360:15|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||16|133360:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||17|133360:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||2|133840:2||12.00 ms	 0,3%|0 s|HitchyCart (0xf499d)|
||3|133840:3|libsystem_pthread.dylib|12.00 ms	 0,3%|0 s|start_wqthread [disassembly]|
||4|133840:4|libsystem_pthread.dylib|12.00 ms	 0,3%|0 s|_pthread_wqthread [disassembly]|
||5|133840:5|libdispatch.dylib|12.00 ms	 0,3%|0 s|_dispatch_worker_thread2|
||6|133840:6|libdispatch.dylib|12.00 ms	 0,3%|0 s|_dispatch_root_queue_drain|
||7|133840:7|libswift_Concurrency.dylib|11.00 ms	 0,3%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|133840:8|libswift_Concurrency.dylib|11.00 ms	 0,3%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|134240:9|libswiftCore.dylib|5.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||10|134240:10|libswiftCore.dylib|5.00 ms	 0,1%|0 s|_swift_release_dealloc|
||11|134240:11|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|destroyTask(swift::HeapObject*)|
||12|134240:12|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::AsyncTask::~AsyncTask()|
||13|134240:13|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||14|134240:14|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||15|134240:15|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||16|134240:16|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||17|134240:17|libsystem_trace.dylib|5.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||18|134240:18|libsystem_c.dylib|4.00 ms	 0,1%|0 s|backtrace_image_offsets|
||19|134240:19|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||20|134240:20|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||21|134240:21|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||22|134240:22|dyld_sim|3.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||23|134240:23|dyld_sim|3.00 ms	 0,1%|1.00 ms|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||24|131880:24|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||25|131880:25|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||26|131880:26|dyld_sim|2.00 ms	 0,1%|1.00 ms|invocation function for block in mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||9|134520:9|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||10|134520:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||11|134520:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||12|134520:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||13|134520:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||14|134520:14|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||15|134520:15|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||16|134520:16|dyld_sim|2.00 ms	 0,1%|1.00 ms|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||9|133400:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|133400:10|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|133400:11|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|133400:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|133400:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|133400:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||15|133400:15|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||16|133400:16|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||17|133400:17|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||18|133400:18|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||19|133400:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||20|133400:20|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||21|133400:21|dyld_sim|2.00 ms	 0,1%|0 s|invocation function for block in dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||22|133400:22|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::JustInTimeLoader::contains(dyld4::RuntimeState&, void const*, void const**, unsigned long long*, unsigned char*) const [disassembly]|
||23|133400:23|dyld_sim|2.00 ms	 0,1%|0 s|mach_o::UnsafeHeader::forEachSegment(void (mach_o::UnsafeHeader::SegmentInfo const&, bool&) block_pointer) const [disassembly]|
||24|133400:24|dyld_sim|2.00 ms	 0,1%|1.00 ms|mach_o::UnsafeHeader::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const [disassembly]|
||9|133840:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::job_run_begin(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||10|133840:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||11|133840:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||12|133840:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||13|133840:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||14|133840:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||15|133840:15|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||16|133840:16|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||17|133840:17|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||2|76040:2||10.00 ms	 0,3%|0 s|HitchyCart (0xf45b6)|
||3|85080:3|libsystem_pthread.dylib|7.00 ms	 0,2%|0 s|start_wqthread [disassembly]|
||4|85080:4|libsystem_pthread.dylib|7.00 ms	 0,2%|0 s|_pthread_wqthread [disassembly]|
||5|85080:5|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_worker_thread2|
||6|85080:6|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_root_queue_drain|
||7|85080:7|libdispatch.dylib|2.00 ms	 0,1%|1.00 ms|_dispatch_queue_override_invoke|
||7|79880:7|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|79880:8|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||5|80160:5|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_kevent_worker_thread|
||6|80160:6|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_event_loop_drain_timers|
||7|80160:7|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_event_loop_drain_timers.cold.3|
||8|80160:8|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_root_queue_poke_slow|
||9|80160:9|libsystem_pthread.dylib|2.00 ms	 0,1%|0 s|_pthread_workqueue_add_cooperativethreads [disassembly]|
||10|80160:10|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__workq_kernreturn [disassembly]|
||3|76040:3|libsystem_pthread.dylib|2.00 ms	 0,1%|0 s|qos_class_main [disassembly]|
||4|76040:4|libsystem_pthread.dylib|2.00 ms	 0,1%|2.00 ms|start_wqthread [disassembly]|
||2|26800:2||9.00 ms	 0,3%|0 s|HitchyCart (0xf45b0)|
||3|26800:3|libsystem_pthread.dylib|8.00 ms	 0,2%|0 s|start_wqthread [disassembly]|
||4|26800:4|libsystem_pthread.dylib|8.00 ms	 0,2%|0 s|_pthread_wqthread [disassembly]|
||5|20520:5|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_worker_thread2|
||6|20520:6|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_root_queue_drain|
||7|15040:7|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_queue_override_invoke|
||8|15040:8|libdispatch.dylib|3.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||9|15040:9|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_client_callout|
||10|15040:10|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||11|15040:11|FrontBoardServices|3.00 ms	 0,1%|0 s|__31+[FBSSceneExtension initialize]_block_invoke|
||12|15040:12|FrontBoardServices|2.00 ms	 0,1%|0 s|+[FBSSceneExtension _frameworkNameLoadingIfNeeded:]|
||13|15040:13|Foundation|2.00 ms	 0,1%|0 s|-[NSBundle executablePath]|
||14|15040:14|Foundation|2.00 ms	 0,1%|0 s|-[NSBundle _cfBundle]|
||15|15040:15|CoreFoundation|2.00 ms	 0,1%|0 s|CFBundleCreate|
||16|15040:16|CoreFoundation|2.00 ms	 0,1%|0 s|_CFBundleCreate|
||7|20520:7|libdispatch.dylib|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||8|20520:8|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||9|20520:9|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||10|20520:10|UIIntelligenceSupport|2.00 ms	 0,1%|0 s|0x1ddd8e9cc (UIIntelligenceSupport +0x79ef) <ED2DE8BF-4BE4-3D2A-A7B9-EF6A6B43E7BB>|
||11|20520:11|UIIntelligenceSupport|2.00 ms	 0,1%|0 s|0x1dddece60 (UIIntelligenceSupport +0x65e97) <ED2DE8BF-4BE4-3D2A-A7B9-EF6A6B43E7BB>|
||12|20520:12|UIIntelligenceSupport|2.00 ms	 0,1%|0 s|0x1dddedfdc (UIIntelligenceSupport +0x67353) <ED2DE8BF-4BE4-3D2A-A7B9-EF6A6B43E7BB>|
||5|26800:5|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_workloop_worker_thread|
||6|26800:6|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_root_queue_drain_deferred_wlh|
||7|26800:7|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_lane_invoke|
||8|26800:8|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_lane_serial_drain|
||9|26800:9|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||10|26800:10|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||11|26800:11|BoardServices|2.00 ms	 0,1%|0 s|-[BSXPCServiceConnection _connection_handleMessage:fromPeer:withHandoff:]|
||12|26800:12|BoardServices|2.00 ms	 0,1%|0 s|-[BSXPCServiceConnectionEventHandler connection:handleMessage:]|
||13|26800:13|BoardServices|2.00 ms	 0,1%|0 s|BSXPCServiceConnectionExecuteCallOut|
||14|26800:14|BoardServices|2.00 ms	 0,1%|0 s|__63-[BSXPCServiceConnectionEventHandler connection:handleMessage:]_block_invoke|
||2|134720:2||9.00 ms	 0,3%|0 s|HitchyCart (0xf49aa)|
||3|134720:3|libsystem_pthread.dylib|8.00 ms	 0,2%|0 s|start_wqthread [disassembly]|
||4|134720:4|libsystem_pthread.dylib|8.00 ms	 0,2%|0 s|_pthread_wqthread [disassembly]|
||5|134720:5|libdispatch.dylib|8.00 ms	 0,2%|0 s|_dispatch_worker_thread2|
||6|134720:6|libdispatch.dylib|8.00 ms	 0,2%|0 s|_dispatch_root_queue_drain|
||7|134720:7|libswift_Concurrency.dylib|8.00 ms	 0,2%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|134720:8|libswift_Concurrency.dylib|8.00 ms	 0,2%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|134720:9|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|134720:10|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|134720:11|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|134720:12|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|134720:13|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|134720:14|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||15|134720:15|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||16|134720:16|libsystem_trace.dylib|4.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||17|134720:17|libsystem_c.dylib|4.00 ms	 0,1%|0 s|backtrace_image_offsets|
||18|134720:18|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||19|134720:19|dyld_sim|4.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||20|134720:20|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||21|134720:21|libsystem_platform.dylib|2.00 ms	 0,1%|0 s|_os_unfair_lock_lock_slow [disassembly]|
||22|134720:22|libsystem_kernel.dylib|2.00 ms	 0,1%|2.00 ms|__ulock_wait2 [disassembly]|
||9|133920:9|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||10|133920:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||11|133920:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||12|133920:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||13|133920:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||14|133920:14|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||15|133920:15|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||9|133880:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::job_run_begin(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||10|133880:10|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||11|133880:11|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||2|131840:2||7.00 ms	 0,2%|0 s|HitchyCart (0xf499e)|
||3|131840:3|libsystem_pthread.dylib|5.00 ms	 0,1%|0 s|start_wqthread [disassembly]|
||4|131840:4|libsystem_pthread.dylib|5.00 ms	 0,1%|0 s|_pthread_wqthread [disassembly]|
||5|131840:5|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_worker_thread2|
||6|131840:6|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_root_queue_drain|
||7|131840:7|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|131840:8|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|131800:9|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||10|131800:10|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||11|131800:11|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|destroyTask(swift::HeapObject*)|
||12|131800:12|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::~AsyncTask()|
||9|131840:9|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|131840:10|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|131840:11|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|131840:12|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|131840:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|131840:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||15|131840:15|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||16|131840:16|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||17|131840:17|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||18|131840:18|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||19|131840:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||2|13880:2||5.00 ms	 0,1%|0 s|HitchyCart (0xf45ad)|
||3|13880:3|libsystem_pthread.dylib|4.00 ms	 0,1%|0 s|start_wqthread [disassembly]|
||4|13880:4|libsystem_pthread.dylib|4.00 ms	 0,1%|0 s|_pthread_wqthread [disassembly]|
||5|13880:5|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_worker_thread2|
||6|13880:6|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_root_queue_drain|
||7|13880:7|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_queue_override_invoke|
||8|13880:8|libdispatch.dylib|2.00 ms	 0,1%|0 s|<deduplicated_symbol>|
||9|13880:9|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_client_callout|
||10|13880:10|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_call_block_and_release|
||11|13880:11|FrontBoardServices|2.00 ms	 0,1%|0 s|__31+[FBSSceneExtension initialize]_block_invoke|
||12|13880:12|FrontBoardServices|2.00 ms	 0,1%|0 s|+[FBSSceneExtension _frameworkNameLoadingIfNeeded:]|
||5|18480:5|libdispatch.dylib|2.00 ms	 0,1%|0 s|_dispatch_workloop_worker_thread|
||6|18480:6|libdispatch.dylib|2.00 ms	 0,1%|1.00 ms|_dispatch_root_queue_drain_deferred_wlh|
||2|27240:2||5.00 ms	 0,1%|0 s|HitchyCart (0xf45b2)|
||3|27240:3|libsystem_pthread.dylib|2.00 ms	 0,1%|0 s|qos_class_main [disassembly]|
||4|27240:4|libsystem_pthread.dylib|2.00 ms	 0,1%|2.00 ms|start_wqthread [disassembly]|
||3|27760:3|libsystem_pthread.dylib|2.00 ms	 0,1%|0 s|start_wqthread [disassembly]|
||4|27760:4|libsystem_pthread.dylib|2.00 ms	 0,1%|0 s|_pthread_wqthread [disassembly]|
||2|134600:2||5.00 ms	 0,1%|0 s|HitchyCart (0xf49b0)|
||3|134600:3|libsystem_pthread.dylib|5.00 ms	 0,1%|0 s|start_wqthread [disassembly]|
||4|134600:4|libsystem_pthread.dylib|5.00 ms	 0,1%|0 s|_pthread_wqthread [disassembly]|
||5|134600:5|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_worker_thread2|
||6|134600:6|libdispatch.dylib|5.00 ms	 0,1%|0 s|_dispatch_root_queue_drain|
||7|134600:7|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|134600:8|libswift_Concurrency.dylib|5.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|134600:9|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::AsyncTask::flagAsRunning()|
||10|134600:10|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::removeStatusRecord(swift::AsyncTask*, swift::TaskStatusRecord*, swift::ActiveTaskStatus&, __swift::__runtime::llvm::function_ref<void (swift::ActiveTaskStatus, swift::ActiveTaskStatus&)>)|
||11|134600:11|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::concurrency::trace::task_status_changed(swift::AsyncTask*, unsigned char, bool, bool, bool, bool, bool, bool)|
||12|134600:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||13|134600:13|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||14|134600:14|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||15|134600:15|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||16|134600:16|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||17|134600:17|libsystem_c.dylib|3.00 ms	 0,1%|0 s|backtrace_image_offsets|
||18|134600:18|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||19|134600:19|dyld_sim|3.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||20|134600:20|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
||2|132440:2||4.00 ms	 0,1%|0 s|HitchyCart (0xf499c)|
||3|132440:3|libsystem_pthread.dylib|4.00 ms	 0,1%|0 s|start_wqthread [disassembly]|
||4|132440:4|libsystem_pthread.dylib|4.00 ms	 0,1%|0 s|_pthread_wqthread [disassembly]|
||5|132440:5|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_worker_thread2|
||6|132440:6|libdispatch.dylib|4.00 ms	 0,1%|0 s|_dispatch_root_queue_drain|
||7|132440:7|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|132440:8|libswift_Concurrency.dylib|4.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|132440:9|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::concurrency::trace::job_run_begin(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||10|132440:10|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||11|132440:11|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||12|132440:12|libsystem_trace.dylib|3.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||13|132440:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||14|132440:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||2|134440:2||3.00 ms	 0,1%|0 s|HitchyCart (0xf49ac)|
||3|134440:3|libsystem_pthread.dylib|3.00 ms	 0,1%|0 s|start_wqthread [disassembly]|
||4|134440:4|libsystem_pthread.dylib|3.00 ms	 0,1%|0 s|_pthread_wqthread [disassembly]|
||5|134440:5|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_worker_thread2|
||6|134440:6|libdispatch.dylib|3.00 ms	 0,1%|0 s|_dispatch_root_queue_drain|
||7|134440:7|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift_job_runImpl(swift::Job*, swift::SerialExecutorRef)|
||8|134440:8|libswift_Concurrency.dylib|3.00 ms	 0,1%|0 s|swift::runJobInEstablishedExecutorContext(swift::Job*, swift::SerialExecutorRef, swift::TaskExecutorRef)|
||9|134440:9|libswiftCore.dylib|2.00 ms	 0,1%|0 s|bool swift::RefCounts<swift::RefCountBitsT<(swift::RefCountInlinedness)1>>::doDecrementSlow<(swift::PerformDeinit)1>(swift::RefCountBitsT<(swift::RefCountInlinedness)1>, unsigned int)|
||10|134440:10|libswiftCore.dylib|2.00 ms	 0,1%|0 s|_swift_release_dealloc|
||11|134440:11|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|destroyTask(swift::HeapObject*)|
||12|134440:12|libswift_Concurrency.dylib|2.00 ms	 0,1%|0 s|swift::AsyncTask::~AsyncTask()|
||13|134440:13|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_signpost_emit_with_name_impl|
||14|134440:14|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|__os_signpost_emit_impl|
||15|134440:15|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|_os_log_impl_flatten_and_send|
||16|134440:16|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_return_address|
||17|134440:17|libsystem_trace.dylib|2.00 ms	 0,1%|0 s|os_log_backtrace_create_from_pcs|
||18|134440:18|libsystem_c.dylib|2.00 ms	 0,1%|0 s|backtrace_image_offsets|
||19|134440:19|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::_dyld_images_for_addresses(unsigned int, void const**, dyld_image_uuid_offset*) [disassembly]|
||20|134440:20|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::APIs::findImageMappedAt(void const*, mach_o::UnsafeHeader const**, bool*, char const**, void const**, unsigned long long*, unsigned char*, dyld4::Loader const**) [disassembly]|
||21|134440:21|dyld_sim|2.00 ms	 0,1%|0 s|dyld4::RuntimeLocks::withLoadersReadLock(void () block_pointer) [disassembly]|
