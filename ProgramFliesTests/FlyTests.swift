@testable import ProgramFlies
import XCTest

/// The fly Setup leaves on 002, the ring
/// a hold fills, and dragging a window.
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

  func testDragging() {
    let game = Station(preview: .memo)
    let move = game.drag(\CGSize.self)
    let drop: (CGSize) -> Void = game.drop()
    let pull = CGSize(width: 30, height: 200)
    move(pull)
    XCTAssertEqual(game.place, .zero)
    game.fit(CGSize(width: 390, height: 780))
    move(pull)
    XCTAssertEqual(game.place, pull)
    drop(pull)
    move(CGSize(width: 0, height: 900))
    XCTAssertEqual(game.place.height, 660)
    drop(pull)
    game.fit(CGSize(width: 390, height: 400))
    let parked = CGSize(
      width: 30, height: 280
    )
    XCTAssertEqual(game.place, parked)
    move(.zero)
    XCTAssertEqual(game.place, parked)
    game.fit(CGSize(width: 390, height: 780))
    move(CGSize(width: -900, height: -900))
    XCTAssertEqual(
      game.place,
      CGSize(width: -270, height: -40)
    )
    drop(pull)
    game.close()
    XCTAssertEqual(game.place, .zero)
    move(pull)
    XCTAssertEqual(game.place, pull)
  }
}
