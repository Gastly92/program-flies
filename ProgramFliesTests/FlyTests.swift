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

  /// With one icon to sit on, a shooed
  /// fly hops to its other side.
  func testOneIcon() throws {
    let store = try fresh()
    let two = Station(store: store)
    XCTAssertEqual(two.lean, 30)
    two.open(.pest)
    XCTAssertEqual(two.lean, 30)
    store.set(
      true, forKey: "desktop.taskbar.v1"
    )
    let one = Station(store: store)
    XCTAssertTrue(one.perched(.closing))
    XCTAssertEqual(one.lean, 30)
    one.open(.pest)
    XCTAssertTrue(one.perched(.closing))
    XCTAssertEqual(one.lean, -30)
  }

  func testRenamingAndDeleting() throws {
    let store = try fresh()
    let game = Station(store: store)
    game.menu(.pest)()
    game.edit()
    XCTAssertEqual(game.page, .rename)
    XCTAssertEqual(game.draft, "FLY_001.EXE")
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
    let disk = last.volume
    XCTAssertFalse(disk.infested)
    XCTAssertEqual(disk.fly, "Buzz")
    XCTAssertEqual(
      disk.children(of: .jar), [.pest]
    )
    last.open(.jar)
    last.open(.pest)
    XCTAssertEqual(last.page, .rename)
    XCTAssertFalse(last.locked)
    last.draft = "Hum"
    last.rename()
    XCTAssertEqual(last.page, .jar)
    XCTAssertEqual(last.volume.fly, "Hum")
  }

  /// The first win in Fly Sweeper puts a
  /// fly in the jar, once. It takes a new
  /// name. Start Over forgets both.
  func testPrize() throws {
    let store = try fresh()
    let keys = [
      "desktop.sweeper.v1",
      "desktop.restored.v1",
    ]
    for key in keys {
      store.set(true, forKey: key)
    }
    let game = Station(store: store, seed: 3)
    game.open(.game)
    let ends = [
      "One of the flies is now in FLY.JAR.",
      "Every fly is in a trap.",
    ]
    for end in ends {
      game.arm(.trap)()
      for spot in game.sweeper.board.flies {
        game.probe(spot)()
      }
      XCTAssertEqual(
        game.sweeper.report,
        "You win. \(end)"
      )
      game.deal()
    }
    XCTAssertTrue(game.volume.infested)
    game.open(.jar)
    game.open(.gnat)
    XCTAssertEqual(game.page, .rename)
    XCTAssertEqual(game.draft, "FLY_002.EXE")
    game.draft = "Zip"
    game.rename()
    XCTAssertEqual(game.page, .jar)
    let disk = Station(store: store).volume
    XCTAssertEqual(
      disk.children(of: .jar), [.gnat]
    )
    XCTAssertEqual(
      disk.name(of: .gnat), "Zip"
    )
    XCTAssertEqual(disk.fly, "FLY_001.EXE")
    game.ask()
    game.restart()
    let last = Station(store: store).volume
    XCTAssertFalse(last.champion)
    XCTAssertEqual(last.second, Volume.gnat)
  }

  func testBoth() {
    let both = Station(preview: .gnat)
    XCTAssertEqual(both.page, .rename)
    XCTAssertEqual(both.draft, "FLY_002.EXE")
    let sources = [
      ScreenID.pest, .gnat, .memo,
    ]
    XCTAssertEqual(
      sources.map(\.source),
      ["Desktop", "Fly Sweeper", nil]
    )
    both.back()
    XCTAssertEqual(both.page, .jar)
    XCTAssertEqual(
      both.volume.children(of: .jar),
      [.pest, .gnat]
    )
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
    XCTAssertEqual(game.place.height, 0)
    game.fit(CGSize(width: 390, height: 780))
    let small = CGSize(
      width: 390, height: 280
    )
    game.frame(small)
    move(pull)
    XCTAssertEqual(
      game.place,
      CGSize(width: 10, height: 200)
    )
    drop(pull)
    move(CGSize(width: 0, height: 900))
    XCTAssertEqual(game.place.height, 500)
    drop(pull)
    game.fit(CGSize(width: 390, height: 400))
    XCTAssertEqual(game.place.height, 120)
    move(.zero)
    XCTAssertEqual(game.place.height, 120)
    let tall = CGSize(
      width: 390, height: 600
    )
    game.frame(tall)
    XCTAssertEqual(game.place.height, 0)
    move(CGSize(width: -900, height: -900))
    XCTAssertEqual(
      game.place,
      CGSize(width: -32, height: 0)
    )
    game.close()
    XCTAssertEqual(game.place, .zero)
  }
}
