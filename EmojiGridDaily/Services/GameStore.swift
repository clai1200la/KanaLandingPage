import Foundation

final class GameStore {
    private let userDefaults: UserDefaults
    private let key = "emojigrid.local.snapshot.v1"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    private(set) var snapshot: AppSnapshot

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        if
            let data = userDefaults.data(forKey: key),
            let decoded = try? decoder.decode(AppSnapshot.self, from: data)
        {
            snapshot = decoded
        } else {
            snapshot = .empty
        }
    }

    func record(for dateKey: String) -> DailyGameRecord? {
        snapshot.history[dateKey]
    }

    @discardableResult
    func recordAttempt(
        dateKey: String,
        puzzleID: String,
        puzzleIndex: Int,
        guess: String,
        outcome: GuessOutcome,
        maxAttempts: Int,
        now: Date,
        calendar: Calendar
    ) -> DailyGameRecord {
        var daily = snapshot.history[dateKey] ?? DailyGameRecord(
            dateKey: dateKey,
            puzzleID: puzzleID,
            puzzleIndex: puzzleIndex,
            attempts: [],
            isCompleted: false,
            isWin: false
        )

        guard !daily.isCompleted else {
            return daily
        }

        daily.attempts.append(GuessRecord(guess: guess, outcome: outcome, createdAt: now))

        if outcome == .correct {
            daily.isCompleted = true
            daily.isWin = true
            applyCompletion(for: daily, calendar: calendar)
        } else if daily.attempts.count >= maxAttempts {
            daily.isCompleted = true
            daily.isWin = false
            applyCompletion(for: daily, calendar: calendar)
        }

        snapshot.history[dateKey] = daily
        persist()
        return daily
    }

    func updateSettings(_ block: (inout LocalSettings) -> Void) {
        block(&snapshot.settings)
        persist()
    }

    func resetAll() {
        snapshot = .empty
        persist()
    }

    private func applyCompletion(for daily: DailyGameRecord, calendar: Calendar) {
        var stats = snapshot.stats
        stats.totalPlayed += 1

        if daily.isWin {
            stats.totalWins += 1

            let yesterday = calendar.date(byAdding: .day, value: -1, to: DateFormatting.date(from: daily.dateKey, calendar: calendar) ?? Date())
            let yesterdayKey = yesterday.map { DateFormatting.dateKey(for: $0, calendar: calendar) }
            let hadYesterdayWin = yesterdayKey.flatMap { snapshot.history[$0] }?.isWin ?? false
            stats.currentStreak = hadYesterdayWin ? (stats.currentStreak + 1) : 1
        } else {
            stats.currentStreak = 0
        }

        stats.bestStreak = max(stats.bestStreak, stats.currentStreak)

        let bucket = max(1, min(6, daily.attempts.count)) - 1
        stats.guessDistribution[bucket] += 1
        stats.lastCompletedDateKey = daily.dateKey

        snapshot.stats = stats
    }

    private func persist() {
        if let data = try? encoder.encode(snapshot) {
            userDefaults.set(data, forKey: key)
        }
    }
}
