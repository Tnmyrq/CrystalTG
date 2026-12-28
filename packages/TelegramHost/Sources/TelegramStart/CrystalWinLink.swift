import Foundation

enum CrystalWinLink {
    static var settings: URL? {
        #if os(Windows)
        FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first?.appendingPathComponent("CrystalWin/config.toml")
        #else
        nil
        #endif
    }

    static func accent() -> String? {
        guard let settings, let size = (try? FileManager.default.attributesOfItem(atPath: settings.path))?[.size] as? NSNumber, size.intValue < 1 << 20,
              let text = try? String(contentsOf: settings, encoding: .utf8) else { return nil }
        return accent(in: text)
    }

    static func accent(in text: String) -> String? {
        var section = ""
        for line in text.split(whereSeparator: \.isNewline).map({ $0.trimmingCharacters(in: .whitespaces) }) {
            if line.hasPrefix("[") { section = line }
            guard section == "[look]", let equals = line.firstIndex(of: "="), line[..<equals].trimmingCharacters(in: .whitespaces) == "accent" else { continue }
            let value = line[line.index(after: equals)...].trimmingCharacters(in: CharacterSet(charactersIn: " \"'#"))
            return value.count == 6 && value.allSatisfy(\.isHexDigit) ? "#" + value.uppercased() : nil
        }
        return nil
    }
}
