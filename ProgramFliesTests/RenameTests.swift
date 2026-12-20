@testable import ProgramFlies
import XCTest

/// Level 002: the rename is saved at
/// once, and only the installer's Finish
/// saves the solve.
@MainActor
final class RenameTests: XCTestCase {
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

  private func rename(
    _ game: Station, to text: String
  ) {
    game.open(.root)
    game.menu(.programs)()
    game.edit()
    game.draft = text
    game.rename()
  }

  func testWrongNameCostsNothing() throws {
    let store = try fresh()
    func launch() -> Station {
      Station(store: store)
    }
    let game = launch()
    XCTAssertEqual(game.page, .second)
    game.open(.programs)
    game.open(.upgrade)
    XCTAssertEqual(game.page, .fault)
    game.back()
    XCTAssertEqual(game.page, .programs)
    game.rename()
    XCTAssertEqual(game.page, .programs)
    rename(game, to: "  \n")
    XCTAssertEqual(game.page, .rename)
    XCTAssertEqual(
      game.volume.folder, "Program Flies"
    )
    game.back()
    XCTAssertEqual(game.page, .root)
    rename(game, to: " Flies Program ")
    XCTAssertEqual(game.page, .root)
    let again = launch()
    XCTAssertEqual(
      again.volume.folder, "Flies Program"
    )
    XCTAssertEqual(again.page, .second)
    again.open(.upgrade)
    XCTAssertEqual(again.page, .fault)
    again.open(.fitting)
    again.finish()
    XCTAssertEqual(again.page, .fault)
  }

  func testRelaunchBetweenSteps()
    async throws {
    let store = try fresh()
    func launch() -> Station {
      Station(store: store)
    }
    let game = launch()
    rename(game, to: "program FILES ")
    XCTAssertEqual(
      game.draft, "program FILES "
    )
    let next = launch()
    XCTAssertEqual(next.page, .second)
    XCTAssertEqual(
      next.volume.folder, "program FILES"
    )
    next.open(.upgrade)
    XCTAssertEqual(next.page, .upgrade)
    next.close()
    XCTAssertEqual(launch().page, .second)
    next.open(.upgrade)
    next.open(.fitting)
    await next.animate(reduced: true)
    XCTAssertEqual(next.page, .fitted)
    XCTAssertEqual(launch().page, .second)
    next.finish()
    XCTAssertEqual(next.page, .scatter)
    XCTAssertEqual(launch().page, .third)
    await next.animate(reduced: true)
    XCTAssertEqual(next.page, .third)
    next.finish()
    XCTAssertEqual(next.volume.level, 3)
  }

  func testFileMenu() throws {
    let game = try Station(store: fresh())
    game.dismiss()
    XCTAssertEqual(game.page, .second)
    game.open(.programs)
    XCTAssertEqual(game.folder, .programs)
    game.file()
    XCTAssertEqual(game.page, .file)
    XCTAssertEqual(game.folder, .programs)
    game.file()
    XCTAssertEqual(game.page, .programs)
    game.file()
    game.dismiss()
    XCTAssertEqual(game.page, .programs)
    game.file()
    game.menu(.upgrade)()
    XCTAssertEqual(game.page, .menu)
    game.dismiss()
    XCTAssertEqual(game.page, .programs)
    game.file()
    game.delete()
    XCTAssertEqual(game.page, .denied)
    game.back()
    game.file()
    game.edit()
    game.draft = "Program Files"
    game.rename()
    XCTAssertEqual(game.page, .programs)
    XCTAssertTrue(game.volume.fixed)
    let still = Station(preview: .file)
    XCTAssertEqual(still.page, .file)
    XCTAssertEqual(still.folder, .programs)
    XCTAssertEqual(still.item, .programs)
  }

  func testHistoryKeepsTheAnomaly() throws {
    let store = try fresh()
    store.set(
      true, forKey: "desktop.taskbar.v1"
    )
    store.set(
      "Program Files",
      forKey: "desktop.programs.v1"
    )
    let game = Station(store: store)
    let disk = game.volume
    XCTAssertEqual(game.page, .third)
    XCTAssertEqual(
      disk.path(of: .programs),
      "C:\\Program Files"
    )
    XCTAssertEqual(
      disk.path(of: .replica),
      "C:\\History\\002\\Program Flies"
    )
    XCTAssertEqual(
      disk.name(of: .replica),
      "Program Flies"
    )
    XCTAssertEqual(
      disk.children(of: .shelf),
      [.archive, .annals]
    )
    XCTAssertEqual(
      disk.children(of: .replica), [.relic]
    )
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .shelf]
    )
    XCTAssertEqual(
      disk.parent(of: .annals), .shelf
    )
    game.open(.annals)
    game.menu(.replica)()
    game.edit()
    XCTAssertEqual(game.page, .denied)
    game.back()
    XCTAssertEqual(game.page, .annals)
    game.open(.upgrade)
    XCTAssertEqual(game.page, .present)
    game.back()
    XCTAssertEqual(game.page, .programs)
  }

  func testTaskbar() throws {
    let game = Station(preview: .start)
    XCTAssertEqual(game.page, .third)
    XCTAssertTrue(game.started)
    game.open(.annals)
    XCTAssertFalse(game.started)
    game.toggle()
    XCTAssertTrue(game.started)
    XCTAssertEqual(game.page, .annals)
    game.toggle()
    XCTAssertFalse(game.started)
    XCTAssertEqual(game.page, .annals)
    let now = Date()
    XCTAssertNotEqual(game.time(now), now)
    let live = try Station(store: fresh())
    XCTAssertEqual(live.time(now), now)
  }
}
