import ArgumentParser
import Foundation
import TraceLensCore

/// Shared `--repo` option, and how `prompt` and `export` pick the Source Root.
struct SourceRootOptions: ParsableArguments {
    @Option(name: .customLong("repo"), help: ArgumentHelp(
        "The Source Root to attach snippets from. Saved to settings for the Result's process.",
        discussion: "Without it, the saved Source Root is used; if none is saved, the enclosing git repository of the working directory is used and saved.",
        valueName: "path"))
    var path: String?
}

extension CommandContext {
    /// Loads a stored Result and its analyzed trace, or fails with `resultNotFound`.
    func loadResult(_ id: String) async throws -> (record: TraceResultRecord, trace: AnalyzedTrace) {
        let store = try openStore()
        guard let record = try await store.record(id) else {
            throw CLIError(code: .resultNotFound, message: "No Result with id \(id). Run `tracelens list` to see stored Results.")
        }
        guard let trace = try await store.digest(record.resultID) else {
            throw CLIError(code: .resultNotFound, message: "The data for Result \(record.resultID) is missing. Re-run `tracelens analyze \(record.tracePath)`.")
        }
        return (record, trace)
    }

    /// Settings with the Source Root for the trace's process decided: `--repo` wins and is saved;
    /// otherwise a saved Source Root is kept; otherwise the working directory's git repository is
    /// saved. Outside a repository with nothing saved, the settings come back unchanged (no snippets).
    func settingsWithSourceRoot(for trace: AnalyzedTrace, options: SourceRootOptions) throws -> TraceLensSettings {
        let paths = dependencies.paths
        var settings = TraceLensSettings.load(from: paths)
        guard let process = trace.processName else {
            if options.path != nil {
                throw CLIError(code: .usage, message: "This Result has no process name, so --repo can't be saved for it.")
            }
            return settings
        }

        let root: URL
        if let path = options.path {
            let url = resolve(path: path)
            var isDirectory: ObjCBool = false
            guard FileManager.default.fileExists(atPath: url.path, isDirectory: &isDirectory), isDirectory.boolValue else {
                throw CLIError(code: .usage, message: "No folder at \(url.path).")
            }
            root = url
        } else if settings.repoRoots[process] != nil {
            return settings
        } else if let detected = SourceRootDetector.enclosingGitRepository(of: dependencies.workingDirectory) {
            root = detected
        } else {
            return settings
        }

        if settings.repoRoots[process] != root.path {
            settings.repoRoots[process] = root.path
            try settings.save(to: paths)
        }
        return settings
    }
}

/// Parses `--finding`: a 1-based rank as `show` numbers them, or a Finding id.
enum FindingSelector {
    static func find(_ value: String, in trace: AnalyzedTrace, resultID: String) throws -> (rank: Int, finding: RankedFinding) {
        if let rank = Int(value) {
            guard trace.findings.indices.contains(rank - 1) else {
                let range = trace.findings.isEmpty ? "it has no Findings" : "pick 1–\(trace.findings.count)"
                throw CLIError(code: .usage, message: "Result \(resultID) has no Finding #\(rank); \(range). Run `tracelens show \(resultID)`.")
            }
            return (rank, trace.findings[rank - 1])
        }
        guard let index = trace.findings.firstIndex(where: { $0.id == value }) else {
            throw CLIError(code: .usage, message: "Result \(resultID) has no Finding with id \(value). Run `tracelens show \(resultID)`.")
        }
        return (index + 1, trace.findings[index])
    }
}
