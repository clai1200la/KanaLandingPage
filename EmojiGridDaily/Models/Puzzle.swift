import Foundation

struct Puzzle: Codable, Identifiable, Hashable {
    let id: String
    let emojiClues: [String]
    let category: String
    let answer: String
    let acceptedAnswers: [String]
    let difficulty: Int
}

struct PuzzlePack: Codable {
    let version: Int
    let puzzles: [Puzzle]
}

struct PuzzleSelection {
    let puzzle: Puzzle
    let puzzleIndex: Int
    let dailyNumber: Int
    let dateKey: String
}
