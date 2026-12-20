import SwiftUI

struct ExplorerView: View {
  let station: Station

  var body: some View {
    let disk = station.volume
    let above = disk.parent(of: station.page)
    Panel(
      title: Text("File Explorer"),
      station: station
    ) {
      ViewThatFits(in: .horizontal) {
        HStack { bar }
        VStack(alignment: .leading) { bar }
      }
      .padding(8)
      .fullWidth(.leading)
      .background(.white)
      entries
      if let above {
        Key(
          name: "Up",
          action: station.show(above)
        )
      }
    }
  }

  /// Where the window is, then Properties
  /// for that folder: beside the path, or
  /// under it when both do not fit. C:\
  /// has none.
  @ViewBuilder
  private var bar: some View {
    let folder = station.page
    let disk = station.volume
    let path = disk.path(of: folder)
    let above = disk.parent(of: folder)
    HStack {
      Sprite(asset: folder.symbol, size: 30)
      Text(verbatim: path)
        .testID("path")
    }
    .fullWidth(.leading)
    if above != nil {
      Chip(
        name: "Properties",
        action: station.inspect(folder)
      )
      .testID("properties")
    }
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
