@testable import ProgramFlies
import XCTest

/// The flies' temporary file, the full
/// disk and the Recycle Bin.
@MainActor
final class BinTests: XCTestCase {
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

  func testDelete() throws {
    let early = try Station(store: fresh())
    XCTAssertFalse(early.volume.cluttered)
    XCTAssertEqual(
      early.volume.children(of: .root),
      [.programs, .history]
    )
    early.open(.junk)
    XCTAssertEqual(early.page, .second)
    let store = try third()
    store.set(2, forKey: "desktop.junk.v1")
    let game = Station(store: store)
    XCTAssertTrue(game.volume.cluttered)
    XCTAssertEqual(
      game.volume.name(of: .junk),
      "~SWARM.TMP"
    )
    game.open(.root)
    game.open(.junk)
    XCTAssertEqual(game.page, .junk)
    game.inspect(.junk)()
    XCTAssertEqual(game.page, .rename)
    XCTAssertTrue(game.locked)
    XCTAssertFalse(game.shut)
    game.rename()
    XCTAssertEqual(game.page, .junk)
    game.purge()
    XCTAssertTrue(game.volume.cluttered)
    game.discard(.junk)()
    XCTAssertEqual(game.page, .confirm)
    game.back()
    XCTAssertEqual(game.page, .junk)
    game.back()
    XCTAssertEqual(game.page, .root)
    game.menu(.junk)()
    game.delete()
    XCTAssertEqual(game.page, .confirm)
    game.purge()
    XCTAssertEqual(game.page, .root)
    XCTAssertFalse(game.volume.cluttered)
    let next = Station(store: store)
    XCTAssertEqual(
      next.volume.children(of: .root),
      [.programs, .shelf]
    )
    next.open(.junk)
    XCTAssertEqual(next.page, .third)
  }

  /// A save on 003.
  private func third() throws
    -> UserDefaults {
    let store = try fresh()
    store.set(
      true, forKey: "desktop.taskbar.v1"
    )
    store.set(
      "Program Files",
      forKey: "desktop.programs.v1"
    )
    return store
  }

  func testFullDisk() throws {
    let store = try third()
    let game = Station(store: store)
    let disk = game.volume
    XCTAssertTrue(disk.cluttered)
    XCTAssertEqual(disk.free, 0)
    XCTAssertEqual(
      disk.size(of: .drive), Volume.capacity
    )
    XCTAssertEqual(disk.share(of: .drive), 1)
    XCTAssertGreaterThan(
      disk.share(of: .junk), 0.7
    )
    XCTAssertEqual(
      disk.children(of: .programs),
      [.upgrade, .bin]
    )
    game.open(.programs)
    game.open(.bin)
    XCTAssertEqual(game.page, .full)
    game.back()
    XCTAssertEqual(game.page, .programs)
    game.open(.root)
    game.inspect(.drive)()
    XCTAssertEqual(game.page, .rename)
    XCTAssertEqual(game.item, .drive)
    XCTAssertEqual(game.draft, "C:")
    XCTAssertFalse(game.shut)
    game.rename()
    XCTAssertEqual(game.page, .root)
    game.finish()
    XCTAssertEqual(game.volume.level, 3)
    let kinds = [
      ScreenID.drive, .junk, .bin, .midnight,
      .result, .trash,
    ]
    XCTAssertEqual(
      kinds.map(\.kind),
      [
        "Local Disk", "Temporary File",
        "Application", "Bitmap Image",
        "Text Document", "File Folder",
      ]
    )
  }

  func testInstall() async throws {
    let store = try third()
    let game = Station(store: store)
    game.open(.junk)
    game.discard(.junk)()
    game.purge()
    XCTAssertGreaterThan(
      game.volume.free, Volume.need
    )
    let again = Station(store: store)
    XCTAssertFalse(again.volume.cluttered)
    again.open(.bin)
    XCTAssertEqual(again.page, .bin)
    again.open(.binning)
    await again.animate(reduced: true)
    XCTAssertEqual(again.page, .binned)
    XCTAssertEqual(
      Station(store: store).page, .third
    )
    again.finish()
    XCTAssertEqual(again.page, .sweep)
    await again.animate(reduced: true)
    XCTAssertEqual(again.page, .fourth)
    let last = Station(store: store)
    XCTAssertEqual(last.page, .fourth)
    last.open(.programs)
    last.open(.bin)
    XCTAssertEqual(last.page, .settled)
    last.back()
    XCTAssertEqual(last.page, .programs)
    last.open(.root)
    last.inspect(.programs)()
    last.draft = "Anything"
    last.rename()
    let disk = Station(store: store).volume
    XCTAssertEqual(disk.folder, "Anything")
    XCTAssertEqual(
      disk.name(of: .mirror),
      "Program Files"
    )
    XCTAssertEqual(
      disk.path(of: .mirror),
      "C:\\History\\003\\Program Files"
    )
    last.open(.trash)
    XCTAssertEqual(last.page, .trash)
    XCTAssertEqual(
      last.volume.size(of: .trash), 184_320
    )
  }

