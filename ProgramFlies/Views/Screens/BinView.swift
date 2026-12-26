import SwiftUI

/// The Recycle Bin: what was thrown
/// away, where it came from, and
/// Restore to put it back.
struct BinView: View {
  /// Observed: Restore empties the bin
  /// without the page changing.
  @ObservedObject var station: Station

  var body: some View {
    let disk = station.volume
    let items = disk.children(of: .trash)
    let home = disk.path(of: .programs)
    Panel(
      title: Text("Recycle Bin"),
      station: station
    ) {
      Tool(
        name: "Restore",
        off: items.isEmpty,
        action: station.restore
      )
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
