@testable import ProgramFlies
import XCTest

/// 005 and 006: the restart that installs
/// Notepad, and Notepad on the README.
@MainActor
final class UpdateTests: XCTestCase {
  /// A save that has reached 005.
  private func fifth() throws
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
      "desktop.restored.v1",
      "desktop.sweeper.v1",
    ]
    for key in keys {
      store.set(true, forKey: key)
    }
    return store
  }

  func testRestarting() async throws {
    let store = try fifth()
    let game = Station(store: store)
    XCTAssertEqual(game.page, .fifth)
    XCTAssertTrue(game.volume.outdated)
    XCTAssertFalse(game.literate)
    game.toggle()
    game.update()
    XCTAssertEqual(game.page, .halting)
    XCTAssertFalse(game.started)
    XCTAssertTrue(game.page.dark)
    XCTAssertEqual(
      Station(store: store).page, .sixth
    )
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .booting)
    XCTAssertTrue(game.page.dark)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .sixth)
    XCTAssertFalse(game.page.dark)
    XCTAssertTrue(game.literate)
    game.update()
    XCTAssertEqual(game.page, .sixth)
    XCTAssertEqual(game.volume.level, 6)
  }

  func testSave() throws {
    let store = try fifth()
    store.set(
      true, forKey: "desktop.update.v1"
    )
    let game = Station(store: store)
    let first = game.volume.words
    XCTAssertTrue(
      first.hasPrefix("Notepad is")
    )
    game.save()
    XCTAssertNil(game.volume.readme)
    XCTAssertFalse(game.editing)
    game.open(.finale)
    XCTAssertTrue(game.editing)
    XCTAssertEqual(game.text, first)
    XCTAssertTrue(game.saved)
    let page = String(
      repeating: "z", count: 500
    )
    game.text = page + "!"
    XCTAssertTrue(game.over)
    XCTAssertTrue(game.idle)
    game.save()
    XCTAssertEqual(game.text, page + "!")
    XCTAssertNil(game.volume.readme)
    game.toggle()
    game.launch(.finale)()
    XCTAssertEqual(game.text, page + "!")
    game.text = page
    XCTAssertFalse(game.idle)
    game.save()
    XCTAssertTrue(game.saved)
    XCTAssertEqual(game.text, page)
    game.text = "Gone"
    game.close()
    game.open(.finale)
    XCTAssertEqual(game.text, page)
    let next = Station(store: store)
    XCTAssertEqual(next.volume.readme, page)
    XCTAssertEqual(next.text, page)
    next.ask()
    next.restart()
    let new = Station(store: store)
    XCTAssertEqual(new.page, .desktop)
    XCTAssertNil(new.volume.readme)
  }

  /// Cancelling Start Over keeps what is
  /// typed. Closing or starting over
  /// drops it.
  func testDraft() throws {
    let store = try fifth()
    store.set(
      true, forKey: "desktop.update.v1"
    )
    let game = Station(store: store)
    game.open(.finale)
    game.text = "Draft"
    game.ask()
    XCTAssertEqual(game.page, .reset)
    game.ask()
    game.back()
    XCTAssertEqual(game.page, .finale)
    XCTAssertEqual(game.text, "Draft")
    XCTAssertFalse(game.saved)
    XCTAssertNil(game.volume.readme)
    game.ask()
    game.close()
    game.open(.finale)
    XCTAssertEqual(
      game.text, game.volume.words
    )
    game.text = "Draft"
    game.ask()
    game.restart()
    XCTAssertEqual(game.page, .desktop)
    XCTAssertEqual(
      game.text, game.volume.words
    )
  }

  func testHistory() {
    let disk = Volume(level: 6)
    XCTAssertFalse(disk.outdated)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .loft]
    )
    XCTAssertEqual(
      disk.children(of: .loft).last, .larder
    )
    XCTAssertEqual(
      disk.children(of: .larder),
      [.frost, .notice, .trio, .finding]
    )
    XCTAssertEqual(
      disk.children(of: .trio),
      [.peel, .rind, .pith]
    )
    let pages = [
      ScreenID.loft, .larder, .trio,
    ]
    XCTAssertEqual(
      pages.map(disk.path(of:)),
      [
        "C:\\History", "C:\\History\\005",
        "C:\\History\\005\\Program Files",
      ]
    )
    XCTAssertEqual(
      pages.map(disk.parent(of:)),
      [.root, .loft, .larder]
    )
    let kinds = [
      ScreenID.frost, .finding, .pith,
    ]
    XCTAssertEqual(
      kinds.map(\.kind),
      [
        "Bitmap Image", "Text Document",
        "Application",
      ]
    )
    XCTAssertTrue(ScreenID.larder.sealed)
    let menu = Station(preview: .suite)
    XCTAssertEqual(menu.page, .sixth)
    XCTAssertTrue(menu.started)
  }
}
