import Foundation

final class PuzzleLoader {
    enum LoaderError: Error {
        case missingFile
        case decodeFailed
    }

    func loadPuzzles() throws -> [Puzzle] {
        guard let url = Bundle.main.url(forResource: "puzzles", withExtension: "json") else {
            throw LoaderError.missingFile
        }

        let data = try Data(contentsOf: url)
        let pack = try JSONDecoder().decode(PuzzlePack.self, from: data)
        guard !pack.puzzles.isEmpty else {
            throw LoaderError.decodeFailed
        }
        return pack.puzzles
    }
}
