import SwiftUI

struct DocumentView: View {
  let station: Station

  var body: some View {
    let page = station.page
    Panel(
      title: station.name(page),
      station: station
    ) {
      if let parent = station.volume.parent(
        of: page
      ) {
        ViewThatFits(in: .horizontal) {
          HStack { tools(parent) }
          VStack(alignment: .leading) {
            tools(parent)
          }
        }
      }
      contents
    }
  }

  /// A file in a folder gets a toolbar.
  /// Windows opened from the desktop
  /// only close.
  @ViewBuilder
  private func tools(
    _ parent: ScreenID
  ) -> some View {
    let page = station.page
    Tool(
      name: "Back",
      off: false,
      action: station.show(parent)
    )
    Tool(
      name: "Properties",
      off: false,
      action: station.inspect(page)
    )
    .testID("properties")
    Tool(
      name: "Delete",
      off: false,
      action: station.discard(page)
    )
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
    case .midnight:
      scene(3)
      Text("Windmills at night")
    case .sunrise:
      scene(4)
      Text("Windmills at dawn")
    case .husk, .relic, .shell:
      Sprite(asset: "Setup", size: 54)
      Text("Taskbar installer")
      Text("Read-only copy. Cannot run.")
    case .crate, .casing:
      Sprite(asset: "Setup", size: 54)
      Text("Recycle Bin installer")
      Text("Read-only copy. Cannot run.")
    case .verdict:
      Text("""
        \(Volume.sweeper) was in the \
        Recycle Bin. Restored it and \
        finished installing Fly Sweeper.
        """)
    case .result:
      Text("""
        The disk was full. Deleted \
        \(Volume.junk) and finished \
        installing the Recycle Bin.
        """)
    case .package:
      Sprite(asset: "Setup", size: 54)
      Text("File Explorer installer")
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
    case .closing, .hint:
      Text("""
        The flies never clean up after \
        themselves.
        """)
    case .junk:
      Text(verbatim: Volume.buzz)
    case .finale:
      Text("""
        This is as far as the computer \
        goes for now. More levels are \
        being installed.
        """)
    case .tidy, .jotting:
      Text("""
        The flies have started cleaning \
        up. They are not good at it.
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
