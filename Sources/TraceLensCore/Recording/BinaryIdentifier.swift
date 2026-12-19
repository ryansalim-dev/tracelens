import CryptoKit
import Foundation

/// Identifies an app binary so two Results can tell whether they recorded the same build.
public enum BinaryIdentifier {
    /// The executable's Mach-O UUID (one per slice, comma-separated, for a universal
    /// binary), or `sha256:<hex>` of its contents when it has no `LC_UUID`. Nil when the
    /// file can't be read.
    public static func identify(executable: URL) -> String? {
        guard let data = try? Data(contentsOf: executable, options: .mappedIfSafe) else { return nil }
        let uuids = machOUUIDs(data)
        if !uuids.isEmpty { return uuids.joined(separator: ",") }
        return "sha256:" + SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }

    /// The `LC_UUID` of each Mach-O slice in `data`, in slice order, as uppercase UUID strings.
    static func machOUUIDs(_ data: Data) -> [String] {
        guard let magic = data.uint32(at: 0, bigEndian: true) else { return [] }
        switch magic {
        case 0xCAFE_BABE, 0xCAFE_BABF:  // FAT_MAGIC, FAT_MAGIC_64 (big-endian)
            let is64 = magic == 0xCAFE_BABF
            guard let count = data.uint32(at: 4, bigEndian: true), count < 64 else { return [] }
            let stride = is64 ? 32 : 20
            return (0..<Int(count)).compactMap { index -> String? in
                let entry = 8 + index * stride
                let offset: Int? = is64
                    ? data.uint64(at: entry + 8, bigEndian: true).map { Int(clamping: $0) }
                    : data.uint32(at: entry + 8, bigEndian: true).map { Int($0) }
                guard let offset, offset > 0, offset < data.count else { return nil }
                return thinUUID(data, base: offset)
            }
        default:
            return thinUUID(data, base: 0).map { [$0] } ?? []
        }
    }

    /// Reads `LC_UUID` from a little-endian Mach-O header at `base`.
    private static func thinUUID(_ data: Data, base: Int) -> String? {
        guard let magic = data.uint32(at: base, bigEndian: false) else { return nil }
        let headerSize: Int
        switch magic {
        case 0xFEED_FACF: headerSize = 32  // MH_MAGIC_64
        case 0xFEED_FACE: headerSize = 28  // MH_MAGIC
        default: return nil
        }
        guard let commandCount = data.uint32(at: base + 16, bigEndian: false) else { return nil }
        var cursor = base + headerSize
        for _ in 0..<min(commandCount, 4096) {
            guard let command = data.uint32(at: cursor, bigEndian: false),
                  let size = data.uint32(at: cursor + 4, bigEndian: false), size >= 8 else { return nil }
            if command == 0x1B {  // LC_UUID
                let start = data.startIndex + cursor + 8
                guard size >= 24, start + 16 <= data.endIndex else { return nil }
                let bytes = Array(data[start..<start + 16])
                return NSUUID(uuidBytes: bytes).uuidString
            }
            cursor += Int(size)
        }
        return nil
    }
}

private extension Data {
    func uint32(at offset: Int, bigEndian: Bool) -> UInt32? {
        guard offset >= 0, offset + 4 <= count else { return nil }
        let start = startIndex + offset
        let value = self[start..<start + 4].reduce(UInt32(0)) { $0 << 8 | UInt32($1) }
        return bigEndian ? value : value.byteSwapped
    }

    func uint64(at offset: Int, bigEndian: Bool) -> UInt64? {
        guard offset >= 0, offset + 8 <= count else { return nil }
        let start = startIndex + offset
        let value = self[start..<start + 8].reduce(UInt64(0)) { $0 << 8 | UInt64($1) }
        return bigEndian ? value : value.byteSwapped
    }
}
