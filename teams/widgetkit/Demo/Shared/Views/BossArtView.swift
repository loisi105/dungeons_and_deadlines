import SwiftUI
import WidgetKit

/// The dragon as an image rather than a `Canvas`: in tinted and clear Home Screens a
/// desaturated image keeps its detail, where a drawing turns into a flat silhouette.
struct BossArtView: View {
    private let state: BossState
    private let date: Date

    init(state: BossState, date: Date) {
        self.state = state
        self.date = date
    }

    var body: some View {
        let defeated = state.hp == 0
        if let image = DragonArt.dragon.cgImage(eyeColor: defeated ? nil : state.phase(at: date).eyeColor) {
            Image(decorative: image, scale: 1)
                .resizable()
                .interpolation(.none)
                .widgetAccentedRenderingMode(.desaturated)
                .aspectRatio(contentMode: .fit)
                .grayscale(defeated ? 1 : 0)
                .widgetAccentable(false)
        }
    }
}
