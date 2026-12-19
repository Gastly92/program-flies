import SwiftUI

struct ExplorerView: View {
  let station: Station

  var body: some View {
    let disk = station.volume
    Panel(
      title: "File Explorer",
      station: station
    ) {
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

  private var entries: some View {
    let items = station.volume.children(
      of: station.page
    )
    return VStack(alignment: .leading) {
      ForEach(items, id: \.self) { item in
        Handle(
          item: item, station: station
        ) {
          HStack {
            Sprite(
              asset: item.symbol, size: 30
            )
            Name(
              item: item, station: station
            )
            .multilineTextAlignment(.leading)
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
