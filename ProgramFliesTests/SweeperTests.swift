@testable import ProgramFlies
import XCTest

/// 004 and 005: Fly Sweeper's setup in
/// the Recycle Bin, Restore, and playing
/// Fly Sweeper.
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
      [
        .upgrade, .bin, .explorerDir,
        .taskbarDir, .recycleDir,
      ]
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
    verifyRestored(store)
  }

  private func verifyRestored(
    _ store: UserDefaults
  ) {
    let next = Station(store: store)
    XCTAssertEqual(next.page, .fourth)
    XCTAssertEqual(
      next.volume.children(of: .programs),
      [
        .upgrade, .bin, .sweeper,
        .explorerDir, .taskbarDir,
        .recycleDir,
      ]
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
    XCTAssertEqual(game.page, .game)
    XCTAssertEqual(game.scene, .fifth)
    let last = Station(store: store)
    XCTAssertEqual(last.page, .game)
    last.open(.programs)
    last.open(.sweeper)
    XCTAssertEqual(last.page, .owned)
    last.back()
    XCTAssertEqual(last.page, .programs)
  }

  /// Start Over deals another board.
  func testPlaying() throws {
    let store = try fourth()
    store.set(
      true, forKey: "desktop.sweeper.v1"
    )
    let game = Station(store: store, seed: 3)
    game.open(.game)
    XCTAssertEqual(game.page, .game)
    game.sweeper.finish()
    XCTAssertTrue(game.sweeper.board.won)
    game.deal()
    XCTAssertEqual(game.sweeper.tool, .look)
    game.sweeper.finish()
    game.arm(.trap)()
    game.ask()
    game.restart()
    let sweeper = game.sweeper
    XCTAssertFalse(sweeper.board.won)
    XCTAssertEqual(sweeper.board.left, 6)
    XCTAssertEqual(sweeper.tool, .look)
    XCTAssertEqual(
      Station(store: store).page, .desktop
    )
  }

  /// A number with more traps next to it
  /// than flies says so, but not which
  /// trap is wrong.
  func testCrowding() {
    let game = Station(preview: .crowded)
    XCTAssertEqual(game.page, .game)
    let board = game.sweeper.board
    let over = board.opened.sorted()
      .filter(board.crowded)
    XCTAssertFalse(over.isEmpty)
    let flies = board.count(at: over[0])
    XCTAssertEqual(
      game.sweeper.report,
      "Too many traps next to a \(flies)."
    )
    XCTAssertEqual(
      game.sweeper.state(of: over[0]),
      "Flies nearby: \(flies). "
        + "Too many traps."
    )
    let trap = board.traps.sorted()[0]
    XCTAssertFalse(board.crowded(at: trap))
    XCTAssertEqual(game.sweeper.tool, .flag)
    game.arm(.trap)()
    board.traps.forEach {
      game.probe($0)()
    }
    let clear = game.sweeper.board
    XCTAssertFalse(
      clear.opened.contains(
        where: clear.crowded
      )
    )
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
    let done = Station(preview: .cleared)
    XCTAssertEqual(done.page, .game)
    XCTAssertTrue(done.sweeper.board.won)
    let lost = Station(preview: .stung)
    XCTAssertEqual(lost.page, .game)
    XCTAssertNotNil(lost.sweeper.board.hit)
  }
}
