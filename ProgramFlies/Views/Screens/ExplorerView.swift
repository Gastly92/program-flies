import SwiftUI

struct ExplorerView: View {
  let station: Station

  var body: some View {
    let folder = station.page
    let disk = station.volume
    let path = disk.path(of: folder)
    Panel(
      title: Text("File Explorer"),
      station: station
    ) {
      ViewThatFits(in: .horizontal) {
        HStack { tools }
        VStack(alignment: .leading) { tools }
      }
      HStack {
        Sprite(
          asset: folder.symbol, size: 30
        )
        Text(verbatim: path)
          .testID("path")
      }
      .padding(8)
      .fullWidth(.leading)
      .background(.white)
      entries
    }
  }

  /// The toolbar: Up, and Properties for
  /// the folder that is open. C:\ has
  /// nothing above it, so Up greys out
  /// there and Properties is the disk's.
  @ViewBuilder
  private var tools: some View {
    let folder = station.page
    let above = station.volume.parent(
      of: folder
    )
    Tool(
      name: "Up",
      off: above == nil,
      action: station.show(above ?? folder)
    )
    Tool(
      name: "Properties",
      off: false,
      action: station.inspect(
        above == nil ? .drive : folder
      )
    )
    .testID("properties")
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
