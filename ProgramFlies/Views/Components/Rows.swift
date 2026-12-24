import SwiftUI

/// The files and folders a window lists,
/// one to a row, each to open or hold.
struct Rows: View {
  let items: [ScreenID]
  let station: Station

  var body: some View {
    VStack(alignment: .leading) {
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
