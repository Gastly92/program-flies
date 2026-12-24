@testable import ProgramFlies
import XCTest

/// 004 and 005: Notepad's installer in
/// the Recycle Bin, Restore, and Notepad
/// changing the README.
@MainActor
final class NotepadTests: XCTestCase {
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
      disk.children(of: .trash), [.pad]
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
    game.open(.pad)
    XCTAssertEqual(game.page, .lost)
    game.back()
    XCTAssertEqual(game.page, .trash)
    game.open(.typing)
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
      [.upgrade, .bin, .pad]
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
    game.open(.pad)
    XCTAssertEqual(game.page, .pad)
    game.open(.typing)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .typed)
    XCTAssertFalse(game.literate)
    XCTAssertEqual(
      Station(store: store).page, .fourth
    )
    game.finish()
    XCTAssertEqual(game.page, .flurry)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .fifth)
    let last = Station(store: store)
    XCTAssertEqual(last.page, .fifth)
    XCTAssertTrue(last.literate)
    last.open(.programs)
    last.open(.pad)
    XCTAssertEqual(last.page, .penned)
    last.back()
    XCTAssertEqual(last.page, .programs)
  }

  func testSave() throws {
    let store = try fourth()
    store.set(
      true, forKey: "desktop.notepad.v1"
    )
    let game = Station(store: store)
    let first = game.volume.words
    XCTAssertTrue(
      first.hasPrefix("This is as far")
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
    XCTAssertNil(
      Station(store: store).volume.readme
    )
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
    next.ask()
    next.restart()
    let new = Station(store: store)
    XCTAssertEqual(new.page, .desktop)
    XCTAssertNil(new.volume.readme)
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
      Volume(level: 4).name(of: .pad),
      "NOTEPAD.EXE"
    )
    let kinds = [
      ScreenID.sunrise, .verdict, .shell,
      .pad,
    ]
    XCTAssertEqual(
      kinds.map(\.kind),
      [
        "Bitmap Image", "Text Document",
        "Application", "Application",
      ]
    )
    XCTAssertTrue(ScreenID.jotting.prose)
    XCTAssertFalse(ScreenID.pad.prose)
  }
}
