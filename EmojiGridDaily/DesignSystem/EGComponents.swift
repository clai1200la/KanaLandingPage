import SwiftUI

struct EGPrimaryButton: View {
    let title: String
    var isDisabled: Bool = false
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .textCase(.uppercase)
                .tracking(1.2)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(
                    LinearGradient(
                        colors: [EGTheme.primary, EGTheme.primaryDeep],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(Capsule())
        }
        .disabled(isDisabled)
        .opacity(isDisabled ? 0.5 : 1)
    }
}

struct StreakJewel: View {
    let streak: Int

    var body: some View {
        VStack(spacing: 4) {
            Text("🔥")
                .font(.system(size: 30))
            Text("\(streak)")
                .font(.system(size: 34, weight: .heavy, design: .rounded))
                .foregroundStyle(EGTheme.textPrimary)
            Text("DAY STREAK")
                .font(.system(size: 11, weight: .bold, design: .rounded))
                .tracking(1.2)
                .foregroundStyle(EGTheme.secondary)
        }
        .padding(.vertical, EGSpacing.lg)
        .frame(maxWidth: .infinity)
        .background(EGTheme.surfaceHigh)
        .clipShape(RoundedRectangle(cornerRadius: EGRadius.lg, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: EGRadius.lg, style: .continuous)
                .stroke(EGTheme.primary.opacity(0.25), lineWidth: 1)
        )
    }
}

struct StatCard: View {
    let label: String
    let value: String
    var accent: Color = EGTheme.primary

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label.uppercased())
                .font(.system(size: 11, weight: .bold, design: .rounded))
                .tracking(1)
                .foregroundStyle(EGTheme.textMuted)
            Text(value)
                .font(.system(size: 30, weight: .heavy, design: .rounded))
                .foregroundStyle(accent)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(EGSpacing.md)
        .background(EGTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: EGRadius.md, style: .continuous))
    }
}

struct AttemptRow: View {
    let index: Int
    let guess: String?
    let outcome: GuessOutcome?

    private var rowColor: Color {
        switch outcome {
        case .correct:
            return EGTheme.success.opacity(0.26)
        case .close:
            return EGTheme.warning.opacity(0.26)
        case .wrong:
            return EGTheme.surfaceHigh
        case .none:
            return EGTheme.surface
        }
    }

    var body: some View {
        HStack(spacing: EGSpacing.sm) {
            Text("\(index + 1)")
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .foregroundStyle(EGTheme.textMuted)
                .frame(width: 20)

            Text(guess?.isEmpty == false ? guess! : "")
                .font(.system(size: 17, weight: .bold, design: .rounded))
                .foregroundStyle(EGTheme.textPrimary)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)

            if let outcome {
                Circle()
                    .fill(statusColor(outcome))
                    .frame(width: 12, height: 12)
            }
        }
        .padding(.horizontal, EGSpacing.md)
        .frame(height: 48)
        .background(rowColor)
        .clipShape(RoundedRectangle(cornerRadius: EGRadius.sm, style: .continuous))
    }

    private func statusColor(_ outcome: GuessOutcome) -> Color {
        switch outcome {
        case .correct:
            return EGTheme.success
        case .close:
            return EGTheme.warning
        case .wrong:
            return EGTheme.textMuted.opacity(0.5)
        }
    }
}
