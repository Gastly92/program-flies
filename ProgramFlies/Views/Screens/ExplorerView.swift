import SwiftUI

struct ExplorerView: View {
  let station: Station

  var body: some View {
    let disk = station.volume
    Panel(
      title: Text("File Explorer"),
      station: station
    ) {
      file
      Text(
        verbatim: disk.path(of: station.page)
      )
      .padding(8)
      .fullWidth(.leading)
      .background(.white)
      .testID("path")
      entries
      if let parent = disk.parent(
        of: station.page
      ) {
        Key(
          name: "Up",
          action: station.show(parent)
        )
      }
    }
  }

  /// The File menu acts on the folder
  /// that is open.
  private var file: some View {
    Button(
      action: station.menu(station.page)
    ) {
      Text("File")
        .padding(.horizontal, 12)
        .frame(minHeight: 44)
        .raised()
    }
    .testID("file")
  }

  private var entries: some View {
    let items = station.volume.children(
      of: station.page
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
