@testable import ProgramFlies
import XCTest

/// Visiting a solved level: today's
/// computer on its desktop. And what is
/// out of reach while one is played
/// again.
@MainActor
final class VisitTests: XCTestCase {
  /// A solved level is a place to visit:
  /// today's computer on its desktop.
  func testThereAndBack() throws {
    let store = try midway()
    let game = Station(store: store)
    XCTAssertEqual(game.reached, 6)
    XCTAssertNil(game.tag)
    game.visit(2)()
    XCTAssertEqual(game.page, .sixth)
    game.open(.root)
    game.ask()
    XCTAssertEqual(game.page, .levels)
    XCTAssertTrue(game.solved(5))
    XCTAssertFalse(game.solved(6))
    XCTAssertFalse(game.locked(6))
    game.visit(3)()
    XCTAssertEqual(game.page, .third)
    XCTAssertTrue(game.panes.isEmpty)
    XCTAssertEqual(game.tag, .solved)
    XCTAssertNil(game.parked)
    let disk = game.volume
    XCTAssertEqual(disk.level, 6)
    XCTAssertEqual(disk.icons, [.closing])
    XCTAssertFalse(disk.cluttered)
    XCTAssertTrue(disk.staffed)
    XCTAssertEqual(disk.title, "Level 003")
    XCTAssertFalse(disk.contains(.mess))
    game.open(.closing)
    XCTAssertEqual(game.page, .closing)
    let again = Station(store: store)
    XCTAssertEqual(again.page, .third)
    XCTAssertEqual(again.volume.level, 6)
    game.ask()
    XCTAssertEqual(game.album, 0)
    game.visit(6)()
    XCTAssertEqual(game.page, .sixth)
    XCTAssertNil(game.tag)
    XCTAssertEqual(
      store.integer(forKey: Ledger.desk), 0
    )
    XCTAssertEqual(
      Station(store: store).page, .sixth
    )
  }

  /// The level in play is solved from
  /// wherever the player is, and the next
  /// one shows on its own desktop.
  func testSolvedAway() async throws {
    let store = try midway()
    let game = Station(store: store)
    game.ask()
    game.visit(2)()
    XCTAssertEqual(game.page, .second)
    game.open(.wiring)
    await game.animate(reduced: true)
    game.finish()
    XCTAssertEqual(game.left, 2)
    XCTAssertEqual(game.volume.level, 7)
    XCTAssertNil(game.volume.away)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .seventh)
    XCTAssertEqual(
      Station(store: store).page, .seventh
    )
  }

  /// While a level is played again, the
  /// levels after it are out of reach:
  /// one asks to stop first.
  func testOutOfReach() throws {
    let store = try midway()
    let game = Station(store: store)
    game.replay()
    game.resume()
    game.depart()
    XCTAssertEqual(game.page, .sixth)
    game.again(4)
    XCTAssertEqual(game.page, .fourth)
    XCTAssertEqual(game.tag, .replay)
    XCTAssertEqual(game.rerun, "004")
    XCTAssertTrue(game.volume.binned)
    XCTAssertTrue(game.locked(5))
    XCTAssertTrue(game.solved(3))
    game.ask()
    game.visit(2)()
    XCTAssertEqual(game.page, .second)
    XCTAssertEqual(game.tag, .replay)
    let next = Station(store: store)
    XCTAssertEqual(next.page, .second)
    XCTAssertEqual(next.volume.level, 4)
    XCTAssertEqual(next.reached, 6)
    game.ask()
    game.visit(5)()
    XCTAssertEqual(game.page, .depart)
    XCTAssertEqual(game.wanted, "005")
    game.depart()
    XCTAssertEqual(game.page, .fifth)
    XCTAssertEqual(game.tag, .solved)
    XCTAssertEqual(game.volume.level, 6)
    XCTAssertEqual(
      store.integer(forKey: Ledger.spot), 0
    )
    XCTAssertEqual(
      Station(store: store).page, .fifth
    )
    game.again(5)
    XCTAssertTrue(game.volume.outdated)
    game.resume()
    XCTAssertEqual(game.page, .sixth)
    XCTAssertNil(game.parked)
    XCTAssertEqual(
      Station(store: store).page, .sixth
    )
  }
}
