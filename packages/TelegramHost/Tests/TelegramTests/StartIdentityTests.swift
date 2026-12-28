@testable import TelegramStart
import XCTest

final class StartIdentityTests: XCTestCase {
    func testTheProgramIsNotLoomDesktopAndKnowsItsEarlierId() {
        XCTAssertEqual(StartIdentity.name, "CrystalTG")
        XCTAssertNotEqual(StartIdentity.id, StartIdentity.earlierID)
        XCTAssertEqual(StartIdentity.earlierID, "CNNB.CrystalTG.Preview")
    }

    func testTheIdIsAValidAppUserModelId() {
        XCTAssertLessThanOrEqual(StartIdentity.id.count, 128)
        XCTAssertFalse(StartIdentity.id.contains(" "))
        XCTAssertTrue(StartIdentity.id.contains("."))
    }
}
