import Foundation

enum GuessOutcome: String, Codable, CaseIterable {
    case correct
    case close
    case wrong

    var shareSquare: String {
        switch self {
        case .correct:
            return "🟩"
        case .close:
            return "🟨"
        case .wrong:
            return "⬛"
        }
    }
}

struct GuessRecord: Codable, Hashable {
    let guess: String
    let outcome: GuessOutcome
    let createdAt: Date
}

struct DailyGameRecord: Codable {
    let dateKey: String
    let puzzleID: String
    let puzzleIndex: Int
    var attempts: [GuessRecord]
    var isCompleted: Bool
    var isWin: Bool

    var attemptsUsed: Int {
        attempts.count
    }
}

struct LocalSettings: Codable {
    var hapticsEnabled: Bool
    var soundEnabled: Bool

    static let `default` = LocalSettings(hapticsEnabled: true, soundEnabled: false)
}

struct PlayerStats: Codable {
    var currentStreak: Int
    var bestStreak: Int
    var totalPlayed: Int
    var totalWins: Int
    var guessDistribution: [Int]
    var lastCompletedDateKey: String?

    static let empty = PlayerStats(
        currentStreak: 0,
        bestStreak: 0,
        totalPlayed: 0,
        totalWins: 0,
        guessDistribution: Array(repeating: 0, count: 6),
        lastCompletedDateKey: nil
    )

    var winRate: Double {
        guard totalPlayed > 0 else { return 0 }
        return Double(totalWins) / Double(totalPlayed)
    }
}

struct AppSnapshot: Codable {
    var history: [String: DailyGameRecord]
    var stats: PlayerStats
    var settings: LocalSettings

    static let empty = AppSnapshot(history: [:], stats: .empty, settings: .default)
}

struct ShareCardPayload {
    let puzzleNumber: Int
    let attemptsUsed: Int
    let maxAttempts: Int
    let outcomes: [GuessOutcome]
    let isWin: Bool
    let streak: Int
    let solution: String

    var progressLine: String {
        let used = outcomes.map(\.shareSquare).joined()
        let remaining = String(repeating: "⬜", count: max(0, maxAttempts - outcomes.count))
        return used + remaining
    }
}
