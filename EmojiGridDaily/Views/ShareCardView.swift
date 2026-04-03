import SwiftUI

struct ShareCardView: View {
    let payload: ShareCardPayload

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [EGTheme.background, EGTheme.surfaceHigh],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(alignment: .leading, spacing: EGSpacing.lg) {
                VStack(alignment: .leading, spacing: EGSpacing.xs) {
                    Text("EMOJIGRID DAILY")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .tracking(1.4)
                        .foregroundStyle(EGTheme.secondary)
                    Text("#\(payload.puzzleNumber)")
                        .font(.system(size: 38, weight: .black, design: .rounded))
                        .foregroundStyle(EGTheme.textPrimary)
                }

                Text(payload.isWin ? "Solved in \(payload.attemptsUsed)/\(payload.maxAttempts)" : "No solve today")
                    .font(.system(size: 19, weight: .bold, design: .rounded))
                    .foregroundStyle(EGTheme.textPrimary)

                VStack(alignment: .leading, spacing: 8) {
                    ForEach(0..<payload.maxAttempts, id: \.self) { idx in
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill(colorFor(index: idx))
                            .frame(height: 20)
                    }
                }

                Spacer()

                HStack {
                    Text("🔥 \(payload.streak) day streak")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(EGTheme.textPrimary)
                    Spacer()
                    Text("Spoiler Free")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(EGTheme.textMuted)
                }
            }
            .padding(EGSpacing.xl)
        }
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
    }

    private func colorFor(index: Int) -> Color {
        guard index < payload.outcomes.count else { return EGTheme.surface }
        switch payload.outcomes[index] {
        case .correct:
            return EGTheme.success
        case .close:
            return EGTheme.warning
        case .wrong:
            return EGTheme.surface
        }
    }
}
