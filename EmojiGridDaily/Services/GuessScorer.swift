import Foundation

struct GuessScorer {
    func score(guess: String, puzzle: Puzzle) -> GuessOutcome {
        let normalizedGuess = normalize(guess)
        guard !normalizedGuess.isEmpty else { return .wrong }

        let accepted = normalizedAcceptedAnswers(for: puzzle)
        if accepted.contains(normalizedGuess) {
            return .correct
        }

        if isClose(normalizedGuess, acceptedAnswers: accepted) {
            return .close
        }

        return .wrong
    }

    private func normalizedAcceptedAnswers(for puzzle: Puzzle) -> [String] {
        var answers = puzzle.acceptedAnswers
        answers.append(puzzle.answer)
        return Array(Set(answers.map(normalize))).filter { !$0.isEmpty }
    }

    private func isClose(_ guess: String, acceptedAnswers: [String]) -> Bool {
        for answer in acceptedAnswers {
            let distance = levenshteinDistance(guess, answer)
            if distance <= 2 {
                return true
            }

            let overlap = tokenOverlap(lhs: guess, rhs: answer)
            if overlap >= 0.5 {
                return true
            }
        }
        return false
    }

    private func tokenOverlap(lhs: String, rhs: String) -> Double {
        let leftTokens = Set(lhs.split(separator: " ").map(String.init))
        let rightTokens = Set(rhs.split(separator: " ").map(String.init))
        guard !leftTokens.isEmpty, !rightTokens.isEmpty else { return 0 }

        let intersection = leftTokens.intersection(rightTokens).count
        let union = leftTokens.union(rightTokens).count
        guard union > 0 else { return 0 }
        return Double(intersection) / Double(union)
    }

    private func normalize(_ input: String) -> String {
        input
            .folding(options: [.caseInsensitive, .diacriticInsensitive], locale: .current)
            .lowercased()
            .replacingOccurrences(of: "[^a-z0-9 ]", with: " ", options: .regularExpression)
            .replacingOccurrences(of: "\\s+", with: " ", options: .regularExpression)
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func levenshteinDistance(_ lhs: String, _ rhs: String) -> Int {
        let left = Array(lhs)
        let right = Array(rhs)

        if left.isEmpty { return right.count }
        if right.isEmpty { return left.count }

        var matrix = Array(repeating: Array(repeating: 0, count: right.count + 1), count: left.count + 1)

        for i in 0...left.count { matrix[i][0] = i }
        for j in 0...right.count { matrix[0][j] = j }

        for i in 1...left.count {
            for j in 1...right.count {
                let cost = left[i - 1] == right[j - 1] ? 0 : 1
                matrix[i][j] = min(
                    matrix[i - 1][j] + 1,
                    matrix[i][j - 1] + 1,
                    matrix[i - 1][j - 1] + cost
                )
            }
        }

        return matrix[left.count][right.count]
    }
}
