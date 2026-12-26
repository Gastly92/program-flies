import SwiftUI

/// Fly Sweeper: the flies hiding on the
/// disk, to be worked out and trapped.
struct SweeperView: View {
  /// Observed: playing changes no page.
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: Text("Fly Sweeper"),
      station: station
    ) {
      ViewThatFits(in: .horizontal) {
        HStack { modes }
        VStack(alignment: .leading) { modes }
      }
      grid
      Text(station.sweeper.report)
        .testID("report")
      Key(
        name: "New Game",
        action: station.deal
      )
    }
  }

  @ViewBuilder
  private var modes: some View {
    let tool = station.sweeper.tool
    Switch(
      name: "Look",
      live: tool == .look,
      action: station.arm(.look)
    )
    Switch(
      name: "Trap",
      live: tool == .trap,
      action: station.arm(.trap)
    )
    Switch(
      name: "Flag",
      live: tool == .flag,
      action: station.arm(.flag)
    )
  }

  private var grid: some View {
    let side = Board.side
    return VStack(spacing: 1) {
      ForEach(0..<side, id: \.self) { row in
        HStack(spacing: 1) {
          ForEach(0..<side, id: \.self) {
            Square(
              spot: row * side + $0,
              station: station
            )
          }
        }
      }
    }
    .padding(1)
    .background(Chrome.shade)
    .border(Chrome.ink)
  }
}
