import SwiftUI

/// The context menu a hold opens.
struct MenuView: View {
  let station: Station

  var body: some View {
    let item = station.item
    let fly = item == .pest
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
        name: fly ? "Capture" : "Delete",
        action: station.delete
      )
      Key(
        name: "Cancel", action: station.back
      )
    }
  }
}
