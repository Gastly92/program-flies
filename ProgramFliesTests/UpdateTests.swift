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

  /// 005 begins with windows left open,
  /// one of them minimized. The update
  /// waits until all are closed.
  private func leftOpen(_ game: Station) {
    XCTAssertEqual(game.page, .game)
    XCTAssertEqual(
      game.tabs, [.root, .trash, .game]
    )
    XCTAssertEqual(
      game.sheets.map(\.app), [.root, .game]
    )
    XCTAssertTrue(game.folded(.trash))
    XCTAssertFalse(
      game.sweeper.board.opened.isEmpty
    )
    game.strew()
    XCTAssertEqual(game.panes.count, 3)
    game.toggle()
    game.update()
    XCTAssertEqual(game.page, .hectic)
    XCTAssertFalse(game.started)
    XCTAssertEqual(game.volume.level, 5)
    game.update()
    XCTAssertEqual(game.page, .hectic)
    game.back()
    XCTAssertEqual(game.page, .game)
    game.close()
    game.close()
    XCTAssertEqual(game.page, .fifth)
    game.update()
    XCTAssertEqual(game.page, .hectic)
    game.back()
    XCTAssertEqual(game.page, .fifth)
    XCTAssertEqual(game.tabs, [.trash])
    game.shut(.trash)()
    XCTAssertTrue(game.panes.isEmpty)
  }

  func testRestarting() async throws {
    let store = try fifth()
    let game = Station(store: store)
    leftOpen(game)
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
    XCTAssertEqual(game.page, .reveal)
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
    let first = game.volume.words(in: .mess)
    XCTAssertTrue(
      first.hasPrefix("The robot by")
    )
    game.save()
    XCTAssertNil(game.volume.readme)
    XCTAssertFalse(game.editing)
    game.open(.mess)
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
    game.launch(.mess)()
    XCTAssertEqual(game.text, page + "!")
    game.text = page
    XCTAssertFalse(game.idle)
    game.save()
    XCTAssertTrue(game.saved)
    XCTAssertEqual(game.text, page)
    game.text = "Gone"
    game.close()
    game.open(.mess)
    XCTAssertEqual(game.text, page)
    let next = Station(store: store)
    XCTAssertEqual(next.volume.readme, page)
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
    game.open(.mess)
    game.text = "Draft"
    game.ask()
    XCTAssertEqual(game.page, .reset)
    game.ask()
    game.back()
    XCTAssertEqual(game.page, .mess)
    XCTAssertEqual(game.text, "Draft")
    XCTAssertFalse(game.saved)
    XCTAssertNil(game.volume.readme)
    game.ask()
    game.close()
    XCTAssertEqual(game.page, .mess)
    game.close()
    game.open(.mess)
    XCTAssertEqual(
      game.text,
      game.volume.words(in: .mess)
    )
    game.text = "Draft"
    game.ask()
    game.restart()
    XCTAssertEqual(game.page, .desktop)
    XCTAssertNotEqual(game.text, "Draft")
  }

  func testHistory() {
    let disk = Volume(level: 6)
    XCTAssertFalse(disk.outdated)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .loft, .deed]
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
  }
}
