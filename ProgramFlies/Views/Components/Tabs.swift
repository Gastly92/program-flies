import SwiftUI

/// A button for each open window: a tap
/// brings it forward, a hold offers to
/// close it. Three fit; arrows shift to
/// the rest and back.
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
        .frame(width: 22, height: 40)
        .raised()
    }
  }

  private func tab(
    _ app: ScreenID
  ) -> some View {
    let focus = station.focus(app)
    let offer = station.offer(app)
    let front = app == station.front
    return Sprite(
      asset: station.symbol(app), size: 26
    )
    .padding(5)
    .background(front ? Color.white : .clear)
    .raised()
    .contentShape(Rectangle())
    .onTapGesture(perform: focus)
    .onLongPressGesture(
      minimumDuration: 0.6, perform: offer
    )
    .accessibilityElement()
    .accessibilityLabel(station.label(app))
    .accessibilityAddTraits(.isButton)
    .accessibilityAction(.default, focus)
    .accessibilityAction(
      named: Text("Close"), offer
    )
    .testID("tab-\(app.rawValue)")
  }
}
