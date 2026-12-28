@testable import TelegramStart
import XCTest

final class CrystalWinLinkTests: XCTestCase {
    func testTheAccentOfTheLookIsRead() {
        XCTAssertEqual(CrystalWinLink.accent(in: "[bar]\r\naccent = \"#111111\"\r\n[look]\r\ntheme = \"dark\"\r\naccent = \"#facc15\"\r\n"), "#FACC15")
    }

    func testAnAccentThatFollowsTheWallpaperOrWindowsIsLeftOut() {
        for value in ["", "windows", "#12345", "#zzzzzz"] { XCTAssertNil(CrystalWinLink.accent(in: "[look]\naccent = \"\(value)\"\n")) }
        XCTAssertNil(CrystalWinLink.accent(in: "[bar]\naccent = \"#facc15\"\n"))
    }
}
