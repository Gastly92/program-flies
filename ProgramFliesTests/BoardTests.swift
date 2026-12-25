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

  /// No order of taps, slips included,
  /// leaves a board that needs a guess.
  func testSlips() {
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

  func testScare() throws {
    var board = Board(seed: 1)
    let spot = try XCTUnwrap(
      board.flies.min()
    )
    board.look(spot)
    XCTAssertTrue(board.scared)
    XCTAssertFalse(
      board.flies.contains(spot)
    )
    XCTAssertTrue(
      board.opened.contains(spot)
    )
    let fly = try XCTUnwrap(
      board.flies.min()
    )
    board.trap(fly)
    XCTAssertFalse(board.scared)
    board.look(fly)
    XCTAssertFalse(
      board.opened.contains(fly)
    )
  }

  /// With every safe square open, a fly
  /// has nowhere to go and stays put.
  func testCornered() throws {
    var game = Sweeper(seed: 2)
    let flies = game.board.flies
    for spot in 0..<36
    where !flies.contains(spot) {
      game.tap(spot)
    }
    XCTAssertEqual(
      game.board.opened.count, 30
    )
    let spot = try XCTUnwrap(flies.min())
    game.tap(spot)
    XCTAssertEqual(game.board.flies, flies)
    XCTAssertFalse(
      game.board.opened.contains(spot)
    )
    XCTAssertFalse(game.board.scared)
    XCTAssertEqual(
      game.report,
      """
      That is a fly. It has nowhere \
      left to hide.
      """
    )
    game.trapping = true
    game.tap(spot)
    XCTAssertFalse(game.board.cornered)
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
    game.trapping = true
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
    game.tap(fly)
    XCTAssertTrue(
      game.report.hasPrefix("That was")
    )
    XCTAssertTrue(
      game.state(of: fly)
        .hasPrefix("Flies nearby: ")
    )
    game.finish()
    XCTAssertTrue(
      game.report.hasPrefix("The disk")
    )
    game.tap(fly)
    let last = try XCTUnwrap(
      game.board.flies.min()
    )
    XCTAssertEqual(
      game.state(of: last), "Trapped fly"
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
