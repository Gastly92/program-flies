import SwiftUI

struct ExplorerView: View {
  let station: Station

  var body: some View {
    let disk = station.volume
    let folder = station.page
    Panel(
      title: Text("File Explorer"),
      station: station
    ) {
      HStack {
        Sprite(
          asset: folder.symbol,
          size: 30
        )
        Text(verbatim: disk.path(of: folder))
        .testID("path")
      }
      .padding(8)
      .fullWidth(.leading)
      .background(.white)
      entries
      if let parent = disk.parent(
        of: folder
      ) {
        Key(
          name: "Up",
          action: station.show(parent)
        )
      }
    }
  }

  private var entries: some View {
    let items = station.volume.children(
      of: station.page
    )
    return VStack(alignment: .leading) {
      ForEach(items, id: \.self) { item in
        ViewThatFits(in: .horizontal) {
          HStack { row(item) }
          VStack(alignment: .leading) {
            row(item)
          }
        }
      }
    }
    .padding(8)
    .fullWidth(.leading)
    .background(.white)
  }

  /// A file or folder, then its Rename
  /// button: beside the name, or under it
  /// when the text is too big for both.
  /// The button looks small and flat,
  /// and is still a full row tall to
  /// the finger.
  @ViewBuilder
  private func row(
    _ item: ScreenID
  ) -> some View {
    Handle(
      item: item,
      station: station,
      spot: .leading,
      size: 30
    ) {
      HStack {
        Sprite(asset: item.symbol, size: 30)
        station.name(item)
          .multilineTextAlignment(.leading)
      }
      .frame(minHeight: 44)
      .fullWidth(.leading)
    }
    Button(action: station.alter(item)) {
      Text("Rename")
        .font(.caption.monospaced())
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .overlay {
          Rectangle()
            .stroke(Chrome.ink.opacity(0.4))
        }
        .frame(minHeight: 44)
        .contentShape(Rectangle())
    }
    .testID("rename-" + item.rawValue)
  }
}
