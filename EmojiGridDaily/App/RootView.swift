import SwiftUI

struct RootView: View {
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        TabView(selection: $viewModel.activeTab) {
            HomeView(viewModel: viewModel)
                .tabItem { Label("Home", systemImage: "house") }
                .tag(GameViewModel.AppTab.home)

            PuzzleView(viewModel: viewModel)
                .tabItem { Label("Play", systemImage: "gamecontroller") }
                .tag(GameViewModel.AppTab.play)

            StatsView(viewModel: viewModel)
                .tabItem { Label("Stats", systemImage: "chart.bar") }
                .tag(GameViewModel.AppTab.stats)

            SettingsView(viewModel: viewModel)
                .tabItem { Label("Settings", systemImage: "gearshape") }
                .tag(GameViewModel.AppTab.settings)
        }
        .tint(EGTheme.primary)
        .preferredColorScheme(.dark)
    }
}
