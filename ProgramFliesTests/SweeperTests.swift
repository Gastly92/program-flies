@testable import ProgramFlies
import XCTest

/// 004 and 005: Fly Sweeper's setup in
/// the Recycle Bin, Restore, and where
/// the flies it catches go.
@MainActor
final class SweeperTests: XCTestCase {
  /// A save that has reached 004.
  private func fourth() throws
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
    let keys = [
      "desktop.explorer.v1",
      "desktop.taskbar.v1",
      "desktop.bin.v1",
      "desktop.swept.v1",
    ]
    for key in keys {
      store.set(true, forKey: key)
    }
    store.set(
      "Program Files",
      forKey: "desktop.programs.v1"
    )
    return store
  }

  func testRestore() throws {
    let store = try fourth()
    let game = Station(store: store)
    let disk = game.volume
    XCTAssertTrue(disk.binned)
    XCTAssertEqual(
      disk.children(of: .programs),
      [.upgrade, .bin]
    )
    XCTAssertEqual(
      disk.children(of: .trash), [.sweeper]
    )
    XCTAssertEqual(
      disk.size(of: .trash), 184_320
    )
    XCTAssertEqual(
      game.symbol(.trash), "Stuffed"
    )
    let used = disk.size(of: .drive)
    let free = disk.free
    game.restore()
    XCTAssertTrue(game.volume.binned)
    game.open(.sweeper)
    XCTAssertEqual(game.page, .lost)
    game.back()
    XCTAssertEqual(game.page, .trash)
    game.open(.loading)
    XCTAssertEqual(game.page, .trash)
    game.restore()
    XCTAssertEqual(game.page, .trash)
    XCTAssertFalse(game.volume.binned)
    XCTAssertEqual(
      game.volume.size(of: .drive), used
    )
    XCTAssertEqual(game.volume.free, free)
    XCTAssertEqual(
      game.symbol(.trash), "Bin"
    )
    game.restore()
    let next = Station(store: store)
    XCTAssertEqual(next.page, .fourth)
    XCTAssertEqual(
      next.volume.children(of: .programs),
      [.upgrade, .bin, .sweeper]
    )
    XCTAssertEqual(
      next.volume.size(of: .trash), 0
    )
    let empty = Station(preview: .emptied)
    XCTAssertEqual(empty.page, .trash)
    XCTAssertTrue(empty.volume.restored)
  }

  func testInstall() async throws {
    let store = try fourth()
    store.set(
      true, forKey: "desktop.restored.v1"
    )
    let game = Station(store: store)
    game.open(.programs)
    game.open(.sweeper)
    XCTAssertEqual(game.page, .sweeper)
    game.open(.loading)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .loaded)
    XCTAssertEqual(
      Station(store: store).page, .fourth
    )
    game.finish()
    XCTAssertEqual(game.page, .flurry)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .fifth)
    let last = Station(store: store)
    XCTAssertEqual(last.page, .fifth)
    last.open(.programs)
    last.open(.sweeper)
    XCTAssertEqual(last.page, .owned)
    last.back()
    XCTAssertEqual(last.page, .programs)
  }

  func testCatching() throws {
    let store = try fourth()
    store.set(
      true, forKey: "desktop.sweeper.v1"
    )
    let game = Station(store: store, seed: 3)
    game.open(.game)
    XCTAssertEqual(game.page, .game)
    XCTAssertFalse(
      game.volume.children(of: .root)
        .contains(.jar)
    )
    game.arm(true)()
    for _ in 1...2 {
      let flies = game.sweeper.board.flies
      for spot in flies {
        game.probe(spot)()
      }
      XCTAssertTrue(game.sweeper.board.won)
      game.probe(0)()
      game.deal()
      XCTAssertFalse(game.sweeper.trapping)
      game.arm(true)()
    }
    let next = Station(store: store)
    XCTAssertEqual(next.volume.caught, 12)
    let disk = next.volume
    XCTAssertTrue(
      disk.children(of: .root)
        .contains(.jar)
    )
    XCTAssertTrue(
      disk.children(of: .jar).isEmpty
    )
    XCTAssertEqual(
      disk.size(of: .jar),
      12 * disk.size(of: .pest)
    )
    next.sweeper.finish()
    next.arm(true)()
    next.ask()
    next.restart()
    let sweeper = next.sweeper
    XCTAssertFalse(sweeper.board.won)
    XCTAssertEqual(sweeper.board.left, 6)
    XCTAssertFalse(sweeper.trapping)
    XCTAssertEqual(next.volume.caught, 0)
    let new = Station(store: store)
    XCTAssertEqual(new.page, .desktop)
    XCTAssertEqual(new.volume.caught, 0)
  }

  func testHistory() {
    let disk = Volume(
      level: 5,
      folder: "Anything",
      restored: true
    )
    XCTAssertFalse(disk.binned)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .depot]
    )
    XCTAssertEqual(
      disk.children(of: .depot),
      [.archive, .annals, .vault, .cellar]
    )
    XCTAssertEqual(
      disk.children(of: .cellar),
      [.sunrise, .jotting, .twin, .verdict]
    )
    XCTAssertEqual(
      disk.children(of: .twin),
      [.shell, .casing]
    )
    XCTAssertTrue(
      disk.children(of: .stacks).isEmpty
    )
    let pages = [
      ScreenID.depot, .cellar, .twin,
    ]
    XCTAssertEqual(
      pages.map(disk.path(of:)),
      [
        "C:\\History", "C:\\History\\004",
        "C:\\History\\004\\Program Files",
      ]
    )
    XCTAssertEqual(
      pages.map(disk.parent(of:)),
      [.root, .depot, .cellar]
    )
    XCTAssertEqual(
      pages.map(disk.name(of:)),
      ["History", "004", "Program Files"]
    )
  }

  func testFacts() {
    XCTAssertTrue(ScreenID.cellar.sealed)
    XCTAssertEqual(
      Volume(level: 4).name(of: .sweeper),
      "SWEEPER.EXE"
    )
    let kinds = [
      ScreenID.sunrise, .verdict, .shell,
      .sweeper,
    ]
    XCTAssertEqual(
      kinds.map(\.kind),
      [
        "Bitmap Image", "Text Document",
        "Application", "Application",
      ]
    )
    let jar = Station(preview: .hoard)
    XCTAssertEqual(jar.page, .jar)
    XCTAssertEqual(jar.volume.caught, 6)
    let done = Station(preview: .cleared)
    XCTAssertEqual(done.page, .game)
    XCTAssertTrue(done.sweeper.board.won)
  }
}
