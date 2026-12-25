import SwiftUI

/// The files and folders a window lists,
/// one to a row, each to open. Holding is
/// for the desktop: a window's toolbar
/// has the rest.
struct Rows: View {
  let items: [ScreenID]
  let station: Station

  var body: some View {
    VStack(alignment: .leading) {
      ForEach(items, id: \.self) { item in
        row(item)
      }
    }
    .padding(8)
    .fullWidth(.leading)
    .background(.white)
  }

  private func row(
    _ item: ScreenID
  ) -> some View {
    let open = station.show(item)
    return HStack {
      Sprite(asset: item.symbol, size: 30)
      station.name(item)
        .multilineTextAlignment(.leading)
    }
    .frame(minHeight: 44)
    .fullWidth(.leading)
    .contentShape(Rectangle())
    .onTapGesture(
      count: item.taps, perform: open
    )
    .accessibilityElement(
      children: .combine
    )
    .accessibilityLabel(station.name(item))
    .accessibilityAddTraits(.isButton)
    .accessibilityAction(.default, open)
    .testID(item.rawValue)
  }
}
