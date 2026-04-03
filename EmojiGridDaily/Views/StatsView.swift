import SwiftUI

struct StatsView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: EGSpacing.md) {
                Text("Your Daily Pulse")
                    .font(.system(size: 34, weight: .heavy, design: .rounded))
                    .foregroundStyle(EGTheme.textPrimary)

                HStack(spacing: EGSpacing.sm) {
                    StatCard(label: "Current Streak", value: "\(viewModel.stats.currentStreak)", accent: EGTheme.secondary)
                    StatCard(label: "Best Streak", value: "\(viewModel.stats.bestStreak)", accent: EGTheme.primary)
                }

                HStack(spacing: EGSpacing.sm) {
                    StatCard(label: "Played", value: "\(viewModel.stats.totalPlayed)", accent: EGTheme.textPrimary)
                    StatCard(label: "Win Rate", value: "\(Int(viewModel.stats.winRate * 100))%", accent: EGTheme.warning)
                }

                Text("Guess Distribution")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(EGTheme.textPrimary)
                    .padding(.top, EGSpacing.md)

                VStack(spacing: EGSpacing.xs) {
                    ForEach(Array(viewModel.stats.guessDistribution.enumerated()), id: \.offset) { index, value in
                        HStack(spacing: EGSpacing.sm) {
                            Text("\(index + 1)")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundStyle(EGTheme.textMuted)
                                .frame(width: 20)

                            GeometryReader { geo in
                                let maxValue = max(1, viewModel.stats.guessDistribution.max() ?? 1)
                                let width = geo.size.width * CGFloat(value) / CGFloat(maxValue)
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(EGTheme.surface)
                                        .frame(height: 22)
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(EGTheme.primary)
                                        .frame(width: max(8, width), height: 22)
                                }
                            }
                            .frame(height: 22)

                            Text("\(value)")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundStyle(EGTheme.textPrimary)
                                .frame(width: 24)
                        }
                    }
                }
            }
            .padding(EGSpacing.xl)
        }
        .background(EGTheme.background.ignoresSafeArea())
    }
}
