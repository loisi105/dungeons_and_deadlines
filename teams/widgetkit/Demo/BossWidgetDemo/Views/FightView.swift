import SwiftUI

/// The app's only screen: the dragon on top, the buttons below.
struct FightView: View {
    @State private var viewModel = FightViewModel()
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        VStack(spacing: 24) {
            // Redraws every second, so the phase changes while you watch.
            TimelineView(.periodic(from: .now, by: 1)) { _ in
                FightStatusView(state: viewModel.state, date: .now)
            }
            FightControlsView(viewModel: viewModel)
            Text("Add the Boss widget to your Home Screen.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
        .onChange(of: scenePhase) {
            // The widget may have attacked while the app was in the background.
            if scenePhase == .active { viewModel.reload() }
        }
    }
}

#Preview {
    FightView()
}
