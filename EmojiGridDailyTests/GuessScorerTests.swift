import XCTest
@testable import EmojiGridDaily

final class GuessScorerTests: XCTestCase {
    private let scorer = GuessScorer()

    func testExactAcceptedAnswerReturnsCorrect() {
        let puzzle = Puzzle(
            id: "movie-night",
            emojiClues: ["🍿", "🎬"],
            category: "Movies",
            answer: "movie night",
            acceptedAnswers: ["movie night", "cinema night"],
            difficulty: 1
        )

        XCTAssertEqual(scorer.score(guess: "Cinema Night", puzzle: puzzle), .correct)
    }

    func testNearSpellingReturnsClose() {
        let puzzle = Puzzle(
            id: "movie-night",
            emojiClues: ["🍿", "🎬"],
            category: "Movies",
            answer: "movie night",
            acceptedAnswers: ["movie night"],
            difficulty: 1
        )

        XCTAssertEqual(scorer.score(guess: "movie nigt", puzzle: puzzle), .close)
    }

    func testUnrelatedGuessReturnsWrong() {
        let puzzle = Puzzle(
            id: "movie-night",
            emojiClues: ["🍿", "🎬"],
            category: "Movies",
            answer: "movie night",
            acceptedAnswers: ["movie night"],
            difficulty: 1
        )

        XCTAssertEqual(scorer.score(guess: "purple elephant", puzzle: puzzle), .wrong)
    }
}
