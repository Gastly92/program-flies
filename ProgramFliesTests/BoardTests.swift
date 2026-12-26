@testable import ProgramFlies
import XCTest

/// Fly Sweeper's rules, on many boards.
final class BoardTests: XCTestCase {
  private let deals: Range<UInt64> = 0..<60

  private func check(_ board: Board) {
    let shut = board.opened
    XCTAssertEqual(board.flies.count, 6)
    XCTAssertTrue(
      shut.isDisjoint(with: board.flies)
    )
    XCTAssertTrue(
      shut.isDisjoint(with: board.traps)
    )
    XCTAssertTrue(
      shut.isDisjoint(with: board.marks)
    )
    XCTAssertGreaterThanOrEqual(
      board.left, 0
    )
    XCTAssertTrue(Sleuth(board).solves)
  }

  func testDeals() {
    for seed in deals {
      let board = Board(seed: seed)
      check(board)
      XCTAssertLessThanOrEqual(
        board.opened.count, 20
      )
      XCTAssertEqual(
        Board(seed: seed).flies, board.flies
      )
    }
  }

  /// No order of taps leaves a board that
  /// needs a guess.
  func testTaps() {
    for seed in deals {
      var board = Board(seed: seed)
      var dice = Dice(state: seed)
      for _ in 1...20 {
        let spot = Int.random(
          in: 0..<36, using: &dice
        )
        if spot.isMultiple(of: 3) {
          board.trap(spot)
        } else {
          board.look(spot)
        }
        check(board)
      }
    }
  }

  /// Looking at a fly ends the game, and
  /// shows where they all were.
  func testHit() {
    var game = Sweeper(seed: 1)
    let flies = game.board.flies.sorted()
    let spot = flies[0]
    game.tool = .trap
    game.tap(flies[1])
    game.tool = .look
    XCTAssertFalse(game.board.over)
    game.tap(spot)
    XCTAssertEqual(game.board.hit, spot)
    XCTAssertTrue(game.board.over)
    XCTAssertFalse(game.board.won)
    XCTAssertTrue(
      game.report.hasPrefix("That was")
    )
    for fly in flies {
      XCTAssertEqual(
        game.state(of: fly), "Fly"
      )
    }
    let board = game.board
    for other in 0..<36 {
      game.tool = [.look, .trap, .flag][
        other % 3
      ]
      game.tap(other)
    }
    XCTAssertEqual(
      game.board.opened, board.opened
    )
    XCTAssertEqual(
      game.board.traps, board.traps
    )
    game.deal()
    XCTAssertFalse(game.board.over)
    let lost = Sweeper(seed: 1)
    var slip = lost
    slip.slip()
    XCTAssertEqual(slip.board.hit, spot)
  }

  /// A flag goes on a closed square, comes
  /// off again, gives way to a trap and
  /// goes when its square opens.
  func testMarks() throws {
    var game = Sweeper(seed: 7)
    let board = game.board
    let open = try XCTUnwrap(
      board.opened.min()
    )
    let shut = Set(0..<36)
      .subtracting(board.opened)
    let fly = try XCTUnwrap(
      board.flies.min()
    )
    let safe = try XCTUnwrap(
      shut.subtracting(board.flies).min()
    )
    game.tool = .flag
    for spot in [open, fly, fly, fly, safe] {
      game.tap(spot)
    }
    XCTAssertEqual(
      game.board.marks, [fly, safe]
    )
    XCTAssertEqual(
      game.state(of: fly), "Flagged"
    )
    XCTAssertEqual(game.board.left, 6)
    game.tool = .trap
    game.tap(fly)
    game.tool = .flag
    game.tap(fly)
    XCTAssertEqual(game.board.traps, [fly])
    game.tool = .look
    game.tap(safe)
    XCTAssertTrue(game.board.marks.isEmpty)
    var still = Sweeper(seed: 7)
    still.crowd()
    XCTAssertEqual(
      still.board.marks.count, 1
    )
  }

  func testNear() {
    XCTAssertEqual(
      Board.near(0), [1, 6, 7]
    )
    XCTAssertEqual(
      Board.near(8),
      [1, 2, 3, 7, 9, 13, 14, 15]
    )
  }

  func testWords() throws {
    var game = Sweeper(seed: 7)
    let shut = Set(0..<36)
      .subtracting(game.board.opened)
    let safe = shut.subtracting(
      game.board.flies
    )
    XCTAssertTrue(
      game.report.hasPrefix("Each number")
    )
    let fly = try XCTUnwrap(
      game.board.flies.min()
    )
    XCTAssertEqual(
      game.state(of: fly), "Closed"
    )
    game.tool = .trap
    // Out of every number's sight, so no
    // number has too many traps.
    let far = try XCTUnwrap(
      safe.sorted().first {
        Board.near($0).isDisjoint(
          with: game.board.opened
        )
      }
    )
    game.tap(far)
    for spot in game.board.flies
    where spot != fly {
      game.tap(spot)
    }
    XCTAssertEqual(game.board.left, 0)
    game.tap(fly)
    XCTAssertEqual(
      game.report,
      "Some of the traps are empty."
    )
    for spot in game.board.traps {
      XCTAssertEqual(
        game.state(of: spot), "Trap"
      )
      game.tap(spot)
    }
  }

  func testWinning() throws {
    var game = Sweeper(seed: 7)
    let fly = try XCTUnwrap(
      game.board.flies.min()
    )
    let open = try XCTUnwrap(
      game.board.opened.min()
    )
    XCTAssertTrue(
      game.state(of: open)
        .hasPrefix("Flies nearby: ")
    )
    game.finish()
    XCTAssertTrue(
      game.report.hasPrefix("You win.")
    )
    game.tap(fly)
    XCTAssertEqual(
      game.state(of: fly), "Trapped fly"
    )
    XCTAssertEqual(
      Sweeper.place(of: 8),
      "Row 2, column 3"
    )
    game.deal()
    XCTAssertFalse(game.board.won)
    XCTAssertTrue(game.board.traps.isEmpty)
  }
}
