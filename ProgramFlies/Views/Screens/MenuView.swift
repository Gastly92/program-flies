import SwiftUI

/// The menu a hold opens: what was held,
/// then a plain list, only as wide as it
/// needs to be when that fits.
struct MenuView: View {
  let station: Station

  var body: some View {
    ViewThatFits(in: .horizontal) {
      list.fixedSize(
        horizontal: true, vertical: false
      )
      list
    }
    .background {
      Scrim(station: station)
    }
    .fullWidth(.leading)
  }

  private var list: some View {
    VStack(spacing: 0) {
      HStack {
        Sprite(
          asset: station.symbol(
            station.item
          ),
          size: 30
        )
        station.name(station.item)
      }
      .wrapsText()
      .padding(12)
      .fullWidth(.leading)
      .background(.white)
      Choices(station: station)
    }
    .raised()
  }
}
