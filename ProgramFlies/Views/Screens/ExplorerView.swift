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
      Button(action: inspect) {
        HStack {
          Sprite(
            asset: folder.symbol, size: 30
          )
          Text(verbatim: path)
        }
        .padding(8)
        .fullWidth(.leading)
        .background(.white)
      }
      .testID("path")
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
      action: inspect
    )
    .testID("properties")
  }

  /// Properties for the open folder, or
  /// for the disk in C:\. A tap on the
  /// path opens them too: the name shows
  /// there, so players try it first.
  private var inspect: () -> Void {
    let folder = station.page
    let top = station.volume.parent(
      of: folder
    ) == nil
    return station.inspect(
      top ? .drive : folder
    )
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
