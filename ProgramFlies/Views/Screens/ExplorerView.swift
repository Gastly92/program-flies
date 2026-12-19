import SwiftUI

struct ExplorerView: View {
  let station: Station

  var body: some View {
    Panel(
      title: "File Explorer",
      station: station
    ) {
      location
        .padding(8)
        .fullWidth(.leading)
        .background(.white)
      entries
      if station.page != .root {
        let parent: ScreenID =
          station.page == .archive
          ? .history : .root
        Key(
          name: "Up", action: station.show(
            parent
          )
        )
      }
    }
  }

  @ViewBuilder
  private var location: some View {
    switch station.page {
    case .archive:
      Text("C:\\History\\001")
    case .history:
      Text("C:\\History")
    case .live:
      Text("C:\\Desktop")
    default:
      Text("C:\\")
    }
  }

  private var entries: some View {
    let items = station.volume.children(
      of: station.page
    )
    return VStack(alignment: .leading) {
      ForEach(items, id: \.self) { item in
        Button(action: station.show(item)) {
          HStack {
            Sprite(
              asset: item.symbol, size: 30
            )
            Text(item.filename)
              .multilineTextAlignment(
                .leading
              )
          }
          .frame(minHeight: 44)
          .fullWidth(.leading)
          .contentShape(Rectangle())
        }
        .testID(item.rawValue)
      }
    }
    .padding(8)
    .fullWidth(.leading)
    .background(.white)
  }
}

extension ScreenID {
  var symbol: String {
    switch self {
    case .original, .picture, .solution:
      "Memo"
    case .package:
      "Disk"
    default:
      "Folder"
    }
  }

  var filename: LocalizedStringKey {
    switch self {
    case .history:
      "History"
    case .live:
      "Desktop"
    case .archive:
      "001 (read-only)"
    case .original:
      "README.TXT"
    case .picture:
      "WALLPAPER.BMP"
    case .package:
      "SETUP.EXE"
    case .solution:
      "SOLUTION.TXT"
    default:
      "File Explorer"
    }
  }
}
