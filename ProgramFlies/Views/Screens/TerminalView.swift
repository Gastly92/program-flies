import SwiftUI

/// The terminal the virus menu opens on
/// 009. Lines appear one by one, then the
/// window goes. Nothing in it is needed.
/// Each line has its room from the start,
/// so the window does not grow.
struct TerminalView: View {
  /// Observed: the lines come without the
  /// page changing.
  @ObservedObject var station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  var body: some View {
    let count = station.typed(reduced)
    Panel(
      title: Text("Terminal"),
      station: station
    ) {
      VStack(
        alignment: .leading, spacing: 8
      ) {
        Text("Looking for the menu…")
          .opacity(count > 0 ? 1 : 0)
        Text("This is not ours.")
          .opacity(count > 1 ? 1 : 0)
        Text("Putting ours back…")
          .opacity(count > 2 ? 1 : 0)
        Text("1 fly moved.")
          .opacity(count > 3 ? 1 : 0)
        Text("Adding a line…")
          .opacity(count > 4 ? 1 : 0)
        Text("Somebody is coming.")
          .opacity(count > 5 ? 1 : 0)
      }
      .foregroundStyle(.green)
      .padding(12)
      .fullWidth(.leading)
      .background(.black)
    }
  }
}
