import SwiftUI

/// Time left, or how the fight ended.
struct BossStatusText: View {
    let state: BossState
    let date: Date

    var body: some View {
        if state.hp == 0 {
            Text("Victory")
        } else if state.isOngoing(at: date) {
            Text(state.deadline, style: .relative)
        } else {
            Text("Deadline passed")
        }
    }
}
