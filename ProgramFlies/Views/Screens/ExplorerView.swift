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
  /// is open.
  private var file: some View {
    Button(action: station.file) {
      Text("File")
        .padding(.horizontal, 12)
        .frame(minHeight: 44)
        .raised()
    }
    .testID("file")
    .overlay(alignment: .bottomLeading) {
      if station.page == .file {
        Choices(station: station)
          .fixedSize()
          .raised()
          .background {
            Scrim(station: station)
          }
          .alignmentGuide(.bottom) {
            $0[.top]
          }
      }
    }
    .zIndex(1)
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
