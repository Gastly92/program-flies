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

  private var contents: some View {
    letter
      .padding(12)
      .fullWidth(.leading)
      .background(.white)
  }

  @ViewBuilder
  private var letter: some View {
    switch page {
    case .memo:
      Text("""
        Setup left a fly behind. Flies \
        get into everything. Even names.
        """)
    case .closing:
      Text("""
        File Explorer has moved to the \
        taskbar. The flies never clean up \
        after themselves.
        """)
    case .junk:
      Text(verbatim: Volume.buzz)
    case .pending:
      Text("""
        Updates are ready. They cannot be \
        installed while everything is \
        still running. The flies opened \
        some programs and left them open.
        """)
    case .mess:
      Text("""
        The robot by the clock wants \
        something. Nobody ever reads that \
        far.
        """)
    case .finale:
      Text("""
        The flies found an antivirus. It \
        was free.
        """)
    case .tardy:
      Text("""
        The flies left a present. They \
        also took the time. A fly has \
        never needed to know it.
        """)
    case .epilogue:
      Text("""
        The flies have left a present. \
        It is waiting where everything \
        started.
        """)
    case .coda:
      Text("""
        This is as far as the computer \
        goes for now. More levels are \
        being installed.
        """)
    case .hush:
      Text("It is quiet today.")
    case .deed:
      License()
    case .tidy:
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
}
