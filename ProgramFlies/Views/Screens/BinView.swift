import SwiftUI

/// The Recycle Bin: what was thrown
/// away, where it came from, Restore to
/// put it back and, from 006 on, Empty.
struct BinView: View {
  /// Observed: Restore empties the bin
  /// without the page changing.
  @ObservedObject var station: Station

  var body: some View {
    let disk = station.volume
    let items = disk.children(of: .trash)
    let home = disk.path(
      of: disk.stuffed ? .root : .programs
    )
    Panel(
      title: Text("Recycle Bin"),
      station: station
    ) {
      HStack {
        Tool(
          name: "Restore",
          off: items.isEmpty,
          action: station.restore
        )
        if station.literate {
          Tool(
            name: "Empty",
            off: items.isEmpty,
            action: station.show(.dump)
          )
        }
      }
      if items.isEmpty {
        Text("The Recycle Bin is empty.")
      } else {
        Rows(items: items, station: station)
        Text("Original location:")
        Text(verbatim: home)
          .testID("path")
      }
    }
  }
}
