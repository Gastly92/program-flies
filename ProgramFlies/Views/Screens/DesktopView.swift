import SwiftUI

/// The icons on the desktop, in one
/// column as wide as the widest of them,
/// and the fly on whichever it picked.
struct DesktopView: View {
  /// Observed: the fly hops between
  /// icons without the page changing.
  @ObservedObject var station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  var body: some View {
    VStack(spacing: 26) {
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
    .fixedSize()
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
    .offset(x: station.lean, y: -14)
  }

  private func icon(
    _ item: ScreenID
  ) -> some View {
    VStack(spacing: 6) {
      Sprite(
        asset: station.symbol(item),
        size: 56
      )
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
