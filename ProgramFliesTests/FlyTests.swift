import Combine
@testable import ProgramFlies
import XCTest

/// The fly Setup leaves on 002, the ring
/// a hold fills, and the arrow.
@MainActor
final class FlyTests: XCTestCase {
  /// A save that has reached 002.
  private func fresh() throws
    -> UserDefaults {
    let name = UUID().uuidString
    let store = try XCTUnwrap(
      UserDefaults(suiteName: name)
    )
    addTeardownBlock {
      UserDefaults.standard
        .removePersistentDomain(
          forName: name
        )
    }
    store.set(
      true, forKey: "desktop.explorer.v1"
    )
    return store
  }

  func testShooing() throws {
    let game = try Station(store: fresh())
    XCTAssertFalse(game.perched(.memo))
    XCTAssertTrue(game.perched(.root))
    game.open(.pest)
    XCTAssertEqual(game.page, .second)
    XCTAssertTrue(game.perched(.memo))
    game.open(.root)
    game.menu(.pest)()
    XCTAssertEqual(game.page, .menu)
    game.menu(.memo)()
    game.menu(.pest)()
    game.show(.pest)()
    XCTAssertEqual(game.page, .root)
    XCTAssertTrue(game.perched(.root))
    let first = Station(preview: .desktop)
    XCTAssertFalse(first.perched(.setup))
  }

  func testRenamingAndDeleting() throws {
    let store = try fresh()
    let game = Station(store: store)
    game.menu(.pest)()
    game.edit()
    XCTAssertEqual(game.page, .rename)
    XCTAssertEqual(game.draft, "FLY.EXE")
    game.draft = " Buzz "
    game.rename()
    XCTAssertEqual(game.page, .second)
    XCTAssertEqual(game.volume.fly, "Buzz")
    XCTAssertEqual(
      game.volume.folder, "Program Flies"
    )
    let next = Station(store: store)
    XCTAssertEqual(next.volume.fly, "Buzz")
    next.menu(.memo)()
    next.delete()
    XCTAssertEqual(next.page, .denied)
    next.back()
    next.menu(.pest)()
    next.delete()
    XCTAssertEqual(next.page, .second)
    XCTAssertFalse(next.perched(.root))
    let last = Station(store: store)
    XCTAssertFalse(last.volume.infested)
  }

  func testRing() throws {
    let game = try Station(store: fresh())
    XCTAssertNil(game.pace)
    XCTAssertEqual(game.ring(.root), 0)
    game.press(.root)(true)
    XCTAssertEqual(game.held, .root)
    XCTAssertEqual(game.ring(.root), 1)
    XCTAssertEqual(game.ring(.memo), 0)
    XCTAssertNotNil(game.pace)
    game.press(.root)(false)
    XCTAssertNil(game.held)
    game.press(.memo)(true)
    game.menu(.memo)()
    XCTAssertNil(game.held)
    let still = Station(preview: .pest)
    XCTAssertEqual(still.page, .second)
    XCTAssertEqual(still.ring(.pest), 0.6)
    let odd = Date(
      timeIntervalSinceReferenceDate: 0.5
    )
    let even = Date(
      timeIntervalSinceReferenceDate: 0.1
    )
    XCTAssertEqual(
      still.tug(odd, still: false), 0
    )
    XCTAssertEqual(
      game.tug(odd, still: false), 3
    )
    XCTAssertEqual(
      game.tug(odd, still: true), 0
    )
    XCTAssertEqual(
      game.tug(even, still: false), 0
    )
  }

  func testDeskLayout() {
    XCTAssertFalse(
      Desk.cramped(height: 780, large: false)
    )
    XCTAssertTrue(
      Desk.cramped(height: 640, large: false)
    )
    XCTAssertTrue(
      Desk.cramped(height: 780, large: true)
    )
    for cramped in [true, false] {
      _ = Desk.layout(cramped: cramped)
    }
  }

  func testArrow() async throws {
    let game = try Station(store: fresh())
    XCTAssertFalse(game.pointing)
    XCTAssertNotNil(game.fade)
    let spot = CGPoint(x: 4, y: 9)
    game.aim(\CGPoint.self)(.zero)
    game.aim(\CGPoint.self)(spot)
    XCTAssertEqual(game.cursor, spot)
    XCTAssertTrue(game.pointing)
    XCTAssertNil(game.fade)
    let gone = expectation(
      description: "The arrow fades"
    )
    let watch = game.$pointing.sink {
      if !$0 {
        gone.fulfill()
      }
    }
    await fulfillment(
      of: [gone], timeout: 10
    )
    watch.cancel()
    XCTAssertFalse(game.pointing)
  }
}
