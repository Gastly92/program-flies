import SwiftUI

struct ExplorerView: View {
  let station: Station

  var body: some View {
    let disk = station.volume
    let folder = station.folder
    Panel(
      title: Text("File Explorer"),
      station: station
    ) {
      file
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

  /// The File menu drops open under its
  /// button, over the rest of the
  /// window, and acts on the folder that
  /// is open. It hangs from a point
  /// below the button, so it takes no
  /// room of its own.
  private var file: some View {
    VStack(alignment: .leading, spacing: 0) {
      Button(action: station.file) {
        Text("File")
          .padding(.horizontal, 12)
          .frame(minHeight: 44)
          .raised()
      }
      .testID("file")
      Color.clear
        .frame(width: 0, height: 0)
        .overlay(alignment: .topLeading) {
          if station.page == .file {
            options
          }
        }
    }
    .zIndex(1)
  }

  private var options: some View {
    Choices(station: station)
      .fixedSize()
      .raised()
      .background {
        Scrim(station: station)
      }
  }

  private var entries: some View {
    let items = station.volume.children(
      of: station.folder
    )
    return VStack(alignment: .leading) {
      ForEach(items, id: \.self) { item in
        Handle(
          item: item,
          station: station,
          spot: .leading,
          size: 30
        ) {
          HStack {
            Sprite(
              asset: item.symbol, size: 30
            )
            station.name(item)
              .multilineTextAlignment(
                .leading
              )
          }
          .frame(minHeight: 44)
          .fullWidth(.leading)
        }
      }
    }
    .padding(8)
    .fullWidth(.leading)
    .background(.white)
  }
}
