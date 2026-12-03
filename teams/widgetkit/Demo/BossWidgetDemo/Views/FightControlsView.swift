import SwiftUI

/// Liquid Glass buttons: attack, and two shortcuts for the demo.
struct FightControlsView: View {
    let viewModel: FightViewModel

    var body: some View {
        GlassEffectContainer {
            VStack(spacing: 12) {
                Button(action: viewModel.attack) {
                    Label("Attack", systemImage: "bolt.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.glassProminent)

                HStack(spacing: 12) {
                    Button(action: viewModel.skipAhead) {
                        Label("Skip ahead", systemImage: "forward.fill")
                            .frame(maxWidth: .infinity)
                    }
                    Button(action: viewModel.reset) {
                        Label("Reset", systemImage: "arrow.counterclockwise")
                            .frame(maxWidth: .infinity)
                    }
                }
                .buttonStyle(.glass)
            }
        }
        .controlSize(.large)
    }
}
