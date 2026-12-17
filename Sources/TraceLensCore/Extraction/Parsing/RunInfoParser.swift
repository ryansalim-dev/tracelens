import Foundation

/// Metadata for one run, from `xctrace export --toc`.
public struct TraceRunInfo: Sendable, Codable, Hashable {
    public var runNumber: Int
    public var runName: String?
    public var durationSeconds: Double?
    public var templateName: String?
    public var endReason: String?
    public var devicePlatform: String?
    public var deviceName: String?
    public var deviceModel: String?
    public var deviceOSVersion: String?
    /// The traced (launched or attached) process, when the recording targeted one.
    public var targetProcessName: String?
    public var targetProcessPID: Int?
    /// Path of the target's app bundle or executable.
    public var targetProcessPath: String?

    public init(runNumber: Int) { self.runNumber = runNumber }

    public var isSimulator: Bool { devicePlatform?.localizedCaseInsensitiveContains("Simulator") == true }
}

public enum RunInfoParser {
    public static func parse(_ xml: String) -> [TraceRunInfo] {
        let delegate = Delegate()
        let parser = XMLParser(data: Data(xml.utf8))
        parser.delegate = delegate
        parser.parse()
        return delegate.runs
    }

    private final class Delegate: NSObject, XMLParserDelegate {
        var runs: [TraceRunInfo] = []
        private var current: TraceRunInfo?
        private var text = ""
        private var inTarget = false
        private var processPaths: [String: String] = [:]

        func parser(_ parser: XMLParser, didStartElement name: String, namespaceURI: String?, qualifiedName: String?, attributes: [String: String] = [:]) {
            text = ""
            switch name {
            case "run":
                current = TraceRunInfo(runNumber: Int(attributes["number"] ?? "") ?? runs.count + 1)
                current?.runName = attributes["name"]
                processPaths = [:]
            case "target": inTarget = true
            case "device" where inTarget:
                current?.devicePlatform = attributes["platform"]
                current?.deviceName = attributes["name"]
                current?.deviceModel = attributes["model"]
                current?.deviceOSVersion = attributes["os-version"]
            case "process":
                if inTarget {
                    current?.targetProcessName = attributes["name"]
                    current?.targetProcessPID = attributes["pid"].flatMap { Int($0) }
                } else if let pid = attributes["pid"], let path = attributes["path"] {
                    processPaths[pid] = path
                }
            default: break
            }
        }

        func parser(_ parser: XMLParser, foundCharacters string: String) { text += string }

        func parser(_ parser: XMLParser, didEndElement name: String, namespaceURI: String?, qualifiedName: String?) {
            let value = text.trimmingCharacters(in: .whitespacesAndNewlines)
            switch name {
            case "target": inTarget = false
            case "duration": current?.durationSeconds = Double(value)
            case "template-name": current?.templateName = value
            case "end-reason": current?.endReason = value
            case "run":
                if var run = current {
                    if let pid = run.targetProcessPID { run.targetProcessPath = processPaths["\(pid)"] }
                    runs.append(run)
                }
                current = nil
            default: break
            }
            text = ""
        }
    }
}
