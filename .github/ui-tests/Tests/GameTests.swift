import XCTest

final class GameTests: AppTestCase {
    func testPlaysAGame() throws {
        waitFor(app.buttons["Start"])
        app.buttons["Start"].tap()
        // The fruit moves twice a second, so tap one place of the board until it comes there.
        let board = app.windows.firstMatch
        for tap in 0..<12 {
            let column = [0.2, 0.5, 0.8][tap % 3]
            board.coordinate(withNormalizedOffset: CGVector(dx: column, dy: 0.42)).tap()
            if tap == 6 { try screenshot("game") }
        }
        waitFor(app.buttons["Play again"], timeout: 40)
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH %@", "Time's up!")).firstMatch.exists)
        try screenshot("over")
    }
}
