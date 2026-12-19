import SwiftUI

/// The context menu a long press opens.
struct MenuView: View {
  let station: Station

  var body: some View {
    let item = station.item
    Panel(
      title: Text("Menu"), station: station
    ) {
      HStack {
        Sprite(asset: item.symbol, size: 30)
        station.name(item)
      }
      Key(
        name: "Open",
        action: station.show(item)
      )
      Key(
        name: "Rename", action: station.edit
      )
      Key(
        name: "Delete",
        action: station.show(.denied)
      )
      Key(
        name: "Cancel", action: station.back
      )
    }
  }
}
