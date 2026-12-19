import SwiftUI

struct DesktopView: View {
  let station: Station

  var body: some View {
    VStack(
      alignment: .leading, spacing: 26
    ) {
      LevelBadge(level: station.volume.level)
      ForEach(
        station.volume.icons, id: \.self
      ) { item in
        Handle(
          item: item, station: station
        ) {
          icon(item)
        }
      }
    }
    .foregroundStyle(.white)
  }

  private func icon(
    _ item: ScreenID
  ) -> some View {
    VStack(spacing: 6) {
      Sprite(asset: item.symbol, size: 56)
      Text(item.filename)
        .font(.subheadline.monospaced())
        .wrapsText()
        .padding(4)
        .background(Chrome.ink)
    }
    .frame(minWidth: 104)
  }
}
