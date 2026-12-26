import Foundation

/// A game of Fly Sweeper: the board, what
/// a tap on it does and what it says.
struct Sweeper {
  private(set) var board: Board
  /// Whether a tap on the board sets a
  /// trap. Otherwise it looks.
  var trapping = false
  /// Whether this win put a fly in the
  /// jar.
  var prize = false
  private var seed: UInt64

  /// The first number with too many traps
  /// next to it.
  private var excess: Int? {
    board.opened.sorted()
      .first(where: board.crowded)
      .map(board.count)
  }

  /// The line under the board.
  var report: String {
    if board.won, prize {
      String(localized: """
        You win. One of the flies is now \
        in \(Volume.jar).
        """)
    } else if board.won {
      String(localized: """
        You win. Every fly is in a trap.
        """)
    } else if board.hit != nil {
      String(localized: """
        That was a fly. The rest got away. \
        Try another game.
        """)
    } else if let excess {
      String(localized: """
        Too many traps next to a \(excess).
        """)
    } else if board.left == 0 {
      String(localized: """
        Some of the traps are empty.
        """)
    } else {
      String(localized: """
        Each number counts the flies \
        hiding next to that square.
        """)
    }
  }

  /// A square's place on the board, for
  /// VoiceOver.
  static func place(
    of spot: Int
  ) -> String {
    let row = spot / Board.side + 1
    let column = spot % Board.side + 1
    return String(localized: """
      Row \(row), column \(column)
      """)
  }

  /// What a square shows, for VoiceOver.
  func state(of spot: Int) -> String {
    if board.opened.contains(spot) {
      let flies = board.count(at: spot)
      if board.crowded(at: spot) {
        return String(localized: """
          Flies nearby: \(flies). Too many \
          traps.
          """)
      }
      return String(
        localized: "Flies nearby: \(flies)"
      )
    }
    if board.hit != nil,
      board.flies.contains(spot) {
      return String(localized: "Fly")
    }
    if !board.traps.contains(spot) {
      return String(localized: "Closed")
    }
    return board.won
      ? String(localized: "Trapped fly")
      : String(localized: "Trap")
  }

  init(seed: UInt64) {
    self.seed = seed
    board = Board(seed: seed)
  }

  /// A tap on a square.
  mutating func tap(_ spot: Int) {
    if trapping {
      board.trap(spot)
    } else {
      board.look(spot)
    }
  }

  /// New Game: another board.
  mutating func deal() {
    self = Self(seed: seed &+ 1)
  }

  /// A look at a fly, for previews.
  mutating func slip() {
    if let fly = board.flies.min() {
      board.look(fly)
    }
  }

  /// The first win, for previews.
  mutating func finish() {
    prize = true
    board.flies.forEach { board.trap($0) }
  }
}
