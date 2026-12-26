import SwiftUI

/// A button for each open window, as tall
/// as the fly's: a tap offers to
/// minimize or close it. A minimized
/// one is dimmed. Three fit; arrows
/// shift to the rest and back.
struct Tabs: View {
  /// Observed: windows open and close
  /// with nothing else here changing.
  @ObservedObject var station: Station

  var body: some View {
    HStack(spacing: 2) {
      if station.leaf > 0 {
        arrow("◀", station.turn(-1))
          .accessibilityLabel(
            Text("Earlier windows")
          )
          .testID("tabs-back")
      }
      ForEach(station.shown, id: \.self) {
        tab($0)
      }
      if station.more {
        arrow("▶", station.turn(1))
          .accessibilityLabel(
            Text("More windows")
          )
          .testID("tabs-more")
      }
    }
  }

  private func arrow(
    _ mark: String,
    _ action: @escaping () -> Void
  ) -> some View {
    Button(action: action) {
      Text(verbatim: mark)
        .frame(width: 22, height: 44)
        .raised()
    }
  }

  private func tab(
    _ app: ScreenID
  ) -> some View {
    let front = app == station.front
    let folded = station.folded(app)
    return Button(
      action: station.offer(app)
    ) {
      Sprite(
        asset: station.symbol(app),
        size: 30
      )
      .opacity(folded ? 0.4 : 1)
      .padding(7)
      .background(
        front ? Color.white : .clear
      )
      .raised()
    }
    .accessibilityLabel(station.label(app))
    .testID("tab-\(app.rawValue)")
  }
}
