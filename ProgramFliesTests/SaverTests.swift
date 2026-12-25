@testable import ProgramFlies
import XCTest

/// 006 and 007: a disk that stays full
/// until the Recycle Bin is emptied, the
/// screen saver, and Notepad's own page.
@MainActor
final class SaverTests: XCTestCase {
  /// A save that has reached 006.
  private func sixth() throws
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
      true, forKey: "desktop.update.v1"
    )
    return store
  }

  func testFullBin() throws {
    let store = try sixth()
    let game = Station(store: store)
    XCTAssertEqual(game.page, .sixth)
    XCTAssertEqual(game.volume.free, 0)
    game.open(.programs)
    game.open(.saver)
    XCTAssertEqual(game.page, .full)
    game.back()
    XCTAssertEqual(game.page, .programs)
    game.open(.junk)
    game.discard(.junk)()
    XCTAssertEqual(game.page, .root)
    let next = Station(store: store)
    let disk = next.volume
    XCTAssertTrue(disk.stuffed)
    XCTAssertFalse(
      disk.children(of: .root)
        .contains(.junk)
    )
    XCTAssertEqual(
      disk.children(of: .trash), [.junk]
    )
    XCTAssertEqual(
      next.symbol(.trash), "Stuffed"
    )
    XCTAssertEqual(disk.free, 0)
    next.open(.saver)
    XCTAssertEqual(next.page, .full)
    next.open(.trash)
    next.open(.junk)
    XCTAssertEqual(next.page, .lost)
    next.back()
    XCTAssertEqual(next.page, .trash)
    next.restore()
    XCTAssertTrue(next.volume.cluttered)
    XCTAssertTrue(
      Station(store: store)
        .volume.cluttered
    )
  }

  func testEmptying() async throws {
    let store = try sixth()
    let game = Station(store: store)
    game.open(.trash)
    game.open(.dump)
    XCTAssertEqual(game.page, .trash)
    game.menu(.junk)()
    game.delete()
    game.open(.trash)
    game.dump()
    XCTAssertTrue(game.volume.stuffed)
    game.open(.dump)
    game.back()
    XCTAssertEqual(game.page, .trash)
    game.open(.dump)
    game.dump()
    XCTAssertEqual(game.page, .trash)
    XCTAssertEqual(
      game.symbol(.trash), "Bin"
    )
    XCTAssertGreaterThan(
      game.volume.free, Volume.need
    )
    let next = Station(store: store)
    XCTAssertFalse(next.volume.full)
    next.open(.mess)
    next.text = "Mine"
    next.save()
    next.open(.programs)
    next.open(.saver)
    XCTAssertEqual(next.page, .saver)
    next.open(.saving)
    await next.animate(reduced: true)
    XCTAssertEqual(next.page, .stored)
    next.finish()
    XCTAssertEqual(next.page, .gale)
    await next.animate(reduced: true)
    XCTAssertEqual(next.page, .seventh)
    let last = Station(store: store)
    XCTAssertEqual(last.page, .seventh)
    last.open(.finale)
    XCTAssertTrue(last.editing)
    XCTAssertTrue(
      last.text.hasPrefix("The screen saver")
    )
    last.open(.programs)
    last.open(.saver)
    XCTAssertEqual(last.page, .again)
    last.back()
    XCTAssertEqual(last.page, .programs)
  }

  /// Notepad's page is blank until it is
  /// saved. Then it is a file in C:\.
  func testNotes() throws {
    let store = try sixth()
    let game = Station(store: store)
    game.launch(.notes)()
    XCTAssertTrue(game.editing)
    XCTAssertEqual(game.text, "")
    XCTAssertTrue(game.idle)
    XCTAssertNil(
      game.volume.parent(of: .notes)
    )
    game.text = "Clue"
    game.ask()
    game.back()
    XCTAssertEqual(game.text, "Clue")
    game.ask()
    game.open(.mess)
    XCTAssertTrue(
      game.text.hasPrefix("The flies")
    )
    game.launch(.notes)()
    game.text = "Clue"
    game.save()
    XCTAssertTrue(game.saved)
    XCTAssertNil(game.volume.readme)
    let next = Station(store: store)
    let disk = next.volume
    XCTAssertEqual(
      disk.children(of: .root).last, .notes
    )
    XCTAssertEqual(
      disk.parent(of: .notes), .root
    )
    XCTAssertEqual(
      disk.size(of: .notes), 10
    )
    XCTAssertEqual(disk.free, 0)
  }

  func testNotesFile() throws {
    let store = try sixth()
    store.set(
      "Clue", forKey: "desktop.notes.v1"
    )
    let next = Station(store: store)
    next.open(.notes)
    XCTAssertEqual(next.text, "Clue")
    next.text = "More"
    next.discard(.notes)()
    XCTAssertEqual(next.page, .busy)
    next.back()
    XCTAssertEqual(next.page, .notes)
    XCTAssertEqual(next.text, "More")
    next.inspect(.notes)()
    XCTAssertTrue(next.locked)
    XCTAssertFalse(next.shut)
    next.rename()
    XCTAssertEqual(next.text, "More")
    next.ask()
    next.restart()
    XCTAssertNil(
      Station(store: store).volume.notes
    )
    let blank = Station(preview: .blank)
    XCTAssertEqual(blank.page, .notes)
    XCTAssertEqual(blank.text, "")
    let full = Station(preview: .notes)
    XCTAssertEqual(full.text, Volume.buzz)
    let bin = Station(preview: .heap)
    XCTAssertEqual(bin.page, .trash)
    XCTAssertTrue(bin.volume.stuffed)
  }
}
