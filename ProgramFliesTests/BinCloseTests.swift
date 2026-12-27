@testable import ProgramFlies
import XCTest

/// Closing the Recycle Bin's installer.
@MainActor
final class BinCloseTests: XCTestCase {
  /// A save on 003 with room on disk.
  private func third() throws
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
    store.set(true, forKey: Ledger.receipt)
    store.set(true, forKey: Ledger.taskbar)
    store.set(
      Volume.renamed, forKey: Ledger.label
    )
    return store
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
}
