import SwiftUI

struct ResultSheetView: View {
    let payload: ShareCardPayload
    let shareAction: () -> Void
    let closeAction: () -> Void

    var body: some View {
        VStack(spacing: EGSpacing.xl) {
            Capsule()
                .fill(EGTheme.textMuted.opacity(0.3))
                .frame(width: 50, height: 5)
                .padding(.top, 8)

            Text(payload.isWin ? "Puzzle Solved" : "Out of Attempts")
                .font(.system(size: 32, weight: .heavy, design: .rounded))
                .foregroundStyle(EGTheme.textPrimary)

            Text("\(payload.attemptsUsed)/\(payload.maxAttempts) attempts")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundStyle(EGTheme.primary)

            Text("🔥 Streak: \(payload.streak)")
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundStyle(EGTheme.textMuted)

            if !payload.isWin {
                VStack(spacing: EGSpacing.xs) {
                    Text("Answer")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .tracking(1.0)
                        .foregroundStyle(EGTheme.textMuted)
                    Text(payload.solution)
                        .font(.system(size: 24, weight: .heavy, design: .rounded))
                        .foregroundStyle(EGTheme.primary)
                }
            }

            EGPrimaryButton(title: "Share Result", action: shareAction)
            Button("Close", action: closeAction)
                .font(.system(size: 15, weight: .bold, design: .rounded))
                .foregroundStyle(EGTheme.textMuted)
                .padding(.bottom, EGSpacing.md)
        }
        .padding(.horizontal, EGSpacing.xl)
        .background(EGTheme.background)
        .presentationDetents([.height(payload.isWin ? 380 : 430)])
    }
}
