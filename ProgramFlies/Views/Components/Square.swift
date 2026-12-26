import SwiftUI

/// A square of the board: closed, with a
/// trap or a flag, or open with its
/// count. A 0 is left blank.
struct Square: View {
  let spot: Int
  /// Observed: a tap changes only what
  /// the board holds.
  @ObservedObject var station: Station

  var body: some View {
    let board = station.sweeper.board
    let open = board.opened.contains(spot)
    let flies = board.count(at: spot)
    let bad = board.crowded(at: spot)
      || board.hit == spot
    let bug = board.over
      && board.flies.contains(spot)
    Button(action: station.probe(spot)) {
      Color.clear
        .aspectRatio(1, contentMode: .fit)
        .overlay {
          if bug {
            Sprite(asset: "Bug", size: 30)
          } else if board.traps
            .contains(spot) {
            Sprite(asset: "Trap", size: 30)
          } else if board.marks
            .contains(spot) {
            Sprite(asset: "Flag", size: 30)
          } else if open, flies > 0 {
            Text(verbatim: "\(flies)")
              .bold()
              .minimumScaleFactor(0.4)
          }
        }
        .modifier(Tile(open: open))
        .overlay {
          Rectangle().strokeBorder(
            Chrome.alarm,
            lineWidth: bad ? 5 : 0
          )
        }
        .contentShape(Rectangle())
    }
    .accessibilityLabel(
      Sweeper.place(of: spot)
    )
    .accessibilityValue(
      station.sweeper.state(of: spot)
    )
    .testID("square-\(spot)")
  }
}

/// Closed squares stand out: light from
/// the top left, so their other edges
/// are in shade. Open ones lie flat, and
/// both kinds fill the same space.
private struct Tile: ViewModifier {
  let open: Bool

  func body(content: Content) -> some View {
    content
      .foregroundStyle(Chrome.ink)
      .background(
        open ? .white : Chrome.plate
      )
      .padding(3)
      .background {
        Slope()
          .fill(open ? .white : Chrome.shade)
      }
      .background(.white)
  }
}

/// The half of a square below its rising
/// diagonal, so the edges meet in neat
/// corners.
private struct Slope: Shape {
  func path(in rect: CGRect) -> Path {
    Path { path in
      path.addLines([
        CGPoint(x: rect.maxX, y: rect.minY),
        CGPoint(x: rect.maxX, y: rect.maxY),
        CGPoint(x: rect.minX, y: rect.maxY),
      ])
      path.closeSubpath()
    }
  }
}
