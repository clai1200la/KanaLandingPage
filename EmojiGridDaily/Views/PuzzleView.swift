import SwiftUI

struct PuzzleView: View {
    @ObservedObject var viewModel: GameViewModel
    @State private var shareItem: ShareSheetItem?
    @State private var shareRenderer = ShareCardRenderer()

    var body: some View {
        VStack(spacing: 0) {
            header

            ScrollView {
                VStack(spacing: EGSpacing.xl) {
                    cluesBlock
                    attemptsBlock
                    inputBlock
                }
                .padding(EGSpacing.xl)
            }
        }
        .background(EGTheme.background.ignoresSafeArea())
        .sheet(isPresented: $viewModel.showResultSheet) {
            if let payload = viewModel.sharePayload() {
                ResultSheetView(
                    payload: payload,
                    shareAction: {
                        if let image = shareRenderer.render(payload: payload) {
                            shareItem = ShareSheetItem(items: [viewModel.shareText(from: payload), image])
                        } else {
                            shareItem = ShareSheetItem(items: [viewModel.shareText(from: payload)])
                        }
                    },
                    closeAction: { viewModel.showResultSheet = false }
                )
            }
        }
        .sheet(item: $shareItem) { item in
            ActivityView(items: item.items)
        }
        .onAppear {
            viewModel.refreshTodayState()
        }
    }

    private var header: some View {
        HStack {
            Text(viewModel.currentSelection.map { "Puzzle #\($0.dailyNumber)" } ?? "Puzzle")
                .font(.system(size: 22, weight: .heavy, design: .rounded))
                .foregroundStyle(EGTheme.primary)
            Spacer()
            if let record = viewModel.todayRecord {
                Text("\(record.attempts.count)/\(viewModel.maxAttempts)")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(EGTheme.textMuted)
            }
        }
        .padding(.horizontal, EGSpacing.xl)
        .padding(.top, EGSpacing.md)
    }

    private var cluesBlock: some View {
        VStack(spacing: EGSpacing.sm) {
            HStack(spacing: EGSpacing.sm) {
                ForEach(viewModel.currentSelection?.puzzle.emojiClues ?? [], id: \.self) { clue in
                    Text(clue)
                        .font(.system(size: 40))
                }
            }
            Text(viewModel.currentSelection?.puzzle.category.uppercased() ?? "")
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .tracking(1.3)
                .foregroundStyle(EGTheme.textMuted)
        }
        .frame(maxWidth: .infinity)
        .padding(EGSpacing.lg)
        .background(EGTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: EGRadius.md, style: .continuous))
    }

    private var attemptsBlock: some View {
        VStack(spacing: EGSpacing.xs) {
            ForEach(0..<viewModel.maxAttempts, id: \.self) { index in
                let attempt = viewModel.todayRecord?.attempts[safe: index]
                AttemptRow(index: index, guess: attempt?.guess, outcome: attempt?.outcome)
            }
        }
    }

    private var inputBlock: some View {
        VStack(spacing: EGSpacing.sm) {
            HStack(spacing: EGSpacing.sm) {
                TextField("Type your guess", text: $viewModel.guessText)
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled()
                    .padding(.horizontal, EGSpacing.md)
                    .frame(height: 52)
                    .background(EGTheme.surfaceHigh)
                    .clipShape(RoundedRectangle(cornerRadius: EGRadius.sm, style: .continuous))
                    .foregroundStyle(EGTheme.textPrimary)

                Button("GO") { viewModel.submitGuess() }
                    .font(.system(size: 14, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, EGSpacing.md)
                    .frame(height: 52)
                    .background(viewModel.canSubmit ? EGTheme.primaryDeep : EGTheme.surface)
                    .clipShape(RoundedRectangle(cornerRadius: EGRadius.sm, style: .continuous))
                    .disabled(!viewModel.canSubmit)
            }

            if let validationMessage = viewModel.validationMessage {
                Text(validationMessage)
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(EGTheme.warning)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}

private extension Collection {
    subscript(safe index: Index) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
