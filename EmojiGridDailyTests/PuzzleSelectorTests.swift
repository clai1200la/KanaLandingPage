import XCTest
@testable import EmojiGridDaily

final class PuzzleSelectorTests: XCTestCase {
    func testSelectionIsDeterministicForSameDate() {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!

        let anchor = Date(timeIntervalSince1970: 1_704_067_200) // 2024-01-01 00:00:00 UTC
        let selector = PuzzleSelector(calendar: calendar, anchorDate: anchor)
        let puzzles = makePuzzles(count: 5)
        let date = Date(timeIntervalSince1970: 1_735_776_000) // 2025-01-01 00:00:00 UTC

        let first = selector.selection(for: date, puzzles: puzzles)
        let second = selector.selection(for: date, puzzles: puzzles)

        XCTAssertEqual(first.puzzleIndex, second.puzzleIndex)
        XCTAssertEqual(first.dailyNumber, second.dailyNumber)
        XCTAssertEqual(first.dateKey, second.dateKey)
    }

    func testSelectionWrapsByPuzzleCount() {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!

        let anchor = Date(timeIntervalSince1970: 1_704_067_200)
        let selector = PuzzleSelector(calendar: calendar, anchorDate: anchor)
        let puzzles = makePuzzles(count: 3)

        let day3 = calendar.date(byAdding: .day, value: 3, to: anchor)!
        let selection = selector.selection(for: day3, puzzles: puzzles)

        XCTAssertEqual(selection.puzzleIndex, 0)
        XCTAssertEqual(selection.dailyNumber, 4)
    }

    private func makePuzzles(count: Int) -> [Puzzle] {
        (0..<count).map {
            Puzzle(
                id: "puzzle-\($0)",
                emojiClues: ["🧩"],
                category: "Test",
                answer: "answer \($0)",
                acceptedAnswers: ["answer \($0)"],
                difficulty: 1
            )
        }
    }
}
