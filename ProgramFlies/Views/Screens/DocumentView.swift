import SwiftUI

struct DocumentView: View {
  let station: Station

  var body: some View {
    Panel(
      title: station.name(station.page),
      station: station
    ) {
      contents
      if let parent = station.volume.parent(
        of: station.page
      ) {
        Key(
          name: "Back",
          action: station.show(parent)
        )
      }
    }
  }

  @ViewBuilder
  private var contents: some View {
    switch station.page {
    case .picture:
      scene(1)
      Text("Windmills in daylight")
    case .dusk:
      scene(2)
      Text("Windmills at dusk")
    case .package:
      Sprite(asset: "Setup", size: 54)
      Text("File Explorer installer")
      Text("Read-only copy. Cannot run.")
    case .relic:
      Sprite(asset: "Setup", size: 54)
      Text("Taskbar installer")
      Text("Read-only copy. Cannot run.")
    case .solution:
      Text("""
        Opened \(Volume.setup) and finished \
        installing File Explorer.
        """)
    case .outcome:
      Text("""
        Setup could not find \
        \(Volume.missing). Renamed \
        \(Volume.original) to \
        \(Volume.renamed) and finished \
        installing the taskbar.
        """)
    default:
      letter
        .padding(12)
        .fullWidth(.leading)
        .background(.white)
    }
  }

  @ViewBuilder
  private var letter: some View {
    switch station.page {
    case .memo, .copy:
      Text("""
        Setup left a fly behind. Flies \
        get into everything. Even names.
        """)
    case .closing:
      Text("""
        This is as far as the computer \
        goes for now. More levels are \
        being installed.
        """)
    default:
      Text("""
        Some things are worth \
        clicking twice.
        """)
    }
  }

  private func scene(
    _ level: Int
  ) -> some View {
    Wallpaper(level: level)
      .aspectRatio(0.6, contentMode: .fit)
      .overlay(alignment: .top) {
        LevelBadge(level: level)
          .padding(8)
      }
  }
}
