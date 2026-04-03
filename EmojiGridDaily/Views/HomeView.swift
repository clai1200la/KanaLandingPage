import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: EGSpacing.xl) {
                VStack(spacing: EGSpacing.sm) {
                    Text("SEASON ONE")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .tracking(2)
                        .foregroundStyle(EGTheme.secondary)

                    Text("EmojiGrid Daily")
                        .font(.system(size: 38, weight: .black, design: .rounded))
                        .foregroundStyle(EGTheme.textPrimary)

                    if let number = viewModel.currentSelection?.dailyNumber {
                        Text("Puzzle #\(number)")
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundStyle(EGTheme.primary)
                    }
                }

                StreakJewel(streak: viewModel.stats.currentStreak)

                EGPrimaryButton(title: "Play Today") {
                    viewModel.playToday()
                }

                Text(viewModel.countdownText)
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundStyle(EGTheme.textMuted)
                    .padding(.horizontal, EGSpacing.md)
                    .padding(.vertical, EGSpacing.xs)
                    .background(EGTheme.surface)
                    .clipShape(Capsule())
            }
            .padding(EGSpacing.xl)
        }
        .background(EGTheme.background.ignoresSafeArea())
    }
}