  func testCloseInstalledBin() async throws {
    let store = try third()
    store.set(true, forKey: Ledger.junk)
    let game = Station(store: store)
    game.open(.bin)
    game.open(.binning)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .binned)
    XCTAssertFalse(
      store.bool(forKey: Ledger.bin)
    )
    game.close()
    XCTAssertEqual(game.page, .sweep)
    XCTAssertTrue(
      store.bool(forKey: Ledger.bin)
    )
    game.finish()
    game.shut(.setup)()
    XCTAssertEqual(game.volume.level, 4)
    XCTAssertEqual(game.page, .sweep)
    XCTAssertEqual(
      Station(store: store).page, .fourth
    )
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .fourth)
    XCTAssertTrue(game.tabs.isEmpty)
  }

  func testCloseFromTaskbar() throws {
    let store = try third()
    store.set(true, forKey: Ledger.junk)
    let game = Station(store: store)
    game.open(.binned)
    game.fold(.setup)()
    game.open(.root)
    XCTAssertEqual(game.page, .root)
    game.shut(.setup)()
    XCTAssertEqual(game.page, .sweep)
    XCTAssertEqual(
      Station(store: store).page, .fourth
    )
    XCTAssertTrue(game.tabs.isEmpty)
  }

  func testCloseBeforeInstalled() throws {
    let store = try third()
    store.set(true, forKey: Ledger.junk)
    let game = Station(store: store)
    for page in [ScreenID.bin, .binning] {
      game.open(page)
      game.close()
      XCTAssertEqual(game.page, .third)
      game.open(page)
      game.shut(.setup)()
      XCTAssertEqual(game.page, .third)
      XCTAssertFalse(
        store.bool(forKey: Ledger.bin)
      )
    }
    XCTAssertEqual(game.volume.level, 3)
    XCTAssertEqual(
      Station(store: store).page, .third
    )
  }

  func testStartOver() throws {
    let store = try third()
    let game = Station(store: store)
    game.open(.programs)
    game.restart()
    XCTAssertEqual(game.page, .programs)
    game.ask()
    XCTAssertEqual(game.page, .reset)
    game.ask()
    game.back()
    XCTAssertEqual(game.page, .programs)
    game.ask()
    game.restart()
    XCTAssertEqual(game.page, .desktop)
    XCTAssertEqual(game.volume.level, 1)
    let new = Station(store: store)
    XCTAssertEqual(new.page, .desktop)
    XCTAssertEqual(
      new.volume.folder, "Program Flies"
    )
  }

  func testHistory() {
    let disk = Volume(
      level: 4, folder: "Program Files"
    )
    XCTAssertFalse(disk.cluttered)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .stacks]
    )
    XCTAssertEqual(
      disk.children(of: .stacks),
      [.archive, .annals, .vault]
    )
    XCTAssertEqual(
      disk.children(of: .vault),
      [.midnight, .hint, .mirror, .result]
    )
    XCTAssertEqual(
      disk.children(of: .mirror),
      [.husk, .crate]
    )
    let pages = [
      ScreenID.stacks, .vault, .mirror,
    ]
    XCTAssertEqual(
      pages.map(disk.path(of:)),
      [
        "C:\\History", "C:\\History\\003",
        "C:\\History\\003\\Program Files",
      ]
    )
    XCTAssertEqual(
      pages.map(disk.parent(of:)),
      [.root, .stacks, .vault]
    )
    XCTAssertEqual(
      pages.map(disk.name(of:)),
      ["History", "003", "Program Files"]
    )
    XCTAssertTrue(ScreenID.vault.sealed)
    XCTAssertEqual(
      disk.name(of: .crate), "RECYCLE.EXE"
    )
    XCTAssertNil(disk.name(of: .trash))
    let ask = Station(preview: .confirm)
    XCTAssertEqual(ask.item, .junk)
    ask.purge()
    XCTAssertEqual(ask.page, .root)
    let whole = Station(preview: .drive)
    XCTAssertEqual(whole.item, .drive)
    XCTAssertEqual(whole.volume.level, 3)
  }
}
