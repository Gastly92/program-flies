import SwiftUI

/// The icons on the desktop, in one
/// column as wide as the widest of them
/// (one row where room is short), and
/// the fly on whichever it picked.
struct DesktopView: View {
  /// Observed: the fly hops between
  /// icons without the page changing.
  @ObservedObject var station: Station
  /// The screen's height.
  let height: CGFloat
  @Environment(\.accessibilityReduceMotion)
  private var reduced
  @Environment(\.dynamicTypeSize)
  private var type

  var body: some View {
    let large = type.isAccessibilitySize
    let cramped = Desk.cramped(
      height: height, large: large
    )
    let layout = Desk.layout(
      cramped: cramped
    )
    layout {
      ForEach(
        station.volume.icons, id: \.self
      ) { item in
        ZStack(alignment: .top) {
          Handle(
            item: item,
            station: station,
            spot: .top,
            size: 56
          ) {
            icon(item)
          }
          if station.perched(item) {
            fly
          }
        }
      }
    }
    .fixedSize(
      horizontal: !large, vertical: true
    )
    .foregroundStyle(.white)
  }

  private var fly: some View {
    Handle(
      item: .pest,
      station: station,
      spot: .center,
      size: 44
    ) {
      TimelineView(
        .periodic(from: .now, by: 0.4)
      ) { tick in
        Sprite(
          asset: ScreenID.pest.symbol,
          size: 30
        )
        .offset(
          x: station.tug(
            tick.date, still: reduced
          )
        )
      }
      .frame(width: 44, height: 44)
    }
    .offset(x: 30, y: -14)
  }

  private func icon(
    _ item: ScreenID
  ) -> some View {
    VStack(spacing: 6) {
      Sprite(asset: item.symbol, size: 56)
      station.name(item)
        .font(.subheadline.monospaced())
        .multilineTextAlignment(.center)
        .padding(4)
        .background(Chrome.ink)
    }
    .frame(
      minWidth: 104, maxWidth: .infinity
    )
  }
}
