import Foundation
import Testing
@testable import TraceLensCore

@Suite("End-to-end analysis of the HitchyCart fixture")
struct AnalysisTests {
    @Test func capabilitiesAndScope() async throws {
        let trace = try await Fixtures.analyzed()
        #expect(trace.scope.processTitle?.hasPrefix("HitchyCart (") == true)
        #expect(trace.capabilities.hasTimeProfiler)
        #expect(abs(trace.metrics.durationSeconds - 25.915448) < 0.001)
        #expect(trace.metrics.hangCount == 3)
        #expect(trace.metrics.worstHangMs == 711.51)
    }

    @Test func classifiesAppFrames() async throws {
        let trace = try await Fixtures.analyzed()
        let tree = try #require(trace.callTree)
        var tiers: [String: FrameTier] = [:]
        tree.walk { node, ancestors in
            if ancestors.count >= 2 { tiers[node.moduleName] = node.tier }
        }
        #expect(tiers["HitchyCart"] == .app)
        #expect(tiers["UIKitCore"] == .system)
        #expect(tiers["libswiftCore.dylib"] == .system)
        #expect(trace.metrics.appFrameSymbolicationRatio > 0.9)
    }

    @Test func detectsMainThreadJSONDecode() async throws {
        let trace = try await Fixtures.analyzed()
        let finding = try #require(trace.findings.first { $0.ruleID == "MT-JSON-DECODE" })
        #expect(finding.triggerAppFrame?.symbolName.contains("FeedMapper.parseCartResponse") == true)
        #expect(finding.sourceSearchTerms.contains("FeedMapper"))
        #expect(finding.sourceSearchTerms.contains("parseCartResponse"))
        #expect(finding.severity >= .severe)
        #expect(finding.linkedIncidentIDs.contains("hang-1"))
    }

    @Test func detectsBlockedSemaphoreHang() async throws {
        let trace = try await Fixtures.analyzed()
        let finding = try #require(trace.findings.first { $0.ruleID == "LOCK-MAIN-SEMAPHORE" })
        #expect(finding.triggerAppFrame?.symbolName.contains("PricingClient.fetchPricesBlocking") == true)
        #expect(finding.impactedTimeMs > 600)
        let hang = try #require(trace.hangs.first { $0.id == "hang-2" })
        #expect(hang.kind == .blocked)
        #expect(hang.blockingCalls.first?.name == "semaphore_wait_trap")
        #expect(hang.headline.contains("blocked"))
    }

    @Test func detectsRegexAndIO() async throws {
        let trace = try await Fixtures.analyzed()
        let rules = Set(trace.findings.map(\.ruleID))
        #expect(rules.contains("MT-REGEX-HEAVY"))
        #expect(rules.contains("MT-SYNC-IO"))
        let regex = try #require(trace.findings.first { $0.ruleID == "MT-REGEX-HEAVY" })
        #expect(regex.triggerAppFrame?.symbolName.contains("PromoValidator") == true)
    }

    @Test func findingsAreRankedByImpact() async throws {
        let trace = try await Fixtures.analyzed()
        let scores = trace.findings.map(\.impactScore)
        #expect(scores == scores.sorted(by: >))
        #expect(!trace.findings.isEmpty)
    }

    @Test func verdictIsTransparent() async throws {
        let trace = try await Fixtures.analyzed()
        #expect(trace.verdict.level == .critical)
        #expect(trace.verdict.summary.contains("712ms"))
    }

    @Test func hotspotsAttributeSystemWorkToAppCallers() async throws {
        let trace = try await Fixtures.analyzed()
        #expect(!trace.hotspots.isEmpty)
        #expect(trace.hotspots.contains { $0.tier == .app })
        let withCallers = trace.hotspots.filter { $0.topAppCaller != nil }
        #expect(!withCallers.isEmpty)
    }

    @Test func noiseFloorKeepsQuietRulesQuiet() async throws {
        let trace = try await Fixtures.analyzed()
        // HitchyCart has no Auto Layout or text-measurement problems.
        let rules = Set(trace.findings.map(\.ruleID))
        #expect(!rules.contains("UI-AUTOLAYOUT-THRASH"))
        #expect(!rules.contains("UI-TEXT-MEASUREMENT"))
        #expect(!rules.contains("MT-IMAGE-DECODE"))
    }
}

@Suite("Call tree transforms")
struct CallTreeTransformTests {
    @Test func appCodeOnlyKeepsTotalsAndDropsSystemFrames() async throws {
        let trace = try await Fixtures.analyzed()
        let tree = try #require(trace.callTree)
        let app = await LargeStack.run { tree.appCodeOnly() }
        #expect(abs(app.totalTimeMs - tree.totalTimeMs) < 0.001)
        var selfSum = 0.0
        var tiers = Set<FrameTier>()
        app.walk { node, ancestors in
            selfSum += node.selfTimeMs
            if ancestors.count >= 2 { tiers.insert(node.tier) }
        }
        // All sampled time is still accounted for somewhere in the reduced tree.
        let originalSelf = await LargeStack.run { () -> Double in
            var sum = 0.0
            tree.walk { node, _ in sum += node.selfTimeMs }
            return sum
        }
        #expect(abs(selfSum - originalSelf) < 0.5)
        #expect(tiers.isSubset(of: [.app, .thirdParty]))
        #expect(app.nodeCount < tree.nodeCount / 3)
    }
}
