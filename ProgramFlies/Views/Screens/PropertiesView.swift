import SwiftUI

/// A file's or folder's properties. The
/// name is a field where it can change.
struct PropertiesView: View {
  @ObservedObject var station: Station

  var body: some View {
    let item = station.item
    let size = station.volume.size(of: item)
    Panel(
      title: Text("Properties"),
      station: station
    ) {
      HStack {
        Sprite(asset: item.symbol, size: 30)
        if station.locked {
          station.name(item)
        } else {
          field
        }
      }
      Text("Type: \(item.kind)")
      Text("""
        Size: \(size, format: .number) \
        bytes
        """)
      Text(
        station.locked
          ? "[x] Read-only" : "[ ] Read-only"
      )
      Key(name: "OK", action: station.rename)
      Key(
        name: "Cancel", action: station.back
      )
    }
  }

  private var field: some View {
    TextField("Name", text: $station.draft)
      .autocorrectionDisabled()
      .submitLabel(.done)
      .onSubmit(station.rename)
      .foregroundStyle(Chrome.ink)
      .tint(Chrome.title)
      .padding(10)
      .frame(minHeight: 44)
      .background(.white)
      .border(Chrome.ink)
      .testID("name")
  }
}
