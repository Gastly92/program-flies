import SwiftUI

/// The screen saver: flies on a dark
/// screen. A tap anywhere ends it.
struct SaverView: View {
  let station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  init(station: Station) {
    self.station = station
  }

  var body: some View {
    Button(action: station.close) {
      TimelineView(
        .periodic(from: .now, by: 0.05)
      ) { tick in
        GeometryReader { box in
          ForEach(0..<9, id: \.self) {
            fly($0, box.size, tick.date)
          }
        }
      }
      .background(.black)
      .contentShape(Rectangle())
    }
    .background {
      Color.black.ignoresSafeArea()
    }
    .accessibilityLabel(
      Text("Screen Saver")
    )
    .testID("screen")
  }

  private func fly(
    _ index: Int, _ size: CGSize, _ now: Date
  ) -> some View {
    let spot = station.drift(
      index, now, still: reduced
    )
    let width = CGFloat(30 + index * 5)
    return Sprite(asset: "Bug", size: width)
      .position(
        x: spot.x * size.width,
        y: spot.y * size.height
      )
  }
}
