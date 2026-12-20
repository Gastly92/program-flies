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

  func testProperties() throws {
    let game = try Station(store: fresh())
    game.dismiss()
    XCTAssertEqual(game.page, .second)
    game.open(.root)
    game.menu(.history)()
    XCTAssertEqual(game.page, .menu)
    game.dismiss()
    XCTAssertEqual(game.page, .root)
    game.open(.history)
    game.press(.archive)(true)
    game.inspect(.history)()
    XCTAssertNil(game.held)
    XCTAssertEqual(game.page, .rename)
    XCTAssertTrue(game.locked)
    game.draft = "Future"
    game.rename()
    XCTAssertEqual(game.page, .history)
    XCTAssertEqual(
      game.volume.name(of: .history),
      "History"
    )
    game.menu(.root)()
    game.edit()
    XCTAssertEqual(game.draft, "")
    game.back()
    game.open(.programs)
    game.inspect(.programs)()
    XCTAssertFalse(game.locked)
    XCTAssertEqual(
      game.draft, "Program Flies"
    )
    game.draft = "Program Files"
    game.rename()
    XCTAssertEqual(game.page, .programs)
    XCTAssertTrue(game.volume.fixed)
    let still = Station(preview: .facts)
    XCTAssertEqual(still.page, .rename)
    XCTAssertEqual(still.item, .archive)
    XCTAssertTrue(still.locked)
    still.back()
    XCTAssertEqual(still.page, .history)
  }

  func testSizesAndKinds() {
    let disk = Volume(
      level: 3, jarred: true
    )
    let sizes: [ScreenID: Int] = [
      .picture: 921_654,
      .package: 1_213_952,
      .relic: 368_640,
      .outcome: 148,
      .copy: 64,
      .closing: 78,
      .root: 512,
      .pest: 6,
      .original: 38,
      .jar: 6,
      .programs: 368_640,
      .replica: 368_640,
      .archive: 2_135_792,
      .annals: 1_290_506,
      .shelf: 3_426_298,
    ]
    for (item, size) in sizes {
      XCTAssertEqual(
        disk.size(of: item),
        size,
        item.rawValue
      )
    }
    let kinds: [ScreenID: String] = [
      .memo: "Text Document",
      .dusk: "Bitmap Image",
      .pest: "Application",
      .root: "Shortcut",
      .jar: "Jar",
      .programs: "File Folder",
    ]
    for (item, kind) in kinds {
      XCTAssertEqual(item.kind, kind)
    }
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
    XCTAssertEqual(game.page, .rename)
    XCTAssertTrue(game.locked)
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
