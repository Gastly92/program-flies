import SwiftUI

struct DocumentView: View {
  let station: Station

  var body: some View {
    Panel(title: title, station: station) {
      contents
      if station.page != .note {
        Key(
          name: "Back to 001",
          action: station.show(.archive)
        )
      }
    }
  }

  private var title: LocalizedStringKey {
    station.page == .note
      ? "README.TXT" : station.page.filename
  }

  @ViewBuilder
  private var contents: some View {
    switch station.page {
    case .picture:
      Wallpaper(second: false)
        .aspectRatio(0.6, contentMode: .fit)
        .overlay(alignment: .top) {
          LevelBadge(second: false)
            .padding(8)
        }
      Text("Windmills in daylight")
    case .package:
      Sprite(asset: "Disk", size: 54)
      Text("File Explorer installer")
      Text("Read-only copy. Cannot run.")
    case .solution:
      Text("""
        Opened SETUP.EXE and finished \
        installing File Explorer.
        """)
    default:
      Text("""
        Some things are worth \
        clicking twice.
        """)
      .padding(12)
      .fullWidth(.leading)
      .background(.white)
    }
  }
}
