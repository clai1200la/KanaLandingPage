import Foundation
import SwiftUI

@MainActor
final class GameViewModel: ObservableObject {
    enum AppTab: Hashable {
        case home
        case play
        case stats
        case settings
    }

    private let puzzleLoader: PuzzleLoader
    private let puzzleSelector: PuzzleSelector
    private let scorer: GuessScorer
    private let store: GameStore

    @Published var activeTab: AppTab = .home
    @Published var puzzles: [Puzzle] = []
    @Published var currentSelection: PuzzleSelection?
    @Published var todayRecord: DailyGameRecord?
    @Published var guessText: String = ""
    @Published var showResultSheet = false
    @Published var validationMessage: String?
    @Published var settings: LocalSettings

    let maxAttempts = 6

    init(
        puzzleLoader: PuzzleLoader = PuzzleLoader(),
        puzzleSelector: PuzzleSelector = PuzzleSelector(),
        scorer: GuessScorer = GuessScorer(),
        store: GameStore = GameStore()
    ) {
        self.puzzleLoader = puzzleLoader
        self.puzzleSelector = puzzleSelector
        self.scorer = scorer
        self.store = store
        self.settings = store.snapshot.settings

        loadPuzzles()
        refreshTodayState()
    }

    var stats: PlayerStats {
        store.snapshot.stats
    }

    var canSubmit: Bool {
        guard let todayRecord else { return false }
        let trimmed = guessText.trimmingCharacters(in: .whitespacesAndNewlines)
        return !trimmed.isEmpty && !todayRecord.isCompleted && todayRecord.attempts.count < maxAttempts
    }

    var countdownText: String {
        let calendar = puzzleSelector.calendar
        let now = Date()
        guard let nextMidnight = calendar.date(byAdding: .day, value: 1, to: calendar.startOfDay(for: now)) else {
            return "Tomorrow"
        }

        let comps = calendar.dateComponents([.hour, .minute], from: now, to: nextMidnight)
        let hours = max(0, comps.hour ?? 0)
        let minutes = max(0, comps.minute ?? 0)
        return "Next puzzle in \(hours)h \(minutes)m"
    }

    func playToday() {
        activeTab = .play
    }

    func refreshTodayState() {
        guard !puzzles.isEmpty else { return }
        let selection = puzzleSelector.selection(for: Date(), puzzles: puzzles)
        currentSelection = selection
        todayRecord = store.record(for: selection.dateKey) ?? DailyGameRecord(
            dateKey: selection.dateKey,
            puzzleID: selection.puzzle.id,
            puzzleIndex: selection.puzzleIndex,
            attempts: [],
            isCompleted: false,
            isWin: false
        )
    }

    func submitGuess() {
        validationMessage = nil
        guard let selection = currentSelection, let todayRecord else { return }

        let guess = guessText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard guess.count >= 2 else {
            validationMessage = "Guess must be at least 2 characters."
            return
        }

        guard !todayRecord.isCompleted else { return }

        let outcome = scorer.score(guess: guess, puzzle: selection.puzzle)
        let updated = store.recordAttempt(
            dateKey: selection.dateKey,
            puzzleID: selection.puzzle.id,
            puzzleIndex: selection.puzzleIndex,
            guess: guess,
            outcome: outcome,
            maxAttempts: maxAttempts,
            now: Date(),
            calendar: puzzleSelector.calendar
        )

        self.todayRecord = updated
        guessText = ""

        if updated.isCompleted {
            showResultSheet = true
        }
    }

    func updateHaptics(_ enabled: Bool) {
        store.updateSettings { $0.hapticsEnabled = enabled }
        settings = store.snapshot.settings
    }

    func updateSound(_ enabled: Bool) {
        store.updateSettings { $0.soundEnabled = enabled }
        settings = store.snapshot.settings
    }

    func clearData() {
        store.resetAll()
        settings = store.snapshot.settings
        refreshTodayState()
    }

    func sharePayload() -> ShareCardPayload? {
        guard let selection = currentSelection, let todayRecord, todayRecord.isCompleted else { return nil }

        return ShareCardPayload(
            puzzleNumber: selection.dailyNumber,
            attemptsUsed: todayRecord.attemptsUsed,
            maxAttempts: maxAttempts,
            outcomes: todayRecord.attempts.map(\.outcome),
            isWin: todayRecord.isWin,
            streak: store.snapshot.stats.currentStreak,
            solution: selection.puzzle.answer
        )
    }

    func shareText(from payload: ShareCardPayload) -> String {
        let status = payload.isWin ? "Solved" : "Missed"
        return "EmojiGrid Daily #\(payload.puzzleNumber) • \(status) • \(payload.attemptsUsed)/\(payload.maxAttempts)\n\(payload.progressLine)"
    }

    private func loadPuzzles() {
        do {
            puzzles = try puzzleLoader.loadPuzzles()
        } catch {
            puzzles = []
            validationMessage = "Unable to load puzzle pack."
        }
    }
}
