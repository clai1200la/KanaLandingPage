import SwiftUI

struct SettingsView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: EGSpacing.xl) {
                Text("Settings")
                    .font(.system(size: 34, weight: .heavy, design: .rounded))
                    .foregroundStyle(EGTheme.textPrimary)

                settingsToggle(
                    title: "Haptic Feedback",
                    subtitle: "Play tap and result feedback",
                    isOn: Binding(
                        get: { viewModel.settings.hapticsEnabled },
                        set: viewModel.updateHaptics
                    )
                )

                settingsToggle(
                    title: "Sound Effects",
                    subtitle: "Optional short UI sounds",
                    isOn: Binding(
                        get: { viewModel.settings.soundEnabled },
                        set: viewModel.updateSound
                    )
                )

                Button(role: .destructive) {
                    viewModel.clearData()
                } label: {
                    Text("Clear Local Data")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                }
                .buttonStyle(.borderedProminent)
                .tint(EGTheme.danger)

                Text("EmojiGrid Daily MVP")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(EGTheme.textMuted)
            }
            .padding(EGSpacing.xl)
        }
        .background(EGTheme.background.ignoresSafeArea())
    }

    private func settingsToggle(title: String, subtitle: String, isOn: Binding<Bool>) -> some View {
        VStack(alignment: .leading, spacing: EGSpacing.xs) {
            Toggle(isOn: isOn) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(EGTheme.textPrimary)
                    Text(subtitle)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundStyle(EGTheme.textMuted)
                }
            }
            .tint(EGTheme.primary)
        }
        .padding(EGSpacing.md)
        .background(EGTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: EGRadius.md, style: .continuous))
    }
}
