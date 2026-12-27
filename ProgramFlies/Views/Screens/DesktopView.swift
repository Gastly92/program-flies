import SwiftUI

/// The icons on the desktop, in one
/// column of cells all the same size, so
/// each keeps its place from level to
/// level, and the fly on whichever it
/// picked. A long name takes two lines.
struct DesktopView: View {
  /// Observed: the fly hops between
  /// icons without the page changing.
  @ObservedObject var station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced
  /// How wide a cell is. It grows with
  /// the text.
  @ScaledMetric private var cell: CGFloat

  init(station: Station) {
    self.station = station
    _cell = ScaledMetric(wrappedValue: 132)
  }

  var body: some View {
    VStack(spacing: 14) {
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
      ZStack(alignment: .top) {
        // Room for two lines, whatever
        // the name takes.
        Text(verbatim: "\n")
          .padding(4)
          .hidden()
        station.name(item)
          .multilineTextAlignment(.center)
          .lineLimit(2)
          .padding(4)
          .background(Chrome.ink)
      }
      .font(.subheadline.monospaced())
    }
    .frame(width: cell)
  }
}
