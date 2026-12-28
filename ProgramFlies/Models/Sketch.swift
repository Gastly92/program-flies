import CoreGraphics

/// Paint's page: a grid of squares, each
/// blank or in one of three inks.
struct Sketch: Equatable {
  /// How many squares a side.
  static let side = 12
  /// How wide a square is drawn.
  static let grain: CGFloat = 20

  /// Each square's ink, row by row. 0 is
  /// blank paper.
  private(set) var dots = [Int](
    repeating: 0, count: side * side
  )
  /// The ink in use. 0 is the eraser.
  var ink = 1

  /// How many squares are painted.
  var count: Int {
    dots.count { $0 > 0 }
  }

  /// Paints the square under `spot`,
  /// measured from the page's corner.
  /// Off the page nothing happens.
  mutating func dab(_ spot: CGPoint) {
    let column = Int(
      (spot.x / Self.grain).rounded(.down)
    )
    let row = Int(
      (spot.y / Self.grain).rounded(.down)
    )
    let range = 0..<Self.side
    guard range.contains(column),
      range.contains(row)
    else {
      return
    }
    dots[row * Self.side + column] = ink
  }

  /// A blank page again.
  mutating func clear() {
    dots = Self().dots
  }

  /// A fly, for previews.
  mutating func doodle() {
    let rows = [
      "............",
      "..1......1..",
      "...1....1...",
      "....2222....",
      "..33222233..",
      ".3332222333.",
      ".3332222333.",
      "..33222233..",
      "....2222....",
      "...1....1...",
      "..1......1..",
      "............",
    ]
    dots = rows.joined().map {
      $0.wholeNumberValue ?? 0
    }
  }
}
