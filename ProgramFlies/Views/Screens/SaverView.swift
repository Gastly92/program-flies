import SwiftUI

/// The screen saver: flies in the dark. A
/// tap anywhere wakes the computer. With
/// Reduce Motion they hold still.
struct SaverView: View {
  let station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  var body: some View {
    let still = station.frozen || reduced
    Button(action: station.wake) {
      TimelineView(
        .animation(
          minimumInterval: 0.05,
          paused: still
        )
      ) { tick in
        GeometryReader { box in
          flies(
            still
              ? .distantPast : tick.date,
            box.size
          )
        }
      }
      .background(.black)
      .contentShape(Rectangle())
    }
    .ignoresSafeArea()
    .accessibilityLabel(
      Text("Screen Saver")
    )
    .testID("saver")
  }

  private func flies(
    _ now: Date, _ size: CGSize
  ) -> some View {
    ForEach(0..<9, id: \.self) { nth in
      let spot = Station.flight(nth, now)
      Sprite(
        asset: "Bug",
        size: 26 + CGFloat(nth * 3)
      )
      .position(
        x: spot.x * size.width,
        y: spot.y * size.height
      )
    }
  }
}
