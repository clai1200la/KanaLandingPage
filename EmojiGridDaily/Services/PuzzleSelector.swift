import Foundation

struct PuzzleSelector {
    let calendar: Calendar
    let anchorDate: Date

    init(calendar: Calendar = .current, anchorDate: Date = Date(timeIntervalSince1970: 1_704_067_200)) {
        self.calendar = calendar
        self.anchorDate = anchorDate
    }

    func selection(for date: Date, puzzles: [Puzzle]) -> PuzzleSelection {
        precondition(!puzzles.isEmpty, "Puzzle pack must not be empty")

        let dayIndex = max(0, calendar.dateComponents([.day], from: calendar.startOfDay(for: anchorDate), to: calendar.startOfDay(for: date)).day ?? 0)
        let puzzleIndex = dayIndex % puzzles.count
        let dailyNumber = dayIndex + 1
        let dateKey = DateFormatting.dateKey(for: date, calendar: calendar)
        return PuzzleSelection(
            puzzle: puzzles[puzzleIndex],
            puzzleIndex: puzzleIndex,
            dailyNumber: dailyNumber,
            dateKey: dateKey
        )
    }
}
