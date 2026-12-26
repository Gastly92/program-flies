import SwiftUI

/// The computer restarting: a dark screen
/// with no desktop, then the update.
struct RestartView: View {
  /// Observed: the bar fills without the
  /// page changing.
  @ObservedObject var station: Station

  var body: some View {
    VStack(spacing: 20) {
      Color.clear
      Sprite(asset: "Bug", size: 90)
      words
        .frame(
          maxHeight: .infinity,
          alignment: .top
        )
    }
    .multilineTextAlignment(.center)
    .foregroundStyle(.white)
    .padding(30)
    .frame(
      maxWidth: .infinity,
      maxHeight: .infinity
    )
    .background {
      Color.black.ignoresSafeArea()
    }
  }

  /// What the screen says under the fly.
  /// The fly stays in the middle, however
  /// many lines there are.
  private var words: some View {
    VStack(spacing: 20) {
      if station.page == .halting {
        Text("Shutting down…")
      } else {
        Text("Installing update 1 of 1…")
        Meter(step: station.step)
        Text("""
          Do not turn off this computer.
          """)
      }
    }
  }
}
