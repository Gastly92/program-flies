import SwiftUI

struct DocumentView: View {
  let page: ScreenID
  /// Observed: typing in Notepad changes
  /// no page.
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: station.title(page),
      station: station
    ) {
      if station.volume.parent(of: page)
        != nil {
        ViewThatFits(in: .horizontal) {
          HStack { tools }
          VStack(alignment: .leading) {
            tools
          }
        }
      }
      if station.edits(page) {
        notepad
      } else {
        contents
      }
    }
  }

  /// Notepad on a file it can change:
  /// Save, greyed out until something is
  /// typed or while it is too long, the
  /// text as a field and its length.
  @ViewBuilder
  private var notepad: some View {
    Tool(
      name: "Save",
      off: station.idle,
      action: station.save
    )
    TextField(
      "Text",
      text: station.typing(page),
      prompt: Text(verbatim: ""),
      axis: .vertical
    )
    .lineLimit(6...)
    .autocorrectionDisabled()
    .foregroundStyle(Chrome.ink)
    .tint(Chrome.title)
    .padding(12)
    .fullWidth(.leading)
    .background(.white)
    .testID("text")
    let count = station.typing(page)
      .wrappedValue.count
    Text("""
      \(count) of \
      \(Volume.page) characters
      """)
  }

  /// A file in a folder gets a toolbar.
  /// Windows opened from the desktop
  /// only close.
  @ViewBuilder
  private var tools: some View {
    Tool(
      name: "Back",
      off: false,
      action: station.back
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
    switch page {
    case .taskbarExe, .antivirusExe:
      Sprite(asset: page.symbol, size: 54)
      Text("Application")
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
    case .frost:
      scene(5)
      Text("Windmills in the snow")
    case .leaves:
      scene(6)
      Text("Windmills in autumn")
    case .bloom:
      scene(7)
      Text("Windmills in spring")
    case .dud:
      Sprite(asset: "Shield", size: 54)
      Text("Antivirus installer")
      Text("Read-only copy. Cannot run.")
    case .reply:
      Text("""
        The free antivirus was a virus. \
        The flies carried three of its \
        windows away. Closed the rest.
        """)
    case .answer:
      Text("""
        The product key had expired. \
        Found the new one at the end of \
        \(Volume.deed) and finished \
        installing the robot.
        """)
    case .pith, .shard, .sliver:
      Sprite(asset: "Setup", size: 54)
      Text("Fly Sweeper installer")
      Text("Read-only copy. Cannot run.")
    case .finding:
      Text("""
        Updates were waiting. Closed \
        every window, restarted the \
        computer from the taskbar and \
        finished installing Notepad.
        """)
    case .husk, .relic, .shell, .peel,
      .stub, .nub:
      Sprite(asset: "Setup", size: 54)
      Text("Taskbar installer")
      Text("Read-only copy. Cannot run.")
    case .crate, .casing, .rind, .chip, .bit:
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
    switch page {
    case .memo, .copy:
      Text("""
        Setup left a fly behind. Flies \
        get into everything. Even names.
        """)
    case .closing, .hint:
      Text("""
        File Explorer has moved to the \
        taskbar. The flies never clean up \
        after themselves.
        """)
    case .junk:
      Text(verbatim: Volume.buzz)
    case .pending, .notice:
      Text("""
        Updates are ready. They cannot be \
        installed while everything is \
        still running.
        """)
    case .mess, .smudge:
      Text("""
        The robot by the clock wants \
        something. Nobody ever reads that \
        far.
        """)
    case .finale, .scrawl:
      Text("""
        The flies found an antivirus. It \
        was free.
        """)
    case .epilogue:
      Text("""
        The windows are gone. The \
        antivirus is still installed. \
        This is as far as the computer \
        goes for now. More levels are \
        being installed.
        """)
    case .deed:
      License()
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
